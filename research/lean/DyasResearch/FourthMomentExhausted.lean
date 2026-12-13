/-
  FourthMomentExhausted.lean — DYAS fourth-moment engine, exhausted
  finite/rational form.  Core Lean 4.36, no Mathlib.  Standalone:
      cd ~/workspace/dyas/research/lean
      ~/.elan/bin/lean FourthMomentExhausted.lean

  WHAT IS PROVED HERE (all finite, all rational, kernel-checked):
  exact centred fourth-moment expansions (raw-moment form, centre-shift
  form, phase-centre form); the quadruple-sum form of a fourth power
  and its decomposition into the 15 equality patterns of the four
  indices, grouped by partition shape (4 / 3+1 / 2+2 / 2+1+1 /
  1+1+1+1), with diagonal/off-diagonal split and explicit diagonal and
  two-pair (Wick) evaluations; the correlation form
  sum_N (sum_p A N p)^4 as a quadruple sum over p1,p2,p3,p4 of
  sum_N prod_i A N p_i, pattern by pattern; centring comparisons
  (one-sided <= two-sided, two-sided = positive + negative parts,
  one-sided monotonicity in the centre, phase centres, drift shadow,
  sup^2 * mu2 interpolation, mu2^2 <= M * mu4); exceptional-set
  counting (Markov, union bound, complement, threshold monotonicity);
  and the finite implication chain
      fourth-moment bound + located centre
        => pointwise bound f N <= -c on the window   (finite MIN)
        => c * W N <= G N - S N and c * W N <= G N   (quant. Goldbach)
  given L = S - G, S >= 0, f = L / W.

  WHAT IS NOT PROVED: the analytic estimate itself.  A bound of the
  shape mu4plus = o(1/M) (in the notes: mu4 << x^(-1-eta) on dyadic
  windows, fourth-moment-theory.md) is OPEN.  It appears below only
  as an explicit hypothesis parameter (`Mu4Bound`,
  `AnalyticMu4Hypothesis`, `PhaseMu4Hypothesis`) of conditional
  theorems.  MIN and Goldbach are not proved; only the finite
  implication from such a bound is.  Companion file
  FourthMoment.lean proves the Markov/window core in list-of-values
  form; this file is self-contained and does not import it.
-/

namespace DyasFourthMomentExhausted

/-! ## 0. Finite sums over a list of indices -/

/-- Sum of `f` over a finite list of indices (rationals throughout:
core Lean has no usable reals). -/
def sumOver {α : Type} : List α -> (α -> Rat) -> Rat
  | [], _ => 0
  | x :: xs, f => f x + sumOver xs f

theorem sumOver_nil {α : Type} (f : α -> Rat) : sumOver [] f = 0 := rfl

theorem sumOver_cons {α : Type} (x : α) (xs : List α) (f : α -> Rat) :
    sumOver (x :: xs) f = f x + sumOver xs f := rfl

theorem sumOver_congr {α : Type} {xs : List α} {f g : α -> Rat}
    (h : ∀ x ∈ xs, f x = g x) : sumOver xs f = sumOver xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      rw [sumOver_cons, sumOver_cons,
        h x (by simp), ih (fun y hy => h y (List.mem_cons_of_mem x hy))]

theorem sumOver_congr_all {α : Type} {xs : List α} {f g : α -> Rat}
    (h : ∀ x, f x = g x) : sumOver xs f = sumOver xs g :=
  sumOver_congr (fun x _ => h x)

theorem sumOver_add {α : Type} (xs : List α) (f g : α -> Rat) :
    sumOver xs (fun x => f x + g x) = sumOver xs f + sumOver xs g := by
  induction xs with
  | nil => show (0 : Rat) = 0 + 0; grind
  | cons x xs ih => simp only [sumOver_cons, ih]; grind

theorem sumOver_sub {α : Type} (xs : List α) (f g : α -> Rat) :
    sumOver xs (fun x => f x - g x) = sumOver xs f - sumOver xs g := by
  induction xs with
  | nil => show (0 : Rat) = 0 - 0; grind
  | cons x xs ih => simp only [sumOver_cons, ih]; grind

theorem sumOver_mul_left {α : Type} (xs : List α) (c : Rat)
    (f : α -> Rat) :
    sumOver xs (fun x => c * f x) = c * sumOver xs f := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih => simp only [sumOver_cons, ih]; grind

theorem sumOver_mul_right {α : Type} (xs : List α) (c : Rat)
    (f : α -> Rat) :
    sumOver xs (fun x => f x * c) = sumOver xs f * c := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih => simp only [sumOver_cons, ih]; grind

theorem sumOver_const {α : Type} (xs : List α) (c : Rat) :
    sumOver xs (fun _ => c) = (xs.length : Rat) * c := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
      simp only [sumOver_cons, ih, List.length_cons]
      push_cast
      grind

theorem sumOver_zero {α : Type} (xs : List α) :
    sumOver xs (fun _ => 0) = 0 := by
  rw [sumOver_const]; grind

theorem sumOver_eq_zero_of_forall {α : Type} {xs : List α}
    {f : α -> Rat} (h : ∀ x ∈ xs, f x = 0) : sumOver xs f = 0 := by
  rw [sumOver_congr h, sumOver_zero]

theorem sumOver_nonneg {α : Type} {xs : List α} {f : α -> Rat}
    (h : ∀ x ∈ xs, 0 <= f x) : 0 <= sumOver xs f := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
      rw [sumOver_cons]
      have hx := h x (by simp)
      have hxs := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
      grind

theorem sumOver_le_sumOver {α : Type} {xs : List α} {f g : α -> Rat}
    (h : ∀ x ∈ xs, f x <= g x) : sumOver xs f <= sumOver xs g := by
  induction xs with
  | nil => simp [sumOver]
  | cons x xs ih =>
      rw [sumOver_cons, sumOver_cons]
      have hx := h x (by simp)
      have hxs := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
      grind

/-- A single term is bounded by the sum of nonnegative terms
(the finite `sup^4 <= M * mu4plus` step, without roots). -/
theorem term_le_sumOver {α : Type} {xs : List α} {f : α -> Rat}
    {x : α} (hx : x ∈ xs) (h : ∀ y ∈ xs, 0 <= f y) :
    f x <= sumOver xs f := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
      rw [sumOver_cons]
      rcases List.mem_cons.mp hx with rfl | hx
      · have := sumOver_nonneg (fun z hz => h z (List.mem_cons_of_mem _ hz))
        grind
      · have hterm := ih hx (fun z hz => h z (List.mem_cons_of_mem y hz))
        have hy := h y (by simp)
        grind

/-- Fubini for finite sums. -/
theorem sumOver_swap {α β : Type} (xs : List α) (ys : List β)
    (F : α -> β -> Rat) :
    sumOver xs (fun x => sumOver ys (F x))
      = sumOver ys (fun y => sumOver xs (fun x => F x y)) := by
  induction xs with
  | nil => simp [sumOver, sumOver_zero]
  | cons x xs ih =>
      rw [sumOver_cons, ih]
      exact (sumOver_add ys (F x)
        (fun y => sumOver xs (fun x' => F x' y))).symm

/-- Pulling a condition independent of the summation index out. -/
theorem sumOver_ite_const {α : Type} (xs : List α) (P : Prop)
    [Decidable P] (f : α -> Rat) :
    sumOver xs (fun x => if P then f x else 0)
      = if P then sumOver xs f else 0 := by
  by_cases hP : P <;> simp [hP, sumOver_zero]

/-- Indicator collapse on a duplicate-free index list:
`sum_{q in Is} [p = q] F q = [p in Is] F p`. -/
theorem sumOver_indicator_mem {Is : List Nat} (hnd : Is.Nodup)
    (p : Nat) (F : Nat -> Rat) :
    sumOver Is (fun q => if p = q then F q else 0)
      = if p ∈ Is then F p else 0 := by
  induction Is with
  | nil => simp [sumOver]
  | cons x xs ih =>
      rw [List.nodup_cons] at hnd
      rw [sumOver_cons, ih hnd.2]
      by_cases hpx : p = x
      · subst hpx
        simp [hnd.1]
        grind
      · have hmem : (p ∈ x :: xs) ↔ p ∈ xs := by
          simp [List.mem_cons, hpx]
        simp only [hpx, ite_false]
        by_cases hp : p ∈ xs <;> simp [hp, hmem] <;> grind

/-- Indicator collapse with a side condition independent of `q`. -/
theorem sumOver_indicator_and {Is : List Nat} (hnd : Is.Nodup)
    (p : Nat) (P : Prop) [Decidable P] (F : Nat -> Rat) :
    sumOver Is (fun q => if p = q ∧ P then F q else 0)
      = if p ∈ Is ∧ P then F p else 0 := by
  by_cases hP : P
  · have hcong : sumOver Is (fun q => if p = q ∧ P then F q else 0)
        = sumOver Is (fun q => if p = q then F q else 0) := by
      apply sumOver_congr_all
      intro q
      by_cases h : p = q <;> simp [h, hP]
    rw [hcong, sumOver_indicator_mem hnd]
    by_cases hp : p ∈ Is <;> simp [hp, hP]
  · have hzero : sumOver Is (fun q => if p = q ∧ P then F q else 0) = 0 := by
      apply sumOver_eq_zero_of_forall
      intro q _
      simp [hP]
    rw [hzero]
    simp [hP]

theorem natCast_pos_of_pos {n : Nat} (h : 0 < n) :
    (0 : Rat) < (n : Rat) := by
  induction n with
  | zero => omega
  | succ n _ => simp; grind

theorem natCast_nonneg (n : Nat) : (0 : Rat) <= (n : Rat) := by
  cases n with
  | zero => simp
  | succ n => have := natCast_pos_of_pos (Nat.succ_pos n); grind

/-! ## 1. Positive part and fourth powers -/

/-- Positive part `(e)_+ = max(e, 0)`. -/
def posPart (e : Rat) : Rat := if 0 <= e then e else 0

theorem posPart_nonneg (e : Rat) : 0 <= posPart e := by
  unfold posPart; split <;> grind

theorem posPart_of_nonneg {e : Rat} (h : 0 <= e) : posPart e = e := by
  unfold posPart; simp [h]

theorem posPart_of_nonpos {e : Rat} (h : e <= 0) : posPart e = 0 := by
  unfold posPart
  by_cases h0 : 0 <= e
  · have : e = 0 := by grind
    simp [this]
  · simp [h0]

theorem posPart_le_of_le {a b : Rat} (h : a <= b) :
    posPart a <= posPart b := by
  unfold posPart
  split <;> split <;> grind

theorem sq_nonneg (a : Rat) : 0 <= a ^ 2 := by
  by_cases h : 0 <= a
  · have e : a ^ 2 = a * a := by grind
    rw [e]; exact Rat.mul_nonneg h h
  · have e : a ^ 2 = (-a) * (-a) := by grind
    rw [e]; exact Rat.mul_nonneg (by grind) (by grind)

theorem pow4_nonneg (a : Rat) : 0 <= a ^ 4 := by
  have e : a ^ 4 = (a ^ 2) * (a ^ 2) := by grind
  rw [e]; exact Rat.mul_nonneg (sq_nonneg a) (sq_nonneg a)

theorem pow4_pos_of_pos {a : Rat} (h : 0 < a) : 0 < a ^ 4 := by
  have e : a ^ 4 = (a * a) * (a * a) := by grind
  rw [e]
  exact Rat.mul_pos (Rat.mul_pos h h) (Rat.mul_pos h h)

/-- Strict monotonicity of `x |-> x^4` on `[0, ∞)`, by factorisation. -/
theorem pow4_lt_pow4_of_nonneg_lt {a b : Rat} (ha : 0 <= a) (h : a < b) :
    a ^ 4 < b ^ 4 := by
  have hb : 0 < b := by grind
  have hb0 : (0 : Rat) <= b := by grind
  have t1 : 0 <= b ^ 2 * a := by
    have e : b ^ 2 * a = (b * b) * a := by grind
    rw [e]; exact Rat.mul_nonneg (Rat.mul_nonneg hb0 hb0) ha
  have t2 : 0 <= b * a ^ 2 := by
    have e : b * a ^ 2 = b * (a * a) := by grind
    rw [e]; exact Rat.mul_nonneg hb0 (Rat.mul_nonneg ha ha)
  have t3 : 0 <= a ^ 3 := by
    have e : a ^ 3 = (a * a) * a := by grind
    rw [e]; exact Rat.mul_nonneg (Rat.mul_nonneg ha ha) ha
  have t4 : 0 < b ^ 3 := by
    have e : b ^ 3 = b * b * b := by grind
    rw [e]; exact Rat.mul_pos (Rat.mul_pos hb hb) hb
  have hpos : 0 < (b - a) * (b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) :=
    Rat.mul_pos (by grind) (by grind)
  have hfact : b ^ 4 - a ^ 4
      = (b - a) * (b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) := by grind
  grind

