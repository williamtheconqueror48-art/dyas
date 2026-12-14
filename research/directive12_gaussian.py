#!/usr/bin/env python3
"""
DYAS Directive 12, workstream A: Gaussian / Eisenstein norm geometry.

Exact enumeration (no sampling) of Gaussian integers by norm.
Factorisation data are obtained from the rational-prime factorisation
of the norm, using the classification of rational primes in Z[i]:

  p = 2        ramified:  (1+i),        ideal norm 2
  p = 1 mod 4  split:     pi, conj(pi), ideal norm p
  p = 3 mod 4  inert:     p itself,     ideal norm p^2

Hence, for alpha in Z[i] with n = N(alpha) = a^2 + b^2,

  Omega_i(alpha) = v_2(n) + sum_{p=1(4)} v_p(n)
                   + (1/2) sum_{p=3(4)} v_p(n)          [exact]
  min prime-ideal norm dividing alpha
                 = min_{p|n} (p if p=2 or p=1(4) else p^2)  [exact]

(v_p(n) is even for p=3 mod 4 when n is a sum of two squares.)
Both formulae are validated in-script against brute-force Gaussian
trial division for all alpha of norm <= 500.

Objects computed
----------------
1. Global angular/Hecke sums in annuli X/2 < N(alpha) <= X:
   mean of Xi_k(alpha) = (alpha/|alpha|)^(4k), k=1,2, over prime
   elements (Omega=1), semiprimes (Omega=2), Omega=3, and rough
   elements.  Xi_k is unit-invariant and multiplicative.
2. Joint (Goldbach-type) correlation by exact 2-D FFT convolution:
   targets nu even (1+i | nu), a,b > 0, X/2 < N(nu) <= X;
   pi ranges over Gaussian prime elements with N(pi) <= X;
   beta = nu - pi must satisfy N(beta) <= X and be Y-rough,
   Y = X^(1/3) (no prime-ideal factor of norm <= Y), beta not a unit.
   Then Omega_i(beta) <= 2 exactly, and
       G_i(nu) = #{pi: beta prime},  S_i(nu) = #{pi: beta semiprime},
       R_i = G_i + S_i,  L_i = S_i - G_i = sum_pi rho_Y(beta) lambda_i(beta).
   Angular versions L_{i,k}(nu) = sum_pi rho_Y(beta) lambda_i(beta) Xi_k(beta),
   and the parity-twist control: replacing the complement weight
   rho_Y(beta) by rho_Y(beta)(1+lambda_i(beta)) sends L_i to
   R_i + L_i = 2 S_i (positive), and L_{i,k} to R_{i,k} + L_{i,k}.
3. Local-density (Type-I) twist control: for Gaussian divisors d of
   small norm, sum_{d|beta, N(beta)<=X} (1+lambda_i(beta)) divided by
   #{d|beta}: the parity twist's local densities vs the true ones.
4. Eisenstein analogue (brief): Z[omega], norm a^2-ab+b^2,
   Omega_E from rational factorisation (p=3 ramified, p=1 mod 3 split,
   p=2 mod 3 inert with coefficient 1/2), Xi^E_1 = (alpha/|alpha|)^6.

Output: directive12_gaussian-data.json next to this script, plus a
printed summary.  Deterministic; no randomness anywhere.
"""
import json
import math
import os
import sys
from fractions import Fraction

import numpy as np
from scipy.fft import fft2, ifft2, next_fast_len

HERE = os.path.dirname(os.path.abspath(__file__))
QUICK = "--quick" in sys.argv


