import DyasResearch.BilinearClosure
import DyasResearch.Statements

/-
  Directive09.lean — Directive 09, Workstream 3 interface
  (../directive09-C-theorem-lean.md).

  The narrowest weakest sufficient restricted Type-II statement
  (R09): BIL-MAIN unchanged (main range one-sided bound) with
  BIL-TAIL weakened to a single one-sided aggregate tail bound,
  on the exact specific coefficients only: mu(bp) against the
  unsigned z-smooth squarefree cofactor indicator, odd support,
  (d1, bp) = 1, interval N/2 <= bp*d1 <= N-2, prime complement
  kept separate from the coefficient, diagonal terms
  (gcd(bp*d1, N) = q | N) included, not excluded.

  Established here: only exact finite/conditional algebra.
  The coefficient definition is separate from the estimate;
  the estimate is an explicit OPEN hypothesis, never asserted.
  MIN / Goldbach / BIL-MAIN are NOT proved.
-/

namespace DyasDirective09

open DyasParityDuality DyasStatements DyasMobiusBilinearExact
  DyasBilinearClosure

/-! ## Coefficient (separate from the estimate) -/

/-- Restricted coefficient kappa_N(bp, d1): `mu bp` times the
exact `alphaCoeff` (d1 z-smooth squarefree unsigned,
(d1, bp) = 1, interval), restricted to odd bp and odd d1.
The prime-complement condition is NOT part of the coefficient.
Diagonal terms with gcd(bp*d1, N) > 1 are included. -/
def coeff09 (N z bp d1 : Nat) : Int :=
  if bp % 2 = 1 ∧ d1 % 2 = 1 then
    mu bp * alphaCoeff N z 1 d1 bp
  else 0

/-- Even bp carries no coefficient (even support forces the
q = 2 diagonal, excluded from the restricted sum). -/
theorem coeff09_even_bp {N z bp d1 : Nat} (h : bp % 2 ≠ 1) :
    coeff09 N z bp d1 = 0 := by
  unfold coeff09
  rw [ite_eq_right]
  intro hc
  exact h hc.1

/-- On odd support the coefficient is exactly
`mu bp * alphaCoeff N z 1 d1 bp` (sign on bp only, d1 unsigned). -/
theorem coeff09_of_odd {N z bp d1 : Nat}
    (hbp : bp % 2 = 1) (hd1 : d1 % 2 = 1) :
    coeff09 N z bp d1 = mu bp * alphaCoeff N z 1 d1 bp := by
  unfold coeff09
  rw [ite_eq_left ⟨hbp, hd1⟩]

/-- Finite diagonal check: N = 10, z = 2, bp = 5, d1 = 1 has
coefficient -1 although gcd(bp, N) = 5 ≠ 1 — the diagonal is
included in the restricted sum, not excluded by a false
coprimality assumption. -/
theorem coeff09_diagonal_example :
    coeff09 10 2 5 1 = -1 ∧ Nat.gcd 5 10 ≠ 1 := by decide

/-- Odd-restricted a = 1 summand at given bp: coefficient summed
against the prime-complement indicator.  No identity with
`termA1` is claimed (they differ by the q = 2 even diagonal);
the decomposition of scriptL is an explicit hypothesis in the
conditional implication below, as in BilinearClosure. -/
def term09 (N z bp : Nat) : Int :=
  ((List.range (N + 1)).map (fun d1 =>
    coeff09 N z bp d1 * ind (isPrimeB (N - d1 * bp)))).sum

/-! ## The restricted estimate (OPEN hypothesis) -/