theorem pow4_le_pow4_of_nonneg_le {a b : Rat} (ha : 0 <= a) (h : a <= b) :
    a ^ 4 <= b ^ 4 := by
  by_cases hab : a = b
  · subst hab; grind
  · have := pow4_lt_pow4_of_nonneg_lt ha (show a < b by grind)
    grind

/-- One-sided fourth power is dominated by the two-sided one. -/
theorem posPart_pow4_le (e : Rat) : (posPart e) ^ 4 <= e ^ 4 := by
  by_cases h : 0 <= e
  · rw [posPart_of_nonneg h]
    grind
  · rw [posPart_of_nonpos (by grind : e <= 0)]
    have h0 : (0 : Rat) ^ 4 = 0 := by grind
    rw [h0]
    exact pow4_nonneg e

/-- Two-sided fourth power splits into positive and negative parts:
`e^4 = (e)_+^4 + (-e)_+^4`. -/
theorem pow4_eq_pos_add_neg (e : Rat) :
    e ^ 4 = (posPart e) ^ 4 + (posPart (-e)) ^ 4 := by
  by_cases h : 0 <= e
  · rw [posPart_of_nonneg h, posPart_of_nonpos (by grind : -e <= 0)]
    grind
  · rw [posPart_of_nonpos (by grind : e <= 0),
      posPart_of_nonneg (by grind : (0 : Rat) <= -e)]
    grind

/-- Multiplying an inequality by a nonnegative factor. -/
theorem mul_le_mul_of_nonneg_right {a b c : Rat} (h : a <= b)
    (hc : 0 <= c) : a * c <= b * c := by
  have h1 : 0 <= (b - a) * c := Rat.mul_nonneg (by grind) hc
  grind

theorem mul_le_mul_of_nonneg_left {a b c : Rat} (h : a <= b)
    (hc : 0 <= c) : c * a <= c * b := by
  have h1 : 0 <= c * (b - a) := Rat.mul_nonneg hc (by grind)
  grind

/-! ## 2. Moment sums: two-sided, one-sided, phase-centred

`Ns` is the window (list of indices `N`), `f N` the normalised
quantity (in the notes `f(N) = Lscript(N)/W(N)`), `mu` a constant
centre (window mean or heuristic limit `f0`), `m N` a phase-dependent
local centre.  All sums are unnormalised; divide by `M = Ns.length`
for the normalised moments `mu4`, `mu4plus` of the notes. -/

/-- Raw power sum `sum_N (f N)^k`. -/
def rawPowSum {α : Type} (Ns : List α) (f : α -> Rat) (k : Nat) : Rat :=
  sumOver Ns (fun N => (f N) ^ k)

/-- Two-sided centred power sum `sum_N (f N - mu)^k`. -/
def centredPowSum {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) (k : Nat) : Rat :=
  sumOver Ns (fun N => (f N - mu) ^ k)

/-- One-sided centred power sum `sum_N ((f N - mu)_+)^k`. -/
def oneSidedPowSum {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) (k : Nat) : Rat :=
  sumOver Ns (fun N => (posPart (f N - mu)) ^ k)

/-- Two-sided phase-centred power sum `sum_N (f N - m N)^k`. -/
def phasePowSum {α : Type} (Ns : List α) (f m : α -> Rat)
    (k : Nat) : Rat :=
  sumOver Ns (fun N => (f N - m N) ^ k)

/-- One-sided phase-centred power sum `sum_N ((f N - m N)_+)^k`. -/
def phaseOneSidedPowSum {α : Type} (Ns : List α) (f m : α -> Rat)
    (k : Nat) : Rat :=
  sumOver Ns (fun N => (posPart (f N - m N)) ^ k)

/-- Normalised one-sided fourth moment `mu4plus = (1/M) sum (f-mu)_+^4`. -/
def mu4plusNorm {α : Type} (Ns : List α) (f : α -> Rat) (mu : Rat) :
    Rat :=
  oneSidedPowSum Ns f mu 4 / (Ns.length : Rat)

/-- Normalised two-sided fourth moment `mu4 = (1/M) sum (f-mu)^4`. -/
def mu4Norm {α : Type} (Ns : List α) (f : α -> Rat) (mu : Rat) : Rat :=
  centredPowSum Ns f mu 4 / (Ns.length : Rat)

theorem oneSidedPowSum_nonneg {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) : 0 <= oneSidedPowSum Ns f mu 4 :=
  sumOver_nonneg (fun _N _ => pow4_nonneg _)

theorem centredPowSum4_nonneg {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) : 0 <= centredPowSum Ns f mu 4 :=
  sumOver_nonneg (fun _N _ => pow4_nonneg _)

theorem phaseOneSidedPowSum_nonneg {α : Type} (Ns : List α)
    (f m : α -> Rat) : 0 <= phaseOneSidedPowSum Ns f m 4 :=
  sumOver_nonneg (fun _N _ => pow4_nonneg _)

/-! ## 3. Exact expansions of the centred fourth moment -/

/-- Binomial expansion of one centred fourth power. -/
theorem centred_pow4_expand (x mu : Rat) :
    (x - mu) ^ 4
      = x ^ 4 - 4 * mu * x ^ 3 + 6 * mu ^ 2 * x ^ 2
        - 4 * mu ^ 3 * x + mu ^ 4 := by grind

/-- **Exact expansion, raw-moment form:**
`sum_N (f N - mu)^4 = S4 - 4 mu S3 + 6 mu^2 S2 - 4 mu^3 S1 + M mu^4`
with `Sk = sum_N (f N)^k`, `M = Ns.length`.  No approximation; this is
the identity whose five terms must cancel in any analytic evaluation
(fourth-moment-theory.md §4, centring cancellation scale). -/
theorem centred4_expansion_raw {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    centredPowSum Ns f mu 4
      = rawPowSum Ns f 4 - 4 * mu * rawPowSum Ns f 3
        + 6 * mu ^ 2 * rawPowSum Ns f 2
        - 4 * mu ^ 3 * rawPowSum Ns f 1
        + (Ns.length : Rat) * mu ^ 4 := by
  unfold centredPowSum rawPowSum
  rw [sumOver_congr_all (fun N => centred_pow4_expand (f N) mu)]
  rw [sumOver_add, sumOver_sub, sumOver_add, sumOver_sub]
  rw [sumOver_mul_left, sumOver_mul_left, sumOver_mul_left,
    sumOver_const]
  grind

/-- First centred moment: `sum_N (f N - mu) = S1 - M mu`. -/
theorem centred1_eq {α : Type} (Ns : List α) (f : α -> Rat) (mu : Rat) :
    centredPowSum Ns f mu 1
      = rawPowSum Ns f 1 - (Ns.length : Rat) * mu := by
  unfold centredPowSum rawPowSum
  have hcong : sumOver Ns (fun N => (f N - mu) ^ 1)
      = sumOver Ns (fun N => f N - mu) :=
    sumOver_congr_all (fun N => by grind)
  rw [hcong, sumOver_sub, sumOver_const]
  have hraw : sumOver Ns (fun N => (f N) ^ 1) = sumOver Ns f :=
    sumOver_congr_all (fun N => by grind)
  rw [hraw]

/-- If `mu` is the window mean (`M * mu = S1`), first centred moment
vanishes. -/
theorem centred1_eq_zero_of_mean {α : Type} {Ns : List α} {f : α -> Rat}
    {mu : Rat} (hmean : (Ns.length : Rat) * mu = rawPowSum Ns f 1) :
    centredPowSum Ns f mu 1 = 0 := by
  rw [centred1_eq, ← hmean]; grind

/-- Mean-centred expansion: with `M * mu = S1`,
`sum (f-mu)^4 = S4 - 4 mu S3 + 6 mu^2 S2 - 3 M mu^4`. -/
theorem centred4_expansion_mean {α : Type} {Ns : List α} {f : α -> Rat}
    {mu : Rat} (hmean : (Ns.length : Rat) * mu = rawPowSum Ns f 1) :
    centredPowSum Ns f mu 4
      = rawPowSum Ns f 4 - 4 * mu * rawPowSum Ns f 3
        + 6 * mu ^ 2 * rawPowSum Ns f 2
        - 3 * (Ns.length : Rat) * mu ^ 4 := by
  rw [centred4_expansion_raw, ← hmean]; grind

/-- **Exact expansion, centre-shift form.**  With `t = mu - a`
(so `f - a = (f - mu) + t`):
`sum (f-a)^4 = C4 + 4 t C3 + 6 t^2 C2 + 4 t^3 C1 + M t^4`,
`Ck = sum (f-mu)^k`.  This is the unnormalised form of the relation
between `mu4` about `f0` and `mu4` about the window mean in
fourth-moment-theory.md §1 (there `a = f0`, `mu = fbar`, `t = ebar`). -/
theorem centred4_shift {α : Type} (Ns : List α) (f : α -> Rat)
    (mu a : Rat) :
    centredPowSum Ns f a 4
      = centredPowSum Ns f mu 4
        + 4 * (mu - a) * centredPowSum Ns f mu 3
        + 6 * (mu - a) ^ 2 * centredPowSum Ns f mu 2
        + 4 * (mu - a) ^ 3 * centredPowSum Ns f mu 1
        + (Ns.length : Rat) * (mu - a) ^ 4 := by
  unfold centredPowSum
  have hcong : sumOver Ns (fun N => (f N - a) ^ 4)
      = sumOver Ns (fun N => (f N - mu) ^ 4
          + 4 * (mu - a) * (f N - mu) ^ 3
          + 6 * (mu - a) ^ 2 * (f N - mu) ^ 2
          + 4 * (mu - a) ^ 3 * (f N - mu) ^ 1
          + (mu - a) ^ 4) :=
    sumOver_congr_all (fun N => by grind)
  rw [hcong, sumOver_add, sumOver_add, sumOver_add, sumOver_add]
  rw [sumOver_mul_left, sumOver_mul_left, sumOver_mul_left,
    sumOver_const]

/-- Shift form at the window mean (`C1 = 0`): the `t^3` term drops,
leaving `sum (f-a)^4 = C4 + 4 t C3 + 6 t^2 C2 + M t^4`.  In
particular the drift term `M t^4` is present in the two-sided moment
about any centre `a` displaced by `t` from the mean. -/
theorem centred4_shift_mean {α : Type} {Ns : List α} {f : α -> Rat}
    {mu : Rat} (hmean : (Ns.length : Rat) * mu = rawPowSum Ns f 1)
    (a : Rat) :
    centredPowSum Ns f a 4
      = centredPowSum Ns f mu 4
        + 4 * (mu - a) * centredPowSum Ns f mu 3
        + 6 * (mu - a) ^ 2 * centredPowSum Ns f mu 2
        + (Ns.length : Rat) * (mu - a) ^ 4 := by
  rw [centred4_shift, centred1_eq_zero_of_mean hmean]; grind

/-- Second-moment expansion (used for the variance identity below). -/
theorem centred2_expansion_raw {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    centredPowSum Ns f mu 2
      = rawPowSum Ns f 2 - 2 * mu * rawPowSum Ns f 1
        + (Ns.length : Rat) * mu ^ 2 := by
  unfold centredPowSum rawPowSum
  have hcong : sumOver Ns (fun N => (f N - mu) ^ 2)
      = sumOver Ns (fun N => (f N) ^ 2 - 2 * mu * (f N) ^ 1 + mu ^ 2) :=
    sumOver_congr_all (fun N => by grind)
  rw [hcong, sumOver_add, sumOver_sub, sumOver_mul_left, sumOver_const]

/-- **Exact expansion, phase-centre form.**  Writing the phase offset
`d N = m N - mu` from a constant centre `mu`, so
`f N - m N = (f N - mu) - d N`:
`sum (f-m)^4 = C4 - 4 sum (f-mu)^3 d + 6 sum (f-mu)^2 d^2
              - 4 sum (f-mu) d^3 + sum d^4`.
Phase centring removes the `sum d^4` drift/phase-variance term from
the moment only by moving it into the cross terms; nothing is free. -/
theorem phase4_expansion {α : Type} (Ns : List α) (f m : α -> Rat)
    (mu : Rat) :
    phasePowSum Ns f m 4
      = centredPowSum Ns f mu 4
        - 4 * sumOver Ns (fun N => (f N - mu) ^ 3 * (m N - mu))
        + 6 * sumOver Ns (fun N => (f N - mu) ^ 2 * (m N - mu) ^ 2)
        - 4 * sumOver Ns (fun N => (f N - mu) * (m N - mu) ^ 3)
        + sumOver Ns (fun N => (m N - mu) ^ 4) := by
  unfold phasePowSum centredPowSum
  have hcong : sumOver Ns (fun N => (f N - m N) ^ 4)
      = sumOver Ns (fun N => (f N - mu) ^ 4
          - 4 * ((f N - mu) ^ 3 * (m N - mu))
          + 6 * ((f N - mu) ^ 2 * (m N - mu) ^ 2)
          - 4 * ((f N - mu) * (m N - mu) ^ 3)
          + (m N - mu) ^ 4) :=
    sumOver_congr_all (fun N => by grind)
  rw [hcong, sumOver_add, sumOver_sub, sumOver_add, sumOver_sub]
  rw [sumOver_mul_left, sumOver_mul_left, sumOver_mul_left]

/-- Constant phase centre recovers the constant-centre moments. -/
theorem phaseOneSided_const {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    phaseOneSidedPowSum Ns f (fun _ => mu) 4
      = oneSidedPowSum Ns f mu 4 := rfl

theorem phasePowSum_const {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) (k : Nat) :
    phasePowSum Ns f (fun _ => mu) k = centredPowSum Ns f mu k := rfl

/-! ## 4. Quadruple sums and equality patterns

For an index list `Is` (the `p`-indices of the correlation expansion)
and a four-variable summand `F`, `quadSumFun Is F` is
`sum_{p1,p2,p3,p4 in Is} F p1 p2 p3 p4`.  The 15 set partitions of
`{1,2,3,4}` give the equality patterns; every quadruple lies in
exactly one. -/

/-- Quadruple sum over an index list. -/
def quadSumFun (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  sumOver Is (fun p1 => sumOver Is (fun p2 =>
    sumOver Is (fun p3 => sumOver Is (fun p4 => F p1 p2 p3 p4))))

/-- Quadruple sum restricted to an equality pattern `P`. -/
def quadSumWhere (Is : List Nat)
    (P : Nat -> Nat -> Nat -> Nat -> Prop)
    [∀ p1 p2 p3 p4, Decidable (P p1 p2 p3 p4)]
    (F : Nat -> Nat -> Nat -> Nat -> Rat) : Rat :=
  quadSumFun Is (fun p1 p2 p3 p4 => if P p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)

/-- Product quadruple sum `sum_{p1..p4} u p1 * u p2 * u p3 * u p4`. -/
def quadProdSum (Is : List Nat) (u : Nat -> Rat) : Rat :=
  quadSumFun Is (fun p1 p2 p3 p4 => u p1 * u p2 * u p3 * u p4)

theorem quadSumFun_congr {Is : List Nat}
    {F G : Nat -> Nat -> Nat -> Nat -> Rat}
    (h : ∀ p1 p2 p3 p4, F p1 p2 p3 p4 = G p1 p2 p3 p4) :
    quadSumFun Is F = quadSumFun Is G := by
  unfold quadSumFun
  apply sumOver_congr_all; intro p1
  apply sumOver_congr_all; intro p2
  apply sumOver_congr_all; intro p3
  apply sumOver_congr_all; intro p4
  exact h p1 p2 p3 p4

theorem quadSumFun_add (Is : List Nat)
    (F G : Nat -> Nat -> Nat -> Nat -> Rat) :
    quadSumFun Is (fun p1 p2 p3 p4 => F p1 p2 p3 p4 + G p1 p2 p3 p4)
      = quadSumFun Is F + quadSumFun Is G := by
  unfold quadSumFun
  rw [sumOver_congr_all (g := fun p1 =>
      sumOver Is (fun p2 => sumOver Is (fun p3 =>
        sumOver Is (fun p4 => F p1 p2 p3 p4)))
      + sumOver Is (fun p2 => sumOver Is (fun p3 =>
        sumOver Is (fun p4 => G p1 p2 p3 p4))))]
  · exact sumOver_add Is _ _
  · intro p1
    rw [sumOver_congr_all (g := fun p2 =>
        sumOver Is (fun p3 => sumOver Is (fun p4 => F p1 p2 p3 p4))
        + sumOver Is (fun p3 => sumOver Is (fun p4 => G p1 p2 p3 p4)))]
    · exact sumOver_add Is _ _
    · intro p2
      rw [sumOver_congr_all (g := fun p3 =>
          sumOver Is (fun p4 => F p1 p2 p3 p4)
          + sumOver Is (fun p4 => G p1 p2 p3 p4))]
      · exact sumOver_add Is _ _
      · intro p3
        exact sumOver_add Is _ _

/-- **Quadruple-sum form of a fourth power:**
`(sum_{p in Is} u p)^4 = sum_{p1,p2,p3,p4 in Is} u p1 u p2 u p3 u p4`.
This is the algebraic identity behind the correlation expansion
`sum_N Lscript(N)^4 = sum_{p1..p4} sum_N prod_i a_{N-p_i}`. -/
theorem quadProdSum_eq_pow4 (Is : List Nat) (u : Nat -> Rat) :
    quadProdSum Is u = (sumOver Is u) ^ 4 := by
  unfold quadProdSum quadSumFun
  have step4 : ∀ p1 p2 p3 : Nat,
      sumOver Is (fun p4 => u p1 * u p2 * u p3 * u p4)
        = (u p1 * u p2 * u p3) * (sumOver Is u) := by
    intro p1 p2 p3
    exact sumOver_mul_left Is _ u
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p2 =>
    sumOver_congr_all (fun p3 => step4 p1 p2 p3)))]
  have step3 : ∀ p1 p2 : Nat,
      sumOver Is (fun p3 => (u p1 * u p2 * u p3) * (sumOver Is u))
        = (u p1 * u p2 * (sumOver Is u)) * (sumOver Is u) := by
    intro p1 p2
    rw [sumOver_congr_all (fun p3 =>
      show (u p1 * u p2 * u p3) * (sumOver Is u) = (u p1 * u p2 * (sumOver Is u)) * u p3 by grind)]
    exact sumOver_mul_left Is _ u
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p2 =>
    step3 p1 p2))]
  have step2 : ∀ p1 : Nat,
      sumOver Is (fun p2 => (u p1 * u p2 * (sumOver Is u)) * (sumOver Is u))
        = (u p1 * (sumOver Is u) * (sumOver Is u)) * (sumOver Is u) := by
    intro p1
    rw [sumOver_congr_all (fun p2 =>
      show (u p1 * u p2 * (sumOver Is u)) * (sumOver Is u) = (u p1 * (sumOver Is u) * (sumOver Is u)) * u p2 by grind)]
    exact sumOver_mul_left Is _ u
  rw [sumOver_congr_all (fun p1 => step2 p1)]
  rw [sumOver_congr_all (fun p1 =>
    show (u p1 * (sumOver Is u) * (sumOver Is u)) * (sumOver Is u) = ((sumOver Is u) * (sumOver Is u) * (sumOver Is u)) * u p1 by grind)]
  rw [sumOver_mul_left]
  grind