# ---------------------------------------------------------------- sieve
def linear_sieve(nmax):
    """Return (omega2, minideal, is_prime) for integers 0..nmax.

    omega2[n]   = 2 * [v_2(n) + sum_{p=1(4)} v_p(n)
                       + (1/2) sum_{p=3(4)} v_p(n)]   (integer)
    minideal[n] = min_{p|n} (p if p=2 or p=1(4) else p^2), inf if n<=1
    """
    omega2 = np.zeros(nmax + 1, dtype=np.int64)
    minideal = np.full(nmax + 1, 10**9, dtype=np.int64)
    is_prime = np.ones(nmax + 1, dtype=bool)
    is_prime[:2] = False
    spf = np.zeros(nmax + 1, dtype=np.int64)
    exp_spf = np.zeros(nmax + 1, dtype=np.int64)
    primes = []
    for n in range(2, nmax + 1):
        if spf[n] == 0:
            spf[n] = n
            exp_spf[n] = 1
            primes.append(n)
            coeff2 = 1 if n % 4 == 3 else 2       # 2*coeff of v_p
            omega2[n] = coeff2
            minideal[n] = n * n if n % 4 == 3 else n
        for p in primes:
            m = n * p
            if m > nmax:
                break
            spf[m] = p
            coeff2 = 1 if p % 4 == 3 else 2
            ideal = p * p if p % 4 == 3 else p
            if p == spf[n]:
                exp_spf[m] = exp_spf[n] + 1
                omega2[m] = omega2[n] + coeff2
                minideal[m] = minideal[n]
                break
            else:
                exp_spf[m] = 1
                omega2[m] = omega2[n] + coeff2
                minideal[m] = min(minideal[n], ideal)
    for p in primes:
        is_prime[p] = True
    # is_prime was initialised True; fix composites
    is_prime[:] = False
    is_prime[primes] = True
    return omega2, minideal, is_prime, primes


def omega2_eisenstein(nmax, primes):
    """2*Omega_E for an Eisenstein integer of norm n (formula in n)."""
    out = np.zeros(nmax + 1, dtype=np.int64)
    for p in primes:
        if p > nmax:
            break
        coeff2 = 1 if p % 3 == 2 else 2           # inert p=2 mod 3: 1/2
        pw = p
        while pw <= nmax:
            out[pw::pw] += coeff2
            if pw > nmax // p:
                break
            pw *= p
    return out


# ------------------------------------------------- brute-force validation
def brute_omega_full(a, b):
    """Omega via repeatedly dividing out a smallest-norm prime divisor.

    A smallest-norm non-unit divisor is automatically a prime element.
    """
    count = 0
    while a * a + b * b > 1:
        n = a * a + b * b
        r = int(math.isqrt(n)) + 1
        best = None
        for c in range(-r, r + 1):
            for d in range(-r, r + 1):
                nb = c * c + d * d
                if nb <= 1 or nb >= n:
                    continue
                if (a * c + b * d) % nb == 0 and (b * c - a * d) % nb == 0:
                    if best is None or nb < best[0]:
                        best = (nb, c, d)
        if best is None:
            count += 1
            break
        nb, c, d = best
        a, b = (a * c + b * d) // nb, (b * c - a * d) // nb
        count += 1
    return count


def validate(omega2, bound=500):
    checked = 0
    r = int(math.isqrt(bound)) + 1
    for a in range(-r, r + 1):
        for b in range(-r, r + 1):
            n = a * a + b * b
            if n <= 1 or n > bound:
                continue
            assert omega2[n] % 2 == 0, (a, b, n)
            assert omega2[n] // 2 == brute_omega_full(a, b), (a, b)
            checked += 1
    return checked


