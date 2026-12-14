import DyasResearch.FrontDoor
import DyasResearch.Directive15

/-
  Directive17.lean — DYAS Directive 17, fragment C
  (../directive17-C-lean.md): implication-level strength
  separation of the two live routes and the target.

      MIN          L ≤ -c·W eventually (the target, OPEN)
      MISS-SPEC    one-sided spectral error E ≤ (κ-c)·W in
                   L = main + E (Directive 15, OPEN)
      mu4+         one-sided fourth moment below the
                   one-exception threshold on PRESCRIBED
                   windows, mean located (OPEN)
      NEG-MOLL     ShortMoment ∧ TailClause: short-mollifier
                   signed negative moment bound AND tail
                   replacement bound, in
                   L = main + short + tail (OPEN)

  What is proved is only the abstract implication lattice
  between these hypothesis shapes, over abstract rational
  sequences, with every decomposition / main-term / scale
  side input explicit:

  * MISS-SPEC ⟺ MIN at the same margin, modulo the exact
    decomposition and a two-sided main-term identification
    (`-κW ≤ main ≤ -κW` eventually).  Equivalent strength:
    a relocation of MIN onto the error, not a weakening
    (cf. Directive15.missSpec_of_min, FrontDoor Form2).
  * mu4+ (prescribed windows) ⇒ MIN, and MIN ⇏ mu4+ for
    prescribed windows (countermodel: `L ≡ -1`, `W ≡ 1`,
    every prescribed window `[-1, 100]`, whose mean is
    `99/2`).  So at this interface mu4+ is strictly
    stronger than MIN: the extra content is exactly that
    the windows are prescribed (dyadic, covering many
    points, mean located), not chosen per point.  With
    freely chosen windows the separation collapses —
    MIN ⇒ mu4+ by singleton windows, proved below — which
    is why the analytic statement must fix the windows
    before the estimate.  The analytic inputs (dyadic
    windows covering every large even `N`, mean location,
    `mu4plus = o(1/M)`) are packaged in the hypothesis;
    none is asserted, and the threshold form used here
    (`mu4plus < (m-c)^4 / M`) is the weakest form that
    still forces pointwise MIN via the finite Markov step
    of FourthMoment.lean.
  * NEG-MOLL = ShortMoment ∧ TailClause ⇒ MIN, given the
    exact decomposition `L = main + short + tail`, the
    main-term bound, and allowances summing to at most
    `κ - c`.  Neither conjunct alone implies MIN
    (countermodels with the other piece `≡ 2`, `L ≡ 1`),
    and MIN implies neither conjunct alone (countermodels
    with cancellation `short ≡ 100`, `tail ≡ -100`,
    `L ≡ -1`): each clause is incomparable with MIN at
    fixed allowances, modulo decomposition + main term.
    Hence NEG-MOLL at a fixed allowance split is strictly
    stronger than MIN modulo main term, while the combined
    error `short + tail` (the MISS-SPEC error) is exactly
    equivalent to MIN.  The gap between the conjunction
    and the combined bound is precisely cancellation
    between the pieces, which no clause-wise bound sees.
    Re-splitting the allowances does not close the gap in
    general: with `short N = N`, `tail N = -N` no fixed
    short allowance works at all, although MIN holds;
    a split exists only under an extra lower-bound input
    on one piece (proved conditionally below).
  * One-sided vs two-sided fourth moment, finite form:
    `mu4plus ≤ mu4` always, with strict inequality
    possible (`[-2]` at centre `0`: `0 < 16`).  The
    one-sided form is the weaker hypothesis, which is
    the whole point of the `mu4+` route; two-sided
    control is not needed for MIN and is not implied.

  NOT proved: MIN, MISS-SPEC, mu4+, NEG-MOLL, separation,
  Goldbach.  No analytic estimate (spectral, moment,
  mollifier, tail) is formalised; each appears only as an
  explicit `Prop` hypothesis over abstract sequences.
  Countermodels are abstract sequences separating
  implication shapes; they are not claimed to arise from
  the primes.  Core Lean 4.36, no Mathlib, rationals
  throughout.  No sorry/admit/native_decide/axiom.
-/

namespace DyasDirective17

open DyasStatements

/-! ## 0. The four hypothesis shapes -/

/-- MIN (OPEN): `∃ c > 0`, `L N ≤ -c·W N` for all large
even `N`.  Abbreviation for the Statements layer, as in
FrontDoor. -/
abbrev MIN (L W : Nat → Rat) : Prop := MinStatement L W

