/-
DYAS operator-approach research: finite-dimensional toy model.

Core Lean 4 only (no Mathlib). Check with:

    ~/.elan/bin/lean ToyOperator.lean

WHAT THIS IS. A kernel-checked finite-dimensional analogue of the
operator picture investigated in ../operator-approach.md: on the space
of rational-valued functions on a finite window `Fin n` (indices
`0, …, n-1`, standing in for `a = 1, …, N-1` with complementary index
`N-a`, here `i ↦ i.rev = n-1-i`), the complementary-pairing operator

    (C f)(i) = f(i.rev),        B(f,g) = ∑ᵢ f(i) · g(i.rev)

is an involution, self-adjoint for the standard dot product, of norm
exactly 1 (squared form: `B(f,g)² ≤ ‖f‖²‖g‖²`, via Cauchy–Schwarz
proved from scratch below). The odd/even projections
`P f = (f - C f)/2`, `E f = (f + C f)/2` are orthogonal projections,
and the quadratic form splits with the sign structure of the real
identity `𝒢 = 𝒟 - 𝒫`:

    ‖f‖² = ‖E f‖² + ‖P f‖²,     B(f,f) = ‖E f‖² - ‖P f‖²,
    ‖f‖² - B(f,f) = 2‖P f‖² ≥ 0.

WHAT THIS IS NOT. It proves nothing about Goldbach, Dirichlet
characters, L-functions, or any norm bound in the analytic setting.
In finite dimensions with the plain ℓ² inner product, `‖C‖ = 1` is
trivial; the whole difficulty of the real problem is that the
corresponding operator norm there is NOT controlled by any such
argument. See README.md in this directory.

Labels: every theorem below is PROVED (kernel-checked, no sorry /
admit / native_decide). Nothing here is conjectured or verified-to-bound.
-/

namespace DyasToy

/-! ## Rational helpers (core Lean has no `sq_nonneg` / `ring` / `nlinarith`;
`grind` handles ring identities and linear ordered-field arithmetic) -/

theorem rat_sq_nonneg (a : Rat) : 0 ≤ a * a := by
  by_cases h : 0 ≤ a
  · exact Rat.mul_nonneg h h
  · have h2 : 0 ≤ (-a) * (-a) := Rat.mul_nonneg (by grind) (by grind)
    grind

/-! ## Finite sums over `Fin n` (core Lean has no `Finset.sum`) -/

/-- `sumFin n f = f 0 + f 1 + … + f (n-1)`, by recursion on `n`. -/
def sumFin : (n : Nat) → (Fin n → Rat) → Rat
  | 0, _ => 0
  | n + 1, f => f 0 + sumFin n (fun i => f i.succ)

theorem sumFin_congr : ∀ {n : Nat} (f g : Fin n → Rat),
    (∀ i, f i = g i) → sumFin n f = sumFin n g := by
  intro n
  induction n with
  | zero => intro f g _; rfl
  | succ n ih =>
      intro f g h
      show f 0 + sumFin n (fun i => f i.succ)
          = g 0 + sumFin n (fun i => g i.succ)
      rw [h 0, ih _ _ (fun i => h i.succ)]

theorem sumFin_add : ∀ {n : Nat} (f g : Fin n → Rat),
    sumFin n (fun i => f i + g i) = sumFin n f + sumFin n g := by
  intro n
  induction n with
  | zero => intro f g; show (0 : Rat) = 0 + 0; grind
  | succ n ih =>
      intro f g
      show (f 0 + g 0) + sumFin n (fun i => f i.succ + g i.succ)
          = (f 0 + sumFin n (fun i => f i.succ))
            + (g 0 + sumFin n (fun i => g i.succ))
      rw [ih]
      grind

