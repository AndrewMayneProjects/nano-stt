// Single-stream prefix decoder and autoregressive language model.
// Same C implementation for native experiments and offline WebAssembly.
#ifdef __wasm__
#include <wasm_simd128.h>
extern double exp(double),log(double),sin(double),cos(double),pow(double,double);
#define expf(x) ((float)exp((double)(x)))
#define sqrtf __builtin_sqrtf
#else
#include <math.h>
#include <string.h>
extern void cblas_sgemm(int,int,int,int,int,int,float,const float*,int,const float*,int,float,float*,int);
#endif
#if !defined(__wasm__) || (defined(EMPIRICAL) && !defined(PACKED_PRIOR))
#include "prior_data.h"
#define HAVE_BACKOFF 1
#endif
#ifndef D
#define D 128
#define FF 256
#define HEADS 4
#define DEPTH 4
#define ROPE 1000
#define TIED 1
#endif
#ifndef MAXB
#define MAXB 40
#endif
#ifndef WINDOW
#define WINDOW 112
#endif
#define HEAD (D/HEADS)
#define HALF (HEAD/2)
#define MAXT 1024
#ifndef MAXS
#define MAXS 4
#endif
#ifndef RANKS
#define RANKS 8
#endif
#define V 257
#ifndef LEX
#define LEX 23200
#define LEXBITS 5
#define LEXSEED 42
#endif
#define LEX_BYTES ((LEX*LEXBITS+7)/8)
#define LEX_MASK ((1<<LEXBITS)-1)
#define ROWS (MAXT*MAXS)
#define LMP (256*D*(2-TIED)+DEPTH*(4*D+4*D*D+2*FF*D)+2*D+256)
typedef unsigned char byte;
typedef unsigned short piece;
static float lm[LMP],co[WINDOW][HALF],si[WINDOW][HALF];
static byte lex[LEX+1], pieces[V][16],rawlex[LEX_BYTES];
static unsigned mix(unsigned h) {h=(h^(h>>16))*0x7feb352d; h=(h^(h>>15))*0x846ca68b; return h^(h>>16);}
static float params[24],background[256][256];
static int have_prior;
#if !defined(__wasm__) || defined(RIGHT_CONTEXT)
#define REVERSIBLE 1
static int flip;
static float alternate[DEPTH*4*D+2*D+256];
#define NORMAL(norms,i) (flip?alternate+(i):(norms))
#else
#define NORMAL(norms,i) (norms)
#endif
static float inputs[ROWS][2*RANKS];
static piece result[MAXT+1];
static int details[16];

int filter_bytes(void){return LEX_BYTES;}
void *memory_at(int id){
    if(id==0)return lm;
    if(id==1)return pieces;
    if(id==2)return rawlex;
    if(id==3)return inputs;
    if(id==4)return params;
    if(id==5)return result;
#ifdef REVERSIBLE
    if(id==7)return alternate;
#endif
    return details;
}
#ifdef __wasm__
// Keep only the histories reachable from this step's active prefixes. Multiple
// prefixes can point to the same slot. Each current token gets one new slot,
// shared across the depth of the model. No floating-point operations change.
#if MAXB*WINDOW > 65535
#error "History slot index exceeds 16 bits"
#endif
extern byte __heap_base;
static unsigned history_offset;
static void reserve_to(unsigned n){
    unsigned pages=(n+65535u)>>16,have=__builtin_wasm_memory_size(0);
    if(pages>have && __builtin_wasm_memory_grow(0,pages-have)==(unsigned)-1)__builtin_trap();
}
static piece path[2][MAXB][WINDOW];
static byte occupied[MAXB*WINDOW];
static void reserve_history(int t,int b,int bank,int start){
    for(int i=0;i<MAXB*WINDOW;i++)occupied[i]=0;
    for(int j=0;j<b;j++)
        for(int u=start;u<t;u++)occupied[path[bank][j][u%WINDOW]]=1;
    unsigned s=0;
    for(int j=0;j<b;j++){
        while(s<MAXB*WINDOW && occupied[s])s++;
        if(s>=MAXB*WINDOW)__builtin_trap();
        path[bank][j][t%WINDOW]=(piece)s++;
    }
    reserve_to((unsigned)&__heap_base+history_offset+((s+15u)&~15u)*DEPTH*(2*D)*sizeof(float));
}
static float *history_at(int l,int r,int j,int bank){
    unsigned s=path[bank][j][r];
    unsigned off=((s/16)*DEPTH+l)*16+s%16;
    return (float *)((unsigned)&__heap_base+history_offset+off*(2*D)*sizeof(float));
}
#else
static float cache[DEPTH][WINDOW][MAXB][D*2];
static byte path[2][MAXB][WINDOW];
static float *history_at(int l,int r,int j,int bank){
    return cache[l][r][path[bank][j][r]];
}
#endif
static float x[MAXB][D],norm[MAXB][D],qkv[MAXB][3*D],proj[MAXB][D],inner[MAXB][FF],logp[MAXB][256];

