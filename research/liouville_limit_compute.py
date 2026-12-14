#!/usr/bin/env python3
"""Engine 6: limit + 1/log N correction for Lscript/W (DYAS, 13 Dec 2026).

Definitions (N even, z = floor(N^(1/3)), p <= N/2 prime, m = N-p):
  R(N)       = #{p : m z-rough}            (= L(N) in rough-complement.md)
  G(N)       = #{p : m prime}
  S(N)       = R - G                       (balanced semiprime complements)
  Lscript(N) = S - G = R - 2G              (Liouville sum over rough m)
  W(N)       = N/(log N)^2 * prod_{odd l|N} (l-1)/(l-2)

Heuristic limits [HEURISTIC]:  G/W -> C2,  S/W -> C2 ln2,
  R/W -> C2(1+ln2),  Lscript/W -> C2(ln2-1) = -0.2025725...

Three computation tiers, all VERIFIED-TO-BOUND / sampled numerics only:
 1. ALL even N <= 1e7 by FFT convolution. Core algorithm adapted from
    rough_compute.py (same directory): G from one odd-only prime x prime
    convolution; R from per-threshold-interval convolutions of the prime
    indicator with the t-rough indicator (t = largest prime <= N^(1/3)),
    borderline primes in chunks. Verified against brute force at interval
    boundaries + seeded random points; S = R-G >= 0 asserted everywhere.
 2. Sampled N near 1e8 by direct counting, reusing sieve/count definitions
    from liouville_compute.py (imported; slice views instead of masks).
 3. Sampled N near 1e9 by direct counting on odd-only arrays to 1e9
    (primality + capped least prime factor <= 1000). Cross-checked against
    tier-2 counting at spot N <= 1e8. p=2 never contributes for N > 4
    (N-2 even, not rough, not prime), so odd p only is exact here.

Analysis: window means/sd/quantiles; extremal Lscript/W (closest to zero);
divisor-class dependence after W-normalisation (mod 3, mod 5, mod 15,
small-prime-divisor count for {3,5,7,11}, 3*5*7*11 | N, N = 2*prime);
correction-model fits on bin means (regressor x = mean of 1/log N in bin):
  fixed-limit  y = limit + a x          and  y = limit + a x + b x^2
  free         y = c + a x              and  y = c + a x + b x^2
  predicted-slope model (a from separation-data.json predicted_slopes)
plus out-of-sample prediction of the 1e8 / 1e9 sampled bin means from
fits trained on smaller N only.

Output: liouville-limit-data.json beside this script.
No asymptotic claim is made or implied by any number here.
"""
import bisect
import json
import math
import os
import sys
import time

import numpy as np
from scipy import fft as spfft

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import liouville_compute as lc  # noqa: E402  (tier-2 sieve + definitions)

C2 = 0.6601618158468696
LIMITS = {
    "G_W": C2,
    "S_W": C2 * math.log(2),
    "R_W": C2 * (1.0 + math.log(2)),
    "L_W": C2 * (math.log(2) - 1.0),   # Lscript/W
}
QUANTS = ["L_W", "R_W", "G_W", "S_W"]
MAX_FFT_DEV = 0.0


# ---------------------------------------------------------------- FFT tier
def _conv(a, b):
    need = len(a) + len(b) - 1
    size = int(spfft.next_fast_len(need))
    w = 4 if size >= 200_000 else 1
    out = spfft.irfft(spfft.rfft(a, n=size, workers=w)
                      * spfft.rfft(b, n=size, workers=w), n=size, workers=w)
    return out[:need]


def _rounded(slc):
    global MAX_FFT_DEV
    r = np.rint(slc)
    if r.size:
        MAX_FFT_DEV = max(MAX_FFT_DEV, float(np.max(np.abs(slc - r))))
    return r.astype(np.int64)