/-! ### The 15 equality patterns -/

/-- Pattern `1234`: all equal (the diagonal). -/
def pat4 (p1 p2 p3 p4 : Nat) : Prop := p1 = p2 ∧ p1 = p3 ∧ p1 = p4
/-- Pattern `123|4`: triple plus single. -/
def pat123 (p1 p2 p3 p4 : Nat) : Prop := p1 = p2 ∧ p1 = p3 ∧ p1 ≠ p4
/-- Pattern `124|3`. -/
def pat124 (p1 p2 p3 p4 : Nat) : Prop := p1 = p2 ∧ p1 = p4 ∧ p1 ≠ p3
/-- Pattern `134|2`. -/
def pat134 (p1 p2 p3 p4 : Nat) : Prop := p1 = p3 ∧ p1 = p4 ∧ p1 ≠ p2
/-- Pattern `234|1`. -/
def pat234 (p1 p2 p3 p4 : Nat) : Prop := p2 = p3 ∧ p2 = p4 ∧ p1 ≠ p2
/-- Pattern `12|34`: two pairs (Wick pairing). -/
def pat12_34 (p1 p2 p3 p4 : Nat) : Prop := p1 = p2 ∧ p3 = p4 ∧ p1 ≠ p3
/-- Pattern `13|24`: two pairs. -/
def pat13_24 (p1 p2 p3 p4 : Nat) : Prop := p1 = p3 ∧ p2 = p4 ∧ p1 ≠ p2
/-- Pattern `14|23`: two pairs. -/
def pat14_23 (p1 p2 p3 p4 : Nat) : Prop := p1 = p4 ∧ p2 = p3 ∧ p1 ≠ p2
/-- Pattern `12|3|4`: one pair, two singles. -/
def pat12 (p1 p2 p3 p4 : Nat) : Prop :=
  p1 = p2 ∧ p1 ≠ p3 ∧ p1 ≠ p4 ∧ p3 ≠ p4
/-- Pattern `13|2|4`. -/
def pat13 (p1 p2 p3 p4 : Nat) : Prop :=
  p1 = p3 ∧ p1 ≠ p2 ∧ p1 ≠ p4 ∧ p2 ≠ p4
/-- Pattern `14|2|3`. -/
def pat14 (p1 p2 p3 p4 : Nat) : Prop :=
  p1 = p4 ∧ p1 ≠ p2 ∧ p1 ≠ p3 ∧ p2 ≠ p3
/-- Pattern `23|1|4`. -/
def pat23 (p1 p2 p3 p4 : Nat) : Prop :=
  p2 = p3 ∧ p1 ≠ p2 ∧ p1 ≠ p4 ∧ p2 ≠ p4
/-- Pattern `24|1|3`. -/
def pat24 (p1 p2 p3 p4 : Nat) : Prop :=
  p2 = p4 ∧ p1 ≠ p2 ∧ p1 ≠ p3 ∧ p2 ≠ p3
/-- Pattern `34|1|2`. -/
def pat34 (p1 p2 p3 p4 : Nat) : Prop :=
  p3 = p4 ∧ p1 ≠ p3 ∧ p1 ≠ p2 ∧ p3 ≠ p2
/-- Pattern `1|2|3|4`: all distinct. -/
def pat1111 (p1 p2 p3 p4 : Nat) : Prop :=
  p1 ≠ p2 ∧ p1 ≠ p3 ∧ p1 ≠ p4 ∧ p2 ≠ p3 ∧ p2 ≠ p4 ∧ p3 ≠ p4

instance (p1 p2 p3 p4 : Nat) : Decidable (pat4 p1 p2 p3 p4) := by
  unfold pat4; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat123 p1 p2 p3 p4) := by
  unfold pat123; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat124 p1 p2 p3 p4) := by
  unfold pat124; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat134 p1 p2 p3 p4) := by
  unfold pat134; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat234 p1 p2 p3 p4) := by
  unfold pat234; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat12_34 p1 p2 p3 p4) := by
  unfold pat12_34; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat13_24 p1 p2 p3 p4) := by
  unfold pat13_24; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat14_23 p1 p2 p3 p4) := by
  unfold pat14_23; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat12 p1 p2 p3 p4) := by
  unfold pat12; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat13 p1 p2 p3 p4) := by
  unfold pat13; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat14 p1 p2 p3 p4) := by
  unfold pat14; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat23 p1 p2 p3 p4) := by
  unfold pat23; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat24 p1 p2 p3 p4) := by
  unfold pat24; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat34 p1 p2 p3 p4) := by
  unfold pat34; infer_instance
instance (p1 p2 p3 p4 : Nat) : Decidable (pat1111 p1 p2 p3 p4) := by
  unfold pat1111; infer_instance

/-- Pointwise partition: each quadruple contributes its term to
exactly one of the 15 patterns. -/
theorem pattern_partition_pointwise (p1 p2 p3 p4 : Nat) (t : Rat) :
    t = (if pat4 p1 p2 p3 p4 then t else 0)
      + (if pat123 p1 p2 p3 p4 then t else 0)
      + (if pat124 p1 p2 p3 p4 then t else 0)
      + (if pat134 p1 p2 p3 p4 then t else 0)
      + (if pat234 p1 p2 p3 p4 then t else 0)
      + (if pat12_34 p1 p2 p3 p4 then t else 0)
      + (if pat13_24 p1 p2 p3 p4 then t else 0)
      + (if pat14_23 p1 p2 p3 p4 then t else 0)
      + (if pat12 p1 p2 p3 p4 then t else 0)
      + (if pat13 p1 p2 p3 p4 then t else 0)
      + (if pat14 p1 p2 p3 p4 then t else 0)
      + (if pat23 p1 p2 p3 p4 then t else 0)
      + (if pat24 p1 p2 p3 p4 then t else 0)
      + (if pat34 p1 p2 p3 p4 then t else 0)
      + (if pat1111 p1 p2 p3 p4 then t else 0) := by
  by_cases h12 : p1 = p2 <;> by_cases h13 : p1 = p3 <;>
    by_cases h14 : p1 = p4 <;> by_cases h23 : p2 = p3 <;>
    by_cases h24 : p2 = p4 <;> by_cases h34 : p3 = p4 <;>
    simp [pat4, pat123, pat124, pat134, pat234, pat12_34, pat13_24,
      pat14_23, pat12, pat13, pat14, pat23, pat24, pat34, pat1111,
      h12, h13, h14, h23, h24, h34] <;> grind

