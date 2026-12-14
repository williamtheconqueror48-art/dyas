import DyasResearch.Statements

/-
  Us2Interface.lean — Directive 06 Mission A interface
  (../directive06-missionA.md §2, §6, §7).

  US2 is the uniform saddle expansion
    I(b') = T ∫Φ [D0 + D1/L + D2/L² + R],
    |R| ≪ loglog Y / L³,
  uniform for odd d ≤ L^B, (b', 2d) = 1, b' ≤ B0, from which the
  principal lemma (*) C_d(Φ) = -(1-ln2)(Y/L)∫Φ
  + O(Y loglog Y / L²) is assembled in the report.

  What is formalised here is ONLY the algebraic interface:
  finite-sum triangle inequality / error accumulation, the US2
  expansion as an explicit hypothesis definition, decomposition
  of the weighted b'-sum into D0/D1/D2/remainder sums, remainder
  accumulation against a harmonic-sum bound, and the conditional
  implication US2 + structured-term bounds => principal lemma.

  US2 itself is NOT axiomatised and NOT asserted: it appears
  only as the hypothesis `Us2Expansion`, supplied by the caller.
  Likewise NOT encoded (hence entering only through the explicit
  bound hypotheses hD0/hD1/hD2 of `principalLemma_of_us2`): the
  saddle-point analysis, the structured form of D1/D2
  (polynomials in u, Φ-moments, additive prime sums), the
  μ-mean-value / local-factor cancellation assembling D0 to the
  main term, Siegel–Walfisz, and the principal/nonprincipal/
  large-modulus bookkeeping of §7.  Core Lean has no reals, so
  Y, L = log Y, loglog Y, ∫Φ, T = Y/b', 1/b' and the main term
  -(1-ln2)(Y/L)∫Φ enter as abstract rational placeholders
  supplied by the caller; no relation between them is asserted
  beyond the hypotheses stated.  Goldbach / MIN / AVG-MAIN are
  NOT proved; the principal lemma is proved only conditionally
  on those hypotheses.
-/

namespace DyasUs2

open DyasStatements

/-! ## Finite sums over ℚ and error accumulation -/

/-- Finite sum, same foldr convention as MobiusBilinear.lean. -/
def finSum (xs : List Rat) : Rat := xs.foldr (· + ·) 0

theorem absRat_nonneg (x : Rat) : 0 ≤ absRat x := by
  unfold absRat; split <;> grind

theorem le_absRat (x : Rat) : x ≤ absRat x := by
  unfold absRat; split <;> grind

theorem absRat_add_le (x y : Rat) :
    absRat (x + y) ≤ absRat x + absRat y := by
  unfold absRat; split <;> split <;> split <;> grind

theorem absRat_of_nonneg {x : Rat} (h : 0 ≤ x) :
    absRat x = x := by
  unfold absRat; split <;> grind

theorem absRat_of_nonpos {x : Rat} (h : x ≤ 0) :
    absRat x = -x := by
  unfold absRat; split <;> grind

theorem absRat_mul (x y : Rat) :
    absRat (x * y) = absRat x * absRat y := by
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · rw [absRat_of_nonneg (Rat.mul_nonneg hx hy),
      absRat_of_nonneg hx, absRat_of_nonneg hy]
  · have hxy : x * y ≤ 0 := by
      have h := Rat.mul_nonneg hx (show (0 : Rat) ≤ -y by grind)
      grind
    rw [absRat_of_nonpos hxy, absRat_of_nonneg hx,
      absRat_of_nonpos (by grind : y ≤ 0)]; grind
  · have hxy : x * y ≤ 0 := by
      have h := Rat.mul_nonneg (show (0 : Rat) ≤ -x by grind) hy
      grind
    rw [absRat_of_nonpos hxy, absRat_of_nonpos (by grind : x ≤ 0),
      absRat_of_nonneg hy]; grind
  · have hxy : 0 ≤ x * y := by
      have h := Rat.mul_nonneg (show (0 : Rat) ≤ -x by grind)
        (show (0 : Rat) ≤ -y by grind)
      grind
    rw [absRat_of_nonneg hxy, absRat_of_nonpos (by grind : x ≤ 0),
      absRat_of_nonpos (by grind : y ≤ 0)]; grind

/-- Product bound from factor bounds (nonnegative majorants). -/
theorem absRat_mul_le {x y A B : Rat}
    (hx : absRat x ≤ A) (hy : absRat y ≤ B)
    (hA : 0 ≤ A) (_hB : 0 ≤ B) :
    absRat (x * y) ≤ A * B := by
  rw [absRat_mul]
  have h1 : absRat x * absRat y ≤ A * absRat y :=
    Rat.mul_le_mul_of_nonneg_right hx (absRat_nonneg y)
  have h2 : A * absRat y ≤ A * B :=
    Rat.mul_le_mul_of_nonneg_left hy hA
  grind

theorem finSum_map_congr {bs : List Nat} {f g : Nat → Rat}
    (h : ∀ b ∈ bs, f b = g b) :
    finSum (bs.map f) = finSum (bs.map g) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
      show f b + finSum (bs.map f) = g b + finSum (bs.map g)
      rw [h b (by simp), ih (fun b' hb' => h b' (by simp [hb']))]

