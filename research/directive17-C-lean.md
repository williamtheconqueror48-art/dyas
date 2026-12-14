# Directive 17 fragment C — Lean strength separation

DYAS internal, 14 Dec 2026. Task: formalise, at implication
level only, the strength relations between MIN, MISS-SPEC
(modulo main term), one-sided `mu4+`, and
NEG-MOLL = ShortMoment ∧ TailClause; prove the implications
that hold abstractly and countermodel the ones that do not.
No analytic estimate formalised; every open input an explicit
`Prop` hypothesis over abstract rational sequences.

**Verdict: done. MIN, MISS-SPEC, mu4+, NEG-MOLL, separation
and Goldbach remain OPEN and are asserted nowhere. What is
proved is the abstract implication lattice between the
hypothesis shapes, with countermodels for every missing
arrow.**

## Files

- `lean/DyasResearch/Directive17.lean` — new, 853 lines,
  **41 theorems, 9 definitions/abbreviations**, namespace
  `DyasDirective17`. Imports `FrontDoor` (MIN/Form3 window
  step, `FourthMoment.mu4plus`) and `Directive15`
  (`MissSpec15`, shown definitionally equal to `MissSpec`
  here). Conventions as in FrontDoor/Directive15/
  FourthMomentExhausted: core Lean 4.36, no Mathlib,
  rationals, explicit hypotheses, no
  sorry/admit/native_decide/axiom.
- `lean/DyasResearch.lean` — root import added (it is an
  import list). No site files touched, no push.

Build: full `lake build` clean, **60 jobs**; 20 headline
`#print axioms` in-module, all exactly
`[propext, Classical.choice, Quot.sound]`, no `sorryAx`;
no warnings from the new module.

## The four shapes

```lean
abbrev MIN (L W) := MinStatement L W          -- ∃ c>0, L ≤ -cW eventually
def MissSpec (E W) (kappa c) := ErrorEstimate E W (kappa - c)
def ShortMoment (short W) (a) := ErrorEstimate short W a
def TailClause (tail W) (b)  := ErrorEstimate tail W b
def NegMoll (short tail W) (a b) :=
  ShortMoment short W a ∧ TailClause tail W b
def Mu4Plus (L W) (win : Nat → List Rat) :=   -- prescribed windows
  ∃ m c, 0 < c ∧ c < m ∧ ∃ N0, ∀ even N ≥ N0, ∃ mu,
    |win N|·mu = sumRat (win N) ∧ mu ≤ -m ∧ 0 < |win N|
    ∧ mu4plus mu (win N) < (m-c)^4 / |win N|
    ∧ L N / W N ∈ win N ∧ 0 < W N
```

Decompositions (`L = main + E`, `L = main + short + tail`),
main-term bounds/identification (`MainIdentified`:
`-κW ≤ main ≤ -κW` eventually) and scale sign are separate
explicit hypotheses of each implication, never bundled into
the clause definitions — that is what makes the separations
statable. `Mu4Plus` takes the window assignment as data,
fixed before the estimate (see below); its threshold form
`mu4plus < (m-c)^4/M` is the weakest form still forcing
pointwise MIN via the finite Markov step. Dyadic covering,
mean location and `mu4plus = o(1/M)` are analytic inputs
packaged in the hypothesis, not asserted.

## Proved implications

- **MISS-SPEC ⟺ MIN modulo main term, same margin**
  (`missSpec_iff_minAtMargin`, existential form
  `missSpecExists_iff_min`): given `L = main + E` and
  two-sided main-term identification, the one-sided spectral
  error bound at margin `c` is exactly MIN at margin `c`
  relocated onto the error. Equivalent strength, not a
  weakening (extends Directive15's one-direction
  `missSpec_of_min` to the packaged iff).
- **NEG-MOLL ⇒ MIN** (`min_of_negMoll`,
  `minAtMargin_of_negMoll`): given
  `L = main + short + tail`, main-term upper bound,
  `W ≥ 0`, allowances `a + b ≤ κ - c`. Via
  `combined_of_negMoll` (conjunction bounds `short + tail`
  by `(a+b)W`) and the MISS-SPEC step.