/-- MIN at a fixed margin `c` (no positivity bundled):
`L N ≤ -c·W N` eventually on even `N`.  Same-margin
statements below are stated against this. -/
def MinAtMargin (L W : Nat → Rat) (c : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 → L N ≤ -c * W N

/-- MISS-SPEC at margin `c` (OPEN): the spectral error in
`L = main + E` satisfies `E N ≤ (κ-c)·W N` eventually.
Definitionally Directive15.MissSpec15 (proved below);
the spectral nature of `E` is not formalised. -/
def MissSpec (E W : Nat → Rat) (kappa c : Rat) : Prop :=
  ErrorEstimate E W (kappa - c)

/-- Two-sided main-term identification at `κ`:
`-κ·W ≤ main ≤ -κ·W` eventually on even `N`.  Analytic
input wherever used, never asserted. -/
def MainIdentified (main W : Nat → Rat) (kappa : Rat) : Prop :=
  MainTermBound main W kappa
    ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
        -kappa * W N ≤ main N

/-- ShortMoment at allowance `a` (OPEN): the short-mollifier
signed negative-moment piece of the error satisfies
`short N ≤ a·W N` eventually.  Abstract sequence only;
the moment estimate itself is not formalised. -/
def ShortMoment (short W : Nat → Rat) (a : Rat) : Prop :=
  ErrorEstimate short W a

/-- TailClause at allowance `b` (OPEN): the tail-replacement
piece satisfies `tail N ≤ b·W N` eventually.  Abstract
sequence only; the replacement estimate is not formalised. -/
def TailClause (tail W : Nat → Rat) (b : Rat) : Prop :=
  ErrorEstimate tail W b

/-- NEG-MOLL at allowances `(a, b)` (OPEN): the conjunction
ShortMoment ∧ TailClause, by definition.  The decomposition
`L = main + short + tail` and the main-term bound are
separate explicit hypotheses of the implication theorems,
not bundled here, so that each clause can be separated. -/
def NegMoll (short tail W : Nat → Rat) (a b : Rat) : Prop :=
  ShortMoment short W a ∧ TailClause tail W b

/-- mu4+ on prescribed windows (OPEN): for every large even
`N`, the prescribed window `win N` contains `L N / W N`,
has located mean `mu ≤ -m`, and normalised one-sided
fourth moment below the one-exception threshold
`(m-c)^4 / |win N|`.  The window assignment `win` is part
of the data, fixed before the estimate — this is what
separates mu4+ from MIN (see the countermodel and the
singleton collapse below).  Dyadic covering, mean location
and `mu4plus = o(1/M)` are analytic inputs packaged here,
not asserted. -/
def Mu4Plus (L W : Nat → Rat) (win : Nat → List Rat) : Prop :=
  ∃ m c : Rat, 0 < c ∧ c < m ∧ ∃ N0 : Nat,
    ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      ∃ mu : Rat,
        ((win N).length : Rat) * mu
            = DyasFourthMoment.sumRat (win N)
          ∧ mu ≤ -m ∧ 0 < (win N).length
          ∧ DyasFourthMoment.mu4plus mu (win N)
              < (m - c) ^ 4 / ((win N).length : Rat)
          ∧ L N / W N ∈ win N ∧ 0 < W N

theorem min_iff_exists_margin {L W : Nat → Rat} :
    MIN L W ↔ ∃ c : Rat, 0 < c ∧ MinAtMargin L W c := by
  constructor
  · rintro ⟨c, hc, N0, h⟩
    exact ⟨c, hc, N0, h⟩
  · rintro ⟨c, hc, N0, h⟩
    exact ⟨c, hc, N0, h⟩

/-- MISS-SPEC here is definitionally Directive 15's. -/
theorem missSpec_eq_directive15 (E W : Nat → Rat)
    (kappa c : Rat) :
    MissSpec E W kappa c
      ↔ DyasDirective15.MissSpec15 E W kappa c :=
  Iff.rfl

theorem negMoll_iff_and {short tail W : Nat → Rat}
    {a b : Rat} :
    NegMoll short tail W a b
      ↔ ShortMoment short W a ∧ TailClause tail W b :=
  Iff.rfl

theorem negMoll_short {short tail W : Nat → Rat} {a b : Rat}
    (h : NegMoll short tail W a b) : ShortMoment short W a :=
  h.1

theorem negMoll_tail {short tail W : Nat → Rat} {a b : Rat}
    (h : NegMoll short tail W a b) : TailClause tail W b :=
  h.2

/-! ## 1. MISS-SPEC ⟺ MIN modulo the main term -/

/-- MISS-SPEC ⇒ MIN at the same margin, given the exact
decomposition and the main-term upper bound.  Conditional
only; MISS-SPEC is OPEN. -/
theorem minAtMargin_of_missSpec {L main E W : Nat → Rat}
    {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W kappa)
    (hmiss : MissSpec E W kappa c) :
    MinAtMargin L W c := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := hmiss
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN) hev
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN) hev
  rw [hdecomp N]
  grind

/-- MIN at margin `c` ⇒ MISS-SPEC at margin `c`, given the
exact decomposition and the main-term lower bound.  The
error bound is MIN relocated; no spectral input enters. -/
theorem missSpec_of_minAtMargin {L main E W : Nat → Rat}
    {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + E N)
    (hmainLo : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ main N)
    (hmin : MinAtMargin L W c) :
    MissSpec E W kappa c := by
  obtain ⟨N1, h1⟩ := hmainLo
  obtain ⟨N2, h2⟩ := hmin
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN) hev
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN) hev
  have hd := hdecomp N
  grind

/-- **MISS-SPEC ⟺ MIN at the same margin, modulo main-term
identification.**  Equivalent strength, not a weakening:
proving MISS-SPEC by any means is proving MIN, once the
main term is identified.  Both side inputs explicit. -/
theorem missSpec_iff_minAtMargin {L main E W : Nat → Rat}
    {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + E N)
    (hmain : MainIdentified main W kappa) :
    MissSpec E W kappa c ↔ MinAtMargin L W c :=
  ⟨minAtMargin_of_missSpec hdecomp hmain.1,
    missSpec_of_minAtMargin hdecomp hmain.2⟩

