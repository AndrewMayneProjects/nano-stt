// Training only. Retain a parent index per beam entry, without copying
// partial sentences in the inner loop. Index zero denotes a completed path.
typedef struct {int parent,k; Margin f;} Edge;
typedef struct {int row,n; double score;} EndPoint;
static Edge edge[MAXT][MAXB],pool[MAXB];
static EndPoint endings[64];
static int nend;
static void tag_end(int row,int n,double score){
    if(nend==64&&score<=endings[63].score)return;
    if(nend&&score<endings[0].score-15)return;
    int i=nend;
    while(i&&score>endings[i-1].score){
        if(i<64)endings[i]=endings[i-1];
        i--;
    }
    endings[i]=(EndPoint){row,n,score};
    if(nend<64)nend++;
}
int collect_edges(int k,int *sizes,double *values,unsigned short *ids,float *x){
    int a=0;
    for(;a<nend&&a<k;a++){
        EndPoint z=endings[a];
        if(z.score<endings[0].score-12)break;
        sizes[a]=z.n;values[a]=z.score;
        int row=z.row;
        for(int i=z.n-1;i>=0;i--){
            Edge *p=&edge[i][row];
            ids[i]=p->k-1;
            for(int j=0;j<MARG_DIM;j++)x[i*MARG_DIM+j]=p->f.x[j];
            row=p->parent;
        }
        if(row)return -1;
        x+=z.n*MARG_DIM;
        ids+=z.n;
    }
    return a;
}
