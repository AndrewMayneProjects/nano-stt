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
#if !defined(__wasm__) || defined(EMPIRICAL)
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
#define MAXS 4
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
static float inputs[ROWS][16];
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
static float cache[DEPTH][WINDOW][MAXB][D*2];
static byte path[2][MAXB][WINDOW];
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
        for(int j=0;j<b;j+=2){
            const float *p=data+j*in;
            const float *r=j+1<b?p+in:p;
            v128_t s0=wasm_f32x4_splat(0),s1=s0,s2=s0,s3=s0,t0=s0,t1=s0,t2=s0,t3=s0;
            for(int i=0;i<in;i++){
                v128_t v=wasm_f32x4_splat(p[i]),u=wasm_f32x4_splat(r[i]);
#define MUL(N) {v128_t wt=wasm_v128_load(a+16*i+4*N); s##N=wasm_f32x4_add(s##N,wasm_f32x4_mul(wt,v)); t##N=wasm_f32x4_add(t##N,wasm_f32x4_mul(wt,u));}
                MUL(0) MUL(1) MUL(2) MUL(3)
#undef MUL
            }
            float *dst=res+j*out+o;
#define SAVE(Q) wasm_v128_store(dst,Q##0); wasm_v128_store(dst+4,Q##1); wasm_v128_store(dst+8,Q##2); wasm_v128_store(dst+12,Q##3)
            SAVE(s);
            if(j+1<b){dst+=out; SAVE(t);}
#undef SAVE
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
    float *w=lm+256*D;
    for(int l=0;l<DEPTH;l++){
        layer_norm(b,NORMAL(w,l*4*D));w+=2*D;
        linear(b,D,3*D,&norm[0][0],w,&qkv[0][0]);w+=3*D*D;
        for(int j=0;j<b;j++){
            float *memory=cache[l][now][j];
            for(int i=0;i<D*2;i++)memory[i]=qkv[j][D+i];
            for(int h=0;h<HEADS;h++){
                float *q=qkv[j]+h*HEAD;
                float *out=norm[j]+h*HEAD;
                float att[WINDOW],peak=-1e30f,total=0;
                // Relative rotation keeps the position table bounded on long utterances.
                for(int u=start;u<=t;u++){
                    int r=u%WINDOW;
                    float *k=cache[l][r][path[bank][j][r]]+h*HEAD;
                    float v=0;
                    for(int i=0;i<HALF;i++){
                        v+=(q[i]*k[i]+q[HALF+i]*k[HALF+i])*co[t-u][i]
                          +(q[i]*k[HALF+i]-q[HALF+i]*k[i])*si[t-u][i];
                    }
                    v*=1/sqrtf(HEAD);
                    att[u-start]=v;
                    if(v>peak)peak=v;
                }
                for(int i=0;i<HEAD;i++)out[i]=0;
                for(int u=start;u<=t;u++){
                    int r=u%WINDOW;
                    float *v=cache[l][r][path[bank][j][r]]+D+h*HEAD;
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
static int valid(unsigned h){
    unsigned a=mix(h)%(LEX-64),z=mix(h+3)&LEX_MASK;
    for(int r=1;r<3;r++,a+=32)
        for(unsigned m=mix(h+r)|(r==1);m;m&=m-1)z^=lex[a+__builtin_ctz(m)];
    return z==0;
}

typedef struct { int k; double p; unsigned hash; piece sequence[MAXT]; } Beam;
typedef struct { int parent,k; double value; } Expansion;
static Beam beam[2][MAXB];
#ifdef REVERSIBLE
#include "right_decoder.h"
#endif
static piece ids[ROWS][8];
static double probs[ROWS][V];
static double first[2][MAXB][ROWS],whole[MAXB][ROWS],blank[MAXB][ROWS];
static double positive(double x,double floor){return x>floor?x:floor;}
static double boundary(unsigned hash,int present){
    return present ? params[2]-(valid(hash)?0:params[1]) : 0;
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
// Each row contains the eight sorted token IDs followed by eight log scores relative to top-1.
// settings: beam, unknown cost, word bonus, token bonus, LM weight, end weight,
// blank log adjustment, acoustic temperature, beam span, LM temperature, char bonus,
// prior weight, prior cap (0 disables clipping), prior center, empirical prior weight, pair strength,
// timing disagreement correction, absolute limit, proportional limit, reverse fraction,
// next-piece word boundary log probability. The zero setting bypasses the calculation.
int decode(int T,int S){
    int width=(int)params[0];
    if(T<1||T>MAXT||S<1||S>MAXS||width<1||width>MAXB||params[7]<=0||params[9]<=0)return -1;
    if(params[11]&&!have_prior)build_prior();
    int L=T*S;
    double weight=params[4],token=params[3],span=params[8];
    for(int t=0;t<L;t++){
        for(int i=0;i<V;i++)probs[t][i]=0;
        double sum=0;
        for(int r=0;r<8;r++){
            int k=(int)inputs[t][r];
            if((unsigned)k>=V)return -2;
            ids[t][r]=k;
            float v=(float)exp(((double)inputs[t][8+r]+(k?0:params[6]))/params[7]);
            sum+=v;
            probs[t][k]=v;
        }
        for(int r=0;r<8;r++)probs[t][ids[t][r]]/=sum;
    }
    double best=-1e300;
    int b=1,len=0,active=0;
#ifdef REVERSIBLE
    kept=0;prefix_lm[0][0]=0;
    if(params[19] && !weight)return -3;
#endif
    beam[0][0].k=0;beam[0][0].p=0;beam[0][0].hash=LEXSEED;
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
            for(int off=0;off<L;off+=T){
                double y=0,z=l?0:1,sm[V]={0};
                for(int t=off+(l?l-1:0);t<off+T;t++){
                    double both=y+z;
                    whole[j][t]=both;blank[j][t]=z;
                    if(both>1e-13)for(int r=0;r<8;r++){
                        int k=ids[t][r];
                        if(k)sm[k]+=probs[t][k]*(k==last?z:both);
                    }
                    z=both*positive(probs[t][0],1e-9);
                    y=last?y*positive(probs[t][last],1e-9)+first[bank][j][t]:0;
                }
                for(int k=2;k<V;k++){
                    double delta=log(positive(sm[k],1e-11));
                    scores[k]+=delta/S;
                    if(params[16])squares[k]+=delta*delta/S;
                }
                double finish_log=log(positive(z+y,1e-300));
                end+=finish_log/S;
                tail+=finish_log/S;tail2+=finish_log*finish_log/S;
            }
            if(params[16])end+=view_boost(tail,tail2);
            double w=boundary(a->hash,l);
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
            for(int k=2;k<V;k++)if(scores[k]>-12){
                if(params[16])scores[k]+=view_boost(scores[k],squares[k]);
                double v=scores[k]+a->p+token+(pieces[k][0]==' '?w:0);
                if(weight)v+=weight*logp[j][k-1];
                if(params[20])v+=pieces[k][0]==' '?breaking:joining;
                if(params[11]){
                    float info=background[last?last-1:0][k-1];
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
                if(v<=best-12 || (nc>=width && v<=candidates[nc-1].value))continue;
                int pos=nc;
                while(pos>0 && v>candidates[pos-1].value){
                    candidates[pos]=candidates[pos-1];pos--;
                }
                candidates[pos]=(Expansion){j,k,v};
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
            n->k=k;n->p=move.value;
#ifdef REVERSIBLE
            if(params[19])prefix_lm[out][r]=prefix_lm[bank][j]+logp[j][k-1];
#endif
            for(int idx=0;idx<l;idx++)n->sequence[idx]=a->sequence[idx];
            n->sequence[l]=k;
            unsigned hash=a->hash;
            for(int idx=0;pieces[k][idx];idx++){
                byte ch=pieces[k][idx];
                hash=ch==' '?LEXSEED:(hash^ch)*16777619u;
            }
            n->hash=hash;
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
