#!/usr/bin/env python3
"""DYAS (δυάς) independent cross-check of the C verifier.

Three methods that share no code with dyas_verify.c:
  1. Python bytearray sieve to 10^7 + NumPy vectorised minimal-prime
     assignment (for each prime p in increasing order, mark every even n
     with n-p prime that is not yet assigned). Compared entry-by-entry
     against the C program's minprime_le_1e7.bin: full overlap to 10^7.
  2. FFT convolution (overlap-add blocks) of the prime indicator with
     itself to 10^7, giving ordered pair counts; r(n) derived and checked
     > 0 for every even n in [4, 10^7], r(100) = 6, and spot-checked
     against direct prime-list counting at seeded random n.
     Saves r for even n <= 10^7 to <raw>/r_evens_le_1e7.npy
     (index k = n/2, k = 0..5,000,000; entries k<2 are 0).
  3. Deterministic Miller-Rabin (bases 2, 7, 61; exact below 2^32)
     re-derivation of the minimal prime at seeded random samples of the
     C program's sampled_minprime.tsv with n > 10^7 (up to the bound).

Usage: crosscheck.py [RAWDIR]   (default: ./raw next to this script)
Writes <RAWDIR>/crosscheck.json and prints a summary.
Verification to a bound is not a proof of Goldbach's conjecture.
"""
import json, math, os, random, sys, time
import numpy as np

RAW = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "raw")
LIM = 10_000_000
out = {"overlap_bound": LIM}
t_all = time.time()