theorem sumFin_sub : ∀ {n : Nat} (f g : Fin n → Rat),
    sumFin n (fun i => f i - g i) = sumFin n f - sumFin n g := by
  intro n
  induction n with
  | zero => intro f g; show (0 : Rat) = 0 - 0; grind
  | succ n ih =>
      intro f g
      show (f 0 - g 0) + sumFin n (fun i => f i.succ - g i.succ)
          = (f 0 + sumFin n (fun i => f i.succ))
            - (g 0 + sumFin n (fun i => g i.succ))
      rw [ih]
      grind

theorem sumFin_neg : ∀ {n : Nat} (f : Fin n → Rat),
    sumFin n (fun i => -f i) = -sumFin n f := by
  intro n
  induction n with
  | zero => intro f; rfl
  | succ n ih =>
      intro f
      show -f 0 + sumFin n (fun i => -f i.succ)
          = -(f 0 + sumFin n (fun i => f i.succ))
      rw [ih]
      grind

theorem sumFin_const_mul : ∀ {n : Nat} (c : Rat) (f : Fin n → Rat),
    sumFin n (fun i => c * f i) = c * sumFin n f := by
  intro n
  induction n with
  | zero => intro c f; show (0 : Rat) = c * 0; grind
  | succ n ih =>
      intro c f
      show c * f 0 + sumFin n (fun i => c * f i.succ)
          = c * (f 0 + sumFin n (fun i => f i.succ))
      rw [ih]
      grind

theorem sumFin_div_const : ∀ {n : Nat} (f : Fin n → Rat) (c : Rat),
    sumFin n (fun i => f i / c) = sumFin n f / c := by
  intro n
  induction n with
  | zero => intro f c; show (0 : Rat) = 0 / c; grind
  | succ n ih =>
      intro f c
      show f 0 / c + sumFin n (fun i => f i.succ / c)
          = (f 0 + sumFin n (fun i => f i.succ)) / c
      rw [ih]
      grind

theorem sumFin_nonneg : ∀ {n : Nat} (f : Fin n → Rat),
    (∀ i, 0 ≤ f i) → 0 ≤ sumFin n f := by
  intro n
  induction n with
  | zero => intro f _; show (0 : Rat) ≤ 0; grind
  | succ n ih =>
      intro f h
      have h0 := h 0
      have hrest := ih _ (fun i => h i.succ)
      show 0 ≤ f 0 + sumFin n (fun i => f i.succ)
      grind

theorem sumFin_zero : ∀ (n : Nat), sumFin n (fun _ => (0 : Rat)) = 0 := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      show (0 : Rat) + sumFin n (fun _ => (0 : Rat)) = 0
      rw [ih]
      grind

/-- Peeling the sum from the right instead of the left. -/
theorem sumFin_succ_eq_castSucc_add_last :
    ∀ {n : Nat} (f : Fin (n + 1) → Rat),
      sumFin (n + 1) f
        = sumFin n (fun i => f i.castSucc) + f (Fin.last n) := by
  intro n
  induction n with
  | zero =>
      intro f
      have hlast : Fin.last 0 = (0 : Fin 1) := rfl
      show f 0 + 0 = 0 + f (Fin.last 0)
      rw [hlast]
      grind
  | succ n ih =>
      intro f
      have e1 : sumFin n (fun i => f i.castSucc.succ)
          = sumFin n (fun i => f i.succ.castSucc) :=
        sumFin_congr _ _ (fun i => by rw [Fin.succ_castSucc])
      have e2 : f (Fin.last n).succ = f (Fin.last (n + 1)) := by
        rw [Fin.succ_last]
      show f 0 + sumFin (n + 1) (fun i => f i.succ)
          = (f (0 : Fin (n + 1)).castSucc
              + sumFin n (fun i => f i.succ.castSucc))
            + f (Fin.last (n + 1))
      have e3 : f (0 : Fin (n + 2)) = f (Fin.castSucc (0 : Fin (n + 1))) :=
        rfl
      rw [ih, e1, e2, e3]
      grind

