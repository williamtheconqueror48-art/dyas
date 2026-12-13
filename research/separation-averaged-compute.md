# Averaged separation + computation to 10^8 — Lines 4 and 6

DYAS research note, 13 December 2026. Internal. Definitions as in
`rough-complement.md`: N even, z = ⌊N^{1/3}⌋,
L(N) = #{p ≤ N/2 prime : N−p z-rough},
S(N) = #{p ≤ N/2 prime : N−p = rs, z < r ≤ s primes},
G(N) = #{p ≤ N/2 prime : N−p prime}, L = G + S exactly,
W(N) = N/(log N)² · ∏_{odd ℓ|N} (ℓ−1)/(ℓ−2),
C₂ = 0.6601618…, heuristic limits L/W → C₂(1+ln2) = 1.1178,
S/W → C₂ ln2 = 0.4576, G/W → C₂ = 0.6602.
Singular series 𝔖(N) = 2C₂∏_{odd ℓ|N}(ℓ−1)/(ℓ−2) for even N, 0 for odd N;
note 𝔖(N)N = 2C₂W(N)(log N)².

**Headline.** Averaged separation is a theorem, in three strengths that must
not be conflated: (i) first moments (ratio of sums) are elementary
[PNT + Landau]; (ii) almost-all Hardy–Littlewood asymptotic holds with
exceptional set O_A(x/(log x)^A) for every A [variance/circle method;
for G in the literature, for S/L by a standard adaptation sketched here];
(iii) the exceptional set for mere positivity G(N) > 0 is O(x^{0.72})
[Pintz] — a much smaller exceptional set for a much weaker conclusion.
No cited result gives (ii) with exceptional set O(x^{0.72}), and none of
this touches pointwise separation. Computation: sampled ratios to 10⁸ and
contiguous windows to 10⁸ confirm the constants and the 1/log N approach,
with min G/W = 0.7381 in the top window, tracking the mean down slowly.

---

## Line 4 — Averaged separation

### T1. Mean values (ratio of sums) — PROVED (elementary, given PNT)

As x → ∞,

  Σ_{even N≤x} G(N) ~ x²/(4(log x)²),
  Σ_{even N≤x} S(N) ~ (ln 2)·x²/(4(log x)²),
  Σ_{even N≤x} L(N) ~ (1+ln 2)·x²/(4(log x)²),
  Σ_{even N≤x} W(N) ~ x²/(4C₂(log x)²),

hence (ΣG)/(ΣW) → C₂, (ΣS)/(ΣW) → C₂ ln2, (ΣL)/(ΣW) → C₂(1+ln2):
averaged separation with margin exactly C₂ in ratio-of-sums form.

*Proof sketch (swapping sums; no Hardy–Littlewood input).* Write
Σ_{N≤x} G(N) = Σ_{m prime} π(min(m, x−m)) + O(π(x)) (m = N−p ≥ p).
PNT + partial summation: the sum is
∫₀ˣ (min(t,x−t)/(log t · log min(t,x−t))) dt + o(x²/log²x)
= x²/(8log²x) [t < x/2] + x²/(8log²x) [t > x/2] + o(·).
For S: Σ S(N) = Σ_m π(min(m,x−m)) over rough semiprimes m = rs,
r > (p+m)^{1/3}, p + m ≤ x. Since m ≤ p+m ≤ 2m, the threshold is
sandwiched between m^{1/3} and (2m)^{1/3}; the strip contributes
O(x²/log³x) in aggregate. The rough-semiprime counting function
#{m ≤ y : m = rs, r ≤ s, r > m^{1/3}} ~ (ln 2)y/log y
(sum over prime r of π(y/r), PNT partial summation; the u-integral
∫_{1/3}^{1/2} du/(u(1−u)) = ln 2). Partial summation against
π(min(m,x−m)) as above multiplies the G-integral by ln 2. L = G + S.
For W: 𝔖 has Cesàro mean 1 over all integers, i.e. mean 2 over even N:
Σ_{k≤x} 𝔖(k) = x − log x + O(log³x) [Goldston–Suriajaya, refining
classical results]; partial summation with weight N/(2C₂(log N)²)
gives ΣW. ∎ (sketch)

