// DYAS objective compute: adversarial script-L/W extremes, sampled to 1e9.
// Definitions (N even, z=floor(N^(1/3)), t=largest prime <= z, p<=N/2 prime, m=N-p):
//   G = #{p: m prime}, S = #{p: m composite, lpf(m)>t} (=balanced semiprime),
//   R = G+S, Lscript = S-G, W = N/log^2(N) * prod_{odd l|N} (l-1)/(l-2).
// p=2 never contributes for N>=1000 (m=N-2 even >2, lpf=2<=z), odd p only is exact.
//
// Method: odd-index bitsets A[j]=prime(2j+1), B_t[j]=[2j+1 composite, lpf>t].
// N=2n, p=2j+1, m index k=n-1-j. With reversed bitsets R[u]=A[MAXJ-u],
//   G = popcount_j( A[j] & R[j+D] ), D = MAXJ-n+1, j <= (n-1)/2. Same for S with B_t.
// Samples grouped by t; B_t rebuilt per group from capped-lpf code array.
// Direct-count verification on a deterministic subset + identity checks.
// Usage: objective_compute SAMPLES.tsv OUT.tsv
//   SAMPLES.tsv lines: N <tab> scale <tab> class   (header optional, # comments ok)
//   OUT.tsv columns: N scale class G S R Lscript W prod omega_odd omega_tot t z
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <time.h>
#ifdef _OPENMP
#include <omp.h>
#endif

static double now_s(void){ struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return ts.tv_sec+1e-9*ts.tv_nsec; }

#define MAXN 1000000000LL
#define NODD 500000000LL          // odd values 1,3,...,999999999 ; index j=(v-1)/2
#define MAXJ (NODD-1)
#define NWORDS ((NODD+63)/64)

static unsigned char *comp;       // comp[j]=1 if 2j+1 composite
static unsigned char *code;       // code[j]=0 if no prime factor <=1000, else idx+1 in smallprimes
static int smallprimes[200]; static int nsmall=0;   // odd primes <=1000
static int primes40k[5000]; static int npr40=0;

static int floor_cuberoot(long long n){
  long long z = llround(cbrt((double)n));
  while((z+1)*(z+1)*(z+1)<=n) z++;
  while(z*z*z>n) z--;
  return (int)z;
}
static int largest_prime_le(int z){
  int t=0; for(int i=0;i<npr40 && primes40k[i]<=z;i++) t=primes40k[i]; return t;
}

typedef struct { long long N; char scale[32]; char cls[64]; int z,t;
                 long long G,S; double W,prod; int om_odd,om_tot; } Sample;

