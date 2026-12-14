# Directive 16 fragment C — Lean front door

DYAS internal, 14 Dec 2026. Task: canonical `FrontDoor.lean`, single
`Estimate : Prop` hypothesis, kernel chain Estimate → MIN → QG →
Goldbach, exact identities, twist/LP no-go, five equivalent forms
(`objective-attempt.md` lines 232–239), consolidating
MinimumTheorem / LiouvilleLimit / ParityDuality / Audit pieces
without formalising analytic estimates.

**Verdict: done. MIN, the Estimate and Goldbach remain OPEN and are
asserted nowhere. What is proved is the conditional chain and the
finite/algebraic shadows, with every analytic input an explicit
hypothesis field.**

## Files

- `lean/DyasResearch/FrontDoor.lean` — new, 859 lines, **45 theorems,
  19 definitions/abbreviations**, namespace `DyasFrontDoor`.
  Imports (architecture allowed reuse; no self-contained duplication
  of the concrete counts): `LiouvilleLimit`, `MinimumTheorem`,
  `ParityDuality`, `Statements`, `FourthMoment`, `RouteFragments`.
  `Directive15` deliberately not imported (would pull
  BilinearClosure/SiteClaims into the cone); its twist step is
  re-derived in 15 lines and cited.
- `lean/DyasResearch.lean` — root import added.
- `lean/DyasResearch/Audit.lean` — import + 20 FrontDoor headline
  `#print axioms` lines.
- `lean/DyasResearch/Index.lean` — import + 22 FrontDoor `#check`s.
- `lean/README.md` — module rows for Directive15 (was missing) and
  FrontDoor; counts updated (see below).
- `lean/INDEX.md` — objective-attempt / objective-novel rows now
  point at FrontDoor declarations.

## The front door

```lean
def Estimate (L main E W : Nat → Rat) (kappa c : Rat) : Prop :=
  0 < c ∧ c < kappa ∧ (∀ N, L N = main N + E N)
    ∧ MainTermBound main W kappa ∧ ErrorEstimate E W (kappa - c)
```

Form (ii) of objective-attempt §7 as the single canonical
hypothesis: identified main term `main ≤ -κW` eventually, one-sided
error `E ≤ (κ-c)W` eventually. `EstimateAtProxy` instantiates
`κ = kappaProxy = 20257/100000` (0.20257). Chain, all kernel-checked:

- `estimate_implies_min` — Estimate → MIN (margin `c` preserved;
  reuses `Statements.min_of_main_add_error`).
- `min_implies_qg` — MIN → QG under `EventualIdentities`
  (`L = S-G`, `R = G+S`, `S ≥ 0`, `W > 0` for large even `N`;
  eventual form, since concrete identities need even `N ≥ 4`).
- `qg_implies_goldbachEventual` — QG for the concrete count
  `Gseq N = (G N : Rat)` at positive scale → `GoldbachEventual`
  (actual prime pair `p ≤ N/2` at every large even `N`; reuses
  `LiouvilleLimit.exists_goldbach_pair_of_G_pos`).
- `concrete_estimate_implies_goldbach` — headline: Estimate for
  `Lseq z` (concrete `𝔏(N, z N)`, cube-root choice `z`, positive
  scale `W`) → MIN ∧ QG ∧ GoldbachEventual.
- `concrete_identities` / `concrete_eventual_identities` — exact
  `𝔏 = S-G`, `R = G+S`, `2G = R-𝔏` over `Rat`, reusing
  LiouvilleLimit; abstract algebra `two_mul_G_eq_R_sub_L`,
  `separation_pointwise_iff`, frontier and `liouville_le_iff`
  wrappers over MinimumTheorem/LiouvilleLimit; ParityDuality
  dualisation/sign-collapse consolidated by `#check` reference,
  `estimate_pointwise` reuses `dual_error_implies_min`.
- `bl1_implies_qg`, `min_of_liouville_limit'` — BL1 (`eta > 0`)
  reaches QG only; negative Liouville limit → MIN. Both reuse
  Statements; limits/hypotheses not asserted.

## Five forms (objective-attempt.md:232-239)

`Form1`..`Form5` as `Prop` hypotheses; `five_forms_sufficient`:
each → MIN. Equivalence claimed only where true at interface level:

| form | statement | → MIN | converse |
|---|---|---|---|
| (i) Form1 | MIN itself | identity | identity |
| (ii) Form2 | ∃ main E κ c, Estimate | proved | `min_implies_form2_of_main`: MIN → Form2 given two-sided main identification `-κW ≤ main ≤ -κW`, `E := L-main`, margin shrunk below κ (`exists_margin_below`). Equivalent modulo main term |
| (iii) Form3 | window mean `mu ≤ -m`, `mu4plus < (m-c)^4/M`, window covers `L N/W N` | proved via `FourthMoment.window_all_le_of_mu4plus_lt` | none claimed |
| (iv) Form4 | FI band split `L = B1+B2`, `B1 ≤ -κW`, `B2 ≤ (κ-c)W` | proved | `form4_iff_form2` by repackaging — interface equivalence only; FI(B) band evaluation for `a_m = 1_{N-m prime}` NOT formalised |
| (v) Form5 | `L ≤ (1-eta)R`, `eta > 1`, `R ≥ c'W` | proved, margin `(eta-1)c'` | `min_iff_form5_of_R_bounds`: MIN ⟺ Form5 modulo `c'W ≤ R ≤ KW` side input (`eta = 1 + c/K`) |