/-- Existential-margin form: some positive margin MISS-SPEC
⟺ MIN, modulo decomposition + main-term identification. -/
theorem missSpecExists_iff_min {L main E W : Nat → Rat}
    {kappa : Rat}
    (hdecomp : ∀ N, L N = main N + E N)
    (hmain : MainIdentified main W kappa) :
    (∃ c : Rat, 0 < c ∧ MissSpec E W kappa c) ↔ MIN L W := by
  constructor
  · rintro ⟨c, hc, hmiss⟩
    exact ⟨c, hc,
      minAtMargin_of_missSpec hdecomp hmain.1 hmiss⟩
  · rintro ⟨c, hc, hmin⟩
    exact ⟨c, hc,
      missSpec_of_minAtMargin hdecomp hmain.2 hmin⟩

/-! ## 2. NEG-MOLL ⇒ MIN; combined error ⟺ MIN -/

/-- The conjunction bounds the combined error: ShortMoment
at `a` and TailClause at `b` give `short + tail ≤ (a+b)·W`
eventually.  No scale positivity needed. -/
theorem combined_of_negMoll {short tail W : Nat → Rat}
    {a b : Rat} (h : NegMoll short tail W a b) :
    ErrorEstimate (fun N => short N + tail N) W (a + b) := by
  obtain ⟨⟨N1, h1⟩, ⟨N2, h2⟩⟩ := h
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN) hev
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN) hev
  grind

/-- Allowance monotonicity at nonnegative scale. -/
theorem errorEstimate_mono {E W : Nat → Rat} {a b : Rat}
    (hW : ∀ N, 0 ≤ W N) (hab : a ≤ b)
    (h : ErrorEstimate E W a) : ErrorEstimate E W b := by
  obtain ⟨N0, h0⟩ := h
  refine ⟨N0, fun N hN hev => ?_⟩
  have hle := h0 N hN hev
  have hmul : a * W N ≤ b * W N := by
    have := Rat.mul_nonneg (show (0 : Rat) ≤ b - a by grind)
      (hW N)
    grind
  grind

/-- **NEG-MOLL ⇒ MIN at margin `c`**, given the exact
decomposition `L = main + short + tail`, the main-term
upper bound, nonnegative scale, and allowances with
`a + b ≤ κ - c`.  Conditional only; NEG-MOLL is OPEN, and
each clause is needed (countermodels in §3). -/
theorem minAtMargin_of_negMoll {L main short tail W : Nat → Rat}
    {kappa c a b : Rat}
    (hdecomp : ∀ N, L N = main N + short N + tail N)
    (hmain : MainTermBound main W kappa)
    (hW : ∀ N, 0 ≤ W N) (hab : a + b ≤ kappa - c)
    (h : NegMoll short tail W a b) :
    MinAtMargin L W c := by
  have hcomb : MissSpec (fun N => short N + tail N) W kappa c :=
    errorEstimate_mono hW hab (combined_of_negMoll h)
  exact minAtMargin_of_missSpec
    (fun N => by rw [hdecomp N]; grind) hmain hcomb

/-- NEG-MOLL ⇒ MIN (existential margin), exact-split form:
allowances summing exactly to `κ - c` with `c > 0`. -/
theorem min_of_negMoll {L main short tail W : Nat → Rat}
    {kappa c a b : Rat} (hc : 0 < c)
    (hdecomp : ∀ N, L N = main N + short N + tail N)
    (hmain : MainTermBound main W kappa)
    (hW : ∀ N, 0 ≤ W N) (hab : a + b = kappa - c)
    (h : NegMoll short tail W a b) :
    MIN L W :=
  ⟨c, hc, minAtMargin_of_negMoll hdecomp hmain hW
    (by grind) h⟩

/-- MIN ⇒ combined-error bound: MIN at margin `c` plus the
main-term lower bound bounds `short + tail` by `(κ-c)·W`.
This is MISS-SPEC for the combined error — equivalent
strength, by §1.  It does not split into the two clauses
(§3). -/
theorem combined_of_minAtMargin {L main short tail W : Nat → Rat}
    {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + short N + tail N)
    (hmainLo : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ main N)
    (hmin : MinAtMargin L W c) :
    MissSpec (fun N => short N + tail N) W kappa c :=
  missSpec_of_minAtMargin
    (fun N => by rw [hdecomp N]; grind) hmainLo hmin

/-- **Combined error ⟺ MIN at the same margin, modulo
main-term identification.**  The combined bound is
MISS-SPEC; the conjunction NEG-MOLL is strictly stronger
than it at a fixed split (§3). -/
theorem combined_iff_minAtMargin {L main short tail W : Nat → Rat}
    {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + short N + tail N)
    (hmain : MainIdentified main W kappa) :
    MissSpec (fun N => short N + tail N) W kappa c
      ↔ MinAtMargin L W c :=
  missSpec_iff_minAtMargin
    (fun N => by rw [hdecomp N]; grind) hmain

theorem tail_bound_of_bounds {x y z kw cw aw : Rat}
    (h1 : -kw ≤ x) (h2 : x + y + z ≤ -cw) (h3 : aw ≤ y) :
    z ≤ kw - cw - aw := by grind

