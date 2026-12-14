import DyasResearch.BilinearClosure
import DyasResearch.SiteClaims

/-
  Directive15.lean — DYAS Directive 15, fragment C
  (../directive15-C-adversarial-lean.md): adversarial audit of the
  spectral route (Heath-Brown + delta + Voronoi + Kuznetsov,
  MISS-SPEC), against the parity twist, circularity, uniformity
  and constants.

  Formalised here, all finite/conditional algebra over Rat:
  * coefficient replacement in a spectral coefficient sum
    A(a) = sum_D a_D * w_D (w_D abstract: lambda_j(D)/sqrt D times
    log factors): exact difference formula; global sign flip
    negates A; replacing truncated mu by |mu| / all-ones changes A
    by an explicit signed sum; L2 mass sum a_D^2 is invariant
    under arbitrary pointwise sign flips while A is not (finite
    counterexample) — the large-sieve blindness in miniature.
  * mollifier-length extension: A over a longer index list splits
    as short + tail exactly; no bound on the short sum controls
    the tail (finite counterexample).  Ratio-1 vs 1/4 and the
    M = T^2 balance are exponent arithmetic: j/k > 1/2 pieces
    overshoot for every k, worst piece j = k always present.
  * joint alternating sum: piece bounds do not bound the joint
    sum below the sum of piece bounds without cancellation input
    (finite two-piece example: pieces +x, -x + delta).
  * parity twist: BIL-MAIN / MIN false at the twist value
    L'/W = +0.9152 (rational proxy 9152/10000) for every eta, c > 0;
    any proof from inputs true in the twist proves it there
    (abstract logic); Type-I-preserving data cannot separate.
  * MISS-SPEC => MIN conditional chain with constants, and the
    converse equivalence: given the exact decomposition
    L = main + E_spec, the one-sided MISS-SPEC bound at margin c
    is EQUIVALENT to MIN at margin c modulo the main-term
    evaluation — non-circular reformulation, equivalent strength.
  * quantifier mismatch: family/window average and RMS bounds do
    not imply a fixed-N bound (finite spike counterexamples);
    per-form uniformity does not uniformise (quantifier swap
    counterexample).
  * constants audit arithmetic (rational proxies of the report's
    decimals): gap twist-to-heuristic, factor over allowance.

  NOT proved: MISS-SPEC, MIN, BIL-MAIN, separation, Goldbach;
  Kuznetsov/Motohashi/large-sieve/subconvexity are literature,
  text-only.  No sorry/admit/native_decide/axiom; open estimates
  appear only as explicit hypothesis definitions.
-/

namespace DyasDirective15

open DyasStatements DyasBilinearClosure

/-! ## Finite coefficient sums: A(a) = sum_D a_D * w_D -/

def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

/-- Spectral coefficient sum over a finite index list:
`A(a) = Σ_D a_D · w_D`, `a` the (truncated-Möbius) coefficients,
`w` abstract spectral weights. -/
def coeffSum {α : Type} (a w : α → Rat) (xs : List α) : Rat :=
  sumRat (xs.map (fun D => a D * w D))

theorem sumRat_map_add {α : Type} (f g : α → Rat) (xs : List α) :
    sumRat (xs.map (fun i => f i + g i)) =
      sumRat (xs.map f) + sumRat (xs.map g) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; grind
  | cons x xs ih => simp only [List.map_cons, sumRat]; grind

theorem sumRat_map_neg {α : Type} (f : α → Rat) (xs : List α) :
    sumRat (xs.map (fun i => -f i)) = -sumRat (xs.map f) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; grind
  | cons x xs ih => simp only [List.map_cons, sumRat]; grind