## Twist / LP no-go (finite shadows)

- `min_false_at_twist`: `+0.9152·W ≤ -c·W` false ∀ `c,W > 0`.
- `estimate_error_false_at_twist`: twist error
  `(0.9152+0.20257)W = 1.11777W` exceeds every allowance `(κ-c)W`.
- `twist_test`, `typeI_profile_blind` (11 vs 121, RouteFragments),
  `method_class_cannot_prove'` (Statements).
- LP domination (objective-novel §1.1), finite form:
  `coeffObjective cG cS cO G S Oth = -cG·G + cS·S + cO·Oth`;
  exact excess identity `O_c - L = (1-cG)G + (cS-1)S + cO·Oth`;
  sufficiency `coeffObjective_ge_L` / `min_of_coeffObjective`;
  equality iff each excess term vanishes
  (`coeffObjective_eq_L_iff`); necessity countermodels
  `coeff_necessity_cS/cG/cO` (normalised form: `O_c < 0 < L`, resp.
  `O_c < 0 = L`); `convex_combination_cap` — finite shadow of the
  multi-scale LP cap. Analytic LP duality (optimum exactly
  `2.6406W`, dual certificate `δ_{α=1/3}`) is MODEL/text-only.

## Constants and finite shadow

Proxies only, exact decimal rationals; analytic values not asserted:
`kappaProxy = 0.20257` (HEURISTIC `C₂(1-ln2)`),
`twistProxy = 0.9152` (Type-I ceiling PROVED for abstract class /
twist MODEL), `provableProxy = 2.6406` (`|𝔏| ≤ 2.6406W` sign
unknown, literature/sieve). `constants_audit` proves proxy
arithmetic: ordering, gap `0.9152+0.20257 = 1.11777`, allowance
`2.6406+0.20257 = 2.84317 > 14·0.20257` (factor-14 shortfall).

VERIFIED-TO-BOUND finite shadow: `finite_shadow_values` by kernel
`decide` — `(R,G,S,𝔏) = (8,6,2,-4)` at `N=100,z=4`, `(4,3,1,-2)` at
`N=30,z=3`. Sampled verification to `10^9` (worst sampled
`𝔏/W = -0.24258`) is compute, text-only here;
`verified_to_bound_not_universal'` and `averaged_not_pointwise'`
record that neither finite checks nor averages close MIN.

## Build and axiom audit

- `lake clean && lake build` in `research/lean`: **exit 0, 58 jobs,
  3m52s**, no errors/warnings. (First clean build failed on a doc
  comment attached to `#check` in FrontDoor; fixed to a plain
  comment, targeted build passed, then full clean build rerun.)
- 445 `#print axioms` lines in the build log; every one is a subset
  of `[propext, Classical.choice, Quot.sound]` (393 full set, 24
  `[propext, Quot.sound]`, 22 `[propext]`, 6 line-wrapped standard
  sets). No `sorryAx`. FrontDoor headlines: 19/20 full standard set,
  `finite_shadow_values` `[propext]` only.
- No `sorry`/`admit`/`native_decide`/`axiom` in FrontDoor (grep
  clean apart from the header sentence saying so).
- Library counts after: **737 theorems, 335 defs/abbrevs, 25 content
  modules** (+ Index/Audit), by `grep -c '^theorem'` /
  `grep -cE '^(def|abbrev|structure|inductive)'`. README's previous
  Directive-14 counts (659/311/23) predate Directive15 (30 thm) and
  FrontDoor (45 thm); 737−45−30 = 662, so 3 theorems elsewhere were
  added/undercounted since Directive 14 — flagged, not silently
  reconciled.

## Gaps (explicit)

1. No analytic estimate formalised: spectral nature/phases of `E`,
   main-term identification at `κ`, `mu4 << x^(-1-eta)` + mean +
   dyadic covering, FI(B) band evaluation, `R ≍ W` control,
   Type-I ceiling and literal twist remainders, analytic LP
   duality — all hypothesis fields or text-only, labelled in-file.
2. Form3 has no converse; Form4 ⟺ Form2 is interface repackaging,
   not analytic equivalence. "Five equivalent forms" holds as:
   all sufficient; (i) tautological; (ii) equivalent modulo main
   term; (v) equivalent modulo `R ≍ W`; (iii)/(iv) sufficiency only
   at this interface.
3. `GoldbachEventual` is eventual (large even `N`), not full
   Goldbach; small evens are the VERIFIED-TO-BOUND compute leg,
   not kernel-checked here beyond `N = 30, 100` shadows.
4. Cube-root choice `z` and scale `W` are caller-supplied
   (existence: `LiouvilleLimit.exists_cube_root_bounds`); the true
   `W(N) = N/log²N·∏(ℓ-1)/(ℓ-2)` is not formalised (no reals/logs
   in core Lean).
5. Not pushed/deployed; site counts (659 theorems etc.) not updated
   — parent decision.
