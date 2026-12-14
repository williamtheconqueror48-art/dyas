#!/usr/bin/env python3
"""
DYAS rough-complement separation: sampled extension to 1e8 + alpha variants.

Definitions (N even):
  z_alpha = floor(N^alpha), alpha in {0.25, 0.29, 1/3}
  L_alpha(N) = #{p <= N/2 prime : no prime l <= z_alpha divides N-p}
  G(N)       = #{p <= N/2 prime : N-p prime}
  S2_alpha   = #{p <= N/2 prime : Omega(N-p)=2, both factors > z_alpha}
  S3_alpha   = #{p <= N/2 prime : Omega(N-p)=3, all factors > z_alpha}
  W(N)       = N/(ln N)^2 * prod_{odd l|N} (l-1)/(l-2)
Identity: L_alpha = G + S2_alpha + S3_alpha (S3=0 for alpha=1/3),
since complement m in [N/2,N] rough at alpha>=1/4 has Omega(m)<=3.
Original S = S2_{1/3}, L = L_{1/3}.

Method:
  * Odd-only sieve to 1e8; capped smallest-prime-factor mf (odd m, cap 10^4:
    mf=spf if spf<=10^4 else 0; composite m<=1e8 always has spf<=10^4).
  * Sampled N in [0.9*scale, scale], scales 1e5..1e8: vectorised over
    primes p<=N/2, classify m=N-p once, read off all alphas.
  * Contiguous windows ending 1e7,2e7,5e7,1e8 (width 1e5,1e5,1e5,2e5):
    block FFT convolution (prime x prime / prime x rough_alpha) for
    p<=A/2 plus direct slice-adds for borderline primes A/2<p<=B/2.
    Windows split where floor(N^alpha) changes. Worst-case min G/W etc.
    are over these windows only -- NOT exhaustive to 1e8.
  * Verification: identity at every sampled N and alpha; direct (r,s)
    enumeration of S at N=5e7, 99999998, 1e8; window counts vs direct
    per-N counts at seeded points; small-N brute force N<=2000;
    W(N) vs trial division at seeded points.
Output: separation-data.json beside this script.
"""
import bisect, json, math, os, time
import numpy as np
from scipy import fft as spfft

MAXN = 100_000_000
ALPHAS = [0.25, 0.29, 1.0/3.0]
C2 = 0.6601618197153586
SEED = 20261213
MAX_ROUND_DEV = 0.0

def floor_alpha(N, alpha):
    if alpha == 0.25:
        z = int(round(N ** 0.25))
        while (z+1)**4 <= N: z += 1
        while z**4 > N: z -= 1
        return z
    if alpha == 1.0/3.0:
        z = int(round(N ** (1.0/3.0)))
        while (z+1)**3 <= N: z += 1
        while z**3 > N: z -= 1
        return z
    return int(math.floor(N ** alpha))  # alpha=0.29; checked non-borderline

def convolution(a, b):
    need = len(a) + len(b) - 1
    size = int(spfft.next_fast_len(need))
    conv = spfft.irfft(spfft.rfft(a, n=size, workers=4) *
                       spfft.rfft(b, n=size, workers=4), n=size, workers=4)
    return conv[:need]

def rounded(x):
    global MAX_ROUND_DEV
    r = np.rint(x)
    if r.size:
        MAX_ROUND_DEV = max(MAX_ROUND_DEV, float(np.max(np.abs(x - r))))
    return r.astype(np.int64)

