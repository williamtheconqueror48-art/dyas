/-
  FourthMoment.lean — DYAS minimum-theorem engine, fourth-moment leg.
  Core Lean 4.36, no Mathlib.  Standalone:
      cd ~/workspace/dyas/research/lean && ~/.elan/bin/lean FourthMoment.lean

  FINITE IMPLICATION ONLY.  This file kernel-checks the elementary
  moment-to-pointwise step used in ../objective-variation-band.md §1.4:
  for a finite window of rationals, a one-sided fourth-moment bound
  below the one-exception threshold excludes every exception
  (Markov / union bound).  It does NOT prove the analytic estimate
  mu4 << x^(-1-eta) (OPEN), the window mean bound (OPEN), MIN, or
  Goldbach.  Those are hypotheses here, never conclusions.

  Notation matching the analytic notes: f_i = Lscript(N_i)/W(N_i) over
  a window of M points, centre mu (either the window mean fbar, located
  by a mean bound fbar <= -m, or the heuristic limit f0, located by
  f0 <= -m), deviations e_i = f_i - mu, exception threshold
  delta = m - c > 0, normalised one-sided fourth moment
  mu4plus = (1/M) * sum_i (e_i)_+^4.  One exception e_i > delta costs
  more than delta^4 in the unnormalised sum, i.e. mu4plus must be
  < delta^4 / M to force zero exceptions; that threshold is the whole
  content.  Rationals throughout (core Lean has no usable reals).
-/

namespace DyasFourthMoment

/-! ## Definitions -/

/-- Positive part `(e)_+`. -/
def posPart (e : Rat) : Rat := if 0 <= e then e else 0

/-- Sum of a finite list of rationals. -/
def sumRat : List Rat -> Rat
  | [] => 0
  | e :: es => e + sumRat es

/-- Unnormalised one-sided second moment `sum_i (e_i)_+^2`. -/
def sumPos2 (es : List Rat) : Rat :=
  sumRat (es.map (fun e => (posPart e) ^ 2))

/-- Unnormalised one-sided fourth moment `sum_i (e_i)_+^4`. -/
def sumPos4 (es : List Rat) : Rat :=
  sumRat (es.map (fun e => (posPart e) ^ 4))

/-- Number (as a rational) of entries strictly above `delta`:
the exception count `#{i : e_i > delta}`. -/
def countGt (delta : Rat) : List Rat -> Rat
  | [] => 0
  | e :: es => (if delta < e then 1 else 0) + countGt delta es

/-- Number of entries at or above `delta` (for the sharpness example). -/
def countGe (delta : Rat) : List Rat -> Rat
  | [] => 0
  | e :: es => (if delta <= e then 1 else 0) + countGe delta es

/-- Deviations from a centre `mu`: `e_i = f_i - mu`. -/
def deviations (mu : Rat) (fs : List Rat) : List Rat :=
  fs.map (fun f => f - mu)

/-- Normalised one-sided fourth moment
`mu4plus = (1/M) * sum_i (f_i - mu)_+^4`, `M = fs.length`. -/
def mu4plus (mu : Rat) (fs : List Rat) : Rat :=
  sumPos4 (deviations mu fs) / (fs.length : Rat)

/-! ## Elementary rational facts (no Mathlib) -/

theorem posPart_nonneg (e : Rat) : 0 <= posPart e := by
  unfold posPart
  split <;> grind

theorem posPart_of_nonneg {e : Rat} (h : 0 <= e) : posPart e = e := by
  unfold posPart
  simp [h]

theorem sq_nonneg (a : Rat) : 0 <= a ^ 2 := by
  by_cases h : 0 <= a
  · have e : a ^ 2 = a * a := by grind
    rw [e]; exact Rat.mul_nonneg h h
  · have e : a ^ 2 = (-a) * (-a) := by grind
    rw [e]; exact Rat.mul_nonneg (by grind) (by grind)

theorem pow4_nonneg (a : Rat) : 0 <= a ^ 4 := by
  have e : a ^ 4 = (a ^ 2) * (a ^ 2) := by grind
  rw [e]; exact Rat.mul_nonneg (sq_nonneg a) (sq_nonneg a)

/-- Strict monotonicity of `x |-> x^4` on `[0, ∞)`, by the
factorisation `b^4 - a^4 = (b-a)(b^3 + b^2 a + b a^2 + a^3)`. -/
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

