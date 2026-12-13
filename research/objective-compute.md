# Engine 4 COMPUTE — adversarial ℒ/W extremes, empirical safe c, drift

DYAS research note, 13 December 2026. Internal. **Goldbach is not proved; MIN (ℒ ≤ −cW) and separation are not proved.** Labels: VERIFIED-TO-BOUND (exact counts for the sampled N below; prior all-N windows), sampled numerics (sampled maxima/means), MODEL (population/decade maxima, fits), HEURISTIC (limit). Scripts: `objective_compute.py`, `objective_compute.c`; data: `objective-compute.json`, rows: `objective-compute-rows.tsv`.

## Headline verdict

Adversarial search finds no near-zero ℒ/W. At the 10⁹ window [9×10⁸,10⁹] the random mean is -0.24543 (sd 0.00073, n=1000) [sampled]; the largest ℒ/W in the whole adversarial pool (4649 unique N) is -0.24258 at N=901864646 (two_prime) [VERIFIED-TO-BOUND for that N], i.e. sampled safe c = 0.24258. The worst substantial class by mean (tiny deep classes with n≤11 sit higher) is the residue-2/ω=1 ultra class (N=2q, q≡1 mod 15015, all 411 in window): mean -0.24496, shift 0.00047 vs random; primorial multiples are not dangerous after W-normalisation (mean -0.24536, smaller sd). Extrapolating the sampled Gaussian tails to all evens in the window gives a population-max model ℒ/W ≈ -0.24133 (c ≈ 0.24133) [MODEL], dominated by the random_even stratum. Empirical c is therefore ~0.24 at 10⁹, well above the heuristic asymptotic ceiling c ≤ 0.20257 [HEURISTIC]: the binding constraint on c is the slow mean drift toward -0.20257, not fluctuation (sd 0.00073).

## 0. Definitions, classes, method

N even, z=⌊N^⅓⌋, t=largest prime ≤z, p≤N/2 prime, m=N−p: G=#{p:m prime}, S=#{p:m composite, lpf(m)>t} (balanced semiprime), R=G+S, ℒ=S−G, W=N/log²N·∏_{odd ℓ|N}(ℓ−1)/(ℓ−2). Heuristic ℒ/W→C₂(ln2−1)=−0.202573 [HEURISTIC]. Windows [0.9X,X] for X=10⁶,10⁷,10⁸,10⁹; seed 20261217. Classes per window: random even; N=2·prime; ultra N=2q, q≡1 mod M, all in window (M=105/1155/15015/15015 by scale, so N≡2 mod 2M, ω_odd=1, W-factor≈1); N≡2 mod 2M random; primorial multiples (mid depth 105/1155/1155/15015, plus all deep multiples 1155/15015/255255/4849845 in window, and all 255255-multiples at 10⁹); 19-smooth highly composite (+50 largest divisor counts); N=2^a·q, a≥2 (ω_odd=1); N=2qr, q<r large primes (ω_odd=2); all deep-residue N≡2 mod 2·P_deep and all ultra-deep N=2q, q≡1 mod P_deep in window.

Counting: odd-index bitsets A[j]=[2j+1 prime], B_t[j]=[2j+1 composite, lpf>t]; for N=2n, G=popcount_j(A[j]∧R_G[j+D]), S likewise with reversed B_t, D=MAXJ−n+1, j≤(n−1)/2 (p=2 contributes 0 for N≥1000) (`objective_compute.c`, OpenMP). Verification: identity ℒ=S−G and R=G+S on all 18327 rows; direct prime-by-prime recount on 90 deterministic-subset rows, 0 mismatches; 5 prior cross-check N (901471248, 954144710, 9702212, 2531938, 99999998) reproduce prior G/S/R exactly; 30 small N∈[1000,2000] match independent Python brute force [VERIFIED-TO-BOUND].

## 1. Class means, shifts, sampled maxima by scale