theorem finSum_map_add (bs : List Nat) (f g : Nat → Rat) :
    finSum (bs.map (fun b => f b + g b))
      = finSum (bs.map f) + finSum (bs.map g) := by
  induction bs with
  | nil => show (0 : Rat) = 0 + 0; grind
  | cons b bs ih =>
      simp only [List.map_cons, finSum, List.foldr_cons] at *
      rw [ih]; grind

theorem finSum_map_mul_left (bs : List Nat) (c : Rat)
    (f : Nat → Rat) :
    finSum (bs.map (fun b => c * f b)) = c * finSum (bs.map f) := by
  induction bs with
  | nil => show (0 : Rat) = c * 0; grind
  | cons b bs ih =>
      simp only [List.map_cons, finSum, List.foldr_cons] at *
      rw [ih]; grind

/-- Finite triangle inequality (error accumulation, list form). -/
theorem absRat_finSum_le (xs : List Rat) :
    absRat (finSum xs) ≤ finSum (xs.map absRat) := by
  induction xs with
  | nil => simp [finSum, absRat]
  | cons x xs ih =>
      simp only [List.map_cons, finSum, List.foldr_cons] at *
      have hadd := absRat_add_le x (xs.foldr (· + ·) 0)
      grind

/-- Error accumulation against pointwise majorants: if every
summand is bounded by `bound b`, the total error is bounded by
the sum of the majorants.  This is the step
`Σ_b' T|R| ≤ Σ_b' (majorant)` in Mission A §6. -/
theorem finSum_map_le_of_forall {bs : List Nat}
    {f bound : Nat → Rat}
    (h : ∀ b ∈ bs, f b ≤ bound b) :
    finSum (bs.map f) ≤ finSum (bs.map bound) := by
  induction bs with
  | nil => simp [finSum]
  | cons b bs ih =>
      show f b + finSum (bs.map f)
        ≤ bound b + finSum (bs.map bound)
      have hb := h b (by simp)
      have hrest := ih (fun b' hb' => h b' (by simp [hb']))
      grind

theorem absRat_finSum_map_le_of_forall {bs : List Nat}
    {f bound : Nat → Rat}
    (h : ∀ b ∈ bs, absRat (f b) ≤ bound b) :
    absRat (finSum (bs.map f)) ≤ finSum (bs.map bound) := by
  have htri := absRat_finSum_le (bs.map f)
  rw [List.map_map] at htri
  have hmono := finSum_map_le_of_forall
    (f := absRat ∘ f) (bound := bound) h
  grind

