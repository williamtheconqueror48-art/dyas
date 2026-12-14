#!/usr/bin/env python3
"""
DYAS Directive 12, workstream B: function-field laboratory.

Exact enumeration over F_q[t], q in {2,3,4,5}.

Definition (adjacent-degree / Bender-Pollack normalisation):
  A monic, deg A = n.  "Even": q>2 always; q=2 iff t(t+1) | A.
  P ranges over monic irreducibles of degree n-1.
  M = A - P is then automatically monic of degree n.
  M is rough iff no monic irreducible factor of M has degree <= n/3
  (equivalently every factor degree > n/3; then Omega(M) <= 2).
  G(A) = #{P : M irreducible}
  S(A) = #{P : M = R*S, R,S monic irreducible (unordered semiprime), rough}
  R(A) = #{P : M rough} = G(A) + S(A)          (exact identity)
  L(A) = S(A) - G(A) = sum_P rho(M) * lambda(M), lambda = (-1)^Omega
  W(A) = S_q(A) * q^(n-1) / (n (n-1)),  S_q = singular series
         prod_{P|A} (1-|P|^-1)^-1 prod_{P not | A} (1-(|P|-1)^-2)

Counts for ALL monic targets A of degree n are obtained by additive-group
convolution (FFT over (Z/q)^(n+1) for prime q; Walsh over (Z/2)^(2n+2)
for q=4, coefficients encoded as bits of F_4 = F_2[w]/(w^2+w+1)).
Irreducibles / semiprimes / singular-series divisor markings are exact
sieve constructions.  A direct pair-enumeration cross-check is asserted
for one small case per q.  No randomness anywhere.

Outputs: directive12_ff-data.json, directive12_ff-table.tsv (same dir).
"""
import json, math, os, sys
from fractions import Fraction
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))

# ---------------------------------------------------------------- fields
def field_tables(q):
    """add/sub/mul tables for F_q, elements labelled 0..q-1.
    q=4: element a0 + a1*w, w^2 = w+1, label = a0 + 2*a1; addition = XOR."""
    add = np.zeros((q, q), dtype=np.uint8)
    sub = np.zeros((q, q), dtype=np.uint8)
    mul = np.zeros((q, q), dtype=np.uint8)
    for a in range(q):
        for b in range(q):
            if q == 4:
                add[a, b] = a ^ b
                sub[a, b] = a ^ b
                a0, a1 = a & 1, (a >> 1) & 1
                b0, b1 = b & 1, (b >> 1) & 1
                c0 = (a0 & b0) ^ (a1 & b1)
                c1 = (a0 & b1) ^ (a1 & b0) ^ (a1 & b1)
                mul[a, b] = c0 | (c1 << 1)
            else:
                add[a, b] = (a + b) % q
                sub[a, b] = (a - b) % q
                mul[a, b] = (a * b) % q
    return add, sub, mul

