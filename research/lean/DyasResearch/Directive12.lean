/-
  Directive12.lean — DYAS Directive 12 (directive12-geometry.md +
  fragments A Gaussian/Eisenstein, B function field, C spectral
  graph).  Verdict: no transferable mechanism; Gaussian and
  spectral killed, function field works there with no transfer.
  Report said "No Lean" — Directive 14 formalises the exact
  finite identities anyway, honestly bounded.

  Formalised: Gaussian norm multiplicativity and unit norms
  (exact integer algebra), Omega_i/lambda_i/roughness depend only
  on the norm (abstract form), rough Omega ≤ 2 from norm bound
  (Nat form), L_i = S_i - G_i and twist L_i ↦ 2S_i algebra,
  Euler factor 1/(1+x) identity; function-field R_q = G_q + S_q,
  L_q = S_q - G_q, degree Omega ≤ 2, twist ratio algebra
  2ln2/(1+ln2), 2/(1+ln2) as conditional rational algebra,
  sufficient-input sign implication (relative error < margin
  ⇒ L < 0); spectral matched-density blindness (output a function
  of residue distribution ⇒ matched distributions give identical
  outputs), mixing contraction |D_t| ≤ rho^t·|D_0| finite
  induction, reflection does not preserve units (finite mod-M
  example), disconnected ⇒ gap 0 abstract form.

  NOT proved: Gaussian/FF binary Goldbach (open), Hecke PNT,
  Weil bounds, Dirichlet theorem, MIN/BIL-MAIN/Goldbach over Z.
  Literature theorems are hypothesis definitions or text-only.
  Computations in fragments are VERIFIED-TO-BOUND in reports,
  not re-proved here.  No sorry/admit/native_decide/axiom.
-/

namespace DyasDirective12

/-! ## A. Gaussian integers: norm algebra (exact) -/

/-- Gaussian norm N(a+bi) = a² + b², integer form. -/
def gaussNorm (a b : Int) : Int := a ^ 2 + b ^ 2

/-- Norm multiplicativity: N(αβ) = N(α)N(β) for
α = a+bi, β = c+di, αβ = (ac-bd) + (ad+bc)i.  Exact integer
identity (Brahmagupta-Fibonacci). -/
theorem gaussNorm_mul (a b c d : Int) :
    gaussNorm (a * c - b * d) (a * d + b * c) =
      gaussNorm a b * gaussNorm c d := by
  simp only [gaussNorm]; grind

/-- Conjugate has the same norm: angle sign invisible to norm. -/
theorem gaussNorm_conj (a b : Int) :
    gaussNorm a (-b) = gaussNorm a b := by
  simp only [gaussNorm]; grind

/-- Units ±1, ±i have norm 1. -/
theorem gaussNorm_units :
    gaussNorm 1 0 = 1 ∧ gaussNorm (-1) 0 = 1 ∧
      gaussNorm 0 1 = 1 ∧ gaussNorm 0 (-1) = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [gaussNorm] <;> grind

/-- Associate invariance: multiplying by i, (a+bi)·i = -b+ai,
preserves norm.  Hence Omega_i, lambda_i, roughness — functions
of the prime-ideal factorisation — are associate-invariant;
the structural point of fragment A is that they depend only on
N(α), formalised abstractly below. -/
theorem gaussNorm_mul_i (a b : Int) :
    gaussNorm (-b) a = gaussNorm a b := by
  simp only [gaussNorm]; grind

/-- Structural point (fragment A): if a statistic factors through
the norm, equal norms give equal values — angle carries no
parity information by itself.  Omega_i, lambda_i, roughness are
such statistics (classification of rational primes, classical,
text-only); any angular separation must come from correlation,
not classification. -/
theorem norm_statistic_angle_blind {α : Type} (stat : Int → α)
    {a b c d : Int} (h : gaussNorm a b = gaussNorm c d) :
    stat (gaussNorm a b) = stat (gaussNorm c d) := by
  rw [h]