/-- **Index-configuration decomposition:** any quadruple sum splits
into the 15 equality-pattern sums. -/
theorem quadSumFun_eq_pattern_sum (Is : List Nat)
    (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    quadSumFun Is F
      = quadSumWhere Is pat4 F + quadSumWhere Is pat123 F
        + quadSumWhere Is pat124 F + quadSumWhere Is pat134 F
        + quadSumWhere Is pat234 F + quadSumWhere Is pat12_34 F
        + quadSumWhere Is pat13_24 F + quadSumWhere Is pat14_23 F
        + quadSumWhere Is pat12 F + quadSumWhere Is pat13 F
        + quadSumWhere Is pat14 F + quadSumWhere Is pat23 F
        + quadSumWhere Is pat24 F + quadSumWhere Is pat34 F
        + quadSumWhere Is pat1111 F := by
  unfold quadSumWhere
  rw [quadSumFun_congr (fun p1 p2 p3 p4 =>
    pattern_partition_pointwise p1 p2 p3 p4 (F p1 p2 p3 p4))]
  simp only [quadSumFun_add]

/-- Diagonal part of a quadruple sum (all four indices equal). -/
def diagQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is pat4 F

/-- Off-diagonal part (not all four indices equal). -/
def offDiagQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is (fun p1 p2 p3 p4 => ¬ pat4 p1 p2 p3 p4) F

/-- **Diagonal/off-diagonal split.** -/
theorem quadSumFun_eq_diag_add_offDiag (Is : List Nat)
    (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    quadSumFun Is F = diagQuad Is F + offDiagQuad Is F := by
  unfold diagQuad offDiagQuad quadSumWhere
  rw [quadSumFun_congr (G := fun p1 p2 p3 p4 =>
    (if pat4 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)
    + (if ¬ pat4 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0))]
  · exact quadSumFun_add Is _ _
  · intro p1 p2 p3 p4
    by_cases h : pat4 p1 p2 p3 p4 <;> simp [h] <;> grind

/-- Triple-plus-single part (`3+1`, four patterns). -/
def tripleQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is pat123 F + quadSumWhere Is pat124 F
    + quadSumWhere Is pat134 F + quadSumWhere Is pat234 F

/-- Two-pair part (`2+2`, three Wick pairings). -/
def twoPairQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is pat12_34 F + quadSumWhere Is pat13_24 F
    + quadSumWhere Is pat14_23 F

/-- Pair-plus-two-singles part (`2+1+1`, six patterns). -/
def pairQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is pat12 F + quadSumWhere Is pat13 F
    + quadSumWhere Is pat14 F + quadSumWhere Is pat23 F
    + quadSumWhere Is pat24 F + quadSumWhere Is pat34 F

/-- All-distinct part (`1+1+1+1`). -/
def distinctQuad (Is : List Nat) (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    Rat :=
  quadSumWhere Is pat1111 F

/-- **Decomposition by partition shape:**
`quad = diag(4) + triple(3+1) + two-pair(2+2) + pair(2+1+1)
        + distinct(1+1+1+1)`.  In the correlation expansion these are
respectively: the all-equal diagonal, the triple/single terms, the
Wick pairings, the pair-plus-singles terms, and the distinct-index
(prime-quadruplet / four-point Chowla) terms. -/
theorem quadSumFun_eq_shape_sum (Is : List Nat)
    (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    quadSumFun Is F
      = diagQuad Is F + tripleQuad Is F + twoPairQuad Is F
        + pairQuad Is F + distinctQuad Is F := by
  rw [quadSumFun_eq_pattern_sum]
  unfold diagQuad tripleQuad twoPairQuad pairQuad distinctQuad
  grind

/-! ### Explicit diagonal and two-pair evaluations -/

theorem ite_and_comm {A B : Prop} [Decidable A] [Decidable B]
    [Decidable (A ∧ B)] [Decidable (B ∧ A)] (t : Rat) :
    (if A ∧ B then t else 0) = (if B ∧ A then t else 0) := by
  by_cases hA : A <;> by_cases hB : B <;> simp [hA, hB]


/-- **Diagonal evaluation** (duplicate-free index list):
`sum_{p1=p2=p3=p4} F p1 p2 p3 p4 = sum_{p in Is} F p p p p`.
For the product summand this is `sum_p (u p)^4`; for the correlation
summand, `sum_p sum_N (A N p)^4` (see below). -/
theorem diagQuad_eq_sum {Is : List Nat} (hnd : Is.Nodup)
    (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    diagQuad Is F = sumOver Is (fun p => F p p p p) := by
  unfold diagQuad quadSumWhere quadSumFun
  have step4 : ∀ p1 p2 p3 : Nat,
      sumOver Is (fun p4 => if pat4 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)
        = if p1 ∈ Is ∧ (p1 = p2 ∧ p1 = p3) then F p1 p2 p3 p1 else 0 := by
    intro p1 p2 p3
    have hcong : sumOver Is (fun p4 =>
          if pat4 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)
        = sumOver Is (fun p4 =>
          if p1 = p4 ∧ (p1 = p2 ∧ p1 = p3) then F p1 p2 p3 p4 else 0) := by
      apply sumOver_congr_all
      intro p4
      unfold pat4
      by_cases h1 : p1 = p2 <;> by_cases h2 : p1 = p3 <;>
        by_cases h3 : p1 = p4 <;> simp [h1, h2, h3] <;>
        rw [ite_and_comm]
    rw [hcong]
    exact sumOver_indicator_and hnd p1 (p1 = p2 ∧ p1 = p3)
      (fun p4 => F p1 p2 p3 p4)
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p2 =>
    sumOver_congr_all (fun p3 => step4 p1 p2 p3)))]
  have step3 : ∀ p1 p2 : Nat,
      sumOver Is (fun p3 =>
          if p1 ∈ Is ∧ (p1 = p2 ∧ p1 = p3) then F p1 p2 p3 p1 else 0)
        = if p1 ∈ Is ∧ p1 = p2 then F p1 p2 p1 p1 else 0 := by
    intro p1 p2
    have hcong : sumOver Is (fun p3 =>
          if p1 ∈ Is ∧ (p1 = p2 ∧ p1 = p3) then F p1 p2 p3 p1 else 0)
        = sumOver Is (fun p3 =>
          if p1 = p3 ∧ (p1 ∈ Is ∧ p1 = p2) then F p1 p2 p3 p1 else 0) := by
      apply sumOver_congr_all
      intro p3
      by_cases h1 : p1 ∈ Is <;> by_cases h2 : p1 = p2 <;>
        by_cases h3 : p1 = p3 <;> simp [h1, h2, h3] <;>
        rw [ite_and_comm]
    rw [hcong, sumOver_indicator_and hnd p1 (p1 ∈ Is ∧ p1 = p2)
      (fun p3 => F p1 p2 p3 p1)]
    by_cases h1 : p1 ∈ Is <;> by_cases h2 : p1 = p2 <;> simp [h1, h2]
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p2 =>
    step3 p1 p2))]
  have step2 : ∀ p1 : Nat,
      sumOver Is (fun p2 =>
          if p1 ∈ Is ∧ p1 = p2 then F p1 p2 p1 p1 else 0)
        = if p1 ∈ Is then F p1 p1 p1 p1 else 0 := by
    intro p1
    have hcong : sumOver Is (fun p2 =>
          if p1 ∈ Is ∧ p1 = p2 then F p1 p2 p1 p1 else 0)
        = sumOver Is (fun p2 =>
          if p1 = p2 ∧ p1 ∈ Is then F p1 p2 p1 p1 else 0) := by
      apply sumOver_congr_all
      intro p2
      by_cases h1 : p1 ∈ Is <;> by_cases h2 : p1 = p2 <;> simp [h1, h2]
    rw [hcong, sumOver_indicator_and hnd p1 (p1 ∈ Is)
      (fun p2 => F p1 p2 p1 p1)]
    by_cases h1 : p1 ∈ Is <;> simp [h1]
  rw [sumOver_congr_all (fun p1 => step2 p1)]
  apply sumOver_congr
  intro p hp
  simp [hp]

/-- Diagonal of the product quadruple sum is `sum_p (u p)^4`. -/
theorem diagQuad_prod_eq {Is : List Nat} (hnd : Is.Nodup)
    (u : Nat -> Rat) :
    diagQuad Is (fun p1 p2 p3 p4 => u p1 * u p2 * u p3 * u p4)
      = sumOver Is (fun p => (u p) ^ 4) := by
  rw [diagQuad_eq_sum hnd]
  apply sumOver_congr_all
  intro p
  grind

/-- **Two-pair evaluation, general summand:** the `12|34` pattern sum
collapses to a double sum over the two pair-values,
`sum_{p1,p3} [p1 ≠ p3] F p1 p1 p3 p3` (duplicate-free `Is`). -/
theorem pat12_34_eq_double_sum {Is : List Nat} (hnd : Is.Nodup)
    (F : Nat -> Nat -> Nat -> Nat -> Rat) :
    quadSumWhere Is pat12_34 F
      = sumOver Is (fun p1 => sumOver Is (fun p3 =>
          if p1 ≠ p3 then F p1 p1 p3 p3 else 0)) := by
  unfold quadSumWhere quadSumFun
  have step4 : ∀ p1 p2 p3 : Nat,
      sumOver Is (fun p4 =>
          if pat12_34 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)
        = if p3 ∈ Is ∧ (p1 = p2 ∧ p1 ≠ p3) then F p1 p2 p3 p3 else 0 := by
    intro p1 p2 p3
    have hcong : sumOver Is (fun p4 =>
          if pat12_34 p1 p2 p3 p4 then F p1 p2 p3 p4 else 0)
        = sumOver Is (fun p4 =>
          if p3 = p4 ∧ (p1 = p2 ∧ p1 ≠ p3) then F p1 p2 p3 p4 else 0) := by
      apply sumOver_congr_all
      intro p4
      unfold pat12_34
      by_cases h1 : p1 = p2 <;> by_cases h2 : p3 = p4 <;>
        by_cases h3 : p1 = p3 <;> simp [h1, h2, h3]
    rw [hcong]
    exact sumOver_indicator_and hnd p3 (p1 = p2 ∧ p1 ≠ p3)
      (fun p4 => F p1 p2 p3 p4)
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p2 =>
    sumOver_congr_all (fun p3 => step4 p1 p2 p3)))]
  -- The outer sum only sees p1 ∈ Is; prove via congruence there,
  -- swapping the p2/p3 sums and collapsing p2.
  apply sumOver_congr
  intro p1 hp1
  rw [sumOver_swap]
  apply sumOver_congr
  intro p3 hp3
  have hcong : sumOver Is (fun p2 =>
        if p3 ∈ Is ∧ (p1 = p2 ∧ p1 ≠ p3) then F p1 p2 p3 p3 else 0)
      = sumOver Is (fun p2 =>
        if p1 = p2 ∧ (p3 ∈ Is ∧ p1 ≠ p3) then F p1 p2 p3 p3 else 0) := by
    apply sumOver_congr_all
    intro p2
    by_cases h1 : p3 ∈ Is <;> by_cases h2 : p1 = p2 <;>
      by_cases h3 : p1 = p3 <;> simp [h1, h2, h3]
  rw [hcong, sumOver_indicator_and hnd p1 (p3 ∈ Is ∧ p1 ≠ p3)
    (fun p2 => F p1 p2 p3 p3)]
  by_cases hne : p1 = p3 <;> simp [hp1, hp3, hne]

/-- **Two-pair (Wick) evaluation, product summand:**
`sum_{p1=p2 ≠ p3=p4} u p1 u p2 u p3 u p4
   = (sum_p (u p)^2)^2 - sum_p (u p)^4`.
The subtracted term is exactly the diagonal: pairings and diagonal
together make the full square. -/
theorem pat12_34_prod_eq {Is : List Nat} (hnd : Is.Nodup)
    (u : Nat -> Rat) :
    quadSumWhere Is pat12_34
        (fun p1 p2 p3 p4 => u p1 * u p2 * u p3 * u p4)
      = (sumOver Is (fun p => (u p) ^ 2)) ^ 2
        - sumOver Is (fun p => (u p) ^ 4) := by
  rw [pat12_34_eq_double_sum hnd]
  have hpair : (sumOver Is (fun p => (u p) ^ 2)) ^ 2
      = sumOver Is (fun p1 => sumOver Is (fun p3 =>
          (u p1) ^ 2 * (u p3) ^ 2)) := by
    have h1 : ∀ p1 : Nat, sumOver Is (fun p3 => (u p1) ^ 2 * (u p3) ^ 2)
        = (u p1) ^ 2 * sumOver Is (fun p => (u p) ^ 2) :=
      fun p1 => sumOver_mul_left Is _ _
    rw [sumOver_congr_all h1, sumOver_mul_right]
    grind
  have hsplit : ∀ p1 p3 : Nat, (u p1) ^ 2 * (u p3) ^ 2
      = (if p1 ≠ p3 then u p1 * u p1 * u p3 * u p3 else 0)
        + (if p1 = p3 then (u p1) ^ 4 else 0) := by
    intro p1 p3
    by_cases h : p1 = p3
    · subst h; simp; grind
    · simp [h]; grind
  rw [hpair]
  rw [sumOver_congr_all (fun p1 => sumOver_congr_all (fun p3 =>
    hsplit p1 p3))]
  rw [sumOver_congr_all (fun p1 => sumOver_add Is _ _), sumOver_add]
  have hdiag : sumOver Is (fun p1 => sumOver Is (fun p3 =>
        if p1 = p3 then (u p1) ^ 4 else 0))
      = sumOver Is (fun p => (u p) ^ 4) := by
    apply sumOver_congr
    intro p1 hp1
    have hcong : sumOver Is (fun p3 =>
          if p1 = p3 then (u p1) ^ 4 else 0)
        = sumOver Is (fun p3 =>
          if p1 = p3 then (fun _ => (u p1) ^ 4) p3 else 0) := rfl
    rw [hcong, sumOver_indicator_mem hnd p1 (fun _ => (u p1) ^ 4)]
    simp [hp1]
  rw [hdiag]
  grind