# ---------- 1. Python sieve + vectorised minimal primes ----------
t0 = time.time()
isprime = bytearray(b"\x01") * (LIM + 1)
isprime[0:2] = b"\x00\x00"
for i in range(2, int(LIM ** 0.5) + 1):
    if isprime[i]:
        step = i
        start = i * i
        isprime[start:LIM + 1:step] = b"\x00" * ((LIM - start) // step + 1)
primes = [i for i in range(2, LIM + 1) if isprime[i]]
out["pi_1e7_python"] = len(primes)
assert len(primes) == 664579, len(primes)

isp_np = np.frombuffer(bytes(isprime), dtype=np.uint8)
evens = np.arange(4, LIM + 1, 2, dtype=np.int32)          # n = 4,6,...,10^7
minp = np.zeros(len(evens), dtype=np.int32)
unassigned = np.ones(len(evens), dtype=bool)
for p in primes:
    if not unassigned.any():
        break
    q = evens - p
    ok = unassigned & (q >= 2) & (isp_np[np.maximum(q, 0)] == 1)
    minp[ok] = p
    unassigned &= ~ok
out["python_unassigned_evens_le_1e7"] = int(unassigned.sum())
out["python_max_minprime_le_1e7"] = int(minp.max())
out["python_max_minprime_n_le_1e7"] = int(evens[minp.argmax()])

c_bin = np.fromfile(os.path.join(RAW, "minprime_le_1e7.bin"), dtype="<u4")
assert len(c_bin) == LIM // 2 + 1, len(c_bin)
c_minp = c_bin[2:].astype(np.int32)                        # k=2 -> n=4
mismatch = int(np.count_nonzero(c_minp != minp))
out["minprime_mismatches_le_1e7"] = mismatch
out["t_python_sieve_minprime_s"] = round(time.time() - t0, 3)
print(f"[1] python sieve+minprime to 1e7: pi={len(primes)} unassigned={out['python_unassigned_evens_le_1e7']} "
      f"max_minprime={out['python_max_minprime_le_1e7']} at n={out['python_max_minprime_n_le_1e7']} "
      f"mismatches_vs_C={mismatch} ({out['t_python_sieve_minprime_s']}s)")
del evens, minp, unassigned, c_bin, c_minp

# ---------- 2. FFT convolution r(n) to 10^7 ----------
t0 = time.time()
a = isp_np.astype(np.float64)                              # prime indicator 0..10^7
B = 1 << 21                                                # block size
F = 1 << 23                                                # FFT size >= 2B
starts = list(range(0, LIM + 1, B))
c = np.zeros(LIM + 1, dtype=np.float64)                    # ordered pairs, sums <= 10^7
for ii, si in enumerate(starts):
    bi = np.zeros(B); seg = a[si:si + B]; bi[:len(seg)] = seg
    Fi = np.fft.rfft(bi, F)
    for sj in starts[ii:]:
        bj = np.zeros(B); seg = a[sj:sj + B]; bj[:len(seg)] = seg
        conv = np.fft.irfft(Fi * np.fft.rfft(bj, F), F)
        shift = si + sj
        if shift > LIM:
            continue
        take = min(F, LIM + 1 - shift)
        c[shift:shift + take] += (1.0 if sj == si else 2.0) * conv[:take]
        del bj, conv
    del bi, Fi
del a
c_round = np.rint(c)
out["fft_max_rounding_error"] = float(np.abs(c - c_round).max())
c_int = c_round.astype(np.int64)
del c, c_round
# r(n): unordered pairs p<=q. ordered c(n) = 2*r(n) - [n/2 prime]
r_evens = np.zeros(LIM // 2 + 1, dtype=np.int32)           # index k=n/2
half_prime = isp_np[0:LIM // 2 + 1].astype(np.int64)       # isprime[k], k=n/2
num = c_int[0::2] + half_prime
assert np.all(num % 2 == 0)
r_evens[:] = (num // 2).astype(np.int32)
out["r_100"] = int(r_evens[50])
out["evens_le_1e7_with_r_zero"] = int(np.count_nonzero(r_evens[2:] == 0))
out["r_1e6"] = int(r_evens[500000])
out["r_1e7"] = int(r_evens[5000000])
# spot-check r against direct counting
rng = random.Random(20261213)
primes_np = np.array(primes, dtype=np.int32)
spot_bad = 0
for _ in range(200):
    n = rng.randrange(4, LIM + 1, 2)
    p = primes_np[primes_np <= n // 2]
    direct = int(np.count_nonzero(isp_np[n - p] == 1))
    if direct != int(r_evens[n // 2]):
        spot_bad += 1
out["r_spotcheck_direct_mismatches"] = spot_bad
out["r_spotcheck_count"] = 200
np.save(os.path.join(RAW, "r_evens_le_1e7.npy"), r_evens)
out["t_fft_r_s"] = round(time.time() - t0, 3)
print(f"[2] FFT r(n) to 1e7: max_round_err={out['fft_max_rounding_error']:.2e} r(100)={out['r_100']} "
      f"r(1e6)={out['r_1e6']} r(1e7)={out['r_1e7']} zero_r_evens={out['evens_le_1e7_with_r_zero']} "
      f"spot_mismatches={spot_bad}/200 ({out['t_fft_r_s']}s)")
del c_int, num, half_prime, r_evens, primes_np

# ---------- 3. Miller-Rabin samples beyond 10^7 ----------
t0 = time.time()
def is_prime_mr(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for base in (2, 7, 61):                               # exact for n < 2^32
        if base % n == 0:
            continue
        x = pow(base, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True

samples = []
with open(os.path.join(RAW, "sampled_minprime.tsv")) as f:
    next(f)
    for line in f:
        n, p = line.split()
        if int(n) > LIM:
            samples.append((int(n), int(p)))
rng2 = random.Random(20261213)
chosen = rng2.sample(samples, 3000)
small_primes = [p for p in primes if p <= 100000]
bad = 0
for n, p_c in chosen:
    found = None
    for p in small_primes:
        if p > n // 2:
            break
        if is_prime_mr(n - p):
            found = p
            break
    if found != p_c or not is_prime_mr(p_c) or not is_prime_mr(n - p_c):
        bad += 1
out["mr_sample_count"] = len(chosen)
out["mr_sample_n_range"] = [min(n for n, _ in chosen), max(n for n, _ in chosen)]
out["mr_sample_mismatches"] = bad
out["t_mr_s"] = round(time.time() - t0, 3)
print(f"[3] Miller-Rabin minprime re-derivation: {len(chosen)} samples n in "
      f"[{out['mr_sample_n_range'][0]}, {out['mr_sample_n_range'][1]}], mismatches={bad} ({out['t_mr_s']}s)")

out["t_total_s"] = round(time.time() - t_all, 3)
with open(os.path.join(RAW, "crosscheck.json"), "w") as f:
    json.dump(out, f, indent=2)
print(json.dumps(out, indent=2))
assert mismatch == 0 and bad == 0 and spot_bad == 0
assert out["evens_le_1e7_with_r_zero"] == 0 and out["r_100"] == 6
print("CROSSCHECK PASSED")