/-- Reindexing by the reflection `i ↦ i.rev` (the complementary index). -/
theorem sumFin_rev : ∀ {n : Nat} (h : Fin n → Rat),
    sumFin n (fun i => h i.rev) = sumFin n h := by
  intro n
  induction n with
  | zero => intro h; rfl
  | succ n ih =>
      intro h
      have e : sumFin n (fun i => h i.succ.rev)
          = sumFin n (fun i => h i.castSucc) := by
        calc sumFin n (fun i => h i.succ.rev)
            = sumFin n (fun i => h i.rev.castSucc) :=
              sumFin_congr _ _ (fun i => by rw [Fin.rev_succ])
          _ = sumFin n (fun j => h j.castSucc) :=
              ih (fun j => h j.castSucc)
      show h (Fin.rev 0) + sumFin n (fun i => h i.succ.rev)
          = sumFin (n + 1) h
      rw [Fin.rev_zero, e, sumFin_succ_eq_castSucc_add_last]
      grind

/-! ## Vectors, dot product, squared norm -/

/-- A vector is a rational-valued function on the finite window. -/
abbrev Vec (n : Nat) := Fin n → Rat

def vzero {n : Nat} : Vec n := fun _ => 0
def vadd {n : Nat} (f g : Vec n) : Vec n := fun i => f i + g i
def vsub {n : Nat} (f g : Vec n) : Vec n := fun i => f i - g i
def vneg {n : Nat} (f : Vec n) : Vec n := fun i => -f i
def vsmul {n : Nat} (c : Rat) (f : Vec n) : Vec n := fun i => c * f i

/-- Standard dot product `∑ᵢ f(i) g(i)`. -/
def dot {n : Nat} (f g : Vec n) : Rat :=
  sumFin n (fun i => f i * g i)

/-- Squared norm `‖f‖² = ∑ᵢ f(i)²` (no square roots in core Lean;
all norm statements are in squared form). -/
def normSq {n : Nat} (f : Vec n) : Rat := dot f f

theorem dot_comm {n : Nat} (f g : Vec n) : dot f g = dot g f :=
  sumFin_congr _ _ (fun i => by grind)

theorem dot_add_left {n : Nat} (f g h : Vec n) :
    dot (vadd f g) h = dot f h + dot g h := by
  calc dot (vadd f g) h
      = sumFin n (fun i => f i * h i + g i * h i) :=
        sumFin_congr _ _ (fun i => by
          show (f i + g i) * h i = f i * h i + g i * h i; grind)
    _ = dot f h + dot g h := sumFin_add _ _

theorem dot_add_right {n : Nat} (f g h : Vec n) :
    dot f (vadd g h) = dot f g + dot f h := by
  rw [dot_comm f (vadd g h), dot_add_left, dot_comm g f, dot_comm h f]

theorem dot_sub_left {n : Nat} (f g h : Vec n) :
    dot (vsub f g) h = dot f h - dot g h := by
  calc dot (vsub f g) h
      = sumFin n (fun i => f i * h i - g i * h i) :=
        sumFin_congr _ _ (fun i => by
          show (f i - g i) * h i = f i * h i - g i * h i; grind)
    _ = dot f h - dot g h := sumFin_sub _ _

theorem dot_sub_right {n : Nat} (f g h : Vec n) :
    dot f (vsub g h) = dot f g - dot f h := by
  rw [dot_comm f (vsub g h), dot_sub_left, dot_comm g f, dot_comm h f]

theorem dot_smul_left {n : Nat} (c : Rat) (f g : Vec n) :
    dot (vsmul c f) g = c * dot f g := by
  calc dot (vsmul c f) g
      = sumFin n (fun i => c * (f i * g i)) :=
        sumFin_congr _ _ (fun i => by
          show (c * f i) * g i = c * (f i * g i); grind)
    _ = c * dot f g := sumFin_const_mul _ _

theorem dot_smul_right {n : Nat} (c : Rat) (f g : Vec n) :
    dot f (vsmul c g) = c * dot f g := by
  rw [dot_comm f (vsmul c g), dot_smul_left, dot_comm g f]

