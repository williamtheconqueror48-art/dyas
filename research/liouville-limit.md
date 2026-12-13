# The Liouville-limit formula — all engines

Commissioned by Vansh, 13 December 2026. Internal research report.
Formula (notebook): lim_{even N→∞} ℒ(N)/W(N) = C₂(ln 2 − 1) ≈ −0.202573,
ℒ(N)=Σ_{p≤N/2 prime} ρ_N(N−p)(−1)^{Ω(N−p)}, ρ_N rough at z=N^{1/3},
W(N)=N/log²N·∏_{odd ℓ|N}(ℓ−1)/(ℓ−2). Identities: ℒ=S−G, R=G+S, 2G=R−ℒ.

## Verdict
Formula is HEURISTIC pointwise, PROVED on average/almost-all, OPEN pointwise.
Goldbach, separation, and ℒ≤(1−η)R uniform are NOT proved. Success criterion
(genuinely new unconditional pointwise cancellation) NOT achieved. Best provable
pointwise: |ℒ|≤2.6406W, sign unknown. Every claim in engine files labelled.

## 1. Heuristic [HEURISTIC]
Same singular series for G and S (local factors identical); ln2=∫_{1/3}^{1/2}
du/(u(1−u)) from small-factor window; ln2<1 is source of negative sign.
Drift: ℒ/W=−0.20257−0.70900/logN, ℒ/R=−0.18123−0.32112/logN, from below.
Detail: liouville-limit-heuristic-averaged.md.

## 2. Averaged [PROVED]
Σ_{even N≤x}ℒ(N)~(ln2−1)x²/(4log²x); almost-all weighted variance bounds;
exceptional set E(x)<x^0.72 (Pintz). Wrong quantifier for pointwise.

## 3. Obstruction [PROVED implications]
(F)⇒G/W≥C₂(1−ln2)−o(1)=0.2026−o(1) quantitative Goldbach (G≥−ℒ).
(F) weaker than full HL package, incomparable with separation from identities.
Parity twist: Type-I data any θ≤1 compatible ℒ/W∈[−1.3203,0.9152].
GRH/EH: EH 0.9152 vs 1.3203 unseparated; no θ-only hypothesis suffices.
Chowla incomparable (reflection/growing N/every N/nonzero main term).

## 4. Spectral [OPEN missing estimate]
HB(k=3)+δ-method+Voronoi+Kuznetsov schematic spectral sum; MISS-SPEC:
spectral sum =o(N/logN) in Λ-normalisation (o(W) unweighted) uniform even N,
phases intact — OPEN, equivalent at known strength to minor-arc/BL1(ii).
μ-truncation parity re-entry: ℳ_j(z₀) short polynomial, no pointwise control,
not Hecke eigenvalues. Amplifier obstruction. Non-circular in principle only.

## 5. Sieve bands [PROVED bounds]
Terminal bands sign-constant; switching ratio 4/(1−α) BV, 2/(1−α) EH, never
asymptotic. Buchstab signed mass concentrates α∈(1/4,1/3]: −0.17048W of
−0.20257W, cancellation factor 2.14; α=1/4 exact threshold (Ω(cofactor)≤2,
modulus exponent (1+2α)/3>1/2 beyond BV). No fixed-width band pointwise
asymptotic today.

## 6. Compute [VERIFIED-TO-BOUND]
All even N≤10⁷, sampled 10⁸, 10⁹. ℒ/W means: −0.26864 [9·10⁶,10⁷],
−0.25579 sampled 10⁸, −0.24546 sampled 10⁹ (sd 0.00064), still 21% from limit;
S/W flat ≈0.486 vs limit 0.45759. Fits: limit consistent ~0.01 via
predicted-slope route, not precisely pinned; free intercepts scatter ±0.03–0.05.
ℒ≥0 only 10 even N≤10⁷, largest 632. W-normalisation kills divisor classes
to ~10⁻⁵. Detail: liouville-limit-compute.md.

## 7. Lean [PROVED conditional]
lean/LiouvilleLimit.lean 1000 lines core Lean 4.36 clean, standard axioms:
ℒ=S−G, R=G+S, 2G=R−ℒ, conditional_bound, goldbach_of_BL1 (pair existence),
ε-limit tendsto_G_div_W, eventually_G_ge_of_tendsto. Inputs are hypotheses.

## 8. Addendum: transformations audit
C_N(F)=M_N(F)+E_N(F), M_N(F)=2C₂(ln2−1)W(N)∫F [HEURISTIC constant];
needed E_N(F)=o(W) uniform [OPEN]; one fixed F carries quantitative-Goldbach
strength; smoothing circumvents nothing. Exact identities preserve difficulty;
approximations lose parity; illegal moves marked FALSE (μ as Hecke,
ℳ_j≈L(1/2)^{-1} pointwise, Motohashi on C_N(F), amplifier). Seven chains'
stopping points itemised: liouville-limit-transformations.md.
Normalisation note: Λ-weighted main term (ln2−1)𝔖(N)N/logN·∫F, needed error
o(N/logN); o(N) is one logarithm too weak (corrects obstruction §3.6 scaling).

## Minimal missing lemma / ranked engines
Any one: ℒ≤−cW uniform; ℒ≤(1−η)R + R≥cW; MISS-SPEC o(N/logN) uniform;
Buchstab band α∈(1/4,1/3] asymptotic. Each Goldbach-strength, uniform,
pointwise, one-sided, parity-sensitive. Ranked: spectral (non-circular in
principle), sieve band α>1/4, averaged (proved, wrong quantifier), compute/Lean
(apparatus). No engine produced new unconditional cancellation.

Engine files: liouville-limit-{heuristic-averaged,obstruction-spectral,sieve,
compute,transformations}.md; lean/LiouvilleLimit.lean.