/-- Uniform per-term bound accumulates to length × bound. -/
theorem absRat_finSum_le_length_mul {xs : List Rat} {c : Rat}
    (h : ∀ x ∈ xs, absRat x ≤ c) :
    absRat (finSum xs) ≤ xs.length * c := by
  induction xs with
  | nil => simp [finSum, absRat]
  | cons x xs ih =>
      have hx := h x (by simp)
      have hrest := ih (fun x' hx' => h x' (by simp [hx']))
      have hadd := absRat_add_le x (finSum xs)
      show absRat (x + finSum xs) ≤ (x :: xs).length * c
      simp only [List.length_cons]
      grind

/-- Generic error budget: `x = main + (finite sum of errors)`
gives `|x - main|` bounded by the sum of the error majorants.
Any number of budget lines (D0 assembly, D1, D2, remainder,
sharp-cutoff, …) can be fed through this. -/
theorem absRat_sub_le_of_finSum {x main : Rat} {es : List Rat}
    (hdecomp : x = main + finSum es) :
    absRat (x - main) ≤ finSum (es.map absRat) := by
  have heq : x - main = finSum es := by rw [hdecomp]; grind
  rw [heq]
  exact absRat_finSum_le es

/-- Four-line error budget, the shape consumed by the principal
lemma below: D0-assembly deviation + D1 term + D2 term +
remainder, against majorants summing to at most `errBound`. -/
theorem error_budget_four {x main e0 e1 e2 er : Rat}
    {b0 b1 b2 br errBound : Rat}
    (hdecomp : x = main + e0 + e1 + e2 + er)
    (h0 : absRat e0 ≤ b0) (h1 : absRat e1 ≤ b1)
    (h2 : absRat e2 ≤ b2) (hr : absRat er ≤ br)
    (hbudget : b0 + b1 + b2 + br ≤ errBound) :
    absRat (x - main) ≤ errBound := by
  have heq : x - main = e0 + e1 + e2 + er := by
    rw [hdecomp]; grind
  rw [heq]
  have t1 := absRat_add_le (e0 + e1 + e2) er
  have t2 := absRat_add_le (e0 + e1) e2
  have t3 := absRat_add_le e0 e1
  grind

/-! ## US2 as an explicit hypothesis (never asserted) -/

/-- Admissible modulus placeholder: odd `d ≤ L^B`
(Mission A §2/§6; `L`, `B` supplied by the caller). -/
def Admissible (L : Rat) (B d : Nat) : Prop :=
  d % 2 = 1 ∧ (d : Rat) ≤ L ^ B

/-- US2 (uniform saddle expansion, Mission A §6) as a
hypothesis definition ONLY.  `I d b` is the inner
smooth-squarefree sum at modulus `d`, outer index `b = b'`;
`T b` placeholders `Y/b'`, `PhiInt` placeholders `∫Φ`,
`loglogY` placeholders `log log Y`, `K` the implied constant.
The expansion identity and the remainder bound
`|R| ≤ K·loglog Y / L³` are both part of the hypothesis;
nothing here asserts that any concrete `I, D0, D1, D2, R`
satisfy it, and the structured form of `D1, D2` is not
encoded (see header). -/
def Us2Expansion (I : Nat → Nat → Rat) (T : Nat → Rat)
    (PhiInt L loglogY K : Rat) (B B0 : Nat)
    (D0 D1 D2 R : Nat → Nat → Rat) : Prop :=
  ∀ d b : Nat, Admissible L B d → b ≤ B0 →
    Nat.Coprime b (2 * d) →
    I d b = T b * PhiInt *
        (D0 d b + D1 d b / L + D2 d b / L ^ 2 + R d b)
      ∧ absRat (R d b) ≤ K * loglogY / L ^ 3

/-- Weighted D0 summand `w(b')·(T∫Φ·D0)`; `w` placeholders
`μ(b')` (with the coprimality indicator folded in by caller). -/
def term0 (w T : Nat → Rat) (PhiInt : Rat)
    (D0 : Nat → Nat → Rat) (d b : Nat) : Rat :=
  w b * (T b * PhiInt * D0 d b)