Remark. T1 alone does **not** give mean-of-ratio
(2/x)Σ_{even N≤x} G(N)/W(N) → C₂; that needs almost-all control (T4)
plus a pointwise upper bound to dominate the exceptional set — supplied
by the linear-sieve bound L/W ≤ 4C₂ + o(1) of `rough-complement.md` §D.

### T2. Almost-all asymptotic for G (weighted) — PROVED (literature)

Let R(N) = Σ_{m₁+m₂=N} Λ(m₁)Λ(m₂). For every fixed A > 0,

  Σ_{n≤x} |R(n) − 𝔖(n)n|² ≪_A x³/(log x)^A

[van der Corput, Chudakov, Estermann 1937/38 via Vinogradov's method;
surveyed in Bhowmik–Halupczok]. Chebyshev on a dyadic block: for fixed
ε > 0, all but O_{A,ε}(x/(log x)^A) even N ∈ (x/2, x] satisfy
|R(N) − 𝔖(N)N| ≤ εx, i.e. relative error O(ε) since 𝔖(N) ≥ 2C₂.
Short-interval form [Perelli–Pintz 1992/93]: for H ≫ x^{1/3+ε},
Σ_{N∈[x,x+H]} |R(N) − 𝔖(N)N|² ≪_A Hx²/(log x)^A, so the same
conclusion holds in every such interval with O_{A,ε}(H/(log x)^A)
exceptions.

### T3. Exceptional set for positivity — PROVED (literature), weaker conclusion

E(x) := #{even N ≤ x : G(N) = 0} satisfies E(x) < x^{0.72} for large x
[Pintz 2018, ineffective constant], improving Montgomery–Vaughan's
E(x) ≪ x^{1−δ} (1975). This says G(N) > 0 outside a power-small set.
It does **not** say G(N)/W(N) is near C₂ outside that set: the proof
only needs the minor arcs to fail to cancel a main term of size ≍ N,
and the cited literature does not record a power-saving exceptional
bound for the deviation set {|G/W − C₂| > ε}. Claiming
"almost-all asymptotic with O(x^{0.72}) exceptions" would be a
conflation. [Status of that stronger statement: OPEN / not established
here; the variance route gives log-power exceptions, T2/T4.]

Attribution corrections, since these names are often mis-cited here:
Fujii (1991) and Bhowmik–Schlage-Puchta (2010) concern the *first
moment* Σ_{n≤x} R(n) = x²/2 − 2Σ_ρ x^{ρ+1}/(ρ(ρ+1)) + error, with sharp
error only under RH — not almost-all asymptotics.
Brüdern–Kaczorowski–Perelli give explicit formulae for smoothed/Riesz
averages of R(n) — again first-moment, not variance. Montgomery–Vaughan
is T3's predecessor (positivity), not an almost-all asymptotic with
power-saving exceptions.

### T4. Almost-all separation, unweighted — DERIVABLE (standard adaptation; not verbatim in literature)

For every fixed A > 0 and ε > 0, for all large x, all but
O_{A,ε}(x/(log x)^A) even N ∈ (x/2, x] satisfy simultaneously

  |G(N)/W(N) − C₂| < ε,  |S(N)/W(N) − C₂ln2| < ε,
  |L(N)/W(N) − C₂(1+ln2)| < ε,

in particular L/W − S/W = G/W > C₂ − ε on that set: **almost-all
separation with exceptional density O((log x)^{−A}) for every A.**
Consequently (with L/W ≤ 4C₂ + o(1) pointwise) the mean of each ratio
over even N ≤ x also converges to the same constants.