Shift = class mean − random mean at same scale (SE in JSON). c_sampled = −max ℒ/W in class sample. Full quantiles in JSON.

### Window 1e6 [900000, 1000000]

| class | n | mean ℒ/W | sd | shift vs random | max ℒ/W | c_sampled | mean prod | mean ω_odd |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| residue2_deep_all | 43 | -0.27966 | 0.01287 | 0.00422 | -0.25443 | 0.25443 | 1.026 | 1.77 |
| ultra_deep_all | 9 | -0.28161 | 0.01252 | 0.00227 | -0.25443 | 0.25443 | 1.000 | 1.00 |
| ultra_q1 | 74 | -0.28192 | 0.01075 | 0.00197 | -0.25443 | 0.25443 | 1.000 | 1.00 |
| omega1_pow2 | 600 | -0.28208 | 0.01194 | 0.00181 | -0.24175 | 0.24175 | 1.000 | 1.00 |
| two_prime | 800 | -0.28244 | 0.01231 | 0.00144 | -0.24268 | 0.24268 | 1.000 | 1.00 |
| smooth19 | 228 | -0.28282 | 0.00780 | 0.00107 | -0.26317 | 0.26317 | 2.260 | 3.04 |
| smooth19_topdiv | 50 | -0.28294 | 0.00718 | 0.00094 | -0.26717 | 0.26717 | 3.209 | 3.78 |
| residue2 | 476 | -0.28312 | 0.01205 | 0.00076 | -0.25119 | 0.25119 | 1.036 | 1.79 |
| primorial_deep_all | 43 | -0.28355 | 0.00666 | 0.00034 | -0.26717 | 0.26717 | 3.650 | 4.91 |
| random_even | 1200 | -0.28389 | 0.01030 | — | -0.25106 | 0.25106 | 1.500 | 2.33 |
| primorial_mid | 400 | -0.28437 | 0.00693 | -0.00049 | -0.26735 | 0.26735 | 3.282 | 4.22 |
| two_semiprime | 600 | -0.28760 | 0.01217 | -0.00371 | -0.24985 | 0.24985 | 1.004 | 2.00 |

### Window 1e7 [9000000, 10000000]

| class | n | mean ℒ/W | sd | shift vs random | max ℒ/W | c_sampled | mean prod | mean ω_odd |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ultra_q1 | 57 | -0.26672 | 0.00416 | 0.00209 | -0.25662 | 0.25662 | 1.000 | 1.00 |
| residue2_deep_all | 34 | -0.26709 | 0.00570 | 0.00171 | -0.25703 | 0.25703 | 1.020 | 1.94 |
| smooth19_topdiv | 50 | -0.26757 | 0.00234 | 0.00124 | -0.26301 | 0.26301 | 3.505 | 4.44 |
| two_prime | 800 | -0.26766 | 0.00431 | 0.00115 | -0.25255 | 0.25255 | 1.000 | 1.00 |
| smooth19 | 500 | -0.26769 | 0.00299 | 0.00112 | -0.25780 | 0.25780 | 2.477 | 3.39 |
| residue2 | 433 | -0.26779 | 0.00464 | 0.00102 | -0.25637 | 0.25637 | 1.025 | 1.87 |
| primorial_deep_all | 34 | -0.26789 | 0.00241 | 0.00092 | -0.26336 | 0.26336 | 3.948 | 5.79 |
| omega1_pow2 | 600 | -0.26799 | 0.00453 | 0.00082 | -0.25496 | 0.25496 | 1.000 | 1.00 |
| ultra_deep_all | 2 | -0.26863 | 0.00075 | 0.00018 | -0.26788 | 0.26788 | 1.000 | 1.00 |
| primorial_mid | 399 | -0.26870 | 0.00269 | 0.00011 | -0.26148 | 0.26148 | 3.619 | 5.13 |
| random_even | 1200 | -0.26881 | 0.00419 | — | -0.25770 | 0.25770 | 1.552 | 2.59 |
| two_semiprime | 600 | -0.26935 | 0.00458 | -0.00054 | -0.25535 | 0.25535 | 1.001 | 2.00 |