/-- Weighted D1 summand `w(b')·(T∫Φ·D1/L)`. -/
def term1 (w T : Nat → Rat) (PhiInt L : Rat)
    (D1 : Nat → Nat → Rat) (d b : Nat) : Rat :=
  w b * (T b * PhiInt * (D1 d b / L))

/-- Weighted D2 summand `w(b')·(T∫Φ·D2/L²)`. -/
def term2 (w T : Nat → Rat) (PhiInt L : Rat)
    (D2 : Nat → Nat → Rat) (d b : Nat) : Rat :=
  w b * (T b * PhiInt * (D2 d b / L ^ 2))

/-- Weighted remainder summand `w(b')·(T∫Φ·R)`. -/
def remTerm (w T : Nat → Rat) (PhiInt : Rat)
    (R : Nat → Nat → Rat) (d b : Nat) : Rat :=
  w b * (T b * PhiInt * R d b)

/-- Decomposition of the weighted b'-sum under US2: exact
finite algebra, given the expansion at every listed `b'`. -/
theorem weighted_sum_decomp_of_us2
    {I : Nat → Nat → Rat} (w : Nat → Rat) {T : Nat → Rat}
    {PhiInt L loglogY K : Rat} {B B0 : Nat}
    {D0 D1 D2 R : Nat → Nat → Rat}
    {bs : List Nat} {d : Nat}
    (hus2 : Us2Expansion I T PhiInt L loglogY K B B0 D0 D1 D2 R)
    (hadm : Admissible L B d)
    (hbs : ∀ b ∈ bs, b ≤ B0 ∧ Nat.Coprime b (2 * d)) :
    finSum (bs.map (fun b => w b * I d b))
      = finSum (bs.map (term0 w T PhiInt D0 d))
        + finSum (bs.map (term1 w T PhiInt L D1 d))
        + finSum (bs.map (term2 w T PhiInt L D2 d))
        + finSum (bs.map (remTerm w T PhiInt R d)) := by
  have hpoint : ∀ b ∈ bs, w b * I d b
      = term0 w T PhiInt D0 d b + term1 w T PhiInt L D1 d b
        + term2 w T PhiInt L D2 d b
        + remTerm w T PhiInt R d b := by
    intro b hb
    obtain ⟨hb0, hcop⟩ := hbs b hb
    obtain ⟨hexp, -⟩ := hus2 d b hadm hb0 hcop
    rw [hexp]
    unfold term0 term1 term2 remTerm
    grind
  rw [finSum_map_congr hpoint, finSum_map_add, finSum_map_add,
    finSum_map_add]

/-! ## Remainder accumulation: `Σ T|R| = O(Y loglog Y / L²)` shape -/

/-- Per-term remainder majorant from primitive bounds:
`|w b'| ≤ 1`, `|T∫Φ| ≤ Y·invB b'` (`invB` placeholders
`1/b'`), and the US2 remainder bound.  All three are explicit
hypotheses; the first two are where `|μ| ≤ 1` and
`T = Y/b'` must be supplied by the caller. -/
theorem remTerm_abs_le {w T : Nat → Rat} {PhiInt Y L loglogY K : Rat}
    {R : Nat → Nat → Rat} {invB : Nat → Rat} {d b : Nat}
    (hw : absRat (w b) ≤ 1)
    (hT : absRat (T b * PhiInt) ≤ Y * invB b)
    (hR : absRat (R d b) ≤ K * loglogY / L ^ 3)
    (hYinv : 0 ≤ Y * invB b)
    (hKll : 0 ≤ K * loglogY / L ^ 3) :
    absRat (remTerm w T PhiInt R d b)
      ≤ (K * Y * loglogY / L ^ 3) * invB b := by
  have hprod : absRat ((T b * PhiInt) * R d b)
      ≤ (Y * invB b) * (K * loglogY / L ^ 3) :=
    absRat_mul_le hT hR hYinv hKll
  have hmain : absRat (remTerm w T PhiInt R d b)
      ≤ 1 * ((Y * invB b) * (K * loglogY / L ^ 3)) := by
    unfold remTerm
    have heq : w b * (T b * PhiInt * R d b)
        = w b * ((T b * PhiInt) * R d b) := by grind
    rw [heq]
    exact absRat_mul_le hw hprod (by grind)
      (Rat.mul_nonneg hYinv hKll)
  grind