/-- Monotonicity of `x |-> x^2` on `[0, ∞)`. -/
theorem pow2_le_pow2_of_nonneg_le {a b : Rat} (ha : 0 <= a) (h : a <= b) :
    a ^ 2 <= b ^ 2 := by
  have hpos : 0 <= (b - a) * (b + a) :=
    Rat.mul_nonneg (by grind) (by grind)
  have hfact : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by grind
  grind

theorem natCast_pos_of_pos {n : Nat} (h : 0 < n) : (0 : Rat) < (n : Rat) := by
  induction n with
  | zero => omega
  | succ n _ => simp; grind

/-! ## Generic finite Markov / union bound -/

/-- Generic counting bound: if every term `g e` is nonnegative and
every exception `e > delta` contributes at least `t`, then
`#{e > delta} * t <= sum_i g(e_i)`.  Both moment bounds below are
instances; the exponent enters only through the cost `t`. -/
theorem countGt_mul_le_sumRat_map {g : Rat -> Rat} {t delta : Rat}
    (hg0 : ∀ e, 0 <= g e) (hgt : ∀ e, delta < e -> t <= g e) :
    ∀ es : List Rat, countGt delta es * t <= sumRat (es.map g)
  | [] => by simp [countGt, sumRat]
  | e :: es => by
      have ih := countGt_mul_le_sumRat_map hg0 hgt es
      by_cases h : delta < e
      · have ht := hgt e h
        simp [countGt, sumRat, h]
        grind
      · have he := hg0 e
        simp [countGt, sumRat, h]
        grind

/-- Non-strict version, for the sharpness example. -/
theorem countGe_mul_le_sumRat_map {g : Rat -> Rat} {t delta : Rat}
    (hg0 : ∀ e, 0 <= g e) (hge : ∀ e, delta <= e -> t <= g e) :
    ∀ es : List Rat, countGe delta es * t <= sumRat (es.map g)
  | [] => by simp [countGe, sumRat]
  | e :: es => by
      have ih := countGe_mul_le_sumRat_map hg0 hge es
      by_cases h : delta <= e
      · have ht := hge e h
        simp [countGe, sumRat, h]
        grind
      · have he := hg0 e
        simp [countGe, sumRat, h]
        grind

/-- A single term is bounded by the sum of nonnegative terms. -/
theorem term_le_sumRat_map_of_mem {g : Rat -> Rat} {e : Rat}
    (hg0 : ∀ x, 0 <= g x) :
    ∀ {es : List Rat}, e ∈ es -> g e <= sumRat (es.map g)
  | [], hmem => by simp at hmem
  | x :: es, hmem => by
      rw [List.mem_cons] at hmem
      simp only [List.map_cons, sumRat]
      rcases hmem with rfl | hmem
      · have hsum : 0 <= sumRat (es.map g) := by
          induction es with
          | nil => simp [sumRat]
          | cons y ys ih =>
              simp only [List.map_cons, sumRat]
              have := hg0 y
              grind
        grind
      · have ih := term_le_sumRat_map_of_mem hg0 hmem
        have hx := hg0 x
        grind

theorem countGt_eq_zero_of_forall_le {delta : Rat} :
    ∀ {es : List Rat}, (∀ e ∈ es, e <= delta) -> countGt delta es = 0
  | [], _ => rfl
  | e :: es, h => by
      have he : e <= delta := h e (by simp)
      have ih := countGt_eq_zero_of_forall_le
        (fun x hx => h x (List.mem_cons_of_mem e hx))
      simp [countGt, show ¬ delta < e by grind, ih]
      grind

/-! ## (1) Markov / union bound, fourth and second moment -/

/-- **(1) Fourth-moment Markov bound.**  For `delta > 0`,
`#{i : e_i > delta} * delta^4 <= sum_i (e_i)_+^4`. -/
theorem markov4_gt {delta : Rat} (hdelta : 0 < delta) (es : List Rat) :
    countGt delta es * delta ^ 4 <= sumPos4 es := by
  unfold sumPos4
  apply countGt_mul_le_sumRat_map
  · intro e; exact pow4_nonneg _
  · intro e he
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= e)]
    exact pow4_le_pow4_of_nonneg_le (by grind) (by grind)

/-- Non-strict fourth-moment Markov bound (`delta >= 0` suffices). -/
theorem markov4_ge {delta : Rat} (hdelta : 0 <= delta) (es : List Rat) :
    countGe delta es * delta ^ 4 <= sumPos4 es := by
  unfold sumPos4
  apply countGe_mul_le_sumRat_map
  · intro e; exact pow4_nonneg _
  · intro e he
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= e)]
    exact pow4_le_pow4_of_nonneg_le hdelta he