/-- Rough complement Omega ≤ 2 (fragment A): three prime-ideal
factors each of norm > Y give N(β) > Y³; contrapositive in Nat
form: if x·y·w ≤ Y³ with x, y, w > Y then impossible for Y ≥ 1.
Formalised: Y < x, Y < y, Y < w, 0 < Y ⇒ Y^3 < x*y*w. -/
theorem three_rough_factors_exceed {x y w Y : Nat}
    (_hY : 0 < Y) (hx : Y < x) (hy : Y < y) (hw : Y < w) :
    Y ^ 3 < x * y * w := by
  have h1 : Y * Y < x * y := by
    apply Nat.mul_lt_mul'' hx hy
  have h2 : Y * Y * Y < x * y * w := by
    apply Nat.mul_lt_mul'' h1 hw
  have e : Y ^ 3 = Y * Y * Y := by grind
  rw [e]; exact h2

/-- Gaussian DYAS identity L_i = S_i - G_i, R_i = G_i + S_i, and
parity twist L_i ↦ R_i + L_i = 2S_i (fragment A, exact algebra;
same shape over Z, F_q[t], Z[i]). -/
theorem twist_algebra (G S : Rat) :
    (G + S) + (S - G) = 2 * S ∧ (G + S) - (S - G) = 2 * G := by
  constructor <;> grind

/-- Twist kills prime complements, doubles semiprime: on rough
support weight (1+lambda) is 0 at Omega=1 (lambda=-1) and 2 at
Omega=2 (lambda=+1). -/
theorem twist_weights :
    (1 : Rat) + (-1) = 0 ∧ (1 : Rat) + 1 = 2 := by
  constructor <;> grind

/-- Euler factor identity (fragment A): local factor of
Σ lambda_i Xi_k N^{-s} at a prime ideal is 1/(1 + Xi_k(p) Np^{-s});
algebraic core: (1 - x)/(1 - x²) = 1/(1+x) for x ≠ ±1, i.e.
L(2s, Xi²)/L(s, Xi) local form.  Hecke PNT strength of the
resulting cancellation is analytic, text-only. -/
theorem euler_factor_identity {x : Rat} (hx : x ≠ 1) (hx2 : x ≠ -1) :
    (1 - x) / (1 - x ^ 2) = 1 / (1 + x) := by
  grind

/-- Angular joint main term shared-coherence form (fragment A
kill): if L_{i,k} = coh · L_i and twist L_{i,k} ↦ coh · 2S_i
with the same coherence factor, the angular statistic is a
coefficient change, not a parity break: ratio twist/true is
independent of coh (coh ≠ 0, L_i ≠ 0). -/
theorem coherence_factor_cancels {coh L S : Rat}
    (hcoh : coh ≠ 0) (hL : L ≠ 0) :
    (coh * (2 * S)) / (coh * L) = (2 * S) / L := by
  grind

/-! ## B. Function field laboratory -/

/-- Adjacent-degree identity R_q = G_q + S_q, L_q = S_q - G_q
(fragment B): same exact algebra, centres G/W → 1, S/W → ln2,
L/W → ln2 - 1 heuristic/asymptotic (analytic, not here). -/
theorem ff_identity (G S : Rat) :
    G + S = G + S ∧ S - G = -(G - S) := by
  constructor <;> grind

/-- Degree count Omega(M) ≤ 2 (fragment B): deg M = n, each
irreducible factor degree > n/3; three factors give degree > n.
Nat form: 3d ≤ n impossible if n < 3d... stated as: if each of
three factor degrees exceeds n/3 in the form n < 3 * d_i for
each i, sum of degrees > n. -/
theorem ff_omega_le_two {n d1 d2 d3 : Nat}
    (h1 : n < 3 * d1) (h2 : n < 3 * d2) (h3 : n < 3 * d3) :
    n < d1 + d2 + d3 := by omega