/-- Remainder accumulation (Mission A §6): per-term majorants
`(K·Y·loglog Y/L³)·invB b'` plus the harmonic bound
`Σ_{b'} invB b' ≤ L` (placeholder for `Σ_{b'≤B0} 1/b' ≪ L`,
an explicit hypothesis, not proved) give total remainder
`≤ K·Y·loglog Y/L²`. -/
theorem absRat_remSum_le {w T : Nat → Rat}
    {PhiInt Y L loglogY K : Rat} {R : Nat → Nat → Rat}
    {invB : Nat → Rat} {bs : List Nat} {d : Nat}
    (hL : L ≠ 0)
    (hc : 0 ≤ K * Y * loglogY / L ^ 3)
    (hterm : ∀ b ∈ bs, absRat (remTerm w T PhiInt R d b)
      ≤ (K * Y * loglogY / L ^ 3) * invB b)
    (hsum : finSum (bs.map invB) ≤ L) :
    absRat (finSum (bs.map (remTerm w T PhiInt R d)))
      ≤ K * Y * loglogY / L ^ 2 := by
  have h1 := absRat_finSum_map_le_of_forall hterm
  have h2 : finSum (bs.map
        (fun b => (K * Y * loglogY / L ^ 3) * invB b))
      = (K * Y * loglogY / L ^ 3) * finSum (bs.map invB) :=
    finSum_map_mul_left bs _ _
  have h3 : (K * Y * loglogY / L ^ 3) * finSum (bs.map invB)
      ≤ (K * Y * loglogY / L ^ 3) * L :=
    Rat.mul_le_mul_of_nonneg_left hsum hc
  have h4 : (K * Y * loglogY / L ^ 3) * L
      = K * Y * loglogY / L ^ 2 := by grind
  grind

/-! ## Principal lemma, conditional on US2 -/

/-- Principal lemma (*) as a statement definition: uniformly
for admissible `d`, `|C d - main d| ≤ errBound`.  `main d`
placeholders `-(1-ln2)(Y/L)∫Φ` (independent of `d` in the
report; the interface allows `d`-dependence), `errBound`
placeholders the `O(Y loglog Y/L²)` majorant. -/
def PrincipalLemma (C main : Nat → Rat) (L : Rat) (B : Nat)
    (errBound : Rat) : Prop :=
  ∀ d : Nat, Admissible L B d → absRat (C d - main d) ≤ errBound

/-- THE CONDITIONAL IMPLICATION (Mission A §6 assembly):
US2 expansion + D0-assembly bound + structured D1/D2 bounds +
aggregated remainder bound, with majorants summing to at most
`errBound`, imply the principal lemma.  Every analytic input
is an explicit hypothesis: `hD0` is where the μ-mean-value /
local-factor cancellation must be supplied, `hD1`/`hD2` where
the §4 coefficient-class bounds on the structured terms must
be supplied, `hRem` is dischargeable by `absRat_remSum_le`.
Nothing analytic is proved here. -/
theorem principalLemma_of_us2
    {C main : Nat → Rat} {I : Nat → Nat → Rat} {w T : Nat → Rat}
    {PhiInt L loglogY K : Rat} {B B0 : Nat}
    {D0 D1 D2 R : Nat → Nat → Rat} {bs : List Nat}
    {b0 b1 b2 br errBound : Rat}
    (hC : ∀ d : Nat, Admissible L B d →
      C d = finSum (bs.map (fun b => w b * I d b)))
    (hus2 : Us2Expansion I T PhiInt L loglogY K B B0 D0 D1 D2 R)
    (hbs : ∀ d : Nat, Admissible L B d →
      ∀ b ∈ bs, b ≤ B0 ∧ Nat.Coprime b (2 * d))
    (hD0 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term0 w T PhiInt D0 d)) - main d)
        ≤ b0)
    (hD1 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term1 w T PhiInt L D1 d))) ≤ b1)
    (hD2 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term2 w T PhiInt L D2 d))) ≤ b2)
    (hRem : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (remTerm w T PhiInt R d))) ≤ br)
    (hbudget : b0 + b1 + b2 + br ≤ errBound) :
    PrincipalLemma C main L B errBound := by
  intro d hadm
  have hdecomp := weighted_sum_decomp_of_us2 w hus2 hadm (hbs d hadm)
  rw [hC d hadm, hdecomp]
  exact error_budget_four (by grind) (hD0 d hadm) (hD1 d hadm)
    (hD2 d hadm) (hRem d hadm) hbudget

