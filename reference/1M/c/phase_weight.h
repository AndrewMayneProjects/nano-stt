// Rows a,b are half a CTC step apart. The input to b is padded on the
// left, making b[t] earlier than a[t]. Its other close row is b[t+1].
// Evidence for a label always comes from the unmodified posteriors.
static double phase_factor(double p,double mate0,double mate1,double blank0,
                           double blank1,double prev,double next,const double *w){
    double q=mate0>mate1?mate0:mate1;
    double m=1.-(blank0<blank1?blank0:blank1);
    double r=prev>next?prev:next;
    double d=1.+w[0]*q*(1.-p)+w[1]*p*(1.-q)+w[2]*(m-q)+w[3]*r;
    return d>.20?d:.20;
}
