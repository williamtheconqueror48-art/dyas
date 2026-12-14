#!/usr/bin/env python3
"""DYAS fourth-moment compute (13 Dec 2026).

f(N) = Lscript(N)/W(N), N even,
  Lscript(N) = sum_{p<=N/2 prime} rho_N(N-p) lambda(N-p),
  rho_N(m) = 1 iff lpf(m) > N^(1/3) (real cube root),
  W(N) = N/log^2(N) * prod_{odd l|N} (l-1)/(l-2).
Since lpf(m) prime, rho_N(m)=1 iff lpf(m) > t, t = largest prime <= N^(1/3);
then Omega(m)<=2, so with G=#{p: N-p prime},
S=#{p: N-p composite, lpf(N-p)>t}, Lscript = S-G exactly.
Heuristic f0 = C2*(ln2-1) = -0.2025725... [HEURISTIC].

Method: exact counts for ALL evens in contiguous windows
[X, X+2H-2], H=50000, X=1e6,1e7,1e8,1e9 (1e9 contiguous, stronger
than sampled), plus supplementary blocks at 0.91X/0.94X/0.97X. Segmented odd-only sieve stored as packed bits
(primality + S-indicator per t value); block-FFT convolution
segment extraction for G, S and independently for Lscript via the
d(m)=S_ind(m)-G_ind(m) kernel, so L=S-G is checked on every row.
Boundary primes p in (X/2, N/2] added directly. Direct-count
verification (chunked bitset correlation, no FFT) on a deterministic
subset per scale + prior objective-compute rows where t matches.
Labels: counts/statistics for the stated windows VERIFIED-TO-BOUND;
f0, scaling extrapolation HEURISTIC. Goldbach/separation NOT proved.
Outputs: fourth-moment-data.json, fourth-moment-rows.npz.
"""
import json, math, os, sys, time
import numpy as np
from scipy import fft as spfft
from scipy import stats

HERE = os.path.dirname(os.path.abspath(__file__))
C2 = 0.6601618158468696
F0 = C2 * (math.log(2.0) - 1.0)
SCALES = [(10**6, 50000), (10**7, 50000), (10**8, 50000), (10**9, 50000)]
SUPP_FRACS = [0.91, 0.94, 0.97]   # supplementary contiguous blocks, same H
BLOCK_J = 131072          # p-index block for convolution
SIEVE_BLOCK = 1 << 24     # odd indices per sieve block (multiple of 8)
DELTAS = [0.0005, 0.001, 0.002, 0.005, 0.01, 0.02, 0.05]

def primes_upto(n):
    c = np.ones(n + 1, dtype=bool); c[:2] = False
    for i in range(2, int(n**0.5) + 1):
        if c[i]: c[i*i::i] = False
    return np.flatnonzero(c).tolist()

def floor_cuberoot(n):
    z = int(round(n ** (1.0/3.0)))
    while (z+1)**3 <= n: z += 1
    while z**3 > n: z -= 1
    return z

PRIMES_40K = primes_upto(40000)
def t_of_N(N):
    z = floor_cuberoot(N)
    t = 0
    for p in PRIMES_40K:
        if p <= z: t = p
        else: break
    return t, z

