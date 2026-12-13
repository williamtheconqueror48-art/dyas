# DYAS fourth-moment compute — empirical μ₂, μ₄ of ℒ/W

DYAS research note, 13 December 2026. Internal. **Goldbach / separation are not
proved by anything here.** Labels: counts and statistics exact for the stated
windows **[VERIFIED-TO-BOUND]**; prior wide-window rows are sampled numerics
reused from `objective-compute-rows.tsv`; f₀, scaling extrapolation and the
sawtooth asymptotics **[HEURISTIC]**. Script `fourth_moment_compute.py`;
data `fourth-moment-data.json`; rows `fourth-moment-rows.npz`
(N, G, S, ℒ, W, f, ω_odd for every block below). Runtime 358 s.

## Headline verdict

1. **Within-phase fluctuation moments decay roughly like log⁴x/x², but with a
   rising constant.** Pooling four 50,000-even blocks per scale and centring
   each block at its own mean: μ₄ = 4.11×10⁻⁸, 7.85×10⁻¹⁰, 1.70×10⁻¹¹,
   3.76×10⁻¹³ at x ≈ 10⁶, 10⁷, 10⁸, 10⁹; effective exponents
   d log μ₄/d log x = −1.75, −1.67, −1.66 (OLS −1.69), against the
   log⁴x/x² local prediction −2+4/log x ≈ −1.73, −1.77, −1.80.
   The constant C₄ = μ₄x²/log⁴x rises 1.14 → 1.08 → 1.36 → 1.87.
   μ₂ behaves the same way (C₂ = μ₂x/log²x: 0.59 → 0.57 → 0.62 → 0.72;
   exponents −0.89, −0.84, −0.84 vs −1+2/log x ≈ −0.87, −0.88, −0.90).
   This is consistent with approach to a larger asymptotic constant from
   below [HEURISTIC], not with a different power.
2. **Centring at f₀ is useless for a fourth-moment bound at these scales.**
   The mean sits below f₀ = C₂(ln2−1) = −0.202573 by 0.082, 0.064, 0.056,
   0.043 (7.7σ, 16.7σ, 38σ, 78σ), so μ₄ about f₀ ≈ bias⁴
   (5.08×10⁻⁵, 1.66×10⁻⁵, 9.53×10⁻⁶, 3.41×10⁻⁶; exponent ≈ −0.39), while
   the one-sided μ₄⁺ about f₀ is **exactly 0** in every block — no N in
   800,000 block-evens even reaches f₀ (max f = −0.2375). Exceptions
   f − f₀ > δ are controlled, if at all, through μ₄⁺ about the *mean* with
   the bias added to δ.
3. **The t-sawtooth caps the phase-inclusive exponent at −4/3 [HEURISTIC].**
   The local mean of f rises within each t-interval [t³, t′³) and drops at
   t′³, amplitude A ≈ 1.2/t ≈ 1.2x^(−1/3) (measured A·t = 1.07, 1.22, 1.34,
   1.23). Over a wide window the phase variance ~A²/12 ~ x^(−2/3) decays
   slower than the fluctuation variance ~log²x/x, so a *globally* centred
   μ₄ tends to ~A⁴/80 ~ x^(−4/3), and μ₄·x ~ x^(−1/3): η is capped at 1/3
   unless the centre is the phase-dependent mean m(N) (equivalently a
   function of α = log t/log N; measured df/dα ≈ −2.6 to −3.3 at
   10⁸–10⁹). Prior wide-window sampled μ₄ already shows this: exponent
   −1.51 (OLS), C₄ rising 0.85 → 4.85, η_eff = −log(μ₄x)/log x = 0.338
   at 10⁹. Within-block centring removes it: η_eff = 0.23, 0.30, 0.35,
   0.38 and rising toward the log⁴x/x behaviour.