### Window 1e8 [90000000, 100000000]

| class | n | mean ℒ/W | sd | shift vs random | max ℒ/W | c_sampled | mean prod | mean ω_odd |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ultra_deep_all | 3 | -0.25361 | 0.00171 | 0.00220 | -0.25120 | 0.25120 | 1.000 | 1.00 |
| ultra_q1 | 56 | -0.25445 | 0.00175 | 0.00136 | -0.25005 | 0.25005 | 1.000 | 1.00 |
| residue2 | 333 | -0.25515 | 0.00193 | 0.00065 | -0.25005 | 0.25005 | 1.018 | 1.86 |
| residue2_deep_all | 19 | -0.25530 | 0.00182 | 0.00051 | -0.25120 | 0.25120 | 1.016 | 1.84 |
| smooth19 | 500 | -0.25531 | 0.00139 | 0.00049 | -0.25130 | 0.25130 | 2.593 | 3.68 |
| smooth19_topdiv | 50 | -0.25533 | 0.00124 | 0.00048 | -0.25311 | 0.25311 | 3.769 | 5.14 |
| primorial_deep_all | 19 | -0.25535 | 0.00106 | 0.00045 | -0.25361 | 0.25361 | 4.196 | 6.68 |
| omega1_pow2 | 500 | -0.25543 | 0.00193 | 0.00037 | -0.25004 | 0.25004 | 1.000 | 1.00 |
| two_prime | 700 | -0.25546 | 0.00192 | 0.00035 | -0.25026 | 0.25026 | 1.000 | 1.00 |
| primorial_mid | 600 | -0.25575 | 0.00144 | 0.00006 | -0.25225 | 0.25225 | 3.641 | 5.39 |
| random_even | 1000 | -0.25581 | 0.00179 | — | -0.24908 | 0.24908 | 1.482 | 2.65 |
| two_semiprime | 500 | -0.25600 | 0.00186 | -0.00020 | -0.25072 | 0.25072 | 1.000 | 2.00 |

### Window 1e9 [900000000, 1000000000]

| class | n | mean ℒ/W | sd | shift vs random | max ℒ/W | c_sampled | mean prod | mean ω_odd |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ultra_deep_all | 1 | -0.24426 | 0.00000 | 0.00117 | -0.24426 | 0.24426 | 1.000 | 1.00 |
| residue2_deep_all | 11 | -0.24496 | 0.00066 | 0.00048 | -0.24407 | 0.24407 | 1.012 | 1.91 |
| ultra_q1 | 411 | -0.24496 | 0.00066 | 0.00047 | -0.24298 | 0.24298 | 1.000 | 1.00 |
| residue2 | 600 | -0.24512 | 0.00072 | 0.00031 | -0.24276 | 0.24276 | 1.018 | 2.02 |
| smooth19_topdiv | 50 | -0.24520 | 0.00047 | 0.00024 | -0.24426 | 0.24426 | 3.906 | 5.46 |
| omega1_pow2 | 400 | -0.24528 | 0.00063 | 0.00015 | -0.24365 | 0.24365 | 1.000 | 1.00 |
| primorial_deep_all | 11 | -0.24528 | 0.00053 | 0.00015 | -0.24453 | 0.24453 | 4.415 | 7.45 |
| smooth19 | 500 | -0.24530 | 0.00055 | 0.00013 | -0.24357 | 0.24357 | 2.724 | 3.89 |
| two_prime | 600 | -0.24531 | 0.00071 | 0.00012 | -0.24258 | 0.24258 | 1.000 | 1.00 |
| primorial17_all | 196 | -0.24536 | 0.00047 | 0.00007 | -0.24440 | 0.24440 | 4.198 | 6.96 |
| primorial_mid | 600 | -0.24543 | 0.00055 | 0.00000 | -0.24388 | 0.24388 | 3.948 | 6.31 |
| random_even | 1000 | -0.24543 | 0.00073 | — | -0.24302 | 0.24302 | 1.472 | 2.76 |
| two_semiprime | 400 | -0.24548 | 0.00075 | -0.00004 | -0.24314 | 0.24314 | 1.000 | 2.00 |

