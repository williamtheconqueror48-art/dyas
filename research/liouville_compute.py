#!/usr/bin/env python3
"""BL1 Liouville-decomposition numerics (DYAS research, 13 Dec 2026).

Definitions (unordered, p <= N/2; z = floor(N^(1/3))):
  R(N)  = #{p <= N/2 prime : N-p z-rough}          (= L(N) in rough-complement.md)
  G(N)  = #{p <= N/2 prime : N-p prime}
  S(N)  = R(N) - G(N)   (balanced semiprime complements)
  Lam(N)= sum_{p<=N/2 prime, N-p rough} lambda(N-p) = S(N) - G(N)
  W(N)  = N/(log N)^2 * prod_{odd l|N} (l-1)/(l-2)

Two parts:
 1. Sampled direct computation to 10^8: sieve to 10^8 (primality +
    capped least prime factor), then for each sampled even N count
    over primes p <= N/2 directly. Deterministic seed. Windows
    [10^7,2*10^7], [5*10^7,6*10^7], [9*10^7,10^8] random even N,
    plus structured families near 10^8 (N = 2*prime, 3|N, 2^k).
 2. Optional (--arrays PATH): all-even-N statistics to 10^7 from the
    FFT arrays dumped by a rerun of rough_compute.py (L,G per N/2).
    Without --arrays this part is skipped and only sampled data is
    written; the all-N numbers in separation-liouville-bl1.md come
    from running with --arrays on that dump.

Output: JSON (default separation-liouville-data.json beside script).
Labels: VERIFIED-TO-BOUND / sampled numerics only; no asymptotic claim.
"""
import argparse
import bisect
import json
import math
import os
import time

import numpy as np

MAX_N = 100_000_000
C2 = 0.6601618158468696


def sieve(max_n):
    is_p = np.ones(max_n + 1, dtype=bool)
    is_p[:2] = False
    for i in range(2, int(max_n ** 0.5) + 1):
        if is_p[i]:
            is_p[i * i :: i] = False
    primes = np.flatnonzero(is_p).astype(np.int64)
    # capped least prime factor: mf[m] = least prime factor if <= 1000 else 9999
    mf = np.full(max_n + 1, 9999, dtype=np.uint16)
    mf[0] = mf[1] = 0
    for l in primes[primes <= 1000][::-1]:
        mf[l :: l] = l
    return is_p, primes, mf


def floor_cuberoot(n):
    z = int(round(n ** (1.0 / 3.0)))
    while (z + 1) ** 3 <= n:
        z += 1
    while z ** 3 > n:
        z -= 1
    return z


def w_factor(N, primes):
    fac, n = 1.0, N
    for l in primes:
        if l * l > n:
            break
        if n % l == 0:
            if l > 2:
                fac *= (l - 1) / (l - 2)
            while n % l == 0:
                n //= l
    if n > 2:
        fac *= (n - 1) / (n - 2)
    return fac