/-- Exact coefficient-replacement identity: swapping the
coefficient sequence `a` for `a'` changes the spectral sum by
exactly `Σ (a' - a)·w`.  There is no smaller "spectral" error:
the whole parity content sits in this difference. -/
theorem coeffSum_replace {α : Type} (a a' w : α → Rat)
    (xs : List α) :
    coeffSum a' w xs =
      coeffSum a w xs + coeffSum (fun D => a' D - a D) w xs := by
  unfold coeffSum
  rw [← sumRat_map_add]
  congr 1
  apply List.map_congr_left
  intro D _
  grind

/-- Global sign flip of coefficients negates the spectral sum. -/
theorem coeffSum_neg {α : Type} (a w : α → Rat) (xs : List α) :
    coeffSum (fun D => -a D) w xs = -coeffSum a w xs := by
  unfold coeffSum
  rw [← sumRat_map_neg]
  congr 1
  apply List.map_congr_left
  intro D _
  grind

/-- Replacing truncated μ by |μ| (resp. all-ones on support):
if `a D ∈ {-1, 0}` on the list and `a' D = -a D` there, the
replacement negates those terms; in particular for μ-values the
|μ| sum differs from the μ sum by twice the negative part.
Finite form: `a' = |a|` pointwise with `a D = -1 ∨ a D = 0 ∨
a D = 1` gives `coeffSum a' w - coeffSum a w =
2 * coeffSum (fun D => if a D = -1 then 1 else 0) w`. -/
theorem coeffSum_abs_sub {α : Type} (a w : α → Rat) (xs : List α)
    (ha : ∀ D ∈ xs, a D = -1 ∨ a D = 0 ∨ a D = 1) :
    coeffSum (fun D => if a D = -1 then 1 else a D) w xs -
        coeffSum a w xs =
      2 * coeffSum (fun D => if a D = -1 then 1 else 0) w xs := by
  induction xs with
  | nil => simp only [coeffSum, List.map_nil, sumRat]; grind
  | cons x xs ih =>
    have hx := ha x (by simp)
    have ih' := ih (fun D hD => ha D (by simp [hD]))
    simp only [coeffSum, List.map_cons, sumRat] at ih' ⊢
    rcases hx with h | h | h <;> simp [h] <;> grind

/-! ## L2 blindness: sign flips preserve mass, not the sum -/

/-- L2 coefficient mass `Σ a_D²` (what the spectral large sieve
sees after Cauchy–Schwarz). -/
def l2Mass {α : Type} (a : α → Rat) (xs : List α) : Rat :=
  sumRat (xs.map (fun D => a D * a D))

/-- Arbitrary pointwise sign flips preserve L2 mass exactly. -/
theorem l2Mass_sign_flip {α : Type} (a s : α → Rat) (xs : List α)
    (hs : ∀ D ∈ xs, s D = 1 ∨ s D = -1) :
    l2Mass (fun D => s D * a D) xs = l2Mass a xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := hs x (by simp)
    have ih' := ih (fun D hD => hs D (by simp [hD]))
    simp only [l2Mass, List.map_cons, sumRat] at ih' ⊢
    rcases hx with h | h <;> simp [h] <;> grind

/-- But the signed spectral sum is not determined by L2 mass:
two coefficient sequences with equal mass and opposite sums.
Hence any bound factoring through `Σ|a_D|²` alone (large sieve
at balance, RMS moments) is parity-blind. -/
theorem l2Mass_does_not_determine_coeffSum :
    ∃ a a' w : Nat → Rat, ∃ xs : List Nat,
      l2Mass a xs = l2Mass a' xs ∧
      coeffSum a w xs = 2 ∧ coeffSum a' w xs = -2 := by
  refine ⟨fun _ => 1, fun _ => -1, fun _ => 1, [0, 1], ?_, ?_, ?_⟩ <;>
    simp [l2Mass, coeffSum, sumRat] <;> grind

/-! ## Mollifier length: extension splits, tail uncontrolled -/

theorem sumRat_append (xs ys : List Rat) :
    sumRat (xs ++ ys) = sumRat xs + sumRat ys := by
  induction xs with
  | nil => simp only [List.nil_append, sumRat]; grind
  | cons x xs ih => simp only [List.cons_append, sumRat]; grind

/-- Lengthening the mollifier: `A` over `xs ++ ys` is exactly
`A` over `xs` plus the tail over `ys`.  A bound proved at one
length says nothing at another without a tail estimate. -/
theorem coeffSum_append {α : Type} (a w : α → Rat)
    (xs ys : List α) :
    coeffSum a w (xs ++ ys) =
      coeffSum a w xs + coeffSum a w ys := by
  unfold coeffSum
  rw [List.map_append, sumRat_append]

/-- Finite counterexample: short sum = 0 (perfect cancellation),
extended sum arbitrary.  Mollifier-length escapes must bound
the tail, which is the same problem at the longer length. -/
theorem mollifier_extension_uncontrolled :
    ∃ a w : Nat → Rat, ∃ xs ys : List Nat,
      coeffSum a w xs = 0 ∧ coeffSum a w (xs ++ ys) = 100 := by
  refine ⟨fun _ => 1, fun n => if n = 0 then 1 else if n = 1 then -1
    else 100, [0, 1], [2], ?_, ?_⟩ <;>
    simp [coeffSum, sumRat] <;> grind

/-! ## Exponent arithmetic: balance M = T², ratio 1 vs 1/4,
    pieces j/k > 1/2, worst piece j = k -/

/-- Heath–Brown piece `j` of order `k`: coefficient length
exponent `j/k`, spectral window `T_j²` exponent `j/k` — they are
equal (balance), and the Cauchy scaling exponent `1/2 + j/k`
exceeds the needed exponent `1` iff `j/k > 1/2`.  Rational
form: for `0 < k`, `1/2 + j/k > 1 ↔ 2j > k`. -/
theorem piece_overshoots_iff {j k : Rat} (hk : 0 < k) :
    (1 / 2 + j / k > 1 ↔ k < 2 * j) := by
  have hkne : k ≠ 0 := by grind
  have hqk : (j / k) * k = j := by grind
  constructor
  · intro h
    have h2 := Rat.mul_lt_mul_of_pos_right h hk
    have h3 : (1 / 2 + j / k) * k = k / 2 + j := by grind
    grind
  · intro h
    by_cases hc : (1 : Rat) < 1 / 2 + j / k
    · exact hc
    · exfalso
      have h2 : (1 / 2 + j / k) * k ≤ 1 * k :=
        Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
      have h3 : (1 / 2 + j / k) * k = k / 2 + j := by grind
      grind

/-- For every Heath–Brown order `k ≥ 1` the worst piece `j = k`
overshoots: `1/2 + k/k = 3/2 > 1`, an `N^{1/2}` overshoot
against the needed `N/log N` scale.  No choice of `k` removes
it; shrinking `z_0` moves mass between pieces, never deletes
the `j = k` piece. -/
theorem worst_piece_always_overshoots {k : Rat} (hk : 0 < k) :
    1 / 2 + k / k = 3 / 2 ∧ (3 : Rat) / 2 > 1 := by
  constructor <;> grind

/-- Mollifier-to-family ratio: here length exponent = family
exponent (ratio 1); moment theory (BHKM) needs length exponent
≤ (1/4)·family exponent.  If `Mexp = Fexp > 0` then
`Mexp ≤ Fexp/4` is false. -/
theorem ratio_one_not_quarter {Mexp Fexp : Rat}
    (h : Mexp = Fexp) (hpos : 0 < Fexp) :
    ¬ Mexp ≤ Fexp / 4 := by
  grind

/-- Balance point: large-sieve bound `(T² + M)·‖a‖²` at
`M = T²` is exactly `2M·‖a‖²` — the diagonal bound, no power
saving; improving the constant 2 cannot create one. -/
theorem large_sieve_balance (M mass : Rat) :
    (M + M) * mass = 2 * (M * mass) := by grind

/-! ## Joint alternating sum: piece bounds ≠ joint bound -/

/-- Two HB pieces can each be huge while the joint alternating
sum is small, and conversely piece-wise absolute bounds sum to
the trivial bound: from `|P₁| ≤ B`, `|P₂| ≤ B` alone the best
joint conclusion is `|P₁ + P₂| ≤ 2B`, and it is sharp
(`P₁ = P₂ = B`).  Joint cancellation between pieces is extra
input, exactly the parity content. -/
theorem piece_bounds_sharp :
    ∃ P1 P2 B : Rat, 0 < B ∧ P1 ≤ B ∧ -P1 ≤ B ∧ P2 ≤ B ∧
      -P2 ≤ B ∧ P1 + P2 = 2 * B := by
  exact ⟨1, 1, 1, by grind, by grind, by grind, by grind, by grind,
    by grind⟩

theorem joint_cancellation_is_extra_input :
    ∃ P1 P2 delta : Rat, P1 = 100 ∧ P2 = -100 + delta ∧
      P1 + P2 = delta := by
  exact ⟨100, -99, 1, rfl, by grind, by grind⟩

/-! ## Parity twist: BIL-MAIN / MIN false in the countermodel -/

/-- Twist value proxy: `L'/W = +0.9152 = 2C₂ln2` (decimal proxy
`9152/10000`; the report's value is `2·0.6601618·ln2`). -/
def twistRatio : Rat := 9152 / 10000

/-- At the twist value, BIL-MAIN's conclusion
`S_main ≤ -eta·W` fails for every `eta > 0`, `W > 0`:
`+0.9152·W ≤ -eta·W` is false.  Any argument whose inputs hold
in the twist and which concludes BIL-MAIN is therefore unsound
(next theorem); a valid proof must use an input false there. -/
theorem bilMain_false_at_twist {W eta : Rat}
    (hW : 0 < W) (heta : 0 < eta) :
    ¬ twistRatio * W ≤ -eta * W := by
  intro h
  have h1 : (0 : Rat) < twistRatio * W :=
    Rat.mul_pos (by unfold twistRatio; grind) hW
  have h2 : -eta * W < 0 := by
    have := Rat.mul_pos heta hW
    grind
  grind

/-- Same for MIN at the twist: `L' = +0.9152·W ≤ -c·W` false
for every `c > 0`. -/
theorem min_false_at_twist {W c : Rat}
    (hW : 0 < W) (hc : 0 < c) :
    ¬ twistRatio * W ≤ -c * W :=
  bilMain_false_at_twist hW hc

/-- Abstract twist test (logic): if every input of an argument
holds in a model where the conclusion fails, the argument
cannot be valid.  Formally: from `inputs → conclusion` and
`inputs` in the twist and `¬conclusion` in the twist,
contradiction.  This is the audit applied to each proposed
escape in the report. -/
theorem twist_test {inputs conclusion : Prop}
    (harg : inputs → conclusion) (hin : inputs)
    (hout : ¬ conclusion) : False :=
  hout (harg hin)

/-- Type-I data cannot separate: if a statistic factors through
data `d` with `d a = d a'` (twist preserves `c_main`/Type-I
data), it takes equal values on `a` and its twist `a'`, while
the target correlation differs (previous sections).  Hence no
function of Type-I data alone certifies the sign. -/
theorem typeI_statistic_blind {α β γ : Type}
    (d : α → β) (stat : β → γ) (a a' : α) (h : d a = d a') :
    stat (d a) = stat (d a') := by rw [h]

/-! ## MISS-SPEC: hypothesis, conditional chain, equivalence -/

/-- MISS-SPEC at MIN strength (OPEN hypothesis, never asserted):
the spectral error `E` in the exact decomposition
`L = main + E` satisfies the one-sided bound
`E N ≤ (kappa - c)·W N` eventually, where `main N ≤ -kappa·W N`
is the polar/main-term evaluation (`kappa` proxy `0.2025725`).
This is `Statements.SpectralEstimate` at the needed constant. -/
def MissSpec15 (E W : Nat → Rat) (kappa c : Rat) : Prop :=
  SpectralEstimate E W (kappa - c)

/-- MISS-SPEC (one-sided, constant-factor) + main-term evaluation
+ exact decomposition ⇒ MIN with the same margin `c`.
Conditional implication only; MISS-SPEC itself is OPEN. -/
theorem min_of_missSpec {L main E W : Nat → Rat} {kappa c : Rat}
    (hc : 0 < c) (hdecomp : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W kappa)
    (hmiss : MissSpec15 E W kappa c) :
    MinStatement L W :=
  min_of_main_add_error hc hdecomp hmain hmiss

/-- Converse / equivalence of strength: given the exact
decomposition and a two-sided main-term evaluation
`-kappa·W ≤ main ≤ -kappa·W` eventually (main term identified,
not just bounded above), MIN at margin `c` implies MISS-SPEC
at margin `c`.  So MISS-SPEC-as-needed is not a weaker
statement that happens to imply MIN; modulo the main term it
*is* MIN, relocated onto the spectrum.  Non-circular as a
reformulation (spectrum defined independently), equivalent in
strength — proving it by any means is proving MIN. -/
theorem missSpec_of_min {L main E W : Nat → Rat} {kappa c : Rat}
    (hdecomp : ∀ N, L N = main N + E N)
    (hmainLo : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ main N)
    (hmin : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      L N ≤ -c * W N) :
    MissSpec15 E W kappa c := by
  obtain ⟨N1, h1⟩ := hmainLo
  obtain ⟨N2, h2⟩ := hmin
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN) hev
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN) hev
  have hd := hdecomp N
  grind

/-- Two-sided (asymptotic-strength) MISS-SPEC implies the
one-sided MIN-strength form: `|E| ≤ eps·W` eventually for the
given `eps = kappa - c` gives `E ≤ (kappa-c)·W`.  The site
hypothesis `MissSpecHypothesis` is the eps-form; this is the
fixed-eps step.  Strengthening to `o(W)` is unnecessary for
MIN and unavailable; weakening below one-sided constant-factor
loses MIN (twist: error there is `+1.1178·W`). -/
theorem missSpec15_of_two_sided {E W : Nat → Rat} {kappa c : Rat}
    (h : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      E N ≤ (kappa - c) * W N ∧ -(E N) ≤ (kappa - c) * W N) :
    MissSpec15 E W kappa c := by
  obtain ⟨N0, h0⟩ := h
  exact ⟨N0, fun N hN hev => (h0 N hN hev).1⟩

/-! ## Quantifier mismatch: family average / RMS vs fixed N;
    per-form vs uniform -/

/-- Window average bound does not imply a fixed-N bound:
values `-2, +2` average `0 ≤ 0` while the second value
violates `≤ 0`.  Family/window averaging (spectral large
sieve, moments, almost-all) has exactly this shape. -/
theorem average_not_pointwise :
    ∃ E : Nat → Rat, (E 0 + E 1) / 2 ≤ 0 ∧ ¬ E 1 ≤ 0 := by
  refine ⟨fun n => if n = 0 then -2 else 2, ?_, ?_⟩ <;> simp <;> grind

/-- RMS bound does not imply a fixed-N bound: mean square `≤ 1`
over a window is compatible with a spike `E 1 = 2` compensated
by zeros elsewhere in a longer window; extracting one `N`
from RMS loses `√H`.  Finite form with window length 4. -/
theorem rms_not_pointwise :
    ∃ E : Nat → Rat,
      (E 0 * E 0 + E 1 * E 1 + E 2 * E 2 + E 3 * E 3) / 4 ≤ 1 ∧
      ¬ E 1 ≤ 1 := by
  refine ⟨fun n => if n = 1 then 2 else 0, ?_, ?_⟩ <;> simp <;> grind

/-- Per-form uniformity does not uniformise: `∀ j, ∃ T, P j T`
does not imply `∃ T, ∀ j, P j T` (take `P j T := j ≤ T`).
Spectral bounds with constants/thresholds depending on the
form `j`, the level, or `N` cannot be quoted as uniform in
`N` without this swap, which is exactly the missing input. -/
theorem forall_exists_not_exists_forall :
    (∀ j : Nat, ∃ T : Nat, j ≤ T) ∧
    ¬ ∃ T : Nat, ∀ j : Nat, j ≤ T := by
  constructor
  · intro j; exact ⟨j, Nat.le_refl j⟩
  · rintro ⟨T, hT⟩
    have := hT (T + 1)
    omega

/-- Amplifier arithmetic: gain `√L`-shape vs cost `L`-shape.
If cost multiplies the bound by `L` and gain divides by `g`
with `g * g = L`, `L > 1`, the net factor `L / g = g > 1`:
net loss.  (Abstract form of: no distinguished form at `N`,
so amplification loses `√L`.) -/
theorem amplifier_net_loss {L g : Rat}
    (hg : 0 < g) (hgg : g * g = L) (hL : 1 < L) :
    1 < L / g ∧ L / g = g := by
  have hgne : g ≠ 0 := by grind
  have h1 : L / g = g := by grind
  have hg1 : 1 < g := by
    by_cases hc : 1 < g
    · exact hc
    · exfalso
      have h2 : g * g ≤ 1 * g :=
        Rat.mul_le_mul_of_nonneg_right (by grind) (by grind)
      grind
  exact ⟨by grind, h1⟩

/-! ## Constants audit (rational proxies of report decimals) -/

/-- Heuristic main-term constant proxy `kappa = 0.2025725`
(`C₂(1-ln2)`), twist `0.9152`, provable `|L| ≤ 2.6406W` giving
error allowance usage `2.8432 = 2.6406 + 0.2026`-scale.
Checks: twist-to-heuristic gap `0.9152 + 0.2025725 =
1.1177725` (the `R/W` heuristic `1.1177511` up to proxy
rounding); needed error constant `< 0.2025725` is below the
twist error `1.1177725` by a factor `> 5`; provable error
`2.8432` exceeds allowance `0.2025725` by a factor `> 14`.
All proxy arithmetic; analytic values text-only. -/
theorem constants_audit :
    twistRatio + 2025725 / 10000000 = 11177725 / 10000000 ∧
    5 * (2025725 / 10000000 : Rat) < twistRatio + 2025725 / 10000000 ∧
    14 * (2025725 / 10000000 : Rat) < 28432 / 10000 ∧
    (2025725 / 10000000 : Rat) < twistRatio := by
  unfold twistRatio
  refine ⟨by grind, by grind, by grind, by grind⟩

/-- Saving needed vs on the market, exponent form: needed
`N^{-1/2}` at the worst piece; Weyl subconvexity `N^{-1/12}`,
bilinear Kloosterman `N^{-1/20}` (refereed).  Exponent gaps:
`1/2 - 1/12 = 5/12`, `1/2 - 1/20 = 9/20`, and already at
HB `j = 2, k = 3` needed `1/6` vs `1/20`: gap `7/60`. -/
theorem saving_gaps :
    (1 : Rat) / 2 - 1 / 12 = 5 / 12 ∧
    (1 : Rat) / 2 - 1 / 20 = 9 / 20 ∧
    (1 : Rat) / 6 - 1 / 20 = 7 / 60 := by
  refine ⟨by grind, by grind, by grind⟩

/-- Negative-moment shape: `A_j · B_j ≈ 1` heuristically means
the spectral sum is a mollified negative moment
`Σ λ_j(N) L(1/2,ψ_j)^{a-1}·…`, not Motohashi's positive
`L(1/2,ψ_j)² ≥ 0`.  Sign-definiteness is lost exactly when
the exponent drops below the square: abstract form — from
`x * y = 1` with `x` a truncated inverse, no sign for `x`
follows (`x = -1, y = -1` satisfies it).  Positivity tricks
from Motohashi do not transplant. -/
theorem inverse_product_no_sign :
    ∃ x y : Rat, x * y = 1 ∧ x < 0 ∧ ¬ 0 ≤ x * x * x := by
  exact ⟨-1, -1, by grind, by grind, by grind⟩

#print axioms coeffSum_replace
#print axioms coeffSum_abs_sub
#print axioms l2Mass_sign_flip
#print axioms l2Mass_does_not_determine_coeffSum
#print axioms mollifier_extension_uncontrolled
#print axioms piece_overshoots_iff
#print axioms worst_piece_always_overshoots
#print axioms ratio_one_not_quarter
#print axioms bilMain_false_at_twist
#print axioms twist_test
#print axioms min_of_missSpec
#print axioms missSpec_of_min
#print axioms average_not_pointwise
#print axioms rms_not_pointwise
#print axioms forall_exists_not_exists_forall
#print axioms amplifier_net_loss
#print axioms constants_audit
#print axioms inverse_product_no_sign

end DyasDirective15