/-! ### Correlation form: swapping the window and index sums -/

/-- **Correlation expansion identity:**
`sum_{N in Ns} (sum_{p in Ps} A N p)^4
   = sum_{p1,p2,p3,p4 in Ps} sum_{N in Ns} A N p1 A N p2 A N p3 A N p4`.
With `A N p = a_{N-p}` this is the quadruple prime–Liouville
correlation form of the fourth moment; the identity is exact and
finite, the evaluation of the right side is the analytic content. -/
theorem correlation_expansion (Ns Ps : List Nat)
    (A : Nat -> Nat -> Rat) :
    sumOver Ns (fun N => (sumOver Ps (fun p => A N p)) ^ 4)
      = quadSumFun Ps (fun p1 p2 p3 p4 =>
          sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4)) := by
  have h1 : sumOver Ns (fun N => (sumOver Ps (fun p => A N p)) ^ 4)
      = sumOver Ns (fun N => quadSumFun Ps
          (fun p1 p2 p3 p4 => A N p1 * A N p2 * A N p3 * A N p4)) := by
    apply sumOver_congr_all
    intro N
    exact (quadProdSum_eq_pow4 Ps (A N)).symm
  rw [h1]
  unfold quadSumFun
  rw [sumOver_swap Ns Ps
    (fun N p1 => sumOver Ps (fun p2 => sumOver Ps (fun p3 =>
      sumOver Ps (fun p4 => A N p1 * A N p2 * A N p3 * A N p4))))]
  apply sumOver_congr_all
  intro p1
  rw [sumOver_swap Ns Ps
    (fun N p2 => sumOver Ps (fun p3 =>
      sumOver Ps (fun p4 => A N p1 * A N p2 * A N p3 * A N p4)))]
  apply sumOver_congr_all
  intro p2
  rw [sumOver_swap Ns Ps
    (fun N p3 => sumOver Ps (fun p4 =>
      A N p1 * A N p2 * A N p3 * A N p4))]
  apply sumOver_congr_all
  intro p3
  exact sumOver_swap Ns Ps
    (fun N p4 => A N p1 * A N p2 * A N p3 * A N p4)

/-- Correlation expansion split by partition shape: diagonal,
triple-plus-single, two-pair, pair-plus-singles, all-distinct. -/
theorem correlation_shape_decomposition (Ns Ps : List Nat)
    (A : Nat -> Nat -> Rat) :
    sumOver Ns (fun N => (sumOver Ps (fun p => A N p)) ^ 4)
      = diagQuad Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
        + tripleQuad Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
        + twoPairQuad Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
        + pairQuad Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
        + distinctQuad Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4)) := by
  rw [correlation_expansion, quadSumFun_eq_shape_sum]

/-- Diagonal of the correlation expansion:
`sum_{p in Ps} sum_{N in Ns} (A N p)^4` (duplicate-free `Ps`). -/
theorem correlation_diag_eq {Ns Ps : List Nat} (hnd : Ps.Nodup)
    (A : Nat -> Nat -> Rat) :
    diagQuad Ps (fun p1 p2 p3 p4 =>
        sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
      = sumOver Ps (fun p => sumOver Ns (fun N => (A N p) ^ 4)) := by
  rw [diagQuad_eq_sum hnd]
  apply sumOver_congr_all
  intro p
  apply sumOver_congr_all
  intro N
  grind

/-- Centred correlation form: with `g N = sum_p A N p` and centre
`mu`, `sum_N (g N - mu)^4` is the quadruple sum for the augmented
summand, via `g N - mu = sum_p (A N p - mu / M_p)`-free route: the
exact raw expansion of §3 applied to `g`.  Stated as: centred fourth
moment of a convolution equals its raw quadruple sum minus the
centring terms. -/
theorem centred_correlation_expansion (Ns Ps : List Nat)
    (A : Nat -> Nat -> Rat) (mu : Rat) :
    centredPowSum Ns (fun N => sumOver Ps (fun p => A N p)) mu 4
      = quadSumFun Ps (fun p1 p2 p3 p4 =>
            sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4))
        - 4 * mu * rawPowSum Ns (fun N => sumOver Ps (fun p => A N p)) 3
        + 6 * mu ^ 2
            * rawPowSum Ns (fun N => sumOver Ps (fun p => A N p)) 2
        - 4 * mu ^ 3
            * rawPowSum Ns (fun N => sumOver Ps (fun p => A N p)) 1
        + (Ns.length : Rat) * mu ^ 4 := by
  rw [centred4_expansion_raw]
  have hraw : rawPowSum Ns (fun N => sumOver Ps (fun p => A N p)) 4
      = quadSumFun Ps (fun p1 p2 p3 p4 =>
          sumOver Ns (fun N => A N p1 * A N p2 * A N p3 * A N p4)) := by
    unfold rawPowSum
    exact correlation_expansion Ns Ps A
  rw [hraw]

/-! ## 5. Centring inequalities: one-sided vs two-sided, phase centres -/

/-- **One-sided <= two-sided** at any centre:
`sum (f-mu)_+^4 <= sum (f-mu)^4`.  A two-sided bound therefore always
supplies the one-sided bound the union bound consumes; the converse
fails (drift shadow below). -/
theorem oneSided4_le_centred4 {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    oneSidedPowSum Ns f mu 4 <= centredPowSum Ns f mu 4 :=
  sumOver_le_sumOver (fun N _ => posPart_pow4_le (f N - mu))

/-- **Two-sided = positive part + negative part:**
`sum (f-mu)^4 = sum (f-mu)_+^4 + sum (mu-f)_+^4`. -/
theorem centred4_eq_pos_add_neg {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    centredPowSum Ns f mu 4
      = oneSidedPowSum Ns f mu 4
        + sumOver Ns (fun N => (posPart (mu - f N)) ^ 4) := by
  unfold centredPowSum oneSidedPowSum
  rw [← sumOver_add]
  apply sumOver_congr_all
  intro N
  have h := pow4_eq_pos_add_neg (f N - mu)
  have hneg : posPart (-(f N - mu)) = posPart (mu - f N) := by
    congr 1; grind
  rw [hneg] at h
  exact h

/-- Negative part alone is also dominated by the two-sided moment. -/
theorem negPart4_le_centred4 {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) :
    sumOver Ns (fun N => (posPart (mu - f N)) ^ 4)
      <= centredPowSum Ns f mu 4 := by
  rw [centred4_eq_pos_add_neg]
  have := oneSidedPowSum_nonneg Ns f mu
  grind

/-- **One-sided monotonicity in the centre:** raising the centre can
only shrink the one-sided moment.  `a <= b` gives
`sum (f-b)_+^4 <= sum (f-a)_+^4`.  This is why negative drift
(`fbar < f0`) helps the one-sided moment about `f0` and hurts the
two-sided one. -/
theorem oneSided4_antitone_centre {α : Type} (Ns : List α)
    (f : α -> Rat) {a b : Rat} (h : a <= b) :
    oneSidedPowSum Ns f b 4 <= oneSidedPowSum Ns f a 4 := by
  apply sumOver_le_sumOver
  intro N _
  exact pow4_le_pow4_of_nonneg_le (posPart_nonneg _)
    (posPart_le_of_le (by grind : f N - b <= f N - a))

/-- **Phase centring, one-sided comparison:** if every phase centre
lies at or above a constant centre `a` (`a <= m N` on the window),
the phase one-sided moment is at most the constant-centre one.
Centring at a higher local mean only helps the one-sided bound. -/
theorem phaseOneSided4_le_of_centre_le {α : Type} {Ns : List α}
    {f m : α -> Rat} {a : Rat} (h : ∀ N ∈ Ns, a <= m N) :
    phaseOneSidedPowSum Ns f m 4 <= oneSidedPowSum Ns f a 4 := by
  apply sumOver_le_sumOver
  intro N hN
  exact pow4_le_pow4_of_nonneg_le (posPart_nonneg _)
    (posPart_le_of_le (by have := h N hN; grind : f N - m N <= f N - a))

/-- Conversely if every phase centre lies at or below `b`, the
constant-centre one-sided moment at `b` is at most the phase one. -/
theorem oneSided4_le_phase_of_centre_le {α : Type} {Ns : List α}
    {f m : α -> Rat} {b : Rat} (h : ∀ N ∈ Ns, m N <= b) :
    oneSidedPowSum Ns f b 4 <= phaseOneSidedPowSum Ns f m 4 := by
  apply sumOver_le_sumOver
  intro N hN
  exact pow4_le_pow4_of_nonneg_le (posPart_nonneg _)
    (posPart_le_of_le (by have := h N hN; grind : f N - b <= f N - m N))

/-- Two-sided moments have **no** centre monotonicity, finite shadow:
one point `f = 0`, centre `0` gives two-sided moment `0`, centre `1`
gives `1`; swapping the roles reverses the inequality.  (One-sided
moments at the same data: `0` and `0`, consistent with antitonicity
since the centre rose.) -/
theorem centred4_no_centre_monotonicity :
    centredPowSum [0] (fun _ : Nat => 0) 0 4 = 0
      ∧ centredPowSum [0] (fun _ : Nat => 0) 1 4 = 1
      ∧ centredPowSum [0] (fun _ : Nat => 1) 1 4 = 0
      ∧ centredPowSum [0] (fun _ : Nat => 1) 0 4 = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [centredPowSum, sumOver] <;> grind

/-- Constant window: exact moments.  `f` identically `v` on `Ns`. -/
theorem centred4_const {α : Type} (Ns : List α) (v mu : Rat) :
    centredPowSum Ns (fun _ => v) mu 4
      = (Ns.length : Rat) * (v - mu) ^ 4 := by
  unfold centredPowSum
  exact sumOver_const Ns _

theorem oneSided4_const {α : Type} (Ns : List α) (v mu : Rat) :
    oneSidedPowSum Ns (fun _ => v) mu 4
      = (Ns.length : Rat) * (posPart (v - mu)) ^ 4 := by
  unfold oneSidedPowSum
  exact sumOver_const Ns _

/-- **Drift shadow (finite form of the centring correction).**
Constant window at `v = a - t`, `t > 0` (mean displaced `t` below the
centre `a`, as `fbar` sits below `f0`): the two-sided moment about
`a` is `M t^4` — it cannot be `o(1/M)` unless `t = o(M^(-1/2))` —
while the one-sided moment about `a` is exactly `0`, and both
moments about the true mean `v` are `0`.  Only window-mean centring
or one-sided truncation gives a heuristically true target. -/
theorem drift_shadow {α : Type} (Ns : List α) (a t : Rat) (ht : 0 < t) :
    centredPowSum Ns (fun _ => a - t) a 4
        = (Ns.length : Rat) * t ^ 4
      ∧ oneSidedPowSum Ns (fun _ => a - t) a 4 = 0
      ∧ centredPowSum Ns (fun _ => a - t) (a - t) 4 = 0
      ∧ oneSidedPowSum Ns (fun _ => a - t) (a - t) 4 = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [centred4_const]
    congr 1
    grind
  · rw [oneSided4_const, posPart_of_nonpos (by grind)]
    grind
  · rw [centred4_const]; grind
  · rw [oneSided4_const, posPart_of_nonpos (by grind)]; grind

/-- **Interpolation `mu4 <= (sup dev)^2 * mu2`, finite form:** if every
squared deviation is at most `K^2`, then
`sum (f-mu)^4 <= K^2 * sum (f-mu)^2`.  This is the
`sup^2 * mu2` route to provable `mu4` bounds in the notes; it
transfers log-saving, never power-saving. -/
theorem centred4_le_sup_sq_mul_centred2 {α : Type} {Ns : List α}
    {f : α -> Rat} {mu K : Rat}
    (hK : ∀ N ∈ Ns, (f N - mu) ^ 2 <= K ^ 2) :
    centredPowSum Ns f mu 4 <= K ^ 2 * centredPowSum Ns f mu 2 := by
  unfold centredPowSum
  rw [← sumOver_mul_left]
  apply sumOver_le_sumOver
  intro N hN
  have h1 : (f N - mu) ^ 4 = (f N - mu) ^ 2 * (f N - mu) ^ 2 := by grind
  rw [h1]
  exact mul_le_mul_of_nonneg_right (hK N hN) (sq_nonneg _)

/-- One-sided interpolation, same proof shape. -/
theorem oneSided4_le_sup_sq_mul_oneSided2 {α : Type} {Ns : List α}
    {f : α -> Rat} {mu K : Rat}
    (hK : ∀ N ∈ Ns, (posPart (f N - mu)) ^ 2 <= K ^ 2) :
    oneSidedPowSum Ns f mu 4 <= K ^ 2 * oneSidedPowSum Ns f mu 2 := by
  unfold oneSidedPowSum
  rw [← sumOver_mul_left]
  apply sumOver_le_sumOver
  intro N hN
  have h1 : (posPart (f N - mu)) ^ 4
      = (posPart (f N - mu)) ^ 2 * (posPart (f N - mu)) ^ 2 := by grind
  rw [h1]
  exact mul_le_mul_of_nonneg_right (hK N hN) (sq_nonneg _)

/-- Variance identity consequence: for any summand `g` on a nonempty
window, `(sum g)^2 <= M * sum g^2` (Cauchy–Schwarz / Jensen, finite
rational form), via `sum (g - mean)^2 >= 0`. -/
theorem sq_sum_le_length_mul_sum_sq {α : Type} {Ns : List α}
    (hNs : 0 < Ns.length) (g : α -> Rat) :
    (sumOver Ns g) ^ 2
      <= (Ns.length : Rat) * sumOver Ns (fun N => (g N) ^ 2) := by
  have hM : (0 : Rat) < (Ns.length : Rat) := natCast_pos_of_pos hNs
  have hvar : 0 <= centredPowSum Ns g (sumOver Ns g / (Ns.length : Rat)) 2 :=
    sumOver_nonneg (fun N _ => sq_nonneg _)
  rw [centred2_expansion_raw] at hvar
  have hraw1 : rawPowSum Ns g 1 = sumOver Ns g := by
    unfold rawPowSum
    apply sumOver_congr_all
    intro N; grind
  rw [hraw1] at hvar
  unfold rawPowSum at hvar
  have ht2 : (Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat)) = sumOver Ns g := by
    grind
  have hmul : (Ns.length : Rat)
        * ((Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat)) ^ 2) = (sumOver Ns g) ^ 2 := by
    have e : (Ns.length : Rat) * ((Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat)) ^ 2)
        = ((Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat))) * ((Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat))) := by grind
    rw [e, ht2]; grind
  have hscaled : 0 <= (Ns.length : Rat)
      * (sumOver Ns (fun N => (g N) ^ 2)
        - 2 * (sumOver Ns g / (Ns.length : Rat)) * sumOver Ns g + (Ns.length : Rat) * (sumOver Ns g / (Ns.length : Rat)) ^ 2) :=
    Rat.mul_nonneg (by grind) hvar
  have hmid : (Ns.length : Rat)
        * (2 * (sumOver Ns g / (Ns.length : Rat)) * sumOver Ns g)
      = 2 * (sumOver Ns g) ^ 2 := by
    have e : (Ns.length : Rat)
          * (2 * (sumOver Ns g / (Ns.length : Rat)) * sumOver Ns g)
        = 2 * ((Ns.length : Rat)
            * (sumOver Ns g / (Ns.length : Rat))) * sumOver Ns g := by
      grind
    rw [e, ht2]; grind
  have hexp : (Ns.length : Rat)
        * (sumOver Ns (fun N => (g N) ^ 2)
          - 2 * (sumOver Ns g / (Ns.length : Rat)) * sumOver Ns g
          + (Ns.length : Rat)
            * (sumOver Ns g / (Ns.length : Rat)) ^ 2)
      = (Ns.length : Rat) * sumOver Ns (fun N => (g N) ^ 2)
        - (Ns.length : Rat)
          * (2 * (sumOver Ns g / (Ns.length : Rat)) * sumOver Ns g)
        + (Ns.length : Rat)
          * ((Ns.length : Rat)
            * (sumOver Ns g / (Ns.length : Rat)) ^ 2) := by grind
  grind

