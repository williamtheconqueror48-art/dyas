# DYAS — Parity-sensitive arithmetic duality

Commissioned by Vansh, 13 Dec 2026. Fourth-moment route exhausted, not
repeated. **MIN is NOT proved. Separation is NOT proved. Goldbach is NOT
proved.** No Goldbach, MIN, pointwise Chowla, GRH, or Elliott–Halberstam
assumed anywhere. Detail files: `parity-duality-dualisation.md`,
`parity-duality-transformations.md`, `parity-duality-audit.md`;
Lean: `lean/ParityDuality.lean`.

Target (MIN): ∃c>0, N₀: ∀ even N≥N₀, 𝓛(N) ≤ −c·W(N), where
𝓛(N)=Σ_{p≤N/2 prime} ρ_N(N−p)λ(N−p), z=⌊N^{1/3}⌋,
ρ_N(m)=1 iff no prime ℓ≤z divides m, λ(m)=(−1)^Ω(m),
W(N)=N/log²N·∏_{odd ℓ|N}(ℓ−1)/(ℓ−2). Known: 𝓛=S−G [PROVED],
𝓛/W→C₂(ln2−1)=−0.20257 [HEURISTIC], |𝓛|≤2.6406W sign unknown [PROVED].

## 1. Exact dual arithmetic formula [PROVED]

ρ_N(m)=Σ_{d|m, P⁺(d)≤z} μ(d), λ(m)=Σ_{a²b=m} μ(b) (unique contributing
decomposition: b = squarefree kernel of m). Hence exactly, m=N−p:

𝓛(N) = Σ_{a,b,d} μ(b)μ(d)·1[d∣a²b, P⁺(d)≤z, N−a²b prime, N/2≤a²b≤N−2],

a≤√(N−2), b,d≤N−2 squarefree. Numerically verified: triple and summed
forms agree with S−G for all even 8≤N≤300; three further exact duals
(Möbius-square, sieve-inclusion, discrete Fourier) agree for all 999 even
N≤2000, 0 mismatches [VERIFIED-TO-BOUND]. Bonus: on rough complements
μ=λ except prime squares, so 𝓛=Σ_p ρ_N(N−p)μ(N−p)+O(√N) [PROVED].

**Gcd collapse [PROVED].** d₁=gcd(d,b), d=d₁d₂, b=d₁b′ ⇒ d₁,d₂,b′ pairwise
coprime, d₂∣a, μ(b)μ(d)=μ(b′)μ(d₂): the common smooth part d₁ becomes
unsigned. Summing d₂ exactly concentrates the entire parity sign in μ(b′):

𝓛 = Σ_{a,d₁,b′} μ(b′)·1[d₁ z-smooth squarefree, (d₁,b′)=1,
a²d₁b′∈[N/2,N−2], N−a²d₁b′ prime, P_z(a)⊆P(d₁b′)].

Grouping by m or d₁b′ recovers ρλ identically (local factor 1+x−x=1):
rearrangement alone creates no cancellation [PROVED]. Θ(N) triple terms
vs Θ(W) signed total: cancellation ratio Θ(log²N) [HEURISTIC]; triangle
inequality useless.

## 2. Best parity-preserving transformation discovered

Smoothing + von Mangoldt prime detection (prime powers exact, correction
O(N^{1/2}log N)) + Heath–Brown identity (Type I/II/III at fixed N) +
δ-method fixed-sum detection + Voronoi in divisor variables + Kuznetsov
trace formula, μ(b)μ(d) signs intact through every exact identity
[DERIVABLE chain, each step exact]. No Motohashi identity for λ: μ is not
a Hecke eigenvalue sequence; truncated-μ coefficient A_j is a truncated
inverse L-value, not controllable pointwise [PROVED identification].
Signed bilinear form (Friedlander–Iwaniec axiom (B) / Harman Type-II) is
the correct parity-breaking shape; its input at fixed N is the missing
estimate itself [OPEN / EQUIVALENT-TO-MIN].

## 3. Resulting signed bilinear / spectral expression

Spectral: 𝓛 = M + E_spec(N), M=−C₂(1−ln2)W [HEURISTIC main term;
PROVED averaged], E_spec a signed spectral sum over automorphic forms
with truncated-μ coefficients, phases intact until estimation.
Bilinear: sign isolated in μ(b′) against shifted prime N−a²d₁b′,
unsigned smooth d₁, quadratic a; balanced range d₁~N^α, α∈[1/3,2/3],
pointwise in N [OPEN].

## 4. Exact remaining error term