*Proof sketch and honest status.* No reference found states T4 for S/L
verbatim; it is the T2 circle-method proof with one sequence replaced.
Define weighted counts R*_G, R*_S, R*_L with weight (log p)(log(N−p))
summed over p ≤ N/2 in each class; main terms C₂W(log N)²,
C₂ln2·W(log N)², C₂(1+ln2)W(log N)² respectively (the log p weight
cancels the 1/log p prime density, so these are the clean forms).
Each is a convolution of Λ (or Λ restricted to p ≤ x/2) with
b(m) = (log m)·1_{class}(m), m ∈ (x/4, x], threshold z frozen at
≍ x^{1/3} on the dyadic block (boundary strip r ∈ ((x/2)^{1/3}, x^{1/3}]
contributes O(W/log x) on average by the same counting as T1).
Variance = ∫|A(α)B(α) − main|². Minor arcs:
sup|A| ≪ x/(log x)^A (Vinogradov/Vaughan) and
∫|B|² = Σb(m)² ≍ x log x, giving ≪ x³/(log x)^{2A−1}.
Major arcs q ≤ (log x)^B: need rough/semiprime counts in APs mod q —
for semiprimes Σ_r π(x/r; q, ar⁻¹) with r > x^{1/3}, Siegel–Walfisz
applies uniformly and the local factors assemble to 𝔖(N); rough =
prime + semiprime. De-weighting: dyadic blocks p ∈ (y,2y], y ≥ x^δ
(log p, log(N−p) constant to O(1) on a block; small p ≤ x^δ contribute
o(W)); O(log x) blocks, absorb into A. The steps are routine but
unwritten in this form: label DERIVABLE, not PROVED, until written up.
The p ≤ N/2 restriction and frozen-z boundary are the two places a
write-up must be careful; neither affects the constants.

### What Line 4 does not give

Pointwise separation, any individual N, or power-saving exceptions for
the asymptotic. The exceptional set in T4 could a priori contain every
N in a thin subsequence of density (log x)^{−A}. Averaged separation
is exactly as strong as "Goldbach is true on average / almost always"
and no stronger — quantifier wrong for the pointwise problem, as noted
in `rough-complement.md` §D(3).

---

## Line 6 — Computation to 10⁸

Script `research/separation_compute.py`, data `research/separation-data.json`
(seed 20261213). Sampled: 240 even N uniform in [0.9·scale, scale] for
scale = 10⁵…10⁷, 160 for 3·10⁷, 10⁸; per-N classification of m = N−p
over all primes p ≤ N/2 (odd-only sieve + capped spf to 10⁸), all three
α read off one pass. Contiguous windows [9.9,10]·10⁶, [19.9,20]·10⁶,
[49.9,50]·10⁶, [99.8,100]·10⁶ (50k, 50k, 50k, 100k even N): block-FFT
convolutions prime×prime and prime×rough_α, windows split where
⌊N^α⌋ changes, borderline primes direct. **Windows are contiguous but
not exhaustive to 10⁸**; worst-case statements are over these windows
plus samples. Max FFT rounding deviation 1.2·10⁻¹⁰.

Verification [VERIFIED]: identity L_α = G + S2_α + S3_α asserted at
every sampled N and α (S3 = 0 at α = 1/3); direct (r,s) enumeration of
S agrees for all even N ≤ 2000 and at N = 5·10⁷ (S = 103709),
99,999,998 (179172), 10⁸ (190246); window counts and W(N) agree with
per-N counts/trial division at 12 seeded points per window.

### α = 1/3: means and worst cases

Sampled means (SE ≤ 0.001 throughout, ≤ 0.0002 at ≥ 10⁷):

| scale | L/W | S/W | G/W | worst sampled G/W |
|---|---|---|---|---|
| 10⁵ | 1.2727 | 0.4719 | 0.8008 | 0.7629 |
| 10⁶ | 1.2627 | 0.4885 | 0.7742 | 0.7585 |
| 10⁷ | 1.2436 | 0.4875 | 0.7560 | 0.7506 |
| 3·10⁷ | 1.2368 | 0.4878 | 0.7490 | 0.7459 |
| 10⁸ | 1.2290 | 0.4867 | 0.7422 | 0.7403 @ 90,315,452 |

Contiguous windows (mean [min, max]):

