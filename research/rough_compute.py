#!/usr/bin/env python3
"""
DYAS Goldbach project: rough-complement counts L(N), G(N), S(N) for even N.

Definitions (N even, z = floor(N^(1/3))):
  L(N) = #{p <= N/2 prime : no prime l <= z divides N-p}     (rough complement)
  G(N) = #{p <= N/2 prime : N-p prime}                       (Goldbach, unordered)
  S(N) = L(N) - G(N)                                          (semiprime complement)
  W(N) = N/(ln N)^2 * prod_{odd prime l | N} (l-1)/(l-2)

Identity: for p <= N/2 the complement m = N-p satisfies N/2 <= m < N.
If m is rough (no prime factor <= z = N^(1/3)) then m is prime or a product
of exactly two primes r <= s with r > z (three factors > z would exceed N).
Hence L = G + S with S counting p + r*s = N, p <= N/2, z < r <= s.
This is verified by direct r,s enumeration for all even N <= 2000.

Method (all even N up to --max-n, default 10^7):
  * Sieve primes; capped smallest-prime-factor array mf[m] = least prime
    factor of m if <= 215 else 999, so m is t-rough iff mf[m] > t (m > 1).
  * G: one odd-only FFT convolution of the prime indicator with itself
    (ordered Goldbach counts), then G = (r(N) + [N/2 prime]) / 2.
  * L: partition N by t = largest prime <= N^(1/3), i.e. N in
    [t^3, (next prime)^3).  On each interval [A, B] the roughness threshold
    is constant.  Odd-only FFT convolution of prime indicator (p <= A/2,
    automatically <= N/2) with t-rough indicator gives the main term;
    borderline primes A/2 < p <= B/2 are handled in chunks by FFT
    convolution (full contribution where N >= 2p for the whole chunk)
    plus direct slice-adds on the partial band.  p = 2 added directly.
  * FFT counts are rounded to integers; max rounding deviation is tracked.
  * L and G are verified against brute force at interval boundaries and
    at seeded random sample points across the full range.

Heuristic constants (Hardy-Littlewood; see report):
  G/W -> C2              = 0.6601618...
  S/W -> C2 * ln 2       = 0.4576...
  L/W -> C2 * (1 + ln 2) = 1.1178...
  S/L -> ln2/(1+ln2)     = 0.4094...
where C2 = prod_{l>2} (1 - 1/(l-1)^2) is the twin-prime constant.
The S constant comes from the integral over r in (N^(1/3), N^(1/2)]:
  int_{1/3}^{1/2} du/(u(1-u)) = ln 2   (u = ln r / ln N),
times the Goldbach singular series 2*C2*prod_{l|N}(l-1)/(l-2), halved
by the p <= N/2 restriction.  Note the naive Mertens product for the
rough density gives 3*e^{-gamma}*C2 = 1.1120 for L/W, 0.5% below
C2*(1+ln2): at fixed u = ln N / ln z = 3 the Buchstab function
omega(3) = (1+ln2)/3 replaces e^{-gamma}.

Output: aggregate statistics JSON (default rough-data.json beside script).
"""

import argparse
import bisect
import json
import math
import os
import sys
import time

import numpy as np

try:
    from scipy import fft as _spfft

    HAVE_SCIPY = True
except Exception:
    _spfft = None
    HAVE_SCIPY = False

MAX_ROUND_DEV = 0.0


def _workers(size):
    return 4 if size >= 200_000 else 1


def rfft(x, n):
    if HAVE_SCIPY:
        return _spfft.rfft(x, n=n, workers=_workers(n))
    return np.fft.rfft(x, n=n)


def irfft(X, n):
    if HAVE_SCIPY:
        return _spfft.irfft(X, n=n, workers=_workers(n))
    return np.fft.irfft(X, n=n)


def next_fast_len(n):
    if HAVE_SCIPY:
        return int(_spfft.next_fast_len(n))
    return 1 << (n - 1).bit_length()


def convolution(a, b):
    """Full linear convolution of float64 arrays a, b via FFT."""
    need = len(a) + len(b) - 1
    size = next_fast_len(need)
    conv = irfft(rfft(a, size) * rfft(b, size), size)
    return conv[:need]


