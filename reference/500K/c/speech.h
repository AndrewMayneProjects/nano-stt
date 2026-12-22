// Encoder after the three front-end convolutions. Fixed shapes match AuroraASR-1M.
// Flatten the eight passes in execution order at load time. Each matrix is packed
// once for the same SIMD kernel used by the autoregressive text decoder.
#ifdef __wasm__
#define AC_COUNT 1816208
static float ac[AC_COUNT],audio_in[MAXT*320],state[MAXT*128],hidden[MAXT*384],tmp1[MAXT*128],tmp2[MAXT*128];
static float cospos[MAXT][16],sinpos[MAXT][16],padded[(MAXT+14)*128];
float *audio_at(int id){return id==0?ac:id==1?audio_in:hidden;}

static float *dense(float *a,int t,int in,int out,const float *data,float *dest){
    if(t){
        linear(t,in,out,data,a,dest);
        float *bias=a+in*out;
        for(int j=0;j<t;j++)for(int i=0;i<out;i++)dest[j*out+i]+=bias[i];
    }else prepare(a,in,out);
    return a+(in+1)*out;
}
static float *normalize(float *a,int t,const float *source,float *dest,int activate){
    for(int j=0;j<t;j++){
        const float *v=source+j*128;
        float s=0,z=0;
        for(int i=0;i<128;i++)s+=v[i];
        s*=1.f/128;
        for(int i=0;i<128;i++){float h=v[i]-s;z+=h*h;}
        float q=1.f/sqrtf(z*(1.f/128)+1e-5f);
        for(int i=0;i<128;i++){
            float y=((v[i]-s)*q)*a[i]+a[i+128];
            dest[j*128+i]=activate?y/(1+expf(-y)):y;
        }
    }
    return a+256;
}
static void residual(int t){
    for(int i=0;i<t*128;i++)state[i]+=tmp2[i];
}
static void attention(int t) {
    for(int j=0;j<t;j++){
        for(int s=0;s<256;s+=32)for(int i=0;i<16;i++){
            float *y=hidden+384*j+s+i;
            float x0=y[0],x1=y[16];
            y[0]=x0*cospos[j][i]-x1*sinpos[j][i];
            y[16]=x1*cospos[j][i]+x0*sinpos[j][i];
        }
    }
    for(int h=0;h<128;h+=32)for(int j=0;j<t;j++){
        const float *query=hidden+384*j+h;
        float scores[MAXT],peak=-1e30f;
        for(int k=0;k<t;k++){
            const float *key=hidden+384*k+128+h;
            v128_t a=wasm_f32x4_splat(0),b=a;
            for(int i=0;i<32;i+=8){
                a=wasm_f32x4_add(a,wasm_f32x4_mul(wasm_v128_load(query+i),wasm_v128_load(key+i)));
                b=wasm_f32x4_add(b,wasm_f32x4_mul(wasm_v128_load(query+i+4),wasm_v128_load(key+i+4)));
            }
            a=wasm_f32x4_add(a,b);
            float r=wasm_f32x4_extract_lane(a,0)+wasm_f32x4_extract_lane(a,1)+wasm_f32x4_extract_lane(a,2)+wasm_f32x4_extract_lane(a,3);
            r*=0.17677669529663689f;
            scores[k]=r;
            if(r>peak)peak=r;
        }
        float sum=0;
        for(int k=0;k<t;k++)sum+=scores[k]=expf(scores[k]-peak);
        float *out=tmp1+128*j+h;
        for(int i=0;i<32;i++)out[i]=0;
        for(int k=0;k<t;k++){
            const float *v=hidden+384*k+256+h;
            float s=scores[k]/sum;
            for(int i=0;i<32;i++)out[i]+=v[i]*s;
        }
    }
}
int listen(int t){
    if(t<0||t>MAXT)return 0;
    if(!t)for(int j=0;j<MAXT;j++)for(int i=0;i<16;i++){
        double phase=j*pow(10000.,-(double)i/16);
        cospos[j][i]=(float)cos(phase);
        sinpos[j][i]=(float)sin(phase);
    }
    float *p=dense(ac,t,320,128,audio_in,state);
    for(int l=0;l<8;l++){
        p=normalize(p,t,state,tmp1,0);
        p=dense(p,t,128,384,tmp1,hidden);
        attention(t);
        p=dense(p,t,128,128,tmp1,tmp2);
        residual(t);
        p=normalize(p,t,state,tmp1,0);
        p=dense(p,t,128,256,tmp1,hidden);
        for(int i=0;i<7*128;i++)padded[(t+7)*128+i]=0;
        for(int j=0;j<t;j++)for(int i=0;i<128;i++){
            int z=j*256+i;
            padded[(j+7)*128+i]=hidden[z]/(1+expf(-hidden[z+128]));
        }
        for(int j=0;j<t;j++)for(int i=0;i<128;i++){
            float x=p[15*128+i];
            for(int k=0;k<15;k++)x+=p[i*15+k]*padded[(j+k)*128+i];
            tmp1[j*128+i]=x;
        }
        p+=16*128;
        p=normalize(p,t,tmp1,tmp2,1);
        p=dense(p,t,128,128,tmp2,tmp1);
        for(int i=0;i<t*128;i++)state[i]+=tmp1[i];
        p=normalize(p,t,state,tmp1,0);
        p=dense(p,t,128,384,tmp1,hidden);
        for(int j=0;j<t*384;j++)hidden[j]/=1+expf(-hidden[j]);
        p=dense(p,t,384,128,hidden,tmp2);
        residual(t);
    }
    p=normalize(p,t,state,tmp1,0);
    p=dense(p,t,128,272,tmp1,hidden);
    for(int j=1;j<t;j++)for(int k=0;k<257;k++)hidden[j*257+k]=hidden[j*272+k];
    return (int)(p-ac);
}
#endif