E(N) := 𝓛(N) + C₂(1−ln2)W(N). MIN ⟺ limsup E/W ≤ C₂(1−ln2)−c
= 0.20257−c, one-sided, uniform in even N [PROVED equivalence].
E=o(W) is strictly stronger than needed. Decomposition 𝓛=M+E with
one-sided E bound is EQUIVALENT-TO-MIN, not a weakening [PROVED].
Main term derivation: G,S share singular series
𝔖(N)=2C₂∏_{ℓ|N}(ℓ−1)/(ℓ−2) (local counts PROVED, assembly HEURISTIC);
G→C₂W, S→C₂ln2·W, ln2=∫_{1/3}^{1/2}du/(u(1−u)), ln2<1 is the entire
source of the negative sign; Buchstab ω(3)=(1+ln2)/3 cross-checks.

## 5. Strongest unconditional bound

limsup E/W ≤ 2.8432 (from |𝓛|≤2.6406W), sign unknown [PROVED].
Conditional Elliott–Halberstam: 1.5229 [CONDITIONAL]. Type-I twist
ceiling: 𝓛/W=+0.9152 compatible with all Type-I data at any level
θ≤1 [PROVED for abstract class; literal twist HEURISTIC].
Spectral piece scalings N^{5/6}, N^{7/6}, N^{3/2} vs needed N/log N.

## 6. Quantitative gap to MIN

Factor 14.04 in E/W (2.8432 vs 0.20257−c). Power gaps N^{1/6} (HB j=2)
to N^{1/2} (worst piece, every k), times log N. Mollifier/family ratio
1 vs 1/4 needed. Bilinear Kloosterman saving N^{1/20} available vs
N^{1/6}–N^{1/2} needed. Twist-to-heuristic distance 1.1178W.
Sign-loss locations quantified (13 tabulated): triangle |𝓛|≤R ×13.04
provable vs margin; switching ×6.89 BV; Cauchy/Parseval √log N;
spectral large sieve squares μ signs away; amplifier net loss.

## 7. Non-circularity

Dualisation proposition [PROVED]: exact D=𝓛 ⇒ dual bound ⟺ MIN; any
proof using only countermodel-satisfied inputs (Type-I congruences,
averaged estimates, GRH/EH levels) proves MIN inside the parity twist
countermodel where 𝓛′/W=+0.9152 and MIN is false. Therefore a successful
proof must use a parity-sensitive input false in the twist; exact
rearrangement supplies none. Seven non-circularity criteria, headlined
by the twist test; five named strength-smuggling moves marked CIRCULAR
if unlabelled (truncated-μ ≈ L(1/2)^{−1} pointwise; FI(B) unlabelled;
MISS-SPEC/minor-arc quoted as known; sup deviation from computed
windows; M treated as proved with E=o(W)). 24-route audit table in
`parity-duality-audit.md`: every route proved-wrong-quantifier,
PROVED-incapable, CONDITIONAL on stronger open input, CIRCULAR if
unlabelled, or EQUIVALENT-TO-MIN with estimate OPEN.

## 8. Lean deliverables

`lean/ParityDuality.lean`, 496 lines, core Lean 4.36, no Mathlib,
compiles exit 0, no sorry/admit/native_decide, axioms only
propext/Classical.choice/Quot.sound. μ/λ defined computably via
trial-division factor lists. Finite decide checks: both expansions
m≤36, divisor-sum/square identity, μ=λμ², coprime multiplicativity,
full dual (triple + summed) at N=30, #eval agreement N=30/50/100.
General [PROVED]: conditional dual identity from pointwise expansions
(distributivity + Fubini + collapsing Σ_m[m=a²b]), gcd_decomp,
sign_collapse, dual-error ⇒ MIN ⇒ G≥cW>0 algebraic core with analytic
estimate as explicit hypothesis (theorem goal, never asserted).
Honest limits: expansions and coverage step finite-checked/text-proved,
not formalised in general; p-sum/m-sum bijection checked at N=30 only.
Dependency graph: expansions → dual identity → gcd collapse → sign
isolation; analytic estimate (hypothesis) → MIN → quantitative Goldbach.

## Verdict

No new unconditional cancellation mechanism found. Exact dualisation
isolates the parity sign in a single μ(b′) factor — variable separation,
genuinely useful bookkeeping — and signs survive every exact
transformation (δ, Poisson, Voronoi, Kloosterman, Kuznetsov). Sign
information is lost precisely at estimation: triangle, Cauchy–Schwarz,
and spectral-large-sieve L² steps square the Möbius signs away, because
μ/λ coefficients are not Hecke eigenvalues and no Motohashi reciprocity
exists for them. Success criterion not met; obstruction identified
exactly rather than manufactured around. Live non-circular gaps:
spectral factor 14.04, FI axiom (B) for this sequence, μ₄ full power
x^{1+η} (exhausted route, not repeated).
