# Engine 6 — ℒ/W limit and 1/log N correction: computation

DYAS research note, 13 December 2026. Internal. **Goldbach is not proved
here; no limit below is proved.** Labels: HEURISTIC / MODEL /
VERIFIED-TO-BOUND (all even N ≤ 10⁷) / sampled numerics (near 10⁸, 10⁹).
Script: `liouville_limit_compute.py`; data: `liouville-limit-data.json`
(same directory). Runtime 129 s.

**Headline verdict.** The data are consistent with
ℒ/W → C₂(ln 2 − 1) = −0.202573 [HEURISTIC] approached from below with a
large, slow correction, but they do **not** pin the limit precisely:
at N ≈ 10⁹ the mean is still −0.24546, i.e. 0.0429 (21% of |limit|)
away [sampled]. A single a/log N term with the limit fixed fits ℒ/W
poorly (RMSE 0.0088 on bin means); adding b/log²N fits well
(RMSE 0.0021, out-of-sample error 0.0012 at 10⁹) but with coefficients
(a = −0.32, b = −12.0) far from the predicted slope a = −0.709 and
unstable across fit ranges — the correction is not yet in its asymptotic
1/log N regime, and free-intercept extrapolations of the limit scatter
by ±0.03–0.05 depending on model and range [VERIFIED-TO-BOUND /
sampled]. The one quantity already matching its predicted correction
is R/W (fitted a = 1.948 vs predicted 1.932); G/W and S/W individually
do not (effective slopes still drifting toward prediction), and their
errors cancel in R but add in ℒ = S − G. After W-normalisation,
divisibility classes (3|N, 5|N, 3·5·7·11|N, …) agree to ~10⁻⁵
[VERIFIED-TO-BOUND]; the residual class structure is a residue effect
(N mod 3, spread 0.0008 in ℒ/W, Chebyshev-bias-shaped) and a
small-ω effect in S only.

## 0. Definitions and predicted constants