| window | G/W | L/W | S/W | max S/L |
|---|---|---|---|---|
| [9.9,10]·10⁶ | 0.7552 [0.7457, 0.7649] | 1.2434 [1.2292, 1.2536] | 0.4882 [0.4747, 0.4973] | 0.3991 |
| [19.9,20]·10⁶ | 0.7509 [0.7424, 0.7586] | 1.2340 [1.2229, 1.2431] | 0.4831 [0.4723, 0.4925] | 0.3972 |
| [49.9,50]·10⁶ | 0.7456 [0.7408, 0.7506] | 1.2333 [1.2256, 1.2381] | 0.4877 [0.4803, 0.4931] | 0.3988 |
| [99.8,100]·10⁶ | 0.7418 [0.7381, 0.7453] | 1.2255 [1.2199, 1.2298] | 0.4837 [0.4782, 0.4872] | 0.3973 |

Worst case in windows: min G/W = 0.7381 at N = 99,970,016
(min G count in top window 217,258). The minimum tracks the mean
(mean − min ≈ 0.004–0.010, shrinking as sd(G/W) falls 0.0021 → 0.00076
across windows): no downward creep beyond the slow 1/log N drift of
the mean itself. Consistent with the exhaustive-to-10⁷ record
(min G/W = 0.7438 for N ≥ 10⁶, `rough-complement.md` §C) extended by
sampling/windows, not exhaustively. [VERIFIED-TO-BOUND, sampled/windowed]

### α variants: L_α = G + S2_α + S3_α

Heuristic limits [HEURISTIC, Buchstab]: L_α/W → C₂ω(1/α)/α,
S2_α/W → C₂ ln((1−α)/α), S3_α/W → difference.

| α | ω(1/α) | L_α/W | S2_α/W | S3_α/W | sampled means at 10⁸ (L, S2, S3) |
|---|---|---|---|---|---|
| 0.25 | 0.56146 | 1.4826 | 0.7253 | 0.0972 | 1.6114, 0.7780, 0.0912 |
| 0.29 | 0.56083 | 1.2767 | 0.5911 | 0.0254 | 1.3906, 0.6285, 0.0199 |
| 1/3 | 0.56438 | 1.1178 | 0.4576 | 0 | 1.2290, 0.4867, 0 |

(G/W sampled mean at 10⁸: 0.7422, limit 0.6602.) Top-window L_α/W means:
1.6175 (α=0.25), 1.3958 (0.29), 1.2255 (1/3); total (S2+S3)/W means
0.8757, 0.6540, 0.4837; max (S2+S3)/L_α = 0.5446, 0.4717, 0.3973.
Notes: S2_α crosses G at ln((1−α)/α) = 1, i.e. α = 1/(1+e) = 0.2689 —
at α = 0.25 the semiprime class alone heuristically exceeds G
(0.7253 > 0.6602), at α = 0.29 it does not (0.5911 < 0.6602); separation
L_α − (S2_α+S3_α) = G is α-independent, but the clean two-class split
is special to α ≥ 1/3. S3_α sits *below* its limit at all sampled
scales (0.0912 vs 0.0972; 0.0199 vs 0.0254) while S2_α sits above —
small-prime-factor classes feel the π(x) < li(x) bias at scale N^α
(see convergence below).

### Convergence vs 1/log N

G/W: finite-N integral prediction
2C₂∫_{2/N}^{1/2} dv/((1+log v/logN)(1+log(1−v)/logN)) matches window
means to ≤ 0.1% (0.74205 predicted vs 0.74184 observed at 10⁸;
0.75590 vs 0.75519 at 10⁷). Expansion G/W = C₂(1 + 2/logN + c₂/log²N + …);
quadratic fit over sampled+window means (10⁵–10⁸, intercept fixed at
limit): c₁ = 2.02, c₂ = 4.77, max residual 0.07% — the 1/log N
correction is real, correctly signed, and slow: at 10⁸ G/W is still
12.4% above its limit, and halving that excess needs log N to roughly
double, i.e. N ~ 10¹⁶. [VERIFIED-TO-BOUND + HEURISTIC expansion]