# ---------------------------------------------------------------- sieve
def sieve_packed(X, H, t_values):
    """Packed bits over odd index i (value 2i+1), i < (X+2H)//2.
    Returns (packed_prime, {t: packed_S}). S bits only filled for
    values >= 0.45X (all m needed satisfy m >= ~0.485X)."""
    max_val = X + 2*H
    n_odd = max_val // 2
    nbytes = (n_odd + 7) // 8
    packed_prime = np.zeros(nbytes, dtype=np.uint8)
    packed_S = {t: np.zeros(nbytes, dtype=np.uint8) for t in t_values}
    small = [p for p in PRIMES_40K if p > 2 and p*p <= max_val]
    s_floor = int(0.45 * X)
    for i0 in range(0, n_odd, SIEVE_BLOCK):
        i1 = min(n_odd, i0 + SIEVE_BLOCK)
        ln = i1 - i0
        v_lo, v_hi = 2*i0 + 1, 2*(i1-1) + 1
        comp = np.zeros(ln, dtype=bool)
        if i0 == 0: comp[0] = True            # value 1
        for p in small:
            start = max(p*p, ((v_lo + p - 1)//p) * p)
            if start % 2 == 0: start += p
            if start < p*p: start = p*p
            if start > v_hi: continue
            comp[(start-1)//2 - i0 :: p] = True
        packed_prime[i0//8 : i0//8 + (ln+7)//8] = np.packbits(~comp)
        if v_hi >= s_floor:
            for t in t_values:
                smallfac = np.zeros(ln, dtype=bool)
                for p in PRIMES_40K:
                    if p == 2: continue
                    if p > t: break
                    start = ((v_lo + p - 1)//p) * p
                    if start % 2 == 0: start += p
                    if start > v_hi: continue
                    smallfac[(start-1)//2 - i0 :: p] = True
                s_ind = comp & ~smallfac
                if i0 == 0: s_ind[0] = False
                packed_S[t][i0//8 : i0//8 + (ln+7)//8] = np.packbits(s_ind)
    return packed_prime, packed_S

def unpack_seg(packed, i_lo, i_hi):
    """uint8 0/1 array for bit indices [i_lo, i_hi)."""
    b_lo = i_lo // 8
    bits = np.unpackbits(packed[b_lo:(i_hi+7)//8])
    off = i_lo - b_lo*8
    return bits[off:off + (i_hi - i_lo)]

def bit_lookup(packed, idx):
    idx = np.asarray(idx, dtype=np.int64)
    return (packed[idx//8] >> (7 - (idx % 8)).astype(np.uint8)) & 1

def bit_at(packed, i):
    return int((packed[i//8] >> (7 - (i % 8))) & 1)

# ---------------------------------------------------------------- convolution
def conv_segment(packed_prime, packed_s, X, k0, k1):
    """G,S,L for N=X+2k, k in [k0,k1), fixed t (packed_s).
    a_j = prime(2j+1), j<=Jmax (p<=X/2); output index q=X/2-1+k,
    c[q]=sum_j a_j b[q-j]. Block extraction conv[blen-1:blen-1+Hseg].
    Boundary p in (X/2,N/2] added directly."""
    Hseg = k1 - k0
    q0 = X//2 - 1 + k0
    Jmax = (X//2 - 1)//2
    G = np.zeros(Hseg); S = np.zeros(Hseg); L = np.zeros(Hseg)
    need = 2*BLOCK_J + Hseg
    size = int(spfft.next_fast_len(need))
    max_dev = 0.0; nblocks = 0
    for j0 in range(0, Jmax + 1, BLOCK_J):
        blen = min(BLOCK_J, Jmax + 1 - j0)
        a = unpack_seg(packed_prime, j0, j0+blen).astype(np.float64)
        if a.sum() == 0: continue
        nblocks += 1
        i_lo = q0 - (j0 + blen - 1)
        i_hi = q0 + Hseg - j0          # exclusive; i_max = q0+Hseg-1-j0
        assert i_lo >= 0, (X, j0, i_lo)
        bG = unpack_seg(packed_prime, i_lo, i_hi).astype(np.float64)
        bS = unpack_seg(packed_s, i_lo, i_hi).astype(np.float64)
        Fa = spfft.rfft(a, n=size)
        for b, out in ((bG, G), (bS, S), (bS - bG, L)):
            conv = spfft.irfft(Fa * spfft.rfft(b, n=size), n=size)
            seg = conv[blen-1:blen-1+Hseg]
            max_dev = max(max_dev, float(np.max(np.abs(seg - np.rint(seg)))))
            out += seg
    # boundary primes p = X/2 + d, 1<=d<=k, p prime
    for d in range(1, k1):
        p = X//2 + d
        if p % 2 == 0: continue
        if not bit_at(packed_prime, (p-1)//2): continue
        ks = np.arange(max(k0, d), k1)
        if ks.size == 0: continue
        m = X + 2*ks - p
        idx = (m - 1)//2
        g = bit_lookup(packed_prime, idx).astype(np.float64)
        s = bit_lookup(packed_s, idx).astype(np.float64)
        G[ks-k0] += g; S[ks-k0] += s; L[ks-k0] += s - g
    Gi, Si, Li = (np.rint(v).astype(np.int64) for v in (G, S, L))
    final_dev = max(float(np.max(np.abs(G-Gi))), float(np.max(np.abs(S-Si))),
                    float(np.max(np.abs(L-Li))))
    return Gi, Si, Li, dict(fft_size=size, n_blocks=nblocks,
                            max_block_fft_dev=max_dev, max_final_dev=final_dev)

def direct_count(packed_prime, packed_s, N):
    """Chunked exact count, no FFT. p odd prime <= N/2."""
    n = N//2
    J = (n - 1)//2
    G = S = 0
    CH = 1 << 23
    for j0 in range(0, J + 1, CH):
        j1 = min(J + 1, j0 + CH)
        a = unpack_seg(packed_prime, j0, j1).astype(bool)
        if not a.any(): continue
        bG = unpack_seg(packed_prime, n-j1, n-j0)[::-1].astype(bool)
        bS = unpack_seg(packed_s, n-j1, n-j0)[::-1].astype(bool)
        G += int(np.sum(a & bG)); S += int(np.sum(a & bS))
    return G, S, S - G

# ---------------------------------------------------------------- W factors
def prod_and_omega(Ns):
    Ns = np.asarray(Ns, dtype=np.int64)
    prod = np.ones(Ns.size); omega = np.zeros(Ns.size, dtype=np.int64)
    x = Ns.copy()
    # remove 2s
    while True:
        ev = (x % 2 == 0)
        if not ev.any(): break
        x[ev] //= 2
    lim = int(math.isqrt(int(Ns.max()))) + 1
    for p in PRIMES_40K:
        if p == 2: continue
        if p > lim: break
        idx = np.flatnonzero(x % p == 0)
        if idx.size == 0: continue
        prod[idx] *= (p - 1.0)/(p - 2.0); omega[idx] += 1
        while idx.size:
            x[idx] //= p
            idx = idx[x[idx] % p == 0]
    rest = x > 1
    assert np.all(x[rest] > 2)
    prod[rest] *= (x[rest] - 1.0)/(x[rest] - 2.0); omega[rest] += 1
    return prod, omega

def prod_bruteforce(N):
    prod, x, p = 1.0, N, 2
    while p*p <= x:
        if x % p == 0:
            if p > 2: prod *= (p-1.0)/(p-2.0)
            while x % p == 0: x //= p
        p += 1 if p == 2 else 2
    if x > 2: prod *= (x-1.0)/(x-2.0)
    return prod

# ---------------------------------------------------------------- analysis
def moments(f, centre):
    d = f - centre
    d2 = d*d
    return dict(mu2=float(np.mean(d2)), mu3=float(np.mean(d2*d)),
                mu4=float(np.mean(d2*d2)),
                mu4_plus=float(np.mean(np.maximum(d, 0.0)**4)),
                mu8=float(np.mean(d2**4)))

def analyse(X, H, Ns, G, S, L, W, omega):
    f = L / W
    mean = float(f.mean()); sd = float(f.std())   # population sd
    x_mean = float(Ns.mean()); x_geo = float(np.exp(np.mean(np.log(Ns.astype(float)))))
    lg = math.log(x_geo)
    m_mean = moments(f, mean); m_f0 = moments(f, F0)
    kurt = m_mean["mu4"] / m_mean["mu2"]**2
    # block variability + block SE for mu4/mu2 (blocks of 1000 evens)
    blocks = {}
    for bs in (1000, 5000, 10000):
        nb = H // bs
        fb = f[:nb*bs].reshape(nb, bs)
        bmean = fb.mean(axis=1)
        bmu4_glob = np.mean((fb - mean)**4, axis=1)
        bmu4_own = np.mean((fb - bmean[:, None])**4, axis=1)
        def summ(v):
            return dict(median=float(np.median(v)), q1=float(np.quantile(v, .25)),
                        q3=float(np.quantile(v, .75)), min=float(v.min()),
                        max=float(v.max()), mean=float(v.mean()),
                        cv=float(v.std()/v.mean()) if v.mean() != 0 else None,
                        max_over_median=float(v.max()/np.median(v)))
        blocks[str(bs)] = dict(n_blocks=int(nb), block_mean=summ(bmean),
                               block_mu4_global_centre=summ(bmu4_glob),
                               block_mu4_own_centre=summ(bmu4_own),
                               block_mean_sd=float(bmean.std()),
                               iid_block_mean_sd_pred=float(sd/math.sqrt(bs)))
    bmu4 = np.mean((f.reshape(H//1000, 1000) - mean)**4, axis=1)
    bmu2 = np.mean((f.reshape(H//1000, 1000) - mean)**2, axis=1)
    se_mu4_block = float(bmu4.std(ddof=1)/math.sqrt(len(bmu4)))
    se_mu2_block = float(bmu2.std(ddof=1)/math.sqrt(len(bmu2)))
    se_mu4_naive = float(math.sqrt(max(m_mean["mu8"] - m_mean["mu4"]**2, 0.0)/H))
    # autocorrelation
    fc = f - mean; var = float(np.mean(fc*fc))
    autocorr = {str(lag): float(np.mean(fc[:-lag]*fc[lag:])/var)
                for lag in (1, 2, 3, 5, 10, 20, 50, 100)}
    # exceptions
    exc = []
    for delta in DELTAS:
        row = dict(delta=delta)
        for name, e in (("e_mean", f-mean), ("e_f0", f-F0)):
            cnt = int(np.sum(e > delta))
            row[name] = dict(count=cnt, frac=cnt/H)
        row["markov_frac_mu4plus_mean"] = m_mean["mu4_plus"]/delta**4
        row["gauss_tail_frac"] = float(stats.norm.sf(delta/sd))
        exc.append(row)
    exc_sd = []
    for c in (1, 2, 3, 4, 5):
        cnt = int(np.sum(f - mean > c*sd))
        exc_sd.append(dict(c=c, delta=float(c*sd), count=cnt, frac=cnt/H,
                           gauss_tail_frac=float(stats.norm.sf(c)),
                           markov_frac=m_mean["mu4_plus"]/(c*sd)**4))
    # omega classes
    om = {}
    for v in sorted(set(omega.tolist())):
        sel = omega == v
        if sel.sum() >= 30:
            om[str(v)] = dict(count=int(sel.sum()), mean_f=float(f[sel].mean()),
                              sd_f=float(f[sel].std()))
    # within-omega pooled moments (centred at group mean)
    d_within = f.copy()
    for v in set(omega.tolist()):
        sel = omega == v
        d_within[sel] = f[sel] - f[sel].mean()
    within = dict(mu2=float(np.mean(d_within**2)), mu4=float(np.mean(d_within**4)))
    within["kurtosis"] = within["mu4"]/within["mu2"]**2
    qs = np.quantile(f, [0.001, 0.01, 0.05, 0.25, 0.5, 0.75, 0.95, 0.99, 0.999])
    imax, imin = int(np.argmax(f)), int(np.argmin(f))
    return dict(
        X=X, H=H, window=[int(Ns[0]), int(Ns[-1])], n_evens=int(H),
        x_mean=x_mean, x_geo=x_geo, log_x_geo=lg,
        mean_f=mean, sd_f=sd, bias_mean_minus_f0=mean-F0,
        bias_times_logx=(mean-F0)*lg,
        min_f=float(f[imin]), argmin_N=int(Ns[imin]),
        max_f=float(f[imax]), argmax_N=int(Ns[imax]),
        quantiles=dict(zip(["q001","q01","q05","q25","median","q75","q95","q99","q999"],
                           [float(q) for q in qs])),
        moments_centre_mean=m_mean, moments_centre_f0=m_f0,
        kurtosis=float(kurt), excess_kurtosis=float(kurt-3.0),
        mu4_over_3mu2sq=float(m_mean["mu4"]/(3*m_mean["mu2"]**2)),
        mu4plus_over_mu4=float(m_mean["mu4_plus"]/m_mean["mu4"]),
        C2_const_mu2_x_over_log2x=float(m_mean["mu2"]*x_geo/lg**2),
        C4_const_mu4_x2_over_log4x=float(m_mean["mu4"]*x_geo**2/lg**4),
        C4plus_const=float(m_mean["mu4_plus"]*x_geo**2/lg**4),
        mu4_times_x=float(m_mean["mu4"]*x_geo),
        mu4plus_times_x=float(m_mean["mu4_plus"]*x_geo),
        eta_eff_mu4x=float(-math.log(m_mean["mu4"]*x_geo)/lg),
        margin_vs_x_minus_quarter=float(x_geo**-0.25/(m_mean["mu4"]*x_geo)),
        margin_vs_x_minus_half=float(x_geo**-0.5/(m_mean["mu4"]*x_geo)),
        se_mu4_block1000=se_mu4_block, se_mu4_rel_block=se_mu4_block/m_mean["mu4"],
        se_mu2_block1000=se_mu2_block, se_mu2_rel_block=se_mu2_block/m_mean["mu2"],
        se_mu4_naive_iid=se_mu4_naive,
        autocorr=autocorr, blocks=blocks, exceptions=exc,
        exceptions_sd_units=exc_sd, omega_odd_classes=om,
        within_omega=within,
        mean_G=float(G.mean()), mean_S=float(S.mean()), mean_L=float(L.mean()),
        mean_W=float(W.mean()))

def scaling_fits(per):
    xs = np.array([p["x_geo"] for p in per]); lxs = np.log(xs)
    out = {}
    for key, get in (("mu4_mean", lambda p: p["moments_centre_mean"]["mu4"]),
                     ("mu4plus_mean", lambda p: p["moments_centre_mean"]["mu4_plus"]),
                     ("mu2_mean", lambda p: p["moments_centre_mean"]["mu2"]),
                     ("mu4_f0", lambda p: p["moments_centre_f0"]["mu4"]),
                     ("mu2_f0", lambda p: p["moments_centre_f0"]["mu2"])):
        ys = np.array([get(p) for p in per]); lys = np.log(ys)
        slope, intercept = np.polyfit(lxs, lys, 1)
        slope3, intercept3 = np.polyfit(lxs[1:], lys[1:], 1)
        out[key] = dict(
            pairwise_exponents=[float((lys[i+1]-lys[i])/(lxs[i+1]-lxs[i]))
                                for i in range(len(xs)-1)],
            ols_slope_all4=float(slope), ols_intercept_all4=float(intercept),
            ols_slope_top3=float(slope3))
    # residual slope of log C4 vs log x (0 = pure log^4/x^2)
    c4 = np.array([p["C4_const_mu4_x2_over_log4x"] for p in per])
    out["logC4_slope_all4"] = float(np.polyfit(lxs, np.log(c4), 1)[0])
    out["logC4_slope_top3"] = float(np.polyfit(lxs[1:], np.log(c4[1:]), 1)[0])
    c2 = np.array([p["C2_const_mu2_x_over_log2x"] for p in per])
    out["logC2_slope_all4"] = float(np.polyfit(lxs, np.log(c2), 1)[0])
    return out

def scaling_generic(entries):
    """entries: list of dicts x_geo, mu2, mu4, mu4_plus, mu2_f0, mu4_f0."""
    xs = np.array([e["x_geo"] for e in entries]); lxs = np.log(xs); out = {}
    for key in ("mu4", "mu4_plus", "mu2", "mu4_f0", "mu2_f0"):
        if any(e.get(key) is None for e in entries): continue
        ys = np.array([e[key] for e in entries]); lys = np.log(ys)
        out[key] = dict(
            pairwise_exponents=[float((lys[i+1]-lys[i])/(lxs[i+1]-lxs[i]))
                                for i in range(len(xs)-1)],
            ols_slope_all4=float(np.polyfit(lxs, lys, 1)[0]),
            ols_slope_top3=float(np.polyfit(lxs[1:], lys[1:], 1)[0]))
    c4 = np.array([e["mu4"]*e["x_geo"]**2/math.log(e["x_geo"])**4 for e in entries])
    out["C4_consts"] = [float(v) for v in c4]
    out["logC4_slope_all4"] = float(np.polyfit(lxs, np.log(c4), 1)[0])
    out["logC4_slope_top3"] = float(np.polyfit(lxs[1:], np.log(c4[1:]), 1)[0])
    c2 = np.array([e["mu2"]*e["x_geo"]/math.log(e["x_geo"])**2 for e in entries])
    out["C2_consts"] = [float(v) for v in c2]
    return out

def pooled_stats(blocks):
    """blocks: list of (stats_d, rows) for one scale. Pooled centred at
    pooled mean (phase/location-inclusive) and within-block centred."""
    fs = [r["f"] for _, r in blocks]; Ns = np.concatenate([r["Ns"] for _, r in blocks])
    f = np.concatenate(fs); mean = float(f.mean())
    x_geo = float(np.exp(np.mean(np.log(Ns.astype(float))))); lg = math.log(x_geo)
    m = moments(f, mean); mf0 = moments(f, F0)
    d_within = np.concatenate([x - x.mean() for x in fs])
    w_mu2 = float(np.mean(d_within**2)); w_mu4 = float(np.mean(d_within**4))
    bmeans = [float(x.mean()) for x in fs]
    bmu4 = [float(np.mean((x-x.mean())**4)) for x in fs]
    bmu2 = [float(np.mean((x-x.mean())**2)) for x in fs]
    return dict(n_evens=int(f.size), n_blocks=len(fs), x_geo=x_geo, log_x_geo=lg,
                mean_f=mean, sd_f=float(f.std()), bias_mean_minus_f0=mean-F0,
                moments_centre_mean=m, moments_centre_f0=mf0,
                kurtosis=float(m["mu4"]/m["mu2"]**2),
                mu4plus_over_mu4=float(m["mu4_plus"]/m["mu4"]),
                C2_const=float(m["mu2"]*x_geo/lg**2),
                C4_const=float(m["mu4"]*x_geo**2/lg**4),
                mu4_times_x=float(m["mu4"]*x_geo),
                eta_eff_mu4x=float(-math.log(m["mu4"]*x_geo)/lg),
                within_block=dict(mu2=w_mu2, mu4=w_mu4, kurtosis=w_mu4/w_mu2**2,
                                  C2_const=float(w_mu2*x_geo/lg**2),
                                  C4_const=float(w_mu4*x_geo**2/lg**4)),
                block_means=bmeans, block_mean_range=float(max(bmeans)-min(bmeans)),
                block_mean_sd=float(np.std(bmeans)),
                block_mu2=bmu2, block_mu4=bmu4,
                block_mu4_cv_across_locations=float(np.std(bmu4)/np.mean(bmu4)),
                block_mu4_max_over_min=float(max(bmu4)/min(bmu4)),
                min_f=float(f.min()), max_f=float(f.max()))

def prior_wide_sampled():
    """Moments from prior objective-compute random_even rows, N in [0.9X,X]
    (phase-inclusive sampled estimate; reuse, not recomputed here)."""
    import csv
    path = os.path.join(HERE, "objective-compute-rows.tsv")
    rows = list(csv.DictReader(open(path), delimiter="\t"))
    out = []
    for lab, X in (("1e6",10**6),("1e7",10**7),("1e8",10**8),("1e9",10**9)):
        r = [x for x in rows if x["scale"] == lab and x["class"] == "random_even"]
        f = np.array([int(x["Lscript"])/float(x["W"]) for x in r])
        N = np.array([int(x["N"]) for x in r], dtype=float)
        x_geo = float(np.exp(np.mean(np.log(N)))); lg = math.log(x_geo)
        m = moments(f, float(f.mean())); mf0 = moments(f, F0)
        # phase bins u=(N^(1/3)-t)/(t_next-t)
        bins = []
        us = []
        for x, nn in zip(r, N):
            t = int(x["t"]); tn = next(p for p in PRIMES_40K if p > t)
            us.append((nn**(1.0/3.0)-t)/(tn-t))
        us = np.array(us)
        for lo in (0.0, 0.2, 0.4, 0.6, 0.8):
            sel = (us >= lo) & (us < lo+0.2)
            bins.append(dict(u_lo=lo, n=int(sel.sum()),
                             mean_f=float(f[sel].mean()) if sel.any() else None,
                             sd_f=float(f[sel].std()) if sel.any() else None))
        out.append(dict(scale=lab, X=X, n=int(f.size),
                        window=[int(N.min()), int(N.max())], x_geo=x_geo,
                        mean_f=float(f.mean()), sd_f=float(f.std()),
                        moments_centre_mean=m, moments_centre_f0=mf0,
                        kurtosis=float(m["mu4"]/m["mu2"]**2),
                        C2_const=float(m["mu2"]*x_geo/lg**2),
                        C4_const=float(m["mu4"]*x_geo**2/lg**4),
                        mu4_times_x=float(m["mu4"]*x_geo),
                        eta_eff_mu4x=float(-math.log(m["mu4"]*x_geo)/lg),
                        phase_bins=bins,
                        phase_bin_mean_range=float(max(b["mean_f"] for b in bins if b["mean_f"] is not None)
                                                   - min(b["mean_f"] for b in bins if b["mean_f"] is not None))))
    return out


def prior_phase_regression():
    """Regress prior wide-sampled f on phase u=(N^(1/3)-t)/(t_next-t)
    and alpha=log t/log N (sawtooth quantification)."""
    import csv
    rows = list(csv.DictReader(open(os.path.join(HERE, "objective-compute-rows.tsv")),
                                delimiter="\t"))
    out = []
    for lab, X in (("1e6",10**6),("1e7",10**7),("1e8",10**8),("1e9",10**9)):
        r = [x for x in rows if x["scale"] == lab and x["class"] == "random_even"]
        f = np.array([int(x["Lscript"])/float(x["W"]) for x in r])
        N = np.array([int(x["N"]) for x in r], dtype=float)
        t = np.array([int(x["t"]) for x in r], dtype=float)
        alpha = np.log(t)/np.log(N)
        u = np.array([(nn**(1.0/3.0)-tt)/(next(p for p in PRIMES_40K if p > tt)-tt)
                      for nn, tt in zip(N, t)])
        entry = dict(scale=lab, X=X, n=int(f.size),
                     alpha_sd=float(alpha.std()), corr_f_alpha=float(np.corrcoef(f, alpha)[0,1]),
                     corr_f_u=float(np.corrcoef(f, u)[0,1]))
        for name, Xd in (("u", np.c_[np.ones(len(f)), u]),
                         ("u_logN", np.c_[np.ones(len(f)), u, np.log(N)-np.log(N).mean()]),
                         ("alpha", np.c_[np.ones(len(f)), alpha-1.0/3.0])):
            beta, *_ = np.linalg.lstsq(Xd, f, rcond=None)
            resid = f - Xd @ beta
            entry[name] = dict(beta=[float(b) for b in beta],
                               resid_sd=float(resid.std()),
                               resid_mu4=float(np.mean(resid**4)),
                               resid_kurtosis=float(np.mean(resid**4)/np.mean(resid**2)**2))
        entry["sawtooth_amplitude_A_u_logN_slope"] = entry["u_logN"]["beta"][1]
        entry["A_times_t_typ"] = float(entry["u_logN"]["beta"][1] * X**(1.0/3.0))
        out.append(entry)
    return out

# ---------------------------------------------------------------- main
def run_scale(X, H):
    t_start = time.time()
    Ns = X + 2*np.arange(H, dtype=np.int64)
    ts = [t_of_N(int(N))[0] for N in Ns]
    # segments of constant t
    segs = []; k0 = 0
    for k in range(1, H+1):
        if k == H or ts[k] != ts[k0]:
            segs.append((k0, k, ts[k0])); k0 = k
    t_values = sorted(set(ts))
    print(f"X={X} H={H} window [{Ns[0]},{Ns[-1]}] t segments {segs}", flush=True)
    packed_prime, packed_S = sieve_packed(X, H, t_values)
    print(f"  sieve {time.time()-t_start:.1f}s", flush=True)
    G = np.zeros(H, dtype=np.int64); S = np.zeros(H, dtype=np.int64)
    L = np.zeros(H, dtype=np.int64); conv_info = []
    for (a, b, t) in segs:
        g, s, l, info = conv_segment(packed_prime, packed_S[t], X, a, b)
        G[a:b], S[a:b], L[a:b] = g, s, l
        info.update(segment=[a, b], t=t); conv_info.append(info)
        print(f"  conv seg [{a},{b}) t={t} {time.time()-t_start:.1f}s {info}", flush=True)
    identity_max = int(np.max(np.abs(L - (S - G))))
    assert identity_max == 0 and np.all(G >= 0) and np.all(S >= 0)
    prod, omega = prod_and_omega(Ns)
    W = Ns / np.log(Ns.astype(float))**2 * prod
    # direct-count verification subset
    idxs = sorted(set([0, 1, H//3, H//2, H-2, H-1] +
                      list(range(0, H, 9999)) +
                      [int(np.argmax(L/W)), int(np.argmin(L/W))]))
    ver = []
    for i in idxs:
        N = int(Ns[i]); t = ts[i]
        g, s, l = direct_count(packed_prime, packed_S[t], N)
        ok = (g == G[i] and s == S[i] and l == L[i])
        ver.append(dict(N=N, t=t, G=int(G[i]), S=int(S[i]), L=int(L[i]), ok=bool(ok)))
        assert ok, (N, g, G[i], s, S[i])
    # prior-row cross-checks where t matches a sieved t and N/2 >= 0.45X
    prior = {99999998: (463, 274787, 179172), 9702212: (211, 30441, 20264)}
    prior_checks = []
    for N, (t, g0, s0) in prior.items():
        if t in packed_S and N//2 >= int(0.45*X) and N <= X + 2*H:
            g, s, l = direct_count(packed_prime, packed_S[t], N)
            prior_checks.append(dict(N=N, t=t, G=g, S=s, L=l,
                                     prior_G=g0, prior_S=s0,
                                     ok=bool(g == g0 and s == s0)))
            assert g == g0 and s == s0
    # W spot checks
    w_checks = []
    for i in (0, H//2, H-1):
        pb = prod_bruteforce(int(Ns[i]))
        w_checks.append(dict(N=int(Ns[i]), prod=float(prod[i]), prod_brute=pb,
                             abs_diff=abs(float(prod[i])-pb)))
        assert abs(float(prod[i])-pb) < 1e-12
    stats_d = analyse(X, H, Ns, G, S, L, W, omega)
    # within-t-segment pooled moments (removes sawtooth jumps between segments)
    f_arr = L / W; d_within_seg = f_arr.copy(); seg_stats = []
    for a, b, t in segs:
        d_within_seg[a:b] = f_arr[a:b] - f_arr[a:b].mean()
        seg_stats.append(dict(k_range=[a, b], N_range=[int(Ns[a]), int(Ns[b-1])], t=t,
                              n=int(b-a), mean_f=float(f_arr[a:b].mean()),
                              sd_f=float(f_arr[a:b].std()),
                              mu4_own=float(np.mean((f_arr[a:b]-f_arr[a:b].mean())**4))))
    ws_mu2 = float(np.mean(d_within_seg**2)); ws_mu4 = float(np.mean(d_within_seg**4))
    stats_d["t_segment_stats"] = seg_stats
    stats_d["within_t_segment"] = dict(mu2=ws_mu2, mu4=ws_mu4,
                                       kurtosis=ws_mu4/ws_mu2**2)
    # phase of block start within its t-interval [t^3, t_next^3)
    t0v = segs[0][2]
    t_next = next(p for p in PRIMES_40K if p > t0v)
    stats_d["phase_u_start"] = float((X**(1.0/3.0) - t0v) / (t_next - t0v))
    stats_d["t_start"] = int(t0v); stats_d["t_next"] = int(t_next)
    stats_d.update(t_segments=[dict(k_range=[a, b], N_range=[int(Ns[a]), int(Ns[b-1])], t=t)
                               for a, b, t in segs],
                   conv_info=conv_info,
                   identity_L_eq_S_minus_G_max_abs=identity_max,
                   direct_verification=ver, prior_row_checks=prior_checks,
                   W_spot_checks=w_checks,
                   runtime_s=time.time()-t_start)
    print(f"  done {stats_d['runtime_s']:.1f}s mean_f={stats_d['mean_f']:.6f} "
          f"sd={stats_d['sd_f']:.6g} mu4={stats_d['moments_centre_mean']['mu4']:.6g} "
          f"kurt={stats_d['kurtosis']:.3f}", flush=True)
    return stats_d, dict(Ns=Ns, G=G, S=S, L=L, W=W, f=L/W, omega=omega)

def main():
    scales = SCALES
    if len(sys.argv) > 1 and sys.argv[1] == "--only":
        want = int(sys.argv[2]); scales = [(x, h) for x, h in SCALES if x == want]
    per, rows, supp, pooled = [], {}, [], []
    t0 = time.time()
    for X, H in scales:
        blocks = []
        d, r = run_scale(X, H)
        d["scale_X"] = X; d["role"] = "main"
        per.append(d); rows[f"X{X}_main"] = r; blocks.append((d, r))
        for frac in SUPP_FRACS:
            start = int(frac * X)
            d2, r2 = run_scale(start, H)
            d2["scale_X"] = X; d2["role"] = f"supp_{frac}"
            supp.append(d2); rows[f"X{X}_supp{frac}"] = r2; blocks.append((d2, r2))
        ps = pooled_stats(blocks); ps["scale_X"] = X
        pooled.append(ps)
        print(f"POOLED X={X} mean={ps['mean_f']:.6f} sd={ps['sd_f']:.6g} "
              f"mu4={ps['moments_centre_mean']['mu4']:.6g} kurt={ps['kurtosis']:.3f} "
              f"within-block mu4={ps['within_block']['mu4']:.6g}", flush=True)
    prior = prior_wide_sampled()
    def entries_main():
        return [dict(x_geo=p["x_geo"], mu2=p["moments_centre_mean"]["mu2"],
                     mu4=p["moments_centre_mean"]["mu4"],
                     mu4_plus=p["moments_centre_mean"]["mu4_plus"],
                     mu2_f0=p["moments_centre_f0"]["mu2"],
                     mu4_f0=p["moments_centre_f0"]["mu4"]) for p in per]
    def entries_pooled(within=False):
        out = []
        for p in pooled:
            if within:
                out.append(dict(x_geo=p["x_geo"], mu2=p["within_block"]["mu2"],
                                mu4=p["within_block"]["mu4"], mu4_plus=None,
                                mu2_f0=None, mu4_f0=None))
            else:
                out.append(dict(x_geo=p["x_geo"], mu2=p["moments_centre_mean"]["mu2"],
                                mu4=p["moments_centre_mean"]["mu4"],
                                mu4_plus=p["moments_centre_mean"]["mu4_plus"],
                                mu2_f0=p["moments_centre_f0"]["mu2"],
                                mu4_f0=p["moments_centre_f0"]["mu4"]))
        return out
    def entries_prior():
        return [dict(x_geo=p["x_geo"], mu2=p["moments_centre_mean"]["mu2"],
                     mu4=p["moments_centre_mean"]["mu4"],
                     mu4_plus=p["moments_centre_mean"]["mu4_plus"],
                     mu2_f0=p["moments_centre_f0"]["mu2"],
                     mu4_f0=p["moments_centre_f0"]["mu4"]) for p in prior]
    full = len(per) == 4
    out = dict(
        title="DYAS fourth-moment compute",
        date="2026-12-13",
        definitions=dict(
            f="Lscript(N)/W(N)",
            Lscript="sum_{p<=N/2 prime} rho_N(N-p) lambda(N-p) = S-G",
            rho="1 iff lpf(m) > N^(1/3) iff lpf(m) > t, t=largest prime<=N^(1/3)",
            G="#{p<=N/2: N-p prime}", S="#{p<=N/2: N-p composite, lpf(N-p)>t}",
            W="N/log^2(N) * prod_{odd l|N} (l-1)/(l-2)",
            f0_heuristic=F0, C2=C2,
            moments="population moments (divisor n) over the stated window"),
        labels="counts/statistics exact for stated windows [VERIFIED-TO-BOUND]; "
               "prior wide-window rows are sampled numerics reused from "
               "objective-compute-rows.tsv; f0 and scaling extrapolation "
               "[HEURISTIC]; Goldbach/separation not proved",
        windows=[dict(X=p["X"], window=p["window"], n_evens=p["n_evens"]) for p in per],
        supp_windows=[dict(scale_X=p["scale_X"], role=p["role"], window=p["window"],
                           n_evens=p["n_evens"]) for p in supp],
        per_scale=per,
        supplementary_blocks=supp,
        pooled_per_scale=pooled,
        prior_wide_sampled=prior,
        prior_phase_regression=prior_phase_regression(),
        scaling=dict(main_blocks=scaling_generic(entries_main()) if full else None,
                     pooled_blocks=scaling_generic(entries_pooled()) if full else None,
                     within_block_pooled=scaling_generic(entries_pooled(True)) if full else None,
                     prior_wide_sampled=scaling_generic(entries_prior()) if full else None),
        total_runtime_s=time.time()-t0)
    suffix = "" if full else f"-only{scales[0][0]}"
    with open(os.path.join(HERE, f"fourth-moment-data{suffix}.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    np.savez_compressed(os.path.join(HERE, f"fourth-moment-rows{suffix}.npz"),
                        **{f"{k}_{kk}": vv for k, r in rows.items() for kk, vv in r.items()})
    print(f"wrote fourth-moment-data{suffix}.json total {out['total_runtime_s']:.1f}s")

if __name__ == "__main__":
    main()