## 2. What is actually adversarial

Per-scale random-only regressions [sampled]. Parsimonious spec (intercept + [ω_odd=1] + [N≡2 mod 3]): ω_odd=1 coefficient 1e6: 0.00185±0.00083, 1e7: 0.00043±0.00036, 1e8: 0.00020±0.00017, 1e9: 0.00013±0.00007; N≡2 (mod 3) coefficient 1e6: 0.00065±0.00063, 1e7: 0.00032±0.00026, 1e8: 0.00021±0.00012, 1e9: 0.00017±0.00005. Full spec at 10⁹ (ω_odd, log W-factor, N mod 3/5/7/11/13 ≡2): omega_odd -0.00014±0.00003, log_prod 0.00072±0.00022, Nmod3_eq2 0.00054±0.00015, Nmod3_eq1 0.00037±0.00015, Nmod5_eq2 0.00007±0.00006, Nmod7_eq2 0.00009±0.00006, Nmod11_eq2 -0.00009±0.00008, Nmod13_eq2 -0.00003±0.00009; residual sd 0.00072 vs raw 0.00073 — structure explains little variance; fluctuation dominates. ω_odd and log-prod are collinear (prod is a function of the divisor set), so read class shifts (§1) as primary. Reading: danger = small ω_odd / W-factor ≈1 (largest sd, positive S-side shift) stacked with residue 2 mod small primes (G-side suppression); many small prime factors (primorial/smooth) are neutral-to-safe after W-normalisation and have *smaller* sd because W is larger. Class shifts decay roughly ×0.4–0.5 per decade (e.g. ω_odd=1 classes, ultra; JSON `shifts_vs_random`, `shift_drift` — linear-in-1/logN extrapolation of shifts to x=0 is unreliable since decay is faster than 1/logN).

Top adversarial N per scale [VERIFIED-TO-BOUND counts]:

| scale | max ℒ/W | N | class(es) | ω_odd | prod | N mod 3/5/7 |
|---|---:|---:|---|---:|---:|---|
| 1e6 | -0.24175 | 901364 | omega1_pow2 | 1 | 1.000 | 2/4/2 |
| 1e7 | -0.25255 | 9915446 | two_prime | 1 | 1.000 | 2/1/2 |
| 1e8 | -0.24908 | 90218714 | random_even | 2 | 1.003 | 2/4/5 |
| 1e9 | -0.24258 | 901864646 | two_prime | 1 | 1.000 | 2/1/4 |

## 3. Distribution tails (random class)

| scale | n | mean | sd | sd·√W̄ | skew | excess kurt. | QQ corr | frac >mean+2sd (Gauss 0.0228) | frac >mean+3sd (Gauss 0.00135) | max z | E[max z] for n |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1e6 | 1200 | -0.28389 | 0.01030 | 0.894 | -0.043 | 0.005 | 0.99963 | 0.0208 | 0.0017 | 3.19 | 3.31 |
| 1e7 | 1200 | -0.26881 | 0.00419 | 1.002 | -0.232 | 0.113 | 0.99778 | 0.0217 | 0.0000 | 2.65 | 3.31 |
| 1e8 | 1000 | -0.25581 | 0.00179 | 1.160 | -0.250 | 0.333 | 0.99725 | 0.0140 | 0.0010 | 3.75 | 3.26 |
| 1e9 | 1000 | -0.24543 | 0.00073 | 1.327 | -0.167 | 0.391 | 0.99830 | 0.0210 | 0.0020 | 3.30 | 3.26 |

