# DYAS Directive 16 — parallel routes: one-sided μ₄⁺, FI(B) calibration, U³ experiment, Lean front door

Internal, 14 Dec 2026. Fragments:
`directive16-A-mu4-fi.md`, `directive16-B-u3.md` (+ script/data),
`directive16-C-lean.md`, Lean `DyasResearch/FrontDoor.lean`.
**MIN, μ₄⁺=o(1/M), FI(B) for the Goldbach sequence, separation and
Goldbach remain OPEN / NOT proved. No manufactured theorem.**

## Verdicts

| route | verdict |
|---|---|
| 2. One-sided fourth moment μ₄⁺(f₀)=o(1/M) | **OPEN**; implication to MIN PROVED, weakest sufficient centring, strictly stronger than MIN; majorant/Fejér push **restates, does not improve** (sharp majorant ≡ MIN-with-margin; Fejér/Jackson/polynomial forms FALSIFIED at required scale) |
| 3. Friedlander–Iwaniec axiom (B), prime-complement sequence | **OPEN**, calibration only; proved only thin polynomial; literal FI conclusion alone does **not** give MIN [PROVED accounting]; rough-complement form HEURISTICALLY FALSE |
| New. U³ statistic on rough complements | **CLOSED at tested scale** — parity-blind, blind branch of pre-stated decision rule on both endpoints [COMPUTED]; U³-dual/U⁴ variants OPEN, burden on revival |
| Lean canonical front door | **DONE** — single `Estimate : Prop`, kernel chain Estimate→MIN→QG→GoldbachEventual, five forms, twist/LP no-go; clean build 58 jobs, standard axioms only |

Gate applied throughout (parity-duality-audit:357-392): every route
names the input false for the countermodel G′=0, S′=0.9152W. Routes 2
and 3 pass the gate as *statements* (twist-false) and fail as *proofs*
(the twist-false input is exactly the unproved estimate). U³ fails
the gate in substance: its separating part is reproduced by random
parity relabelling.

## Route 2 — one-sided fourth moment

f=ℒ/W, f₀=C₂(ln2−1)=−0.2025725. μ₄⁺(f₀)=o(1/M) ⇒ MIN for any
c<0.2025725 with no mean input [PROVED], weakest sufficient centring,
sharp o(1/M) threshold, and strictly stronger than MIN [PROVED].
Two-sided μ₄ about f₀ is HEURISTICALLY FALSE by drift
f̄_I−f₀∼−0.709/log x plus Jensen; no two-sided argument is used.

Centred expansion with signs retained: even blocks ρ≥0, odd blocks
ρλ. Distinct quadruple term ∏[ρλ](m+h_i) requires relative o(1/X)
cancellation at W⁴ level; 2+1+1 requires relative o(1/log²x)
[PROVED scale/equivalence, OPEN estimate]. Absolute values destroy
928× (distinct) and 30× (2+1+1) [HEURISTIC quantification] and are
avoided throughout.

Majorant push, exact kernels derived, verdict **restates**:
one-sided quartic Φ₊=((t−f₀)₊/δ)⁴ is already the optimal majorant and
is Route 2 itself. Sharp majorants are equivalent to MIN with margin
[PROVED lemma]. Fixed-degree polynomial majorants FALSIFIED by drift
model (𝔼P(f)∼a(log x)^{−2j}≫1/x). Sign-definite quartic about f₀ is
drift-false; about f̄_I it is centring (A) with the same correlations.
Fejér kernel tail K_D(u)≤L/(2Du²) forces degree D≫x [FALSIFIED];
Jackson forces D≫x^{1/3} [FALSIFIED]; Beurling–Selberg is optimal in
L¹, the wrong norm, τ≫√x. Chebyshev majorant exists at
D≍(log x)² but is REDUCED to MIN-with-margin with exp(O(D))
coefficients and (log x)²-point correlations. Shift-kernel in N
FALSIFIED by spike dilution. Kernel positivity in the dual variable
is not sign control of ρλ correlations.

Gate: on the twist f′≡+0.9152, μ₄⁺≈1.56 and every majorant sum is
≥M. The statement is twist-false; a proof needs exactly the signed
quadruple prime–Liouville correlations. Non-circular target, empty
proof. Exact obstruction: relative o(1/X) centred quadruple
correlations, signs intact, uniform dyadic one-sided.