/-- Second-moment Markov bound, same proof shape:
`#{i : e_i > delta} * delta^2 <= sum_i (e_i)_+^2`.  The `mu2`
insufficiency in the analytic setting is therefore not a failure of
this implication but of scale: at heuristic truth the unnormalised
`mu2` sum is `>> delta^2` while the `mu4` sum is `<< delta^4`
(../objective-variation-band.md §1.4; heuristic input, not proved
here). -/
theorem markov2_gt {delta : Rat} (hdelta : 0 < delta) (es : List Rat) :
    countGt delta es * delta ^ 2 <= sumPos2 es := by
  unfold sumPos2
  apply countGt_mul_le_sumRat_map
  · intro e; exact sq_nonneg _
  · intro e he
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= e)]
    exact pow2_le_pow2_of_nonneg_le (by grind) (by grind)

/-! ## (2) Below the one-exception threshold: no exceptions -/

/-- Stronger non-strict form: `sum_i (e_i)_+^4 <= delta^4` already
excludes every strict exception `e_i > delta`, since one such
exception alone costs strictly more than `delta^4`. -/
theorem no_exception_of_sumPos4_le {delta : Rat} (hdelta : 0 < delta)
    {es : List Rat} (hsum : sumPos4 es <= delta ^ 4) :
    ∀ e ∈ es, e <= delta := by
  intro e he
  by_cases h : delta < e
  · exfalso
    have hterm : (posPart e) ^ 4 <= sumPos4 es := by
      unfold sumPos4
      exact term_le_sumRat_map_of_mem (fun x => pow4_nonneg _) he
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= e)] at hterm
    have hstrict : delta ^ 4 < e ^ 4 :=
      pow4_lt_pow4_of_nonneg_lt (by grind) h
    grind
  · grind

/-- **(2)** If `sum_i (e_i)_+^4 < delta^4` then no `e_i > delta`. -/
theorem no_exception_of_sumPos4_lt {delta : Rat} (hdelta : 0 < delta)
    {es : List Rat} (hsum : sumPos4 es < delta ^ 4) :
    ∀ e ∈ es, e <= delta :=
  no_exception_of_sumPos4_le hdelta (by grind)

/-- Counting form of (2): the exception count is exactly `0`. -/
theorem countGt_eq_zero_of_sumPos4_lt {delta : Rat} (hdelta : 0 < delta)
    {es : List Rat} (hsum : sumPos4 es < delta ^ 4) :
    countGt delta es = 0 :=
  countGt_eq_zero_of_forall_le (no_exception_of_sumPos4_lt hdelta hsum)

/-! ## (3) Window version: mean bound + mu4 bound => pointwise (MIN shape)

Centre `mu` with `mu <= -m` (mean bound if `mu` is the window mean,
located-centre bound if `mu = f0`), target `f_i <= -c`, gap
`delta = m - c > 0`.  An exception `f_i > -c` forces a deviation
`f_i - mu > m - c`, so the exception count and the pointwise bound
are (1) and (2) applied to the deviation list.  Explicit constants:
exceptions `<= sum_i (f_i-mu)_+^4 / (m-c)^4 = M * mu4plus / (m-c)^4`;
zero exceptions once `mu4plus < (m-c)^4 / M`. -/

/-- Exceptions are deviations above the gap: the counting comparison
behind the window bound. -/
theorem count_exceptions_le_count_deviations {mu m c : Rat}
    (hmu : mu <= -m) :
    ∀ fs : List Rat,
      countGt (-c) fs <= countGt (m - c) (deviations mu fs)
  | [] => by simp [countGt, deviations]
  | f :: fs => by
      have ih := count_exceptions_le_count_deviations (c := c) hmu fs
      show (if -c < f then (1 : Rat) else 0) + countGt (-c) fs
          <= (if m - c < f - mu then (1 : Rat) else 0)
            + countGt (m - c) (deviations mu fs)
      by_cases h : -c < f
      · have hdev : m - c < f - mu := by grind
        simp [h, hdev]
        grind
      · simp [h]
        split <;> grind

