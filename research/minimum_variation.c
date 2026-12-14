#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
// usage: var XMAX NLO NHI  (even N in [NLO,NHI], XMAX>=NHI)
int main(int argc,char**argv){
 long X=atol(argv[1]); long Nlo=atol(argv[2]); long Nhi=atol(argv[3]);
 signed char *cls=calloc(X+1,1); // b_m for m: -1 prime, +1 rough semiprime (threshold per window), 0 else; also need spf/omega
 int *spf=malloc((X+1)*sizeof(int)); unsigned char *om=calloc(X+1,1); unsigned char *comp=calloc(X+1,1);
 for(long i=2;i<=X;i++){ if(!comp[i]){ spf[i]=i; if(i*i<=X) for(long j=i*i;j<=X;j+=i){ if(!comp[j]){comp[j]=1; spf[j]=i;} } } }
  double z=pow((double)Nhi,1.0/3.0);
 // threshold prime > N^{1/3} for all N in window: check no prime between cbrt(Nlo) and cbrt(Nhi) matters; print
 printf("# z range %.4f %.4f\n",pow((double)Nlo,1.0/3.0),z);
 for(long m=2;m<=X;m++){ if(!comp[m]) cls[m]=-1; else if(spf[m]>z && !comp[m/spf[m]]) cls[m]=1; }
 // primes list
 long np=0; for(long i=2;i<=Nhi/2;i++) if(!comp[i]) np++;
 int *pr=malloc(np*sizeof(int)); long k=0; for(long i=2;i<=Nhi/2;i++) if(!comp[i]) pr[k++]=i;
 for(long N=Nlo;N<=Nhi;N+=2){
   long G=0,S=0;
   for(long i=0;i<np && pr[i]<=N/2;i++){ signed char c=cls[N-pr[i]]; if(c<0)G++; else if(c>0)S++; }
   // W: factor N by trial primes
   long t=N; double prod=1.0;
   for(long i=0;i<np && (long)pr[i]*pr[i]<=t;i++){ if(t%pr[i]==0){ if(pr[i]>2) prod*=(double)(pr[i]-1)/(pr[i]-2); while(t%pr[i]==0)t/=pr[i]; } }
   if(t>2) prod*=(double)(t-1)/(t-2);
   double W=N/(log((double)N)*log((double)N))*prod;
   printf("%ld %ld %ld %.6f\n",N,G,S,W);
 }
 return 0;
}