/-- **`mu2^2 <= M * mu4` (unnormalised):** the second moment is
controlled by the fourth.  Normalised: `mu2^2 <= mu4`.  The converse
direction is exactly what fails at heuristic truth, which is why
`mu2` cannot union-bound and `mu4` (at truth) would. -/
theorem centred2_sq_le_length_mul_centred4 {α : Type} {Ns : List α}
    (hNs : 0 < Ns.length) (f : α -> Rat) (mu : Rat) :
    (centredPowSum Ns f mu 2) ^ 2
      <= (Ns.length : Rat) * centredPowSum Ns f mu 4 := by
  have h := sq_sum_le_length_mul_sum_sq hNs (fun N => (f N - mu) ^ 2)
  have h1 : sumOver Ns (fun N => (f N - mu) ^ 2)
      = centredPowSum Ns f mu 2 := rfl
  have h2 : sumOver Ns (fun N => ((f N - mu) ^ 2) ^ 2)
      = centredPowSum Ns f mu 4 := by
    unfold centredPowSum
    apply sumOver_congr_all
    intro N; grind
  rw [h1, h2] at h
  exact h

/-- One-sided version: `(sum (f-mu)_+^2)^2 <= M * sum (f-mu)_+^4`. -/
theorem oneSided2_sq_le_length_mul_oneSided4 {α : Type} {Ns : List α}
    (hNs : 0 < Ns.length) (f : α -> Rat) (mu : Rat) :
    (oneSidedPowSum Ns f mu 2) ^ 2
      <= (Ns.length : Rat) * oneSidedPowSum Ns f mu 4 := by
  have h := sq_sum_le_length_mul_sum_sq hNs
    (fun N => (posPart (f N - mu)) ^ 2)
  have h1 : sumOver Ns (fun N => (posPart (f N - mu)) ^ 2)
      = oneSidedPowSum Ns f mu 2 := rfl
  have h2 : sumOver Ns (fun N => ((posPart (f N - mu)) ^ 2) ^ 2)
      = oneSidedPowSum Ns f mu 4 := by
    unfold oneSidedPowSum
    apply sumOver_congr_all
    intro N; grind
  rw [h1, h2] at h
  exact h

/-- Termwise bound (`sup` form): each one-sided fourth power is at
most the whole sum, i.e. `(f N - mu)_+^4 <= M * mu4plus`. -/
theorem term_pos4_le_oneSided4 {α : Type} {Ns : List α} {f : α -> Rat}
    {mu : Rat} {N : α} (hN : N ∈ Ns) :
    (posPart (f N - mu)) ^ 4 <= oneSidedPowSum Ns f mu 4 :=
  term_le_sumOver hN (fun _M _ => pow4_nonneg _)

theorem term_pos4_le_phaseOneSided4 {α : Type} {Ns : List α}
    {f m : α -> Rat} {N : α} (hN : N ∈ Ns) :
    (posPart (f N - m N)) ^ 4 <= phaseOneSidedPowSum Ns f m 4 :=
  term_le_sumOver hN (fun _M _ => pow4_nonneg _)

/-! ## 6. Exceptional-set counting (Markov / union bound) -/

/-- Exception count `#{N in Ns : P N}` as a rational. -/
def countWhere {α : Type} (Ns : List α) (P : α -> Prop)
    [DecidablePred P] : Rat :=
  sumOver Ns (fun N => if P N then 1 else 0)

theorem countWhere_nonneg {α : Type} (Ns : List α) (P : α -> Prop)
    [DecidablePred P] : 0 <= countWhere Ns P := by
  apply sumOver_nonneg
  intro N _
  split <;> grind

theorem countWhere_le_length {α : Type} (Ns : List α) (P : α -> Prop)
    [DecidablePred P] : countWhere Ns P <= (Ns.length : Rat) := by
  unfold countWhere
  have h := sumOver_le_sumOver (xs := Ns)
    (f := fun N => if P N then (1 : Rat) else 0)
    (g := fun _ => 1)
    (fun N _ => by split <;> grind)
  rw [sumOver_const] at h
  grind

theorem countWhere_eq_zero_of_forall_not {α : Type} {Ns : List α}
    {P : α -> Prop} [DecidablePred P]
    (h : ∀ N ∈ Ns, ¬ P N) : countWhere Ns P = 0 := by
  apply sumOver_eq_zero_of_forall
  intro N hN
  simp [h N hN]

/-- An actual exception makes the count at least `1`. -/
theorem one_le_countWhere_of_mem {α : Type} {Ns : List α}
    {P : α -> Prop} [DecidablePred P] {N : α}
    (hN : N ∈ Ns) (hP : P N) : 1 <= countWhere Ns P := by
  unfold countWhere
  have hterm := term_le_sumOver hN
    (f := fun M => if P M then (1 : Rat) else 0)
    (fun M _ => by split <;> grind)
  simp [hP] at hterm
  exact hterm

/-- Union bound for counts: `#{P or Q} <= #{P} + #{Q}`. -/
theorem countWhere_or_le {α : Type} (Ns : List α) (P Q : α -> Prop)
    [DecidablePred P] [DecidablePred Q]
    [DecidablePred (fun N => P N ∨ Q N)] :
    countWhere Ns (fun N => P N ∨ Q N)
      <= countWhere Ns P + countWhere Ns Q := by
  unfold countWhere
  rw [← sumOver_add]
  apply sumOver_le_sumOver
  intro N _
  by_cases hP : P N <;> by_cases hQ : Q N <;> simp [hP, hQ] <;> grind

/-- Complement: `#{P} + #{not P} = M`. -/
theorem countWhere_add_complement {α : Type} (Ns : List α)
    (P : α -> Prop) [DecidablePred P]
    [DecidablePred (fun N => ¬ P N)] :
    countWhere Ns P + countWhere Ns (fun N => ¬ P N)
      = (Ns.length : Rat) := by
  unfold countWhere
  rw [← sumOver_add]
  have hcong : sumOver Ns (fun N =>
        (if P N then (1 : Rat) else 0)
        + (if ¬ P N then (1 : Rat) else 0))
      = sumOver Ns (fun _ => 1) := by
    apply sumOver_congr_all
    intro N
    by_cases hP : P N <;> simp [hP] <;> grind
  rw [hcong, sumOver_const]
  grind

/-- Threshold monotonicity: raising the threshold shrinks the
exceptional set. -/
theorem countGt_antitone {α : Type} (Ns : List α) (e : α -> Rat)
    {δ₁ δ₂ : Rat} (h : δ₁ <= δ₂) :
    countWhere Ns (fun N => δ₂ < e N)
      <= countWhere Ns (fun N => δ₁ < e N) := by
  apply sumOver_le_sumOver
  intro N _
  by_cases h2 : δ₂ < e N
  · have h1 : δ₁ < e N := by grind
    simp [h1, h2]
  · simp [h2]
    split <;> grind

/-- **Generic Markov / union bound.**  Nonnegative terms `g N`, each
exception `P N` costing at least `t`: `#{P} * t <= sum g`.  Every
moment bound below is an instance; the exponent enters only through
the cost `t`. -/
theorem countWhere_mul_le_sumOver {α : Type} {Ns : List α}
    {P : α -> Prop} [DecidablePred P] {g : α -> Rat} {t : Rat}
    (hg0 : ∀ N ∈ Ns, 0 <= g N)
    (hgt : ∀ N ∈ Ns, P N -> t <= g N) :
    countWhere Ns P * t <= sumOver Ns g := by
  induction Ns with
  | nil => simp [countWhere, sumOver]
  | cons N Ns ih =>
      have ih' := ih (fun M hM => hg0 M (List.mem_cons_of_mem N hM))
        (fun M hM hP => hgt M (List.mem_cons_of_mem N hM) hP)
      unfold countWhere at *
      rw [sumOver_cons, sumOver_cons]
      by_cases hP : P N
      · have ht := hgt N (by simp) hP
        simp only [hP, ite_true]
        have hexp : (1 + sumOver Ns (fun M => if P M then (1 : Rat) else 0))
            * t
          = t + sumOver Ns (fun M => if P M then (1 : Rat) else 0) * t := by
          grind
        rw [hexp]
        grind
      · have hgN := hg0 N (by simp)
        simp only [hP, ite_false]
        have hexp : (0 + sumOver Ns (fun M => if P M then (1 : Rat) else 0))
            * t
          = sumOver Ns (fun M => if P M then (1 : Rat) else 0) * t := by
          grind
        rw [hexp]
        grind

/-- **Fourth-moment Markov, one-sided:**
`#{N : f N - mu > δ} * δ^4 <= sum_N (f N - mu)_+^4` for `δ > 0`. -/
theorem markov4_oneSided {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) {δ : Rat} (hδ : 0 < δ) :
    countWhere Ns (fun N => δ < f N - mu) * δ ^ 4
      <= oneSidedPowSum Ns f mu 4 := by
  apply countWhere_mul_le_sumOver
  · intro N _; exact pow4_nonneg _
  · intro N _ hN
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - mu)]
    exact pow4_le_pow4_of_nonneg_le (by grind) (by grind)