4. **Kurtosis exceeds Gaussian and rises, but the right tail is thinner than
   Gaussian.** Within-block kurtosis μ₄/μ₂² = 3.25, 3.38, 3.48, 3.66
   (Gaussian 3); skew = −0.11, −0.14, −0.23, −0.39 (main blocks);
   μ₄⁺/μ₄ falls 0.45 → 0.44 → 0.39 → 0.32. The excess kurtosis is a
   left-tail/mixture effect, not a right-tail one — favourable for
   one-sided exception bounds, since μ₄⁺ is well under μ₄/2.

## 0. Definitions, windows, method, verification

N even; f(N) = ℒ(N)/W(N) with

- ℒ(N) = Σ_{p≤N/2 prime} ρ_N(N−p)λ(N−p), ρ_N(m) = 1 iff lpf(m) > N^⅓;
- since lpf(m) is prime, ρ_N(m)=1 iff lpf(m) > t, t = largest prime ≤ N^⅓,
  and then Ω(m) ≤ 2, so ℒ = S − G exactly, where
  G = #{p≤N/2 : N−p prime}, S = #{p≤N/2 : N−p composite, lpf(N−p) > t};
- W(N) = N/log²N · Π_{odd ℓ|N} (ℓ−1)/(ℓ−2); f₀ = C₂(ln2−1) = −0.202573
  [HEURISTIC]. Moments are population moments (divisor n) over each window;
  x is the geometric mean of N in the window/pool.

**Windows [VERIFIED-TO-BOUND].** Main contiguous blocks of **50,000 evens**
each: [10⁶, 1,099,998], [10⁷, 10,099,998], [10⁸, 100,099,998],
[10⁹, 1,000,099,998] (10⁹ contiguous, not merely sampled). Supplementary
50,000-even blocks at 0.91X, 0.94X, 0.97X for each X (16 blocks, 800,000
block-evens; the four 10⁶ blocks overlap each other since spacing 30,000 <
width 100,000 — disjoint at 10⁷ and above). Main-block t is constant
211 / 463 / 997 at 10⁷/10⁸/10⁹; the 10⁶ main block crosses t = 97→101→103
(segment means −0.2796 / −0.2863 / −0.2956 — the sawtooth, §5).

**Method.** Segmented odd-only sieve stored as packed bits (primality +
S-indicator per t value); block-FFT convolution-segment extraction
(p-index blocks of 131,072; FFT size 312,500 at H = 50,000) for G, S, and
*independently* for ℒ via the kernel d(m) = S_ind(m) − G_ind(m); boundary
primes p ∈ (X/2, N/2] added directly. W by segmented factorisation.

**Verification.** Identity ℒ − (S−G) = 0 on **every row** of all 16 blocks
(independent ℒ convolution); max FFT rounding deviation 9.3×10⁻¹⁰;
direct-count (chunked bitset correlation, no FFT) agreement on 13
deterministic N per block, 208 total, 0 mismatches; prior objective rows
N = 9,702,212 (G = 30,441, S = 20,264) and N = 99,999,998
(G = 274,787, S = 179,172) reproduced exactly; W spot-checked against
trial division.

## 1. Main-block moments (centred at window mean)

| X | window | mean f | sd | μ₂ | μ₄ | μ₄⁺ | kurtosis | C₂=μ₂x/log²x | C₄=μ₄x²/log⁴x |
|---|---|---|---|---|---|---|---|---|---|
| 10⁶ | [1000000, 1099998] | −0.284969 | 0.010686 | 1.142×10⁻⁴ | 4.209×10⁻⁸ | 1.883×10⁻⁸ | 3.23 | 0.624 | 1.255 |
| 10⁷ | [10000000, 10099998] | −0.266101 | 0.003815 | 1.455×10⁻⁵ | 7.063×10⁻¹⁰ | 3.071×10⁻¹⁰ | 3.33 | 0.563 | 1.056 |
| 10⁸ | [100000000, 100099998] | −0.258083 | 0.001449 | 2.099×10⁻⁶ | 1.535×10⁻¹¹ | 6.040×10⁻¹² | 3.48 | 0.619 | 1.334 |
| 10⁹ | [1000000000, 1000099998] | −0.245538 | 0.000554 | 3.068×10⁻⁷ | 3.497×10⁻¹³ | 1.118×10⁻¹³ | 3.71 | 0.714 | 1.896 |