N even, z = ⌊N^{1/3}⌋, p ≤ N/2 prime, m = N − p:
R = #{p : m z-rough}, G = #{p : m prime}, S = R − G,
ℒ = S − G = R − 2G, W = N/log²N · ∏_{odd ℓ|N} (ℓ−1)/(ℓ−2).
(Note: the tasking's −0.20254 is −0.202573 with C₂ = 0.6601618158.)

| quantity | limit [HEURISTIC] | value | predicted a in limit + a/log N |
|---|---|---|---|
| G/W | C₂ | 0.660162 | 2C₂ = 1.320324 |
| S/W | C₂ ln 2 | 0.457589 | 0.611320 |
| R/W | C₂(1+ln 2) | 1.117751 | 1.931643 |
| ℒ/W | C₂(ln 2 − 1) | **−0.202573** | **−0.709004** |

Predicted slopes from `separation-data.json` (`predicted_slopes`,
endpoint-corrected; G slope 2C₂), ℒ slope = S slope − G slope.

## 1. Method and verification

Three tiers, reusing existing code:

1. **All even N ≤ 10⁷** [VERIFIED-TO-BOUND]: FFT convolutions, core
   adapted from `rough_compute.py` (G from one odd-only prime×prime
   convolution; R from per-threshold-interval prime×rough convolutions).
   Max FFT rounding deviation 1.2×10⁻¹⁰; verified against brute force at
   206 points (interval boundaries + seeded random); S ≥ 0 everywhere.
2. **Sampled near 10⁸**: direct counting, sieve/definitions imported
   from `liouville_compute.py`; 1000 random even N in [5×10⁷, 6×10⁷],
   2000 in [9×10⁷, 10⁸] (seed 20261213).
3. **Sampled near 10⁹**: direct counting on odd-only arrays to 10⁹
   (primality + capped least prime factor ≤ 1000; 26,355,867 primes
   ≤ 5×10⁸); 300 random even N in [9×10⁸, 10⁹] (seed 20261214).
   Cross-checked exactly against tier-2 counting at 3 spot N ≤ 10⁸.
   Mean standard errors: 0.00004 (10⁸ sample), 0.00004 (10⁹ sample).

## 2. Window means: approach to the limit

Means over all even N in window [VERIFIED-TO-BOUND]; sd is the
within-window sd of ℒ/W.

| window | count | ℒ/W mean | sd | R/W | G/W | S/W | max ℒ/W (closest to 0) |
|---|---|---|---|---|---|---|---|
| [10³,10⁴] | 4,501 | −0.40231 | 0.0838 | 1.29245 | 0.84738 | 0.44507 | −0.05655 @ 4472 |
| [10⁴,10⁵] | 45,001 | −0.33410 | 0.0398 | 1.28488 | 0.80949 | 0.47539 | −0.14566 @ 23678 |
| [10⁵,10⁶] | 450,001 | −0.29783 | 0.0178 | 1.26446 | 0.78115 | 0.48332 | −0.19838 @ 144128 |
| [10⁶,10⁷] | 4,500,001 | −0.27514 | 0.0089 | 1.24641 | 0.76078 | 0.48563 | −0.23647 @ 2531938 |
| [9×10⁶,10⁷] | 500,001 | −0.26864 | 0.0042 | 1.24267 | 0.75565 | 0.48702 | −0.24886 @ 9702212 |
| [9.9×10⁶,10⁷] | 50,001 | −0.26694 | 0.0039 | 1.24343 | 0.75519 | 0.48824 | −0.25092 @ 9994772 |

Sampled [sampled numerics]:

| window | n | ℒ/W mean (sd) | ℒ/W range | R/W | G/W | S/W |
|---|---|---|---|---|---|---|
| [5×10⁷,6×10⁷] | 1000 | −0.25696 (0.00203) | [−0.26484, −0.24983] | 1.23308 | 0.74502 | 0.48806 |
| [9×10⁷,10⁸] | 2000 | −0.25579 (0.00187) | [−0.26386, −0.25015] | 1.22846 | 0.74212 | 0.48634 |
| [9×10⁸,10⁹] | 300 | −0.24546 (0.00064) | [−0.24749, −0.24362] | 1.21834 | 0.73190 | 0.48644 |

Distance of the ℒ/W mean from the limit −0.202573: −0.1997 at
[10³,10⁴], −0.1315 at [10⁴,10⁵], −0.0953 at [10⁵,10⁶], −0.0726 at
[10⁶,10⁷], −0.0532 at [9×10⁷,10⁸], −0.0429 at [9×10⁸,10⁹]. The gap
shrinks roughly like 1/log N but with a drifting coefficient (§3).
Note S/W is essentially flat at 0.486–0.488 from 5×10⁶ to 10⁹ while
its limit is 0.45759: the S correction is not visibly decaying in
absolute terms over two decades, because its effective slope is still
rising toward prediction (next section). G/W falls steadily
0.756 → 0.742 → 0.732 (limit 0.660).

## 3. Effective slopes a_eff = (mean − limit)·log N

Per fit bin (x = mean of 1/log N in bin). If value = limit + a/log N
held with the predicted a, each column would be constant at the
predicted value.

| bin | ℒ | R | G | S |
|---|---|---|---|---|
| all [10⁴,2×10⁴) | −1.605 | 1.594 | 1.600 | −0.005 |
| all [5×10⁴,10⁵) | −1.376 | 1.829 | 1.603 | 0.226 |
| all [10⁵,2×10⁵) | −1.308 | 1.877 | 1.593 | 0.284 |
| all [5×10⁵,10⁶) | −1.208 | 1.936 | 1.572 | 0.364 |
| all [10⁶,2×10⁶) | −1.244 | 1.877 | 1.561 | 0.316 |
| all [2×10⁶,5×10⁶) | −1.098 | 2.000 | 1.549 | 0.451 |
| all [5×10⁶,10⁷] | −1.095 | 1.981 | 1.538 | 0.443 |
| sampled [5×10⁷,6×10⁷] | −0.969 | 2.055 | 1.512 | 0.543 |
| sampled [9×10⁷,10⁸] | −0.977 | 2.034 | 1.506 | 0.528 |
| sampled [9×10⁸,10⁹] | −0.887 | 2.079 | 1.483 | 0.596 |
| **predicted a** | **−0.709** | **1.932** | **1.320** | **0.611** |

Reading: G's a_eff decays slowly toward 1.320 (still 12% high at 10⁹);
S's a_eff rises toward 0.611 (within 2.5% at 10⁹, having been ~0 at
10⁴); ℒ's a_eff rises toward −0.709 (still 25% too negative at 10⁹ —
the G and S shortfalls add); R's a_eff overshoots 1.932 and is still
rising (2.079 at 10⁹ — the G and S errors cancel, leaving R's own
secondary drift). There is a visible wiggle at [10⁶,2×10⁶) (S dip),
so bin means are not perfectly smooth in 1/log N at the 0.002 level.