S/W: means are nearly flat ≈ 0.484–0.489 from 3·10⁵ to 10⁸, still
5.7% above the 0.4576 limit at 10⁸. The naive integral expansion
(rel. slope 2.22 in 1/logN) overpredicts; correcting for the r ≤ s
endpoint (u near 1/2, t_max = 1 − r²/N) gives rel. slope 1.34, and
the finite-N integral still overpredicts the top window
(0.4960 vs 0.4837, +2.5%). Diagnosis [VERIFIED]: the deficit is in the
rough-semiprime density itself — count in [5·10⁷, 10⁸] is 1,797,524 vs
integral prediction 1,842,805 (ratio 0.9754), while the conditional
probability that N−m is prime matches the singular-series prediction
by r-bin. Cause: π(x)/li(x) = 0.938 at x = 464 (= z), 0.946 at 10³,
0.971 at 3·10³, 0.986 at 10⁴, vs 0.99987 at 10⁸ — the small factor r
lives exactly where li overcounts primes by percent-level amounts.
This bias decays like ~1/√r at the r-scale (asymptotically negligible
vs 1/log N) but at accessible N it cancels much of the 1/log N rise,
hence the flat S/W. Quadratic 1/log fits for S/W and L/W are therefore
unstable (c₁ = 2.24, c₂ = −19.9 for S) and should not be extrapolated;
the integral-plus-π-bias picture is the correct finite-N model.
L/W inherits both effects (1.2255 at top window, 9.6% above limit;
integral prediction 1.2380).

---

## Verdict ledger

| Claim | Label |
|---|---|
| ΣG, ΣS, ΣL, ΣW asymptotics; ratio-of-sums separation, margin C₂ | PROVED (PNT + Landau, sketch T1) |
| Weighted G variance ≪_A x³/log^A x; almost-all weighted asymptotic, exceptions O_A(x/log^A x) | PROVED (1937/38; Perelli–Pintz short intervals) |
| E(x) < x^{0.72} for G(N) > 0 | PROVED (Pintz 2018, ineffective) |
| Almost-all asymptotic with O(x^{0.72}) exceptions | OPEN / not in cited literature — do not claim |
| Almost-all unweighted G,S,L near constants, exceptions O_{A,ε}(x/log^A x); almost-all separation | DERIVABLE (T4 sketch; routine but unwritten for S/L) |
| Mean of ratios → constants | DERIVABLE (T4 + pointwise L/W ≤ 4C₂+o(1)) |
| Fujii / Bhowmik–Schlage-Puchta / Brüdern–Kaczorowski–Perelli as almost-all results | FALSE (first-moment explicit formulae; RH for sharp error) |
| Ratios sampled to 10⁸, windows to 10⁸, min G/W = 0.7381 in top window | VERIFIED-TO-BOUND (sampled/windowed, not exhaustive) |
| α = 0.25/0.29 limits via Buchstab; S2 crosses G at α = 1/(1+e) | HEURISTIC (limits); crossing arithmetic exact given limits |
| G/W = C₂(1 + 2/logN + …), integral pred. matches ≤0.1% to 10⁸ | HEURISTIC expansion, VERIFIED-TO-BOUND numerically |
| S/W flatness = 1/log rise cancelled by π<li bias at r-scale | VERIFIED-TO-BOUND (density diagnostic) |

## Sources

- Bhowmik–Halupczok, Asymptotics of Goldbach representations (variance,
  exceptional sets, Fujii) — https://arxiv.org/pdf/1809.06920
- Pintz, Exceptional set in Goldbach's problem, E(x) < x^{0.72} —
  https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf
- Perelli–Pintz short-interval variance, as quoted in
  Kaczorowski–Perelli–Pintz — https://www.denisevellachemla.eu/lien-HRG-CG.pdf ;
  survey: Languasco — https://www.research.unipd.it/bitstream/11577/122132/1/%5b2%5d.pdf
- Goldston–Suriajaya, Fujii average formula —
  https://arxiv.org/pdf/2110.14250 ; Cesàro mean of singular series —
  https://api.lib.kyushu-u.ac.jp/opac_download_md/7377057/7377057.pdf
- Perelli, Explicit formulae for averages of Goldbach representations
  (Brüdern–Kaczorowski–Perelli) — http://www.rnta.eu/4MSRNTA/Perelli-Tonon.pdf
- Computation: `research/separation_compute.py`, `research/separation-data.json`;
  prior exhaustive-to-10⁷: `research/rough_compute.py`, `research/rough-data.json`