sd scaling: log-log slope vs X -0.381; sd ≈ C·logN/√N with C = 0.746, 0.823, 0.974, 1.119 by scale [sampled/MODEL]. sd·√W̄ ≈ const is the Poisson-scale fluctuation scale, but it is not constant: sd·√(harmonic-mean W) rises 0.84→0.94→1.09→1.25 across scales (JSON), so variance exceeds the independent-Poisson guess √(R/W)≈1.10 at 10⁹. Prior sampled sd at 10⁹ was 0.000636 (n=300) vs 0.000734 here (n=1000; pooled ≈0.000713); population models below use the larger sd, i.e. are conservative for safe c. Tails are close to Gaussian at 2–3 sd; population-max extrapolation below uses Gaussian/Gumbel tails [MODEL] and is validated on prior all-N windows:

| prior all-N window | count | mean | sd | actual max | model max | error | actual max z | E[max z] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| [9000000,10000000] | 500001 | -0.26864 | 0.00417 | -0.24886 | -0.24893 | -0.00007 | 4.75 | 4.73 |
| [9900000,10000000] | 50001 | -0.26694 | 0.00387 | -0.25092 | -0.25054 | 0.00038 | 4.14 | 4.24 |

Narrow-window validation is excellent (error ≤0.0004). The same bulk formula on wide windows [10⁶,10⁷] / [10⁵,10⁶] fails (errors +0.0070 / −0.0156, JSON) because mean/sd vary across the window — hence the decade exceedance integration in §4, which still underestimates the known decade maxima at 10⁶/10⁷ by 0.003–0.008 (strata/mixture tails), so decade c below is optimistic at low scales and should be read with that bias.

## 4. Empirical safe c by scale

c_sampled is exact for the sampled set only. Population c [MODEL]: bulk = random mean/sd extrapolated to all evens in window; strata = max over subpopulations (bulk, N=2·prime exact count by segmented sieve, ultra exact count, ω_odd=1 li-estimate, residue-2, primorial-deep) of class mean + E[max z]·class sd; conservative c adds 2·SE(mean) and 95%-upper sd for the worst stratum. Decade c [MODEL]: exceedance integration over (X/10,X] with mean(N)/sd(N) interpolated between observed window means/sds, plus strata correction; actual decade maxima from prior all-N data where known.

| scale | c random sampled | c adversarial sampled | c bulk pop. model | c strata pop. model (worst stratum) | c strata conservative | c decade model | actual decade max (prior all-N) |
|---|---:|---:|---:|---|---:|---:|---:|
| 1e6 | 0.25106 | 0.24175 | 0.24019 | 0.23593 (two_prime+omega1_pow2) | 0.23384 | 0.20615 | -0.19838 |
| 1e7 | 0.25770 | 0.25255 | 0.24897 | 0.24880 (two_prime+omega1_pow2) | 0.24797 | 0.23958 | -0.23647 |
| 1e8 | 0.24908 | 0.24908 | 0.24651 | 0.24629 (two_prime+omega1_pow2) | 0.24587 | 0.24609 | — |
| 1e9 | 0.24302 | 0.24258 | 0.24133 | 0.24133 (random_even) | 0.24113 | 0.24140 | — |

Strata detail at 10⁹ [MODEL]:

| stratum | population in window | mean | sd | model max ℒ/W |
|---|---:|---:|---:|---:|
| bulk_random (random_even) | 50000001 | -0.24543 | 0.00073 | -0.24133 |
| two_prime (two_prime) | 2502829 | -0.24531 | 0.00071 | -0.24174 |
| omega1_pooled (two_prime+omega1_pow2) | 5199676 | -0.24530 | 0.00068 | -0.24177 |
| residue2 (residue2) | 3330 | -0.24512 | 0.00072 | -0.24253 |
| ultra_q1 (ultra_q1) | 411 | -0.24496 | 0.00066 | -0.24298 |
| primorial_deep (primorial_deep_all) | 11 | -0.24528 | 0.00053 | -0.24441 |

