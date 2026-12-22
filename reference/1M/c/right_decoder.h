// Rerank a handful of close hypotheses with words in the opposite order.
// Matrix multiply, tokenization, and caches are all reused. The prefix step
// shares identical suffixes and scores each different continuation only once.
#define RECHECK (MAXB<6?MAXB:6)
typedef struct { double total,language;int n;piece text[MAXT]; } Finished;
static Finished finalists[RECHECK];
static int kept;
static double prefix_lm[2][MAXB];
static piece reversed[RECHECK][MAXT];
#ifndef __wasm__
static double reversed_values[RECHECK];
int finalist_count(void){return kept;}
double *check_scores(void){return reversed_values;}
#endif
static void consider(const Beam *b, int n, double total, double language) {
    if((kept&&total<finalists[0].total-4)||(kept==RECHECK&&total<=finalists[RECHECK-1].total))return;
    int p=kept;
    while(p&&total>finalists[p-1].total){
        if(p<RECHECK)finalists[p]=finalists[p-1];
        --p;
    }
    if(kept<RECHECK)kept++;
    Finished *f=finalists+p;
    f->total=total;f->n=n;f->language=language;
    for(int i=0;i<n;i++)f->text[i]=b->sequence[i];
}
static int reconsider(int *effort){
    while(kept>1&&finalists[kept-1].total<finalists[0].total-4)kept--;
    if(kept<2||!finalists[0].n)return finalists[0].n;
    int longest=0;
    for(int j=0;j<kept;j++){
        const Finished *a=finalists+j;
        if(a->n>longest)longest=a->n;
        int u=0;
        for(int end=a->n;end;){
            int start=end-1;
            while(start>0&&pieces[a->text[start]][0]!=' ')--start;
            for(int i=start;i<end;i++)reversed[j][u++]=a->text[i];
            end=start;
        }
    }
    double sums[RECHECK]={0};
    int parent[RECHECK]={0},match[RECHECK],last[RECHECK];
    flip=1;
    for(int t=0;t<=longest;t++){
        int bank=t&1,b=0;
        for(int j=0;j<kept;j++){
            if(t>finalists[j].n)continue;
            int id=t?reversed[j][t-1]-1:0;
            int old=parent[j],i=0;
            while(i<b&&(match[i]!=old||last[i]!=id))++i;
            parent[j]=i;
            if(i<b)continue;
            match[i]=old;last[i]=id;b++;
            if(t)for(int q=0;q<WINDOW;q++)path[bank][i][q]=path[bank^1][old][q];
            path[bank][i][t%WINDOW]=(byte)i;
            for(int q=0;q<D;q++)x[i][q]=lm[id*D+q];
        }
        advance(t,b,bank,params[9]);
        *effort+=b;
        for(int j=0;j<kept;j++){
            int n=finalists[j].n;
            if(t<n)sums[j]+=logp[parent[j]][reversed[j][t]-1];
            else if(t==n)sums[j]+=(double)params[5]*logp[parent[j]][0];
        }
    }
    flip=0;
    int top=0;double bestval=-1e300;
    for(int i=0;i<kept;i++){
        const Finished *f=finalists+i;
        double value=f->total+(double)params[4]*params[19]*(sums[i]-f->language);
#ifndef __wasm__
        reversed_values[i]=sums[i];
#endif
        if(value>bestval){top=i;bestval=value;}
    }
    for(int i=0;i<finalists[top].n;i++)result[i]=finalists[top].text[i];
    return finalists[top].n;
}