# ------------------------------------------------------------- global sums
def global_angular(X, omega2, minideal):
    """Annulus X/2 < N(alpha) <= X, all alpha (units included in counts
    only through their associates; Xi_k is unit-invariant)."""
    R = int(math.isqrt(X))
    Y = X ** (1.0 / 3.0)
    cats = {1: [], 2: [], 3: []}                   # Omega -> list of Xi_1
    rough_xi = []
    axis_prime = 0
    total = 0
    for a in range(-R, R + 1):
        bmax = int(math.isqrt(X - a * a)) if a * a <= X else -1
        if bmax < 0:
            continue
        b = np.arange(-bmax, bmax + 1)
        norm = a * a + b * b
        mask = norm > X // 2
        if not mask.any():
            continue
        b, norm = b[mask], norm[mask]
        total += len(b)
        om2 = omega2[norm]
        assert (om2 % 2 == 0).all()
        om = om2 // 2
        xi1 = ((a + 1j * b) / np.sqrt(norm)) ** 4
        for k in (1, 2, 3):
            sel = om == k
            if sel.any():
                cats[k].append(xi1[sel])
        rough = minideal[norm] > Y
        if rough.any():
            rough_xi.append(xi1[rough])
        axis_prime += int(((om == 1) & ((a == 0) | (b == 0))).sum())
    out = {"X": X, "annulus_points": int(total), "Y_cuberoot": Y}
    for k in (1, 2, 3):
        v = np.concatenate(cats[k]) if cats[k] else np.array([])
        out[f"omega{k}"] = {
            "count": int(len(v)),
            "mean_xi1_abs": float(abs(v.mean())) if len(v) else None,
            "mean_xi2_abs": float(abs((v ** 2).mean())) if len(v) else None,
            "random_scale_1_sqrt_count": float(1.0 / math.sqrt(len(v))) if len(v) else None,
        }
    v = np.concatenate(rough_xi)
    out["rough"] = {"count": int(len(v)),
                    "mean_xi1_abs": float(abs(v.mean())),
                    "mean_xi2_abs": float(abs((v ** 2).mean()))}
    out["axis_prime_count"] = axis_prime
    out["axis_prime_fraction_of_primes"] = axis_prime / out["omega1"]["count"]
    return out


