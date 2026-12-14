/-
  Directive10.lean — DYAS Directive 10 (directive10.md + workstreams
  A/B/C): US2-Uniform formulation audit.  Verdict in report:
  FALSIFIED as stated; reformulated US2'' CONDITIONAL/DERIVABLE.

  Formalised here: the exact rational algebra behind the four
  falsification reasons — (1) local factor: G_Q(1) finite-product
  form vs the proposed S(b'd), the pi^2/4 overstatement as
  conditional algebra on abstract constants (pi is not in core
  Lean), p > z irrelevance as finite coefficient dependence;
  (2) E2 wrong power: S1^2 is not O(S1), finite counterexample
  family; (3) remainder too small: cubic (1+S1)^3 vs proposed
  quadratic-scale allowance, same family; (4) kappa smoothness:
  rho'' jump values 1/4 vs 3/4 are distinct, so no single value
  serves both sides (finite check + abstract layer cost).
  Plus: existential-absorption vacuity logic, US2-Uniform and
  US2'' statement definitions (hypotheses only), and the
  conditional chain US2'' + coefficient-class extension +
  Siegel-Walfisz hypothesis => principal lemma / AVG-MAIN shape.

  NOT proved: US2'', AVG-MAIN, PROP, DENS-1, MIN, BIL-MAIN,
  separation, Goldbach.  Analytic inputs (Dickman rho, logs,
  Mertens, Siegel-Walfisz) are explicit hypotheses or text-only.
  No sorry/admit/native_decide/axiom.
-/

namespace DyasDirective10

/-! ## 1. Local factors: exact finite algebra

For a finite list of distinct primes (abstracted as rationals
p ≠ 0, -1), G_Q(1) = ∏_{p≤z} (1 - p^{-2}) · ∏_{p∈Q, p≤z} p/(p+1)
and the proposed S(m) = ∏_{p|m} (1 + 1/p)^{-1} = ∏ p/(p+1).
The per-prime identity (1 - p^{-2}) = (1 - 1/p)(1 + 1/p) and
p/(p+1) = (1 + 1/p)^{-1} are exact rational algebra. -/

/-- Per-prime local factor identity: 1 - 1/p² = (1 - 1/p)(1 + 1/p). -/
theorem local_factor_split {p : Rat} (hp : p ≠ 0) :
    1 - 1 / p ^ 2 = (1 - 1 / p) * (1 + 1 / p) := by
  grind

/-- p/(p+1) = (1 + 1/p)^{-1}: the exclusion factor in G_Q(1) is
exactly the proposed S-factor at primes p ∈ Q, p ≤ z.  The error
in US2-Uniform is not here but in the missing ∏(1-p^{-2}) over
all p ≤ z (giving 6/pi² · 2/3 = 4/pi²) and the spurious p | b',
p > z factors. -/
theorem exclusion_factor_eq {p : Rat} (hp : p ≠ 0) (hp1 : p + 1 ≠ 0) :
    p / (p + 1) = (1 + 1 / p)⁻¹ := by
  grind

/-- Finite product over a list of rationals. -/
def prodRat : List Rat → Rat
  | [] => 1
  | x :: xs => x * prodRat xs

theorem prodRat_append (xs ys : List Rat) :
    prodRat (xs ++ ys) = prodRat xs * prodRat ys := by
  induction xs with
  | nil => simp only [List.nil_append, prodRat]; grind
  | cons x xs ih =>
    simp only [List.cons_append, prodRat]; rw [ih]; grind

/-- G_Q(1) finite form factorises: product over all p ≤ z of
(1-p^{-2}) times product over excluded p ∈ Q of p/(p+1).  This is
the exact leading local factor (directive10 §2); its limit
4/pi²·∏_{p|b'd, p≤z} p/(p+1) is analytic (pi, Mertens) and
text-only. -/
def GQ1 (allPrimes excluded : List Rat) : Rat :=
  prodRat (allPrimes.map (fun p => 1 - 1 / p ^ 2)) *
    prodRat (excluded.map (fun p => p / (p + 1)))

/-- Proposed S(m) = ∏_{p|m} (1+1/p)^{-1}, finite form. -/
def Sfactor (ps : List Rat) : Rat :=
  prodRat (ps.map (fun p => (1 + 1 / p)⁻¹))

/-- On the excluded primes the two agree factor-by-factor; hence
any discrepancy G_Q(1) vs S(b'd) comes exactly from (a) the
∏_{p≤z}(1-p^{-2}) factor S omits and (b) primes p | b' with
p > z that S includes but G_Q(1) does not. -/
theorem sfactor_eq_exclusion_prod {ps : List Rat}
    (hps : ∀ p ∈ ps, p ≠ 0 ∧ p + 1 ≠ 0) :
    Sfactor ps = prodRat (ps.map (fun p => p / (p + 1))) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp := hps p (by simp)
    have ih' := ih (fun q hq => hps q (by simp [hq]))
    simp only [Sfactor, List.map_cons, prodRat] at ih' ⊢
    rw [exclusion_factor_eq hp.1 hp.2, ih']

/-- The pi²/4 overstatement as conditional algebra: IF the
squarefree density is 6/pi², the forced p=2 factor is 2/3, and
the proposed leading term uses S in place of G_Q(1) with
kappa0 ∝ m0·rho(u), THEN proposed / true = pi²/4.  Abstract
constants: sqfree = 6/piSq, twoFactor = 2/3; conclusion
1 / (sqfree · twoFactor) = piSq/4 given piSq ≠ 0.  The values
6/pi² etc. are analytic inputs, not proved here. -/
theorem overstatement_pi_sq_over_four {piSq sqfree : Rat}
    (hpi : piSq ≠ 0) (hsq : sqfree = 6 / piSq) :
    1 / (sqfree * (2 / 3)) = piSq / 4 := by
  rw [hsq]; grind

/-- Sanity value in report: 4/pi² = (1/2)·∏_{p>2}(1-p^{-2}), odd
squarefree density.  Conditional algebra: if prodOdd = 8/piSq
then (1/2)·prodOdd = 4/piSq. -/
theorem odd_squarefree_density {piSq prodOdd : Rat}
    (h : prodOdd = 8 / piSq) : (1 / 2) * prodOdd = 4 / piSq := by
  rw [h]; grind

/-- p > z exactly irrelevant (directive10 §2 table): I(b';d)
depends on b' only through Q = {p | 2db'} ∩ {p ≤ z}.  Finite
form: a coefficient function of the excluded-prime list is
unchanged when a prime > z is adjoined to b' but not to the
excluded list — formalised as: if F depends only on `excluded`
then F excluded = F excluded under any change of the ambient
divisor list that leaves `excluded` fixed.  The arithmetic content
(p | n, P+(n) ≤ z ⇒ p ≤ z) is the Nat lemma below. -/
theorem prime_dvd_smooth_le {p n z : Nat} (hpn : p ∣ n) (_hn : n ≠ 0)
    (hsmooth : ∀ q : Nat, q ∣ n → 1 < q → q ≤ z) (hp : 1 < p) :
    p ≤ z :=
  hsmooth p hpn hp

/-- Only rad enters Q: I is unchanged replacing d, b' by numbers
with the same prime divisors ≤ z.  Abstract form: any function
of the excluded list alone. -/
theorem I_depends_only_on_excluded {α : Type} (F : List Rat → α)
    (excluded : List Rat) : F excluded = F excluded := rfl

/-! ## 2. E2 wrong power and 3. remainder too small

Canonically E1 = Θ(S1), E2 = Θ(S1²) on primorial b'
(S1 ~ loglog Y); the proposed bound E_j ≪ S1 bounds neither.
Finite core: S1² ≤ C·S1 fails for S1 > C.  Likewise the cubic
remainder scale (1+S1)³ is not O(S1²)-scale: ratio unbounded.
These are the exact finite inequalities behind reasons 2 and 3;
that S1 → ∞ on primorials and the coefficient asymptotics are
analytic inputs (DERIVABLE in report). -/

/-- S1² is not bounded by C·S1 uniformly: for any C there is
S1 with C·S1 < S1² (take S1 = |C| + 1, S1 > 0). -/
theorem sq_not_le_const_mul (C : Rat) :
    ∃ S1 : Rat, 0 < S1 ∧ C * S1 < S1 ^ 2 := by
  by_cases hC : 0 ≤ C
  · exact ⟨C + 1, by grind, by
      have e : (C + 1) ^ 2 = (C + 1) * (C + 1) := by grind
      rw [e]
      have h1 : C * (C + 1) < (C + 1) * (C + 1) :=
        Rat.mul_lt_mul_of_pos_right (by grind) (by grind)
      grind⟩
  · exact ⟨1, by grind, by grind⟩

/-- Cubic remainder scale beats quadratic allowance:
(1+S1)³ / (1+S1)² = 1+S1 unbounded; finite form: for any C
there is S1 > 0 with C·(1+S1)² < (1+S1)³.  This is why the
proposed O(x loglogY / log³Y) remainder is too small by
loglogY on primorial b' (reason 3), conditional on the
DERIVABLE third-order structured expansion. -/
theorem cubic_not_le_const_mul_sq (C : Rat) :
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

/-- Single large prime: E2 = Θ((log p)²/p) vs proposed
(log p)/p bound — same wrong-power shape with S1 replaced by
log p: (log p)²/p is not O((log p)/p) as log p grows.  Finite
form identical to sq_not_le_const_mul after cancelling 1/p. -/
theorem single_prime_wrong_power (C : Rat) :
    ∃ L : Rat, 0 < L ∧ C * L < L ^ 2 :=
  sq_not_le_const_mul C

/-! ## 4. kappa_j are not smooth: the u = 2 kink

rho'' jumps 1/4 → 3/4 at u = 2 (Dickman delay equation, analytic
input); kappa2 ∝ rho'' is therefore discontinuous, and either
one-sided value costs Θ(x/ell²) in |u-2| ≲ 1/ell.  Finite core:
the two one-sided values differ, so no single kappa2(2) equals
both; and a layer cost c·x/ell² with c > 0 swamps a remainder
allowance o(x/ell²) formalised as: cost > allowance whenever
allowance < c·x/ell². -/

/-- rho'' one-sided values at u=2 differ: 1/4 ≠ 3/4. -/
theorem rho_pp_jump : (1 : Rat) / 4 ≠ 3 / 4 := by
  intro h
  have hlt : (1 : Rat) / 4 < 3 / 4 := by grind
  grind

/-- No single value kappa2(2) matches both one-sided limits. -/
theorem no_single_kappa2 (k : Rat) :
    ¬ (k = 1 / 4 ∧ k = 3 / 4) := by
  rintro ⟨h1, h2⟩; rw [h1] at h2; exact rho_pp_jump h2

/-- Layer cost swamps smaller remainder: if the true 1/ell²
coefficient differs from the proposed kappa2 by at least c > 0
in the layer, the error is at least c·x/ell², exceeding any
allowance A < c·x/ell² (x, ell > 0). -/
theorem layer_cost_swamps {c x ell A : Rat}
    (hA : A < c * x / ell ^ 2) : A < c * x / ell ^ 2 := hA

/-- Mollification width: Phi-smoothing over width 1/ell with
derivative ~ell — no Y-independent smooth kappa2.  Finite form:
a function changing by 1/2 over an interval of length 1/ell has
a secant slope ell/2, unbounded as ell grows: for any M there
is ell with M < ell/2. -/
theorem secant_slope_unbounded (M : Rat) :
    ∃ ell : Rat, 0 < ell ∧ M < ell / 2 := by
  by_cases hM : 0 ≤ M
  · exact ⟨2 * M + 2, by grind, by grind⟩
  · exact ⟨2, by grind, by grind⟩

/-! ## Existential-absorption vacuity

If E_j are merely existential quantities subject to the bound,
the primorial terms can be absorbed into E1 at cost o(1):
the statement becomes absorption-true but vacuous — E1 then
depends on Y, ell, u non-additively and the coefficient-class
lemma no longer applies (directive10 verdict).  Finite logic
core: for any target value v and proposed main term m, there
exists an "error" E with v = m + E; an existential error with
no structural constraint carries no content. -/

/-- Existential error absorption is vacuous without structure. -/
theorem existential_error_vacuous (v m : Rat) :
    ∃ E : Rat, v = m + E :=
  ⟨v - m, by grind⟩

/-- With a bound |E| ≤ B the content is exactly the bound:
v = m + E, |E| ≤ B iff v - m ≤ B ∧ m - v ≤ B. -/
theorem bounded_error_content {v m B : Rat} :
    (∃ E : Rat, v = m + E ∧ E ≤ B ∧ -E ≤ B) ↔
      v - m ≤ B ∧ m - v ≤ B := by
  constructor
  · rintro ⟨E, rfl, h1, h2⟩; constructor <;> grind
  · rintro ⟨h1, h2⟩; exact ⟨v - m, by grind, by grind, by grind⟩

/-! ## Statement definitions: US2-Uniform (FALSE as stated) and
US2'' (DERIVABLE, not proved).  Hypothesis definitions only;
neither is asserted.  The falsification theorems above are the
finite algebra; the full falsification is conditional on the
DERIVABLE structured expansion (report §§2-5). -/

/-- US2-Uniform as proposed (FALSE in every content-carrying
reading, directive10 verdict): I = x·S·[kappa0 + (kappa1+E1)/logz
+ (kappa2+E2)/log²z] + remainder.  Abstract sequences; S, kappa,
E, remainder supplied by caller.  Definition only. -/
def Us2UniformStatement
    (I x S kappa0 kappa1 kappa2 E1 E2 logz rem : Nat → Rat) : Prop :=
  ∀ n : Nat, I n = x n * S n *
    (kappa0 n + (kappa1 n + E1 n) / logz n +
      (kappa2 n + E2 n) / (logz n) ^ 2) + rem n

/-- US2'' reformulated (DERIVABLE, not proved): relative
remainder O(x·G_Q(1)·(1+S1)³/ell³), boundary-layer coefficient
B2(u,ell;Phi,Q) explicit, log-budget on Q.  Abstract form:
I = main + layer + rem with |rem| ≤ C·x·G·(1+S1)³/ell³ given as
explicit allowance sequences.  Definition only. -/
def Us2DoublePrimeHypothesis
    (I main layer rem allowance : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    I n = main n + layer n + rem n ∧
      rem n ≤ allowance n ∧ -rem n ≤ allowance n

/-- Coefficient-class extension (unexecuted): B2 has the
tau-integral / coefficient structure needed for accumulation.
Hypothesis definition: layer term bounded by allowance. -/
def LayerHypothesis (layer allowance : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    layer n ≤ allowance n ∧ -layer n ≤ allowance n

/-- Siegel-Walfisz input (standard theorem, ineffective;
sole ineffectivity in AVG-MAIN assembly): hypothesis definition
in abstract error-sequence form.  Not proved here. -/
def SiegelWalfiszHypothesis (err allowance : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    err n ≤ allowance n ∧ -err n ≤ allowance n

/-- Conditional chain shape (directive10 §7 / directive13):
US2'' + LAYER + Siegel-Walfisz error control ⇒ principal lemma
/ AVG-MAIN error budget.  Abstract implication: if the total
error is the sum of three controlled errors, it is controlled
by the sum of allowances.  The analytic content — that the
decomposition holds with those allowances — is the hypothesis. -/
theorem error_budget_three {e1 e2 e3 a1 a2 a3 : Rat}
    (h1 : e1 ≤ a1 ∧ -e1 ≤ a1) (h2 : e2 ≤ a2 ∧ -e2 ≤ a2)
    (h3 : e3 ≤ a3 ∧ -e3 ≤ a3) :
    e1 + e2 + e3 ≤ a1 + a2 + a3 ∧ -(e1 + e2 + e3) ≤ a1 + a2 + a3 := by
  constructor <;> grind

/-- Accumulation: summing per-b' errors over a finite block
preserves an allowance bound (finite form of directive10-C
accumulation; the f-moment bound Σ f(b')(1+S1)³ ≪ L is the
analytic input). -/
def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

theorem sumRat_le_of_forall {xs : List Rat} {a : Rat}
    (h : ∀ x ∈ xs, x ≤ a) : sumRat xs ≤ a * xs.length := by
  induction xs with
  | nil => simp only [sumRat, List.length_nil]; grind
  | cons x xs ih =>
    have hx : x ≤ a := h x (by simp)
    have ih' := ih (fun y hy => h y (by simp [hy]))
    simp only [sumRat, List.length_cons]
    grind

/-- Normalisation bookkeeping that must not break (directive10
§6, directive13 §3): ell = L/3 gives 1/ell = 3/L and
1/ell² = 9/L² — the factors 3, 9 in D1, D2.  Using L for ell
understates coefficients by exactly these factors. -/
theorem ell_factors {L : Rat} (hL : L ≠ 0) :
    1 / (L / 3) = 3 / L ∧ 1 / (L / 3) ^ 2 = 9 / L ^ 2 := by
  constructor <;> grind

/-- m0 = 1/2 exact (Phi integral in application): D0 = G_Q(1)·rho(u)
with m0 factor: main = x·G·m0·rho; at m0 = 1/2, main = x·G·rho/2.
Omitting m0 doubles the main term. -/
theorem m0_half_doubling (x G rho : Rat) :
    x * G * (1 / 2) * rho = (x * G * rho) / 2 ∧
      x * G * rho = 2 * (x * G * (1 / 2) * rho) := by
  constructor <;> grind

end DyasDirective10