theorem le_neg_mul_of_le {x c w : Rat} (h : x ≤ -c * w) :
    x ≤ -(c * w) := by grind

theorem neg_mul_le_of_le {x k w : Rat} (h : -k * w ≤ x) :
    -(k * w) ≤ x := by grind

theorem div_nonneg_of_nonneg {x y : Rat} (hy : 0 < y)
    (hx : 0 ≤ x) : 0 ≤ x / y := by
  by_cases h : 0 ≤ x / y
  · exact h
  · exfalso
    have hpos : (0 : Rat) < (-(x / y)) * y :=
      Rat.mul_pos (by grind) hy
    have heq : (-(x / y)) * y = -x := by grind
    grind

/-- A split of the combined bound exists under an extra
lower-bound input on one piece: MIN + main-term lower
bound + `a·W ≤ short` eventually give TailClause at the
complementary allowance `κ - c - a`.  Note the direction:
an upper bound on `short` (ShortMoment itself) is useless
here — bounding `tail` above needs `short` bounded below,
i.e. no cancellation hiding in the short piece.  The extra
input is essential (§3, unbounded countermodel). -/
theorem tailClause_of_min_of_short_lower
    {L main short tail W : Nat → Rat}
    {kappa c a : Rat}
    (hdecomp : ∀ N, L N = main N + short N + tail N)
    (hmainLo : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ main N)
    (hmin : MinAtMargin L W c)
    (hshort : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      a * W N ≤ short N) :
    TailClause tail W (kappa - c - a) := by
  obtain ⟨N1, h1⟩ := hmainLo
  obtain ⟨N2, h2⟩ := hmin
  obtain ⟨N3, h3⟩ := hshort
  refine ⟨max (max N1 N2) N3, fun N hN hev => ?_⟩
  have ha := h1 N
    (Nat.le_trans (Nat.le_max_left N1 N2)
      (Nat.le_trans (Nat.le_max_left (max N1 N2) N3) hN)) hev
  have hb := h2 N
    (Nat.le_trans (Nat.le_max_right N1 N2)
      (Nat.le_trans (Nat.le_max_left (max N1 N2) N3) hN)) hev
  have hc := h3 N
    (Nat.le_trans (Nat.le_max_right (max N1 N2) N3) hN) hev
  have hd := hdecomp N
  have heq : (kappa - c - a) * W N
      = kappa * W N - c * W N - a * W N := by grind
  rw [heq]
  have hsum0 : main N + short N + tail N ≤ -c * W N := by
    rw [← hd]; exact hb
  have hsum : main N + short N + tail N ≤ -(c * W N) :=
    le_neg_mul_of_le hsum0
  exact tail_bound_of_bounds (neg_mul_le_of_le ha) hsum hc

/-! ## 3. Countermodels: each clause alone, and MIN vs each
    clause (abstract sequences; `W ≡ 1`, `main ≡ -1`, `κ = 1`
    throughout, so the main term is identified) -/

theorem min_const_neg : MIN (fun _ => -1) (fun _ => 1) :=
  ⟨1, by grind, 0, fun N _ _ => by grind⟩

theorem not_min_const_pos : ¬ MIN (fun _ => 1) (fun _ => 1) := by
  rintro ⟨c, hc, N0, h⟩
  have := h (2 * N0) (by omega) (by omega)
  grind

theorem errorEstimate_const {k a : Rat} (h : k ≤ a) :
    ErrorEstimate (fun _ => k) (fun _ => 1) a :=
  ⟨0, fun N _ _ => by grind⟩

theorem not_errorEstimate_const {k a : Rat} (h : a < k) :
    ¬ ErrorEstimate (fun _ => k) (fun _ => 1) a := by
  rintro ⟨N0, h0⟩
  have := h0 (2 * N0) (by omega) (by omega)
  grind

theorem mainIdentified_const :
    MainIdentified (fun _ => -1) (fun _ => 1) 1 :=
  ⟨⟨0, fun N _ _ => by grind⟩,
    ⟨0, fun N _ _ => by grind⟩⟩

/-- TailClause alone does NOT imply MIN, even with the exact
decomposition and identified main term: `tail ≡ 0` satisfies
its clause at allowance `0`, but `short ≡ 2` drives
`L ≡ 1`, violating MIN at every margin.  The short clause
is not redundant. -/
theorem tail_alone_not_implies_min :
    ∃ L main short tail W : Nat → Rat, ∃ kappa a b : Rat,
      (∀ N, L N = main N + short N + tail N)
        ∧ MainIdentified main W kappa
        ∧ TailClause tail W b
        ∧ ¬ ShortMoment short W a
        ∧ ¬ MIN L W :=
  ⟨fun _ => 1, fun _ => -1, fun _ => 2, fun _ => 0,
    fun _ => 1, 1, 0, 0,
    fun N => by grind, mainIdentified_const,
    errorEstimate_const (by grind),
    not_errorEstimate_const (by grind),
    not_min_const_pos⟩