μ₄⁺ = mean of (f − mean)₊⁴. The 10⁶ block includes two sawtooth jumps;
its within-t-segment μ₄ is 3.07×10⁻⁸ (kurtosis 3.32), so the pooled
within-block figures in §2 are the cleaner fluctuation series. Block-to-block
(1000-even sub-blocks) relative SE of μ₄: 6.4%, 1.8%, 1.9%, 2.2%.

Centred at f₀ instead: μ₂ = 6.90×10⁻³, 4.05×10⁻³, 3.08×10⁻³, 1.85×10⁻³;
μ₄ = 5.08×10⁻⁵, 1.66×10⁻⁵, 9.53×10⁻⁶, 3.41×10⁻⁶ (≈ bias⁴, bias =
−0.0824, −0.0635, −0.0555, −0.0430; bias·log x = −1.14, −1.02, −1.02,
−0.89); μ₄⁺(f₀) = 0 at every scale. Max f per main block:
−0.23751, −0.25003, −0.25109, −0.24324 — all far below f₀.

## 2. Scaling: three centrings, three exponents

Within-block pooled (4 blocks/scale, each centred at its own mean;
n = 200,000 evens/scale) — the fluctuation moment:

| scale | x_geo | μ₂ | μ₄ | kurtosis | C₂ | C₄ | μ₄·x | η_eff |
|---|---|---|---|---|---|---|---|---|
| 10⁶ | 1.004×10⁶ | 1.125×10⁻⁴ | 4.109×10⁻⁸ | 3.25 | 0.591 | 1.136 | 0.0413 | 0.228 |
| 10⁷ | 9.594×10⁶ | 1.525×10⁻⁵ | 7.853×10⁻¹⁰ | 3.38 | 0.566 | 1.082 | 0.00753 | 0.304 |
| 10⁸ | 9.549×10⁷ | 2.207×10⁻⁶ | 1.696×10⁻¹¹ | 3.48 | 0.624 | 1.356 | 0.00162 | 0.349 |
| 10⁹ | 9.545×10⁸ | 3.204×10⁻⁷ | 3.755×10⁻¹³ | 3.66 | 0.715 | 1.872 | 0.000358 | 0.384 |

Effective exponents d log μ₄/d log x (pairwise / OLS all-4 / OLS top-3):
within-block pooled −1.75, −1.67, −1.66 / −1.69 / −1.66; main blocks
−1.81, −1.67, −1.64 / −1.70 / −1.65; μ₄⁺ main −1.82, −1.71, −1.73.
log C₄ slope vs log x: +0.076 (within-block), +0.119 (top-3) — C₄ rising
slowly, roughly x^0.08–0.12 over this range. If C₂ → ~0.85 and kurtosis
→ 3 [HEURISTIC], C₄ → ~2.2, so the rise is plausibly finite-x approach,
but four points cannot distinguish that from a genuine x^0.1 drift.

Phase-inclusive centrings decay slower, as §5 predicts. Pooled at the
pooled mean (4 locations only, so phase-sampling noise is large —
especially 10⁸, where the four block means span 0.0034): μ₄ = 4.16×10⁻⁸,
1.09×10⁻⁹, 4.44×10⁻¹¹, 4.97×10⁻¹³; kurtosis 3.24, 3.21, 2.81, 3.42;
C₄ = 1.15, 1.51, 3.55, 2.48; exponent OLS −1.63. Prior wide-window
random samples over [0.9X, X] (n = 1200, 1200, 1000, 1000; sampled
numerics): μ₄ = 3.39×10⁻⁸, 9.63×10⁻¹⁰, 3.46×10⁻¹¹, 9.82×10⁻¹³;
kurtosis 3.01, 3.11, 3.33, 3.39; C₄ = 0.85, 1.31, 2.74, 4.85;
exponents −1.55, −1.45, −1.55, OLS −1.51; log C₄ slope +0.26.
Regressing those samples on phase u removes much of it: residual μ₄ =
2.79×10⁻⁸, 7.95×10⁻¹⁰, 2.10×10⁻¹¹, 5.25×10⁻¹³ (kurtosis 3.03–3.68),
still above the within-block values at 10⁸–10⁹ — residual phase
nonlinearity and/or sample noise (n = 1000 gives ~10–15% μ₄ noise).