def counts(N, is_p, primes, mf):
    """Direct R, G, S, Lam for one even N (p <= N/2)."""
    z = floor_cuberoot(N)
    t = int(primes[bisect.bisect_right(primes, z) - 1])  # largest prime <= z
    p = primes[primes <= N // 2]
    m = N - p
    R = int(np.sum(mf[m] > t))
    G = int(np.sum(is_p[m]))  # prime complement >= N/2 > z, hence rough
    S = R - G
    Lam = S - G
    W = N / math.log(N) ** 2 * w_factor(N, primes)
    return {
        "N": int(N), "z": z, "R": R, "G": G, "S": S, "Lam": Lam,
        "W": W, "R_W": R / W, "G_W": G / W, "S_W": S / W,
        "Lam_W": Lam / W, "Lam_R": Lam / R, "G_R": G / R, "S_R": S / R,
    }


def summarise(rows):
    def agg(key):
        v = np.array([r[key] for r in rows], dtype=float)
        return {"mean": float(v.mean()), "min": float(v.min()),
                "max": float(v.max())}
    worst = max(rows, key=lambda r: r["Lam_R"])
    return {
        "count": len(rows),
        "R_W": agg("R_W"), "G_W": agg("G_W"), "Lam_W": agg("Lam_W"),
        "Lam_R": agg("Lam_R"), "G_R": agg("G_R"),
        "worst_Lam_R": worst,
        "min_G_R": min(rows, key=lambda r: r["G_R"]),
        "min_R_W": min(rows, key=lambda r: r["R_W"]),
    }


def sampled(is_p, primes, mf):
    rng = np.random.default_rng(20261213)
    out = {}
    windows = [(10_000_000, 20_000_000, 1000),
               (50_000_000, 60_000_000, 1000),
               (90_000_000, 100_000_000, 2000)]
    for lo, hi, k in windows:
        ns = 2 * rng.integers(lo // 2, hi // 2 + 1, size=k)
        rows = [counts(int(n), is_p, primes, mf) for n in ns]
        out[f"random[{lo},{hi}]"] = summarise(rows)
        print(f"random[{lo},{hi}] done", flush=True)
    # structured families near 1e8: N = 2*prime (W-factor 1, the
    # extremal class in the all-N data), 3 | N, powers of two
    cand = primes[(primes > 45_000_000) & (primes <= 50_000_000)]
    pick = cand[rng.integers(0, len(cand), size=500)]
    rows = [counts(int(2 * q), is_p, primes, mf) for q in pick]
    out["structured N=2*prime in (9e7,1e8]"] = summarise(rows)
    ns = 6 * rng.integers(15_000_000, 16_666_667, size=500)
    rows = [counts(int(n), is_p, primes, mf) for n in ns]
    out["structured 3|N in [9e7,1e8]"] = summarise(rows)
    rows = [counts(2 ** k, is_p, primes, mf) for k in range(20, 27)]
    out["powers_of_two"] = rows
    out["spot"] = [counts(n, is_p, primes, mf)
                   for n in (1_000_000, 10_000_000, 99_999_998, 100_000_000)]
    return out


def all_n_stats(path):
    """All even N <= 1e7 from FFT arrays (R = L, G) dumped by rough_compute.py."""
    d = np.load(path)
    R, G = d["L"], d["G"]
    S, Lam = R - G, R - 2 * G
    idx = np.arange(len(R))
    N = 2 * idx
    max_n = int(N[-1])
    is_p = np.ones(max_n + 1, dtype=bool)
    is_p[:2] = False
    for i in range(2, int(max_n ** 0.5) + 1):
        if is_p[i]:
            is_p[i * i :: i] = False
    primes = np.flatnonzero(is_p)
    fac = np.ones(len(R))
    for l in primes:
        if l == 2:
            continue
        if l > max_n // 2:
            break
        fac[l::l] *= (l - 1) / (l - 2)  # l odd: l | N iff l | N/2
    with np.errstate(all="ignore"):
        W = np.where(N > 1, N / np.log(np.maximum(N, 2)) ** 2 * fac, np.nan)
    out = {}
    for lo, hi in [(100, 1000), (1000, 10000), (10000, 100000),
                   (100000, 1000000), (1000000, 10000000),
                   (9000000, 10000000)]:
        m = (N >= lo) & (N <= hi) & (R > 0)
        lr = Lam[m] / R[m]
        i = int(np.argmax(np.where(m, Lam / np.maximum(R, 1), -9)))
        out[f"[{lo},{hi}]"] = {
            "count": int(m.sum()),
            "R_W_mean": float(np.mean(R[m] / W[m])),
            "R_W_min": float(np.min(R[m] / W[m])),
            "Lam_W_mean": float(np.mean(Lam[m] / W[m])),
            "Lam_W_max": float(np.max(Lam[m] / W[m])),
            "Lam_R_mean": float(lr.mean()),
            "Lam_R_max": float(lr.max()),
            "Lam_R_argmax": {"N": int(N[i]), "R": int(R[i]), "G": int(G[i]),
                             "S": int(S[i]), "Lam": int(Lam[i])},
            "G_R_mean": float(np.mean(G[m] / R[m])),
            "G_R_min": float(np.min(G[m] / R[m])),
        }
    for lo in (4, 100, 1000, 10000, 100000, 1000000):
        m = (N >= lo) & (R > 0)
        lr = np.where(m, Lam / np.maximum(R, 1), -9)
        i = int(np.argmax(lr))
        out[f"max_Lam_R_N>={lo}"] = {
            "Lam_R": float(lr[i]), "N": int(N[i]), "R": int(R[i]),
            "G": int(G[i]), "S": int(S[i]), "Lam": int(Lam[i]),
            "eta_max_allowed": float(1 - lr[i]),
        }
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--arrays", default=None,
                    help="npz with L,G arrays from rough_compute.py rerun")
    ap.add_argument("--out", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)),
        "separation-liouville-data.json"))
    args = ap.parse_args()
    t0 = time.time()
    is_p, primes, mf = sieve(MAX_N)
    print(f"sieve to {MAX_N}: {time.time()-t0:.1f}s, pi={len(primes)}",
          flush=True)
    # cross-checks against FFT all-N values (rough-data.json run):
    # N=10^6: R=8824, G=5402 ; N=10^7: R=63974, G=38807
    for n, r_exp, g_exp in [(1_000_000, 8824, 5402), (10_000_000, 63974, 38807)]:
        c = counts(n, is_p, primes, mf)
        assert (c["R"], c["G"]) == (r_exp, g_exp), (n, c)
    print("cross-checks vs FFT arrays: OK", flush=True)
    data = {
        "metadata": {
            "definitions": "unordered p<=N/2, z=floor(N^(1/3)), "
                           "R=rough count, Lam=S-G, W as in rough-complement.md",
            "seed": 20261213,
            "heuristic": {
                "R_W": C2 * (1 + math.log(2)),
                "G_W": C2,
                "S_W": C2 * math.log(2),
                "Lam_W": C2 * (math.log(2) - 1),
                "Lam_R": (math.log(2) - 1) / (1 + math.log(2)),
                "G_R": 1 / (1 + math.log(2)),
                "c_R_in_S_units": (1 + math.log(2)) / 2,
            },
        },
        "sampled_to_1e8": sampled(is_p, primes, mf),
    }
    if args.arrays:
        data["all_even_N_to_1e7"] = all_n_stats(args.arrays)
    data["metadata"]["runtime_seconds"] = time.time() - t0
    with open(args.out, "w") as f:
        json.dump(data, f, indent=1)
    print(f"wrote {args.out} in {time.time()-t0:.1f}s")


if __name__ == "__main__":
    main()