/-- ShortMoment alone does NOT imply MIN, even with the exact
decomposition and identified main term: `short ≡ 0`
satisfies its clause at allowance `0`, but `tail ≡ 2`
drives `L ≡ 1`.  The tail clause is not redundant — this
is the abstract content of "tail clause equivalent-strength":
dropping it loses MIN entirely, not a constant factor. -/
theorem short_alone_not_implies_min :
    ∃ L main short tail W : Nat → Rat, ∃ kappa a b : Rat,
      (∀ N, L N = main N + short N + tail N)
        ∧ MainIdentified main W kappa
        ∧ ShortMoment short W a
        ∧ ¬ TailClause tail W b
        ∧ ¬ MIN L W :=
  ⟨fun _ => 1, fun _ => -1, fun _ => 0, fun _ => 2,
    fun _ => 1, 1, 0, 0,
    fun N => by grind, mainIdentified_const,
    errorEstimate_const (by grind),
    not_errorEstimate_const (by grind),
    not_min_const_pos⟩

/-- MIN does NOT imply ShortMoment at a fixed allowance,
even with decomposition + identified main term, and even
when TailClause and the combined MISS-SPEC bound hold:
cancellation `short ≡ 100`, `tail ≡ -100`, `L ≡ -1`.
Hence NEG-MOLL at a fixed split is strictly stronger than
MIN modulo main term, and strictly stronger than the
combined bound. -/
theorem min_not_implies_short :
    ∃ L main short tail W : Nat → Rat, ∃ kappa c a b : Rat,
      (∀ N, L N = main N + short N + tail N)
        ∧ MainIdentified main W kappa
        ∧ MIN L W
        ∧ TailClause tail W b
        ∧ MissSpec (fun N => short N + tail N) W kappa c
        ∧ ¬ ShortMoment short W a
        ∧ ¬ NegMoll short tail W a b :=
  ⟨fun _ => -1, fun _ => -1, fun _ => 100, fun _ => -100,
    fun _ => 1, 1, 1, 0, 0,
    fun N => by grind, mainIdentified_const, min_const_neg,
    errorEstimate_const (by grind),
    ⟨0, fun N _ _ => by grind⟩,
    not_errorEstimate_const (by grind),
    fun h => not_errorEstimate_const (by grind) h.1⟩

/-- MIN does NOT imply TailClause at a fixed allowance:
mirror countermodel `short ≡ -100`, `tail ≡ 100`,
`L ≡ -1`.  Each clause is incomparable with MIN at fixed
allowances modulo decomposition + main term. -/
theorem min_not_implies_tail :
    ∃ L main short tail W : Nat → Rat, ∃ kappa c a b : Rat,
      (∀ N, L N = main N + short N + tail N)
        ∧ MainIdentified main W kappa
        ∧ MIN L W
        ∧ ShortMoment short W a
        ∧ MissSpec (fun N => short N + tail N) W kappa c
        ∧ ¬ TailClause tail W b
        ∧ ¬ NegMoll short tail W a b :=
  ⟨fun _ => -1, fun _ => -1, fun _ => -100, fun _ => 100,
    fun _ => 1, 1, 1, 0, 0,
    fun N => by grind, mainIdentified_const, min_const_neg,
    errorEstimate_const (by grind),
    ⟨0, fun N _ _ => by grind⟩,
    not_errorEstimate_const (by grind),
    fun h => not_errorEstimate_const (by grind) h.2⟩

/-- Archimedean step for rationals (core Lean has no
`exists_nat_gt` for `Rat`): every rational is below some
natural. -/
theorem exists_nat_gt_rat (a : Rat) :
    ∃ n : Nat, a < (n : Rat) := by
  refine ⟨(Rat.ceil a).toNat + 1, ?_⟩
  have h1 : a ≤ (Rat.ceil a : Rat) := Rat.le_ceil
  have h2 : (Rat.ceil a : Rat) < ((Rat.ceil a).toNat : Rat) + 1 := by
    by_cases h : 0 ≤ Rat.ceil a
    · have hcast : ((Rat.ceil a).toNat : Rat)
          = (Rat.ceil a : Rat) := by
        exact_mod_cast Int.toNat_of_nonneg h
      grind
    · have hz : (Rat.ceil a).toNat = 0 :=
        Int.toNat_eq_zero.mpr (by omega)
      have hcast : (Rat.ceil a : Rat) < 0 := by
        exact_mod_cast (by omega : Rat.ceil a < 0)
      rw [hz]; push_cast; grind
  push_cast
  grind

/-- No allowance re-split saves the conjunction in general:
`short N = N`, `tail N = -N`, `main ≡ -1`, `W ≡ 1`,
`L ≡ -1` satisfies MIN, the decomposition and main-term
identification, and the combined bound, but ShortMoment
fails at EVERY fixed allowance.  A split exists only with
extra lower-bound input on a piece
(`tailClause_of_min_of_short_lower`). -/
theorem min_no_short_allowance :
    ∃ L main short tail W : Nat → Rat, ∃ kappa c : Rat,
      (∀ N, L N = main N + short N + tail N)
        ∧ MainIdentified main W kappa
        ∧ MIN L W
        ∧ MissSpec (fun N => short N + tail N) W kappa c
        ∧ ∀ a : Rat, ¬ ShortMoment short W a := by
  refine ⟨fun _ => -1, fun _ => -1, fun N => (N : Rat),
    fun N => -(N : Rat), fun _ => 1, 1, 1,
    fun N => by grind, mainIdentified_const, min_const_neg,
    ⟨0, fun N _ _ => by grind⟩, fun a h => ?_⟩
  obtain ⟨N0, h0⟩ := h
  obtain ⟨n, hn⟩ := exists_nat_gt_rat a
  have hle := h0 (2 * (N0 + n)) (by omega) (by omega)
  have hcast : ((2 * (N0 + n) : Nat) : Rat) ≥ (n : Rat) := by
    have h1 : n ≤ 2 * (N0 + n) := by omega
    exact_mod_cast h1
  grind