**μ₄·x margin** (needed μ₄·x ≪ x^(−η), i.e. μ₄ ≪ x^(−1−η)): main blocks
μ₄·x = 0.0442, 0.00710, 0.00154, 0.000350; ratio x^(−1/4)/(μ₄x) =
0.71, 2.5, 6.5, 16.1 (below x^(−1/4) from 10⁷ on, margin ×16 at 10⁹);
ratio x^(−1/2)/(μ₄x) = 0.022, 0.044, 0.065, 0.090 (still above x^(−1/2)
by ×11 at 10⁹ — that needs the log⁴x/x decay to run much longer).
η_eff = 0.225, 0.307, 0.352, 0.384 (main), rising; phase-inclusive
η_eff is capped near 1/3 [HEURISTIC, §5] and already 0.338 in the prior
wide sample at 10⁹.

## 3. Kurtosis and tails vs Gaussian

Kurtosis (within-block) 3.25 → 3.66, excess 0.25 → 0.66, rising with
scale; within-ω_odd pooled kurtosis on main blocks 3.21, 3.31, 3.44,
3.66, so ω-mixture explains little of it. But the *right* tail is
thinner than Gaussian at every scale. Main-block counts of
f − mean > c·sd (n = 50,000; Gaussian expectation in brackets):

| c | 10⁶ | 10⁷ | 10⁸ | 10⁹ | Gaussian |
|---|---|---|---|---|---|
| 1 | 7602 | 7423 | 7459 | 7240 | 7933 |
| 2 | 1044 | 1071 | 952 | 833 | 1138 |
| 3 | 69 | 80 | 81 | 39 | 67.5 |
| 4 | 5 | 4 | 4 | 1 | 1.6 |
| 5 | 0 | 0 | 0 | 0 | 0.014 |

Consistent with skew turning more negative (−0.39 at 10⁹) and
μ₄⁺/μ₄ = 0.32 there: the fourth moment is increasingly carried by the
left tail. A Gaussian model with the measured μ₂ would *overstate*
right-tail exceptions at 1–3σ and understate μ₄.

## 4. Exceptions e > δ

Counts in main blocks (n = 50,000 each), e = f − mean. For e = f − f₀ the
count is **0 at every δ ≥ 0.0005 and every scale** (max f < f₀ always).

| δ | 10⁶ | 10⁷ | 10⁸ | 10⁹ |
|---|---|---|---|---|
| 0.0005 | 24490 | 22725 | 18448 | 8505 |
| 0.001 | 23543 | 20023 | 12031 | 1357 |
| 0.002 | 21633 | 14929 | 3666 | 4 |
| 0.005 | 16097 | 4358 | 22 | 0 |
| 0.01 | 8432 | 214 | 0 | 0 |
| 0.02 | 1416 | 0 | 0 | 0 |
| 0.05 | 0 | 0 | 0 | 0 |

Markov from μ₄⁺, frac(e > δ) ≤ μ₄⁺/δ⁴, is valid but loose in the tail:
at 10⁹, δ = 0.002 bound frac ≤ 0.00699 vs actual 0.00008 (×87);
δ = 0.001 bound 0.112 vs actual 0.0271 (×4.1). At 10⁸, δ = 0.005 bound
0.00966 vs actual 0.00044 (×22). The bound only bites for
δ ≳ 2–3 sd; for fixed δ it is eventually overwhelming since
μ₄⁺ ~ log⁴x/x² [HEURISTIC].

## 5. Short-window variability and the sawtooth

