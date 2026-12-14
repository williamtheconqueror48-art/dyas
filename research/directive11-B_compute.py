#!/usr/bin/env python3
"""DYAS Directive 11 fragment B: exponential-sum numerics.

Variants on m in [N/2, N-2], z=floor(N^(1/3)), B0=2^J<=sqrt(N)<2^(J+1):
  bare_main  c_main(m)=mu(t)M_s(B0/t), t in {1, r prime z<r<=B0}
  bare_comp  rho_N(m)lambda(m);  bare_a1 = bare_comp minus m=r^2 terms
  pw_*       same coefficient times 1[N-m prime]
FFT grid alpha=k/(2N); minor arcs here exclude |alpha-a/q|<=Q/(qN), q<=Q
(narrower than Directive 11 main text width Q/N, hence a larger minor set).
Rational S(a/q) exact via residue-class sums. Output directive11-B-data.json.
"""
import json, math
from fractions import Fraction
import numpy as np


def primes_upto(n):
    sieve = np.ones(n + 1, dtype=bool); sieve[:2] = False
    for i in range(2, int(n ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i::i] = False
    return np.flatnonzero(sieve), sieve


def mu_upto(n, primes):
    mu = np.ones(n + 1, dtype=np.int64); mu[0] = 0
    for p in primes:
        if p > n: break
        mu[p::p] *= -1
        if p * p <= n: mu[p * p::p * p] = 0
    return mu


def build(N):
    primes, isprime = primes_upto(N)
    z = int(round(N ** (1 / 3)))
    while (z + 1) ** 3 <= N: z += 1
    while z ** 3 > N: z -= 1
    B0 = 1
    while B0 * 2 <= math.isqrt(N): B0 *= 2
    smooth = np.ones(N + 1, dtype=bool); smooth[0] = False
    for p in primes:
        if p > z: smooth[p::p] = False
        if p * p <= N: smooth[p * p::p * p] = False
    d1 = np.flatnonzero(smooth)
    mu = mu_upto(B0, primes)
    lo, hi = N // 2, N - 2
    ms = np.arange(lo, hi + 1)
    cmain = np.zeros(len(ms), dtype=np.int64)
    A_b = np.zeros(B0 + 1, dtype=np.int64)
    A_bare = np.zeros(B0 + 1, dtype=np.int64)
    for bp in range(1, B0 + 1):
        if mu[bp] == 0: continue
        ds = d1[np.searchsorted(d1, (lo + bp - 1) // bp):
                np.searchsorted(d1, hi // bp, side='right')]
        ds = ds[np.gcd(ds, bp) == 1]
        m = bp * ds
        A_bare[bp] = len(ds)
        A_b[bp] = int(np.sum(isprime[N - m]))
        np.add.at(cmain, m - lo, mu[bp])
    comp = np.zeros(len(ms), dtype=np.int64)
    comp[isprime[ms]] = -1
    for p in primes:
        if p <= z: continue
        if p * p > hi: break
        qs = primes[(primes >= max(p, (lo + p - 1) // p)) & (primes <= hi // p)]
        comp[p * qs - lo] += 1
    a1 = comp.copy()
    for r in primes:
        if r <= z: continue
        if r * r > hi: break
        if r * r >= lo: a1[r * r - lo] = 0
    pw = isprime[N - ms].astype(np.int64)
    variants = {'bare_main': cmain, 'bare_comp': comp, 'bare_a1': a1,
                'pw_main': cmain * pw, 'pw_comp': comp * pw, 'pw_a1': a1 * pw}
    return ms, variants, z, B0, primes, A_b, A_bare


def rational_peaks(ms, variants, N, qs):
    logN = math.log(N); W = N / logN ** 2; out = {}
    for q in qs:
        row = {}
        for name, c in variants.items():
            scale = W if name.startswith('pw') else N / logN
            r = np.bincount(ms % q, weights=c.astype(float), minlength=q)
            F = np.fft.fft(r)
            cop = [a for a in range(1, q) if math.gcd(a, q) == 1] or [0]
            amax = max(cop, key=lambda a: abs(F[a]))
            row[name] = {'S1_scaled': float(abs(F[1]) / scale),
                         'max_coprime_scaled': float(abs(F[amax]) / scale),
                         'amax': int(amax)}
        out[str(q)] = row
    return out


def fft_minor(N, variants, Qlist=(10, 30, 100)):
    M = 2 * N; logN = math.log(N); out = {}
    for name, c in variants.items():
        arr = np.zeros(M); arr[N // 2:N // 2 + len(c)] = c.astype(float)
        mag = np.abs(np.fft.rfft(arr)); del arr
        row = {'global_max_over_N': float(mag.max() / N), 'minor': {}}
        for Q in Qlist:
            mask = np.ones(len(mag), dtype=bool)
            for q in range(1, Q + 1):
                half = 2 * Q / q
                for a in range(q + 1):
                    ctr = a * M / q
                    k0 = max(0, int(math.floor(ctr - half)))
                    k1 = min(len(mag) - 1, int(math.ceil(ctr + half)))
                    mask[k0:k1 + 1] = False
            idx = int(np.argmax(np.where(mask, mag, 0)))
            row['minor'][str(Q)] = {
                'max': float(mag[idx]), 'max_over_N': float(mag[idx] / N),
                'ratios_logA': {str(A): float(mag[idx] * logN ** A / N)
                                for A in (1, 2, 3, 4, 5)},
                'alpha': idx / M,
                'approx': str(Fraction(idx, M).limit_denominator(100000))}
        out[name] = row; del mag
    return out


def main():
    data = {}
    for N in (1048576, 4194304, 16777216, 67108864):
        ms, variants, z, B0, primes, A_b, A_bare = build(N)
        logN = math.log(N); W = N / logN ** 2
        stats = {}
        for name, c in variants.items():
            stats[name] = {
                'support': int(np.count_nonzero(c)),
                'L1_over_N': float(np.sum(np.abs(c)) / N),
                'L2sq_over_N': float(np.sum(c.astype(float) ** 2) / N),
                'sum0_over_NlogN': float(np.sum(c) / (N / logN)),
                'sum0_over_W': float(np.sum(c) / W),
                'L1_over_W': float(np.sum(np.abs(c)) / W),
                'L2sq_over_W': float(np.sum(c.astype(float) ** 2) / W)}
        align_q = [int(primes[np.searchsorted(primes, t)])
                   for t in (z, 2 * z, B0 // 2, B0, 2 * B0)]
        align_q += [510510, 32768, 2187, 625]
        entry = {'z': z, 'B0': B0, 'logN': logN, 'W_singular1': W,
                 'stats': stats,
                 'ungrouped_A_sum_over_W': float(A_b.sum() / W),
                 'ungrouped_Abare_sum_over_N': float(A_bare.sum() / N),
                 'rationals': rational_peaks(
                     ms, variants, N,
                     [2, 3, 5, 7, 11, 30, 42, 70, 105, 210, 2310, 30030,
                      4, 8, 9, 25, 27, 64, 512, 4096]),
                 'alignment_1_over_q': rational_peaks(ms, variants, N, align_q)}
        if N <= 16777216:
            entry['fft_minor'] = fft_minor(N, variants)
        data[str(N)] = entry
        print(f"N={N} z={z} B0={B0} bare_main sum0*logN/N="
              f"{stats['bare_main']['sum0_over_NlogN']:.4f} pw_main sum0/W="
              f"{stats['pw_main']['sum0_over_W']:.4f}", flush=True)
    with open('directive11-B-data.json', 'w') as f:
        json.dump(data, f, indent=1)
    print('wrote directive11-B-data.json')


if __name__ == '__main__':
    main()