/-- (R09) restricted Type-II estimate (OPEN analytic input,
never asserted): fixed eta, tau with the main range bounded
one-sidedly by -eta * W and the aggregate tail bounded
one-sidedly by tau * W, uniformly for all large even N.
Abstract rational sequences, same interface style as
`BilMain` / `PosBounds`; `main`/`tail` are the odd-restricted
sums of the report cast to Rat, supplied by the caller via the
decomposition hypothesis. -/
def RestrictedEstimate09 (main tail W : Nat → Rat)
    (eta tau : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    main N ≤ -eta * W N ∧ tail N ≤ tau * W N

/-- Exact algebra: (R09) at N gives the aggregate negative
order W bound main + tail <= -(eta - tau) * W. -/
theorem main_add_tail_le_of_restricted
    {main tail W : Nat → Rat} {eta tau : Rat}
    (h : RestrictedEstimate09 main tail W eta tau) :
    ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      main N + tail N ≤ -(eta - tau) * W N := by
  obtain ⟨N0, hN0⟩ := h
  refine ⟨N0, fun N hN hev => ?_⟩
  obtain ⟨hmain, htail⟩ := hN0 N hN hev
  grind

/-- The main clause of (R09) is exactly the BIL-MAIN shape:
no weakening of the main clause is claimed. -/
theorem bilMain_of_restricted
    {main tail W : Nat → Rat} {eta tau : Rat}
    (h : RestrictedEstimate09 main tail W eta tau) :
    BilMain main W eta := by
  obtain ⟨N0, hN0⟩ := h
  exact ⟨N0, fun N hN hev => (hN0 N hN hev).1⟩

/-- Weakening direction: BIL-MAIN plus an aggregate absolute
tail bound implies (R09) — the one-sided aggregate tail clause
is weaker than an absolute (in particular per-block) tail
bound. -/
theorem restricted_of_bilMain_absTail
    {main tail W : Nat → Rat} {eta tau : Rat}
    (hmain : BilMain main W eta)
    (htail : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (tail N) ≤ tau * W N) :
    RestrictedEstimate09 main tail W eta tau := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := htail
  refine ⟨max N1 N2, fun N hN hev => ⟨h1 N (by omega) hev, ?_⟩⟩
  have hb := h2 N (by omega) hev
  unfold absRat at hb
  split at hb <;> grind

/-! ## Conditional implication to MIN / quantitative Goldbach -/

/-- Conditional chain [PROVED implication]: decomposition
L = main + tail + err (exact identity plus E_square and the
even-diagonal difference, supplied as hypothesis), (R09),
err <= eps * W eventually, and tau + eps < eta imply MIN with
constant c = eta - tau - eps.  All analytic bounds are
hypotheses; (R09) is OPEN. -/
theorem min_of_restricted
    {L main tail err W : Nat → Rat} {eta tau eps : Rat}
    (hdecomp : ∀ N, L N = main N + tail N + err N)
    (hest : RestrictedEstimate09 main tail W eta tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      err N ≤ eps * W N)
    (hconst : tau + eps < eta) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hest
  obtain ⟨N2, h2⟩ := herr
  refine ⟨eta - tau - eps, by grind, max N1 N2,
    fun N hN hev => ?_⟩
  obtain ⟨hmain, htail⟩ := h1 N (by omega) hev
  have herrN := h2 N (by omega) hev
  rw [hdecomp N]
  grind

/-- Full chain to quantitative Goldbach, same constant
c = eta - tau - eps, via the existing
`Statements.min_implies_quantitative`. -/
theorem quantitative_of_restricted
    {L R G S main tail err W : Nat → Rat} {eta tau eps : Rat}
    (hId : Identities L R G S W)
    (hdecomp : ∀ N, L N = main N + tail N + err N)
    (hest : RestrictedEstimate09 main tail W eta tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      err N ≤ eps * W N)
    (hconst : tau + eps < eta) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_restricted hdecomp hest herr hconst)

/-! ## Abstract strictness: MIN does not imply (R09) -/

/-- Abstract counterexample: L = -1, main = +1, tail = -2,
W = 1 satisfies MIN (negative mass in the tail) but violates
(R09) at eta = 1/10, tau = 0 (main clause fails at every N).
(R09) asserts where the negative mass sits; MIN alone does
not.  This is a sequence-level statement, not a claim about
the literal arithmetic sums. -/
theorem min_not_implies_restricted_example :
    MinStatement (fun _ => (-1 : Rat)) (fun _ => (1 : Rat)) ∧
    ¬ RestrictedEstimate09 (fun _ => (1 : Rat))
      (fun _ => (-2 : Rat)) (fun _ => (1 : Rat)) (1 / 10) 0 := by
  constructor
  · refine ⟨1, by grind, 0, fun N _ _ => by grind⟩
  · rintro ⟨N0, h⟩
    have hev : (2 * N0 + 2) % 2 = 0 := by omega
    obtain ⟨hmain, -⟩ := h (2 * N0 + 2) (by omega) hev
    grind

#print axioms coeff09_even_bp
#print axioms coeff09_of_odd
#print axioms coeff09_diagonal_example
#print axioms main_add_tail_le_of_restricted
#print axioms bilMain_of_restricted
#print axioms restricted_of_bilMain_absTail
#print axioms min_of_restricted
#print axioms quantitative_of_restricted
#print axioms min_not_implies_restricted_example

end DyasDirective09
