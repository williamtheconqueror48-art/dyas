/-
  Directive13.lean — DYAS Directive 13 (directive13-avg-main.md +
  fragments A Lambda_Q, B assembly, C literature/Lean):
  AVG-MAIN CONDITIONAL on US2'' + LAYER (+ Siegel-Walfisz).

  Formalised: h_Q coefficient form h_Q(d·a²) = mu(d)·mu(a) as
  finite signed algebra (mu values abstract in {-1,0,1});
  convolution reduction I = Σ_n h_Q(n)·I_pl(x/n) as finite sum
  reindexing core; D0/D1/D2 coefficient algebra including the
  ell = L/3 factors 3 and 9; c2, g1, g2 definition identities;
  G1/G2/G3-LAYER/US2''/Saias/Siegel-Walfisz as explicit
  hypothesis definitions; conditional error-budget assembly
  (US2'' + LAYER + SW allowances sum to AVG-MAIN allowance);
  arbitrary-Q uniformity false finite example shape (I = 0 vs
  positive main term); log-budget necessity; primorial sharpness
  arithmetic (absolute remainder false: S1 growth beats fixed
  allowance); normalisation 2/X not 2/Y algebra; singular-series
  and 1/W expansion interfaces; multiplicative error propagation
  (density false by pi²/4 scales the limit).

  NOT proved: US2'', LAYER (G1/G3), G2 moments, Saias citation
  G5, AVG-MAIN unconditional, PROP/DENS-1, MIN, BIL-MAIN,
  separation, Goldbach.  rho/log/Phi/Mellin/zeta/Mertens/PNT/
  Siegel-Walfisz/BT membership are analytic: hypotheses or
  text-only.  No sorry/admit/native_decide/axiom.
-/

namespace DyasDirective13

/-! ## Finite sums -/

def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

theorem sumRat_map_add {α : Type} (f g : α → Rat) (xs : List α) :
    sumRat (xs.map (fun i => f i + g i)) =
      sumRat (xs.map f) + sumRat (xs.map g) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; grind
  | cons x xs ih => simp only [List.map_cons, sumRat]; grind

theorem sumRat_map_mul_left {α : Type} (c : Rat) (f : α → Rat)
    (xs : List α) :
    sumRat (xs.map (fun i => c * f i)) = c * sumRat (xs.map f) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; grind
  | cons x xs ih => simp only [List.map_cons, sumRat]; grind

theorem sumRat_le_of_forall {xs : List Rat} {a : Rat}
    (h : ∀ x ∈ xs, x ≤ a) : sumRat xs ≤ a * xs.length := by
  induction xs with
  | nil => simp only [sumRat, List.length_nil]; grind
  | cons x xs ih =>
    have hx : x ≤ a := h x (by simp)
    have ih' := ih (fun y hy => h y (by simp [hy]))
    simp only [sumRat, List.length_cons]; grind

/-! ## h_Q coefficients: h_Q(d·a²) = mu(d)·mu(a)

G_Q(s) = ∏_{p∈Q, p≤z}(1-p^{-s}) · ∏_{p≤z, p∉Q}(1-p^{-2s}) has
explicit coefficients: h_Q(d a²) = mu(d) mu(a) for d | P_{Q,z},
a squarefree z-smooth coprime to Q, else 0 [PROVED algebra in
report].  Finite core: mu values in {-1, 0, 1}; product of two
mu values is in {-1,0,1}; support condition else-0. -/

/-- mu value type: -1, 0, or 1 (abstract). -/
def IsMuValue (m : Rat) : Prop := m = -1 ∨ m = 0 ∨ m = 1

theorem mu_mul_isMuValue {m1 m2 : Rat}
    (h1 : IsMuValue m1) (h2 : IsMuValue m2) :
    IsMuValue (m1 * m2) := by
  rcases h1 with rfl | rfl | rfl <;> rcases h2 with rfl | rfl | rfl <;>
    simp only [IsMuValue] <;> grind

/-- h_Q coefficient definition (finite form): mu(d)·mu(a) on
support, 0 off support. -/
def hQ (muD muA : Rat) (onSupport : Bool) : Rat :=
  if onSupport then muD * muA else 0

theorem hQ_on_support (muD muA : Rat) :
    hQ muD muA true = muD * muA := rfl

