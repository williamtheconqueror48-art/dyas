# Alternative routes to binary Goldbach: synthesis

**Internal research programme, DYAS, 13 December 2026. No public claim.
Goldbach is NOT proved here or anywhere in this programme.**
Seven routes investigated in parallel (`routes/01`–`07`), building on the
operator investigation (`operator-approach.md`). Every claim labelled
PROVED / EQUIVALENT-TO-KNOWN-OPEN / CIRCULAR / FALSE / MODEL /
VERIFIED-TO-BOUND. Sources cited in route files.

## 0. The one-paragraph verdict

Every route, worked to its end, arrives at one of two walls, which are
arguably one wall in two coats: **parity** (divisor/congruence data cannot
distinguish prime from semiprime) and the **average-to-pointwise gap**
(all proved technology controls L²/averaged quantities; Goldbach is a
uniform L∞ statement about every even N). No route supplies new
cancellation. Two routes are *proved ceilings* (sieve, transference at
fixed sum), one is a *structural shortfall* (circle method: zero spare
factors), one is *proved in a neighbouring universe whose engine does
not exist over Z* (function fields, and only for large q), one is
*prediction technology* (probabilistic), one is a *closing tool awaiting
a finite range that does not exist* (computation), and hybrids inherit
the wall of whichever parent they borrow from — with one genuinely
non-circular hybrid angle identified (§3). The breakthrough, when it
comes, is a parity-breaking lemma; §4 states exactly what it must look
like.

## 1. Ranked table: distance to proof

| Rank | Route | Best proved result | Sufficient statement | Label of sufficient statement | Barrier |
|---|---|---|---|---|---|
| 1 | Hybrids: Heath–Brown + δ-method + Motohashi/Kuznetsov spectral reciprocity on P(N) | Spectral decomposition PROVED for τ∗τ (Motohashi); HB identity exact | Bound dual spectral sums for Λ-pieces below main term, uniformly in N | EQUIVALENT at currently known strength; non-circular in principle (external spectrum) | Parity predicts same one-log deficit; no estimate at required strength exists |
| 2 | Sieve / parity (Chen) | Chen 1+2 PROVED; parity ceiling PROVED | R(N) ≥ c𝔖(N)N/log²N **and** one-sided L(N) ≤ (1−η)R(N), uniform in even N | EQUIVALENT-TO-OPEN (pointwise Liouville correlation, HLC-type) | Selberg parity; even Elliott–Halberstam ceiling is gap-6/Goldbach disjunction (Polymath8b), FALSE that EH⇒Goldbach |
| 3 | Circle method / minor arcs | Exceptional set E(X) ≪ X^0.72 (Pintz, ineffective); Zhao X^0.70 claimed preprint | Minor-arc integral o(X) uniformly, or one-sided Re ℰ_m(N) ≥ −(1−δ)𝔖(N)N | EQUIVALENT to pointwise HL / to Goldbach itself; size-only bound FALSE | Parseval: ∫_m|S|² ≍ X log(X/P) overshoots main term by log X; s−2 = 0 spare factors; no sup bound repairs it |
| 4 | Operator / spectral (prior report) | Exact identity G = D − P unconditional; T_N identity conditional on GRH | ‖T_N‖ = o(𝔖(N)) uniform, or quadratic form < c_φ𝔖(N) | EQUIVALENT; Hypothesis S CIRCULAR; unconditional FALSE | GRH load-bearing for construction; GRH alone leaves (log N)² gap |
| 5 | Transference / additive combinatorics | Almost-all + density Goldbach PROVED; ternary density > 5/8 ⇒ every large odd N | Uniform model lower bound inf_N m_X(N) ≥ c₀ plus sup_N |R_f(N) − m_X(N)| ≤ c₀/2 | EQUIVALENT; test-class form CIRCULAR; general implication FALSE (adversarial counterexample) | Forms (x, N−x) infinite Cauchy–Schwarz complexity (Green–Tao 2010); ℓ² known, ℓ¹ needed; dense model λ-blind |
| 6 | Function fields F_q[t] | Ternary all q (Effinger–Hayes); binary/twin large q (Sawin–Shusterman, Annals 2022) | Transfer Weil-bound cancellation to Z | FALSE as transfer; fixed small q pointwise binary itself OPEN | No Frobenius/cohomology of Spec Z; archimedean place not a curve point; no q→∞ parameter |
| 7 | Probabilistic / Cramér | Almost-all via second moment (proofs are circle-method); model predicts failure prob. exp(−cN/log²N) | Fourth moment Σ|R(N) − 𝔖(N)N|⁴ = o(X⁴) | EQUIVALENT-strength tail input; L² provably insufficient (one exception costs ~X²) | Model is prediction, not proof; Granville/Maier corrections show naive model false in detail |
| 8 | Computational / certificate | Verified 4×10¹⁸ (Oliveira e Silva et al.); DYAS 10⁹ independent | Analytic threshold N₀ ≤ 4×10¹⁸ + finite check | Threshold currently infinite: no pointwise theorem at any N₀; explicit Chen threshold ≈ 10^(6.9×10¹³) | Computation closes finite ranges; binary range is infinite until analysis moves |