/-- Strength summary for the conjunction, abstractly:
NEG-MOLL projects to each clause and (with decomposition,
main bound, allowance sum) implies MIN; each clause alone
is compatible with ¬MIN; MIN is compatible with failure
of each clause and of the conjunction.  So at fixed
allowances modulo main term:
`Short`, `Tail` incomparable with MIN, `Short ∧ Tail`
strictly stronger than MIN, combined error equivalent. -/
theorem negMoll_strictness_summary :
    (∀ short tail W : Nat → Rat, ∀ a b : Rat,
        NegMoll short tail W a b → ShortMoment short W a)
      ∧ (∀ short tail W : Nat → Rat, ∀ a b : Rat,
        NegMoll short tail W a b → TailClause tail W b)
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa _a b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ TailClause tail W b ∧ ¬ MIN L W)
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa a _b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ ShortMoment short W a ∧ ¬ MIN L W)
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa a b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ MIN L W ∧ ¬ NegMoll short tail W a b) := by
  obtain ⟨L, main, short, tail, W, kappa, a, b,
    hd, hm, ht, -, hmin⟩ := tail_alone_not_implies_min
  obtain ⟨L', main', short', tail', W', kappa', a', b',
    hd', hm', hs', -, hmin'⟩ := short_alone_not_implies_min
  obtain ⟨L'', main'', short'', tail'', W'', kappa'', -,
    a'', b'', hd'', hm'', hmin'', -, -, -, hnm⟩ :=
    min_not_implies_short
  exact ⟨fun _ _ _ _ _ h => h.1, fun _ _ _ _ _ h => h.2,
    ⟨L, main, short, tail, W, kappa, a, b, hd, hm, ht, hmin⟩,
    ⟨L', main', short', tail', W', kappa', a', b',
      hd', hm', hs', hmin'⟩,
    ⟨L'', main'', short'', tail'', W'', kappa'', a'', b'',
      hd'', hm'', hmin'', hnm⟩⟩

/-! ## 4. mu4+ (prescribed windows) ⇒ MIN; MIN ⇏ mu4+ -/

/-- **mu4+ ⇒ MIN** at the window margin `c`: the finite
Markov step (FourthMoment.window_all_le_of_mu4plus_lt)
forces every window value, in particular `L N / W N`,
below `-c`.  Conditional only; mu4+ is OPEN. -/
theorem min_of_mu4Plus {L W : Nat → Rat}
    {win : Nat → List Rat} (h : Mu4Plus L W win) :
    MIN L W := by
  obtain ⟨m, c, hc, hcm, N0, hwin⟩ := h
  refine ⟨c, hc, N0, fun N hN hev => ?_⟩
  obtain ⟨mu, hlen, hmean, hposlen, hmu4, hMem, hW⟩ :=
    hwin N hN hev
  have hle := DyasFourthMoment.window_all_le_of_mu4plus_lt
    hlen hmean hcm hposlen hmu4 (L N / W N) hMem
  have hWne : W N ≠ 0 := by grind
  have hmul : 0 ≤ (-c - L N / W N) * W N :=
    Rat.mul_nonneg (by grind) (by grind)
  have heq : (-c - L N / W N) * W N = -c * W N - L N := by grind
  grind

/-- MIN does NOT imply mu4+ for prescribed windows:
`L ≡ -1`, `W ≡ 1` satisfies MIN at margin `1`, but every
prescribed window is `[-1, 100]`, whose mean is forced to
`99/2`, incompatible with a located mean `mu ≤ -m < 0`.
The prescribed-window content (covering, mean location,
moment bound) is exactly the extra strength over MIN. -/
theorem min_not_implies_mu4Plus_prescribed :
    MIN (fun _ => -1) (fun _ => 1)
      ∧ ¬ Mu4Plus (fun _ => -1) (fun _ => 1)
          (fun _ => [-1, 100]) := by
  refine ⟨min_const_neg, ?_⟩
  rintro ⟨m, c, hc, hcm, N0, hwin⟩
  obtain ⟨mu, hlen, hmean, -, -, -, -⟩ :=
    hwin (2 * N0) (by omega) (by omega)
  simp [DyasFourthMoment.sumRat] at hlen
  grind