## 5. Drift fits

x=1/log(0.95X), 4 scale points. Fixed-limit models force intercept -0.20257 [HEURISTIC]; free-linear intercept is an extrapolation from x∈[0.048,0.073] and is not identifiable precisely [MODEL].

| series | y at 1e6/1e7/1e8/1e9 | fixed-limit a (RMSE) | fixed-limit a,b (RMSE) | free intercept, a (RMSE) | pred.-slope RMSE |
|---|---|---|---|---|---:|
| random mean L_W | -0.2839/-0.2688/-0.2558/-0.2454 | a=-1.038 (0.0051) | a=-0.480, b=-8.97 (0.0012) | -0.1693, a=-1.584 (0.0006) | 0.0204 |
| random sampled max L_W | -0.2511/-0.2577/-0.2491/-0.2430 | a=-0.791 (0.0057) | a=-1.294, b=8.08 (0.0037) | -0.2291, a=-0.356 (0.0041) | 0.0076 |
| adversarial pooled sampled max L_W | -0.2417/-0.2525/-0.2491/-0.2426 | a=-0.721 (0.0084) | a=-1.575, b=13.74 (0.0036) | -0.2493, a=0.047 (0.0045) | 0.0084 |
| strata population model max L_W | -0.2359/-0.2488/-0.2463/-0.2413 | a=-0.661 (0.0093) | a=-1.640, b=15.74 (0.0035) | -0.2566, a=0.228 (0.0045) | 0.0097 |
| ultra mean L_W | -0.2819/-0.2667/-0.2545/-0.2450 | a=-1.012 (0.0047) | a=-0.486, b=-8.46 (0.0008) | -0.1715, a=-1.524 (0.0003) | 0.0188 |

Under the fixed-limit quadratic mean model [MODEL], mean ℒ/W reaches -0.22 at log₁₀N≈17.5 (predicted-slope model: 17.7); -0.215 at log₁₀N≈22.8 (predicted-slope model: 24.8); -0.21 at log₁₀N≈34.6 (predicted-slope model: 41.5). Model extrapolations over many orders of magnitude, shown only to quantify how slow the drift is.

## 6. Assessment for MIN

- No adversarial class comes close to ℒ/W ≥ 0: worst sampled value at 10⁹ is -0.24258, population-model max -0.24133 [MODEL]; margin to zero ≈0.24133 in ℒ/W units, vs sd 0.00073 — reaching zero from the 10⁹ mean would need a ~335σ fluctuation, and the mean itself is still 0.04286 below the heuristic limit.
- Empirical safe c is non-monotone in scale: strata-model c rises 0.2359 (10⁶) → 0.2488 (10⁷) as sd collapses faster than the mean rises, then falls 0.2463 (10⁸) → 0.2413 (10⁹) as mean drift takes over, and must eventually decay to the heuristic ceiling 0.20257 as the mean drift dominates [MODEL/HEURISTIC]. Any proved c for MIN must be <0.202573 asymptotically if the heuristic limit holds; computation supports e.g. c=0.20 with large margin at all sampled scales, but proves nothing beyond the sampled N [VERIFIED-TO-BOUND / sampled].
- The dangerous direction is identified and small: ω_odd=1 / W-factor≈1 plus N≡2 mod small primes shifts the mean by only ~0.00047 at 10⁹ (sd 0.00066 vs random 0.00073; at 10⁶ the ω=1 sd was instead ~1.2× random); primorial/smooth highly-composite N are safe after W-normalisation. A proof of MIN cannot be obtained from these numerics; they quantify that the missing lemma (sup-deviation / one-sided bound) has factor-several margin in truth at 10⁹, consistent with minimum-theorem.md §5.

Sources: internal prior DYAS `liouville-limit-compute.md`, `liouville-limit-data.json`, `minimum-theorem.md`; this run's `objective-compute.json` / `objective-compute-rows.tsv`.