Sub-blocks of the main windows, μ₄ centred at each sub-block's own mean,
CV across sub-blocks (Gaussian-iid prediction √(10.67/n_b) in brackets):
1000 evens: 0.144, 0.127, 0.129, 0.153 [0.103]; 5000 evens: 0.160,
0.053, 0.058, 0.067 [0.046]; 10000 evens: 0.213, 0.034, 0.050, 0.055
[0.033]. Max/median sub-block μ₄ at 1000 evens: 1.59, 1.30, 1.47, 1.47.
So short-window μ₄ is 20–50% noisier than iid-Gaussian at fixed location,
before any location effect. Across the four locations per scale, block
μ₄ CV = 0.041, 0.072, 0.059, 0.052 (max/min 1.11–1.22) — location
variability of μ₄ itself is modest; the large pooled-vs-within gap is
block-*mean* (phase) variation, not block-μ₄ variation. Lag-1
autocorrelation of f: +0.182 at 10⁶ (sawtooth), −0.011, −0.006, −0.002
above — fluctuations are essentially uncorrelated between neighbouring
evens once t is fixed.

Sawtooth quantification: segment means in the 10⁶ main block drop by
0.0067 (t 97→101, segment means; local jump ≈ 0.011) and 0.0093
(t 101→103). Prior wide samples regressed on phase
u = (N^⅓ − t)/(t′ − t) with log N control: amplitude A = 0.01069,
0.00566, 0.00289, 0.00123; A·t = 1.07, 1.22, 1.34, 1.23; corr(f, u) =
0.30, 0.21, 0.47, 0.54. Phase-bin mean ranges: 0.00946, 0.00284,
0.00229, 0.00102. With A ≈ 1.2x^(−1/3) [HEURISTIC], phase variance
A²/12 overtakes fluctuation variance C₂log²x/x when
x^(1/3) ≳ 12C₂log²x/1.44, i.e. around x ~ 10¹¹–10¹² at current
constants; beyond that a globally centred μ₄ is a sawtooth moment
(~x^(−4/3)), not a fluctuation moment. Any fourth-moment exception
argument over a wide range must centre at m(N) = mean given phase/α
(or restrict to t-intervals / narrow windows), and must centre at the
*local* mean, not f₀, until bias ≪ sd — bias/sd is still 78 at 10⁹ and
shrinks only like √x/log²x [HEURISTIC].

## 6. What this does and does not give the fourth-moment route

- Empirically μ₄⁺(within-phase) ≈ 0.32–0.45 μ₄ with μ₄ ≈ C₄ log⁴x/x²,
  C₄ ≈ 1.1–1.9 and rising; μ₄·x ≈ 3.5×10⁻⁴ at 10⁹, ×16 under x^(−1/4).
  Nothing in the fluctuation moments obstructs μ₄ ≪ x^(−1−η) for
  η < 1 eventually [HEURISTIC extrapolation].
- The obstructions are centring, not size: (i) f₀-centring gives
  μ₄ ~ bias⁴ ~ (a/log x)⁴, exponent −0.39 — no decay worth having;
  (ii) global-mean centring over wide ranges gives the sawtooth floor
  μ₄ ~ x^(−4/3), η ≤ 1/3. The usable statement is about
  f(N) − m(N) with m the phase-dependent local mean.
- Kurtosis > 3 and rising (3.66 at 10⁹) with a thin right tail means
  Gaussian tail models misprice both μ₄ and exceptions; μ₄⁺ should be
  carried separately, as here.
- Open empirical gaps: C₄'s rise (finite-x approach vs x^0.1 drift) needs
  a 10¹⁰ block to resolve — the present method costs ~10 min/block there
  by extrapolation [HEURISTIC]; phase-residual μ₄ from wide samples sits
  above within-block μ₄ at 10⁸–10⁹ and wants a denser wide sample.

Files: `fourth_moment_compute.py`, `fourth-moment-data.json` (all tables
above plus per-block quantiles, ω classes, autocorrelations, exception
grids, verification records), `fourth-moment-rows.npz`.