theorem hQ_off_support (muD muA : Rat) :
    hQ muD muA false = 0 := rfl

theorem hQ_isMuValue {muD muA : Rat} (b : Bool)
    (hD : IsMuValue muD) (hA : IsMuValue muA) :
    IsMuValue (hQ muD muA b) := by
  cases b
  · simp only [hQ]; exact Or.inr (Or.inl rfl)
  · simp only [hQ]; exact mu_mul_isMuValue hD hA

/-- Convolution reduction finite core: I = Σ_n h_Q(n)·I_pl(x/n)
over a finite index list.  If each term splits as
h_n·(main_n + err_n) then I = Σ h_n·main_n + Σ h_n·err_n:
the exact convolution identity plus error separation.  The
analytic identification of I_pl asymptotics (Saias Psi-Lambda)
is CONDITIONAL on citation G5, hypothesis below. -/
theorem convolution_split {α : Type} (h main err : α → Rat)
    (xs : List α) :
    sumRat (xs.map (fun n => h n * (main n + err n))) =
      sumRat (xs.map (fun n => h n * main n)) +
        sumRat (xs.map (fun n => h n * err n)) := by
  rw [← sumRat_map_add]
  congr 1
  apply List.map_congr_left
  intro n _
  grind

/-- Signed cancellation price: absolute estimation of Σ h_n·e_n
loses the sign; |Σ h_n e_n| ≤ Σ |e_n| when |h_n| ≤ 1, and the
loss factor is exactly the G3/LAYER issue (absolute gives
(1+S1)^4, signed bound (1+S1)^2 needed).  Finite form with
two-sided bounds. -/
theorem signed_sum_abs_le {α : Type} (h e : α → Rat) (xs : List α)
    (hh : ∀ n ∈ xs, h n ≤ 1 ∧ -(h n) ≤ 1)
    (he : ∀ n ∈ xs, 0 ≤ e n) :
    sumRat (xs.map (fun n => h n * e n)) ≤ sumRat (xs.map e) ∧
      -(sumRat (xs.map (fun n => h n * e n))) ≤ sumRat (xs.map e) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; constructor <;> grind
  | cons x xs ih =>
    have hx := hh x (by simp)
    have hex : 0 ≤ e x := he x (by simp)
    have ih' := ih (fun n hn => hh n (by simp [hn]))
      (fun n hn => he n (by simp [hn]))
    simp only [List.map_cons, sumRat]
    have h1 : h x * e x ≤ e x := by
      have := Rat.mul_le_mul_of_nonneg_right hx.1 hex
      grind
    have h2 : -(h x * e x) ≤ e x := by
      have := Rat.mul_le_mul_of_nonneg_right hx.2 hex
      grind
    constructor <;> grind

/-! ## Coefficient algebra D0, D1, D2; c2, g1, g2