/-- Singleton collapse: with freely chosen windows
`win N = [L N / W N]`, MIN (plus positive scale) DOES
imply mu4+.  So the separation above is entirely the
prescribed-window requirement; an analytic mu4+ statement
that lets the window depend on the point in this way
would be MIN restated, not an input. -/
theorem mu4Plus_singleton_of_min {L W : Nat → Rat}
    (hW : ∀ N, 0 < W N) (hmin : MIN L W) :
    Mu4Plus L W (fun N => [L N / W N]) := by
  obtain ⟨c0, hc0, N0, h⟩ := hmin
  refine ⟨c0, c0 / 2, by grind, by grind, N0,
    fun N hN hev => ?_⟩
  have hle := h N hN hev
  have hWN := hW N
  have hdiv : L N / W N ≤ -c0 := by
    by_cases hd : L N / W N ≤ -c0
    · exact hd
    · exfalso
      have hpos : (0 : Rat) < (L N / W N + c0) * W N :=
        Rat.mul_pos (by grind) hWN
      have heq : (L N / W N + c0) * W N = L N + c0 * W N := by
        grind
      grind
  refine ⟨L N / W N, ?_, hdiv, by simp, ?_, by simp, hWN⟩
  · simp only [List.length_cons, List.length_nil,
      DyasFourthMoment.sumRat]
    push_cast
    grind
  · have hmu4 : DyasFourthMoment.mu4plus (L N / W N)
        [L N / W N] = 0 := by
      simp only [DyasFourthMoment.mu4plus,
        DyasFourthMoment.deviations, DyasFourthMoment.sumPos4,
        DyasFourthMoment.sumRat, DyasFourthMoment.posPart,
        List.map_cons, List.map_nil, List.length_cons,
        List.length_nil]
      grind
    rw [hmu4]
    have hlen1 : (([L N / W N].length : Nat) : Rat) = 1 := by
      simp
    rw [hlen1]
    have hpos : (0 : Rat) < (c0 - c0 / 2) ^ 4 := by
      have h1 : (0 : Rat) < c0 - c0 / 2 := by grind
      have h2 : (c0 - c0 / 2) ^ 4
          = ((c0 - c0 / 2) * (c0 - c0 / 2))
            * ((c0 - c0 / 2) * (c0 - c0 / 2)) := by grind
      rw [h2]
      exact Rat.mul_pos (Rat.mul_pos h1 h1) (Rat.mul_pos h1 h1)
    grind

/-- mu4+ strictness summary: mu4+ on prescribed windows
implies MIN, MIN does not imply mu4+ for arbitrary
prescribed windows, but MIN does imply mu4+ for singleton
windows.  Strictly stronger exactly through prescription. -/
theorem mu4Plus_strictness_summary :
    (∀ L W : Nat → Rat, ∀ win : Nat → List Rat,
        Mu4Plus L W win → MIN L W)
      ∧ ¬ (∀ L W : Nat → Rat, ∀ win : Nat → List Rat,
        MIN L W → Mu4Plus L W win)
      ∧ (∀ L W : Nat → Rat, (∀ N, 0 < W N) → MIN L W →
        Mu4Plus L W (fun N => [L N / W N])) := by
  refine ⟨fun _ _ _ h => min_of_mu4Plus h, ?_,
    fun _ _ hW hmin => mu4Plus_singleton_of_min hW hmin⟩
  intro hall
  exact min_not_implies_mu4Plus_prescribed.2
    (hall _ _ _ min_not_implies_mu4Plus_prescribed.1)

/-! ## 5. One-sided vs two-sided fourth moment (finite) -/

/-- Two-sided normalised fourth moment about `mu`. -/
def mu4two (mu : Rat) (fs : List Rat) : Rat :=
  DyasFourthMoment.sumRat
    ((DyasFourthMoment.deviations mu fs).map (fun e => e ^ 4))
    / (fs.length : Rat)

theorem posPart_pow4_le (e : Rat) :
    (DyasFourthMoment.posPart e) ^ 4 ≤ e ^ 4 := by
  unfold DyasFourthMoment.posPart
  split
  · grind
  · have hsq : (0 : Rat) ≤ e * e := by
      by_cases h : 0 ≤ e
      · exact Rat.mul_nonneg h h
      · have := Rat.mul_nonneg (show (0 : Rat) ≤ -e by grind)
          (show (0 : Rat) ≤ -e by grind)
        grind
    have h4 : e ^ 4 = (e * e) * (e * e) := by grind
    have h0 : ((0 : Rat)) ^ 4 = 0 := by grind
    rw [h4, h0]
    exact Rat.mul_nonneg hsq hsq

theorem sumPos4_le_sum_pow4 (es : List Rat) :
    DyasFourthMoment.sumPos4 es
      ≤ DyasFourthMoment.sumRat (es.map (fun e => e ^ 4)) := by
  induction es with
  | nil => simp [DyasFourthMoment.sumPos4,
      DyasFourthMoment.sumRat]
  | cons x xs ih =>
    simp only [DyasFourthMoment.sumPos4, List.map_cons,
      DyasFourthMoment.sumRat] at ih ⊢
    have hx := posPart_pow4_le x
    grind