/-- Fourth-moment Markov, two-sided (same cost, larger sum). -/
theorem markov4_twoSided {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) {δ : Rat} (hδ : 0 < δ) :
    countWhere Ns (fun N => δ < f N - mu) * δ ^ 4
      <= centredPowSum Ns f mu 4 := by
  have h := markov4_oneSided Ns f mu hδ
  have hle := oneSided4_le_centred4 Ns f mu
  grind

/-- Fourth-moment Markov, phase-centred:
`#{N : f N - m N > δ} * δ^4 <= sum_N (f N - m N)_+^4`. -/
theorem markov4_phase {α : Type} (Ns : List α) (f m : α -> Rat)
    {δ : Rat} (hδ : 0 < δ) :
    countWhere Ns (fun N => δ < f N - m N) * δ ^ 4
      <= phaseOneSidedPowSum Ns f m 4 := by
  apply countWhere_mul_le_sumOver
  · intro N _; exact pow4_nonneg _
  · intro N _ hN
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - m N)]
    exact pow4_le_pow4_of_nonneg_le (by grind) (by grind)

/-- Non-strict Markov (`δ >= 0`): `#{dev >= δ} * δ^4 <= sum (dev)_+^4`.
Constant `1` is sharp (entries exactly at `δ` saturate it). -/
theorem markov4_oneSided_ge {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) {δ : Rat} (hδ : 0 <= δ) :
    countWhere Ns (fun N => δ <= f N - mu) * δ ^ 4
      <= oneSidedPowSum Ns f mu 4 := by
  apply countWhere_mul_le_sumOver
  · intro N _; exact pow4_nonneg _
  · intro N _ hN
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - mu)]
    exact pow4_le_pow4_of_nonneg_le hδ hN

/-- Division form: `#{exceptions} <= mu4plus-sum / δ^4`, i.e.
exceptions `<= M * mu4plus / δ^4` normalised. -/
theorem count_exceptions_le_div {α : Type} (Ns : List α) (f : α -> Rat)
    (mu : Rat) {δ : Rat} (hδ : 0 < δ) :
    countWhere Ns (fun N => δ < f N - mu)
      <= oneSidedPowSum Ns f mu 4 / δ ^ 4 := by
  have h := markov4_oneSided Ns f mu hδ
  have hδ4 : (0 : Rat) < δ ^ 4 := pow4_pos_of_pos hδ
  have hmul : countWhere Ns (fun N => δ < f N - mu) * δ ^ 4
      <= (oneSidedPowSum Ns f mu 4 / δ ^ 4) * δ ^ 4 := by
    have e : (oneSidedPowSum Ns f mu 4 / δ ^ 4) * δ ^ 4
        = oneSidedPowSum Ns f mu 4 := by grind
    rw [e]; exact h
  by_cases hcon : countWhere Ns (fun N => δ < f N - mu)
      <= oneSidedPowSum Ns f mu 4 / δ ^ 4
  · exact hcon
  · exfalso
    have hlt : (oneSidedPowSum Ns f mu 4 / δ ^ 4) * δ ^ 4
        < countWhere Ns (fun N => δ < f N - mu) * δ ^ 4 := by
      have hpos : 0 < (countWhere Ns (fun N => δ < f N - mu)
          - oneSidedPowSum Ns f mu 4 / δ ^ 4) * δ ^ 4 :=
        Rat.mul_pos (by grind) hδ4
      grind
    grind

/-- **Below the one-exception threshold, no exceptions** (non-strict
form): `sum (f-mu)_+^4 <= δ^4` already excludes every strict
exception `f N - mu > δ`, since one such exception costs strictly
more than `δ^4`. -/
theorem no_exception_of_oneSided4_le {α : Type} {Ns : List α}
    {f : α -> Rat} {mu δ : Rat} (hδ : 0 < δ)
    (hsum : oneSidedPowSum Ns f mu 4 <= δ ^ 4) :
    ∀ N ∈ Ns, f N - mu <= δ := by
  intro N hN
  by_cases h : δ < f N - mu
  · exfalso
    have hterm := term_pos4_le_oneSided4 (f := f) (mu := mu) hN
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - mu)] at hterm
    have hstrict : δ ^ 4 < (f N - mu) ^ 4 :=
      pow4_lt_pow4_of_nonneg_lt (by grind) h
    grind
  · grind

theorem no_exception_of_oneSided4_lt {α : Type} {Ns : List α}
    {f : α -> Rat} {mu δ : Rat} (hδ : 0 < δ)
    (hsum : oneSidedPowSum Ns f mu 4 < δ ^ 4) :
    ∀ N ∈ Ns, f N - mu <= δ :=
  no_exception_of_oneSided4_le hδ (by grind)

/-- Counting form: below threshold the exception count is exactly
`0`, and in particular `< 1`. -/
theorem count_exceptions_eq_zero_of_oneSided4_le {α : Type}
    {Ns : List α} {f : α -> Rat} {mu δ : Rat} (hδ : 0 < δ)
    (hsum : oneSidedPowSum Ns f mu 4 <= δ ^ 4) :
    countWhere Ns (fun N => δ < f N - mu) = 0 := by
  apply countWhere_eq_zero_of_forall_not
  intro N hN hlt
  have := no_exception_of_oneSided4_le hδ hsum N hN
  grind

/-- Phase version of the threshold statement. -/
theorem no_exception_of_phaseOneSided4_le {α : Type} {Ns : List α}
    {f m : α -> Rat} {δ : Rat} (hδ : 0 < δ)
    (hsum : phaseOneSidedPowSum Ns f m 4 <= δ ^ 4) :
    ∀ N ∈ Ns, f N - m N <= δ := by
  intro N hN
  by_cases h : δ < f N - m N
  · exfalso
    have hterm := term_pos4_le_phaseOneSided4 (f := f) (m := m) hN
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - m N)] at hterm
    have hstrict : δ ^ 4 < (f N - m N) ^ 4 :=
      pow4_lt_pow4_of_nonneg_lt (by grind) h
    grind
  · grind

/-- **Window exception bound:** centre located at `mu <= -m`, target
`-c`, gap `δ = m - c > 0`:
`#{N : f N > -c} * (m-c)^4 <= sum_N (f N - mu)_+^4`.
An exception forces a deviation above the gap. -/
theorem window_exception_count_mul_le {α : Type} (Ns : List α)
    (f : α -> Rat) {mu m c : Rat} (hcm : c < m) (hmu : mu <= -m) :
    countWhere Ns (fun N => -c < f N) * (m - c) ^ 4
      <= oneSidedPowSum Ns f mu 4 := by
  apply countWhere_mul_le_sumOver
  · intro N _; exact pow4_nonneg _
  · intro N _ hN
    have hdev : m - c < f N - mu := by grind
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - mu)]
    exact pow4_le_pow4_of_nonneg_le (by grind) (by grind)

/-- Window exception bound, phase centres located pointwise
(`m N <= -m0` on the window): same conclusion with the phase moment.
No mean input is needed in either form; location of the centre(s)
is the only input besides the moment bound. -/
theorem window_exception_count_mul_le_phase {α : Type} {Ns : List α}
    {f m : α -> Rat} {m0 c : Rat} (hcm : c < m0)
    (hm : ∀ N ∈ Ns, m N <= -m0) :
    countWhere Ns (fun N => -c < f N) * (m0 - c) ^ 4
      <= phaseOneSidedPowSum Ns f m 4 := by
  apply countWhere_mul_le_sumOver
  · intro N _; exact pow4_nonneg _
  · intro N hN hExc
    have hdev : m0 - c < f N - m N := by
      have := hm N hN; grind
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= f N - m N)]
    exact pow4_le_pow4_of_nonneg_le (by grind) (by grind)

/-! ## 7. Moment bound => finite MIN => quantitative Goldbach

The analytic estimate enters only as the hypothesis `Mu4Bound`
(resp. its phase / two-sided / normalised / window-family forms).
Nothing in this section asserts that hypothesis for the actual
`f(N) = Lscript(N)/W(N)`; that is the OPEN input
(`mu4plus = o(1/M)` on dyadic windows, fourth-moment-theory.md §3). -/

/-- **The analytic hypothesis, finite form:** one-sided fourth-moment
sum about centre `mu` at most `B`.  A definition, never asserted. -/
def Mu4Bound {α : Type} (Ns : List α) (f : α -> Rat) (mu B : Rat) :
    Prop :=
  oneSidedPowSum Ns f mu 4 <= B

/-- Phase-centred form of the hypothesis. -/
def PhaseMu4Bound {α : Type} (Ns : List α) (f m : α -> Rat) (B : Rat) :
    Prop :=
  phaseOneSidedPowSum Ns f m 4 <= B

/-- Two-sided form of the hypothesis (stronger input, same output). -/
def Mu4BoundTwoSided {α : Type} (Ns : List α) (f : α -> Rat)
    (mu B : Rat) : Prop :=
  centredPowSum Ns f mu 4 <= B

/-- **Finite MIN from a fourth-moment bound.**  Centre located
`mu <= -m`, gap `m - c > 0`, and the moment bound at the
one-exception threshold `B = (m-c)^4`:
then `f N <= -c` for every `N` in the window.
Normalised reading: `mu4plus <= (m-c)^4 / M` suffices; the analytic
content is exactly that such a bound holds with `M -> infinity`. -/
theorem min_finite_of_mu4Bound {α : Type} {Ns : List α} {f : α -> Rat}
    {mu m c : Rat} (hcm : c < m) (hmu : mu <= -m)
    (h : Mu4Bound Ns f mu ((m - c) ^ 4)) :
    ∀ N ∈ Ns, f N <= -c := by
  intro N hN
  have hdev := no_exception_of_oneSided4_le (δ := m - c) (by grind) h N hN
  grind

/-- Finite MIN from a phase-centred moment bound, centres located
pointwise.  This is the form the sawtooth/phase caveat demands:
centre at the phase-dependent local mean `m N`, located below `-m0`. -/
theorem min_finite_of_phaseMu4Bound {α : Type} {Ns : List α}
    {f m : α -> Rat} {m0 c : Rat} (hcm : c < m0)
    (hm : ∀ N ∈ Ns, m N <= -m0)
    (h : PhaseMu4Bound Ns f m ((m0 - c) ^ 4)) :
    ∀ N ∈ Ns, f N <= -c := by
  intro N hN
  have hdev := no_exception_of_phaseOneSided4_le (δ := m0 - c)
    (by grind) h N hN
  have := hm N hN
  grind

/-- Finite MIN from a two-sided moment bound (via one-sided <=
two-sided). -/
theorem min_finite_of_mu4BoundTwoSided {α : Type} {Ns : List α}
    {f : α -> Rat} {mu m c : Rat} (hcm : c < m) (hmu : mu <= -m)
    (h : Mu4BoundTwoSided Ns f mu ((m - c) ^ 4)) :
    ∀ N ∈ Ns, f N <= -c := by
  apply min_finite_of_mu4Bound hcm hmu
  unfold Mu4Bound Mu4BoundTwoSided at *
  have := oneSided4_le_centred4 Ns f mu
  grind

/-- Finite MIN, normalised form: `mu4plus < (m-c)^4 / M` plus located
centre gives `f N <= -c` throughout.  The threshold `(m-c)^4 / M`
is the sharp one-exception threshold; `mu4plus = o(1/M)` is the
OPEN analytic target. -/
theorem min_finite_of_mu4plusNorm_lt {α : Type} {Ns : List α}
    {f : α -> Rat} {mu m c : Rat} (hcm : c < m) (hmu : mu <= -m)
    (hNs : 0 < Ns.length)
    (h : mu4plusNorm Ns f mu < (m - c) ^ 4 / (Ns.length : Rat)) :
    ∀ N ∈ Ns, f N <= -c := by
  have hM : (0 : Rat) < (Ns.length : Rat) := natCast_pos_of_pos hNs
  have hsum : oneSidedPowSum Ns f mu 4 < (m - c) ^ 4 := by
    unfold mu4plusNorm at h
    have hmul : (oneSidedPowSum Ns f mu 4 / (Ns.length : Rat))
          * (Ns.length : Rat)
        < ((m - c) ^ 4 / (Ns.length : Rat)) * (Ns.length : Rat) := by
      have hpos : 0 < ((m - c) ^ 4 / (Ns.length : Rat)
          - oneSidedPowSum Ns f mu 4 / (Ns.length : Rat))
          * (Ns.length : Rat) :=
        Rat.mul_pos (by grind) hM
      grind
    have e1 : (oneSidedPowSum Ns f mu 4 / (Ns.length : Rat))
          * (Ns.length : Rat)
        = oneSidedPowSum Ns f mu 4 := by grind
    have e2 : ((m - c) ^ 4 / (Ns.length : Rat)) * (Ns.length : Rat)
        = (m - c) ^ 4 := by grind
    grind
  exact min_finite_of_mu4Bound hcm hmu (by unfold Mu4Bound; grind)

