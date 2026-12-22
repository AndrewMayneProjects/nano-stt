// Optional correction trained on alternative transcriptions of training speech.
// The first row is linear. The other rows have a rectified linear activation.
// The emitted word pieces and the scoring data are the only inputs to this code.
#include FUSION_TABLE
#ifndef HAVE_BACKOFF
#error "The learned correction expects the training priors"
#endif
#if FUSION_D != 12 && FUSION_D != 18
#error "Unexpected calibration input dimensions"
#endif

typedef struct {
    float entropy,peak,break_log,join_log,edge;
} FusionContext;

static float limitf(float x,float lo,float hi) {
    return x<lo?lo:(x>hi?hi:x);
}

#ifdef FINISH_H
#if FUSION_D != 18 || defined(WORD_TIERS) || !defined(FAMILY)
#error "The completed-word correction needs all token features and a one-cost family filter"
#endif
// Prefix storage has no influence on any subsequent recording. The first
// piece clears the accumulator, as does each piece starting with a space.
typedef struct { float x[18]; } WordEvidence;
static float latest_piece[18];
static WordEvidence finish_add(WordEvidence z,const float *a) {
    float *x=z.x;
    if(a[6]||a[8]){
        for(int i=0;i<18;i++)x[i]=0;
        x[1]=-a[6];
        x[2]=-2;
        x[3]=a[8]; x[6]=a[0]; x[9]=a[2];
        x[15]=x[16]=a[15]; x[17]=a[14];
    }
    x[1]+=2+2*a[7];
    x[2]+=1;
    x[4]+=a[0];
    if(a[0]<x[5])x[5]=a[0];
    x[7]=a[0];
    x[8]+=3*a[2]-2.5f;
    if(a[2]<x[9])x[9]=a[2];
    x[10]+=a[9]; x[11]+=a[3];
    if(a[1]>x[12])x[12]=a[1];
    x[13]+=a[10];
    if(a[13]<x[14])x[14]=a[13];
    if(a[15]>x[16])x[16]=a[15];
    return z;
}
static void finish_features(float *x,int miss){
    x[0]=(float)miss;
    x[1]=((x[1]>12?12:x[1])-4)*.25f; x[2]*=.5f;
    x[4]=(x[4]<-6?-6:x[4])*.5f;
    x[8]=((x[8]<-20?-20:x[8])+5)*.2f;
    x[10]=limitf(x[10]*.5f,-3,3);
    x[11]=limitf(x[11]*.5f,-3,3);
    x[13]=(x[13]<-6?-6:x[13])*.25f;
}
static float finish_score(WordEvidence z,int miss){
    finish_features(z.x,miss);
    float score=0;
    for(int i=0;i<=FINISH_H;i++){
        const signed char *w=finish_w+19*i;
        float sum=w[18];
        for(int k=0;k<18;k++)sum+=z.x[k]*w[k];
        if(!i||sum>0)score+=sum*finish_s[i];
    }
    return score;
}
#ifndef __wasm__
void finish_probe(int n,const float *features,const int *end,float *out,float *debug){
    WordEvidence z={0};
    for(int i=0;i<n;i++){
        z=finish_add(z,features+18*i);
        if(end[i]<0)continue;
        *out++=finish_score(z,end[i]);
        finish_features(z.x,end[i]);
        for(int k=0;k<18;k++)*debug++=z.x[k];
    }
}
#endif
#endif

#if FUSION_D == 18
static FusionContext fusion_context(const float *p) {
    // p stores the 256 log probabilities of emitting pieces, including EOS.
    double stop=0,entropy=0,peak=-1e20;
    for(int k=0;k<256;k++){
        double mass=exp(p[k]);
        entropy-=p[k]*mass;
        if(p[k]>peak)peak=p[k];
        if(!k||pieces[k+1][0]==' ')stop+=mass;
    }
    if(stop<1e-7)stop=1e-7;
    if(stop>1-1e-7)stop=1-1e-7;
    double a=log(stop),b=log(1-stop);
    FusionContext ctx={(float)entropy,(float)peak,(float)a,(float)b,(float)(-stop*a-(1-stop)*b)};
    return ctx;
}
#endif

static float fusion_value(int u,int k,float lp,float prior,float base,
                          float mean,float spread,float acoustic,float peak,
                          FusionContext ctx) {
    int start=pieces[k+1][0]==' ',n=0;
    while(n<16 && pieces[k+1][n])n++;
    float a[FUSION_D]={
        limitf(acoustic,-5,0)*.5f, limitf(spread,0,4)*.5f,
        (limitf(lp,-12,0)+2.5f)/3,base/3,
        single_cost[k]*(1.f/48),relative_cost[u*256+k]*.5f,(float)start,
        (n-2)*.5f,(float)(u==0),limitf(lp+prior,-6,6)*.25f,
        limitf(mean-acoustic,-3,0),acoustic>-.6f?acoustic+.6f:0,
#if FUSION_D == 18
        (ctx.peak<-6?-6:ctx.peak)/3,
        limitf(lp-ctx.peak,-6,0)/3,
        limitf(start?ctx.break_log:ctx.join_log,-6,0)*.5f,
        (ctx.entropy-2)*.5f,ctx.edge,limitf(peak-mean,0,4)*.5f
#endif
    };
#ifdef FINISH_H
    for(int i=0;i<18;i++)latest_piece[i]=a[i];
#endif
    float score=0;
    for(int i=0;i<=FUSION_H;i++){
        const signed char *w=fusion_w+i*(FUSION_D+1);
        float sum=w[FUSION_D];
        for(int d=0;d<FUSION_D;d++)sum+=w[d]*a[d];
        if(i==0||sum>0)score+=fusion_s[i]*sum;
    }
#ifdef FUSION_CHANNEL
    float bias=channel_scale*channel_weight[k];
#if FUSION_CHANNEL >= 0
    bias*=a[FUSION_CHANNEL];
#endif
    score+=bias;
#endif
    return score;
}

#ifndef __wasm__
// Inference audit using the token-level training statistics, never labels.
void fusion_probe(int n,const float *data,float *out) {
    for(int i=0;i<n;i++,data+=13){
        FusionContext ctx={data[9],data[10],data[11],data[11],data[12]};
        out[i]=fusion_value((int)data[0],(int)data[1],data[2],data[3],data[4],
                            data[5],data[6],data[7],data[8],ctx);
    }
}
#endif
