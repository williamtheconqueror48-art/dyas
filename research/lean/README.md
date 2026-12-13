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
report → declaration map is `INDEX.md` in this directory);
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
| `Index` | `#check` headline index | INDEX.md |
| `Audit` | `#print axioms` headline audit | — |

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