## Route 3 — FI axiom (B) calibration

Literature: (R)+(B)⇒prime asymptotic [PROVED lit.]; (B) proved only
for thin polynomial sequences (a²+b⁴ via ℤ[i], characters, spectral;
kin REPORTED). Selberg (1+λ)/2 satisfies (R) and fails (B)
[PROVED lit.] — the parity content is entirely in (B).

Prime-complement calibration a_m=1_{N−m prime}: A(N)∼N/(2 log N),
g(ℓ)=1/(ℓ−1) for ℓ∤N, H≈2C₂s(N) [DERIVABLE/HEURISTIC]. (R) at
Bombieri–Vinogradov level D=N^{1/2}/(log N)^B is DERIVABLE, at the
price of (B) range down to N₀>N^{1/4−η} [CONDITIONAL adaptation].
Verbatim (R) at D>N^{2/3} is OPEN / HEURISTICALLY FALSE:
primes-in-AP fluctuation ≍N^{5/6}/log^{3/2}N≫A(log N)^{−C}, with no
lattice-count determinism as for a²+b⁴. (B) itself is OPEN:
μ(mn)-cancellation against 1_{N−mn prime} at fixed N, absolute over
m — heuristically true with power saving, no algebraic structure to
prove it.

Calibration correction: the literal FI conclusion G∼C₂W alone does
not give MIN, since provable S≤2.6406W and switching bounds
3.1507W/1.5753W all exceed 0.6602W [PROVED accounting]. Prior
shorthand holds only for (B)-strength input in all Buchstab bands
evaluating ℒ directly [CONDITIONAL], stronger than MIN.

Rough calibration a_m=ρ_N(m)1_{N−m prime} is HEURISTICALLY FALSE:
μ-orthogonality fails by ratio f₀/κ=−0.181; at m,n≍√N, μ(mn)=+1 on
semiprime support, inner sum nonnegative, total ratio ≍1/log N
against required (log N)^{−C}; (R) degenerates with A_d=0 for
1<d≤z_N [PROVED identification].

Gate: (B) is exactly twist-false (G′=0, S′=0.9152W) and exactly
unproved here; unlabelled use is CIRCULAR. Exact obstruction:
fixed-N Σ_m|Σ_{n∼N₀}γ(n)μ(mn)1_{N−mn prime}|≪N(log N)^{−C−1} in
all bands.

## New angle — U³ experiment: closed at tested scale

Definitions. I=[N/2,N−2]⊂ℤ_{2N}, z=⌊N^{1/3}⌋, P=ρ(1−λ)/2 prime
indicator, twist Q=αT with T=ρ(1+λ)/2 rough semiprime and α mass-
matched; gate γT mass-matched to R=ρ (unscaled 2T is G′=0,
S′=2S→0.9152W). Primary statistic degeneracy-pruned cube correlation
C₃* (pruning essential: Mδ_P⁴≈0.06 at N=131072), endpoint
ρ₃=(U₃*(P)−U₃*(Q))/U₃*(P); secondary Goldbach supports
{m prime, N−m prime} vs scaled {m rough semiprime, N−m prime}.
Decision rule stated before results: distinguishes if |ρ₃|≥5%
sustained, >5 null sd, Goldbach ≥5%; blind if ≤2% within 3 null sd
on both.

Results [COMPUTED, exact numerators, script seed 20261214,
brute-force self-test N=128]: interval ρ₃ = +2.07%, +0.17%, +0.42%,
+0.34%, −0.12% at N=8192–131072, sign-changing; (log N)ΔU₃* =
+0.0025, −0.0009 at the two largest scales against (log N)U₃*(P)≈0.74
— separation o(1/log N), not Θ(1/log N). Goldbach ρ₃^G = −1.04%,
+0.12%, +0.92%, −0.38%, −0.41% at N=65536–1048576. Null parity-label
shuffle sd 0.90–0.91% interval, 1.79% Goldbach; observed 0.4–0.5 sd
from null mean. Full U³ separates (−11.18%, −5.73%) but null
reproduces it (−11.31%±0.67%, −6.35%±0.73%): sparsity artefact
certifying support size, not primality, failing the gate in
substance. Controls: Type-I divisor sums exactly identical for
1<d≤z [PROVED]; pruned U² difference ≤0.15%; residue RMS matched;
cube of f_λ=T−P accounted for by mean-sign bias inside sign-shuffle
null — the cube sees how many of each parity, not where they sit.

