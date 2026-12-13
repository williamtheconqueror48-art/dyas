# Separation attempt — synthesis

DYAS internal, 13 Dec 2026. Target: liminf L/W > limsup S/W, rough-complement
formulation (definitions in rough-complement.md; W-units, C₂=0.66016).
**Separation is NOT proved. Goldbach is not proved.** Every claim labelled.

## Verdict

Heuristic point (L/W, S/W) = (1.1178, 0.4576), margin C₂ [HEURISTIC].
Best provable today: liminf L/W ≥ 0, limsup S/W ≤ 4C₂ = 2.6406 [PROVED].
Stronger structural result of this attempt: **Type-I/sieve data at any level
θ ≤ 1 cannot prove separation at all** — parity-twist extremal sequence caps
A ≤ 2C₂ln2 = 0.9152 ≤ B [PROVED for method class]. Even Elliott–Halberstam
(θ→1) gives 0.9152 vs 1.3203, gap −0.4051W [CONDITIONAL arithmetic].
GRH gives θ=1/2, no gain [PROVED]. Separation requires pointwise
parity-sensitive input. It is OPEN, Goldbach-strength (implies G ≥ const·W).

## Lines

1. **Lower L** (separation-lower-upper.md): XV/W→3e^{−γ}C₂=1.1120 [PROVED];
   s=3θ, f(s)=0 s≤2, lower constant 2C₂ln(3θ−1)/θ, f>0 ⟺ θ>2/3.
   BV θ=1/2 only level quotable for this sequence (residue a=N grows);
   dispersion θ≤5/8 fixed-a/triply-factorable, inapplicable as stated and
   <2/3 anyway. Table θ: .5→0, .62→0, 2/3→0, .75→0.393, 1→0.915.
   Maynard–Tao k=1 parity-blind [FALSE applicability]. Provable liminf = 0.
2. **Upper S**: S≤L≤2.6406W [PROVED], 5.8× heuristic. Switching derived:
   3.151W at BV, always worse than S≤L same θ [PROVED]. Chen/Wu/Lichtman
   double-sieve constants bound G (2.582W, 2.238W unordered), not S.
   No published B<1.118. Provable limsup = 2.6406.
3. **Intermediate α** (separation-alpha-conditional.md): identity
   L_α=G+S₂+S₃ α∈[1/4,1/3] [PROVED]; heuristics S₂/W=C₂ln((1−α)/α),
   L_α/W 1.4826→1.1178, margin C₂ α-independent, ratio worsens.
   Provable gap −2.6406W every α at θ=1/2 (f=0, F·XV/W=4C₂ α-independent).
   Chen-weight optimisation: optimum c=0, α=1/3, model gap −0.9152W;
   balanced semiprimes escape penalty. **No α separates** [MODEL/PROVED bounds].
4. **Averaged** (separation-averaged-compute.md): mean values
   ΣG~x²/4log²x, ΣS~ln2·x²/4log²x, ΣL~(1+ln2)x²/4log²x [PROVED];
   almost-all weighted asymptotic, exceptions O(x/log^A x) [PROVED lit.];
   E(x)<x^0.72 Pintz [PROVED]; almost-all unweighted separation
   [DERIVABLE, unwritten]. Averaged separation holds; quantifier wrong.
5. **Conditional**: minimal sufficient = EH + parity-breaking upper κ<2,
   or κ<κ_max(θ) (0.859@.75 … 1.869@.95), or lower >2C₂ln2 by any ε with
   parity-optimal upper. Parity-optimal upper 0.9152 needs θ>1 [infeasible,
   exact tie θ=1]. No θ-only hypothesis suffices [PROVED ceiling].
6. **Compute** [VERIFIED-TO-BOUND sampled]: windows to 10⁸, top
   G/W mean 0.7418 min 0.7381@99,970,016, L/W 1.2255, S/W 0.4837,
   max S/L 0.3973; finite-N prediction matches ≤0.1%; still +12.4% above
   limit at 10⁸ (1/log drift). α variants match Buchstab heuristics.
7. **Lean** [PROVED kernel-checked, parent re-verified exit 0, standard
   axioms only]: AlphaIdentity.lean — general RoughFac classification
   Ω≤k, α=1/4 identity L=G+S₂+S₃, weighted decomposition, Chen weight
   G+S₂/2, Liouville S₂−G−S₃, α=1/3: 2G=R−𝔏, finite BL1 implication.

## BL1 — named breakthrough lemma (Liouville decomposition)

Notation clash flagged: R(N):=rough count (=L in rough-complement.md);
𝔏(N):=Σ_{rough complements} λ(N−p) (=L in alternatives route 01).
R=G+S, 𝔏=S−G, 2G=R−𝔏 [PROVED, Lean]. Heuristic R/W→1.1178,
𝔏/W→−0.2026, 𝔏/R→−0.1812, G/R→0.5906 [HEURISTIC]; 𝔏=o(R) FALSE.
BL1: (i) R ≥ c·𝔖(N)N/log²N (𝔖N/log²N=2C₂W; heuristic c=0.847 unordered)
and (ii) 𝔏 ≤ (1−η)R, c,η>0, all large even N.
- (i) OPEN, level-blocked: provable c=0 (s=1.5,f=0); EH gives c=ln2=0.693
  = parity ceiling [CONDITIONAL]. Weaker than Goldbach, not parity-breaking
  below 0.9152W.
- (ii) OPEN, parity-blocked core: ⟺ G≥ηR/2 [PROVED algebra]; any η>0
  parity-breaking (twist 𝔏/R=+1); no Type-I proof at any θ≤1.
- **BL1 pair ⟺ quantitative Goldbach G≥c_G·W** [PROVED modulo R upper
  bound, explicit constants]. Factorisation, not weaker stepping stone.
  Strictly weaker than separation A>B.
- Compute: all even ≤10⁷ max 𝔏/R=−0.1872 (N≥10⁶); sampled 10⁸ 𝔏/R≈−0.208,
  G/R≈0.604 [VERIFIED-TO-BOUND]. Detail: separation-liouville-bl1.md.

## Minimal new lemma that closes separation

Any ONE of, pointwise in N: (a) lower L/W ≥ A with A>0.9152 (beats parity
ceiling — parity-sensitive by necessity); (b) upper S/W ≤ B with B<0.9152
combined with EH-level lower, or B<1.1178 with lower-at-truth;
(c) BL1(ii) 𝔏≤(1−η)R plus BL1(i) any c>0. Each is Goldbach-strength.
Ranked attack lines: 1) BL1(ii) Liouville correlation (exact core);
2) dispersion/Type-II for balanced semiprimes upper bound κ<2;
3) level θ>2/3 for growing residue a=N (necessary not sufficient);
4) α/weight engineering — exhausted, optimum α=1/3 c=0 [MODEL];
5) averaged — proved, wrong quantifier.

## Files
separation-lower-upper.md · separation-alpha-conditional.md ·
separation-averaged-compute.md · separation-liouville-bl1.md ·
lean/AlphaIdentity.lean · separation_compute.py · liouville_compute.py ·
separation-data.json · separation-liouville-data.json
