import DyasResearch.MobiusBilinear

/-
  BivariateAudit.lean — Directive 08, Workstream A
  (../directive08-bivariate-A.md).

  Finite local-factor algebra only.  For a prime p <= z, writing
  x = chi(p) * p^(-s) and y = chi(p) * p^(-(s+w)) as abstract
  rationals, the multiplicative skeleton of the a = 1 dual kernel
  (mu(b') chi(d1*b'), d1 z-smooth squarefree, (d1,b') = 1) has
  local factor 1 + x - y: the (d1,b') = 1 condition deletes the
  xy term present in (1 + x)(1 - y).  The correction factor is
  H_p = 1 + xy / ((1 - y)(1 + x)).  At w = 0 (y = x) the local
  factor collapses to 1 and H_p = 1 / (1 - x^2).  At a prime
  dividing the character modulus, x = y = 0 and every factor is 1.

  Also formalised: the literal fixed-N kernel (with the interval
  condition in alphaCoeff and the prime-complement indicator) is
  NOT multiplicative, so it has no Euler product of this shape:
  at N = 10, z = 2 its coefficients at (b',d1) = (5,1) and (7,1)
  are both -1, but at (35,1) the coefficient is 0, not (+1).

  No analytic statement is formalised or asserted here: absolute
  convergence, Euler-product rearrangement over infinitely many
  primes, bounds for H, and residues are in the report, labelled.
  Goldbach / MIN / BIL-MAIN / BIL-TAIL are NOT proved.
-/

namespace DyasBivariateAudit

open DyasParityDuality DyasMobiusBilinearExact

/-- Coprimality correction factor at one prime `p <= z`, with
`x = chi(p) p^(-s)`, `y = chi(p) p^(-(s+w))` abstract rationals. -/
def hFactor (x y : Rat) : Rat :=
  1 + x * y / ((1 - y) * (1 + x))

/-- The deleted term: `(1 + x)(1 - y)` differs from the true local
factor `1 + x - y` by exactly `xy`, the `(d1, b') = 1` exclusion. -/
theorem local_coprime_correction (x y : Rat) :
    (1 + x) * (1 - y) + x * y = 1 + x - y := by
  grind

/-- One-prime factorisation `1 + x - y = (1 - y)(1 + x) H_p`,
whenever the denominators in `H_p` are nonzero.  In the report
this is applied only where `Re s > 0` and `Re (s + w) > 0`, where
`|x|, |y| < 1` for `p` not dividing the modulus, and `x = y = 0`
for `p` dividing the modulus. -/
theorem local_factorisation (x y : Rat)
    (hx : 1 + x ≠ 0) (hy : 1 - y ≠ 0) :
    1 + x - y = (1 - y) * (1 + x) * hFactor x y := by
  unfold hFactor
  grind

/-- Prime dividing the character modulus: `chi(p) = 0`, so
`x = y = 0`, the local factor is `1`, and `H_p = 1`. -/
theorem modulus_prime_local :
    (1 : Rat) + 0 - 0 = 1 ∧ hFactor 0 0 = 1 := by
  unfold hFactor
  grind

/-- `w = 0` collapse at `p <= z`: `y = x`, local factor `1`
(the `1 + x - x` grouping identity of the dualisation). -/
theorem w_zero_local (x : Rat) :
    1 + x - x = 1 := by
  grind

/-- `w = 0` value of the correction: `(1 - x)(1 + x) * (1/(1-x^2)) = 1`,
i.e. `H_p(s, 0) = 1 / (1 - x^2)` when `x^2 ≠ 1`. -/
theorem h_w_zero (x : Rat) (h : 1 - x ^ 2 ≠ 0) :
    (1 - x) * (1 + x) * (1 / (1 - x ^ 2)) = 1 := by
  grind

/-- `H_p(s, 0)` in the `hFactor` form equals `1 / (1 - x^2)`. -/
theorem hFactor_w_zero (x : Rat)
    (hx : 1 + x ≠ 0) (hy : 1 - x ≠ 0) :
    hFactor x x = 1 / (1 - x ^ 2) := by
  unfold hFactor
  grind

/-! ## Finite product over a list of primes `p <= z` -/

/-- Product of a list of rationals. -/
def prodRat : List Rat → Rat
  | [] => 1
  | a :: as => a * prodRat as

/-- Finite local-factor identity: over any finite list of
`(x, y)` pairs (the primes `p <= z` in the report), the product
of local factors `1 + x - y` equals the product of
`(1 - y)(1 + x) H_p`.  This is algebra only; passing to the
infinite Euler product needs the absolute convergence proved in
the report, and is not asserted here. -/
theorem prod_local_factorisation :
    ∀ xs : List (Rat × Rat),
      (∀ p ∈ xs, 1 + p.1 ≠ 0 ∧ 1 - p.2 ≠ 0) →
      prodRat (xs.map (fun p => 1 + p.1 - p.2)) =
        prodRat (xs.map (fun p => (1 - p.2) * (1 + p.1) * hFactor p.1 p.2))
  | [], _ => rfl
  | (x, y) :: xs, h => by
      have hhead := h (x, y) (by simp)
      have htail : ∀ p ∈ xs, 1 + p.1 ≠ 0 ∧ 1 - p.2 ≠ 0 :=
        fun p hp => h p (List.mem_cons_of_mem _ hp)
      simp only [List.map_cons, prodRat]
      rw [local_factorisation x y hhead.1 hhead.2,
        prod_local_factorisation xs htail]

/-- Finite `w = 0` collapse: if every pair has `y = x`, the
product of local factors `1 + x - y` over `p <= z` is `1`. -/
theorem prod_w_zero :
    ∀ xs : List Rat,
      prodRat (xs.map (fun x => 1 + x - x)) = 1
  | [] => rfl
  | x :: xs => by
      simp only [List.map_cons, prodRat]
      rw [w_zero_local x, prod_w_zero xs]
      grind

/-! ## The literal fixed-N kernel is not multiplicative -/

/-- Literal `a = 1` dual coefficient at fixed `N, z`:
`mu(b') * alpha_{1,d1}^{(b')} * 1[N - d1*b' prime]`, with
`alphaCoeff` carrying smoothness, squarefreeness, `(d1,b') = 1`
and the interval `N/2 <= d1*b' <= N - 2`. -/
def litCoeff (N z bp d1 : Nat) : Int :=
  mu bp * alphaCoeff N z 1 d1 bp * ind (isPrimeB (N - d1 * bp))

/-- Counterexample values at `N = 10`, `z = 2`:
`(b', d1) = (5, 1)`: `m = 5`, complement `5` prime, `mu(5) = -1`;
`(7, 1)`: `m = 7`, complement `3` prime, `mu(7) = -1`;
`(35, 1)`: `m = 35` outside `[5, 8]`, coefficient `0`. -/
theorem litCoeff_values :
    litCoeff 10 2 5 1 = -1 ∧ litCoeff 10 2 7 1 = -1 ∧
      litCoeff 10 2 35 1 = 0 := by
  decide

/-- Hence the literal coefficient is not multiplicative across the
coprime pair `5, 7`: an Euler product over primes would force
`c(35, 1) = c(5, 1) * c(7, 1) = 1`, but `c(35, 1) = 0`.
The interval truncation alone kills the Euler product; the
prime-complement condition is a second, independent obstruction
(report §2). -/
theorem litCoeff_not_multiplicative :
    litCoeff 10 2 (5 * 7) 1 ≠ litCoeff 10 2 5 1 * litCoeff 10 2 7 1 := by
  decide

#print axioms local_coprime_correction
#print axioms local_factorisation
#print axioms hFactor_w_zero
#print axioms prod_local_factorisation
#print axioms prod_w_zero
#print axioms litCoeff_not_multiplicative

end DyasBivariateAudit
