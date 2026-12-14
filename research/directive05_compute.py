#!/usr/bin/env python3
"""
DYAS Directive05 child A: exact POS decomposition audit numerics.

Definitions (exact):
  N even, z=floor(N^(1/3)), B0 largest power of 2 <= sqrt(N),
  S_main = sum_{b'<=B0} mu(b') #{d1: d1 z-smooth sqfree, (d1,b')=1,
           N/2<=b'd1<=N-2, N-b'd1 prime}
  Grouping m=b'd1=N-q, m=st (s z-smooth part, t z-rough part):
  c_main(m)=mu(t) M_s(B0/t), M_s(T)=sum_{u|s,u<=T} mu(u), if m sqfree else 0.
  P = #{q prime<=N/2: m=rs, z<r<=B0 prime, s z-smooth sqfree,
        P^-(s)>B0/r}   (P^-(1):=+inf convention; vacuous for N>4)
  E = S_main + P, so S_main = -P + E exactly by definition of E.

This script computes S_main/P/E and components exactly (integer counts)
by grouping over q, for several N up to >=1e8, plus a brute-force check
against the original (b',d1) definition for all even N<=300.
No proof claim is made from numerics. Goldbach/MIN/separation NOT proved.
"""
import json, math, sys, time
import numpy as np

C2 = 0.6601618158468696
EULER_GAMMA = 0.5772156649015329
# heuristic loglog coefficient derived in report:
# a = 2*C2*exp(-gamma)*rho(3/2), rho(3/2)=1-log(3/2)
A_LOGLOG = 2 * C2 * math.exp(-EULER_GAMMA) * (1 - math.log(1.5))

IS_PRIME = None
PRIMES = None

def sieve(n):
    global IS_PRIME, PRIMES
    ip = np.ones(n + 1, dtype=bool)
    ip[:2] = False
    for i in range(2, int(n ** 0.5) + 1):
        if ip[i]:
            ip[i * i::i] = False
    IS_PRIME = ip
    PRIMES = np.flatnonzero(ip).astype(np.int64)
    return ip

def factorize(n):
    """return dict prime->exp, trial division (n<=~1e8 in uses here)"""
    out = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            out[d] = out.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out

def mu_of_fac(fac):
    if any(e > 1 for e in fac.values()):
        return 0
    return -1 if len(fac) % 2 else 1

def W_of(N):
    fac = factorize(N)
    S = 1.0
    for ell in fac:
        if ell % 2 == 1:
            S *= (ell - 1) / (ell - 2)
    return N / math.log(N) ** 2 * S, S

def z_B0(N):
    z = int(round(N ** (1 / 3)))
    while (z + 1) ** 3 <= N:
        z += 1
    while z ** 3 > N:
        z -= 1
    B0 = 1
    while (2 * B0) ** 2 <= N:
        B0 *= 2
    assert B0 * B0 <= N < (2 * B0) ** 2
    return z, B0

def scalar_class(N, m, z, B0):
    """Exact c_main(m) and class for one m. Returns dict."""
    fac = factorize(m)
    if any(e > 1 for e in fac.values()):
        return dict(c=0, cls="zero_nonsqfree", M=None, isP=False)
    s = 1; t = 1
    for p in fac:
        if p <= z: s *= p
        else: t *= p
    if t > B0:
        return dict(c=0, cls="zero_t_gt_B0", M=None, isP=False, s=s, t=t)
    # M_s(B0/t): subset products of prime factors of s
    sf = [p for p in fac if p <= z]
    T = B0 / t
    M = 0
    for mask in range(1 << len(sf)):
        u = 1; bits = 0
        for j, p in enumerate(sf):
            if mask >> j & 1:
                u *= p; bits += 1
        if u <= T:
            M += -1 if bits % 2 else 1
    mu_t = -1 if sum(1 for p in fac if p > z) % 2 else 1
    c = mu_t * M
    if t == 1:
        cls = "t1"
    elif t in fac and len([p for p in fac if p > z]) == 1:
        cls = "tr"
    else:
        cls = "other_t_composite_le_B0"
    isP = (cls == "tr" and all(p > T for p in sf))  # sf empty => P^-(1)=+inf
    return dict(c=c, cls=cls, M=M, isP=isP, s=s, t=t)