/-- Window exception bound, unnormalised:
`#{i : f_i > -c} * (m-c)^4 <= sum_i (f_i - mu)_+^4`. -/
theorem window_exception_count_mul_le {mu m c : Rat}
    (hcm : c < m) (hmu : mu <= -m) (fs : List Rat) :
    countGt (-c) fs * (m - c) ^ 4 <= sumPos4 (deviations mu fs) := by
  have hmarkov := markov4_gt (delta := m - c) (by grind)
    (deviations mu fs)
  have hcount := count_exceptions_le_count_deviations (c := c) hmu fs
  have hmul : countGt (-c) fs * (m - c) ^ 4
      <= countGt (m - c) (deviations mu fs) * (m - c) ^ 4 := by
    have hnonneg : 0 <= (countGt (m - c) (deviations mu fs)
        - countGt (-c) fs) * (m - c) ^ 4 :=
      Rat.mul_nonneg (by grind) (pow4_nonneg _)
    grind
  grind

/-- Window exception bound, normalised (`M = fs.length > 0`):
`#{i : f_i > -c} * (m-c)^4 <= M * mu4plus`, i.e. exceptions
`<= M * mu4plus / (m-c)^4`. -/
theorem window_exception_count_mul_le_normalized {mu m c : Rat}
    (hcm : c < m) (hmu : mu <= -m) {fs : List Rat}
    (hfs : 0 < fs.length) :
    countGt (-c) fs * (m - c) ^ 4
      <= (fs.length : Rat) * mu4plus mu fs := by
  have hM : (0 : Rat) < (fs.length : Rat) := natCast_pos_of_pos hfs
  have heq : (fs.length : Rat) * mu4plus mu fs
      = sumPos4 (deviations mu fs) := by
    unfold mu4plus
    grind
  rw [heq]
  exact window_exception_count_mul_le hcm hmu fs

/-- **(3) Finite MIN implication.**  Mean bound `mu <= -m` (with
`_hmean_eq` identifying `mu` as the window mean; the proof uses only
the bound, so `mu = f0` with `f0 <= -m` is equally covered) plus the
fourth-moment bound `sum_i (f_i-mu)_+^4 <= (m-c)^4` gives
`f_i <= -c` for every point of the window.  The analytic content —
that such an `mu4` bound holds, i.e. normalised
`mu4plus <= (m-c)^4 / M`, in the notes `mu4 << x^(-1-eta)` on a
dyadic window — is OPEN and is a hypothesis here. -/
theorem window_all_le_of_mu4_le {mu m c : Rat} {fs : List Rat}
    (_hmean_eq : (fs.length : Rat) * mu = sumRat fs)
    (hmean_le : mu <= -m) (hcm : c < m)
    (hmu4 : sumPos4 (deviations mu fs) <= (m - c) ^ 4) :
    ∀ f ∈ fs, f <= -c := by
  intro f hf
  have hdev_mem : f - mu ∈ deviations mu fs :=
    List.mem_map.mpr ⟨f, hf, rfl⟩
  have hdev := no_exception_of_sumPos4_le (delta := m - c) (by grind)
    hmu4 (f - mu) hdev_mem
  grind

/-- Normalised form of (3): `mu4plus < (m-c)^4 / M` (with `M > 0`)
plus the mean bound gives `f_i <= -c` throughout the window. -/
theorem window_all_le_of_mu4plus_lt {mu m c : Rat} {fs : List Rat}
    (hmean_eq : (fs.length : Rat) * mu = sumRat fs)
    (hmean_le : mu <= -m) (hcm : c < m) (hfs : 0 < fs.length)
    (hmu4 : mu4plus mu fs < (m - c) ^ 4 / (fs.length : Rat)) :
    ∀ f ∈ fs, f <= -c := by
  have hM : (0 : Rat) < (fs.length : Rat) := natCast_pos_of_pos hfs
  have hsum_lt : sumPos4 (deviations mu fs) < (m - c) ^ 4 := by
    have hmul : mu4plus mu fs * (fs.length : Rat)
        < ((m - c) ^ 4 / (fs.length : Rat)) * (fs.length : Rat) := by
      have hpos : 0 < ((m - c) ^ 4 / (fs.length : Rat)
          - mu4plus mu fs) * (fs.length : Rat) :=
        Rat.mul_pos (by grind) hM
      grind
    have e1 : mu4plus mu fs * (fs.length : Rat)
        = sumPos4 (deviations mu fs) := by
      unfold mu4plus
      grind
    have e2 : ((m - c) ^ 4 / (fs.length : Rat)) * (fs.length : Rat)
        = (m - c) ^ 4 := by grind
    grind
  exact window_all_le_of_mu4_le hmean_eq hmean_le hcm (by grind)

/-! ## (4) Sharpness and the mu2 finite shadow -/