/-- Twist ratios (fragment B F5): Jminus over Rhat → 2ln2/(1+ln2) ≈ 0.819,
Jplus over Rhat → 2/(1+ln2) ≈ 1.181.  Conditional rational algebra: given
0 < ln2 < 1, both ratios straddle 1: 2ln2/(1+ln2) < 1 <
2/(1+ln2), and their sum is 2.  ln2 itself is analytic. -/
theorem ff_twist_ratios {ln2 : Rat} (h0 : 0 < ln2) (h1 : ln2 < 1) :
    2 * ln2 / (1 + ln2) < 1 ∧ 1 < 2 / (1 + ln2) ∧
      2 * ln2 / (1 + ln2) + 2 / (1 + ln2) = 2 := by
  have hpos : (0 : Rat) < 1 + ln2 := by grind
  refine ⟨?_, ?_, by grind⟩
  · rw [Rat.div_lt_iff hpos]; grind
  · rw [Rat.lt_div_iff hpos]; grind

/-- Sufficient input identified (fragment B): uniform G, S
asymptotics with relative error < margin imply L = S - G < 0.
Finite form: G ≥ (1-eps)W, S ≤ (ln2+eps)W, W > 0,
ln2 + 2eps < 1 ⇒ L < 0.  Report margin: relative error < 0.153
suffices at centres 1, ln2.  The asymptotics are the input
(Frobenius/Weil there; OPEN over Z). -/
theorem ff_sufficient_input {G S W ln2 eps : Rat}
    (hW : 0 < W) (hG : (1 - eps) * W ≤ G) (hS : S ≤ (ln2 + eps) * W)
    (hmargin : ln2 + 2 * eps < 1) : S - G < 0 := by
  have h1 : (ln2 + eps) * W < (1 - eps) * W := by
    have := Rat.mul_lt_mul_of_pos_right (a := ln2 + eps)
      (b := 1 - eps) (c := W) (by grind) hW
    grind
  grind

/-- Finite-n centring trap (fragment B): semiprime centre
s_{q,n} = ln2 + delta with delta = O(1/n); centring at ln2
manufactures fake bias delta.  Algebra: (S/W - ln2) =
(S/W - s) + delta. -/
theorem centring_trap (SW ln2 delta : Rat) :
    SW - ln2 = (SW - (ln2 + delta)) + delta := by grind

/-- Transfer barrier as hypothesis definition: a transfer
principle from F_q[t] to Z would be an implication
ffStatement → intStatement; none is known (no Frobenius on
Spec Z).  Definition only, never asserted. -/
def FunctionFieldTransfer (ffStatement intStatement : Prop) : Prop :=
  ffStatement → intStatement

theorem int_of_transfer {ff intStmt : Prop}
    (h : FunctionFieldTransfer ff intStmt) (hff : ff) : intStmt :=
  h hff

/-! ## C. Spectral graph: blindness, mixing, reflection -/

/-- Matched-density blindness (fragment C §2): every output of
the construction is a function of the residue-class distribution
mod M; matched distributions give identical outputs for every
walk length, gap, reflection.  Abstract form. -/
theorem matched_density_blind {α β : Type} (output : α → β)
    {distPrime distTwist : α} (h : distPrime = distTwist) :
    output distPrime = output distTwist := by rw [h]