Why [HEURISTIC + PROVED local algebra]: cube local factors
β_ℓ=1+O(ℓ^{−3}) (rank-2 signed count a₂=28 kills ℓ^{−2}
coefficient), ∏_{ℓ≤1000}β_ℓ=54.144, tail ∏_{ℓ>z}β_ℓ=1.00052 at
z=50. For ℓ≤z prime and twist share the identical local condition,
so F₃*(P)/F₃*(Q)→1 is predicted; U² is blinder still,
β_ℓ^{(2)}=1 exactly. U³ norm re-derives sieve local data in cube
form. Not ruled out [OPEN]: U³-dual correlation against a specified
nilsequence (must pass gate alone), U⁴, restricted-difference
cubes, differently weighted sequences. Five scales do not prove
relative o(1) asymptotics; burden on any revival to beat the null.

## Lean canonical front door

`DyasResearch/FrontDoor.lean`, 859 lines, 45 theorems, 19
defs/abbrevs, namespace DyasFrontDoor, reusing LiouvilleLimit,
MinimumTheorem, ParityDuality, Statements, FourthMoment,
RouteFragments. Single hypothesis
`Estimate L main E W κ c := 0<c ∧ c<κ ∧ L=main+E ∧
MainTermBound main W κ ∧ ErrorEstimate E W (κ−c)`, proxy κ=0.20257.
Kernel chain estimate_implies_min → min_implies_qg →
qg_implies_goldbachEventual; headline
concrete_estimate_implies_goldbach. Exact identities ℒ=S−G, R=G+S,
2G=R−ℒ concrete and abstract; BL1→QG-only and limit→MIN
consolidated. MIN, Estimate and Goldbach asserted nowhere.

Five forms (objective-attempt:232-239) all sufficient for MIN
(five_forms_sufficient); equivalence only where true: (i)
tautological; (ii) equivalent modulo two-sided main-term ID with
margin-shrink proved; (iii) μ₄ window sufficiency, no converse;
(iv) FI band interface repackaging only, FI(B) not formalised; (v)
MIN⟺Form5 modulo c′W≤R≤KW, η=1+c/K>1.

Twist/LP no-go: MIN and Estimate error bound false at twist
+0.9152W (error 1.11777W>(κ−c)W); profile blindness 11 vs 121; LP
domination finite form with excess identity, sufficiency, equality
iff, necessity countermodels per coefficient; analytic LP duality
(2.6406W optimum) MODEL/text-only. Constants 0.20257/0.9152/2.6406
exact rational proxies, HEURISTIC/MODEL/literature, not asserted.
Finite shadow VERIFIED-TO-BOUND by decide: (R,G,S,ℒ)=(8,6,2,−4) at
N=100, (4,3,1,−2) at N=30; 10⁹ sampling text-only.

Build: lake clean && lake build exit 0, 58 jobs, no errors or
warnings; 445 axiom lines all subsets of [propext, Classical.choice,
Quot.sound], no sorryAx, no sorry/admit/native_decide/axiom.
Library 737 theorems / 335 defs / 25 content modules by stated grep
method (3-theorem drift vs Directive-14 count flagged). Gaps: no
analytic estimate formalised (spectral E, main-term ID, μ₄+mean+
covering, FI(B), R≍W, Type-I ceiling/literal twist, LP duality all
hypothesis/text-only); GoldbachEventual is eventual, not full; z/W
caller-supplied, true W(N) not formalised; not pushed or deployed,
site counts untouched — parent decision.

## Bottom line

Route 2 remains live as a statement and empty as a proof; the
Fejér/sign-definite kernel idea restates it rather than improving
it. Route 3 remains calibration of required input strength, with
the correction that literal FI conclusion alone does not yield MIN.
U³ norm statistic is closed at tested scale: another blind
statistic, re-deriving local sieve data in cube form. The Lean
front door is built: one Estimate hypothesis drops into a checked
chain to Goldbach. Everything else on the dead list stays dead.
Breakthrough shape unchanged (BL1–BL4): uniform, pointwise,
one-sided, parity-sensitive, and it must break the twist test.
