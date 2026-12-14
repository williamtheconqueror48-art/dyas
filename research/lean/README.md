# DYAS research Lean library

Consolidated Lean archive for the DYAS Goldbach research reports
(`../*.md`, `../routes/*.md`). Core Lean 4.36.0 only, no Mathlib.
**Goldbach, MIN and separation are NOT proved.** Every open analytic
estimate appears only as an explicit hypothesis / statement definition
(`DyasResearch/Statements.lean`, `DyasResearch/MobiusBilinear.lean`),
never asserted. No `sorry` / `admit` / `native_decide` in code
(the words occur only in comments stating this).

## Build

```sh
cd research/lean
export PATH="$HOME/.elan/bin:$PATH"
lake build        # builds DyasResearch root: all modules + Index + Audit
```

`DyasResearch/Index.lean` `#check`s every headline declaration (the
report → declaration map is `INDEX.md` in this directory, all reports (Directives 04–16 included) + site claims);
`DyasResearch/Audit.lean` `#print axioms` on headline theorems of
every module — standard axioms only (`propext`, `Classical.choice`,
`Quot.sound`, or subsets).

## Modules

| Module | Content | Report(s) |
|---|---|---|
| `RoughComplement` | R = G + S, rough prime-or-semiprime classification | rough-complement, separation-* |
| `AlphaIdentity` | α=1/4 identity R = G+S₂+S₃, weighted/Chen/Liouville forms, 2G = R − 𝔏 | separation-alpha-conditional, BL1 |
| `LiouvilleLimit` | 𝔏 = S − G, 2G = R − 𝔏, BL1 ⇒ Goldbach pair, ε-limit version | liouville-limit*, separation-liouville-bl1 |
| `MinimumTheorem` | MIN ⇒ quantitative Goldbach, η>1 equivalence, frontier A−2B | minimum-theorem |
| `ToyOperator` | finite toy operator: C self-adjoint, odd projection, 𝒢 = 𝒟 − 𝒫 form, Cauchy–Schwarz | operator-approach |
| `RouteFragments` | parity-profile blindness, exceptional bound, F₃ Goldbach analogue | routes/01, 04, alternatives |
| `ObjectiveAttempt` | ordered/full-symmetry identity, band split, window moment, Fubini | objective-attempt, objective-lean-impossibility |
| `FourthMoment` | Markov/window moment-to-pointwise implication | fourth-moment, objective-variation-band |
| `FourthMomentExhausted` | centred expansions, 15-pattern quadruple sum, hypothesis ⇒ MIN/quantitative | fourth-moment-exhausted* |
| `ParityDuality` | μ/λ expansions (finite checks + hypothesis form), exact dualisation, gcd sign collapse | parity-duality* |
| `Statements` | statement/interface layer: MIN, separation, BL1, operator/Hypothesis S, route estimates, Liouville limit, averaged≠pointwise | all reports |
| `MobiusBilinear` | generic bilinear interface (insufficient: no α/a=1/dyadic) + exact §9 interface: `alphaCoeff`, a=1 `bilinearBlock`, `BilinearMainBound`/`BilinearTailEstimate` hypotheses, `min_of_bilinear_main_tail`, `quantitative_of_bilinear` | mobius-bilinear |
| `BilinearClosure` | gcd claim false, diagonal, decomposition, tail/square, conditional chain | bilinear-closure, directive04 |
| `PosTheorem` | POS decomposition interface, BIL-MAIN/MIN conditional | directive05-pos |
| `Us2Interface` | US2 expansion interface (literal form later falsified), principal lemma implication | directive06/07 |
| `BivariateAudit` | local factorisation skeleton vs literal-kernel counterexample | directive08 |
| `Directive09` | coefficient dictionary, restricted Type-II equivalence | directive09 |
| `Directive11` | finite Fourier kernel, twist insufficiency, major/minor implication | directive11 |
| `Directive06` | D=P-E cancellation, four quantifier levels, finite Markov/Chebyshev | directive06 + missions |
| `Directive10` | US2-Uniform falsification algebra, US2'' hypothesis | directive10 |
| `Directive12` | Gaussian norm, function-field, spectral blindness/mixing | directive12 |
| `Directive13` | h_Q convolution, coefficient algebra, US2''+LAYER conditional assembly | directive13 |
| `SiteClaims` | site/compute/calculator claim interfaces | app/page.js, README, calculator |
| `Directive15` | spectral-route adversarial audit: coefficient sums, twist, MISS-SPEC equivalence | directive15 |
| `FrontDoor` | canonical single `Estimate : Prop`, chain Estimate → MIN → QG → eventual Goldbach, five forms (objective-attempt §7), twist/LP no-go finite shadows | directive16-C, objective-attempt, objective-novel |
| `Directive17` | strength-separation negative logic: MISS-SPEC ⇔ MIN modulo side inputs, literal NEG-MOLL retired, NEG-MOLL* strictly stronger, μ₄⁺ implication, countermodels | directive17 |
| `Index` | `#check` headline index (all modules) | INDEX.md |
| `Audit` | `#print axioms` headline audit (all modules) | — |

## Dependency graph

```
RoughComplement ─┐
AlphaIdentity ───┤ (standalone exact-identity modules; no imports
LiouvilleLimit ──┤  between them — each self-contained by design,
MinimumTheorem ──┤  namespaces DyasRough/DyasAlpha/DyasLiouville/…)
ToyOperator ─────┤
RouteFragments ──┤
ObjectiveAttempt ┤
FourthMoment ────┤
FourthMomentExhausted ┤
ParityDuality ───┘
        │
Statements (standalone interface layer)
        │
MobiusBilinear ── imports ParityDuality + Statements
        │
Index ── imports all modules above
        │
Audit ── imports Index
        │
DyasResearch (root, DyasResearch.lean) ── imports all
```

The exact-identity modules deliberately do not import each other
(they were written as standalone files; consolidation preserves
their proofs verbatim). Cross-module content lives in `Statements`
(conditional implications between statement definitions),
`MobiusBilinear`, `Index` and `Audit`.

## Toy vs. real (operator module)

`ToyOperator` proves the formal linear algebra of the operator
picture (symmetric complementary pairing, orthogonal odd projection,
diagonal-minus-odd-energy decomposition) in finite dimensions over
ℚ. It does not model characters, L-functions, or the norm bound
‖T_N‖ = o(𝔖(N)), which remains the open/circular input recorded as
`DyasStatements.OperatorNormHypothesis` / `HypothesisS`.

## Counts (Directive 17)

Research library: 778 theorems, 343 definitions across
26 content modules (plus Index/Audit), Lean 4.36.0 core only
(counted by `grep -c '^theorem'` / `grep -c '^def'` per module;
additionally 2 lemmas, 5 abbreviations, 1 inductive). Directive 14 added Directive06 (26 thm), Directive10 (21),
Directive12 (23), Directive13 (23), SiteClaims (18) = 111 theorems,
and brought BilinearClosure/PosTheorem/Us2Interface/BivariateAudit/
Directive09/Directive11 into Index/Audit. Directive15 (30 thm) and
FrontDoor (45 thm, Directive 16 fragment C) and Directive17 (41 thm, 8 defs; strength-separation negative logic, integrated into root/Index/Audit) followed. Formalisation leg
(`../../formalisation/`): 45 theorems, kernel verification to 10000.
Goldbach / MIN / QG / separation / AVG-MAIN unconditional are NOT proved;
every analytic estimate is an explicit hypothesis definition.