## 2. Route verdicts in brief

**Sieve/parity (01).** Proved ceiling, not missing estimate. Exact
identity C₁^rough(N) = ½(R(N) − L(N)): Goldbach at right order follows
from a rough-complement lower bound plus one-sided Liouville bound
L(N) ≤ (1−η)R(N) uniformly. Computation run: unrestricted
Σ_p λ(N−p) tiny (Chowla-consistent), but on Chen's set L_W/W ≈
+0.13…+0.17 — a positive main term that kills the naive sufficient
condition. Maynard weights do not transfer: amplification needs
k→∞, binary is frozen at k=2, weights parity-blind.

**Circle/minor arcs (02).** Structural: triangle bound overshoots by
log X via Parseval, and sup bounds are themselves false at needed
strength (sup_m|S_X| ≫ X/P). Averaged exponents buy exceptional-set
improvements (E(X) ≪ X^{2θ−1+ε}); pointwise no θ suffices. FFT test
at X=2²⁰: actual minor-arc contribution mean 0.026N, max 0.62N vs
trivial bound 7.69X — phase cancellation factor 12–300 exists in
nature, unprovable pointwise today. Exceptional frontier: Pintz
X^0.72 proved (ineffective), Zhao X^0.70 claimed, conditional
X^{7/12} claims rest on unrefereed zero-free assertions — excluded.

**Transference (03).** Three independent obstructions: infinite
Cauchy–Schwarz complexity of (x, N−x) (Green–Tao explicitly exclude
binary), wrong quantifier (Parseval ⇒ almost-all; density > 1/2 sharp
for almost-all vs ternary > 5/8 for every N), and a proved adversarial
counterexample: weak indistinguishability with an exactly-zero fibre.
Dense model is λ-blind: ν(1±λ) share model and convolution.

**Function fields (04).** Headline correction: binary Goldbach over
F_q[t] is not proved outright. Ternary all q; binary large q vs
degree; Sawin–Shusterman fixed large q; fixed small q (F₂, F₃, F₅)
pointwise binary OPEN — the true analogue. Engine is Weil bounds /
geometric Burgess / level of distribution > 1/2, none of which exists
over Z. Value: calibrates sufficient inputs. Computation: F₃ strict
monic form has genuine small exceptions; F₅ none in range.

**Probabilistic (05).** Best prediction technology, hard ceiling.
DYAS data: mod-3 band ratio exactly 2.000 collapsing to 0.9991 after
𝔖 correction; Var(r) ≈ pred/4 — primes more regular than Poisson,
favourable-direction model defect. Second moment structurally cannot
exclude one exception; fourth-moment sufficient statement stated and
proved-in-note as implication, hypothesis open.

**Computational (06).** Closing tool, not opening one. Frontier
4×10¹⁸ current, no refereed extension; ~770 core-years; 10¹⁹ ≈ 480
modern core-years, scaling linear, logically inert. Helfgott's
architecture (explicit threshold + ladder + finite check) has no
binary analogue: nothing to peel, no threshold. Explicit zero-free
regions move log log N₀; meeting finite leg needs qualitative
breakthrough first.

**Hybrids (07).** Non-circularity test: a hybrid must supply a
distinguishing amplifier, consumable extra structure, or one-sided
inequality. Dispersion/BFI: level 4/7–3/5 feeds Chen exponents, parity
blocks prime–prime even under EH — FALSE as route. δ-method:
EQUIVALENT to minor arcs, earns keep only where Voronoi duals shorten,
which Λ lacks. Weight optimisation moves constants against (log N)²
gap — FALSE. Amplification fails three ways, one proved obstruction
(character amplifier breaks exact identity unless ≡1). Motohashi:
PROVED for τ∗τ, EQUIVALENT/CIRCULAR asserted for Λ∗Λ.

## 3. Most promising direction

**Heath–Brown decomposition + δ-method + spectral reciprocity
(Motohashi/Kuznetsov) applied to P(N)** — the Li–Liu one-sided
quantity — is the single most promising direction, for one reason: it
is the only identified angle whose output lands on an *external*
spectrum (Maass/Hecke eigenvalues λ_j(N), central L-values) rather
than renaming the minor arcs. A bound there would be genuinely new
cancellation, not a change of coordinates. Honest caveat, stated in
route 07 and repeated here: every currently known estimate at the
required strength is equivalent to minor-arc control, and parity
predicts the same one-log deficit will reappear. "Most promising"
means non-circular in principle, not close.