def analyze(N):
    z, B0 = z_B0(N)
    W, Ssing = W_of(N)
    q_all = PRIMES[:np.searchsorted(PRIMES, N // 2, side="right")]
    q = q_all[q_all > 2]                      # odd primes; q=2 handled scalar
    m = (N - q).astype(np.int64)
    rem = m.astype(np.int32).copy()
    s_arr = np.ones(len(m), dtype=np.int64)
    sqfree = np.ones(len(m), dtype=bool)
    Tmax = B0 // (z + 1)                      # max floor(B0/r), r>z
    small_primes = [int(p) for p in PRIMES[1:np.searchsorted(PRIMES, Tmax, side="right")]]
    small_mask = np.zeros(len(m), dtype=np.int64)
    for p in [int(p) for p in PRIMES[1:np.searchsorted(PRIMES, z, side="right")]]:
        idx = np.flatnonzero(rem % p == 0)
        if len(idx) == 0:
            continue
        rem[idx] //= p
        bad = idx[rem[idx] % p == 0]
        sqfree[bad] = False
        s_arr[idx] *= p
        if p in small_primes:
            small_mask[idx] |= (1 << small_primes.index(p))
    t_arr = rem.astype(np.int64)

    # --- t = r prime in (z, B0] ---
    tr = sqfree & (t_arr > z) & (t_arr <= B0) & IS_PRIME[t_arr]
    # flagged: sqfree, 1<t<=B0, t composite (rough composite <=B0; expect 0 for large N)
    flagged = sqfree & (t_arr > 1) & (t_arr <= B0) & ~IS_PRIME[t_arr]
    # M lookup table [mask, Tfloor]
    nsp = len(small_primes)
    Mtab = np.zeros((1 << nsp, Tmax + 1), dtype=np.int64)
    Ptab = np.zeros((1 << nsp, Tmax + 1), dtype=bool)
    for mask in range(1 << nsp):
        facs = [small_primes[j] for j in range(nsp) if mask >> j & 1]
        for Tf in range(Tmax + 1):
            M = 0
            for sub in range(1 << len(facs)):
                u = 1; bits = 0
                for j, p in enumerate(facs):
                    if sub >> j & 1:
                        u *= p; bits += 1
                if u <= Tf:
                    M += -1 if bits % 2 else 1
            Mtab[mask, Tf] = M
            Ptab[mask, Tf] = all(p > Tf for p in facs)
    tr_idx = np.flatnonzero(tr)
    r_tr = t_arr[tr_idx]
    Tf_tr = (B0 // r_tr).astype(np.int64)
    M_tr = Mtab[small_mask[tr_idx], Tf_tr]
    isP_tr = Ptab[small_mask[tr_idx], Tf_tr]
    P_count = int(isP_tr.sum())
    tr_signed = int(-M_tr.sum())
    Mvals, Mcounts = np.unique(M_tr, return_counts=True)
    tr_M_dist = {int(v): int(c) for v, c in zip(Mvals, Mcounts)}
    def tr_comp(vals):
        sel = np.isin(M_tr, vals)
        return int(sel.sum()), int(-M_tr[sel].sum())
    tr_M1 = tr_comp([1]); tr_M0 = tr_comp([0]); tr_Mm1 = tr_comp([-1])
    other_sel = ~np.isin(M_tr, [-1, 0, 1])
    tr_other = (int(other_sel.sum()), int(-M_tr[other_sel].sum()))
    # P by K=B0/r bins
    K_tr = B0 / r_tr
    kbins = [(1,2),(2,3),(3,5),(5,9),(9,17),(17,10**9)]
    P_Kbins = {}
    for lo, hi in kbins:
        sel = isP_tr & (K_tr >= lo) & (K_tr < hi)
        P_Kbins[f"K[{lo},{hi})"] = int(sel.sum())

    # --- t = 1 ---
    t1_idx = np.flatnonzero(sqfree & (t_arr == 1))
    m_t1 = m[t1_idx]
    n1 = len(m_t1)
    F = np.ones((n1, 12), dtype=np.int64)
    cnt = np.zeros(n1, dtype=np.int64)
    for p in [int(p) for p in PRIMES[1:np.searchsorted(PRIMES, z, side="right")]]:
        idx = np.flatnonzero(m_t1 % p == 0)
        if len(idx):
            F[idx, cnt[idx]] = p
            cnt[idx] += 1
    assert np.all(np.prod(F, axis=1) == m_t1), "t1 factorisation failed"
    M_t1 = np.zeros(n1, dtype=np.int64)
    for k in range(0, 13):
        rows = np.flatnonzero(cnt == k)
        if len(rows) == 0:
            continue
        U = np.ones((len(rows), 1), dtype=np.int64)
        signs = np.array([1], dtype=np.int64)
        for j in range(k):
            U = np.concatenate([U, U * F[rows, j:j+1]], axis=1)
            signs = np.concatenate([signs, -signs])
        M_t1[rows] = (signs[None, :] * (U <= B0)).sum(axis=1)
    t1_signed = int(M_t1.sum())
    v1, c1 = np.unique(M_t1, return_counts=True)
    t1_M_dist = {int(v): int(c) for v, c in zip(v1, c1)}

    # --- flagged composite t<=B0 (scalar, exact) + q=2 scalar ---
    other_c = 0; other_count = 0
    for i in np.flatnonzero(flagged):
        sc = scalar_class(N, int(m[i]), z, B0)
        other_c += sc["c"]; other_count += 1
    q2 = scalar_class(N, N - 2, z, B0) if N >= 4 else dict(c=0, cls="none", M=None, isP=False)
    # fold q=2 into components
    extra = dict(t1_count=0, t1_signed=0, tr_count=0, tr_signed=0,
                 M1=0, M0=0, Mm1=0, other_count=0, other_signed=0)
    if q2["cls"] == "t1":
        extra["t1_count"] = 1; extra["t1_signed"] = q2["c"]
        t1_M_dist[q2["M"]] = t1_M_dist.get(q2["M"], 0) + 1
    elif q2["cls"] == "tr":
        extra["tr_count"] = 1; extra["tr_signed"] = q2["c"]
        tr_M_dist[q2["M"]] = tr_M_dist.get(q2["M"], 0) + 1
        if q2["M"] == 1: extra["M1"] = 1
        elif q2["M"] == 0: extra["M0"] = 1
        elif q2["M"] == -1: extra["Mm1"] = 1
        else: extra["other_count"] = 1; extra["other_signed"] = q2["c"]
        if q2["isP"]: P_count += 1
    elif q2["cls"] == "other_t_composite_le_B0":
        other_c += q2["c"]; other_count += 1

    t1_count = n1 + extra["t1_count"]; t1_signed += extra["t1_signed"]
    tr_count = len(tr_idx) + extra["tr_count"]; tr_signed += extra["tr_signed"]
    S_main = t1_signed + tr_signed + other_c
    E = S_main + P_count

    # diagonal terms q|N (subset of S_main, grouped): c sum over prime divisors q<=N/2
    diag_c = 0; diag_qs = []
    for ell in factorize(N):
        if ell <= N // 2:
            diag_c += scalar_class(N, N - ell, z, B0)["c"]
            diag_qs.append(ell)

    # Heuristic integral model for P/W: 2*C2 * int_1^{Kmax} d_s(K) dK/K,
    # d_s(K) ~ rho(u_K) * prod_{p<=K_eff}(1-1/p) * f_sq(K_eff),
    # u_K=log(N*K/B0)/log z, rho(u)=1-log u (1<=u<=2), K_eff=max(K,2)
    # (q odd prime forces s odd even when K<2), and f_sq is the smooth-
    # squarefree correction sum_{d: P^-(d)>K_eff} mu(d)/d^2 *
    # rho(u_K-2log d/log z)/rho(u_K), d<=200. f_sq->1 as K->inf, so the
    # loglog coefficient a=2*C2*e^{-gamma}*rho(3/2) is unaffected; at
    # accessible K<=~18 f_sq~0.6-0.9 and omitting it overestimates ~1.5x.
    Kmax = B0 / z
    def rho_fn(u):
        return 1.0 if u <= 1 else (1 - math.log(u) if u <= 2 else 1 - math.log(2))
    def rho_interval(u):
        # density of z-smooth s in [X/2,X], u=logX/logz:
        # [rho(u)X-rho(u-log2/logz)X/2]/(X/2); ->rho(3/2) in loglog regime
        return 2 * rho_fn(u) - rho_fn(u - math.log(2) / math.log(z)) if z > 1 else rho_fn(u)
    if z > 1 and Kmax > 1 and N >= 10000:
        ys = np.linspace(0, math.log(Kmax), 4001)
        Ks = np.exp(ys)
        ds = np.empty_like(Ks)
        small_ps = [int(p) for p in PRIMES[:np.searchsorted(PRIMES, 200, side="right")]]
        odd_divs_N = [ell for ell in factorize(N) if ell % 2 == 1]
        for i, K in enumerate(Ks):
            Keff = max(K, 2.0)
            uK = math.log(N * K / B0) / math.log(z)
            prod = 1.0
            for p in small_ps:
                if p <= Keff:
                    prod *= (1 - 1 / p)
            # f_sq via recursion over sqfree d, prime factors > Keff, d<=200
            f_sq = 0.0
            stack = [(1, 1, 0)]  # d, mu(d), start index in small_ps
            while stack:
                d, mu_d, j0 = stack.pop()
                f_sq += mu_d / d**2 * rho_interval(uK - 2 * math.log(d) / math.log(z)) / rho_interval(uK)
                for j in range(j0, len(small_ps)):
                    p = small_ps[j]
                    if p <= Keff or d * p > 200:
                        continue
                    stack.append((d * p, -mu_d, j + 1))
            ds[i] = rho_interval(uK) * prod * f_sq
            # Local factor at scale K: primes ell<=K see ell∤m forced;
            # ell>K see Prob(ell∤q)=1-1/ell regardless of ell|N.
            # Hence Prob(q prime) ~ (2/logN)*C2(K)*S_K(N) with
            # C2(K)=prod_{odd ell<=K}(1-1/(ell-1)^2),
            # S_K(N)=prod_{odd ell|N,ell<=K}(ell-1)/(ell-2),
            # and P/W ~ 2*int d_s(K)*C2(K)*S_K(N)/S(N) dK/K.
            # Using full C2*S(N) at finite K overestimates primorial N
            # by ~2.7x at 1e8; S_K/S->1 only once K exceeds all ell|N.
            c2k = 1.0
            for p in small_ps:
                if 2 < p <= K:
                    c2k *= (1 - 1 / (p - 1) ** 2)
            sk = 1.0
            for ell in odd_divs_N:
                if ell <= K:
                    sk *= (ell - 1) / (ell - 2)
            ds[i] *= c2k * sk / Ssing
        P_model = 2 * float(np.trapz(ds, ys))  # dK/K = dy
    else:
        P_model = float("nan")

    ll = math.log(math.log(N))
    res = dict(
        N=N, z=z, B0=B0, B0_over_sqrtN=B0 / math.sqrt(N), W=W, singular=Ssing,
        omega=len(factorize(N)), odd_prime_divisors=[p for p in factorize(N) if p % 2],
        S_main=S_main, P=P_count, E=E,
        S_over_W=S_main / W, P_over_W=P_count / W, E_over_W=E / W,
        P_over_E=(P_count / E if E != 0 else None),
        t1_count=t1_count, t1_signed=t1_signed, t1_over_W=t1_signed / W,
        tr_count=tr_count, tr_signed=tr_signed, tr_over_W=tr_signed / W,
        tr_M1_count=tr_M1[0] + extra["M1"], tr_M1_signed=tr_M1[1] - extra["M1"],
        tr_M0_count=tr_M0[0] + extra["M0"],
        tr_Mminus1_count=tr_Mm1[0] + extra["Mm1"],
        tr_Mminus1_signed=tr_Mm1[1] + extra["Mm1"],
        tr_other_count=tr_other[0] + extra["other_count"],
        tr_other_signed=tr_other[1] + extra["other_signed"],
        extra_M1_not_P=(tr_M1[0] + extra["M1"]) - P_count,
        other_t_composite_count=other_count, other_t_composite_c=other_c,
        tr_M_dist=tr_M_dist, t1_M_dist=t1_M_dist, P_Kbins=P_Kbins,
        diag_qs=diag_qs, diag_c_grouped=diag_c, q2_class=q2["cls"], q2_c=q2["c"],
        loglogN=ll, a_loglog=A_LOGLOG,
        b_P=P_count / W - A_LOGLOG * ll, b_E=E / W - A_LOGLOG * ll,
        P_model_over_W=P_model,
    )
    for k in ["tr_M1", "tr_Mminus1", "tr_other"]:
        res[k + "_signed_over_W"] = res[k + "_signed"] / W
    res["tr_M0_signed_over_W"] = 0.0
    return res

def brute_S_P(N):
    """Original (b',d1) definition + P definition, small N only."""
    z, B0 = z_B0(N)
    S = 0
    for bp in range(1, B0 + 1):
        mu_bp = mu_of_fac(factorize(bp))
        if mu_bp == 0:
            continue
        for d1 in range(1, N):
            mm = bp * d1
            if mm < N / 2 or mm > N - 2:
                continue
            fac = factorize(d1)
            if any(e > 1 for e in fac.values()):
                continue
            if fac and max(fac) > z:
                continue
            if math.gcd(d1, bp) != 1:
                continue
            qq = N - mm
            if qq >= 2 and all(qq % d for d in range(2, int(qq ** 0.5) + 1)):
                S += mu_bp
    P = 0
    for qq in range(2, N // 2 + 1):
        if not all(qq % d for d in range(2, int(qq ** 0.5) + 1)):
            continue
        mm = N - qq
        fac = factorize(mm)
        if any(e > 1 for e in fac.values()):
            continue
        rough = [p for p in fac if p > z]
        if len(rough) != 1:
            continue
        r = rough[0]
        if r > B0:
            continue
        s = mm // r
        sf = [p for p in fac if p <= z]
        if all(p > B0 / r for p in sf):   # sf empty: P^-(1)=+inf
            P += 1
    return S, P

def main():
    Ns = [int(x) for x in sys.argv[1:]] or [
        100_000, 1_000_000, 10_000_000, 30_000_000, 100_000_000,
        99_549_450,      # divisible by primes <=17 (510510*195)
        96_000_000,      # 2^? *3*5^? many small factors
        67_108_864,      # 2^26
    ]
    # add N=2p, p largest prime <=50,000,000 (odd part prime: minimal singular factor)
    t0 = time.time()
    sieve(max(max(Ns), 50_000_000))
    print(f"sieve to {max(max(Ns),50_000_000)} in {time.time()-t0:.1f}s", file=sys.stderr)
    if len(sys.argv) <= 1:
        p = int(PRIMES[PRIMES <= 50_000_000][-1])
        Ns.append(2 * p)
        print(f"added N=2*{p}={2*p}", file=sys.stderr)
    # brute-force exactness check, all even N<=300
    for N in range(4, 301, 2):
        Sb, Pb = brute_S_P(N)
        r = analyze(N)
        assert r["S_main"] == Sb and r["P"] == Pb, (N, r["S_main"], Sb, r["P"], Pb)
    print("brute check even N<=300: S_main and P exact, all passed", file=sys.stderr)
    out = []
    for N in Ns:
        t0 = time.time()
        r = analyze(N)
        r["seconds"] = round(time.time() - t0, 2)
        out.append(r)
        print(f"N={N} z={r['z']} B0={r['B0']} W={r['W']:.1f} "
              f"S/W={r['S_over_W']:.4f} P/W={r['P_over_W']:.4f} E/W={r['E_over_W']:.4f} "
              f"t1/W={r['t1_over_W']:.4f} tr/W={r['tr_over_W']:.4f} "
              f"M1={r['tr_M1_count']} M0={r['tr_M0_count']} M-1={r['tr_Mminus1_count']} "
              f"other={r['tr_other_count']} extraM1={r['extra_M1_not_P']} "
              f"bP={r['b_P']:.4f} bE={r['b_E']:.4f} Pmodel/W={r['P_model_over_W']:.4f} "
              f"({r['seconds']}s)", file=sys.stderr)
    with open("directive05-data.json", "w") as f:
        json.dump(out, f, indent=1)
    print(json.dumps(out, indent=1))

if __name__ == "__main__":
    main()