/-- Sharpness of the constant `1` in the non-strict Markov bound:
two entries exactly at the threshold saturate it,
`countGe delta [delta, delta] * delta^4 = sumPos4 [delta, delta]`.
No smaller constant works in `markov4_ge`, and the strict bound
`markov4_gt` is approached as entries decrease to `delta`
(next theorem). -/
theorem markov4_ge_sharp {delta : Rat} (hdelta : 0 <= delta) :
    countGe delta [delta, delta] * delta ^ 4
      = sumPos4 [delta, delta] := by
  simp [countGe, sumPos4, sumRat, posPart, hdelta]
  grind

/-- Near-sharpness of the strict bound: a single entry at
`delta + eps` (`eps > 0`) is one exception costing exactly
`(delta + eps)^4`, so the threshold `delta^4` in (2) cannot be
raised uniformly in `eps`. -/
theorem markov4_gt_near_sharp {delta eps : Rat}
    (hdelta : 0 <= delta) (heps : 0 < eps) :
    countGt delta [delta + eps] = 1
      ∧ sumPos4 [delta + eps] = (delta + eps) ^ 4 := by
  constructor
  · simp [countGt, show delta < delta + eps by grind]
    grind
  · simp [sumPos4, sumRat, posPart,
      show (0 : Rat) <= delta + eps by grind]
    grind

/-- Sum over a constant list. -/
theorem sumRat_replicate (n : Nat) (a : Rat) :
    sumRat (List.replicate n a) = (n : Rat) * a := by
  induction n with
  | zero => simp [sumRat]
  | succ n ih => simp [List.replicate_succ, sumRat, ih]; grind

theorem sumPos2_replicate {a : Rat} (ha : 0 <= a) (n : Nat) :
    sumPos2 (List.replicate n a) = (n : Rat) * a ^ 2 := by
  unfold sumPos2
  rw [List.map_replicate, posPart_of_nonneg ha, sumRat_replicate]

theorem sumPos4_replicate {a : Rat} (ha : 0 <= a) (n : Nat) :
    sumPos4 (List.replicate n a) = (n : Rat) * a ^ 4 := by
  unfold sumPos4
  rw [List.map_replicate, posPart_of_nonneg ha, sumRat_replicate]

/-- **Mu2 insufficiency, finite shadow (realisable window).**
Window `fs = [0, -2, -2, -2]`, mean `mu = -3/2 <= -m` with `m = 1`,
target `c = 1/2`, gap `delta = m - c = 1/2`.  The normalised
one-sided second moment is `mu2plus = 9/16` — an `O(1)` bound of
log-saving shape — yet `f = 0 > -c` is an exception.  The pointwise
threshold would be `mu2plus < delta^2 / M = 1/16`; the example sits
at `9x` that threshold.  No contradiction with (3): its `mu4plus`
is `81/64`, also far above the fourth-moment threshold
`delta^4 / M = 1/64`.  Exponent alone does nothing; the analytic
point is the size of the moment sums at heuristic truth
(`mu2` sum `>> delta^2`, `mu4` sum `<< delta^4`), which is
heuristic/OPEN input, not proved here. -/
theorem mu2_bound_does_not_exclude_exception :
    sumRat [0, -2, -2, -2] = 4 * (-3 / 2)
      ∧ (-3 / 2 : Rat) <= -1
      ∧ sumPos2 (deviations (-3 / 2) [0, -2, -2, -2]) / 4 = 9 / 16
      ∧ ((1 : Rat) - 1 / 2) ^ 2 / 4 = 1 / 16
      ∧ sumPos4 (deviations (-3 / 2) [0, -2, -2, -2]) / 4 = 81 / 64
      ∧ ((1 : Rat) - 1 / 2) ^ 4 / 4 = 1 / 64
      ∧ countGt (-(1 / 2)) [0, -2, -2, -2] = 1
      ∧ (0 : Rat) ∈ [0, -2, -2, -2] ∧ -(1 / 2 : Rat) < 0 := by
  refine ⟨?_, by grind, ?_, by grind, ?_, by grind, ?_, by simp, by grind⟩
  · simp [sumRat]; grind
  · simp [deviations, sumPos2, sumRat, posPart]; grind
  · simp [deviations, sumPos4, sumRat, posPart]; grind
  · simp [countGt]; grind