theorem dot_zero_right {n : Nat} (f : Vec n) : dot f vzero = 0 := by
  calc dot f vzero
      = sumFin n (fun _ => (0 : Rat)) :=
        sumFin_congr _ _ (fun i => by show f i * 0 = 0; grind)
    _ = 0 := sumFin_zero n

theorem dot_zero_left {n : Nat} (f : Vec n) : dot vzero f = 0 := by
  rw [dot_comm]; exact dot_zero_right f

theorem normSq_nonneg {n : Nat} (f : Vec n) : 0 ≤ normSq f :=
  sumFin_nonneg _ (fun i => rat_sq_nonneg (f i))

theorem normSq_eq_zero_imp :
    ∀ {n : Nat} (f : Vec n), normSq f = 0 → ∀ i, f i = 0 := by
  intro n
  induction n with
  | zero => intro f _ i; exact i.elim0
  | succ n ih =>
      intro f hf i
      have hsum : f 0 * f 0
          + sumFin n (fun j => f j.succ * f j.succ) = 0 := hf
      have h1 : 0 ≤ f 0 * f 0 := rat_sq_nonneg _
      have h2 : 0 ≤ sumFin n (fun j => f j.succ * f j.succ) :=
        sumFin_nonneg _ (fun j => rat_sq_nonneg _)
      have h10 : f 0 * f 0 = 0 := by grind
      have hrest : sumFin n (fun j => f j.succ * f j.succ) = 0 := by grind
      have hf0 : f 0 = 0 := by grind
      have htail : ∀ j : Fin n, f j.succ = 0 :=
        ih _ hrest
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨j, rfl⟩
      · exact hf0
      · exact htail j

/-! ## Cauchy–Schwarz (squared form), by the discriminant argument -/

/-- PROVED: `(∑ᵢ f(i)g(i))² ≤ (∑ᵢ f(i)²)(∑ᵢ g(i)²)`.
Proof: `0 ≤ ‖f - t·g‖²` at the optimal `t = ⟨f,g⟩/‖g‖²`
(with the degenerate case `‖g‖² = 0` handled separately). -/
theorem cauchy_schwarz {n : Nat} (f g : Vec n) :
    dot f g * dot f g ≤ normSq f * normSq g := by
  by_cases hg : normSq g = 0
  · have hg0 := normSq_eq_zero_imp g hg
    have hd : dot f g = 0 := by
      calc dot f g
          = sumFin n (fun _ => (0 : Rat)) :=
            sumFin_congr _ _ (fun i => by rw [hg0 i]; grind)
        _ = 0 := sumFin_zero n
    rw [hd, hg]
    grind
  · have hGnn : 0 ≤ normSq g := normSq_nonneg g
    have hexp : normSq (vsub f (vsmul (dot f g / normSq g) g))
        = normSq f - dot f g * dot f g / normSq g := by
      have e1 : normSq (vsub f (vsmul (dot f g / normSq g) g))
          = normSq f - 2 * (dot f g / normSq g) * dot f g
            + (dot f g / normSq g) * (dot f g / normSq g) * normSq g := by
        show dot (vsub f (vsmul (dot f g / normSq g) g))
              (vsub f (vsmul (dot f g / normSq g) g))
            = dot f f - 2 * (dot f g / normSq g) * dot f g
              + (dot f g / normSq g) * (dot f g / normSq g) * dot g g
        rw [dot_sub_left, dot_sub_right, dot_sub_right,
          dot_smul_right, dot_smul_left, dot_smul_left, dot_smul_right,
          dot_comm g f]
        grind
      rw [e1]
      grind
    have hnn : 0 ≤ normSq (vsub f (vsmul (dot f g / normSq g) g)) :=
      normSq_nonneg _
    rw [hexp] at hnn
    have h2 : 0 ≤ (normSq f - dot f g * dot f g / normSq g) * normSq g :=
      Rat.mul_nonneg hnn hGnn
    have h3 : (normSq f - dot f g * dot f g / normSq g) * normSq g
        = normSq f * normSq g - dot f g * dot f g := by grind
    grind

/-! ## The complementary (reflection) operator and its bilinear form -/