/-- Mean-centred finite MIN: if `mu` is the window mean and the mean
is located `mu <= -m` (the mean input), a centred fourth-moment bound
at threshold gives pointwise MIN on the window.  The mean identity
is carried to identify `mu`; the proof uses only location, so
`mu = f0` located is equally covered, with no mean input at all. -/
theorem min_finite_mean_centred {α : Type} {Ns : List α} {f : α -> Rat}
    {mu m c : Rat}
    (_hmean : (Ns.length : Rat) * mu = rawPowSum Ns f 1)
    (hmean_le : mu <= -m) (hcm : c < m)
    (h : Mu4Bound Ns f mu ((m - c) ^ 4)) :
    ∀ N ∈ Ns, f N <= -c :=
  min_finite_of_mu4Bound hcm hmean_le h

/-! ### Quantitative Goldbach from pointwise MIN -/

/-- Pointwise MIN at one `N` implies quantitative Goldbach there:
`f = L/W <= -c`, `L = S - G`, `S >= 0`, `W > 0` give
`c * W <= G - S` and `c * W <= G`. -/
theorem min_at_implies_quantitative_goldbach {f L G S W c : Rat}
    (hW : 0 < W) (hS : 0 <= S) (hL : L = S - G) (hf : f = L / W)
    (hmin : f <= -c) :
    c * W <= G - S ∧ c * W <= G := by
  have hLW : L <= -c * W := by
    rw [hf] at hmin
    have hmul : (L / W) * W <= (-c) * W := by
      have hpos : 0 <= (-c - L / W) * W :=
        Rat.mul_nonneg (by grind) (by grind)
      grind
    have e : (L / W) * W = L := by grind
    grind
  constructor <;> grind

/-- Abstract form using only `G >= -L`: MIN `L <= -c W` gives
`c W <= G` directly. -/
theorem min_at_implies_G_ge_of_G_ge_neg_L {L G W c : Rat}
    (hG : -L <= G) (hmin : L <= -c * W) :
    c * W <= G := by grind

/-- Positivity form: with `c > 0`, quantitative Goldbach gives
`0 < G` (Goldbach positivity at that `N`, in weighted form). -/
theorem min_at_implies_G_pos {f L G S W c : Rat}
    (hc : 0 < c) (hW : 0 < W) (hS : 0 <= S) (hL : L = S - G)
    (hf : f = L / W) (hmin : f <= -c) :
    0 < G := by
  have h := (min_at_implies_quantitative_goldbach hW hS hL hf hmin).2
  have hpos : 0 < c * W := Rat.mul_pos hc hW
  grind

/-- **Master finite implication:** fourth-moment bound at threshold
+ located centre + arithmetic data (`L = S - G`, `S >= 0`, `W > 0`,
`f = L/W` on the window) imply quantitative Goldbach at every point
of the window.  The moment bound is the hypothesis; everything else
is finite algebra. -/
theorem mu4Bound_implies_quantitative_goldbach_window {α : Type}
    {Ns : List α} {f L G S W : α -> Rat} {mu m c : Rat}
    (hcm : c < m) (hmu : mu <= -m)
    (h : Mu4Bound Ns f mu ((m - c) ^ 4))
    (hdata : ∀ N ∈ Ns, L N = S N - G N ∧ 0 <= S N ∧ 0 < W N
      ∧ f N = L N / W N) :
    ∀ N ∈ Ns, c * W N <= G N - S N ∧ c * W N <= G N := by
  intro N hN
  have hmin := min_finite_of_mu4Bound hcm hmu h N hN
  obtain ⟨hL, hS, hW, hf⟩ := hdata N hN
  exact min_at_implies_quantitative_goldbach hW hS hL hf hmin

/-- Phase-centred master implication. -/
theorem phaseMu4Bound_implies_quantitative_goldbach_window {α : Type}
    {Ns : List α} {f m L G S W : α -> Rat} {m0 c : Rat}
    (hcm : c < m0) (hm : ∀ N ∈ Ns, m N <= -m0)
    (h : PhaseMu4Bound Ns f m ((m0 - c) ^ 4))
    (hdata : ∀ N ∈ Ns, L N = S N - G N ∧ 0 <= S N ∧ 0 < W N
      ∧ f N = L N / W N) :
    ∀ N ∈ Ns, c * W N <= G N - S N ∧ c * W N <= G N := by
  intro N hN
  have hmin := min_finite_of_phaseMu4Bound hcm hm h N hN
  obtain ⟨hL, hS, hW, hf⟩ := hdata N hN
  exact min_at_implies_quantitative_goldbach hW hS hL hf hmin

/-! ### The analytic hypothesis over a family of windows

`AnalyticMu4Hypothesis window f mu B` says: on every window
`window i`, the one-sided fourth-moment sum about `mu` is at most
`B i`.  For dyadic windows with `B i <= (m-c)^4` this is the OPEN
estimate (`mu4plus = o(1/M)`); here it is only ever a hypothesis. -/

/-- Analytic fourth-moment hypothesis over a window family.
A definition, never asserted. -/
def AnalyticMu4Hypothesis {ι : Type} (window : ι -> List Nat)
    (f : Nat -> Rat) (mu : Rat) (B : ι -> Rat) : Prop :=
  ∀ i, Mu4Bound (window i) f mu (B i)

/-- Phase-centred analytic hypothesis over a window family. -/
def PhaseMu4Hypothesis {ι : Type} (window : ι -> List Nat)
    (f m : Nat -> Rat) (B : ι -> Rat) : Prop :=
  ∀ i, PhaseMu4Bound (window i) f m (B i)

/-- **Conditional theorem (goal statement form):** IF the analytic
hypothesis holds with bounds at the one-exception threshold, THEN
finite MIN holds on every window.  The hypothesis is the entire
analytic content and is OPEN; this theorem proves only the
implication. -/
theorem analytic_hypothesis_implies_min {ι : Type}
    {window : ι -> List Nat} {f : Nat -> Rat} {mu m c : Rat}
    {B : ι -> Rat} (hcm : c < m) (hmu : mu <= -m)
    (hB : ∀ i, B i <= (m - c) ^ 4)
    (h : AnalyticMu4Hypothesis window f mu B) :
    ∀ i, ∀ N ∈ window i, f N <= -c := by
  intro i N hN
  have hi : Mu4Bound (window i) f mu ((m - c) ^ 4) := by
    have h1 : oneSidedPowSum (window i) f mu 4 <= B i := h i
    have h2 := hB i
    unfold Mu4Bound
    grind
  exact min_finite_of_mu4Bound hcm hmu hi N hN

/-- Conditional theorem, phase form. -/
theorem phase_hypothesis_implies_min {ι : Type}
    {window : ι -> List Nat} {f m : Nat -> Rat} {m0 c : Rat}
    {B : ι -> Rat} (hcm : c < m0)
    (hm : ∀ N, m N <= -m0)
    (hB : ∀ i, B i <= (m0 - c) ^ 4)
    (h : PhaseMu4Hypothesis window f m B) :
    ∀ i, ∀ N ∈ window i, f N <= -c := by
  intro i N hN
  have hi : PhaseMu4Bound (window i) f m ((m0 - c) ^ 4) := by
    have h1 : phaseOneSidedPowSum (window i) f m 4 <= B i := h i
    have h2 := hB i
    unfold PhaseMu4Bound
    grind
  exact min_finite_of_phaseMu4Bound hcm
    (fun N _ => hm N) hi N hN

/-- **Conditional theorem:** analytic hypothesis at threshold +
arithmetic data at every `N` imply quantitative Goldbach on every
window.  Again the hypothesis is OPEN and unasserted. -/
theorem analytic_hypothesis_implies_quantitative_goldbach {ι : Type}
    {window : ι -> List Nat} {f L G S W : Nat -> Rat}
    {mu m c : Rat} {B : ι -> Rat} (hcm : c < m) (hmu : mu <= -m)
    (hB : ∀ i, B i <= (m - c) ^ 4)
    (h : AnalyticMu4Hypothesis window f mu B)
    (hdata : ∀ N, L N = S N - G N ∧ 0 <= S N ∧ 0 < W N
      ∧ f N = L N / W N) :
    ∀ i, ∀ N ∈ window i, c * W N <= G N - S N ∧ c * W N <= G N := by
  intro i N hN
  have hmin := analytic_hypothesis_implies_min hcm hmu hB h i N hN
  obtain ⟨hL, hS, hW, hf⟩ := hdata N
  exact min_at_implies_quantitative_goldbach hW hS hL hf hmin

/-! ### Converse fails: MIN does not imply the moment bound -/

/-- **Needed `mu4` is strictly stronger than MIN, finite shadow:**
constant window `f` identically `-c` satisfies pointwise MIN
(`f N <= -c` everywhere) with centre `mu = -m`, `c < m`, yet its
one-sided fourth-moment sum is `M (m-c)^4`, which exceeds the
one-exception threshold `(m-c)^4` as soon as `M >= 2`.  So the
moment bound cannot be recovered from MIN; it is averaged
concentration strictly beyond pointwise control. -/
theorem min_does_not_imply_mu4Bound {α : Type} {Ns : List α}
    {m c : Rat} (hcm : c < m) (hM : 2 <= Ns.length) :
    (∀ N ∈ Ns, (fun _ : α => -c) N <= -c)
      ∧ ¬ Mu4Bound Ns (fun _ => -c) (-m) ((m - c) ^ 4) := by
  constructor
  · intro N _
    grind
  · unfold Mu4Bound
    rw [oneSided4_const]
    have hpos : (posPart (-c - -m)) ^ 4 = (m - c) ^ 4 := by
      rw [posPart_of_nonneg (by grind)]
      congr 1
      grind
    rw [hpos]
    have hδ4 : (0 : Rat) < (m - c) ^ 4 := pow4_pos_of_pos (by grind)
    have hM2 : (2 : Rat) <= (Ns.length : Rat) := by
      have h := natCast_nonneg (Ns.length - 2)
      have e : ((Ns.length - 2 : Nat) : Rat) = (Ns.length : Rat) - 2 := by
        have hlen : Ns.length - 2 + 2 = Ns.length := by omega
        have hcast : ((Ns.length - 2 + 2 : Nat) : Rat)
            = (Ns.length : Rat) := by rw [hlen]
        push_cast at hcast
        grind
      grind
    have hmul : (2 : Rat) * (m - c) ^ 4
        <= (Ns.length : Rat) * (m - c) ^ 4 :=
      mul_le_mul_of_nonneg_right hM2 (by grind)
    grind

/-- Sharpness of the threshold constant, finite shadow: a single
spike at deviation `δ + ε` is one exception costing exactly
`(δ+ε)^4`; the threshold `δ^4` cannot be raised uniformly in `ε`. -/
theorem threshold_sharp_spike {δ ε : Rat} (hδ : 0 <= δ) (hε : 0 < ε) :
    countWhere [0] (fun N : Nat => δ < (δ + ε) + 0 * N) = 1
      ∧ oneSidedPowSum [0] (fun _ : Nat => δ + ε) 0 4
        = (δ + ε) ^ 4 := by
  constructor
  · simp [countWhere, sumOver]
    grind
  · simp [oneSidedPowSum, sumOver, posPart_of_nonneg (by grind :
      (0 : Rat) <= δ + ε - 0)]
    grind

/-! ## Axiom audit (printed on build) -/

#print axioms centred4_expansion_raw
#print axioms centred4_expansion_mean
#print axioms centred4_shift
#print axioms centred4_shift_mean
#print axioms phase4_expansion
#print axioms quadProdSum_eq_pow4
#print axioms pattern_partition_pointwise
#print axioms quadSumFun_eq_pattern_sum
#print axioms quadSumFun_eq_diag_add_offDiag
#print axioms quadSumFun_eq_shape_sum
#print axioms diagQuad_eq_sum
#print axioms diagQuad_prod_eq
#print axioms pat12_34_eq_double_sum
#print axioms pat12_34_prod_eq
#print axioms correlation_expansion
#print axioms correlation_shape_decomposition
#print axioms correlation_diag_eq
#print axioms centred_correlation_expansion
#print axioms oneSided4_le_centred4
#print axioms centred4_eq_pos_add_neg
#print axioms oneSided4_antitone_centre
#print axioms phaseOneSided4_le_of_centre_le
#print axioms drift_shadow
#print axioms centred4_le_sup_sq_mul_centred2
#print axioms centred2_sq_le_length_mul_centred4
#print axioms countWhere_or_le
#print axioms countWhere_add_complement
#print axioms countWhere_mul_le_sumOver
#print axioms markov4_oneSided
#print axioms markov4_phase
#print axioms count_exceptions_le_div
#print axioms no_exception_of_oneSided4_le
#print axioms window_exception_count_mul_le
#print axioms window_exception_count_mul_le_phase
#print axioms min_finite_of_mu4Bound
#print axioms min_finite_of_phaseMu4Bound
#print axioms min_finite_of_mu4plusNorm_lt
#print axioms min_at_implies_quantitative_goldbach
#print axioms mu4Bound_implies_quantitative_goldbach_window
#print axioms analytic_hypothesis_implies_min
#print axioms phase_hypothesis_implies_min
#print axioms analytic_hypothesis_implies_quantitative_goldbach
#print axioms min_does_not_imply_mu4Bound
#print axioms threshold_sharp_spike

end DyasFourthMomentExhausted
