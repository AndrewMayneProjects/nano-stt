// Compare each possible addition with the other pieces that can follow this
// prefix, before the word-list adjustment or beam pruning. Use both timing
// evidence and the text predictor, including evidence for ending a sentence.
#define MARG_DIM 32
typedef struct {float x[MARG_DIM];} Margin;
typedef struct {float a,b,u,v; int first,winner;} Rivals;

static Rivals other_scores(const double *s,const float *p,double tail) {
    Rivals r={(float)tail,-30,(float)(tail+.84*p[0]),-30,0,0};
    for(int k=2;k<V;k++) if(s[k]>-12){
        float v=s[k],u=v+.84f*p[k-1];
        if(v>r.a){r.b=r.a;r.a=v;r.first=k;}
        else if(v>r.b)r.b=v;
        if(u>r.u){r.v=r.u;r.u=u;r.winner=k;}
        else if(u>r.v)r.v=u;
    }
    return r;
}
static Margin compared;
static float compare_item(Rivals r,int k,float mean,float lp,float tail,float w,int len) {
    float *a=compared.x;
    for(int i=0;i<18;i++)a[i]=latest_piece[i];
    float joint=mean+.84f*lp;
    float gap=mean-(r.first==k?r.b:r.a),blend=joint-(r.winner==k?r.v:r.u);
    a[18]=limitf(r.a,-5,0)*.5f;
    a[19]=limitf(r.b,-8,0)*.25f;
    a[20]=limitf(gap,-6,6)/3;
    a[21]=limitf(gap,-1,1);
    a[22]=limitf(joint,-10,0)*.25f;
    a[23]=limitf(r.u,-10,0)*.25f;
    a[24]=limitf(blend,-6,6)/3;
    a[25]=limitf(blend,-1,1);
    a[26]=limitf(tail,-8,0)*.25f;
    a[27]=r.first==r.winner;
    a[28]=r.first&&pieces[r.first][0]==' ';
    a[29]=r.winner&&pieces[r.winner][0]==' ';
    a[30]=len&&pieces[k][0]==' '?limitf(w,-6,2)/3:0;
    a[31]=len<4?(4-len)*.25f:0;
    float adjustment=0;
#ifdef MARGIN_H
    for(int i=0;i<=MARGIN_H;i++){
        const signed char *q=margin_w+i*(MARG_DIM+1);
        float sum=q[MARG_DIM];
        for(int j=0;j<MARG_DIM;j++)sum+=a[j]*q[j];
        if(!i||sum>0)adjustment+=sum*margin_s[i];
    }
#endif
    return adjustment;
}