# ---------------- sieve ----------------
t0 = time.time()
is_prime_odd = np.ones(MAXN//2, dtype=bool)      # index i <-> m=2i+1
is_prime_odd[0] = False                          # m=1
for i in range(3, int(MAXN**0.5)+1, 2):
    if is_prime_odd[i//2]:
        is_prime_odd[i*i//2 :: i] = False
prime_odd_idx = np.flatnonzero(is_prime_odd)
primes = np.empty(len(prime_odd_idx)+1, dtype=np.int64)
primes[0] = 2
primes[1:] = 2*prime_odd_idx + 1
primes_list = primes.tolist()
print(f"sieve: pi(1e8)={len(primes)}  {time.time()-t0:.1f}s", flush=True)

# capped spf for odd m: mf[i]=spf(2i+1) if <=10^4 else 0
t0 = time.time()
mf = np.zeros(MAXN//2, dtype=np.uint16)
for ell in reversed([p for p in primes_list if 3 <= p <= 10000]):
    mf[(ell-1)//2 :: ell] = ell
print(f"mf sieve {time.time()-t0:.1f}s", flush=True)

def is_prime_small(n):
    if n < 2: return False
    if n == 2: return True
    if n % 2 == 0: return False
    return bool(is_prime_odd[n//2])

def factorize(n):
    out = []
    for p in primes_list:
        if p*p > n: break
        while n % p == 0:
            out.append(p); n //= p
    if n > 1: out.append(n)
    return out

def W_of(N):
    f = 1.0
    for p in set(factorize(N)):
        if p > 2: f *= (p-1)/(p-2)
    return N/(math.log(N)**2)*f

# ---------------- per-N counts (sampled) ----------------
def counts_for_N(N):
    """Return dict alpha->(L,G,S2,S3), plus W. Exact."""
    hi = bisect.bisect_right(primes_list, N//2)
    p = primes[1:hi].astype(np.int64)            # odd primes <= N/2
    m = N - p                                    # odd, in [N/2, N)
    im = ((m-1)//2).astype(np.int64)
    prime_m = is_prime_odd[im]
    spf = mf[im]
    G = int(prime_m.sum())
    # classify rough-at-0.25 composites into semiprime / triple
    z25 = floor_alpha(N, 0.25)
    rough25 = (spf == 0) | (spf > z25)
    comp = rough25 & ~prime_m
    semi = np.zeros(len(p), dtype=bool)
    if comp.any():
        q = m[comp] // spf[comp].astype(np.int64)
        semi[comp] = is_prime_odd[((q-1)//2).astype(np.int64)]
    triple = comp & ~semi
    out = {}
    # p=2 term (zero for N>4 in G/L/S as N-2 even, z>=2; kept exact)
    fac2 = factorize(N-2) if N > 4 else [2]
    for alpha in ALPHAS:
        z = floor_alpha(N, alpha)
        rough = (spf == 0) | (spf > z)
        L = int(rough.sum()); S2 = int((rough & semi).sum())
        S3 = int((rough & triple).sum()); g = G
        if all(f > z for f in fac2):
            L += 1
            if len(fac2) == 1: g += 1
            elif len(fac2) == 2: S2 += 1
            elif len(fac2) == 3: S3 += 1
        elif len(fac2) == 1:
            g += 1  # N=4: complement 2 prime but not rough; G counts it
        assert L == g + S2 + S3, (N, alpha, L, g, S2, S3)
        if alpha == 1.0/3.0:
            assert S3 == 0, (N, S3)
        out[alpha] = (L, g, S2, S3)
    return out, W_of(N)

# small-N brute force + identity, direct (r,s) enumeration for S
def direct_S(N):
    z = floor_alpha(N, 1.0/3.0); cnt = 0
    for r in primes_list:
        if r <= z: continue
        if r*r > N: break
        s_lo = max(r, -(-(N//2)//r)); s_hi = (N-2)//r
        lo = bisect.bisect_left(primes_list, s_lo)
        hi = bisect.bisect_right(primes_list, s_hi)
        if hi > lo:
            s = primes[lo:hi]
            p = N - r*s
            cnt += int((p == 2).sum())
            odd = (p > 2) & (p % 2 == 1)
            if odd.any():
                cnt += int(is_prime_odd[(p[odd]//2).astype(np.int64)].sum())
    return cnt

t0 = time.time()
small_mismatch = 0
for N in range(4, 2001, 2):
    out, _ = counts_for_N(N)
    if out[1.0/3.0][2] != direct_S(N):
        small_mismatch += 1
print(f"small N<=2000 direct-S mismatches={small_mismatch} {time.time()-t0:.1f}s", flush=True)

large_direct = {}
for N in [50_000_000, 99_999_998, 100_000_000]:
    t0 = time.time()
    out, W = counts_for_N(N)
    ds = direct_S(N)
    large_direct[str(N)] = {"S_direct_rs": ds, "S_from_classification": out[1.0/3.0][2],
                            "match": bool(ds == out[1.0/3.0][2]),
                            "L": out[1.0/3.0][0], "G": out[1.0/3.0][1], "W": W}
    print(f"direct S N={N}: {ds} vs {out[1.0/3.0][2]} {time.time()-t0:.1f}s", flush=True)

# ---------------- heuristic constants ----------------
def buchstab_omega(u):
    # grid integration of u*w(u) = 1 + int_2^u w(t-1) dt, w=1/t on [1,2]
    h = 0.0005
    grid = np.arange(1.0, u+h, h)
    w = np.where(grid <= 2.0, 1.0/np.maximum(grid, 1e-12), 0.0)
    # cumulative integral of w(t-1) for t>=2, marching
    cum = 0.0
    for i, t in enumerate(grid):
        if t <= 2.0: continue
        # trapezoid step using w at t-h-1 and t-1 (already computed: t-1 < t)
        def w_at(x):
            j = int(round((x-1.0)/h))
            return w[min(j, i-1)]
        cum += h*0.5*(w_at(t-h-1.0) + w_at(t-1.0))
        w[i] = (1.0 + cum)/t
    return float(w[-1])

constants = {}
for alpha in ALPHAS:
    om = buchstab_omega(1.0/alpha)
    Llim = C2*(1+math.log(2)) if alpha==1.0/3.0 else C2*om/alpha
    S2lim = C2*math.log((1-alpha)/alpha)
    constants[str(alpha)] = {
        "alpha": alpha, "buchstab_omega_1_over_alpha": om,
        "L_over_W_limit": Llim, "G_over_W_limit": C2,
        "S2_over_W_limit": S2lim, "S3_over_W_limit": Llim - C2 - S2lim}
print("constants:", json.dumps(constants, indent=1), flush=True)

# ---------------- sampled scales ----------------
rng = np.random.default_rng(SEED)
scales = [100_000, 300_000, 1_000_000, 3_000_000, 10_000_000, 30_000_000, 100_000_000]
sampled = {}
for scale in scales:
    t0 = time.time()
    n_samp = 240 if scale <= 10_000_000 else 160
    lo = int(0.9*scale)
    Ns = np.unique(rng.integers(lo//2, scale//2 + 1, size=n_samp*2))[:n_samp]*2
    rows = {str(a): {"L_W": [], "G_W": [], "S2_W": [], "S3_W": []} for a in ALPHAS}
    inv_log = []
    worst = None
    for N in Ns:
        N = int(N)
        out, W = counts_for_N(N)
        inv_log.append(1.0/math.log(N))
        for a in ALPHAS:
            L, G, S2, S3 = out[a]
            rows[str(a)]["L_W"].append(L/W); rows[str(a)]["G_W"].append(G/W)
            rows[str(a)]["S2_W"].append(S2/W); rows[str(a)]["S3_W"].append(S3/W)
        gw = out[1.0/3.0][1]/W
        if worst is None or gw < worst[1]: worst = (N, gw)
    entry = {"scale": scale, "window": [lo, scale], "n_sampled": int(len(Ns)),
             "mean_inv_logN": float(np.mean(inv_log)),
             "worst_sampled_G_W": {"N": worst[0], "G_W": worst[1]}, "alphas": {}}
    for a in ALPHAS:
        entry["alphas"][str(a)] = {}
        for k, v in rows[str(a)].items():
            v = np.array(v)
            entry["alphas"][str(a)][k] = {
                "mean": float(v.mean()), "sd": float(v.std(ddof=1)),
                "se": float(v.std(ddof=1)/math.sqrt(len(v))),
                "min": float(v.min()), "max": float(v.max())}
    sampled[str(scale)] = entry
    a3 = entry["alphas"][str(1.0/3.0)]
    print(f"scale {scale}: L/W={a3['L_W']['mean']:.4f} S/W={a3['S2_W']['mean']:.4f} "
          f"G/W={a3['G_W']['mean']:.4f} worstG/W={worst[1]:.4f}@{worst[0]} "
          f"{time.time()-t0:.1f}s", flush=True)

# ---------------- contiguous windows via block FFT ----------------
def W_window(A, B):
    N = np.arange(A, B+1, 2, dtype=np.int64)
    rem = N.copy(); factor = np.ones(len(N))
    # divide out 2s
    while True:
        mask = (rem % 2 == 0)
        if not mask.any(): break
        rem[mask] //= 2
    for ell in [p for p in primes_list if 3 <= p <= 10000]:
        i0 = ((-A) * pow(2, -1, ell)) % ell
        if i0 >= len(N): continue
        factor[i0::ell] *= (ell-1)/(ell-2)
        sub = rem[i0::ell]
        while True:
            mask = (sub % ell == 0)
            if not mask.any(): break
            sub[mask] //= ell
    big = rem > 1   # remaining prime >10^4 (product of two would exceed 1e8)
    factor[big] *= (rem[big]-1)/(rem[big]-2)
    return N/(np.log(N.astype(np.float64))**2)*factor

def conv_window(A, B, b):
    """sum_{odd prime p<=N/2} b[(N-p-1)/2] for even N in [A,B]; b bool odd-indexed."""
    count_e = (B-A)//2 + 1
    acc = np.zeros(count_e, dtype=np.int64)
    ip_limit = (A//2 + 1)//2          # odd p=2ip+1 <= A/2  <=> ip < ip_limit
    BLOCK = 1 << 21
    for i0 in range(0, ip_limit, BLOCK):
        i1 = min(ip_limit, i0+BLOCK)
        a_blk = is_prime_odd[i0:i1].astype(np.float64)
        im_lo = A//2 - 1 - (i1-1); im_hi = B//2 - 1 - i0
        b_slice = b[im_lo:im_hi+1].astype(np.float64)
        conv = convolution(a_blk, b_slice)
        start = (A//2 - 1) - i0 - im_lo
        acc += rounded(conv[start:start+count_e])
    # borderline primes A/2 < p <= B/2, direct slice-adds
    lo = bisect.bisect_right(primes_list, A//2)
    hi = bisect.bisect_right(primes_list, B//2)
    for p in primes_list[lo:hi]:
        if p == 2: continue
        n_start = max(A, 2*p)
        i_start = (n_start - A)//2
        im_start = (n_start - p - 1)//2
        acc[i_start:] += b[im_start:im_start + (count_e - i_start)]
    return acc

def rough_indicator(B, z):
    b = (mf[:B//2] > z) | (mf[:B//2] == 0)
    b[0] = False
    return b

windows_spec = [(9_900_000, 10_000_000), (19_900_000, 20_000_000),
                (49_900_000, 50_000_000), (99_800_000, 100_000_000)]
windows = {}
for A, B in windows_spec:
    t0 = time.time()
    N = np.arange(A, B+1, 2, dtype=np.int64)
    W = W_window(A, B)
    G = conv_window(A, B, is_prime_odd[:B//2])
    entry = {"A": A, "B": B, "even_count": int(len(N)),
             "mean_inv_logN": float(np.mean(1.0/np.log(N.astype(np.float64)))),
             "alphas": {}}
    gw = G/W
    entry["G_W"] = {"mean": float(gw.mean()), "sd": float(gw.std()),
                    "min": float(gw.min()), "argmin_N": int(N[int(np.argmin(gw))]),
                    "max": float(gw.max()), "argmax_N": int(N[int(np.argmax(gw))]),
                    "min_G_count": int(G.min())}
    for alpha in ALPHAS:
        # partition [A,B] by z=floor(N^alpha)
        parts = []; start = A
        while start <= B:
            z = floor_alpha(start, alpha)
            if floor_alpha(B, alpha) == z:
                parts.append((start, B, z)); break
            lo_e, hi_e = start, B   # binary search first N with larger z
            while lo_e < hi_e:
                mid = ((lo_e+hi_e)//4)*2
                if floor_alpha(mid, alpha) > z: hi_e = mid
                else: lo_e = mid + 2
            parts.append((start, lo_e-2, z)); start = lo_e
        L = np.zeros(len(N), dtype=np.int64)
        for (a2, b2, z) in parts:
            L[(a2-A)//2:(b2-A)//2+1] = conv_window(a2, b2, rough_indicator(b2, z))
        S = L - G
        lw, sw = L/W, S/W
        entry["alphas"][str(alpha)] = {
            "z_parts": [[int(a2), int(b2), int(z)] for a2, b2, z in parts],
            "L_W": {"mean": float(lw.mean()), "sd": float(lw.std()),
                    "min": float(lw.min()), "argmin_N": int(N[int(np.argmin(lw))]),
                    "max": float(lw.max())},
            "S_W": {"mean": float(sw.mean()), "sd": float(sw.std()),
                    "min": float(sw.min()), "max": float(sw.max()),
                    "argmax_N": int(N[int(np.argmax(sw))])},
            "S_over_L_max": float(np.max(S/L)),
            "min_L_minus_S_over_W": float(np.min((L-S)/W))}  # = min G/W, identity
    windows[f"[{A},{B}]"] = entry
    a3 = entry["alphas"][str(1.0/3.0)]
    print(f"window [{A},{B}]: G/W mean={entry['G_W']['mean']:.4f} min={entry['G_W']['min']:.4f}"
          f"@{entry['G_W']['argmin_N']} L/W={a3['L_W']['mean']:.4f} S/W={a3['S_W']['mean']:.4f} "
          f"maxS/W={a3['S_W']['max']:.4f} {time.time()-t0:.1f}s", flush=True)
    # verify window counts vs per-N at seeded points; W vs trial division
    idx = rng.integers(0, len(N), size=12)
    for i in idx:
        n = int(N[i]); out, w = counts_for_N(n)
        assert abs(w - W[i]) < 1e-9*w, (n, w, W[i])
        assert out[1.0/3.0][1] == int(G[i]), (n, out, G[i])
    entry["verification_points"] = 12

# ---------------- convergence fits (alpha=1/3) ----------------
# points: sampled scales <=3e6 + contiguous windows (means, mean 1/logN)
pts = []
for scale in [100_000, 300_000, 1_000_000, 3_000_000]:
    e = sampled[str(scale)]; a3 = e["alphas"][str(1.0/3.0)]
    pts.append((e["mean_inv_logN"], a3["L_W"]["mean"], a3["S2_W"]["mean"], a3["G_W"]["mean"]))
for key, e in windows.items():
    a3 = e["alphas"][str(1.0/3.0)]
    pts.append((e["mean_inv_logN"], a3["L_W"]["mean"], a3["S_W"]["mean"], e["G_W"]["mean"]))
pts.sort()
fits = {}
limits = {"L_W": constants[str(1.0/3.0)]["L_over_W_limit"],
          "S_W": constants[str(1.0/3.0)]["S2_over_W_limit"], "G_W": C2}
for j, name in enumerate(["L_W", "S_W", "G_W"], start=1):
    x = np.array([p[0] for p in pts]); y = np.array([p[j] for p in pts])
    slope_fixed = float(np.sum((y-limits[name])*x)/np.sum(x*x))
    A_mat = np.vstack([np.ones_like(x), x]).T
    coef, *_ = np.linalg.lstsq(A_mat, y, rcond=None)
    fits[name] = {"limit": limits[name], "slope_fixed_intercept": slope_fixed,
                  "rel_slope_fixed": slope_fixed/limits[name],
                  "free_intercept": float(coef[0]), "free_slope": float(coef[1]),
                  "points": [[float(p[0]), float(p[j])] for p in pts]}
print("fits:", json.dumps(fits, indent=1), flush=True)

# predicted 1/logN coefficients from integral expansion (alpha=1/3)
# G/W = C2[1 + 2/logN + O(1/log^2)]  (derived in report)
# S/W = C2[ln2 + (2/logN) int_{1/3}^{1/2} (a + b/(1-u))/(u(1-u)) du + ...]
a_c = 0.5 + math.log(2)/2          # int_0^{1/2} -log t dt = 1/2 + (ln2)/2
b_c = 1.0 - a_c                    # int_0^{1/2} -log(1-t) dt
us = np.linspace(1/3, 0.5, 200001)
integrand = (a_c + b_c/(1-us))/(us*(1-us))
I_S = float(np.trapz(integrand, us))
endpoint_loss = 2*(0.5-0.5*math.log(2))  # r<=s endpoint, in I_S units x logN
pred = {"G_rel_slope": 2.0, "S_slope_abs_naive_no_endpoint": C2*2*I_S,
        "S_rel_slope_naive_no_endpoint": 2*I_S/math.log(2), "I_S": I_S,
        "endpoint_loss_coeff": endpoint_loss,
        "S_slope_abs_corrected": C2*2*I_S - 2*C2*endpoint_loss,
        "S_rel_slope_corrected": 2*I_S/math.log(2) - endpoint_loss/(math.log(2)/2),
        "L_slope_abs_corrected": 2*C2 + C2*2*I_S - 2*C2*endpoint_loss}
print("predicted slopes:", pred, flush=True)


# finite-N integral predictions (correct r<=s region) at window scales
def integral_pred(N):
    logN = math.log(N)
    # G: 2*C2 * int_{2/N}^{1/2} dv/((1+log v/logN)(1+log(1-v)/logN))
    v = np.unique(np.concatenate([np.linspace(2/N,0.5,20001),
                                  np.logspace(math.log10(2/N),math.log10(0.5),4000)]))
    g_int = np.trapz(1.0/((1+np.log(v)/logN)*(1+np.log(1-v)/logN)), v)
    G_pred = 2*C2*g_int
    # S: 2*C2 * int_{1/3}^{1/2} du/u int_{2/N}^{tmax(u)} dt/
    #      (((1-u)+log(1-t)/logN)(1+log t/logN)), tmax=min(1/2,1-exp((2u-1)logN))
    u = np.linspace(1/3,0.5,1201)
    t = np.unique(np.concatenate([np.linspace(2/N,0.5,4001),
                                  np.logspace(math.log10(2/N),math.log10(0.5),2000)]))
    tmax = np.minimum(0.5, 1-np.exp((2*u-1)*logN))
    # integrand matrix (u,t); zero where t>tmax
    denom = ((1-u)[:,None] + np.log(1-t)[None,:]/logN) * (1 + np.log(t)[None,:]/logN)
    integ = np.where(t[None,:] <= tmax[:,None], 1.0/(u[:,None]*denom), 0.0)
    s_int = np.trapz(np.trapz(integ, t, axis=1), u)
    return {"N": N, "G_W_pred_integral": float(G_pred),
            "S_W_pred_integral": float(2*C2*s_int),
            "L_W_pred_integral": float(G_pred + 2*C2*s_int)}
integral_preds = {}
for key, e in windows.items():
    Nm = int(math.sqrt(e["A"]*e["B"]))
    integral_preds[key] = integral_pred(Nm)
    print("integral pred", key, integral_preds[key], flush=True)

# quadratic-in-1/logN fits ratio = limit*(1+c1*x+c2*x^2), x=1/logN
quad_fits = {}
for j, name in enumerate(["L_W","S_W","G_W"], start=1):
    x = np.array([p[0] for p in pts]); y = np.array([p[j] for p in pts])/limits[name]-1
    A_mat = np.vstack([x, x*x]).T
    coef, *_ = np.linalg.lstsq(A_mat, y, rcond=None)
    quad_fits[name] = {"c1": float(coef[0]), "c2": float(coef[1]),
                       "max_resid_rel": float(np.max(np.abs(y - A_mat@coef)))}
print("quad fits:", quad_fits, flush=True)


# diagnostic: rough-semiprime density in [5e7,1e8] vs integral (pi<li bias at r scale)
def semiprime_diagnostic(N=100_000_000):
    z=floor_alpha(N,1.0/3.0); logN=math.log(N)
    m=np.arange(N//2+1,N,2,dtype=np.int64); im=(m-1)//2
    spf=mf[im]; prime_m=is_prime_odd[im]
    rough=(spf==0)|(spf>z); comp=rough&~prime_m
    q=m[comp]//spf[comp].astype(np.int64)
    semi=np.zeros(len(m),dtype=bool); semi[comp]=is_prime_odd[(q-1)//2]
    us=np.linspace(1/3,0.5,2001); t=np.linspace(0,0.5,2001)
    tmax=np.minimum(0.5,1-np.exp((2*us-1)*logN))
    integ=np.where(t[None,:]<=tmax[:,None],
                   1.0/(us[:,None]*((1-us)[:,None]*logN+np.log(1-t)[None,:])),0.0)
    pred=N*np.trapz(np.trapz(integ,t,axis=1),us)
    # pi(x) vs li(x) at r scales
    from scipy.special import expi
    pi_li={}
    for x in [464,1000,3000,10000,100000000]:
        pi_x=int(np.searchsorted(primes,x,side='right'))
        li_x=float(expi(math.log(x)))  # li(x)=Ei(log x), offset negligible here
        pi_li[str(x)]={"pi":pi_x,"li_approx":li_x,"pi_over_li":pi_x/li_x}
    return {"N":N,"z":z,"rough_semiprime_in_half_interval":int(semi.sum()),
            "integral_pred":float(pred),"obs_over_pred":float(semi.sum()/pred),
            "density_times_logN":float(semi.sum()/(N/2)*logN),
            "ln2":math.log(2),"pi_vs_li":pi_li}
diagnostic=semiprime_diagnostic()
print("diagnostic:",diagnostic,flush=True)

out = {"metadata": {"max_n": MAXN, "seed": SEED, "alphas": ALPHAS,
                    "max_fft_rounding_deviation": MAX_ROUND_DEV,
                    "note": "windows are contiguous but not exhaustive to 1e8"},
       "constants": constants,
       "verification": {"small_N_le_2000_direct_S_mismatches": small_mismatch,
                        "large_direct_S": large_direct,
                        "identity_asserted_every_sampled_N_and_alpha": True},
       "sampled": sampled, "windows": windows,
       "convergence_fits_alpha_1_3": fits, "predicted_slopes": pred,
       "integral_predictions": integral_preds, "quad_fits_rel": quad_fits,
       "semiprime_diagnostic": diagnostic}
path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "separation-data.json")
with open(path, "w") as f:
    json.dump(out, f, indent=1)
print("wrote", path, flush=True)