#ifdef __wasm__
// Pack output groups of 16 weight rows contiguously for four SIMD dot products.
#define LARGEST ((FF>3*D?FF:3*D)*D)
static float packing[LARGEST>49152?LARGEST:49152];
static void prepare(float *w,int in,int out){
    for(int o=0;o<out;o+=16)
        for(int i=0;i<in;i++)
            for(int r=0;r<16;r++)
                packing[o*in+i*16+r]=w[(o+r)*in+i];
    for(int i=0;i<in*out;i++)w[i]=packing[i];
}
static float classifier[256*D];
#endif

int initialize(int n){
    if(n!=LMP)return 0;
#ifdef PACKED_PRIOR
    unpack_prior();
#endif
    have_prior=0;
#ifdef REVERSIBLE
    flip=0;
#endif
    for(int i=0;i<LEX;i++){
        int off=LEXBITS*i, p=off>>3;
        lex[i]=(rawlex[p]|(p<LEX_BYTES-1?rawlex[p+1]<<8:0))>>(off&7)&LEX_MASK;
    }
    for(int t=0;t<WINDOW;t++)for(int j=0;j<HALF;j++){
        double theta=t*pow((double)ROPE,-(double)j/HALF);
        co[t][j]=(float)cos(theta); si[t][j]=(float)sin(theta);
    }
#ifdef __wasm__
    float *p=lm+256*D;
    for(int l=0;l<DEPTH;l++){
        p+=2*D;
        prepare(p,D,3*D); p+=3*D*D;
        prepare(p,D,D); p+=D*D+2*D;
        prepare(p,D,FF);p+=FF*D;
        prepare(p,FF,D);p+=D*FF;
    }
    const float *out=TIED?lm:p+2*D+256;
    for(int i=0;i<256*D;i++)classifier[i]=out[i];
    prepare(classifier,D,256);
#endif
    return 1;
}

