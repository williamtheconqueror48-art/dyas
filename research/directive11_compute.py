import numpy as np, math
def analyze(N):
    z=int(round(N**(1/3)))
    while (z+1)**3<=N: z+=1
    while z**3>N: z-=1
    B0=1
    while B0*2<=math.sqrt(N): B0*=2
    # smallest prime factor
    spf=np.zeros(N+1,dtype=int)
    for i in range(2,N+1):
        if spf[i]==0:
            spf[i]=i
            if i*i<=N:
                for j in range(i*i,N+1,i):
                    if spf[j]==0: spf[j]=i
    spf[1]=1
    c=np.zeros(N+1)
    for m in range(N//2,N-1):
        # factor
        x=m; fac=[]
        while x>1:
            p=spf[x]; cnt=0
            while x%p==0: x//=p; cnt+=1
            fac.append((p,cnt))
        if any(cnt>1 for _,cnt in fac): continue
        rough=[p for p,_ in fac if p>z]
        if len(rough)>1: continue
        t=rough[0] if rough else 1
        if t>B0: continue
        s=m//t
        # M_s(B0/t): divisors u of s, u<=B0/t, mu(u)
        smooth=[p for p,_ in fac if p<=z]
        T=B0/t; Ms=0
        for mask in range(1<<len(smooth)):
            u=1; bits=0
            for i,p in enumerate(smooth):
                if mask>>i &1: u*=p; bits+=1
            if u<=T: Ms+= (-1)**bits
        mu_t = 1 if t==1 else -1
        c[m]=mu_t*Ms
    supp=np.count_nonzero(c)
    l1=np.sum(np.abs(c)); l2=np.sqrt(np.sum(c*c)); s0=np.sum(c)
    F=np.fft.fft(c[:N])  # frequencies k/N
    mag=np.abs(F)
    # minor: distance to a/q q<= (log N)^2 approx: mark major width (logN)^2/N
    Q=int(math.log(N)**2); width=Q/N
    major=np.zeros(N,bool)
    for q in range(1,Q+1):
        for a in range(q):
            if math.gcd(a,q)>1: continue
            center=a/q*N
            lo=int(math.floor(center-width*N)); hi=int(math.ceil(center+width*N))
            for k in range(lo,hi+1): major[k%N]=True
    minor_max=mag[~major].max() if (~major).any() else 0
    print(f"N={N} z={z} B0={B0} supp={supp} supp/N={supp/N:.3f} sumc={s0:.0f} sumc/(N/logN)={s0/(N/math.log(N)):.3f} L1={l1:.0f} L1/N={l1/N:.3f} L2={l2:.0f} L2/sqrtN={l2/math.sqrt(N):.3f} max|F|={mag.max():.0f} minor_max={minor_max:.0f} minor/(N/log^2)={minor_max/(N/math.log(N)**2):.3f} minor/sqrtN={minor_max/math.sqrt(N):.3f} W={N/math.log(N)**2:.0f}")
for N in [20000,100000,400000]:
    analyze(N)