## 4. Correction-model fits

Primary fit: 9 bin means with bin lo ≥ 10⁵ (6 all-N bins to 10⁷ +
3 sampled bins to 10⁹), unweighted OLS on bin means, x = mean 1/log N.
RMSE/max|resid| are over bin means.

| quantity | model | a | b | intercept − limit | RMSE | max\|resid\| |
|---|---|---|---|---|---|---|
| ℒ/W | limit + a/log N | −1.163 | — | (fixed) | 0.00885 | 0.01336 |
| ℒ/W | limit + a/log N + b/log²N | −0.323 | −12.03 | (fixed) | 0.00209 | 0.00525 |
| ℒ/W | free c + a/log N | −1.927 | — | +0.0520 | 0.00194 | 0.00395 |
| ℒ/W | predicted slope | −0.709 | — | (fixed) | 0.03172 | 0.05038 |
| R/W | limit + a/log N | 1.948 | — | (fixed) | 0.00466 | 0.00636 |
| R/W | limit + a/log N + b/log²N | 2.364 | −5.96 | (fixed) | 0.00189 | 0.00474 |
| R/W | free c + a/log N | 1.570 | — | +0.0257 | 0.00186 | 0.00410 |
| R/W | predicted slope | 1.932 | — | (fixed) | 0.00478 | 0.00715 |
| G/W | limit + a/log N | 1.555 | — | (fixed) | 0.00219 | 0.00350 |
| G/W | limit + a/log N + b/log²N | 1.343 | +3.03 | (fixed) | 0.00026 | 0.00047 |
| G/W | free c + a/log N | 1.748 | — | −0.0131 | 0.00014 | 0.00030 |
| G/W | predicted slope | 1.320 | — | (fixed) | 0.01593 | 0.02291 |
| S/W | limit + a/log N | 0.393 | — | (fixed) | 0.00672 | 0.00986 |
| S/W | limit + a/log N + b/log²N | 1.021 | −8.99 | (fixed) | 0.00197 | 0.00500 |
| S/W | free c + a/log N | −0.178 | — | +0.0389 | 0.00189 | 0.00402 |
| S/W | predicted slope | 0.611 | — | (fixed) | 0.01615 | 0.02747 |

(Free-intercept quadratic fits are in the JSON; they are unstable —
see below.)

Fit-quality notes:

- Single-term fixed-limit fits are inadequate for ℒ and S
  (R² vs bin means 0.83 and −5.0 respectively; S/W is flat, so a
  decaying a/log N term with a > 0 cannot describe it over this range).
  G/W is the only quantity a single term describes well (R² = 0.987,
  RMSE 0.0022), and even there the quadratic term cuts RMSE 8-fold.
- The quadratic fixed-limit model fits all four quantities to
  RMSE ≈ 0.002 (G: 0.0003), but its a values are not the predicted
  slopes (ℒ: −0.32 vs −0.71; S: 1.02 vs 0.61; G: 1.34 vs 1.32 — G
  alone lands on prediction). x and x² are highly collinear over
  x ∈ [0.048, 0.084], so (a, b) individually carry little meaning;
  the pair is an effective two-parameter correction [MODEL].
- Sensitivity: free-intercept (linear) limit estimates across fit
  ranges lo ≥ 10⁴ / 10⁵ / 10⁶ are ℒ: −0.138 / −0.151 / −0.150;
  R: 1.159 / 1.143 / 1.146; G: 0.649 / 0.647 / 0.648;
  S: 0.510 / 0.496 / 0.498. Free-intercept quadratic estimates swing
  far more (ℒ: −0.201 / −0.168 / −0.274) — the quadratic extrapolation
  to x = 0 is not identifiable from data at x ≥ 0.048. The lo ≥ 10⁴
  quadratic intercept for ℒ (−0.201, within 0.0013 of prediction) is
  one point in that scatter, not a confirmation.

## 5. Out-of-sample tests (limit-prediction precision)

Fit on all-N bins only (lo ≥ 10⁵, N ≤ 10⁷), predict sampled bin means.
Errors = predicted − observed.