/-- Complementary operator `(C f)(i) = f(n-1-i)`: the finite-window
analogue of `a ↦ N-a`. -/
def C {n : Nat} (f : Vec n) : Vec n := fun i => f i.rev

/-- Complementary bilinear form `B(f,g) = ∑ᵢ f(i) · g(n-1-i) = ⟨f, C g⟩`. -/
def B {n : Nat} (f g : Vec n) : Rat := dot f (C g)

/-- Quadratic form `Q(w) = B(w,w) = ∑ᵢ w(i) · w(n-1-i)`: the toy
analogue of the weighted complementary correlation `∑ Λ(a)Λ(N-a)`. -/
def quadForm {n : Nat} (w : Vec n) : Rat := B w w

theorem B_eq_sum {n : Nat} (f g : Vec n) :
    B f g = sumFin n (fun i => f i * g i.rev) := rfl

theorem quadForm_eq_sum {n : Nat} (w : Vec n) :
    quadForm w = sumFin n (fun i => w i * w i.rev) := rfl

theorem C_involutive {n : Nat} (f : Vec n) : C (C f) = f := by
  funext i
  show f i.rev.rev = f i
  rw [Fin.rev_rev]

theorem C_add {n : Nat} (f g : Vec n) :
    C (vadd f g) = vadd (C f) (C g) := by
  funext i
  rfl

theorem C_sub {n : Nat} (f g : Vec n) :
    C (vsub f g) = vsub (C f) (C g) := by
  funext i
  rfl

theorem C_smul {n : Nat} (c : Rat) (f : Vec n) :
    C (vsmul c f) = vsmul c (C f) := by
  funext i
  rfl

theorem C_neg {n : Nat} (f : Vec n) : C (vneg f) = vneg (C f) := by
  funext i
  rfl

/-- PROVED: `C` is self-adjoint, `⟨C f, g⟩ = ⟨f, C g⟩`. -/
theorem dot_C_left {n : Nat} (f g : Vec n) :
    dot (C f) g = dot f (C g) := by
  calc dot (C f) g
      = sumFin n (fun i => f i.rev * g i.rev.rev) :=
        sumFin_congr _ _ (fun i => by
          show f i.rev * g i = f i.rev * g i.rev.rev
          rw [Fin.rev_rev])
    _ = sumFin n (fun i => f i * g i.rev) :=
        sumFin_rev (fun i => f i * g i.rev)
    _ = dot f (C g) := rfl

/-- PROVED: `B` is symmetric, `B(f,g) = B(g,f)`. -/
theorem B_symm {n : Nat} (f g : Vec n) : B f g = B g f := by
  show dot f (C g) = dot g (C f)
  rw [dot_comm g (C f), dot_C_left]

/-- PROVED: `C` is an isometry, `‖C f‖² = ‖f‖²`. -/
theorem normSq_C {n : Nat} (f : Vec n) : normSq (C f) = normSq f := by
  show dot (C f) (C f) = dot f f
  rw [dot_C_left, C_involutive]

/-- PROVED: operator-norm bound in squared form,
`B(f,g)² ≤ ‖f‖²‖g‖²` — i.e. `‖C‖ ≤ 1` (in fact `= 1` unless `n = 0`,
by `normSq_C`). This is the step that is trivial here and is the
entire open difficulty in the analytic setting. -/
theorem B_sq_le {n : Nat} (f g : Vec n) :
    B f g * B f g ≤ normSq f * normSq g := by
  have h := cauchy_schwarz f (C g)
  rw [normSq_C] at h
  exact h

theorem quadForm_sq_le {n : Nat} (w : Vec n) :
    quadForm w * quadForm w ≤ normSq w * normSq w :=
  B_sq_le w w

/-! ## Odd / even projections -/

/-- Odd projection `P f = (f - C f)/2`: the toy analogue of projecting
onto odd Dirichlet characters. `P f` is anti-invariant under `C`. -/
def oddProj {n : Nat} (f : Vec n) : Vec n :=
  fun i => (f i - f i.rev) / 2

