#!/usr/bin/env python3
"""Directive 11 F/G numeric: c_main masses, FFT major/minor split (width Q/N arcs). NUMERICAL only."""
import math, numpy as np
# reuse c computation via exec of cmain analyse? redo compactly
def carr(N):
    z=int(round(N**(1/3)))
    while (z+1)**3<=N: z+=1
    while z**3>N: z-=1
    B0=1
    while B0*2<=math.isqrt(N): B0*=2
    spf=list(range(N+1))
    for i in range(2,int(N**0.5)+1):
        if spf[i]==i:
            for j in range(i*i,N+1,i):
                if spf[j]==j: spf[j]=i
    isprime=np.ones(N+1,bool); isprime[:2]=False
    for i in range(2,int(N**0.5)+1):
        if isprime[i]: isprime[i*i:N+1:i]=False
    c=np.zeros(N+1)
    for m in range(N//2,N-1):
        x=m; f=[]
        while x>1:
            p=spf[x]; e=0
            while x%p==0: x//=p; e+=1
            f.append((p,e))
        if any(e>1 for p,e in f): continue
        s=1;t=1
        for p,e in f:
            if p<=z: s*=p
            else: t*=p
        if t!=1 and not (isprime[t] and z<t<=B0): continue
        T=B0/t; divs=[1]
        for p,e in f:
            if p<=z: divs=divs+[d*p for d in divs]
        Ms=0
        for u in divs:
            if u<=T:
                om=sum(1 for p,e in f if p<=z and u%p==0)
                Ms+= -1 if om%2 else 1
        c[m]=(1 if t==1 else -1)*Ms
    a=np.zeros(N+1); a[:N//2+1]=isprime[:N//2+1]
    return c,a,z,B0
for N in [200000,1000000]:
    c,a,z,B0=carr(N)
    M=1
    while M<2*N: M*=2
    F=np.fft.fft(c,M); P=np.fft.fft(a,M)
    k=np.arange(M)
    # F(alpha)=sum c e(m alpha), alpha=k/M => conj(FFT); integrand conj(F)conj(P)e(-Nk/M)/M
    integrand=np.conj(F)*np.conj(P)*np.exp(-2j*np.pi*k*N/M)/M
    S=integrand.sum()
    W=N/math.log(N)**2; nn=N; p=2
    while p*p<=nn:
        if nn%p==0:
            if p>2: W*=(p-1)/(p-2)
            while nn%p==0: nn//=p
        p+=1 if p==2 else 2
    if nn>2: W*=(nn-1)/(nn-2)
    print(f"\nN={N} M={M} z={z} B0={B0} W={W:.1f} S={S.real:.2f} S/W={S.real/W:.4f} imag={S.imag:.2e}")
    print(f" sum|c|={np.abs(c).sum():.0f} sumc2={np.sum(c*c):.0f} RMS_F={np.sqrt(np.sum(c*c)):.1f} L1_F={np.abs(F).mean():.1f} supF={np.abs(F).max():.1f} F0={c.sum():.0f}")
    print(f" pi(N/2)={a.sum():.0f} RMS_P={np.sqrt(a.sum()):.1f} L1_P={np.abs(P).mean():.1f} supP={np.abs(P).max():.0f}")
    print(f" Cauchy/W={np.sqrt(np.sum(c*c)*a.sum())/W:.2f} int|FP|/W={np.abs(F*P).mean()/W:.2f}")
    for Q in [10,50,200]:
        major=np.zeros(M,bool)
        for q in range(1,Q+1):
            width=Q/N*M
            for aa in range(q):
                if math.gcd(aa,q)>1: continue
                center=aa*M/q
                lo=int(math.ceil(center-width)); hi=int(math.floor(center+width))
                idx=np.arange(lo,hi+1)%M
                major[idx]=True
        Sm=integrand[major].sum(); Sn=integrand[~major].sum()
        print(f" Q={Q}: majorfrac={major.mean():.5f} S_major/W={Sm.real/W:.4f} S_minor/W={Sn.real/W:.4f} supF_minor={np.abs(F[~major]).max():.0f} supP_minor={np.abs(P[~major]).max():.0f} L1F_minor={np.abs(F[~major]).sum()/M:.1f} L1P_minor={np.abs(P[~major]).sum()/M:.1f} int_minor|FP|/W={np.abs(F[~major]*P[~major]).sum()/M/W:.2f} RMSF_minor={np.sqrt((np.abs(F[~major])**2).sum()/M):.1f}")
    ms=np.nonzero(c)[0]
    for q in [1,2,3,5,7,11,30,100,101,1000]:
        Cr=np.bincount(ms%q,weights=c[ms],minlength=q)
        aa=np.array([x for x in range(q) if math.gcd(x,q)==1])
        vals=np.abs(np.exp(2j*np.pi*np.outer(aa,np.arange(q))/q)@Cr)
        print(f"  q={q} max|F(a/q)|={vals.max():.1f} /W={vals.max()/W:.3f} mean/W={vals.mean()/W:.3f} max*phi/|F0|={vals.max()*len(aa)/abs(c.sum()):.3f}")