def all_n_arrays(max_n=10_000_000):
    """R, G arrays indexed by N/2 for all even N <= max_n (rough_compute core)."""
    is_prime = np.ones(max_n + 1, dtype=bool)
    is_prime[:2] = False
    for i in range(2, int(max_n ** 0.5) + 1):
        if is_prime[i]:
            is_prime[i * i::i] = False
    primes = np.flatnonzero(is_prime)
    prime_list = primes.tolist()
    mf = np.full(max_n + 1, 999, dtype=np.uint16)   # capped least prime factor
    mf[0] = mf[1] = 0
    for l in reversed([p for p in prime_list if p <= 215]):
        mf[l::l] = l
    is_prime_odd = is_prime[1::2]
    n_idx = max_n // 2 + 1
    R = np.zeros(n_idx, dtype=np.int64)
    G = np.zeros(n_idx, dtype=np.int64)

    def threshold_t(n):
        i = bisect.bisect_right(prime_list, lc.floor_cuberoot(n))
        return prime_list[i - 1] if i else 0

    # brute force N < 2000
    for N in range(4, 2000, 2):
        t = threshold_t(N)
        p_le = primes[primes <= N // 2]
        m = N - p_le
        R[N // 2] = int(np.sum(mf[m] > t))
        G[N // 2] = int(np.sum(is_prime[m]))

    # G: odd-only prime x prime convolution; G = (r(N) + [N/2 prime]) / 2
    a_odd = is_prime_odd.astype(np.float64)
    conv_g = _conv(a_odd, a_odd)
    del a_odd
    idx = np.arange(3, n_idx)
    G[idx] = (_rounded(conv_g[idx - 1])
              + is_prime[idx].astype(np.int64)) // 2
    del conv_g
    G[2] = 1  # N=4

    # R: per-threshold intervals [A,B] with constant t
    intervals = []
    for i, t in enumerate(prime_list):
        nxt = prime_list[i + 1]
        lo, hi = max(2000, t ** 3), min(max_n, nxt ** 3 - 1)
        if lo > hi:
            if t ** 3 > max_n:
                break
            continue
        A = lo if lo % 2 == 0 else lo + 1
        B = hi if hi % 2 == 0 else hi - 1
        if A <= B:
            intervals.append((A, B, t))
    assert intervals[0][0] == 2000 and intervals[-1][1] == max_n
    for (A1, B1, _), (A2, B2, _) in zip(intervals, intervals[1:]):
        assert A2 == B1 + 2

    chunk_ip = 32768
    for (A, B, t) in intervals:
        count_e = (B - A) // 2 + 1
        acc = np.zeros(count_e, dtype=np.int64)
        rough_odd = mf[1:B + 1:2] > t
        rough_u8 = rough_odd.astype(np.uint8)
        ip_limit = (A // 2 + 1) // 2
        p_seq = is_prime_odd[:ip_limit].astype(np.float64)
        jm0, jm1 = A // 2 - ip_limit, B // 2 - 1
        r_seq = rough_odd[jm0:jm1 + 1].astype(np.float64)
        conv = _conv(p_seq, r_seq)
        del p_seq, r_seq
        k0 = A // 2 - 1 - jm0
        acc += _rounded(conv[k0:k0 + count_e])
        del conv
        acc += (mf[A - 2:B - 1:2] > t).astype(np.int64)   # p = 2 term
        ip_hi = (B // 2 + 1) // 2
        if ip_hi > ip_limit:
            border = [2 * ip + 1 for ip in range(ip_limit, ip_hi)
                      if is_prime_odd[ip]]

            def add_direct(p, n_lo, n_hi, A=A, B=B, rough_u8=rough_u8, acc=acc):
                n_start = max(n_lo, 2 * p)
                if n_start % 2:
                    n_start += 1
                n_end = min(n_hi, B)
                if n_end % 2:
                    n_end -= 1
                if n_start > n_end:
                    return
                e0 = (n_start - A) // 2
                cnt = (n_end - n_start) // 2 + 1
                jm = (n_start - p - 1) // 2
                acc[e0:e0 + cnt] += rough_u8[jm:jm + cnt]

            if len(border) * max((B - A) // 4, 1) < 20_000_000:
                for p in border:
                    add_direct(p, A, B)
            else:
                ip_max = ip_hi - 1
                jm0_b, jm1_b = A // 2 - 1 - ip_max, B // 2 - 1 - ip_limit
                r_seg = rough_odd[jm0_b:jm1_b + 1].astype(np.float64)
                size = int(spfft.next_fast_len(len(r_seg) + chunk_ip))
                r_fft = spfft.rfft(r_seg, n=size, workers=4)
                del r_seg
                ip0 = ip_limit
                while ip0 < ip_hi:
                    ip1 = min(ip0 + chunk_ip, ip_hi)
                    pc = is_prime_odd[ip0:ip1].astype(np.float64)
                    conv_c = spfft.irfft(spfft.rfft(pc, n=size, workers=4)
                                         * r_fft, n=size, workers=4)
                    del pc
                    n_full = 2 * (2 * (ip1 - 1) + 1)
                    n_start = max(A, n_full)
                    if n_start <= B:
                        e0 = (n_start - A) // 2
                        k0 = n_start // 2 - 1 - ip0 - jm0_b
                        acc[e0:] += _rounded(conv_c[k0:k0 + count_e - e0])
                    del conv_c
                    band_hi = min(B, n_full - 2)
                    if band_hi >= A:
                        for ip in range(ip0, ip1):
                            if is_prime_odd[ip]:
                                add_direct(2 * ip + 1, A, band_hi)
                    ip0 = ip1
                del r_fft
        R[A // 2:B // 2 + 1] = acc

    # verification vs brute force: interval boundaries + seeded random
    rng = np.random.default_rng(12345)
    sample_ns = set()
    for (A, B, t) in intervals:
        sample_ns.update([A, B])
    sample_ns.update(int(2 * v) for v in rng.integers(1000, max_n // 2 + 1, 120))
    mismatches = []
    for N in sorted(sample_ns):
        if N < 4:
            continue
        t = threshold_t(N)
        p_le = primes[:bisect.bisect_right(prime_list, N // 2)]
        m = N - p_le
        if int(np.sum(mf[m] > t)) != R[N // 2] or \
           int(np.sum(is_prime[m])) != G[N // 2]:
            mismatches.append(N)
    assert not mismatches, mismatches[:5]
    S = R - G
    assert np.all(S[2:] >= 0)
    return R, G, is_prime, prime_list, len(sample_ns)


# ------------------------------------------------------------------ helpers
def stats(v):
    q = np.quantile(v, [0.05, 0.25, 0.5, 0.75, 0.95])
    return {"count": int(v.size), "mean": float(v.mean()),
            "sd": float(v.std()), "min": float(v.min()),
            "q05": float(q[0]), "q25": float(q[1]), "median": float(q[2]),
            "q75": float(q[3]), "q95": float(q[4]), "max": float(v.max())}


def row_record(N, R, G, W):
    S, L = R - G, R - 2 * G
    return {"N": int(N), "R": int(R), "G": int(G), "S": int(S),
            "Lscript": int(L), "W": float(W),
            "R_W": R / W, "G_W": G / W, "S_W": S / W, "L_W": L / W}


def summarise_rows(rows):
    out = {"count": len(rows)}
    for q in QUANTS:
        out[q] = stats(np.array([r[q] for r in rows]))
    out["max_L_W_row"] = max(rows, key=lambda r: r["L_W"])
    out["min_L_W_row"] = min(rows, key=lambda r: r["L_W"])
    out["mean_inv_logN"] = float(np.mean([1.0 / math.log(r["N"]) for r in rows]))
    out["mean_inv_logN_sq"] = float(
        np.mean([1.0 / math.log(r["N"]) ** 2 for r in rows]))
    return out


# --------------------------------------------------------------------- fits
def fit_models(bins, pred_a):
    """bins: list of dicts with mean_inv_logN(_sq) and per-quant means."""
    x = np.array([b["mean_inv_logN"] for b in bins])
    x2 = np.array([b["mean_inv_logN_sq"] for b in bins])
    out = {}
    for q in QUANTS:
        y = np.array([b[q]["mean"] for b in bins])
        lim = LIMITS[q]

        def report(pred, params):
            resid = y - pred
            sst = float(np.sum((y - y.mean()) ** 2))
            return {**params,
                    "rmse": float(np.sqrt(np.mean(resid ** 2))),
                    "max_abs_resid": float(np.max(np.abs(resid))),
                    "r2_vs_bin_means": 1.0 - float(np.sum(resid ** 2)) / sst,
                    "resid_top_bin": float(resid[-1])}

        a1 = float(np.sum(x * (y - lim)) / np.sum(x * x))
        m1 = report(lim + a1 * x, {"a": a1})
        X2 = np.column_stack([x, x2])
        coef2, *_ = np.linalg.lstsq(X2, y - lim, rcond=None)
        m2 = report(lim + X2 @ coef2,
                    {"a": float(coef2[0]), "b": float(coef2[1])})
        Xf = np.column_stack([np.ones_like(x), x])
        cf, *_ = np.linalg.lstsq(Xf, y, rcond=None)
        mf_ = report(Xf @ cf, {"intercept": float(cf[0]),
                               "intercept_minus_limit": float(cf[0] - lim),
                               "a": float(cf[1])})
        Xf2 = np.column_stack([np.ones_like(x), x, x2])
        cf2, *_ = np.linalg.lstsq(Xf2, y, rcond=None)
        mf2 = report(Xf2 @ cf2, {"intercept": float(cf2[0]),
                                 "intercept_minus_limit": float(cf2[0] - lim),
                                 "a": float(cf2[1]), "b": float(cf2[2])})
        mp = report(lim + pred_a[q] * x, {"a_predicted": pred_a[q]})
        out[q] = {"limit": lim, "fixed_limit_a_over_logN": m1,
                  "fixed_limit_a_b": m2, "free_intercept": mf_,
                  "free_intercept_quad": mf2, "predicted_slope": mp}
    return out


def predict_from_fit(train_bins, target_bins, pred_a):
    """Out-of-sample: fit on train bins, predict target bin means."""
    x = np.array([b["mean_inv_logN"] for b in train_bins])
    x2 = np.array([b["mean_inv_logN_sq"] for b in train_bins])
    out = {}
    for q in QUANTS:
        y = np.array([b[q]["mean"] for b in train_bins])
        lim = LIMITS[q]
        a1 = float(np.sum(x * (y - lim)) / np.sum(x * x))
        X2 = np.column_stack([x, x2])
        coef2, *_ = np.linalg.lstsq(X2, y - lim, rcond=None)
        Xf = np.column_stack([np.ones_like(x), x])
        cf, *_ = np.linalg.lstsq(Xf, y, rcond=None)
        rows = []
        for b in target_bins:
            bx, bx2 = b["mean_inv_logN"], b["mean_inv_logN_sq"]
            rows.append({
                "bin": b["label"], "observed_mean": b[q]["mean"],
                "pred_fixed_a": lim + a1 * bx,
                "err_fixed_a": lim + a1 * bx - b[q]["mean"],
                "pred_fixed_ab": lim + coef2[0] * bx + coef2[1] * bx2,
                "err_fixed_ab": lim + coef2[0] * bx + coef2[1] * bx2
                - b[q]["mean"],
                "pred_free": float(cf[0] + cf[1] * bx),
                "err_free": float(cf[0] + cf[1] * bx) - b[q]["mean"],
                "pred_predicted_slope": lim + pred_a[q] * bx,
                "err_predicted_slope": lim + pred_a[q] * bx - b[q]["mean"],
                "limit_only_err": lim - b[q]["mean"],
            })
        out[q] = rows
    return out


# --------------------------------------------------------------------- main
def main():
    t_start = time.time()
    timings = {}
    data = {"metadata": {
        "label": "VERIFIED-TO-BOUND (all even N <= 1e7) / sampled numerics "
                 "(near 1e8, near 1e9); limits HEURISTIC",
        "definitions": "R rough complements p<=N/2, G prime complements, "
                       "S=R-G, Lscript=S-G=R-2G, W=N/log^2N prod_{odd l|N}"
                       "(l-1)/(l-2), z=floor(N^(1/3))",
        "C2": C2, "limits": LIMITS, "seed": 20261213},
    }

    # predicted slopes from separation_compute.py output (provenance)
    with open(os.path.join(HERE, "separation-data.json")) as f:
        sep = json.load(f)
    ps = sep["predicted_slopes"]
    pred_a = {"G_W": 2.0 * C2, "S_W": ps["S_slope_abs_corrected"],
              "R_W": ps["L_slope_abs_corrected"]}
    pred_a["L_W"] = pred_a["S_W"] - pred_a["G_W"]
    data["predicted_slopes_a"] = {**pred_a,
                                  "source": "separation-data.json "
                                            "predicted_slopes (G: 2*C2)"}

    # ---- tier 1: all even N <= 1e7
    t0 = time.time()
    max_n = 10_000_000
    R, G, is_prime, prime_list, n_verify = all_n_arrays(max_n)
    timings["fft_all_n_1e7"] = time.time() - t0
    print(f"tier1 done {timings['fft_all_n_1e7']:.1f}s "
          f"max_fft_dev={MAX_FFT_DEV:.2e} verify_pts={n_verify}", flush=True)

    n_idx = max_n // 2 + 1
    factor = np.ones(n_idx)          # prod_{odd l|N} (l-1)/(l-2); l|N iff l|N/2
    omega_odd = np.zeros(n_idx, dtype=np.uint8)
    for l in prime_list:
        if l == 2:
            continue
        if l > max_n // 2:
            break
        factor[l::l] *= (l - 1) / (l - 2)
        omega_odd[l::l] += 1
    idx_all = np.arange(n_idx)
    Ns = 2 * idx_all
    with np.errstate(divide="ignore", invalid="ignore"):
        ln_n = np.log(Ns.astype(np.float64))
        inv_w = ln_n ** 2 / Ns / factor      # 1/W(N)
    inv_w[:2] = 0.0
    S_arr, L_arr = R - G, R - 2 * G
    ratio = {"R_W": R * inv_w, "G_W": G * inv_w,
             "S_W": S_arr * inv_w, "L_W": L_arr * inv_w}
    W_arr = np.where(inv_w > 0, 1.0 / np.maximum(inv_w, 1e-300), 0.0)

    def slc(lo, hi):
        return slice(-(-lo // 2), hi // 2 + 1)

    def record(i):
        return row_record(int(2 * i), int(R[i]), int(G[i]), float(W_arr[i]))

    # windows + fit bins
    windows = {}
    for lo, hi in [(100, 1000), (1000, 10000), (10000, 100000),
                   (100000, 1000000), (1000000, 10000000),
                   (9000000, 10000000), (9900000, 10000000)]:
        s = slc(lo, hi)
        w = {"lo": lo, "hi": hi, "count": int(s.stop - s.start)}
        for q in QUANTS:
            w[q] = stats(ratio[q][s])
            w[q]["mean_minus_limit"] = w[q]["mean"] - LIMITS[q]
        i_max = s.start + int(np.argmax(ratio["L_W"][s]))
        i_min = s.start + int(np.argmin(ratio["L_W"][s]))
        w["max_L_W_row"] = record(i_max)
        w["min_L_W_row"] = record(i_min)
        w["n_Lscript_nonneg"] = int(np.sum(L_arr[s] >= 0))
        windows[f"[{lo},{hi}]"] = w
    data["all_even_N_windows"] = windows

    # last N with Lscript >= 0, positivity by decade
    nonneg_idx = np.flatnonzero(L_arr[2:] >= 0) + 2
    data["positivity"] = {
        "n_Lscript_nonneg_all_N_le_1e7": int(nonneg_idx.size),
        "largest_N_Lscript_nonneg": record(int(nonneg_idx[-1]))
        if nonneg_idx.size else None,
        "largest_N_Lscript_positive": None,
    }
    pos_idx = np.flatnonzero(L_arr[2:] > 0) + 2
    if pos_idx.size:
        data["positivity"]["largest_N_Lscript_positive"] = record(int(pos_idx[-1]))

    # extremal above thresholds (closest to zero = max L_W)
    extremal = {}
    for thr in [1000, 10000, 100000, 1000000, 5000000, 9000000]:
        s = slc(thr, max_n)
        extremal[f"N>={thr}"] = {
            "max_L_W": record(s.start + int(np.argmax(ratio["L_W"][s]))),
            "min_L_W": record(s.start + int(np.argmin(ratio["L_W"][s]))),
            "max_abs_dev_from_limit_L_W": record(
                s.start + int(np.argmax(np.abs(ratio["L_W"][s] - LIMITS["L_W"])))),
        }
    data["extremal_all_N"] = extremal

    # fit bins (all-N): geometric edges
    edges = [10000, 20000, 50000, 100000, 200000, 500000,
             1000000, 2000000, 5000000, 10000000]
    bins = []
    for lo, hi in zip(edges[:-1], edges[1:]):
        s = slc(lo, hi - 2 if hi < max_n else hi)
        b = {"label": f"all[{lo},{hi})" if hi < max_n else f"all[{lo},{hi}]",
             "lo": lo, "hi": hi, "source": "all_even_N",
             "count": int(s.stop - s.start),
             "mean_inv_logN": float(np.mean(1.0 / ln_n[s])),
             "mean_inv_logN_sq": float(np.mean(1.0 / ln_n[s] ** 2))}
        for q in QUANTS:
            b[q] = stats(ratio[q][s])
        bins.append(b)

    # divisor classes in [5e6,1e7] and [9e6,1e7]
    def divisor_classes(lo, hi):
        s = slc(lo, hi)
        n_top = Ns[s]
        fac = factor[s]
        small = {l: (n_top % l == 0) for l in (3, 5, 7, 11, 13)}
        n_small = sum(small[l].astype(int) for l in (3, 5, 7, 11))
        classes = {}
        masks = {
            "3|N": small[3], "3 not| N": ~small[3],
            "5|N": small[5], "5 not| N": ~small[5],
            "7|N": small[7], "11|N": small[11], "13|N": small[13],
            "3*5|N": small[3] & small[5],
            "3*5*7*11|N": small[3] & small[5] & small[7] & small[11],
            "none of 3,5,7,11 | N": n_small == 0,
            "exactly 1 of 3,5,7,11 | N": n_small == 1,
            "exactly 2 of 3,5,7,11 | N": n_small == 2,
            ">=3 of 3,5,7,11 | N": n_small >= 3,
            "N=2*prime": is_prime[idx_all[s]],
            "omega_odd=0 (N=2^k or 2*prime)": omega_odd[s] == 0,
            "omega_odd=1": omega_odd[s] == 1,
            "omega_odd=2": omega_odd[s] == 2,
            "omega_odd>=3": omega_odd[s] >= 3,
        }
        for r in range(15):   # N mod 15 (N even => even residues occur)
            if np.any(n_top % 15 == r):
                masks[f"N mod 15 = {r}"] = n_top % 15 == r
        overall = {q: float(ratio[q][s].mean()) for q in QUANTS}
        for name, mask in masks.items():
            if mask.sum() == 0:
                continue
            c = {"count": int(mask.sum()),
                 "mean_W_factor": float(fac[mask].mean())}
            for q in QUANTS:
                c[q] = stats(ratio[q][s][mask])
                c[q]["mean_minus_overall"] = c[q]["mean"] - overall[q]
            classes[name] = c
        return {"range": [lo, hi], "overall_means": overall,
                "classes": classes}

    data["divisor_classes"] = {
        "[5000000,10000000]": divisor_classes(5_000_000, max_n),
        "[9000000,10000000]": divisor_classes(9_000_000, max_n),
    }
    del R, G, S_arr, L_arr, ratio, W_arr, factor, omega_odd, is_prime, inv_w
    print("tier1 analysis done", flush=True)

    # ---- tier 2: sampled near 1e8 (liouville_compute sieve/definitions)
    t0 = time.time()
    is_p8, primes8, mf8 = lc.sieve(100_000_000)
    prime_list8 = primes8.tolist()

    def counts8(N):
        z = lc.floor_cuberoot(N)
        t = prime_list8[bisect.bisect_right(prime_list8, z) - 1]
        p = primes8[:bisect.bisect_right(prime_list8, N // 2)]
        m = N - p
        Rr = int(np.sum(mf8[m] > t))
        Gg = int(np.sum(is_p8[m]))
        W = N / math.log(N) ** 2 * lc.w_factor(N, primes8)
        return row_record(N, Rr, Gg, W)

    rng = np.random.default_rng(20261213)
    sampled = {}
    for lo, hi, k in [(50_000_000, 60_000_000, 1000),
                      (90_000_000, 100_000_000, 2000)]:
        ns = 2 * rng.integers(lo // 2, hi // 2 + 1, size=k)
        rows = [counts8(int(n)) for n in ns]
        sampled[f"random[{lo},{hi}]"] = summarise_rows(rows)
        b = {"label": f"sampled[{lo},{hi}]", "lo": lo, "hi": hi,
             "source": "sampled_1e8", "count": k,
             "mean_inv_logN": sampled[f"random[{lo},{hi}]"]["mean_inv_logN"],
             "mean_inv_logN_sq":
                 sampled[f"random[{lo},{hi}]"]["mean_inv_logN_sq"]}
        for q in QUANTS:
            b[q] = sampled[f"random[{lo},{hi}]"][q]
        bins.append(b)
        print(f"tier2 [{lo},{hi}] done", flush=True)
    spot8 = [counts8(N) for N in (99_999_998, 90_000_000, 50_000_002)]
    del mf8
    timings["sampled_1e8"] = time.time() - t0

    # ---- tier 3: sampled near 1e9, odd-only arrays
    t0 = time.time()
    max9 = 1_000_000_000
    n_odd = max9 // 2                    # index i <-> 2i+1 <= 1e9-1
    is_p_odd = np.ones(n_odd, dtype=bool)
    is_p_odd[0] = False                  # 1
    for i in range(3, int(max9 ** 0.5) + 1, 2):
        if is_p_odd[i // 2]:
            is_p_odd[i * i // 2::i] = False
    mf_odd = np.full(n_odd, 9999, dtype=np.uint16)
    small_primes = [p for p in prime_list8 if p <= 1000]
    for l in reversed([p for p in small_primes if p > 2]):
        mf_odd[(l - 1) // 2::l] = l      # odd m divisible by l
    primes_half = (2 * np.flatnonzero(is_p_odd[:250_000_000]) + 1).astype(np.int64)
    primes_half = np.concatenate([[2], primes_half])
    print(f"tier3 sieve done {time.time()-t0:.1f}s "
          f"primes<=5e8: {primes_half.size}", flush=True)

    def counts9(N):
        z = lc.floor_cuberoot(N)
        t = prime_list8[bisect.bisect_right(prime_list8, z) - 1]
        p = primes_half[1:bisect.bisect_right(primes_half, N // 2)]  # odd p
        j = (N - p) // 2
        Rr = int(np.sum(mf_odd[j] > t))
        Gg = int(np.sum(is_p_odd[j]))
        W = N / math.log(N) ** 2 * lc.w_factor(N, prime_list8)
        return row_record(N, Rr, Gg, W)

    # cross-check tier-3 method against tier-2 at spot N <= 1e8
    cross = []
    for r8 in spot8:
        r9 = counts9(r8["N"])
        cross.append({"N": r8["N"], "R_tier2": r8["R"], "R_tier3": r9["R"],
                      "G_tier2": r8["G"], "G_tier3": r9["G"]})
        assert r8["R"] == r9["R"] and r8["G"] == r9["G"], cross[-1]
    data["tier3_crosscheck_vs_tier2"] = cross
    del is_p8, primes8

    rng9 = np.random.default_rng(20261214)
    lo, hi, k = 900_000_000, 1_000_000_000, 300
    ns = 2 * rng9.integers(lo // 2, hi // 2 + 1, size=k)
    rows9 = []
    for i, n in enumerate(ns):
        rows9.append(counts9(int(n)))
        if (i + 1) % 100 == 0:
            print(f"tier3 {i+1}/{k}", flush=True)
    sampled[f"random[{lo},{hi}]"] = summarise_rows(rows9)
    # divisor split within the 1e9 sample
    for name, pred in [("3|N", lambda n: n % 3 == 0),
                       ("3 not| N", lambda n: n % 3 != 0),
                       ("5|N", lambda n: n % 5 == 0)]:
        sub = [r for r in rows9 if pred(r["N"])]
        if sub:
            sampled[f"random[{lo},{hi}] {name}"] = summarise_rows(sub)
    b = {"label": f"sampled[{lo},{hi}]", "lo": lo, "hi": hi,
         "source": "sampled_1e9", "count": k,
         "mean_inv_logN": sampled[f"random[{lo},{hi}]"]["mean_inv_logN"],
         "mean_inv_logN_sq": sampled[f"random[{lo},{hi}]"]["mean_inv_logN_sq"]}
    for q in QUANTS:
        b[q] = sampled[f"random[{lo},{hi}]"][q]
    bins.append(b)
    data["sampled"] = sampled
    timings["sampled_1e9"] = time.time() - t0
    print(f"tier3 done {timings['sampled_1e9']:.1f}s", flush=True)

    # ---- fits on bin means
    bins_sorted = sorted(bins, key=lambda b: b["lo"])
    data["fit_bins"] = bins_sorted
    subsets = {
        "primary_lo>=1e5_all_tiers":
            [b for b in bins_sorted if b["lo"] >= 100_000],
        "lo>=1e4_all_tiers": bins_sorted,
        "lo>=1e6_all_tiers": [b for b in bins_sorted if b["lo"] >= 1_000_000],
        "all_N_only_lo>=1e5":
            [b for b in bins_sorted
             if b["source"] == "all_even_N" and b["lo"] >= 100_000],
        "excluding_1e9_lo>=1e5":
            [b for b in bins_sorted
             if b["lo"] >= 100_000 and b["source"] != "sampled_1e9"],
    }
    data["fits"] = {name: {"n_bins": len(bs),
                           "bin_labels": [b["label"] for b in bs],
                           "models": fit_models(bs, pred_a)}
                    for name, bs in subsets.items()}

    # out-of-sample prediction tests
    target_1e8 = [b for b in bins_sorted if b["source"] == "sampled_1e8"]
    target_1e9 = [b for b in bins_sorted if b["source"] == "sampled_1e9"]
    data["out_of_sample"] = {
        "train_all_N_lo>=1e5_predict_sampled":
            predict_from_fit(subsets["all_N_only_lo>=1e5"],
                             target_1e8 + target_1e9, pred_a),
        "train_excl_1e9_predict_1e9":
            predict_from_fit(subsets["excluding_1e9_lo>=1e5"],
                             target_1e9, pred_a),
    }

    # implied limit from top bins under predicted slope:
    #   limit_est = y_bin - a_pred * x_bin  (tests limit+a jointly)
    implied = {}
    for b in bins_sorted:
        if b["lo"] >= 1_000_000:
            implied[b["label"]] = {
                q: {"implied_limit_pred_slope":
                    b[q]["mean"] - pred_a[q] * b["mean_inv_logN"],
                    "minus_predicted_limit":
                    b[q]["mean"] - pred_a[q] * b["mean_inv_logN"] - LIMITS[q]}
                for q in QUANTS}
    data["implied_limit_under_predicted_slope"] = implied

    data["metadata"].update({
        "runtime_seconds": time.time() - t_start,
        "timings": timings,
        "max_fft_rounding_deviation": MAX_FFT_DEV,
        "tier1_brute_force_verification_points": n_verify,
        "numpy_version": np.__version__,
    })
    out_path = os.path.join(HERE, "liouville-limit-data.json")
    with open(out_path, "w") as f:
        json.dump(data, f, indent=1)
    print(f"wrote {out_path} in {time.time()-t_start:.1f}s")


if __name__ == "__main__":
    main()