/-- Even projection `E f = (f + C f)/2`. -/
def evenProj {n : Nat} (f : Vec n) : Vec n :=
  fun i => (f i + f i.rev) / 2

theorem C_oddProj {n : Nat} (f : Vec n) :
    C (oddProj f) = vneg (oddProj f) := by
  funext i
  show (f i.rev - f i.rev.rev) / 2 = -((f i - f i.rev) / 2)
  rw [Fin.rev_rev]
  grind

theorem C_evenProj {n : Nat} (f : Vec n) :
    C (evenProj f) = evenProj f := by
  funext i
  show (f i.rev + f i.rev.rev) / 2 = (f i + f i.rev) / 2
  rw [Fin.rev_rev]
  grind

/-- PROVED: `P` is idempotent, `P (P f) = P f`. -/
theorem oddProj_idempotent {n : Nat} (f : Vec n) :
    oddProj (oddProj f) = oddProj f := by
  funext i
  show ((f i - f i.rev) / 2 - (f i.rev - f i.rev.rev) / 2) / 2
      = (f i - f i.rev) / 2
  rw [Fin.rev_rev]
  grind

theorem evenProj_idempotent {n : Nat} (f : Vec n) :
    evenProj (evenProj f) = evenProj f := by
  funext i
  show ((f i + f i.rev) / 2 + (f i.rev + f i.rev.rev) / 2) / 2
      = (f i + f i.rev) / 2
  rw [Fin.rev_rev]
  grind

theorem evenProj_oddProj {n : Nat} (f : Vec n) :
    evenProj (oddProj f) = vzero := by
  funext i
  show ((f i - f i.rev) / 2 + (f i.rev - f i.rev.rev) / 2) / 2 = 0
  rw [Fin.rev_rev]
  grind

theorem oddProj_evenProj {n : Nat} (f : Vec n) :
    oddProj (evenProj f) = vzero := by
  funext i
  show ((f i + f i.rev) / 2 - (f i.rev + f i.rev.rev) / 2) / 2 = 0
  rw [Fin.rev_rev]
  grind

theorem vadd_even_odd {n : Nat} (f : Vec n) :
    vadd (evenProj f) (oddProj f) = f := by
  funext i
  show (f i + f i.rev) / 2 + (f i - f i.rev) / 2 = f i
  grind

theorem vsub_even_odd_eq_C {n : Nat} (f : Vec n) :
    vsub (evenProj f) (oddProj f) = C f := by
  funext i
  show (f i + f i.rev) / 2 - (f i - f i.rev) / 2 = f i.rev
  grind

theorem dot_oddProj_left {n : Nat} (f g : Vec n) :
    dot (oddProj f) g = (dot f g - dot (C f) g) / 2 := by
  calc dot (oddProj f) g
      = sumFin n (fun i => (f i * g i - f i.rev * g i) / 2) :=
        sumFin_congr _ _ (fun i => by
          show ((f i - f i.rev) / 2) * g i
              = (f i * g i - f i.rev * g i) / 2; grind)
    _ = (sumFin n (fun i => f i * g i)
          - sumFin n (fun i => f i.rev * g i)) / 2 := by
        rw [sumFin_div_const, sumFin_sub]
    _ = (dot f g - dot (C f) g) / 2 := rfl

theorem dot_evenProj_left {n : Nat} (f g : Vec n) :
    dot (evenProj f) g = (dot f g + dot (C f) g) / 2 := by
  calc dot (evenProj f) g
      = sumFin n (fun i => (f i * g i + f i.rev * g i) / 2) :=
        sumFin_congr _ _ (fun i => by
          show ((f i + f i.rev) / 2) * g i
              = (f i * g i + f i.rev * g i) / 2; grind)
    _ = (sumFin n (fun i => f i * g i)
          + sumFin n (fun i => f i.rev * g i)) / 2 := by
        rw [sumFin_div_const, sumFin_add]
    _ = (dot f g + dot (C f) g) / 2 := rfl