- **Combined error ⟺ MIN modulo main term**
  (`combined_iff_minAtMargin`, `combined_of_minAtMargin`):
  the combined bound on `short + tail` is MISS-SPEC for the
  combined error — equivalent strength. The conjunction is
  strictly stronger than the combined bound at a fixed
  split; the gap is exactly cancellation between pieces.
- **mu4+ (prescribed windows) ⇒ MIN** (`min_of_mu4Plus`):
  finite Markov step `FourthMoment.window_all_le_of_mu4plus_lt`
  at each large even `N`.
- **One-sided weaker than two-sided, finite**
  (`mu4plus_le_mu4two`, `mu4plus_strictly_weaker`):
  `mu4plus ≤ mu4two` always; window `[-2]` at centre `0`
  has `mu4plus = 0`, `mu4two = 16`. MIN needs only the
  one-sided form; two-sided control is not implied.
- Split existence under extra input
  (`tailClause_of_min_of_short_lower`): MIN + main-term
  lower bound + a **lower** bound `aW ≤ short` give
  TailClause at `κ-c-a`. Direction matters and is flagged
  in-module: ShortMoment's upper bound is useless for
  bounding the tail above — what is needed is absence of
  cancellation hiding in the short piece.

## Countermodels (abstract sequences, `W ≡ 1`, `main ≡ -1`,
`κ = 1`, decomposition + main-term identification throughout)

- **Tail alone ⇏ MIN** (`tail_alone_not_implies_min`):
  `tail ≡ 0` satisfies TailClause at `0`, `short ≡ 2`,
  `L ≡ 1` violates MIN. Short clause not redundant.
- **Short alone ⇏ MIN** (`short_alone_not_implies_min`):
  mirror, `short ≡ 0`, `tail ≡ 2`, `L ≡ 1`. Tail clause
  not redundant — abstract content of "tail clause
  equivalent-strength": dropping it loses MIN entirely.
- **MIN ⇏ Short, MIN ⇏ Tail, MIN ⇏ NEG-MOLL at fixed
  allowances** (`min_not_implies_short`,
  `min_not_implies_tail`): cancellation
  `short ≡ 100, tail ≡ -100` (resp. mirror), `L ≡ -1`;
  MIN, TailClause (resp. ShortMoment) and the combined
  MISS-SPEC bound all hold, the other clause and the
  conjunction fail. Each clause is **incomparable** with
  MIN at fixed allowances modulo main term; the
  conjunction is **strictly stronger** than MIN and than
  the combined bound (`negMoll_strictness_summary`).
- **No allowance re-split in general**
  (`min_no_short_allowance`): `short N = N`, `tail N = -N`,
  `L ≡ -1` — MIN, decomposition, identification and
  combined bound hold, ShortMoment fails at **every** fixed
  allowance. A split needs the extra lower-bound input
  above.
- **MIN ⇏ mu4+ for prescribed windows**
  (`min_not_implies_mu4Plus_prescribed`): `L ≡ -1`,
  `W ≡ 1`, every prescribed window `[-1, 100]`, mean forced
  to `99/2`, incompatible with located mean `mu ≤ -m < 0`.
  So prescribed-window mu4+ is **strictly stronger** than
  MIN at this interface; the extra content is prescription
  (covering, mean location, moment bound).
- **Singleton collapse** (`mu4Plus_singleton_of_min`): with
  freely chosen windows `win N = [L N / W N]`, MIN + `W > 0`
  **does** imply Mu4Plus. The separation is entirely the
  prescribed-window requirement; an analytic mu4+ statement
  letting the window depend on the point this way would be
  MIN restated, not an input. (FrontDoor Form3 has this
  free-window shape; Directive17's `Mu4Plus` fixes `win`
  as data precisely to separate.)

Packaged as `strength_lattice_summary` and
`mu4Plus_strictness_summary`. Countermodels separate
implication shapes; none is claimed to arise from the
primes.

## Lattice (modulo decomposition + main-term identification;
prescribed windows for mu4+)

```
NEG-MOLL (fixed split)  ⇒  combined error = MISS-SPEC  ⟺  MIN
mu4+ (prescribed)       ⇒  MIN, strictly
Short alone, Tail alone: incomparable with MIN
```

No arrow into MIN from a single clause; no arrow out of MIN
into a single clause, the conjunction, or prescribed mu4+.
Every hypothesis remains OPEN; no spectral/moment/mollifier/
tail estimate is formalised anywhere in the module.