# ------------------------------------------------------------ joint sums
def joint(X, omega2, minideal):
    R = int(math.isqrt(X))
    Y = X ** (1.0 / 3.0)
    coords = np.arange(-R, R + 1)
    A, B = np.meshgrid(coords, coords, indexing="ij")
    norm = A * A + B * B
    nc = np.minimum(norm, X)
    om = omega2[nc] // 2
    inside = (norm > 1) & (norm <= X)
    prime = inside & (om == 1)
    rough = inside & (minideal[nc] > Y)
    assert (om[rough] <= 2).all()                  # exact identity range
    lam = np.where(om == 1, -1.0, np.where(om == 2, 1.0, 0.0))
    xi1 = np.zeros(norm.shape, dtype=complex)
    xi1[inside] = ((A[inside] + 1j * B[inside]) / np.sqrt(norm[inside])) ** 4

    P = prime.astype(float)
    fields = {
        "G": (rough & (om == 1)).astype(float),
        "S": (rough & (om == 2)).astype(float),
        "R": rough.astype(float),
        "L": np.where(rough, lam, 0.0),
        "Lk1": np.where(rough, lam * xi1, 0.0),
        "Lk2": np.where(rough, lam * xi1 ** 2, 0.0),
        "Rk1": np.where(rough, xi1, 0.0),
        "Gk1": np.where(rough & (om == 1), xi1, 0.0),
        "Sk1": np.where(rough & (om == 2), xi1, 0.0),
        "Pk1_beta": np.where(rough & (om == 1), xi1, 0.0),  # alias of Gk1
    }
    # sector variant: pi and beta both in open first quadrant
    quad = (A > 0) & (B > 0)
    Pq = (prime & quad).astype(float)
    fields_q = {
        "G": (rough & quad & (om == 1)).astype(float),
        "S": (rough & quad & (om == 2)).astype(float),
        "R": (rough & quad).astype(float),
        "L": np.where(rough & quad, lam, 0.0),
        "Lk1": np.where(rough & quad, lam * xi1, 0.0),
        "Rk1": np.where(rough & quad, xi1, 0.0),
        "Gk1": np.where(rough & quad & (om == 1), xi1, 0.0),
        "Sk1": np.where(rough & quad & (om == 2), xi1, 0.0),
    }

    def convolutions(kernel, flds):
        grid = kernel.shape[0]
        size = next_fast_len(2 * grid - 1)
        FK = fft2(kernel, s=(size, size))
        res = {}
        for name, v in flds.items():
            C = ifft2(FK * fft2(v, s=(size, size)))
            # C[i,j] = sum_pi kernel[pi] v[nu-pi], nu coords (i-2R, j-2R)
            res[name] = C
        return res

    conv = convolutions(P, fields)
    conv_q = convolutions(Pq, fields_q)

    # targets: a,b>0, X/2 < N(nu) <= X, even (a+b even)
    na = np.arange(1, R + 1)
    NA, NB = np.meshgrid(na, na, indexing="ij")
    nnorm = NA * NA + NB * NB
    tmask = (nnorm > X // 2) & (nnorm <= X) & ((NA + NB) % 2 == 0)
    ti, tj = np.nonzero(tmask)
    idx = (ti + 1 + 2 * R, tj + 1 + 2 * R)         # na = ti+1 etc.
    vals = {k: np.round(v[idx].real) if k in ("G", "S", "R", "L")
            else v[idx] for k, v in conv.items()}
    # exactness check of the identity on every target
    assert np.allclose(vals["L"], vals["S"] - vals["G"], atol=1e-6)
    assert np.allclose(vals["R"], vals["G"] + vals["S"], atol=1e-6)
    G, S, Rr, L = vals["G"], vals["S"], vals["R"], vals["L"]
    vals_q = {k: v[idx] for k, v in conv_q.items()}
    Gq, Sq, Lq = (np.round(vals_q["G"].real), np.round(vals_q["S"].real),
                  np.round(vals_q["L"].real))
    assert np.allclose(Lq, Sq - Gq, atol=1e-6)

    xi_nu = ((NA[tmask] + 1j * NB[tmask]) / np.sqrt(nnorm[tmask])) ** 4

    def phase_stats(num, den):
        # num/(Xi_1(nu)*den): removes target-direction coherence
        m = den > 0
        r = num[m] / (xi_nu[m] * den[m])
        return {"mean_real": float(r.real.mean()),
                "mean_imag": float(r.imag.mean()),
                "mean_abs": float(np.abs(r).mean())}

    def ratio_stats(num, den):
        m = den > 0
        r = num[m] / den[m]
        return {"mean": float(r.mean()), "median": float(np.median(r)),
                "min": float(r.min()), "max": float(r.max())}

    out = {
        "X": X, "Y_cuberoot": Y, "targets": int(tmask.sum()),
        "mean_G": float(G.mean()), "mean_S": float(S.mean()),
        "mean_R": float(Rr.mean()), "mean_L": float(L.mean()),
        "min_G": float(G.min()), "frac_targets_L_negative": float((L < 0).mean()),
        "frac_targets_G_positive": float((G > 0).mean()),
        "L_over_R": ratio_stats(L, Rr),
        "S_over_G": ratio_stats(S, G),
        "twist_Lprime_over_R": ratio_stats(2 * S, Rr),   # R+L = 2S
        "abs_Lk1_over_R": ratio_stats(np.abs(vals["Lk1"]), Rr),
        "abs_Lk2_over_R": ratio_stats(np.abs(vals["Lk2"]), Rr),
        "abs_twist_k1_over_R": ratio_stats(np.abs(vals["Rk1"] + vals["Lk1"]), Rr),
        "abs_Gk1_over_G": ratio_stats(np.abs(vals["Gk1"]), G),
        "abs_Sk1_over_S": ratio_stats(np.abs(vals["Sk1"]), S),
        "mean_abs_Lk1": float(np.abs(vals["Lk1"]).mean()),
        "phase_Lk1_over_R": phase_stats(vals["Lk1"], Rr),
        "phase_Rk1_over_R": phase_stats(vals["Rk1"], Rr),
        "phase_Gk1_over_G": phase_stats(vals["Gk1"], G),
        "phase_Sk1_over_S": phase_stats(vals["Sk1"], S),
        "phase_twistk1_over_R": phase_stats(vals["Rk1"] + vals["Lk1"], Rr),
        "sector_quadrant": {
            "mean_G": float(Gq.mean()), "mean_S": float(Sq.mean()),
            "mean_L": float(Lq.mean()), "min_G": float(Gq.min()),
            "frac_targets_L_negative": float((Lq < 0).mean()),
            "L_over_R": ratio_stats(Lq, Gq + Sq),
            "abs_Lk1_over_R": ratio_stats(np.abs(vals_q["Lk1"]), Gq + Sq),
            "phase_Lk1_over_R": phase_stats(vals_q["Lk1"], Gq + Sq),
            "phase_Rk1_over_R": phase_stats(vals_q["Rk1"], Gq + Sq),
            "phase_Gk1_over_G": phase_stats(vals_q["Gk1"], Gq),
            "phase_Sk1_over_S": phase_stats(vals_q["Sk1"], Sq),
            "phase_twistk1_over_R": phase_stats(
                vals_q["Rk1"] + vals_q["Lk1"], Gq + Sq),
        },
    }
    # direct (non-FFT) spot check on three targets
    primes_list = [(int(a), int(b)) for a, b in zip(A[prime], B[prime])]
    rough_set = {}
    for a, b in zip(A[rough], B[rough]):
        rough_set[(int(a), int(b))] = int(om[a + R, b + R])
    checks = []
    for t in (0, len(ti) // 2, len(ti) - 1):
        va, vb = int(ti[t] + 1), int(tj[t] + 1)
        g = s = 0
        for pa, pb in primes_list:
            o = rough_set.get((va - pa, vb - pb))
            if o == 1:
                g += 1
            elif o == 2:
                s += 1
        checks.append({"nu": [va, vb], "G_direct": g, "S_direct": s,
                       "G_fft": float(G[t]), "S_fft": float(S[t])})
        assert g == G[t] and s == S[t]
    out["direct_spot_checks"] = checks
    return out


# ------------------------------------------------------- local densities
def local_densities(X, omega2):
    R = int(math.isqrt(X))
    coords = np.arange(-R, R + 1)
    A, B = np.meshgrid(coords, coords, indexing="ij")
    norm = A * A + B * B
    inside = (norm > 1) & (norm <= X)
    lam = np.where(omega2[np.minimum(norm, X)] % 4 == 0, 1.0, -1.0)
    # lambda_i = (-1)^Omega ; Omega = omega2/2, so sign = +1 iff omega2%4==0
    xi1 = np.zeros(norm.shape, dtype=complex)
    xi1[inside] = ((A[inside] + 1j * B[inside]) / np.sqrt(norm[inside])) ** 4
    rows = []
    for c in range(0, 8):
        for d in range(0, 8):
            nd = c * c + d * d
            if nd <= 1 or nd > 50:
                continue
            # d | beta  iff  (beta * conj(d))/nd in Z[i]
            re = A * c + B * d
            im = B * c - A * d
            sel = inside & (re % nd == 0) & (im % nd == 0)
            cnt = int(sel.sum())
            if cnt == 0:
                continue
            rows.append({
                "d": [c, d], "norm_d": nd, "count": cnt,
                "twist_ratio": float(1.0 + lam[sel].sum() / cnt),
                "hecke_mean_abs": float(abs(xi1[sel].mean())),
            })
    rows.sort(key=lambda r: (r["norm_d"], r["d"]))
    return {"X": X, "rows": rows,
            "max_abs_twist_ratio_minus_1": max(abs(r["twist_ratio"] - 1) for r in rows),
            "max_hecke_mean_abs": max(r["hecke_mean_abs"] for r in rows)}


# ------------------------------------------------------------- Eisenstein
def eisenstein(X, omega2_e):
    # coefficients in basis {1, omega} can exceed sqrt(X):
    # |b| = 2|Im alpha|/sqrt(3), |a| <= |alpha| + |b|/2
    R = int(2 * math.sqrt(X / 3)) + 2
    cats = {1: [], 2: []}
    axis = 0
    for a in range(-R, R + 1):
        b = np.arange(-R, R + 1)
        norm = a * a - a * b + b * b
        mask = (norm > X // 2) & (norm <= X)
        if not mask.any():
            continue
        b, norm = b[mask], norm[mask]
        om2 = omega2_e[norm]
        assert (om2 % 2 == 0).all()
        om = om2 // 2
        # alpha = a + b*omega, omega = exp(2 pi i/3)
        alpha = a + b * complex(-0.5, math.sqrt(3) / 2)
        xi = (alpha / np.sqrt(norm)) ** 6
        for k in (1, 2):
            sel = om == k
            if sel.any():
                cats[k].append(xi[sel])
        axis += int(((om == 1) & ((a == 0) | (b == 0) | (a == b))).sum())
    out = {"X": X}
    for k in (1, 2):
        v = np.concatenate(cats[k])
        out[f"omega{k}"] = {"count": int(len(v)),
                            "mean_xi_abs": float(abs(v.mean())),
                            "random_scale_1_sqrt_count": float(1 / math.sqrt(len(v)))}
    out["axis_prime_fraction"] = axis / out["omega1"]["count"]
    return out


def main():
    global_X = [10_000, 100_000] if QUICK else [10_000, 100_000, 1_000_000]
    joint_X = [10_000, 40_000] if QUICK else [10_000, 40_000, 160_000]
    XMAX = max(global_X + joint_X)
    print(f"sieving to {XMAX} ...", flush=True)
    omega2, minideal, is_prime, primes = linear_sieve(XMAX)
    checked = validate(omega2, bound=500)
    print(f"brute-force validation: {checked} Gaussian integers, norm<=500, OK")

    data = {"validation_checked": checked, "global": [], "joint": [],
            "local_densities": [], "eisenstein": []}
    for X in global_X:
        r = global_angular(X, omega2, minideal)
        data["global"].append(r)
        print(f"global X={X}: prime n={r['omega1']['count']} "
              f"|mean Xi1|={r['omega1']['mean_xi1_abs']:.5f} "
              f"semi n={r['omega2']['count']} "
              f"|mean Xi1|={r['omega2']['mean_xi1_abs']:.5f} "
              f"axis frac={r['axis_prime_fraction_of_primes']:.5f}")
    for X in joint_X:
        r = joint(X, omega2, minideal)
        data["joint"].append(r)
        print(f"joint X={X}: targets={r['targets']} meanG={r['mean_G']:.1f} "
              f"meanS={r['mean_S']:.1f} L/R={r['L_over_R']['mean']:.4f} "
              f"S/G={r['S_over_G']['mean']:.4f} twist/R={r['twist_Lprime_over_R']['mean']:.4f} "
              f"|Lk1|/R={r['abs_Lk1_over_R']['mean']:.4f} "
              f"|twistk1|/R={r['abs_twist_k1_over_R']['mean']:.4f} "
              f"fracL<0={r['frac_targets_L_negative']:.4f} minG={r['min_G']:.0f}")
    for X in ([40_000] if QUICK else [40_000, 160_000]):
        r = local_densities(X, omega2)
        data["local_densities"].append(r)
        print(f"local X={X}: max|twist ratio-1| (N(d)<=50)="
              f"{r['max_abs_twist_ratio_minus_1']:.4f} "
              f"max Hecke mean={r['max_hecke_mean_abs']:.4f}")
    om2e = omega2_eisenstein(XMAX, primes)
    for X in ([10_000] if QUICK else [10_000, 100_000]):
        r = eisenstein(X, om2e)
        data["eisenstein"].append(r)
        print(f"eisenstein X={X}: prime n={r['omega1']['count']} "
              f"|mean Xi|={r['omega1']['mean_xi_abs']:.5f} "
              f"semi n={r['omega2']['count']} "
              f"|mean Xi|={r['omega2']['mean_xi_abs']:.5f} "
              f"axis frac={r['axis_prime_fraction']:.5f}")

    path = os.path.join(HERE, "directive12_gaussian-data.json")
    with open(path, "w") as f:
        json.dump(data, f, indent=1)
    print("wrote", path)


if __name__ == "__main__":
    main()