theorem dot_oddProj_right {n : Nat} (f g : Vec n) :
    dot f (oddProj g) = (dot f g - dot f (C g)) / 2 := by
  rw [dot_comm f (oddProj g), dot_oddProj_left, dot_comm g f,
    dot_comm (C g) f]

theorem dot_evenProj_right {n : Nat} (f g : Vec n) :
    dot f (evenProj g) = (dot f g + dot f (C g)) / 2 := by
  rw [dot_comm f (evenProj g), dot_evenProj_left, dot_comm g f,
    dot_comm (C g) f]

/-- PROVED: `P` is self-adjoint, `⟨P f, g⟩ = ⟨f, P g⟩`.
With `oddProj_idempotent`, `P` is an orthogonal projection. -/
theorem oddProj_self_adjoint {n : Nat} (f g : Vec n) :
    dot (oddProj f) g = dot f (oddProj g) := by
  rw [dot_oddProj_left, dot_oddProj_right, dot_C_left]

theorem evenProj_self_adjoint {n : Nat} (f g : Vec n) :
    dot (evenProj f) g = dot f (evenProj g) := by
  rw [dot_evenProj_left, dot_evenProj_right, dot_C_left]

/-- PROVED: even and odd parts are orthogonal. -/
theorem dot_even_odd_eq_zero {n : Nat} (f : Vec n) :
    dot (evenProj f) (oddProj f) = 0 := by
  rw [evenProj_self_adjoint, evenProj_oddProj, dot_zero_right]

/-! ## Quadratic-form decomposition (the sign structure) -/

/-- PROVED (Pythagoras): `‖f‖² = ‖E f‖² + ‖P f‖²`. -/
theorem normSq_decomp {n : Nat} (f : Vec n) :
    normSq f = normSq (evenProj f) + normSq (oddProj f) := by
  have hcross := dot_even_odd_eq_zero f
  have e1 : dot (vadd (evenProj f) (oddProj f))
        (vadd (evenProj f) (oddProj f)) = dot f f := by
    rw [vadd_even_odd]
  calc normSq f
      = dot (vadd (evenProj f) (oddProj f))
          (vadd (evenProj f) (oddProj f)) := e1.symm
    _ = normSq (evenProj f) + normSq (oddProj f) := by
        rw [dot_add_left, dot_add_right, dot_add_right, hcross,
          dot_comm (oddProj f) (evenProj f), hcross]
        show dot (evenProj f) (evenProj f) + 0
            + (0 + dot (oddProj f) (oddProj f))
            = dot (evenProj f) (evenProj f)
              + dot (oddProj f) (oddProj f)
        grind

/-- PROVED: `B(f,f) = ‖E f‖² - ‖P f‖²`. The complementary pairing
rewards the even part and penalises the odd part — the finite
shadow of `𝒢 = 𝒟 - 𝒫` with `𝒫 ≥ 0`. -/
theorem quadForm_decomp {n : Nat} (f : Vec n) :
    quadForm f = normSq (evenProj f) - normSq (oddProj f) := by
  have hcross := dot_even_odd_eq_zero f
  have e1 : dot (vadd (evenProj f) (oddProj f))
        (vsub (evenProj f) (oddProj f)) = dot f (C f) := by
    rw [vadd_even_odd, vsub_even_odd_eq_C]
  calc quadForm f
      = dot (vadd (evenProj f) (oddProj f))
          (vsub (evenProj f) (oddProj f)) := e1.symm
    _ = normSq (evenProj f) - normSq (oddProj f) := by
        rw [dot_add_left, dot_sub_right, dot_sub_right, hcross,
          dot_comm (oddProj f) (evenProj f), hcross]
        show dot (evenProj f) (evenProj f) - 0
            + (0 - dot (oddProj f) (oddProj f))
            = dot (evenProj f) (evenProj f)
              - dot (oddProj f) (oddProj f)
        grind