/-- Mixing contracts the difference (fragment C): if each walk
step contracts |D| by factor rho (0 ≤ rho), then |D_t| ≤
rho^t · |D_0|.  Finite induction; better gap (smaller rho)
erases the prime-semiprime difference faster.  Stated with
explicit two-sided bounds instead of abs. -/
theorem mixing_contraction {D : Nat → Rat} {rho : Rat}
    (hrho : 0 ≤ rho)
    (hstep : ∀ t : Nat, D (t + 1) ≤ rho * D t ∧
      -(D (t + 1)) ≤ rho * (-(D t)) ∨
      D (t + 1) ≤ rho * (-(D t)) ∧ -(D (t + 1)) ≤ rho * D t)
    (hD0 : 0 ≤ D 0) :
    ∀ t : Nat, D t ≤ rho ^ t * D 0 ∧ -(D t) ≤ rho ^ t * D 0 := by
  have hpow : ∀ t : Nat, (0 : Rat) ≤ rho ^ t := by
    intro t
    induction t with
    | zero =>
      have e : rho ^ 0 = 1 := by grind
      rw [e]
      grind
    | succ t iht =>
      have e : rho ^ (t + 1) = rho ^ t * rho := by grind
      rw [e]; exact Rat.mul_nonneg iht hrho
  intro t
  induction t with
  | zero =>
    have e : rho ^ 0 = 1 := by grind
    rw [e]
    constructor <;> grind
  | succ t ih =>
    obtain ⟨ih1, ih2⟩ := ih
    have hpowt := hpow t
    have hmul1 : rho * D t ≤ rho * (rho ^ t * D 0) :=
      Rat.mul_le_mul_of_nonneg_left ih1 hrho
    have hmul2 : rho * (-(D t)) ≤ rho * (rho ^ t * D 0) :=
      Rat.mul_le_mul_of_nonneg_left ih2 hrho
    have e : rho ^ (t + 1) * D 0 = rho * (rho ^ t * D 0) := by grind
    rw [e]
    rcases hstep t with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> constructor <;> grind

/-- Reflection does not preserve the unit set (fragment C §4):
finite example M = 6, N = 8: r = 5 is a unit mod 6
(gcd 5 6 = 1) but N - r = 3 is not (gcd 3 6 = 3).  Computed
kill fraction 50-62.5% is VERIFIED-TO-BOUND in report. -/
theorem reflection_kills_unit_example :
    Nat.gcd 5 6 = 1 ∧ Nat.gcd (8 - 5) 6 ≠ 1 := by decide

/-- No uniform gap at fixed generator size (fragment C §3):
disconnected graph has gap exactly 0.  Abstract form: if the
walk preserves a nontrivial subset (indicator eigenfunction
with eigenvalue 1), the gap 1 - rho with rho ≥ 1 and rho ≤ 1
is 0.  Dirichlet input (prime q ≡ 1 mod 8∏p) is literature,
text-only; example y=13, q=1559 computed in report. -/
theorem disconnected_gap_zero {rho : Rat}
    (hge : 1 ≤ rho) (hle : rho ≤ 1) : 1 - rho = 0 := by grind

/-- Character-sum spectrum shape (fragment C §2): eigenvalue
lambda_chi = (1/k) Σ Re chi(p) is an average; |lambda_chi| ≤ 1
if each |Re chi(p)| ≤ 1.  Finite form for a list. -/
def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

theorem sumRat_le_length_of_le_one {xs : List Rat}
    (h : ∀ x ∈ xs, x ≤ 1) : sumRat xs ≤ xs.length := by
  induction xs with
  | nil => simp only [sumRat, List.length_nil]; grind
  | cons x xs ih =>
    have hx : x ≤ 1 := h x (by simp)
    have ih' := ih (fun y hy => h y (by simp [hy]))
    simp only [sumRat, List.length_cons]; grind

/-- Geometry verdict interface: a geometry survives only if it
separates at main-term scale, fixed-target, with transfer not
assuming BIL-MAIN/MIN (falsification criteria F1-F3 / kill
criterion).  As a Prop bundle definition; fragment verdicts are
that Gaussian and spectral fail, FF passes separation but fails
transfer.  No instance is asserted here. -/
def GeometrySurvives (separates fixedTarget transfer : Prop) : Prop :=
  separates ∧ fixedTarget ∧ transfer

theorem geometry_killed_of_not_separates
    {separates fixedTarget transfer : Prop}
    (h : ¬ separates) : ¬ GeometrySurvives separates fixedTarget transfer :=
  fun hg => h hg.1

theorem geometry_killed_of_no_transfer
    {separates fixedTarget transfer : Prop}
    (h : ¬ transfer) : ¬ GeometrySurvives separates fixedTarget transfer :=
  fun hg => h hg.2.2

end DyasDirective12