/-- **Mu2 vs mu4 scale separation, finite shadow (abstract
deviation lists, `delta = 1/10`, window size `100`).**  Typical
deviations `1/32` everywhere: `mu2` sum `25/256` (`approx 0.098`,
about `10x delta^2`), `mu4` sum `25/262144 < delta^4 = 1/10000`,
no exception — consistent with (2).  Replace one entry by a spike
`1/5`: one exception, `mu2` sum still within `2x` of the no-spike
value (second moment barely distinguishes the two lists), while
`mu4` sum jumps above `10 * delta^4` (fourth moment detects the
spike).  This mirrors, at toy scale only, why a `mu2` bound at
heuristic-truth size cannot union-bound to zero exceptions while
an `mu4` bound at heuristic-truth size would
(../objective-variation-band.md §1.4).  MODEL illustration; the
lists are abstract `e`-lists, not claimed deviations of any actual
window, and no analytic estimate is asserted. -/
theorem mu2_mu4_scale_shadow :
    sumPos2 (List.replicate 100 (1 / 32)) = 25 / 256
      ∧ sumPos4 (List.replicate 100 (1 / 32)) = 25 / 262144
      ∧ sumPos4 (List.replicate 100 (1 / 32)) < (1 / 10 : Rat) ^ 4
      ∧ countGt (1 / 10) (List.replicate 100 (1 / 32)) = 0
      ∧ countGt (1 / 10) ((1 / 5 : Rat) :: List.replicate 99 (1 / 32)) = 1
      ∧ sumPos2 ((1 / 5 : Rat) :: List.replicate 99 (1 / 32))
          <= 2 * sumPos2 (List.replicate 100 (1 / 32))
      ∧ 10 * (1 / 10 : Rat) ^ 4
          <= sumPos4 ((1 / 5 : Rat) :: List.replicate 99 (1 / 32)) := by
  have h2 : sumPos2 (List.replicate 100 (1 / 32 : Rat)) = 25 / 256 := by
    rw [sumPos2_replicate (by grind)]; grind
  have h4 : sumPos4 (List.replicate 100 (1 / 32 : Rat)) = 25 / 262144 := by
    rw [sumPos4_replicate (by grind)]; grind
  have hcount0 : countGt (1 / 10 : Rat)
      (List.replicate 100 (1 / 32)) = 0 := by
    apply countGt_eq_zero_of_forall_le
    intro e he
    rw [List.mem_replicate] at he
    rw [he.2]; grind
  have hspike2 : sumPos2 ((1 / 5 : Rat) :: List.replicate 99 (1 / 32))
      = 1 / 25 + 99 / 1024 := by
    simp only [sumPos2, List.map_cons, sumRat]
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= 1 / 5)]
    have hrep : sumRat ((List.replicate 99 (1 / 32 : Rat)).map
        (fun e => (posPart e) ^ 2)) = 99 / 1024 := by
      have := sumPos2_replicate (a := (1 / 32 : Rat)) (by grind) 99
      unfold sumPos2 at this
      rw [this]; grind
    rw [hrep]; grind
  have hspike4 : sumPos4 ((1 / 5 : Rat) :: List.replicate 99 (1 / 32))
      = 1 / 625 + 99 / 1048576 := by
    simp only [sumPos4, List.map_cons, sumRat]
    rw [posPart_of_nonneg (by grind : (0 : Rat) <= 1 / 5)]
    have hrep : sumRat ((List.replicate 99 (1 / 32 : Rat)).map
        (fun e => (posPart e) ^ 4)) = 99 / 1048576 := by
      have := sumPos4_replicate (a := (1 / 32 : Rat)) (by grind) 99
      unfold sumPos4 at this
      rw [this]; grind
    rw [hrep]; grind
  refine ⟨h2, h4, by rw [h4]; grind, hcount0, ?_, by rw [hspike2, h2]; grind,
    by rw [hspike4]; grind⟩
  simp [countGt]
  grind

/-! ## Axiom audit (printed on build) -/

#print axioms markov4_gt
#print axioms markov4_ge
#print axioms markov2_gt
#print axioms no_exception_of_sumPos4_lt
#print axioms countGt_eq_zero_of_sumPos4_lt
#print axioms window_exception_count_mul_le
#print axioms window_exception_count_mul_le_normalized
#print axioms window_all_le_of_mu4_le
#print axioms window_all_le_of_mu4plus_lt
#print axioms markov4_ge_sharp
#print axioms markov4_gt_near_sharp
#print axioms mu2_bound_does_not_exclude_exception
#print axioms mu2_mu4_scale_shadow

end DyasFourthMoment