/-- PROVED: diagonal minus complementary pairing is twice the odd
energy, `‖f‖² - B(f,f) = 2‖P f‖²`. In particular it is `≥ 0`, with
equality iff `f` is even (`C f = f`). Compare `𝒢 = 𝒟 - 𝒫`. -/
theorem diagonal_sub_quadForm {n : Nat} (f : Vec n) :
    normSq f - quadForm f = 2 * normSq (oddProj f) := by
  have h1 := normSq_decomp f
  have h2 := quadForm_decomp f
  grind

theorem diagonal_sub_quadForm_nonneg {n : Nat} (f : Vec n) :
    0 ≤ normSq f - quadForm f := by
  rw [diagonal_sub_quadForm]
  have h := normSq_nonneg (oddProj f)
  grind

theorem quadForm_le_normSq {n : Nat} (f : Vec n) :
    quadForm f ≤ normSq f := by
  have h := diagonal_sub_quadForm_nonneg f
  grind

theorem neg_normSq_le_quadForm {n : Nat} (f : Vec n) :
    -normSq f ≤ quadForm f := by
  have h1 := normSq_decomp f
  have h2 := quadForm_decomp f
  have h3 := normSq_nonneg (evenProj f)
  have h4 := normSq_nonneg (oddProj f)
  grind

/-- PROVED: the odd projection does not increase the norm,
`‖P f‖² ≤ ‖f‖²` (operator norm of `P` at most 1, squared form). -/
theorem normSq_oddProj_le {n : Nat} (f : Vec n) :
    normSq (oddProj f) ≤ normSq f := by
  have h1 := normSq_decomp f
  have h2 := normSq_nonneg (evenProj f)
  grind

/-- PROVED: the even/odd decomposition is unique. -/
theorem decomposition_unique {n : Nat} (f e o : Vec n)
    (he : C e = e) (ho : C o = vneg o) (hf : f = vadd e o) :
    e = evenProj f ∧ o = oddProj f := by
  constructor
  · funext i
    have hei : e i.rev = e i := congrFun he i
    have hoi : o i.rev = -o i := congrFun ho i
    have hfi : f i = e i + o i := congrFun hf i
    have hfrev : f i.rev = e i.rev + o i.rev := congrFun hf i.rev
    show e i = (f i + f i.rev) / 2
    grind
  · funext i
    have hei : e i.rev = e i := congrFun he i
    have hoi : o i.rev = -o i := congrFun ho i
    have hfi : f i = e i + o i := congrFun hf i
    have hfrev : f i.rev = e i.rev + o i.rev := congrFun hf i.rev
    show o i = (f i - f i.rev) / 2
    grind

/-! ## Concrete sanity check (kernel-checked arithmetic) -/

/-- Weights `w = (3, 5)` on a 2-point window: complementary pairing
`3·5 + 5·3 = 30`, diagonal `9 + 25 = 34`, odd part `(-1, 1)` of
squared norm `2`, and indeed `34 - 30 = 2 · 2`. -/
def exampleWeights : Vec 2 := fun i => if i = 0 then 3 else 5

theorem example_quadForm : quadForm exampleWeights = 30 := by
  show exampleWeights 0 * exampleWeights (Fin.rev 0)
      + (exampleWeights (0 : Fin 1).succ
          * exampleWeights (0 : Fin 1).succ.rev + 0) = 30
  simp [exampleWeights]
  grind

theorem example_normSq : normSq exampleWeights = 34 := by
  show exampleWeights 0 * exampleWeights 0
      + (exampleWeights (0 : Fin 1).succ
          * exampleWeights (0 : Fin 1).succ + 0) = 34
  simp [exampleWeights]
  grind

theorem example_normSq_oddProj :
    normSq (oddProj exampleWeights) = 2 := by
  show oddProj exampleWeights 0 * oddProj exampleWeights 0
      + (oddProj exampleWeights (0 : Fin 1).succ
          * oddProj exampleWeights (0 : Fin 1).succ + 0) = 2
  simp [oddProj, exampleWeights]
  grind

end DyasToy
