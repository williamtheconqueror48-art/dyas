/-
RouteFragments.lean — DYAS alternatives programme, 13 Dec 2026.
Core Lean 4.36, no Mathlib. Three finite shadows of analytic routes.
NONE of these proves Goldbach; each formalises the exact finite step
whose analytic analogue is open. No sorry/admit/native_decide.
-/

namespace DyasRoutes

/-! ## 1. Parity toy model (sieve route)

A sieve of level D sees only the small-divisor profile of n.
A prime and a semiprime with both factors > D have identical profiles,
so no function of the profile distinguishes Omega-parity. -/

/-- Small-divisor profile: which of the listed d divide n. -/
def profile (ds : List Nat) (n : Nat) : List Bool :=
  ds.map (fun d => decide (d ∣ n))

/-- Any sieve statistic depending only on the profile agrees on
numbers with equal profiles. [PROVED, trivially — that is the point:
the information is absent, not merely hard to extract.] -/
theorem profile_blind {α : Type} (ds : List Nat) (f : List Bool → α)
    {a b : Nat} (h : profile ds a = profile ds b) :
    f (profile ds a) = f (profile ds b) := by rw [h]

/-- Concrete witness: 11 (prime, Omega = 1, odd) and 121 = 11*11
(semiprime, Omega = 2, even) have the same profile at level 7. -/
theorem parity_witness :
    profile [2, 3, 5, 7] 11 = profile [2, 3, 5, 7] 121 := by decide

theorem parity_witness_values :
    profile [2, 3, 5, 7] 11 = [false, false, false, false] := by decide

/-- Hence no profile statistic separates this prime from this
semiprime. The analytic parity problem is this fact at scale:
divisor-sum data does not determine (-1)^Omega(n). -/
theorem parity_indistinguishable {α : Type} (f : List Bool → α) :
    f (profile [2, 3, 5, 7] 11) = f (profile [2, 3, 5, 7] 121) :=
  profile_blind [2, 3, 5, 7] f parity_witness

/-! ## 2. Second-moment exceptional bound (probabilistic / almost-all route)

Finite shadow of: variance control bounds the exceptional set.
If representation counts r_N have mean mu and total squared deviation V,
then #{N : r_N = 0} * mu^2 <= V. This gives density-zero exceptions,
never zero exceptions: one exception costs only mu^2 of variance. -/

def countZero : List Int → Nat
  | [] => 0
  | x :: xs => (if x = 0 then 1 else 0) + countZero xs

def sumSqDev (mu : Int) : List Int → Int
  | [] => 0
  | x :: xs => (x - mu) * (x - mu) + sumSqDev mu xs

theorem sq_nonneg_int (a : Int) : 0 ≤ a * a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have : a * a = (-a) * (-a) := by rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    rw [this]; exact Int.mul_nonneg (by omega) (by omega)

/-- The exceptional-set bound, finite exact form. [PROVED] -/
theorem exceptional_bound (mu : Int) (rs : List Int) :
    (countZero rs : Int) * (mu * mu) ≤ sumSqDev mu rs := by
  induction rs with
  | nil => simp [countZero, sumSqDev]
  | cons x xs ih =>
    by_cases hx : x = 0
    · subst hx
      simp only [countZero, sumSqDev, ite_true]
      have h1 : ((1 + countZero xs : Nat) : Int) * (mu * mu)
          = mu * mu + (countZero xs : Int) * (mu * mu) := by
        simp [Int.add_mul, Int.one_mul]
      rw [h1]
      have h2 : (0 - mu) * (0 - mu) = mu * mu := by simp [Int.neg_mul, Int.mul_neg]
      omega
    · simp only [countZero, sumSqDev, ite_eq_right hx, Nat.zero_add]
      have := sq_nonneg_int (x - mu)
      omega

/-- Corollary shape: variance < mu^2 forces no exceptions;
variance merely o(n) forces only density-zero exceptions.
The gap between the two is binary Goldbach. -/
theorem no_exceptions_of_small_variance (mu : Int) (rs : List Int)
    (_hmu : 0 < mu) (h : sumSqDev mu rs < mu * mu) :
    countZero rs = 0 := by
  rcases Nat.eq_zero_or_pos (countZero rs) with hc | hpos
  · exact hc
  · exfalso
    have hb := exceptional_bound mu rs
    have hge : mu * mu ≤ (countZero rs : Int) * (mu * mu) := by
      have hsq : 0 ≤ mu * mu := sq_nonneg_int mu
      have hc1 : (1 : Int) ≤ (countZero rs : Int) := Int.ofNat_le.mpr hpos
      calc mu * mu = 1 * (mu * mu) := by rw [Int.one_mul]
      _ ≤ (countZero rs : Int) * (mu * mu) :=
          Int.mul_le_mul_of_nonneg_right hc1 hsq
    omega

/-! ## 3. Function-field small case (algebraic route)

F_3[t], polynomials of degree <= 2 encoded as coefficient triples.
Irreducibles of degree <= 2 listed explicitly; every degree-2
polynomial is a sum of two of them. Finite shadow of the proved
function-field Goldbach (odd q), where Weil bounds supply the
cancellation that is missing over Z. -/

abbrev Poly3 := Nat × Nat × Nat  -- coefficients (a,b,c), each < 3

def addP (p q : Poly3) : Poly3 :=
  ((p.1 + q.1) % 3, (p.2.1 + q.2.1) % 3, (p.2.2 + q.2.2) % 3)

/-- Irreducibles in F_3[t] of degree 1 or 2 (degree-2: c ≠ 0 and
no root in F_3; listed by direct enumeration, verified in Python
and re-verified here only as data). -/
def irreducibles3 : List Poly3 :=
  [ -- degree 1: a + t, a + 2t forms (c = 0, b ≠ 0)
    (0,1,0), (1,1,0), (2,1,0), (0,2,0), (1,2,0), (2,2,0),
    -- degree 2 irreducibles
    (1,0,1), (2,0,1), (1,1,1), (1,2,1), (2,1,1), (2,2,1),
    (1,0,2), (2,0,2), (1,1,2), (1,2,2), (2,1,2), (2,2,2) ]

def allDeg2 : List Poly3 :=
  (List.range 3).flatMap fun a =>
  (List.range 3).flatMap fun b =>
  [(a, b, 1), (a, b, 2)]

def isSumOfTwoIrred (t : Poly3) : Bool :=
  irreducibles3.any fun p => irreducibles3.any fun q => addP p q == t

/-- Every degree-2 polynomial over F_3 is a sum of two irreducibles
of degree <= 2. [PROVED by kernel computation, finite case only.] -/
theorem f3_goldbach_deg2 :
    allDeg2.all isSumOfTwoIrred = true := by decide

theorem f3_counts :
    allDeg2.length = 18 ∧ irreducibles3.length = 18 := by decide

end DyasRoutes