int main(int argc,char**argv){
  if(argc<3){ fprintf(stderr,"usage: %s SAMPLES.tsv OUT.tsv\n",argv[0]); return 2; }
  double t_start=now_s();
  // primes to 40000 by simple sieve
  { static char c[40001]; for(int i=2;i<=40000;i++) if(!c[i]){ primes40k[npr40++]=i; if((long long)i*i<=40000) for(int j=i*i;j<=40000;j+=i) c[j]=1; } }
  for(int i=0;i<npr40 && primes40k[i]<=1000;i++) if(primes40k[i]>2) smallprimes[nsmall++]=primes40k[i];

  // read samples
  FILE *f=fopen(argv[1],"r"); if(!f){ perror("samples"); return 2; }
  int cap=65536, ns=0; Sample *sm=malloc(cap*sizeof(Sample));
  char line[512];
  while(fgets(line,sizeof line,f)){
    if(line[0]=='#'||line[0]=='\n') continue;
    long long N; char scale[32],cls[64];
    if(sscanf(line,"%lld %31s %63s",&N,scale,cls)!=3) continue;
    if(N<1000||N>MAXN||(N&1)){ fprintf(stderr,"bad N %lld\n",N); return 2; }
    if(ns==cap){ cap*=2; sm=realloc(sm,cap*sizeof(Sample)); }
    sm[ns].N=N; strcpy(sm[ns].scale,scale); strcpy(sm[ns].cls,cls);
    sm[ns].z=floor_cuberoot(N); sm[ns].t=largest_prime_le(sm[ns].z);
    sm[ns].G=sm[ns].S=-1; ns++;
  }
  fclose(f);
  fprintf(stderr,"samples %d\n",ns);

  comp=calloc(NODD,1); code=calloc(NODD,1);
  if(!comp||!code){ fprintf(stderr,"alloc fail\n"); return 2; }
  comp[0]=1; // value 1: neither prime nor semiprime; mark composite-like, code=0
  // segmented-by-block sieve: each block of odd indices sieved by all p<=31623.
  // code: descending small primes, unconditional overwrite => smallest wins.
  double t0=now_s();
  const long long BLOCK=1<<22; // 4M odd indices = 8M in value
  #pragma omp parallel for schedule(dynamic,1)
  for(long long b0=0;b0<NODD;b0+=BLOCK){
    long long b1=b0+BLOCK; if(b1>NODD)b1=NODD;
    long long vlo=2*b0+1, vhi=2*(b1-1)+1;
    for(int i=1;i<npr40;i++){ long long p=primes40k[i]; if(p*p>MAXN) break;
      long long start=p*p; if(start<vlo){ long long k=(vlo+p-1)/p; if((k&1)==0)k++; if(k<p)k=p; start=p*k; }
      for(long long v=start;v<=vhi;v+=2*p) comp[(v-1)/2]=1;
    }
    for(int i=nsmall-1;i>=0;i--){ long long p=smallprimes[i];
      long long k=(vlo+p-1)/p; if((k&1)==0)k++; if(k<3)k=3;
      for(long long v=p*k;v<=vhi;v+=2*p) code[(v-1)/2]=(unsigned char)(i+1);
    }
  }
  fprintf(stderr,"sieve+code %.2fs\n",now_s()-t0);

  // prime bitset A and reversed R_G
  uint64_t *A=calloc(NWORDS,8), *RG=calloc(NWORDS,8), *RS=calloc(NWORDS,8);
  if(!A||!RG||!RS){ fprintf(stderr,"alloc fail2\n"); return 2; }
  t0=now_s();
  #pragma omp parallel for schedule(static)
  for(long long w=0;w<NWORDS;w++){
    uint64_t word=0;
    for(int b=0;b<64;b++){ long long j=w*64+b; if(j<NODD && !comp[j]) word|=1ULL<<b; }
    A[w]=word;
  }
  // reverse bits globally: RG[u]=A[MAXJ-u]
  #pragma omp parallel for schedule(static)
  for(long long w=0;w<NWORDS;w++){
    uint64_t word=0;
    for(int b=0;b<64;b++){ long long u=w*64+b; if(u<NODD){ long long j=MAXJ-u; if(!comp[j]) word|=1ULL<<b; } }
    RG[w]=word;
  }
  fprintf(stderr,"prime bitsets %.2fs\n",now_s()-t0);

  // group sample indices by t
  int tvals[64], nt=0;
  for(int i=0;i<ns;i++){ int seen=0; for(int k=0;k<nt;k++) if(tvals[k]==sm[i].t) seen=1; if(!seen) tvals[nt++]=sm[i].t; }
  fprintf(stderr,"distinct t (%d):",nt); for(int k=0;k<nt;k++) fprintf(stderr," %d",tvals[k]); fprintf(stderr,"\n");

  for(int ti=0;ti<nt;ti++){
    int t=tvals[ti];
    // threshold code: lpf>t  <=> code==0 (lpf>1000>=t) or smallprimes[code-1]>t
    int tcode=0; while(tcode<nsmall && smallprimes[tcode]<=t) tcode++; // codes 1..tcode are lpf<=t
    t0=now_s();
    #pragma omp parallel for schedule(static)
    for(long long w=0;w<NWORDS;w++){
      uint64_t word=0;
      for(int b=0;b<64;b++){ long long u=w*64+b; if(u<NODD){ long long j=MAXJ-u;
        if(comp[j] && j>0 && (code[j]==0 || code[j]>tcode)) word|=1ULL<<b; } }
      RS[w]=word;
    }
    int cnt=0; for(int i=0;i<ns;i++) if(sm[i].t==t) cnt++;
    fprintf(stderr,"t=%d samples=%d buildRS %.2fs",t,cnt,now_s()-t0); t0=now_s();
    #pragma omp parallel for schedule(dynamic,8)
    for(int i=0;i<ns;i++){
      if(sm[i].t!=t) continue;
      long long N=sm[i].N, n=N/2;
      long long jmax=(n-1)/2;              // p=2j+1<=n
      long long D=MAXJ-n+1;
      long long ws=D>>6; int bs=(int)(D&63);
      long long wmax=jmax>>6;
      long long G=0,S=0;
      if(bs==0){
        for(long long w=0;w<=wmax;w++){ uint64_t a=A[w]; if(a){ G+=__builtin_popcountll(a&RG[w+ws]); S+=__builtin_popcountll(a&RS[w+ws]); } }
      }else{
        int bs2=64-bs;
        for(long long w=0;w<=wmax;w++){ uint64_t a=A[w]; if(a){
          G+=__builtin_popcountll(a&((RG[w+ws]>>bs)|(RG[w+ws+1]<<bs2)));
          S+=__builtin_popcountll(a&((RS[w+ws]>>bs)|(RS[w+ws+1]<<bs2))); } }
      }
      // mask bits j>jmax in last word: redo last word contribution exactly
      // (subtract overcount: bits above jmax%64)
      int excess=(int)(64-((jmax&63)+1));
      if(excess>0){
        uint64_t a=A[wmax] & (~0ULL<<(64-excess));
        if(a){
          uint64_t rg,rs;
          if(bs==0){ rg=RG[wmax+ws]; rs=RS[wmax+ws]; }
          else { rg=(RG[wmax+ws]>>bs)|(RG[wmax+ws+1]<< (64-bs)); rs=(RS[wmax+ws]>>bs)|(RS[wmax+ws+1]<<(64-bs)); }
          G-=__builtin_popcountll(a&rg); S-=__builtin_popcountll(a&rs);
        }
      }
      sm[i].G=G; sm[i].S=S;
    }
    fprintf(stderr," count %.2fs\n",now_s()-t0);
  }

  // factorisation / W for every sample (trial division by primes <=31623)
  #pragma omp parallel for schedule(dynamic,64)
  for(int i=0;i<ns;i++){
    long long x=sm[i].N; double prod=1.0; int om_odd=0,om_tot=0;
    for(int k=0;k<npr40 && (long long)primes40k[k]*primes40k[k]<=x;k++){
      long long p=primes40k[k];
      if(x%p==0){ om_tot++; if(p>2){ om_odd++; prod*=(double)(p-1)/(p-2); } while(x%p==0) x/=p; }
    }
    if(x>1){ om_tot++; if(x>2){ om_odd++; prod*=(double)(x-1)/(x-2); } }
    sm[i].prod=prod; sm[i].om_odd=om_odd; sm[i].om_tot=om_tot;
    double lg=log((double)sm[i].N); sm[i].W=sm[i].N/(lg*lg)*prod;
  }

  // ---- direct-count verification on deterministic subset ----
  // prime list up to 5e8 (odd primes) from comp[]
  t0=now_s();
  int *plist=malloc(27000000*sizeof(int)); long long np=0;
  for(long long j=1;j<250000000LL;j++) if(!comp[j]) plist[np++]=(int)(2*j+1);
  fprintf(stderr,"prime list %lld (%.2fs)\n",np,now_s()-t0);
  int nverify=0, nmismatch=0;
  // subset: every 613th sample + first sample of each (scale,class) run + extremes by G+S
  char *verify=calloc(ns,1);
  for(int i=0;i<ns;i+=613) verify[i]=1;
  for(int i=0;i<ns;i++) if(i==0||strcmp(sm[i].cls,sm[i-1].cls)||strcmp(sm[i].scale,sm[i-1].scale)) verify[i]=1;
  // also 10 largest N
  for(int k=0;k<10;k++){ int best=-1; for(int i=0;i<ns;i++) if(!verify[i]&&(best<0||sm[i].N>sm[best].N)) best=i; if(best>=0) verify[best]=1; }
  for(int i=0;i<ns;i++) if(verify[i]){
    long long N=sm[i].N; int t=sm[i].t;
    int tcode=0; while(tcode<nsmall && smallprimes[tcode]<=t) tcode++;
    long long G=0,S=0;
    for(long long k=0;k<np && plist[k]<=N/2;k++){
      long long m=N-plist[k]; long long j=(m-1)/2;
      if(!comp[j]) G++;
      else if(code[j]==0 || code[j]>tcode) S++;
    }
    nverify++;
    if(G!=sm[i].G||S!=sm[i].S){ nmismatch++; fprintf(stderr,"MISMATCH N=%lld bitset G=%lld S=%lld direct G=%lld S=%lld\n",N,sm[i].G,sm[i].S,G,S); }
  }
  fprintf(stderr,"direct verification: %d samples, %d mismatches\n",nverify,nmismatch);
  if(nmismatch) return 3;

  FILE *o=fopen(argv[2],"w"); if(!o){ perror("out"); return 2; }
  fprintf(o,"N\tscale\tclass\tG\tS\tR\tLscript\tW\tprod\tomega_odd\tomega_tot\tt\tz\n");
  for(int i=0;i<ns;i++){
    long long R=sm[i].G+sm[i].S, L=sm[i].S-sm[i].G;
    fprintf(o,"%lld\t%s\t%s\t%lld\t%lld\t%lld\t%lld\t%.10f\t%.12f\t%d\t%d\t%d\t%d\n",
      sm[i].N,sm[i].scale,sm[i].cls,sm[i].G,sm[i].S,R,L,sm[i].W,sm[i].prod,sm[i].om_odd,sm[i].om_tot,sm[i].t,sm[i].z);
  }
  fclose(o);
  fprintf(stderr,"total %.2fs, wrote %d rows\n",now_s()-t_start,ns);
  // machine-readable verification line on stdout
  printf("{\"n_samples\":%d,\"n_direct_verified\":%d,\"n_mismatch\":%d,\"runtime_s\":%.2f}\n",ns,nverify,nmismatch,now_s()-t_start);
  return 0;
}