static void linear(int b,int in,int out,const float *restrict data,const float *restrict w,float *restrict res){
#ifndef __wasm__
    cblas_sgemm(101,111,112,b,out,in,1,data,in,w,in,0,res,out);
#else
    for(int o=0;o<out;o+=16){
        const float *a=w+o*in;
        // Reuse each loaded block of 16 weights for up to three independent rows.
        for(int j=0;j<b;j+=3){
            const float *p0=data+(j+0<b?j+0:j)*in;
            v128_t s00=wasm_f32x4_splat(0),s01=wasm_f32x4_splat(0),s02=wasm_f32x4_splat(0),s03=wasm_f32x4_splat(0);
            const float *p1=data+(j+1<b?j+1:j)*in;
            v128_t s10=wasm_f32x4_splat(0),s11=wasm_f32x4_splat(0),s12=wasm_f32x4_splat(0),s13=wasm_f32x4_splat(0);
            const float *p2=data+(j+2<b?j+2:j)*in;
            v128_t s20=wasm_f32x4_splat(0),s21=wasm_f32x4_splat(0),s22=wasm_f32x4_splat(0),s23=wasm_f32x4_splat(0);
            for(int i=0;i<in;i++){
                v128_t u0=wasm_f32x4_splat(p0[i]);
                v128_t u1=wasm_f32x4_splat(p1[i]);
                v128_t u2=wasm_f32x4_splat(p2[i]);
                v128_t w0=wasm_v128_load(a+16*i+0);
                s00=wasm_f32x4_add(s00,wasm_f32x4_mul(w0,u0));
                s10=wasm_f32x4_add(s10,wasm_f32x4_mul(w0,u1));
                s20=wasm_f32x4_add(s20,wasm_f32x4_mul(w0,u2));
                v128_t w1=wasm_v128_load(a+16*i+4);
                s01=wasm_f32x4_add(s01,wasm_f32x4_mul(w1,u0));
                s11=wasm_f32x4_add(s11,wasm_f32x4_mul(w1,u1));
                s21=wasm_f32x4_add(s21,wasm_f32x4_mul(w1,u2));
                v128_t w2=wasm_v128_load(a+16*i+8);
                s02=wasm_f32x4_add(s02,wasm_f32x4_mul(w2,u0));
                s12=wasm_f32x4_add(s12,wasm_f32x4_mul(w2,u1));
                s22=wasm_f32x4_add(s22,wasm_f32x4_mul(w2,u2));
                v128_t w3=wasm_v128_load(a+16*i+12);
                s03=wasm_f32x4_add(s03,wasm_f32x4_mul(w3,u0));
                s13=wasm_f32x4_add(s13,wasm_f32x4_mul(w3,u1));
                s23=wasm_f32x4_add(s23,wasm_f32x4_mul(w3,u2));
            }
            if(j+0<b){
                wasm_v128_store(res+(j+0)*out+o+0,s00);
                wasm_v128_store(res+(j+0)*out+o+4,s01);
                wasm_v128_store(res+(j+0)*out+o+8,s02);
                wasm_v128_store(res+(j+0)*out+o+12,s03);
            }
            if(j+1<b){
                wasm_v128_store(res+(j+1)*out+o+0,s10);
                wasm_v128_store(res+(j+1)*out+o+4,s11);
                wasm_v128_store(res+(j+1)*out+o+8,s12);
                wasm_v128_store(res+(j+1)*out+o+12,s13);
            }
            if(j+2<b){
                wasm_v128_store(res+(j+2)*out+o+0,s20);
                wasm_v128_store(res+(j+2)*out+o+4,s21);
                wasm_v128_store(res+(j+2)*out+o+8,s22);
                wasm_v128_store(res+(j+2)*out+o+12,s23);
            }
        }
    }
#endif
}
static void layer_norm(int b,const float *w){
    for(int j=0;j<b;j++){
        float mean=0,ss=0;
        for(int i=0;i<D;i++)mean+=x[j][i];
        mean/=D;
        for(int i=0;i<D;i++){float y=x[j][i]-mean;ss+=y*y;}
        float gain=1/sqrtf(ss/D+1e-5f);
        for(int i=0;i<D;i++)norm[j][i]=(x[j][i]-mean)*gain*w[i]+w[D+i];
    }
}
// The ring stores a token's key and value only once, even when several beams share a prefix.
static void advance(int t,int b,int bank,float temp){
    int start=t+1>WINDOW?t+1-WINDOW:0, now=t%WINDOW;
#ifdef __wasm__
    reserve_history(t,b,bank,start);
#endif
    float *w=lm+256*D;
    for(int l=0;l<DEPTH;l++){
        layer_norm(b,NORMAL(w,l*4*D));w+=2*D;
        linear(b,D,3*D,&norm[0][0],w,&qkv[0][0]);w+=3*D*D;
        for(int j=0;j<b;j++){
            float *memory=history_at(l,now,j,bank);
            for(int i=0;i<D*2;i++)memory[i]=qkv[j][D+i];
            for(int h=0;h<HEADS;h++){
                float *q=qkv[j]+h*HEAD;
                float *out=norm[j]+h*HEAD;
                float att[WINDOW],peak=-1e30f,total=0;
                // Relative rotation keeps the position table bounded on long utterances.
                for(int u=start;u<=t;u++){
                    int r=u%WINDOW;
                    float *k=history_at(l,r,j,bank)+h*HEAD;
                    float v=0;
// SIMD products, with the same summation order as the scalar decoder.
#if defined(__wasm__) && HALF%4==0
                    for(int i=0;i<HALF;i+=4){
                        v128_t r=wasm_v128_load(q+i),s=wasm_v128_load(q+HALF+i);
                        v128_t a=wasm_v128_load(k+i),b=wasm_v128_load(k+HALF+i);
                        v128_t p=wasm_f32x4_add(wasm_f32x4_mul(r,a),wasm_f32x4_mul(s,b));
                        v128_t z=wasm_f32x4_sub(wasm_f32x4_mul(r,b),wasm_f32x4_mul(s,a));
                        v128_t y=wasm_f32x4_add(wasm_f32x4_mul(p,wasm_v128_load(co[t-u]+i)),
                                                wasm_f32x4_mul(z,wasm_v128_load(si[t-u]+i)));
                        v+=wasm_f32x4_extract_lane(y,0); v+=wasm_f32x4_extract_lane(y,1);
                        v+=wasm_f32x4_extract_lane(y,2); v+=wasm_f32x4_extract_lane(y,3);
                    }
#else
                    for(int i=0;i<HALF;i++){
                        v+=(q[i]*k[i]+q[HALF+i]*k[HALF+i])*co[t-u][i]
                          +(q[i]*k[HALF+i]-q[HALF+i]*k[i])*si[t-u][i];
                    }
#endif
                    v*=1/sqrtf(HEAD);
                    att[u-start]=v;
                    if(v>peak)peak=v;
                }
                for(int i=0;i<HEAD;i++)out[i]=0;
                for(int u=start;u<=t;u++){
                    int r=u%WINDOW;
                    float *v=history_at(l,r,j,bank)+D+h*HEAD;
                    float z=expf(att[u-start]-peak);
                    total+=z;
                    for(int i=0;i<HEAD;i++)out[i]+=v[i]*z;
                }
                for(int i=0;i<HEAD;i++)out[i]/=total;
            }
        }
        linear(b,D,D,&norm[0][0],w,&proj[0][0]);w+=D*D;
        for(int j=0;j<b;j++)for(int i=0;i<D;i++)x[j][i]+=proj[j][i];
        layer_norm(b,NORMAL(w,l*4*D+2*D)); w+=2*D;
        linear(b,D,FF,&norm[0][0],w,&inner[0][0]);w+=FF*D;
        for(int j=0;j<b;j++)for(int i=0;i<FF;i++){
            float v=inner[j][i];
            inner[j][i]=v/(1+expf(-v));
        }
        linear(b,FF,D,&inner[0][0],w,&proj[0][0]);w+= FF*D;
        for(int j=0;j<b;j++)for(int i=0;i<D;i++)x[j][i]+=proj[j][i];
    }
    layer_norm(b,NORMAL(w,DEPTH*4*D));w+=2*D;
    float *bias=NORMAL(w,DEPTH*4*D+2*D);
#ifdef __wasm__
    linear(b,D,256,&norm[0][0],classifier,&logp[0][0]);
#else
    linear(b,D,256,&norm[0][0],TIED?lm:w+256,&logp[0][0]);
#endif
    for(int j=0;j<b;j++){
        float peak=-1e30f,sum=0;
        for(int i=0;i<256;i++){
            float v=logp[j][i]=(logp[j][i]+bias[i])/temp;
            if(peak<v)peak=v;
        }
        for(int i=0;i<256;i++)sum+=expf(logp[j][i]-peak);
        float a=peak+(float)log(sum);
        for(int i=0;i<256;i++)logp[j][i]-=a;
    }
}