def rounded_ints(conv_slice):
    """Round an FFT convolution slice to int64, tracking rounding error."""
    global MAX_ROUND_DEV
    r = np.rint(conv_slice)
    if r.size:
        dev = float(np.max(np.abs(conv_slice - r)))
        if dev > MAX_ROUND_DEV:
            MAX_ROUND_DEV = dev
    return r.astype(np.int64)


def floor_cuberoot(n):
    z = int(round(n ** (1.0 / 3.0)))
    while (z + 1) ** 3 <= n:
        z += 1
    while z ** 3 > n:
        z -= 1
    return z


def sieve(max_n):
    is_prime = np.ones(max_n + 1, dtype=bool)
    is_prime[:2] = False
    for i in range(2, int(max_n ** 0.5) + 1):
        if is_prime[i]:
            is_prime[i * i :: i] = False
    primes = np.flatnonzero(is_prime)
    return is_prime, primes


def stats(values):
    """Summary statistics for a 1-D float array."""
    if values.size == 0:
        return None
    q = np.quantile(values, [0.05, 0.25, 0.5, 0.75, 0.95])
    return {
        "count": int(values.size),
        "min": float(values.min()),
        "q05": float(q[0]),
        "q25": float(q[1]),
        "median": float(q[2]),
        "mean": float(values.mean()),
        "q75": float(q[3]),
        "q95": float(q[4]),
        "max": float(values.max()),
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[1])
    ap.add_argument("--max-n", type=int, default=10_000_000)
    ap.add_argument(
        "--out",
        default=os.path.join(os.path.dirname(os.path.abspath(__file__)),
                             "rough-data.json"),
    )
    ap.add_argument("--chunk-ip", type=int, default=32768,
                    help="borderline chunk width in odd-index units "
                         "(p-width = 2*chunk-ip)")
    args = ap.parse_args()
    max_n = args.max_n
    if max_n % 2:
        max_n -= 1
    t_start = time.time()
    timings = {}

    print(f"max_n={max_n}  numpy={np.__version__}  scipy_fft={HAVE_SCIPY}",
          flush=True)

    # ---------- sieve ----------
    t0 = time.time()
    is_prime, primes = sieve(max_n)
    prime_list = primes.tolist()
    # capped smallest prime factor: mf[m] = least prime factor if <= 215
    # else 999 (m prime > 215, or composite with all factors > 215).
    mf = np.full(max_n + 1, 999, dtype=np.uint16)
    mf[0] = mf[1] = 0
    for l in reversed([p for p in prime_list if p <= 215]):
        mf[l::l] = l
    is_prime_odd = is_prime[1::2]          # index i <-> x = 2i+1
    timings["sieve"] = time.time() - t0

    # arrays indexed by idx = N/2
    n_idx = max_n // 2 + 1
    L = np.zeros(n_idx, dtype=np.int64)
    G = np.zeros(n_idx, dtype=np.int64)

    def threshold_t(n):
        z = floor_cuberoot(n)
        i = bisect.bisect_right(prime_list, z)
        return prime_list[i - 1] if i else 0

    # ---------- brute force for N < 2000 + S identity verification ----------
    t0 = time.time()
    small_limit = min(2000, max_n)
    identity_mismatches = 0
    identity_max_diff = 0
    for N in range(4, small_limit + 1, 2):
        z = floor_cuberoot(N)
        t = threshold_t(N)
        p_le = primes[primes <= N // 2]
        m = N - p_le
        l_brute = int(np.sum(mf[m] > t))
        g_brute = int(np.sum(is_prime[m]))
        if N < 2000:
            L[N // 2] = l_brute
            G[N // 2] = g_brute
        # direct S by enumerating r <= s, r > z, p = N - r*s prime <= N/2
        s_enum = 0
        for r in prime_list:
            if r <= z:
                continue
            if r * r > N:
                break
            s_lo = max(r, -(-(N // 2) // r))       # r*s >= N/2
            s_hi = (N - 2) // r                     # p >= 2
            for s in prime_list:
                if s < s_lo:
                    continue
                if s > s_hi:
                    break
                if is_prime[N - r * s]:
                    s_enum += 1
        diff = abs(s_enum - (l_brute - g_brute))
        identity_max_diff = max(identity_max_diff, diff)
        if diff:
            identity_mismatches += 1
    timings["small_brute_and_identity"] = time.time() - t0
    print(f"S identity check N<= {small_limit}: mismatches="
          f"{identity_mismatches} max_diff={identity_max_diff}", flush=True)

    # ---------- G via odd-only prime x prime convolution ----------
    t0 = time.time()
    a_odd = is_prime_odd.astype(np.float64)   # a[i] = [2i+1 prime]
    conv_g = convolution(a_odd, a_odd)        # conv[k]: p+m = 2k+2
    del a_odd
    # ordered r(N) = conv[N/2 - 1] for N > 4 (p, m odd); G = (r + [N/2 prime])/2
    idx = np.arange(3, n_idx)                 # N = 2*idx >= 6
    r_ordered = rounded_ints(conv_g[idx - 1])
    del conv_g
    G[idx] = (r_ordered + is_prime[idx].astype(np.int64)) // 2
    if max_n >= 4:
        G[2] = 1                              # N=4: 2+2
    timings["G_convolution"] = time.time() - t0
    print(f"G done ({timings['G_convolution']:.1f}s)", flush=True)

    # ---------- L via per-threshold convolutions ----------
    t0 = time.time()
    intervals = []
    if max_n >= 2000:
        for i, t in enumerate(prime_list):
            nxt = prime_list[i + 1]
            lo = max(2000, t ** 3)
            hi = min(max_n, nxt ** 3 - 1)
            if lo > hi:
                if t ** 3 > max_n:
                    break
                continue
            A = lo if lo % 2 == 0 else lo + 1
            B = hi if hi % 2 == 0 else hi - 1
            if A <= B:
                intervals.append((A, B, t))
        # partition must be contiguous
        for (A1, B1, _), (A2, B2, _) in zip(intervals, intervals[1:]):
            assert A2 == B1 + 2, (A1, B1, A2, B2)
        assert intervals[0][0] == 2000 and intervals[-1][1] == max_n

    for (A, B, t) in intervals:
        Wd = B - A
        count_e = Wd // 2 + 1
        acc = np.zeros(count_e, dtype=np.int64)
        # t-rough indicator over odd m: rough_odd[j] <-> m = 2j+1
        rough_odd = mf[1 : B + 1 : 2] > t
        rough_odd_u8 = rough_odd.astype(np.uint8)

        # main term: odd primes p <= A/2 (ip = (p-1)/2 < ip_limit)
        ip_limit = (A // 2 + 1) // 2
        p_seq = is_prime_odd[:ip_limit].astype(np.float64)
        jm0 = A // 2 - ip_limit
        jm1 = B // 2 - 1
        r_seq = rough_odd[jm0 : jm1 + 1].astype(np.float64)
        conv = convolution(p_seq, r_seq)
        del p_seq, r_seq
        k_start = A // 2 - 1 - jm0
        acc += rounded_ints(conv[k_start : k_start + count_e])
        del conv

        # p = 2 term
        acc += (mf[A - 2 : B - 1 : 2] > t).astype(np.int64)

        # borderline odd primes: A/2 < p <= B/2
        ip_hi = (B // 2 + 1) // 2            # ip in [ip_limit, ip_hi)
        if ip_hi > ip_limit:
            border_primes = [2 * ip + 1 for ip in range(ip_limit, ip_hi)
                             if is_prime_odd[ip]]
            est_direct_ops = len(border_primes) * max(Wd // 4, 1)

            def add_direct(p, n_lo, n_hi):
                """Add rough[N-p] for even N in [n_lo, n_hi], N >= 2p."""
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
                jm_start = (n_start - p - 1) // 2
                acc[e0 : e0 + cnt] += rough_odd_u8[jm_start : jm_start + cnt]

            if est_direct_ops < 20_000_000:
                for p in border_primes:
                    add_direct(p, A, B)
            else:
                # chunked FFT: fixed rough segment in odd-index coordinates
                ip_max = ip_hi - 1
                jm0_b = A // 2 - 1 - ip_max
                jm1_b = B // 2 - 1 - ip_limit
                r_seg = rough_odd[jm0_b : jm1_b + 1].astype(np.float64)
                size = next_fast_len(len(r_seg) + args.chunk_ip)
                r_fft = rfft(r_seg, size)
                del r_seg
                ip0 = ip_limit
                while ip0 < ip_hi:
                    ip1 = min(ip0 + args.chunk_ip, ip_hi)
                    pc_seq = is_prime_odd[ip0:ip1].astype(np.float64)
                    conv_c = irfft(rfft(pc_seq, size) * r_fft, size)
                    del pc_seq
                    # full contribution: N >= 2 * max p in chunk
                    n_full = 2 * (2 * (ip1 - 1) + 1)
                    n_start = max(A, n_full)
                    if n_start <= B:
                        e0 = (n_start - A) // 2
                        cnt = count_e - e0
                        k0 = n_start // 2 - 1 - ip0 - jm0_b
                        acc[e0:] += rounded_ints(conv_c[k0 : k0 + cnt])
                    del conv_c
                    # partial band: direct per prime in chunk
                    band_hi = min(B, n_full - 2)
                    if band_hi >= A:
                        for ip in range(ip0, ip1):
                            if is_prime_odd[ip]:
                                add_direct(2 * ip + 1, A, band_hi)
                    ip0 = ip1
                del r_fft
        L[A // 2 : B // 2 + 1] = acc
    timings["L_convolutions"] = time.time() - t0
    print(f"L done over {len(intervals)} threshold intervals "
          f"({timings['L_convolutions']:.1f}s), max FFT rounding dev "
          f"{MAX_ROUND_DEV:.2e}", flush=True)

    # ---------- verification vs brute force at sampled N ----------
    t0 = time.time()
    rng = np.random.default_rng(12345)
    sample_ns = set()
    for (A, B, t) in intervals:
        sample_ns.add(A)
        sample_ns.add(B)
    if max_n > 2000:
        for v in rng.integers(1000, max_n // 2 + 1, size=120):
            sample_ns.add(int(2 * v))
    verify_mismatches = []
    for N in sorted(sample_ns):
        if N < 4:
            continue
        t = threshold_t(N)
        p_le = primes[primes <= N // 2]
        m = N - p_le
        l_brute = int(np.sum(mf[m] > t))
        g_brute = int(np.sum(is_prime[m]))
        if l_brute != L[N // 2] or g_brute != G[N // 2]:
            verify_mismatches.append(
                {"N": N, "L_fft": int(L[N // 2]), "L_brute": l_brute,
                 "G_fft": int(G[N // 2]), "G_brute": g_brute})
    timings["sample_verification"] = time.time() - t0
    print(f"sample verification: {len(sample_ns)} points, mismatches="
          f"{len(verify_mismatches)}", flush=True)
    assert not verify_mismatches, verify_mismatches[:5]
    assert identity_mismatches == 0

    S = L - G
    assert np.all(S[2:] >= 0), "S < 0 somewhere"
    min_g_overall = int(G[2:].min())

    # ---------- W(N) factor and omega_odd ----------
    t0 = time.time()
    factor = np.ones(n_idx, dtype=np.float64)   # prod_{odd l|N} (l-1)/(l-2)
    omega_odd = np.zeros(n_idx, dtype=np.uint8)
    for l in prime_list:
        if l == 2:
            continue
        if l > max_n // 2:
            break
        factor[l::l] *= (l - 1) / (l - 2)       # l odd: l|N iff l|N/2
        omega_odd[l::l] += 1
    idx_all = np.arange(n_idx)
    Ns = 2 * idx_all
    with np.errstate(divide="ignore", invalid="ignore"):
        ln_n = np.log(Ns.astype(np.float64))
        base = (ln_n ** 2) / Ns                 # 1 / (N/(ln N)^2)
    base[:2] = 0.0
    ratio_L = L * base / factor
    ratio_G = G * base / factor
    ratio_S = ratio_L - ratio_G
    del base, ln_n
    timings["W_factor_and_ratios"] = time.time() - t0

    # predicted constants
    odd_primes = np.array([p for p in prime_list if p > 2], dtype=np.float64)
    C2 = float(np.prod(1.0 - 1.0 / (odd_primes - 1.0) ** 2))
    constants = {
        "C2_twin_prime": C2,
        "predicted_G_over_W": C2,
        "predicted_S_over_W": C2 * math.log(2),
        "predicted_L_over_W": C2 * (1.0 + math.log(2)),
        "predicted_S_over_L": math.log(2) / (1.0 + math.log(2)),
        "predicted_G_over_L": 1.0 / (1.0 + math.log(2)),
        "mertens_naive_L_over_W_3exp_minus_gamma_C2":
            3.0 * math.exp(-0.5772156649015329) * C2,
        "buchstab_omega_3": (1.0 + math.log(2)) / 3.0,
        "exp_minus_gamma": math.exp(-0.5772156649015329),
    }

    def window_slice(lo, hi):
        return slice(-(-lo // 2), hi // 2 + 1)

    def window_stats(lo, hi):
        sl = window_slice(lo, hi)
        s_over_l = np.where(L[sl] > 0, S[sl] / np.maximum(L[sl], 1), np.nan)
        return {
            "lo": lo, "hi": hi,
            "L_over_W": stats(ratio_L[sl]),
            "S_over_W": stats(ratio_S[sl]),
            "G_over_W": stats(ratio_G[sl]),
            "S_over_L": stats(s_over_l),
            "min_G_count": int(G[sl].min()),
            "min_L_minus_S": int((L[sl] - S[sl]).min()),
        }

    windows = {}
    for k in range(2, 8):
        lo, hi = 10 ** k, 2 * 10 ** k
        if hi <= max_n:
            windows[f"[{lo},{hi}]"] = window_stats(lo, hi)
    for lo, hi in [(100_000, 1_000_000), (1_000_000, max_n),
                   (max_n // 2, max_n), (9 * max_n // 10, max_n)]:
        if lo < hi <= max_n:
            windows[f"[{lo},{hi}]"] = window_stats(lo, hi)

    # dyadic windows for liminf/limsup trend of G/W (= margin (L-S)/W)
    dyadic = []
    lo = 1024
    while lo * 2 <= max_n:
        hi = lo * 2
        sl = window_slice(lo, hi)
        dyadic.append({
            "lo": lo, "hi": hi,
            "G_over_W_min": float(ratio_G[sl].min()),
            "G_over_W_max": float(ratio_G[sl].max()),
            "G_over_W_mean": float(ratio_G[sl].mean()),
            "L_over_W_min": float(ratio_L[sl].min()),
            "L_over_W_max": float(ratio_L[sl].max()),
            "L_over_W_mean": float(ratio_L[sl].mean()),
            "S_over_W_max": float(ratio_S[sl].max()),
            "S_over_W_mean": float(ratio_S[sl].mean()),
            "S_over_L_max": float(np.max(S[sl] / np.maximum(L[sl], 1))),
            "S_over_L_mean": float(np.mean(S[sl] / np.maximum(L[sl], 1))),
        })
        lo = hi

    # extremal records above thresholds
    def record(idx_pos):
        N = int(2 * idx_pos)
        w = N / (math.log(N) ** 2) * float(factor[idx_pos])
        return {
            "N": N, "L": int(L[idx_pos]), "G": int(G[idx_pos]),
            "S": int(S[idx_pos]), "W": w,
            "W_factor": float(factor[idx_pos]),
            "L_over_W": float(ratio_L[idx_pos]),
            "G_over_W": float(ratio_G[idx_pos]),
            "S_over_W": float(ratio_S[idx_pos]),
            "S_over_L": float(S[idx_pos] / L[idx_pos]) if L[idx_pos] else None,
            "omega_odd": int(omega_odd[idx_pos]),
        }

    extremal = {}
    for thr in [10_000, 100_000, 1_000_000, max_n // 2, 9 * max_n // 10]:
        if thr >= max_n:
            continue
        sl = window_slice(thr, max_n)
        base_idx = sl.start
        s_over_l = S[sl] / np.maximum(L[sl], 1)
        extremal[f"N>={thr}"] = {
            "min_G_over_W": record(base_idx + int(np.argmin(ratio_G[sl]))),
            "min_L_over_W": record(base_idx + int(np.argmin(ratio_L[sl]))),
            "max_S_over_W": record(base_idx + int(np.argmax(ratio_S[sl]))),
            "max_S_over_L": record(base_idx + int(np.argmax(s_over_l))),
            "min_G_count": record(base_idx + int(np.argmin(G[sl]))),
            "max_G_over_W": record(base_idx + int(np.argmax(ratio_G[sl]))),
            "max_L_over_W": record(base_idx + int(np.argmax(ratio_L[sl]))),
        }

    # ---------- divisor-class dependence in top half ----------
    top_lo = max_n // 2
    sl = window_slice(top_lo, max_n)
    idx_top = idx_all[sl]
    fac_top = factor[sl]
    classes = {}

    def add_class(name, mask):
        if mask.sum() == 0:
            return
        classes[name] = {
            "count": int(mask.sum()),
            "mean_W_factor": float(fac_top[mask].mean()),
            "G_over_W": stats(ratio_G[sl][mask]),
            "L_over_W": stats(ratio_L[sl][mask]),
            "S_over_W": stats(ratio_S[sl][mask]),
            # raw normalisation without the divisor product:
            "G_raw_mean": float((ratio_G[sl][mask] * fac_top[mask]).mean()),
            "L_raw_mean": float((ratio_L[sl][mask] * fac_top[mask]).mean()),
            "S_raw_mean": float((ratio_S[sl][mask] * fac_top[mask]).mean()),
        }

    add_class("N=2*prime", is_prime[idx_top])
    add_class("3|N", idx_top % 3 == 0)
    add_class("3 not | N", idx_top % 3 != 0)
    add_class("5|N", idx_top % 5 == 0)
    add_class("7|N", idx_top % 7 == 0)
    add_class("3|N and 5|N", (idx_top % 3 == 0) & (idx_top % 5 == 0))
    add_class("neither 3 nor 5 divides N",
              (idx_top % 3 != 0) & (idx_top % 5 != 0))
    add_class("3,5,7 all divide N",
              (idx_top % 3 == 0) & (idx_top % 5 == 0) & (idx_top % 7 == 0))
    coprime_mask = np.ones(len(idx_top), dtype=bool)
    for l in [3, 5, 7, 11, 13]:
        coprime_mask &= idx_top % l != 0
    add_class("coprime to 3*5*7*11*13 (odd part)", coprime_mask)
    for om in [0, 1, 2, 3]:
        add_class(f"omega_odd={om}", omega_odd[sl] == om)
    add_class("omega_odd>=4", omega_odd[sl] >= 4)
    for lo_f, hi_f, name in [(0.0, 1.0000001, "W_factor=1"),
                             (1.0000001, 1.1, "1<W_factor<=1.1"),
                             (1.1, 1.5, "1.1<W_factor<=1.5"),
                             (1.5, 2.0, "1.5<W_factor<=2"),
                             (2.0, 1e9, "W_factor>2")]:
        add_class(name, (fac_top > lo_f) & (fac_top <= hi_f))

    # crude extrapolation: window mean ratio ~ a + b / ln(N_mid)
    fit_points = []
    for k in range(3, 8):
        lo, hi = 10 ** k, 2 * 10 ** k
        if hi <= max_n:
            sl_w = window_slice(lo, hi)
            fit_points.append((lo, hi, sl_w))
    if max_n >= 2_000_000:
        fit_points.append((max_n // 2, max_n, window_slice(max_n // 2, max_n)))
    extrapolation = {}
    if len(fit_points) >= 3:
        xs = np.array([1.0 / math.log(math.sqrt(lo * hi))
                       for lo, hi, _ in fit_points])
        for name, arr in [("L_over_W", ratio_L), ("G_over_W", ratio_G),
                          ("S_over_W", ratio_S)]:
            ys = np.array([arr[sl_w].mean() for _, _, sl_w in fit_points])
            b, a = np.polyfit(xs, ys, 1)
            extrapolation[name] = {
                "intercept_a": float(a), "slope_b": float(b),
                "points": [{"lo": lo, "hi": hi, "mean": float(y),
                            "inv_ln_mid": float(x)}
                           for (lo, hi, _), x, y in zip(fit_points, xs, ys)],
            }

    total_time = time.time() - t_start
    out = {
        "metadata": {
            "max_n": max_n,
            "even_N_count": int(max_n // 2 - 1),
            "numpy_version": np.__version__,
            "scipy_fft": HAVE_SCIPY,
            "runtime_seconds": total_time,
            "timings": timings,
            "max_fft_rounding_deviation": MAX_ROUND_DEV,
            "threshold_intervals": len(intervals),
            "chunk_ip": args.chunk_ip,
        },
        "verification": {
            "S_identity_direct_rs_enumeration_N_le_2000": {
                "mismatches": identity_mismatches,
                "max_abs_diff": identity_max_diff,
            },
            "sample_brute_force_points": len(sample_ns),
            "sample_mismatches": verify_mismatches,
            "S_nonnegative_everywhere": True,
            "min_G_count_overall": min_g_overall,
            "S_exceeds_L_anywhere": bool(np.any(S[2:] > L[2:])),
            "S_equals_L_anywhere_N_ge_6": bool(np.any(S[3:] == L[3:])),
        },
        "constants": constants,
        "windows": windows,
        "dyadic_windows": dyadic,
        "extremal": extremal,
        "divisor_classes_top_half": {
            "range": [top_lo, max_n],
            "classes": classes,
        },
        "extrapolation_mean_vs_inv_ln": extrapolation,
    }
    with open(args.out, "w") as f:
        json.dump(out, f, indent=1)
    print(f"wrote {args.out}  total runtime {total_time:.1f}s", flush=True)

    # ---------- stdout summary ----------
    print("\nconstants: C2=%.6f  G/W->%.6f  S/W->%.6f  L/W->%.6f  S/L->%.6f"
          % (C2, constants["predicted_G_over_W"],
             constants["predicted_S_over_W"],
             constants["predicted_L_over_W"],
             constants["predicted_S_over_L"]))
    print("\nwindow            L/W mean[min,max]        S/W mean[max]      "
          "G/W mean[min,max]        S/L mean[max]")
    for name, w in windows.items():
        print("%-18s %.4f [%.4f,%.4f]  %.4f [%.4f]  %.4f [%.4f,%.4f]  "
              "%.4f [%.4f]" % (
                  name, w["L_over_W"]["mean"], w["L_over_W"]["min"],
                  w["L_over_W"]["max"], w["S_over_W"]["mean"],
                  w["S_over_W"]["max"], w["G_over_W"]["mean"],
                  w["G_over_W"]["min"], w["G_over_W"]["max"],
                  w["S_over_L"]["mean"], w["S_over_L"]["max"]))
    print("\ndivisor classes (top half): class, count, mean W-factor, "
          "G/W mean, G raw mean, L/W mean, S/W mean")
    for name, c in classes.items():
        print("%-34s %8d  fac=%.3f  G/W=%.4f  Graw=%.4f  L/W=%.4f  S/W=%.4f"
              % (name, c["count"], c["mean_W_factor"], c["G_over_W"]["mean"],
                 c["G_raw_mean"], c["L_over_W"]["mean"],
                 c["S_over_W"]["mean"]))
    print("\nextremal (largest threshold):")
    last_key = list(extremal.keys())[-1]
    for k, rec in extremal[last_key].items():
        print(" %s %s: N=%d L=%d G=%d S=%d L/W=%.4f G/W=%.4f S/W=%.4f "
              "S/L=%.4f fac=%.3f" % (last_key, k, rec["N"], rec["L"],
                                     rec["G"], rec["S"], rec["L_over_W"],
                                     rec["G_over_W"], rec["S_over_W"],
                                     rec["S_over_L"], rec["W_factor"]))
    if extrapolation:
        print("\nextrapolated intercepts (mean ~ a + b/ln N):",
              {k: round(v["intercept_a"], 4)
               for k, v in extrapolation.items()})


if __name__ == "__main__":
    main()