/-- One-sided is weaker: `mu4plus ≤ mu4two` on any nonempty
window.  A two-sided bound implies the one-sided bound at
the same threshold; MIN needs only the one-sided form. -/
theorem mu4plus_le_mu4two {mu : Rat} {fs : List Rat}
    (hfs : 0 < fs.length) :
    DyasFourthMoment.mu4plus mu fs ≤ mu4two mu fs := by
  unfold DyasFourthMoment.mu4plus mu4two
  have hM : (0 : Rat) < (fs.length : Rat) :=
    DyasFourthMoment.natCast_pos_of_pos hfs
  have hle := sumPos4_le_sum_pow4
    (DyasFourthMoment.deviations mu fs)
  have hdiff : (0 : Rat) ≤
      (DyasFourthMoment.sumRat
          ((DyasFourthMoment.deviations mu fs).map
            (fun e => e ^ 4))
        - DyasFourthMoment.sumPos4
            (DyasFourthMoment.deviations mu fs))
        / (fs.length : Rat) := by
    exact div_nonneg_of_nonneg hM (by grind)
  have heq : DyasFourthMoment.sumRat
        ((DyasFourthMoment.deviations mu fs).map
          (fun e => e ^ 4)) / (fs.length : Rat)
      - DyasFourthMoment.sumPos4
          (DyasFourthMoment.deviations mu fs)
          / (fs.length : Rat)
      = (DyasFourthMoment.sumRat
            ((DyasFourthMoment.deviations mu fs).map
              (fun e => e ^ 4))
          - DyasFourthMoment.sumPos4
              (DyasFourthMoment.deviations mu fs))
          / (fs.length : Rat) := by grind
  grind

/-- Strictness, finite: window `[-2]` at centre `0` has
`mu4plus = 0` but `mu4two = 16`.  One-sided control does
not imply two-sided control at any threshold below `16`;
the negative side is invisible to `mu4+`, by design. -/
theorem mu4plus_strictly_weaker :
    DyasFourthMoment.mu4plus 0 [-2] = 0
      ∧ mu4two 0 [-2] = 16 := by
  constructor <;>
    simp [DyasFourthMoment.mu4plus, mu4two,
      DyasFourthMoment.deviations, DyasFourthMoment.sumPos4,
      DyasFourthMoment.sumRat, DyasFourthMoment.posPart] <;>
    grind

/-! ## 6. The lattice, packaged

Modulo exact decomposition + main-term identification
(and prescribed windows for mu4+), abstractly:

    NEG-MOLL (fixed split)  ⇒  combined = MISS-SPEC  ⟺  MIN
    mu4+ (prescribed)       ⇒  MIN,  strictly
    Short alone, Tail alone: incomparable with MIN

No arrow into MIN from a single clause; no arrow out of
MIN into a single clause, the conjunction, or prescribed
mu4+.  Every hypothesis remains OPEN. -/

theorem strength_lattice_summary :
    -- MISS-SPEC ⟺ MIN modulo main term (same margin)
    (∀ L main E W : Nat → Rat, ∀ kappa c : Rat,
        (∀ N, L N = main N + E N) → MainIdentified main W kappa →
        (MissSpec E W kappa c ↔ MinAtMargin L W c))
      -- NEG-MOLL ⇒ MIN given decomposition/main/allowances
      ∧ (∀ L main short tail W : Nat → Rat,
          ∀ kappa c a b : Rat, 0 < c →
          (∀ N, L N = main N + short N + tail N) →
          MainTermBound main W kappa → (∀ N, 0 ≤ W N) →
          a + b = kappa - c → NegMoll short tail W a b →
          MIN L W)
      -- mu4+ (prescribed) ⇒ MIN, strictly
      ∧ (∀ L W : Nat → Rat, ∀ win : Nat → List Rat,
          Mu4Plus L W win → MIN L W)
      ∧ ¬ (∀ L W : Nat → Rat, ∀ win : Nat → List Rat,
          MIN L W → Mu4Plus L W win)
      -- neither clause alone implies MIN; MIN implies neither
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa _a b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ TailClause tail W b ∧ ¬ MIN L W)
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa a _b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ ShortMoment short W a ∧ ¬ MIN L W)
      ∧ (∃ L main short tail W : Nat → Rat, ∃ kappa a b : Rat,
          (∀ N, L N = main N + short N + tail N)
            ∧ MainIdentified main W kappa
            ∧ MIN L W ∧ ¬ NegMoll short tail W a b) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := negMoll_strictness_summary
  obtain ⟨h6, h7, -⟩ := mu4Plus_strictness_summary
  exact ⟨fun _ _ _ _ _ _ hd hm => missSpec_iff_minAtMargin hd hm,
    fun _ _ _ _ _ _ _ _ _ hc hd hm hW hab h =>
      min_of_negMoll hc hd hm hW hab h,
    h6, h7, h3, h4, h5⟩

/-! ## 7. Axiom audit (expected: standard axioms only —
    propext, Classical.choice, Quot.sound — or subsets/none;
    no sorryAx) -/

#print axioms missSpec_iff_minAtMargin
#print axioms missSpecExists_iff_min
#print axioms combined_of_negMoll
#print axioms minAtMargin_of_negMoll
#print axioms min_of_negMoll
#print axioms combined_iff_minAtMargin
#print axioms tailClause_of_min_of_short_lower
#print axioms tail_alone_not_implies_min
#print axioms short_alone_not_implies_min
#print axioms min_not_implies_short
#print axioms min_not_implies_tail
#print axioms min_no_short_allowance
#print axioms negMoll_strictness_summary
#print axioms min_of_mu4Plus
#print axioms min_not_implies_mu4Plus_prescribed
#print axioms mu4Plus_singleton_of_min
#print axioms mu4Plus_strictness_summary
#print axioms mu4plus_le_mu4two
#print axioms mu4plus_strictly_weaker
#print axioms strength_lattice_summary

end DyasDirective17