float *debug_step(int t,int id){
    if(t<0||t>=MAXT||id<0||id>255)return (void*)0;
    path[0][0][t%WINDOW]=0;
    for(int i=0;i<D;i++)x[0][i]=lm[id*D+i];
    advance(t,1,0,1);
    return logp[0];
}

// Discount the cost already implied by the immediately preceding token.
// The same network computes all 256 one-token contexts once per session.
static void build_prior(void){
    for(int start=0;start<256;start+=MAXB){
        int b=256-start<MAXB?256-start:MAXB;
        for(int j=0;j<b;j++){
            path[0][j][0]=(byte)j;
            for(int i=0;i<D;i++)x[j][i]=lm[(j+start)*D+i];
        }
        advance(0,b,0,1.f);
        for(int j=0;j<b;j++)for(int i=0;i<256;i++)background[j+start][i]=-logp[j][i];
    }
    have_prior=1;
}
static unsigned word_code(unsigned h){
    unsigned a=mix(h)%(LEX-64),z=mix(h+3)&LEX_MASK;
    for(int r=1;r<3;r++,a+=32)
        for(unsigned m=mix(h+r)|(r==1);m;m&=m-1)z^=lex[a+__builtin_ctz(m)];
    return z;
}

#ifndef __wasm__
// The training observer counts words missing from the spelling table.
static inline int valid(unsigned h){
#ifdef WORD_TIERS
    return word_code(h)<=2;
#else
    return word_code(h)==0;
#endif
}
#endif
#ifdef FAMILY
// One lookup per word. Keep the literal spelling in the text and language history.
typedef struct {unsigned exact,before,end,count;byte last;} Word;
static void append(Word *w, byte ch){
    if(ch==' '){
        *w=(Word){LEXSEED,LEXSEED,LEXSEED,0,0};
        return;
    }
    unsigned next=(w->exact^ch)*16777619u;
    w->end=next;
    if(ch=='s' && w->count>=4 && w->last!='s' && w->last!='u' && w->last!='i')
        w->end=w->last=='\''?w->before:w->exact;
    w->before=w->exact;w->exact=next;w->last=ch;w->count++;
}
#define WORD_FIELD Word word;
#else
#define WORD_FIELD
#endif
#ifdef FUSION_TABLE
#include "fusion_layer.h"
#endif
typedef struct { int k; double p; unsigned hash; WORD_FIELD piece sequence[MAXT]; } Beam;
#ifdef FINISH_H
typedef struct { int parent,k; double value; unsigned slot; } Expansion;
static WordEvidence evidence[2][MAXB],pending[MAXB];
#else
typedef struct { int parent,k; double value; } Expansion;
#endif
static Beam beam[2][MAXB];
#ifdef REVERSIBLE
#include "right_decoder.h"
#endif
static piece ids[ROWS][RANKS];
#ifndef __wasm__
static double probs[ROWS][V];
static double first[2][MAXB][ROWS],whole[MAXB][ROWS],blank[MAXB][ROWS];
#endif
static double positive(double x,double floor){return x>floor?x:floor;}
static double boundary(unsigned hash,int present){
    if(!present)return 0;
    unsigned code=word_code(hash);
#ifdef WORD_TIERS
    // The language model already rewards very common words strongly.
    // Keep a smaller cost for infrequent but attested spellings.
    if(code==1)return params[2]-.1;
    if(code==2)return params[2]-.8;
#endif
    return params[2]-(code?params[1]:0);
}
// Loosen the geometric mean when a word piece lands poorly on one of the
// time grids. Limit how much this can raise a score, especially for termination.
static double view_boost(double average,double second) {
    double var=second-average*average;
    if(var<=1e-10||average>=0)return 0;
    double v=params[16]*__builtin_sqrt(var);
    if(params[17]>0 && v>params[17])v=params[17];
    if(params[18]>0 && v>-params[18]*average)v=-params[18]*average;
    return v;
}
// Each row has RANKS sorted token IDs followed by their log scores relative to top-1.
// settings: beam, unknown cost, word bonus, token bonus, LM weight, end weight,
// blank log adjustment, acoustic temperature, beam span, LM temperature, char bonus,
// prior weight, prior cap (0 disables clipping), prior center, empirical prior weight, pair strength,
// timing disagreement correction, absolute limit, proportional limit, reverse fraction,
// next-piece word boundary log probability, optional piece correction and table ID,
// clipped gain from full history over the one-token context.
// The zero setting bypasses the calculation.
int decode(int T,int S){
    int width=(int)params[0];
    if(T<1||T>MAXT||S<1||S>MAXS||width<1||width>MAXB||params[7]<=0||params[9]<=0)return -1;
#ifdef FUSION_TABLE
    if(params[21]&&(!params[4]||!params[11]||!params[16]||params[22]!=FUSION_ID))return -4;
#else
    if(params[21])return -4;
#endif
    int L=T*S;
#ifdef __wasm__
    // No candidate, time alignment or attention path survives between takes.
    // Use the front of the heap for this many frames, then the live LM history.
    history_offset=(L*(V+4*MAXB)*sizeof(double)+63u)&~63u;
    reserve_to((unsigned)&__heap_base+history_offset);
    double (*probs)[V]=(void *)(unsigned)&__heap_base;
    double (*first)[MAXB][L]=(void *)(probs+L);
    double (*whole)[L]=(void *)(first+2);
    double (*blank)[L]=whole+MAXB;
#endif
    if(params[11]&&!have_prior)build_prior();
    // Sparse columns share the same floor. Avoid an imported log call for each.
    const double minlog=log(1e-11);
    double weight=params[4],token=params[3],span=params[8];
    for(int t=0;t<L;t++){
        for(int i=0;i<V;i++)probs[t][i]=0;
        double sum=0;
        for(int r=0;r<RANKS;r++){
            int k=(int)inputs[t][r];
            if((unsigned)k>=V)return -2;
            ids[t][r]=k;
            float v=(float)exp(((double)inputs[t][RANKS+r]+(k?0:params[6]))/params[7]);
            sum+=v;
            probs[t][k]=v;
        }
        for(int r=0;r<RANKS;r++)probs[t][ids[t][r]]/=sum;
    }
    double best=-1e300;
    int b=1,len=0,active=0;
#ifdef REVERSIBLE
    kept=0;prefix_lm[0][0]=0;
    if(params[19] && !weight)return -3;
#endif
    beam[0][0].k=0;beam[0][0].p=0;beam[0][0].hash=LEXSEED;
#ifdef FAMILY
    append(&beam[0][0].word,' ');
#endif
    for(int t=0;t<L;t++)first[0][0][t]=0;
    for(int l=0;l<T;l++){
        int bank=l&1,out=bank^1;
        if(weight){
            for(int j=0;j<b;j++){
                path[bank][j][l%WINDOW]=(byte)j;
                int key=l?beam[bank][j].k-1:0;
                for(int i=0;i<D;i++)x[j][i]=lm[key*D+i];
            }
            advance(l,b,bank,params[9]);
            active+=b;
        }
        int nc=0;
        Expansion candidates[MAXB+1];
        for(int j=0;j<b;j++){
            Beam *a=&beam[bank][j];
            int last=a->k;
            double end=a->p;
            double scores[V]={0},squares[V]={0},tail=0,tail2=0;
#if defined(FUSION_TABLE) && FUSION_D==18
            double maxima[V];
            for(int k=2;k<V;k++)maxima[k]=minlog;
#endif
            for(int off=0;off<L;off+=T){
                double y=0,z=l?0:1,sm[V]={0};
                for(int t=off+(l?l-1:0);t<off+T;t++){
                    double both=y+z;
                    whole[j][t]=both;blank[j][t]=z;
                    if(both>1e-13)for(int r=0;r<RANKS;r++){
                        int k=ids[t][r];
                        if(k)sm[k]+=probs[t][k]*(k==last?z:both);
                    }
                    z=both*positive(probs[t][0],1e-9);
                    y=last?y*positive(probs[t][last],1e-9)+first[bank][j][t]:0;
                }
                for(int k=2;k<V;k++){
                    double delta=sm[k]>1e-11?log(sm[k]):minlog;
                    scores[k]+=delta/S;
                    if(params[16])squares[k]+=delta*delta/S;
#if defined(FUSION_TABLE) && FUSION_D==18
                    if(delta>maxima[k])maxima[k]=delta;
#endif
                }
                double finish_log=log(positive(z+y,1e-300));
                end+=finish_log/S;
                tail+=finish_log/S;tail2+=finish_log*finish_log/S;
            }
            if(params[16])end+=view_boost(tail,tail2);
            double w=boundary(a->hash,l);
#ifdef FINISH_H
            // Charge the completed word just once, at EOS or the next space.
            if(l&&params[21])w+=finish_score(evidence[bank][j],w<params[2]-.001);
#endif
            double breaking=0,joining=0;
            if(params[20] && weight){
                // Sum the probability that this word ends before the next token.
                double stop=exp(logp[j][0]),more=0;
                for(int k=2;k<V;k++){
                    if(pieces[k][0]==' ')stop+=exp(logp[j][k-1]);
                    else more+=exp(logp[j][k-1]);
                }
                breaking=params[20]*(log(positive(stop/(stop+more),1.e-7))+.25);
                joining=params[20]*(log(positive(more/(stop+more),1.e-7))+.25);
            }
            double complete=end+w+(weight?weight*params[5]*logp[j][0]:0);
#ifdef REVERSIBLE
            if(params[19])consider(a,l,complete,prefix_lm[bank][j]+(double)params[5]*logp[j][0]);
#endif
            if(complete>best){
                best=complete;len=l;
                for(int r=0;r<l;r++)result[r]=a->sequence[r];
            }
#ifdef FUSION_TABLE
            FusionContext ctx={0};
#if FUSION_D==18
            if(params[21])ctx=fusion_context(logp[j]);
#endif
#endif
            for(int k=2;k<V;k++)if(scores[k]>-12){
#ifdef FUSION_TABLE
                double mean=scores[k];
#endif
                if(params[16])scores[k]+=view_boost(scores[k],squares[k]);
                double v=scores[k]+a->p+token+(pieces[k][0]==' '?w:0);
                if(weight)v+=weight*logp[j][k-1];
                if(params[20])v+=pieces[k][0]==' '?breaking:joining;
                if(params[11]){
                    float info=background[last?last-1:0][k-1];
#if !defined(__wasm__) || defined(CONTEXT_GAIN)
                    if(params[23]&&weight){
                        float change=logp[j][k-1]+info;
                        v+=params[23]*(change>4?4:change< -4?-4:change);
                    }
#endif
                    if(params[12]>0&&info>params[12])info=params[12];
                    v+=params[11]*(info-params[13]);
                }
#ifdef HAVE_BACKOFF
                if(params[14]){
                    int idx=(last?last-1:0)*256+k-1;
                    v+=params[14]*(single_cost[k-1]*0.0625+params[15]*relative_cost[idx]);
                }
#endif
                if(params[10])for(int u=0;pieces[k][u];u++)v+=params[10];
#ifdef FUSION_TABLE
                if(params[21]){
                    int prev=last?last-1:0;
                    float prior=background[prev][k-1],info=prior,maxv=0;
                    if(params[12]>0&&info>params[12])info=params[12];
                    double var=squares[k]-mean*mean;
#if FUSION_D==18
                    maxv=maxima[k];
#endif
                    v+=params[21]*fusion_value(prev,k-1,logp[j][k-1],prior,info-params[13],
                                 mean,var>0?__builtin_sqrt(var):0,scores[k],maxv,ctx);
                }
#endif
                if(v<=best-12 || (nc>=width && v<=candidates[nc-1].value))continue;
#ifdef FINISH_H
                // Retain only one small accumulator per surviving prefix.
                unsigned slot=nc==width?candidates[width-1].slot:(unsigned)nc;
#endif
                int pos=nc;
                while(pos>0 && v>candidates[pos-1].value){
                    candidates[pos]=candidates[pos-1];pos--;
                }
                candidates[pos]=(Expansion){j,k,v};
#ifdef FINISH_H
                candidates[pos].slot=slot;
                if(params[21])pending[slot]=finish_add(evidence[bank][j],latest_piece);
#endif
                if(nc<width)nc++;
            }
        }
        if(!nc)break;
        b=0;
        for(int r=0;r<nc;r++){
            Expansion move=candidates[r];
            if(move.value<candidates[0].value-span)break;
            int j=move.parent,k=move.k;
            Beam *a=&beam[bank][j],*n=&beam[out][r];
#ifdef FINISH_H
            if(params[21])evidence[out][r]=pending[move.slot];
#endif
            n->k=k;n->p=move.value;
#ifdef REVERSIBLE
            if(params[19])prefix_lm[out][r]=prefix_lm[bank][j]+logp[j][k-1];
#endif
            for(int idx=0;idx<l;idx++)n->sequence[idx]=a->sequence[idx];
            n->sequence[l]=k;
#ifdef FAMILY
            n->word=a->word;
            for(int idx=0;pieces[k][idx];idx++)append(&n->word,pieces[k][idx]);
            n->hash=n->word.end;
#else
            unsigned hash=a->hash;
            for(int idx=0;pieces[k][idx];idx++){
                byte ch=pieces[k][idx];
                hash=ch==' '?LEXSEED:(hash^ch)*16777619u;
            }
            n->hash=hash;
#endif
            if(weight)for(int i=0;i<WINDOW;i++)path[out][r][i]=path[bank][j][i];
            double *m=k==a->k?blank[j]:whole[j];
            double *dst=first[out][r];
            for(int off=0;off<L;off+=T){
                double z=0;
                for(int t=off+l;t<off+T;t++)z+=(dst[t]=m[t]*positive(probs[t][k],1e-9));
                if(z)for(int t=off+l;t<off+T;t++)dst[t]/=z;
                else for(int t=off+l;t<off+T;t++)dst[t]=1e-10*m[t];
            }
            b++;
        }
    }
#ifdef REVERSIBLE
    if(params[19]&&kept)len=reconsider(&active);
#endif
    details[0]=active;
    result[len]=0;
    return len;
}