Runner-up as *programme* (not proof route): dispersion+sieve
improving Chen exponents and exceptional sets — proved-value
incremental work that sharpens the map.

## 4. What a breakthrough lemma looks like, stated exactly

Any one of the following, proved unconditionally, breaks the wall.
Each is currently EQUIVALENT-TO-KNOWN-OPEN; that is the point — a
proof must prove one of them by means that do not assume it.

**(BL1, parity-breaking / Liouville form).** There exist η > 0 and
N₀ such that for every even N ≥ N₀, with R(N), L(N) the rough-complement
counts of route 01 (z = N^{1/3}):
R(N) ≥ c 𝔖(N) N / log²N and L(N) ≤ (1 − η) R(N).
Then C₁^rough(N) = ½(R − L) > 0 gives a prime pair. The second
inequality is one-sided and weaker than Goldbach; nobody can prove
it pointwise. Averaged Chowla/Hardy–Littlewood–Chowla results are
the wrong quantifier.

**(BL2, minor-arc form).** Uniformly for even N ≥ N₀:
Re ℰ_m(N) ≥ −(1 − δ) 𝔖(N) N for some δ > 0,
where ℰ_m is the minor-arc integral in weighted normalisation.
One-sided; equivalent to Goldbach given major arcs, so a proof must
come from cancellation input not currently known (spectral reciprocity
of §3 is the candidate shape).

**(BL3, operator form).** Without GRH or spectral hypothesis:
⟨T_N v_N, v_N⟩ ≤ (1 − δ) c_φ 𝔖(N) uniformly for large even N,
with T_N constructed unconditionally. Currently construction itself
needs GRH; Hypothesis S is this bound renamed.

**(BL4, tail form).** Σ_{X<N≤2X} |R(N) − 𝔖(N)N|⁴ = o(X⁴).
Model predicts ~X³(log X)⁴, so this is weak as asymptotics and
still unprovable: L² is known and provably insufficient.

Common shape: **uniform, pointwise, one-sided, parity-sensitive**.
Anything averaged, two-sided-norm, or congruence-only is already
known to be insufficient. That sentence is the programme's main
deliverable.

## 5. Lean fragments (compiled, clean)

`research/lean/RouteFragments.lean` — core Lean 4.36, no Mathlib,
`lean RouteFragments.lean` exit 0, no sorry/admit/native_decide
(verified 13 Dec 2026), alongside prior `ToyOperator.lean` (also
re-verified clean). Three finite shadows:

1. **Parity toy**: profile-blindness theorem + witness 11 vs 121
   identical small-divisor profile — sieve statistic cannot separate
   prime from semiprime. Finite shadow of Selberg parity.
2. **Second-moment exceptional bound**: #{r_N = 0}·μ² ≤ Σ(r_N − μ)²
   proved by induction, plus corollary variance < μ² ⇒ no exceptions.
   Finite shadow of almost-all vs pointwise gap.
3. **Function-field small case**: every degree-2 polynomial over F₃
   is a sum of two irreducibles of degree ≤ 2, kernel `decide`.
   Finite shadow of proved large-q function-field Goldbach.

Route files identify further fragments (amplifier inequality,
Heath–Brown convolution identity, threshold-seam theorem
`goldbach_of_threshold`, Paley–Zygmund support bound) as proposed,
not compiled — labelled as such there.

## 6. Computational tests run in this programme

- Sieve route: Ω/primality sieve to 2×10⁶; L_W/W ≈ +0.13…+0.17 on
  Chen set kills naive condition; rough-set L/R ≈ −0.29.
- Circle route: FFT discrete arc split X=2²⁰; cancellation factor
  12–300 measured, unprovable pointwise.
- Probabilistic route: DYAS comet to 10⁹; 𝔖-corrected ratio mean
  0.9991, sd by decade 0.0238→0.0100→0.0040, Var(r) ≈ pred/4.
- Function-field route: brute force F₂/F₃/F₅; F₃ small exceptions
  explicit; twins over F₅ counts 5, 10, 25, 98.
All VERIFIED-TO-BOUND numerics; none is progress toward proof in the
logical sense, and each is labelled so in its route file.

## 7. Honest closing

We did not crack it, and this programme now shows, route by route with
sources, *why* cracking it requires a new idea rather than more force
along known lines: proved ceilings (sieve, transference), structural
shortfall (circle), missing engine (function fields), prediction
ceiling (probabilistic), infinite range (computation), circularity
(operator/hybrids) — all converging on parity plus the
average-to-pointwise gap. What DYAS now holds is the complete labelled
map, the exact form a breakthrough lemma must take (BL1–BL4), the one
non-circular hybrid angle, kernel-checked finite shadows of three
routes, and computational receipts at every wall. If an idea arrives —
Vansh's or the literature's — it can be tested against BL1–BL4
immediately: uniform? pointwise? one-sided? parity-sensitive? If not,
it is a known wall with new paint.