class FF:
    def __init__(self, q):
        self.q = q
        self.add, self.sub, self.mul = field_tables(q)
        self.irred = {}          # degree -> coeff array (count, deg+1), monic
    def monics(self, d):
        """Coeff array of all monic polys of degree d; row index =
        sum_{i<d} coeff_i q^i (lower coefficients are base-q digits)."""
        q = self.q
        idx = np.arange(q ** d, dtype=np.int64)
        C = np.zeros((q ** d, d + 1), dtype=np.uint8)
        for i in range(d):
            C[:, i] = (idx // q ** i) % q
        C[:, d] = 1
        return C
    def product_coeffs(self, A, B):
        """All pairwise products: A (a,da+1), B (b,db+1) -> (a,b,da+db+1)."""
        da, db = A.shape[1] - 1, B.shape[1] - 1
        out = np.zeros((A.shape[0], B.shape[0], da + db + 1), dtype=np.uint8)
        for i in range(da + 1):
            Ai = A[:, i][:, None]
            for j in range(db + 1):
                term = self.mul[Ai, B[:, j][None, :]]
                out[:, :, i + j] = self.add[out[:, :, i + j], term]
        return out
    def lower_index(self, coeffs, d):
        """coeffs (..., >=d) -> base-q index of lower d coefficients."""
        powers = self.q ** np.arange(d, dtype=np.int64)
        return coeffs[..., :d].astype(np.int64) @ powers
    def build_irreducibles(self, dmax):
        q = self.q
        for d in range(1, dmax + 1):
            if d in self.irred:
                continue
            C = self.monics(d)
            composite = np.zeros(q ** d, dtype=bool)
            for e in range(1, d // 2 + 1):
                P = self.irred[e]
                H = self.monics(d - e)
                # mark multiples P*H in chunks over P rows
                step = max(1, int(2_000_000 // max(1, H.shape[0])))
                for s in range(0, P.shape[0], step):
                    prod = self.product_coeffs(P[s:s + step], H)
                    composite[self.lower_index(prod, d).ravel()] = True
            self.irred[d] = C[~composite]
    def semiprime_rough_coeffs(self, n):
        """Coeff array of monic degree-n semiprimes R*S (unordered) with
        both factor degrees > n/3.  Unique factorisation => no duplicates."""
        rows = []
        for d in range(1, n // 2 + 1):
            if d <= n / 3:
                continue
            R, S = self.irred[d], self.irred[n - d]
            if d < n - d:
                prod = self.product_coeffs(R, S).reshape(-1, n + 1)
                rows.append(prod)
            else:  # d == n-d: combinations with repetition
                prod = self.product_coeffs(R, S)
                iu = np.triu_indices(R.shape[0])
                rows.append(prod[iu[0], iu[1]])
        return np.vstack(rows) if rows else np.zeros((0, n + 1), dtype=np.uint8)
    def singular_series(self, n):
        """S_q(A) for all monic A of degree n (row order = monics(n)).
        S_q(A) = C_q * prod_{P|A, |P|>2} (|P|-1)/(|P|-2), with
        C_q = prod_P (1-(|P|-1)^-2)  (q>2);
        q=2: base product over deg>=2, times 4 if t(t+1)|A else 0."""
        q = self.q
        # constant C via pi(d) formula, d up to 80 (tail < 1e-30)
        logC = 0.0
        for d in range(1, 81):
            if q == 2 and d == 1:
                continue
            pi_d = pi_formula(q, d)
            logC += pi_d * math.log1p(-1.0 / (q ** d - 1) ** 2)
        logS = np.full(q ** n, logC, dtype=np.float64)
        for d in range(1, n + 1):
            if q == 2 and d == 1:
                continue
            P = self.irred[d]
            H = self.monics(n - d) if n - d >= 1 else np.array([[1]], dtype=np.uint8)
            logr = math.log((q ** d - 1) / (q ** d - 2))
            step = max(1, int(2_000_000 // max(1, H.shape[0])))
            for s in range(0, P.shape[0], step):
                prod = self.product_coeffs(P[s:s + step], H)
                idx = self.lower_index(prod, n).ravel()
                # each (P,H) pair gives a distinct multiple for fixed P;
                # distinct P dividing A must each contribute once: use
                # np.add.at on unique-per-P indices (indices within one
                # P-row are distinct, across rows they may repeat).
                np.add.at(logS, idx, logr)
        S = np.exp(logS)
        if q == 2:
            A = self.monics(n)
            # t|A iff coeff0=0; (t+1)|A iff sum of coeffs = 0 mod 2
            even = (A[:, 0] == 0) & (A.sum(axis=1) % 2 == 0)
            S = np.where(even, 4.0 * S, 0.0)
        return S
    def convolution_counts(self, Pcoeffs, Mcoeffs, n):
        """c[A] = #{(P,M): P+M=A} for all monic A degree n (monics(n) order).
        Pcoeffs degree n-1 (pad leading coeff), Mcoeffs degree n."""
        q = self.q
        Pp = np.zeros((Pcoeffs.shape[0], n + 1), dtype=np.uint8)
        Pp[:, :n] = Pcoeffs
        if q == 4:
            shape = (2,) * (2 * (n + 1))
            def fill(C):
                arr = np.zeros(shape)
                idx = []
                for i in range(n + 1):
                    idx.append((C[:, i] & 1).astype(int))
                    idx.append(((C[:, i] >> 1) & 1).astype(int))
                np.add.at(arr, tuple(idx), 1.0)
                return arr
            def extract(arr):
                A = self.monics(n)
                idx = []
                for i in range(n + 1):
                    idx.append((A[:, i] & 1).astype(int))
                    idx.append(((A[:, i] >> 1) & 1).astype(int))
                return arr[tuple(idx)]
        else:
            shape = (q,) * (n + 1)
            def fill(C):
                arr = np.zeros(shape)
                np.add.at(arr, tuple(C[:, i].astype(int) for i in range(n + 1)), 1.0)
                return arr
            def extract(arr):
                A = self.monics(n)
                return arr[tuple(A[:, i].astype(int) for i in range(n + 1))]
        conv = np.fft.ifftn(np.fft.fftn(fill(Pp)) * np.fft.fftn(fill(Mcoeffs))).real
        vals = extract(conv)
        rounded = np.rint(vals).astype(np.int64)
        maxerr = float(np.max(np.abs(vals - rounded))) if vals.size else 0.0
        return rounded, maxerr
    def direct_counts(self, Pcoeffs, Mcoeffs, n):
        """Brute-force pair enumeration (cross-check only, small cases)."""
        q = self.q
        Pp = np.zeros((Pcoeffs.shape[0], n + 1), dtype=np.uint8)
        Pp[:, :n] = Pcoeffs
        counts = np.zeros(q ** n, dtype=np.int64)
        for p in Pp:
            S = self.add[Mcoeffs, p[None, :]]          # (m, n+1) A = M+P
            counts += np.bincount(self.lower_index(S, n), minlength=q ** n)
        return counts

def pi_formula(q, d):
    """Exact pi_q(d) = (1/d) sum_{e|d} mu(e) q^(d/e)."""
    def mu(m):
        r, p = 1, 2
        while p * p <= m:
            if m % p == 0:
                if m % (p * p) == 0:
                    return 0
                r = -r; m //= p
            else:
                p += 1
        if m > 1:
            r = -r
        return r
    return sum(mu(e) * q ** (d // e) for e in range(1, d + 1) if d % e == 0) // d

def semiprime_rough_count_formula(q, n):
    total = 0
    for d in range(1, n // 2 + 1):
        if d <= n / 3:
            continue
        if d < n - d:
            total += pi_formula(q, d) * pi_formula(q, n - d)
        else:
            p = pi_formula(q, d)
            total += p * (p + 1) // 2
    return total

def stats_row(q, n, G, S, Sq):
    """G,S,Sq arrays over even monic targets A (all monics if q>2)."""
    L = S - G
    W = Sq * q ** (n - 1) / (n * (n - 1))
    g_ratio, s_ratio = G / W, S / W
    l_ratio = L / W
    semi = semiprime_rough_count_formula(q, n)
    s_centre = n * semi / q ** n          # finite-n semiprime density * n -> ln2
    # exact finite-n centres for ratio-of-means: prime-polynomial-theorem
    # factors (n-1)pi(n-1)/q^(n-1), n pi(n)/q^n, mean singular series, and
    # the even-target restriction factor (4 for q=2, else 1)
    even_factor = 4.0 if q == 2 else 1.0
    pfac = (n - 1) * pi_formula(q, n - 1) / q ** (n - 1)
    g_centre = even_factor * pfac * (n * pi_formula(q, n) / q ** n) / Sq.mean()
    s_ratio_centre = even_factor * pfac * s_centre / Sq.mean()
    # residuals around asymptotic / finite-n centres
    resG = g_ratio - 1.0
    resS = s_ratio - s_centre
    resL = l_ratio - (s_centre - 1.0)
    resL_fin = l_ratio - (s_ratio_centre - g_centre)
    Rhat = (1.0 + s_centre) * W          # local-density (Type-I) predictor of R
    return dict(
        q=q, n=n, targets=int(G.size),
        pi_n_1=int(pi_formula(q, n - 1)), pi_n=int(pi_formula(q, n)),
        semiprime_rough=int(semi), s_centre=s_centre,
        g_centre=float(g_centre), s_ratio_centre=float(s_ratio_centre),
        mean_W=float(W.mean()), mean_Sq=float(Sq.mean()),
        mean_G=float(G.mean()), mean_S=float(S.mean()), mean_L=float(L.mean()),
        mean_G_over_W=float(g_ratio.mean()), mean_S_over_W=float(s_ratio.mean()),
        mean_L_over_W=float(l_ratio.mean()),
        ratio_of_means_G=float(G.mean() / W.mean()),
        ratio_of_means_S=float(S.mean() / W.mean()),
        rms_resG=float(np.sqrt((resG ** 2).mean())),
        rms_resS=float(np.sqrt((resS ** 2).mean())),
        rms_resL=float(np.sqrt((resL ** 2).mean())),
        rms_resL_finite=float(np.sqrt((resL_fin ** 2).mean())),
        sd_G_over_W=float(g_ratio.std()), sd_S_over_W=float(s_ratio.std()),
        sd_L_over_W=float(l_ratio.std()),
        max_abs_resL=float(np.abs(resL).max()),
        min_L_over_W=float(l_ratio.min()), max_L_over_W=float(l_ratio.max()),
        min_G=int(G.min()), exceptions_G0=int((G == 0).sum()),
        frac_L_neg=float((L < 0).mean()), frac_L_zero=float((L == 0).mean()),
        frac_L_pos=float((L > 0).mean()),
        corr_resG_resS=float(np.corrcoef(resG, resS)[0, 1]),
        twist_plus_mean_ratio=float((2 * S / Rhat).mean()),   # J+ = 2S vs Rhat
        twist_minus_mean_ratio=float((2 * G / Rhat).mean()),  # J- = 2G vs Rhat
        rms_resL_times_sqrt_meanW=float(np.sqrt((resL ** 2).mean()) * math.sqrt(W.mean())),
        rms_resL_finite_times_sqrt_meanW=float(np.sqrt((resL_fin ** 2).mean()) * math.sqrt(W.mean())),
    )

def main():
    plan = {2: list(range(8, 19)), 3: list(range(5, 12)),
            4: list(range(5, 10)), 5: list(range(4, 9))}
    rows, checks = [], []
    for q, ns in plan.items():
        ff = FF(q)
        ff.build_irreducibles(max(ns))
        for d in range(1, max(ns) + 1):
            assert ff.irred[d].shape[0] == pi_formula(q, d), (q, d)
        for n in ns:
            P = ff.irred[n - 1]
            Mprime = ff.irred[n]
            Msemi = ff.semiprime_rough_coeffs(n)
            assert Msemi.shape[0] == semiprime_rough_count_formula(q, n), (q, n)
            G, errG = ff.convolution_counts(P, Mprime, n)
            S, errS = ff.convolution_counts(P, Msemi, n)
            assert errG < 1e-6 and errS < 1e-6, (q, n, errG, errS)
            assert G.sum() == P.shape[0] * Mprime.shape[0]
            assert S.sum() == P.shape[0] * Msemi.shape[0]
            Sq = ff.singular_series(n)
            if q == 2:
                even = Sq > 0
                # support check: G,S vanish off even targets (n>=4)
                assert (G[~even] == 0).all() and (S[~even] == 0).all(), (q, n)
                G, S, Sq = G[even], S[even], Sq[even]
            row = stats_row(q, n, G, S, Sq)
            row["fft_max_rounding_err"] = max(errG, errS)
            rows.append(row)
            print(f"q={q} n={n:2d} targets={row['targets']:7d} "
                  f"meanW={row['mean_W']:10.2f} G/W={row['mean_G_over_W']:.4f} "
                  f"S/W={row['mean_S_over_W']:.4f} (centre {row['s_centre']:.4f}) "
                  f"L/W={row['mean_L_over_W']:+.4f} rmsResL={row['rms_resL']:.4f} "
                  f"fracL<0={row['frac_L_neg']:.4f} G0={row['exceptions_G0']}",
                  flush=True)
        # direct pair-enumeration cross-check, smallest n per q
        n = ns[0]
        P, Mprime, Msemi = ff.irred[n - 1], ff.irred[n], ff.semiprime_rough_coeffs(n)
        Gf, _ = ff.convolution_counts(P, Mprime, n)
        Sf, _ = ff.convolution_counts(P, Msemi, n)
        assert (Gf == ff.direct_counts(P, Mprime, n)).all()
        assert (Sf == ff.direct_counts(P, Msemi, n)).all()
        checks.append(dict(q=q, n=n, direct_pair_check="pass",
                           pairs_G=int(P.shape[0] * Mprime.shape[0]),
                           pairs_S=int(P.shape[0] * Msemi.shape[0])))
        print(f"  direct cross-check q={q} n={n}: pass", flush=True)

    # finite-n semiprime centre s_{q,n} -> ln 2, exact formula, large n
    centre = []
    for q in (2, 3, 5):
        for n in (10, 20, 40, 80, 160, 320):
            # float via logs to avoid huge ints in JSON; exact ints in code
            semi = semiprime_rough_count_formula(q, n)
            s = n * semi / q ** n if n <= 80 else float(
                Fraction(n * semi, q ** n))
            centre.append(dict(q=q, n=n, s_centre=s, s_minus_ln2=s - math.log(2)))
    # scaling fits: log rms_resL vs n per q; vs log q at fixed n
    fits = {}
    for q in plan:
        pts = [(r["n"], math.log(r["rms_resL_finite"])) for r in rows if r["q"] == q]
        A = np.polyfit([p[0] for p in pts], [p[1] for p in pts], 1)
        fits[f"q{q}_slope_log_rms_vs_n"] = float(A[0])
        fits[f"q{q}_slope_over_minus_half_log_q"] = float(A[0] / (-0.5 * math.log(q)))
    for n in (6, 7, 8):
        pts = [(math.log(r["q"]), math.log(r["rms_resL_finite"]))
               for r in rows if r["n"] == n]
        if len(pts) >= 3:
            A = np.polyfit([p[0] for p in pts], [p[1] for p in pts], 1)
            fits[f"n{n}_slope_log_rms_vs_log_q"] = float(A[0])

    out = dict(definition="adjacent-degree DYAS over F_q[t]; see script docstring",
               ln2=math.log(2), rows=rows, checks=checks,
               centre_large_n=centre, fits=fits)
    with open(os.path.join(HERE, "directive12_ff-data.json"), "w") as f:
        json.dump(out, f, indent=1)
    cols = ["q", "n", "targets", "mean_W", "mean_G_over_W", "mean_S_over_W",
            "s_centre", "mean_L_over_W", "rms_resG", "rms_resS", "rms_resL", "rms_resL_finite",
            "rms_resL_times_sqrt_meanW", "max_L_over_W", "frac_L_neg",
            "exceptions_G0", "twist_plus_mean_ratio", "twist_minus_mean_ratio"]
    with open(os.path.join(HERE, "directive12_ff-table.tsv"), "w") as f:
        f.write("\t".join(cols) + "\n")
        for r in rows:
            f.write("\t".join(f"{r[c]:.6g}" if isinstance(r[c], float)
                              else str(r[c]) for c in cols) + "\n")
    print(json.dumps(fits, indent=1))
    print("wrote directive12_ff-data.json, directive12_ff-table.tsv")

if __name__ == "__main__":
    main()