| quantity | target | limit-only err | fixed a err | fixed a,b err | free err | predicted-slope err |
|---|---|---|---|---|---|---|
| ℒ/W | [5×10⁷,6×10⁷] | +0.0544 | −0.0140 | −0.0035 | −0.0006 | +0.0146 |
| ℒ/W | [9×10⁷,10⁸] | +0.0532 | −0.0131 | −0.0020 | +0.0015 | +0.0146 |
| ℒ/W | [9×10⁸,10⁹] | +0.0429 | −0.0161 | −0.0031 | +0.0033 | +0.0086 |
| R/W | [9×10⁸,10⁹] | −0.1006 | −0.0077 | −0.0013 | +0.0020 | −0.0071 |
| G/W | [9×10⁸,10⁹] | −0.0717 | +0.0042 | +0.0009 | −0.0006 | −0.0079 |
| S/W | [9×10⁸,10⁹] | −0.0289 | −0.0119 | −0.0022 | +0.0026 | +0.0007 |

Training including the 10⁸ bins and predicting 10⁹: ℒ/W errors
−0.0142 (fixed a), −0.0012 (fixed a,b), +0.0028 (free), +0.0086
(predicted slope). So the empirical two-parameter correction
extrapolates a decade ahead to ~0.001–0.003, while the
predicted-slope model is off by 0.009–0.015 for ℒ/W at 10⁸–10⁹
(it predicts ℒ/W ≈ −0.237 at 10⁹ vs observed −0.245). Equivalently,
the implied limit under the predicted slope, mean − a_pred/log N,
is still 0.0086 below the predicted limit at 10⁹ for ℒ/W
(0.0244 below at [5×10⁶,10⁷]); for S/W it is within 0.0007 at 10⁹,
for G/W 0.0079 above, for R/W 0.0071 above. The limit prediction is
therefore *consistent* with the data at the ~0.01 level in ℒ/W via
the predicted-slope route, and at the ~0.05 level via free
extrapolation; nothing here distinguishes the predicted limit from
alternatives within those bands [MODEL].

## 6. Worst deviations (closest to zero / positive)

[VERIFIED-TO-BOUND] ℒ(N) ≥ 0 occurs for only 10 even N ≤ 10⁷, the
largest being N = 632 (ℒ = +1, ℒ/W = +0.0650). For N ≥ 1000,
ℒ/W ≤ −0.05655 (max at N = 4472); N ≥ 10⁴: ≤ −0.14566 (N = 23678);
N ≥ 10⁵: ≤ −0.19838 (N = 144128); N ≥ 10⁶: ≤ −0.23647
(N = 2,531,938); N ≥ 5×10⁶: ≤ −0.24525 (N = 5,599,624);
[9×10⁶,10⁷]: max −0.24886 (N = 9,702,212), min −0.29112
(N = 9,487,012). Sampled maxima: −0.24983 ([5×10⁷,6×10⁷], n=1000),
−0.25015 ([9×10⁷,10⁸], n=2000, N = 93,990,038), −0.24362
([9×10⁸,10⁹], n=300, N = 901,471,248). The margin to zero is thus
≥ 0.236 in ℒ/W units for all N ≥ 10⁶ checked, and the whole 10⁹
sample lies in [−0.24749, −0.24362] — the distribution is tightening
(sd 0.0042 at [9×10⁶,10⁷] → 0.0019 at 10⁸ → 0.0006 at 10⁹) around a
mean still 0.043 from the limit, so worst-case deviation from the
limit is dominated by the mean correction, not by fluctuation.

## 7. Divisor-class dependence after W-normalisation

All even N in [9×10⁶, 10⁷] (overall means ℒ/W −0.268635, R/W 1.242675,
G/W 0.755655, S/W 0.487020) [VERIFIED-TO-BOUND]:

| class | count | mean W-factor | ℒ/W mean | Δ vs overall | R/W Δ | G/W Δ | S/W Δ |
|---|---|---|---|---|---|---|---|
| 3\|N | 166,667 | 2.2722 | −0.268632 | +0.000003 | −0.000006 | −0.000004 | −0.000002 |
| 3∤N | 333,334 | 1.1361 | −0.268636 | −0.000001 | +0.000003 | +0.000002 | +0.000001 |
| 5\|N | 100,001 | 1.8935 | −0.268631 | +0.000004 | −0.000005 | −0.000005 | −0.000001 |
| 3·5\|N | 33,334 | 2.8402 | −0.268637 | −0.000002 | −0.000009 | −0.000004 | −0.000005 |
| 3·5·7·11\|N | 433 | 3.6449 | −0.268632 | +0.000003 | −0.000017 | −0.000010 | −0.000007 |
| none of 3,5,7,11 \| N | 207,793 | 1.0251 | −0.268642 | −0.000007 | +0.000006 | +0.000006 | −0.000001 |
| exactly 1 of 3,5,7,11 | 211,256 | 1.6581 | −0.268628 | +0.000007 | −0.000001 | −0.000004 | +0.000003 |
| exactly 2 of 3,5,7,11 | 70,994 | 2.3114 | −0.268636 | −0.000001 | −0.000012 | −0.000006 | −0.000007 |
| ≥3 of 3,5,7,11 | 9,958 | 3.0111 | −0.268637 | −0.000002 | −0.000004 | −0.000001 | −0.000003 |
| N = 2·prime | 32,565 | 1.0000 | −0.267743 | +0.000892 | +0.000959 | +0.000034 | +0.000926 |
| ω_odd(N) = 1 | 68,567 | 1.0000 | −0.267747 | +0.000888 | +0.000939 | +0.000026 | +0.000913 |
| ω_odd(N) = 2 | 183,048 | 1.2826 | −0.268344 | +0.000291 | +0.000281 | −0.000005 | +0.000286 |
| ω_odd(N) ≥ 3 | 248,386 | 1.8280 | −0.269094 | −0.000459 | −0.000466 | −0.000004 | −0.000463 |

Divisibility by small primes is normalised away by W to ~10⁻⁵ in the
means — three orders below the within-class sd (0.003–0.005) — even
though mean W-factors range from 1.03 to 3.64. The same holds in
[5×10⁶,10⁷] and in the 10⁹ sample (3|N vs 3∤N ℒ/W means −0.245449
vs −0.245462, n = 110/190; 5|N −0.245533, n = 60) [sampled].

Two residual structures remain:

1. **Residue (not divisibility) effect.** N mod 3 class means in
   [9×10⁶,10⁷]: ℒ/W = −0.268632 (≡0), −0.269028 (≡1), −0.268245 (≡2);
   G/W = 0.755650 / 0.756064 / 0.755250; S/W is flat to 3×10⁻⁵.
   N mod 15 class means spread 0.00204 in ℒ/W, 0.00136 in G/W,
   0.00093 in S/W ([5×10⁶,10⁷]: 0.00164 / 0.00164 / 0.00068).
   The mod-3 pattern in G (enhanced for N ≡ 1, suppressed for N ≡ 2,
   i.e. p ≡ m ≡ 2 vs p ≡ m ≡ 1 mod 3) is the shape expected from
   Chebyshev bias π(x;3,2) > π(x;3,1) [HEURISTIC explanation of a
   VERIFIED-TO-BOUND pattern]; it cancels in the 3|N vs 3∤N split.
2. **Small-ω effect in S only.** S/W (hence R/W, ℒ/W) decreases
   monotonically with ω_odd(N): +0.00093 at ω=1 to −0.00046 at ω≥3
   relative to overall, while G/W is flat to 3×10⁻⁵ across the same
   classes. N = 2·prime is the extreme (S/W +0.00093). This is a
   secondary correction to the semiprime count not captured by W;
   its size (~0.0014 peak-to-peak) is comparable to the mod-15 spread
   and ~30× smaller than the mean's distance to the limit.

## 8. Assessment

- Limit value: data approach −0.202573 from below monotonically in
  bin means from 10⁵ to 10⁹ (ℒ/W mean −0.313 → −0.245); no bin mean
  overshoots. Consistency with the predicted limit is at the ~0.01
  level (predicted-slope route) — supportive, not precise
  [VERIFIED-TO-BOUND / sampled / MODEL].
- Correction shape: not yet a/log N. Effective slopes are still
  drifting at 10⁹ (ℒ −0.887 vs −0.709 predicted; G 1.483 vs 1.320;
  S 0.596 vs 0.611; R 2.079 vs 1.932 and rising). An empirical
  a/log N + b/log²N correction with fixed limit describes bin means
  to RMSE 0.002 and extrapolates one decade to ~0.001–0.003, but its
  coefficients should not be read as asymptotic constants.
- Fluctuation vs correction: individual-N sd of ℒ/W (0.0006 at 10⁹)
  is now ~70× smaller than the mean's remaining distance to the limit
  (0.043). For BL1-type margins the binding quantity is the mean
  correction, not the worst case: max ℒ/W over all N ≥ 10⁶ checked
  is −0.23647, and over the 10⁹ sample −0.24362.
- W-normalisation is doing its job for divisibility (residual
  ~10⁻⁵); remaining class structure is residue/Chebyshev-shaped in G
  and small-ω-shaped in S, each ~0.001–0.002 in ℒ/W.