Report §1: D0 = G_Q(1)·rho(u), D1 = 3·kappa1/m0,
D2 = 9·G_Q(1)·rho''(u)·c2/m0 (u ≠ 2),
c2 = m2/2 + m1(gamma+g1) + m0(-gamma1 + gamma·g1 + g2),
g1 = c_sq + S1, g2 = (1/2)[g1² + c_sq' - S2].
All abstract rationals; rho, gamma, moments analytic. -/

/-- g1, g2, c2 definitions as functions of abstract constants. -/
def g1Of (csq S1 : Rat) : Rat := csq + S1

def g2Of (csq S1 csq' S2 : Rat) : Rat :=
  (1 / 2) * ((g1Of csq S1) ^ 2 + csq' - S2)

def c2Of (m0 m1 m2 gamma gamma1 csq S1 csq' S2 : Rat) : Rat :=
  m2 / 2 + m1 * (gamma + g1Of csq S1) +
    m0 * (-gamma1 + gamma * g1Of csq S1 + g2Of csq S1 csq' S2)

/-- D1 factor 3 and D2 factor 9 are exactly ell = L/3:
1/ell = 3/L, 1/ell² = 9/L² (cf. Directive10.ell_factors). -/
theorem D_factors_from_ell {L : Rat} (hL : L ≠ 0) :
    1 / (L / 3) = 3 / L ∧ 1 / (L / 3) ^ 2 = 9 / L ^ 2 := by
  constructor <;> grind

/-- Expansion assembly algebra: I = x·G·[m0·rho + A/ell + B/ell²]
+ E_conv with ell = L/3 equals x·G·m0·rho + 3x·G·A/L +
9x·G·B/L² + E_conv.  Coefficient bookkeeping must not drop
the 3, 9 (report §3 normalisation warnings). -/
theorem expansion_assembly (x G m0 rho A B E L : Rat) (hL : L ≠ 0) :
    x * G * (m0 * rho + A / (L / 3) + B / (L / 3) ^ 2) + E =
      x * G * m0 * rho + 3 * x * G * A / L + 9 * x * G * B / L ^ 2 + E := by
  grind

/-- B2conv explicit signed sum form: B2 = G^{-1}·Σ h_Q(n)·H(log n)/n
is an explicit signed sum, not error absorption.  Algebra:
G·B2 = Σ term when G ≠ 0. -/
theorem B2conv_def {G S : Rat} (hG : G ≠ 0) :
    G * (S / G) = S := by grind

/-! ## Named gaps G1, G2, G3/LAYER, G5; US2''

Hypothesis definitions only.  Status per report: G1 OPEN,
G2 DERIVABLE not executed, G3/LAYER OPEN, G5 citation check,
US2'' DERIVABLE not proved. -/

/-- Abstract two-sided error control. -/
def ErrorControl (err allowance : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    err n ≤ allowance n ∧ -(err n) ≤ allowance n

/-- G1 plain layer (OPEN): B2pl(v,ell;Phi) = O(1) uniform
v ∈ [1/2,3] plus identification away from v=2. -/
def G1Hypothesis (layer allowance : Nat → Rat) : Prop :=
  ErrorControl layer allowance

/-- G2 extremal moments (DERIVABLE, not executed):
R_Q ≪ (1+S1)², M_k^abs ≪ G_Q(1)(1+S1)^{k+2}. -/
def G2Hypothesis (moment allowance : Nat → Rat) : Prop :=
  ErrorControl moment allowance

/-- G3 / LAYER signed bound (OPEN): B2conv = O((1+S1)²) in
layer, or localisation, or tau-integral structure.  The exact
missing uniformity; US2'' alone permits Theta(Y/L) layer error
in C_d (report §2). -/
def LayerHypothesis13 (layer allowance : Nat → Rat) : Prop :=
  ErrorControl layer allowance

/-- G5 Saias citation (CONDITIONAL): Psi-Lambda theorem at
quoted uniformity/error shape; Psi = Lambda exact for X ≤ z
is the finite-range part. -/
def SaiasHypothesis (err allowance : Nat → Rat) : Prop :=
  ErrorControl err allowance

/-- US2'' (DERIVABLE, not proved): expansion with relative
remainder O(x·G_Q(1)(1+S1)³/ell³), sharp + smooth Phi,
log-budget on Q. -/
def Us2DoublePrime13 (I main layer rem allowance : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    I n = main n + layer n + rem n ∧
      rem n ≤ allowance n ∧ -(rem n) ≤ allowance n

/-- Siegel-Walfisz (standard, ineffective; sole ineffectivity
in AVG-MAIN): hypothesis definition. -/
def SiegelWalfisz13 (err allowance : Nat → Rat) : Prop :=
  ErrorControl err allowance

/-- Principal lemma conditional form: C_d(Phi) =
-(1-ln2)·m0·Y/L + error, m0 = 1/2, uniform odd d ≤ L^B.
Hypothesis/statement definition; conditional on US2'' + LAYER. -/
def PrincipalLemma13 (C main err : Nat → Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n → ∀ d : Nat,
    C n d = main n d + err n d

/-- AVG-MAIN conditional statement: mean → -C2(1-ln2) with
error O(loglogX/logX), ineffective threshold.  Epsilon-form
definition; CONDITIONAL on US2'' + LAYER + Siegel-Walfisz,
not proved unconditionally. -/
def AvgMain13 (mean : Nat → Rat) (c0 : Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    mean n - (-c0) ≤ eps ∧ (-c0) - mean n ≤ eps

/-- Conditional assembly error budget: three controlled errors
(US2'' remainder, LAYER, Siegel-Walfisz) sum to a controlled
total.  This is the complete conditional implication at the
level core Lean can certify; that the decomposition holds with
the stated allowances is exactly US2'' + LAYER + SW. -/
theorem assembly_error_budget {e1 e2 e3 a1 a2 a3 : Rat}
    (h1 : e1 ≤ a1 ∧ -e1 ≤ a1) (h2 : e2 ≤ a2 ∧ -e2 ≤ a2)
    (h3 : e3 ≤ a3 ∧ -e3 ≤ a3) :
    e1 + e2 + e3 ≤ a1 + a2 + a3 ∧
      -(e1 + e2 + e3) ≤ a1 + a2 + a3 := by
  constructor <;> grind

/-- AVG-MAIN from mean = -c0 + err with err → 0 (epsilon form):
the abstract final step.  Content is err → 0, supplied by
US2'' + LAYER + SW assembly in the report, not proved here. -/
theorem avgMain13_of_err {mean err : Nat → Rat} {c0 : Rat}
    (hmean : ∀ n, mean n = -c0 + err n)
    (herr : ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
      err n ≤ eps ∧ -(err n) ≤ eps) :
    AvgMain13 mean c0 := by
  intro eps heps
  obtain ⟨N0, hN0⟩ := herr eps heps
  exact ⟨N0, fun n hn => by
    have h := hN0 n hn; rw [hmean n]; constructor <;> grind⟩

/-- Exceptional set may contain any specified N; AVG-MAIN has
no fixed-N consequence (report verdict).  Counterexample
sequence: -c0 everywhere except at N. -/
theorem avgMain_no_fixed_N (N : Nat) (c0 : Rat) :
    ∃ Y : Nat → Rat, (∀ n : Nat, n ≠ N → Y n = -c0) ∧ Y N = 1 := by
  exact ⟨fun n => if n = N then 1 else -c0,
    fun n hn => by simp [hn], by simp⟩

/-! ## Uniformity obstructions: arbitrary Q, primorial sharpness -/

/-- Arbitrary Q uniformity is FALSE (report §1): Q = {p ≤ z}
gives I = 0 (every n > 1 has a prime factor ≤ z excluded;
n=1 term aside) vs main term x·G_Q(1)·rho(u) positive.
Finite shape: 0 ≠ positive main term.  Log-budget
Σ_{p∈Q} log p ≤ L/2 + B·log L is essential. -/
theorem arbitrary_Q_false_shape {main : Rat} (hmain : 0 < main) :
    (0 : Rat) ≠ main := by grind

/-- Primorial sharpness: absolute remainder O(x·loglogY/L³)
false; relative scale (1+S1)³ with S1 ~ loglogY extremal.
Finite core: (1+S1)³ beats any fixed multiple of (1+S1)². -/
theorem primorial_remainder_sharp (C : Rat) :
    ∃ S1 : Rat, 0 < S1 ∧ C * (1 + S1) ^ 2 < (1 + S1) ^ 3 := by
  by_cases hC : 0 ≤ C
  · refine ⟨C + 1, by grind, ?_⟩
    have e3 : (1 + (C + 1)) ^ 3 = (1 + (C + 1)) ^ 2 * (1 + (C + 1)) := by
      grind
    have e2 : (1 + (C + 1)) ^ 2 = (1 + (C + 1)) * (1 + (C + 1)) := by grind
    have hpos : (0 : Rat) < (1 + (C + 1)) ^ 2 := by
      rw [e2]; exact Rat.mul_pos (by grind) (by grind)
    rw [e3]
    have hlt : C * (1 + (C + 1)) ^ 2 <
        (1 + (C + 1)) * (1 + (C + 1)) ^ 2 :=
      Rat.mul_lt_mul_of_pos_right (by grind) hpos
    grind
  · refine ⟨1, by grind, ?_⟩
    have e3 : (1 + (1 : Rat)) ^ 3 = 8 := by grind
    have e2 : (1 + (1 : Rat)) ^ 2 = 4 := by grind
    rw [e3, e2]; grind

/-- G2 sharp primorial scales: R_Q ≍ S1², G_Q(1) ~ e^{-gamma}/S1
— absolute estimation loss exactly R_Q.  Algebra: if absolute
bound is (1+S1)^4-scale and signed bound (1+S1)^2-scale, ratio
is (1+S1)², unbounded.  Finite form. -/
theorem absolute_loss_unbounded (C : Rat) :
    ∃ S1 : Rat, 0 < S1 ∧ C * (1 + S1) ^ 2 < (1 + S1) ^ 4 := by
  obtain ⟨S1, hS1, h⟩ := primorial_remainder_sharp C
  refine ⟨S1, hS1, ?_⟩
  have e4 : (1 + S1) ^ 4 = (1 + S1) ^ 3 * (1 + S1) := by grind
  have e3 : (1 + S1) ^ 3 = (1 + S1) ^ 2 * (1 + S1) := by grind
  have hpos : (0 : Rat) < (1 + S1) ^ 2 := by
    have e2 : (1 + S1) ^ 2 = (1 + S1) * (1 + S1) := by grind
    rw [e2]; exact Rat.mul_pos (by grind) (by grind)
  rw [e4]
  by_cases hC : 0 ≤ C
  · have h1 : C * (1 + S1) ^ 2 < (1 + S1) ^ 3 := h
    have h2 : (1 + S1) ^ 3 ≤ (1 + S1) ^ 3 * (1 + S1) := by
      have h3 : (0 : Rat) ≤ (1 + S1) ^ 3 := by
        rw [e3]
        exact Rat.mul_nonneg (by grind) (by grind)
      have h4 := Rat.mul_le_mul_of_nonneg_left
        (a := 1) (b := 1 + S1) (c := (1 + S1) ^ 3) (by grind) h3
      grind
    grind
  · have h1 : C * (1 + S1) ^ 2 ≤ 0 := by
      have := Rat.mul_nonneg (a := -C) (b := (1 + S1) ^ 2)
        (by grind) (by grind)
      grind
    have h2 : (0 : Rat) < (1 + S1) ^ 3 * (1 + S1) := by
      rw [e3]
      exact Rat.mul_pos (Rat.mul_pos hpos (by grind)) (by grind)
    grind

/-! ## Assembly normalisation warnings (report §3) -/

/-- Block factor 2/X, not 2/Y: using Y in place of X scales the
mean by X/Y; at Y = X/2-style relation this is the spurious
ln2-type error.  Algebra: (2/Y)·S = (X/Y)·((2/X)·S), X,Y ≠ 0. -/
theorem block_factor_normalisation {X Y S : Rat}
    (hX : X ≠ 0) (_hY : Y ≠ 0) :
    (2 / Y) * S = (X / Y) * ((2 / X) * S) := by grind

/-- Multiplicative errors scale the limit and do not cancel:
if the density factor is false by factor k ≠ 1 (e.g. pi²/4 for
S-density), the resulting limit is k·c0 ≠ c0 for c0 ≠ 0. -/
theorem multiplicative_error_scales_limit {k c0 : Rat}
    (hk : k ≠ 1) (hc0 : c0 ≠ 0) : k * c0 ≠ c0 := by
  intro h
  apply hk
  have : (k - 1) * c0 = 0 := by grind
  rcases Rat.mul_eq_zero.mp this with h1 | h2
  · grind
  · exact absurd h2 hc0

/-- Odd restriction omission doubles: sum over all d vs odd d
with equal halves — algebra form: total = odd + even, even = odd
⇒ total = 2·odd. -/
theorem odd_restriction_doubling {odd even : Rat}
    (h : even = odd) : odd + even = 2 * odd := by grind

/-- Singular series assembly interface: Σ_{d odd} mu(d)/phi(d)²
= C2 [PROVED in report, analytic]; 1/W expansion exact.
Hypothesis definition for the singular-series value; the
algebraic use is: main = C2 · (1-ln2) form. -/
def SingularSeriesHypothesis (seriesSum C2 : Rat) : Prop :=
  seriesSum = C2

theorem avgMain_constant_form {C2 ln2 seriesSum : Rat}
    (h : SingularSeriesHypothesis seriesSum C2) :
    seriesSum * (1 - ln2) = C2 * (1 - ln2) := by rw [h]

/-- f-moment accumulation interface (report §3): remainder via
Σ f(b')(1+S1)³ ≪ L giving O(Y(logloglogY)³/L²).  Finite form:
per-term allowance sum.  The moment bound itself is analytic. -/
theorem f_moment_accumulation {terms : List Rat} {a : Rat}
    (h : ∀ x ∈ terms, x ≤ a) :
    sumRat terms ≤ a * terms.length :=
  sumRat_le_of_forall h

end DyasDirective13