/-- Full §6 error-budget form: as `principalLemma_of_us2`, but
the aggregated remainder bound is discharged from the US2
remainder bound via `remTerm_abs_le` + `absRat_remSum_le`,
so the budget line for the remainder is exactly
`K·Y·loglog Y/L²`.  The harmonic bound `Σ invB ≤ L`,
`|w| ≤ 1` and `|T∫Φ| ≤ Y·invB` remain explicit hypotheses. -/
theorem principalLemma_of_us2_remainder_budget
    {C main : Nat → Rat} {I : Nat → Nat → Rat} {w T : Nat → Rat}
    {PhiInt Y L loglogY K : Rat} {B B0 : Nat}
    {D0 D1 D2 R : Nat → Nat → Rat} {bs : List Nat}
    {invB : Nat → Rat} {b0 b1 b2 errBound : Rat}
    (hL : L ≠ 0)
    (hc : 0 ≤ K * Y * loglogY / L ^ 3)
    (hKll : 0 ≤ K * loglogY / L ^ 3)
    (hC : ∀ d : Nat, Admissible L B d →
      C d = finSum (bs.map (fun b => w b * I d b)))
    (hus2 : Us2Expansion I T PhiInt L loglogY K B B0 D0 D1 D2 R)
    (hbs : ∀ d : Nat, Admissible L B d →
      ∀ b ∈ bs, b ≤ B0 ∧ Nat.Coprime b (2 * d))
    (hw : ∀ b ∈ bs, absRat (w b) ≤ 1)
    (hT : ∀ b ∈ bs, absRat (T b * PhiInt) ≤ Y * invB b)
    (hYinv : ∀ b ∈ bs, 0 ≤ Y * invB b)
    (hsum : finSum (bs.map invB) ≤ L)
    (hD0 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term0 w T PhiInt D0 d)) - main d)
        ≤ b0)
    (hD1 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term1 w T PhiInt L D1 d))) ≤ b1)
    (hD2 : ∀ d : Nat, Admissible L B d →
      absRat (finSum (bs.map (term2 w T PhiInt L D2 d))) ≤ b2)
    (hbudget : b0 + b1 + b2 + K * Y * loglogY / L ^ 2
      ≤ errBound) :
    PrincipalLemma C main L B errBound := by
  refine principalLemma_of_us2 hC hus2 hbs hD0 hD1 hD2 ?_ hbudget
  intro d hadm
  refine absRat_remSum_le hL hc ?_ hsum
  intro b hb
  obtain ⟨hb0, hcop⟩ := hbs d hadm b hb
  obtain ⟨-, hR⟩ := hus2 d b hadm hb0 hcop
  exact remTerm_abs_le (hw b hb) (hT b hb) hR (hYinv b hb) hKll

#print axioms absRat_finSum_map_le_of_forall
#print axioms weighted_sum_decomp_of_us2
#print axioms absRat_remSum_le
#print axioms principalLemma_of_us2
#print axioms principalLemma_of_us2_remainder_budget

end DyasUs2
