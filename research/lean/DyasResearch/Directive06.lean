/-
  Directive06.lean — DYAS Directive 06 (directive06.md + missions A/B/C):
  principal-term obstruction, P-E cancellation form, four quantifier
  levels for S_main/W.

  Formalised here: every exact algebraic identity and finite
  implication that core Lean (no Mathlib) can carry — the
  D = P - E = -S_main = R - T1 cancellation algebra, the
  c_E * A1 = 1 coprimality cancellation as rational algebra, the
  Dickman-value relations as conditional algebra on abstract
  constants (rho(2), rho'(3), ln2, C2 are NOT defined in core Lean;
  their values are hypotheses), the AVG/PROP/DENS-1/UNIF level
  definitions and the finite Markov/Chebyshev implications between
  them, the exceptional-set-may-contain-any-N counterexample, and
  the finite prime-pair correlation double-counting identity.

  NOT proved here or anywhere: AVG-MAIN, US2, MAJ-C, VAR-MAIN,
  BIL-MAIN, BIL-TAIL, MIN, separation, Goldbach.  Those appear only
  as explicit hypothesis definitions, never asserted.  No
  sorry/admit/native_decide/axiom.
-/

namespace DyasDirective06

/-! ## Mission B: the cancellation-preserving object D = P - E -/

/-- Exact decomposition bundle (directive06.md Mission B,
directive04/bilinear-main-structure §2): `Smain = -(P - E)`,
`D = P - E = R - T1`, transfer relations `E = P - R` manufactured
by the P/E split.  All quantities abstract rationals at fixed N. -/
def CancellationForm (Smain P E R T1 : Rat) : Prop :=
  Smain = -(P - E) ∧ P - E = R - T1 ∧ E = P - R

/-- D := P - E equals -S_main exactly. -/
theorem D_eq_neg_Smain {Smain P E R T1 : Rat}
    (h : CancellationForm Smain P E R T1) : P - E = -Smain := by
  obtain ⟨h1, -, -⟩ := h; grind

/-- D = R - T1: the t=r part minus the t=1 part, no manufactured
masses. -/
theorem D_eq_R_sub_T1 {Smain P E R T1 : Rat}
    (h : CancellationForm Smain P E R T1) : P - E = R - T1 :=
  h.2.1

/-- The P/E transfer manufactures E from P and R: E = P - R, so
P - E = R identically — the separately growing masses are an
artefact of the split, not of D. -/
theorem transfer_manufactures_E {Smain P E R T1 : Rat}
    (h : CancellationForm Smain P E R T1) : P - E = R - T1 ∧ E = P - R :=
  ⟨h.2.1, h.2.2⟩

/-- Positivity form: P ≥ p0·W and E ≤ e0·W with p0 > e0 and W > 0
imply D ≥ (p0 - e0)·W > 0, i.e. S_main ≤ -(p0-e0)·W (BIL-MAIN
shape).  The bounds P ≥ p0·W, E ≤ e0·W are the OPEN sieve inputs
(PosTheorem.PosBounds); only the implication is proved. -/
theorem bilMain_of_pos_bounds {Smain P E R T1 W p0 e0 : Rat}
    (h : CancellationForm Smain P E R T1) (hW : 0 < W)
    (hP : p0 * W ≤ P) (hE : E ≤ e0 * W) (hpe : e0 < p0) :
    Smain ≤ -(p0 - e0) * W ∧ 0 < (p0 - e0) * W := by
  obtain ⟨h1, -, -⟩ := h
  have hpos : 0 < (p0 - e0) * W := Rat.mul_pos (by grind) hW
  constructor <;> grind

/-- Conversely if D ≥ η·W then P - E ≥ η·W; no separate lower bound
on P alone follows (P, E can both shift by a common mass — the
manufactured-mass freedom).  Finite counterexample to
"D large ⇒ P bounded below by a function of D and W alone" is the
shift invariance below. -/
theorem D_shift_invariant (P E t : Rat) : (P + t) - (E + t) = P - E := by
  grind

/-- Cutoff stability shape (OPEN uniform stability, Mission B):
D(B) o(W)-stable while P, E, R, T1 move Θ(W).  As a hypothesis
definition only: two cutoffs with |D1 - D2| ≤ δ·W. -/
def CutoffStability (D1 D2 W delta : Rat) : Prop :=
  D1 - D2 ≤ delta * W ∧ D2 - D1 ≤ delta * W

/-- If D is cutoff-stable and D1 ≥ η·W then D2 ≥ (η-δ)·W. -/
theorem D2_ge_of_stable {D1 D2 W eta delta : Rat}
    (h : CutoffStability D1 D2 W delta) (h1 : eta * W ≤ D1) :
    (eta - delta) * W ≤ D2 := by
  obtain ⟨h12, -⟩ := h; grind

/-! ## Mission A: principal lemma constants (conditional algebra)

Core Lean has no ln, no Dickman rho, no C2.  The relations
rho(2) = 1 - ln2, rho'(3) = -(1-ln2)/3, c0 = C2·rho(2),
c_E·A1 = 1 are formalised as conditional rational algebra: IF the
abstract constants satisfy the stated relations THEN the
consequences used downstream follow.  The relations themselves are
analytic inputs (Dickman delay equation, Euler-product arithmetic)
and remain text-only / hypothesis. -/

/-- Abstract constant bundle for Mission A. -/
def PrincipalConstants (rho2 rho'3 ln2 C2 cE A1 : Rat) : Prop :=
  rho2 = 1 - ln2 ∧ rho'3 = -(1 - ln2) / 3 ∧ cE * A1 = 1 ∧
    0 < C2 ∧ 0 < ln2 ∧ ln2 < 1

/-- rho(2) = -3·rho'(3) (directive06 Mission B: 0.2025725 =
C2·rho(2), rho(2) = -3 rho'(3)). -/
theorem rho2_eq_neg_three_rho'3 {rho2 rho'3 ln2 C2 cE A1 : Rat}
    (h : PrincipalConstants rho2 rho'3 ln2 C2 cE A1) :
    rho2 = -3 * rho'3 := by
  obtain ⟨h1, h2, -, -, -, -⟩ := h; grind

/-- The AVG-MAIN limit constant c0 = C2·(1-ln2) is positive given
0 < C2 and ln2 < 1 — the sign of the averaged main term. -/
theorem c0_pos {rho2 rho'3 ln2 C2 cE A1 : Rat}
    (h : PrincipalConstants rho2 rho'3 ln2 C2 cE A1) :
    0 < C2 * (1 - ln2) := by
  obtain ⟨-, -, -, hC, -, hln⟩ := h
  exact Rat.mul_pos hC (by grind)

/-- c_E·A1 = 1 cancellation: a main term c_E·(A1·M) equals M
exactly (coprimality factors cancel, Mission A). -/
theorem coprime_cancellation {rho2 rho'3 ln2 C2 cE A1 M : Rat}
    (h : PrincipalConstants rho2 rho'3 ln2 C2 cE A1) :
    cE * (A1 * M) = M := by
  obtain ⟨-, -, h3, -, -, -⟩ := h; grind

/-- Sharp-cutoff coefficient correction (Mission A): the correct
coefficient is -f'(0)/logY, not -(log X)^{-1}·∫f'.  Algebra: for
abstract values with f'(0) ≠ ∫f'·(logY/logX) the two differ;
formalised as: if a ≠ b and L ≠ 0 then -a/L ≠ -b/L. -/
theorem sharp_cutoff_coeff_ne {a b L : Rat} (hL : L ≠ 0) (hab : a ≠ b) :
    -a / L ≠ -b / L := by
  intro hEq; apply hab; grind

/-- US2 (OPEN as literature, Mission A): uniform saddle expansion
of I(b') to D0 + D1/L + D2/L² with remainder O(loglogY/L³),
uniformly in the exclusion set.  Hypothesis definition only —
I, D0, D1, D2 abstract; the bound is an explicit error allowance.
The literal form was later FALSIFIED for structured D1, D2
(Directive 07/10); see Directive10.lean.  Never asserted. -/
def Us2Hypothesis (I D0 D1 D2 L err : Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    I n = D0 n + D1 n / L n + D2 n / (L n) ^ 2 + err n

/-- Principal lemma (DERIVABLE modulo US2, not proved): hypothesis
definition.  C_d(Phi) = -(1-ln2)(Y/logY)∫Phi + error, uniform in d.
Abstract sequences; uniformity is the ∀ d quantifier. -/
def PrincipalLemmaHypothesis (C main err : Nat → Nat → Rat) : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n → ∀ d : Nat,
    C n d = main n d + err n d

/-- AVG-MAIN (DERIVABLE modulo US2 + standard theorems, NOT
proved): mean of S_main/W tends to -c0.  Hypothesis definition in
epsilon form over abstract sequences. -/
def AvgMainHypothesis (mean : Nat → Rat) (c0 : Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    mean n - (-c0) ≤ eps ∧ (-c0) - mean n ≤ eps

/-- Conditional chain shape: US2 + principal-lemma error control
⇒ AVG-MAIN is NOT formalised as analysis; what is formalised is
the abstract implication: if the mean equals -c0 + err n with
err → 0 (epsilon form) then AvgMainHypothesis holds.  The content
(err → 0) is exactly the unexecuted analytic input. -/
theorem avgMain_of_err_tendsto {mean err : Nat → Rat} {c0 : Rat}
    (hmean : ∀ n, mean n = -c0 + err n)
    (herr : ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
      err n ≤ eps ∧ -err n ≤ eps) :
    AvgMainHypothesis mean c0 := by
  intro eps heps
  obtain ⟨N0, hN0⟩ := herr eps heps
  exact ⟨N0, fun n hn => by have := hN0 n hn; rw [hmean n]; grind⟩

/-! ## Mission C: four quantifier levels, finite implications

Finite-window forms.  Y : List Rat is the window of values
Y_N = S_main(N)/W(N) over even N in [X, 2X]; mean and proportion
are finite sums.  AVG/PROP/DENS-1/UNIF as asymptotic statements
remain hypothesis definitions; the finite Markov/Chebyshev
inequalities between them are proved. -/

/-- Finite sum over a list of rationals. -/
def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

theorem sumRat_nonneg {xs : List Rat} (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ sumRat xs := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih =>
    simp only [sumRat]
    have hx : 0 ≤ x := h x (by simp)
    have hxs : 0 ≤ sumRat xs := ih (fun y hy => h y (by simp [hy]))
    grind

/-- Count of entries satisfying a decidable predicate, as Rat. -/
def countRat (p : Rat → Bool) : List Rat → Rat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countRat p xs

theorem countRat_nonneg (p : Rat → Bool) (xs : List Rat) :
    0 ≤ countRat p xs := by
  induction xs with
  | nil => simp [countRat]
  | cons x xs ih =>
    simp only [countRat]
    split <;> grind

theorem countRat_le_length (p : Rat → Bool) (xs : List Rat) :
    countRat p xs ≤ xs.length := by
  induction xs with
  | nil => simp [countRat]
  | cons x xs ih =>
    simp only [countRat, List.length_cons]
    split <;> grind

/-- Markov: threshold · #{x ∈ xs : threshold ≤ x} ≤ Σ max(x,0)-style
bound, in the form used Mission C: if every entry ≤ B (unsigned
bound) and the mean is ≤ -c0/2·… — formalised directly as the
proportion lower bound below.  First the raw Markov inequality
for nonnegative entries. -/
theorem markov_count_mul_le_sum {xs : List Rat} {t : Rat}
    (_ht : 0 < t) (hxs : ∀ x ∈ xs, 0 ≤ x) :
    t * countRat (fun x => decide (t ≤ x)) xs ≤ sumRat xs := by
  induction xs with
  | nil => simp [countRat, sumRat]
  | cons x xs ih =>
    have hx : 0 ≤ x := hxs x (by simp)
    have ih' := ih (fun y hy => hxs y (by simp [hy]))
    simp only [countRat, sumRat]
    by_cases hxt : t ≤ x
    · simp [hxt]; grind
    · simp [hxt]; grind

/-- Lower bound for a window sum given two-sided unsigned bound
-B ≤ x and good = x ≤ -m/2: sum ≥ -B·#{good} - (m/2)·#{bad}. -/
theorem sumRat_lower_of_unsigned {xs : List Rat} {m B : Rat}
    (hB : ∀ x ∈ xs, -B ≤ x) :
    -B * countRat (fun x => decide (x ≤ -m / 2)) xs -
        (m / 2) * (xs.length - countRat (fun x => decide (x ≤ -m / 2)) xs) ≤
      sumRat xs := by
  induction xs with
  | nil => simp only [countRat, sumRat, List.length_nil]; grind
  | cons x xs ih =>
    have hx : -B ≤ x := hB x (by simp)
    have ih' := ih (fun y hy => hB y (by simp [hy]))
    simp only [countRat, sumRat, List.length_cons]
    by_cases hgood : x ≤ -m / 2
    · simp [hgood]; grind
    · simp [hgood]; grind

/-- Mission C proportion bound (finite form): window values Y_i
with mean ≤ -m (m > 0) and unsigned bound |Y_i| ≤ B, B > m/2.
Then (B - m/2)·#{i : Y_i ≤ -m/2} ≥ (m/2)·n: proportion at least
(m/2)/(B - m/2).  With B = O(log²X) (Brun-Titchmarsh unsigned
bound, DERIVABLE in report) this is proportion ≫ (log X)^{-2},
not fixed proportion (Mission C).  The two-sided bound is
essential: one-sided Y_i ≤ B alone gives no proportion. -/
theorem proportion_of_mean_and_unsigned {xs : List Rat} {m B : Rat}
    (_hm : 0 < m) (_hBm : m / 2 < B)
    (hB : ∀ x ∈ xs, -B ≤ x ∧ x ≤ B)
    (hmean : sumRat xs ≤ -m * xs.length) :
    (m / 2) * xs.length ≤
      (B - m / 2) * countRat (fun x => decide (x ≤ -m / 2)) xs := by
  have hlow := sumRat_lower_of_unsigned (m := m) (B := B)
    (fun x hx => (hB x hx).1)
  have hcnt := countRat_le_length (fun x => decide (x ≤ -m / 2)) xs
  have hcnt0 := countRat_nonneg (fun x => decide (x ≤ -m / 2)) xs
  grind

/-- Chebyshev finite form: mean of squares ≤ v implies
#{i : t ≤ |Y_i|} · t² ≤ v·n.  With v = o(1) this is DENS-1;
with v = O(1) only PROP (Mission C).  Stated for squares. -/
theorem chebyshev_count_mul_le {xs : List Rat} {t : Rat}
    (ht : 0 < t) :
    t ^ 2 * countRat (fun x => decide (t ^ 2 ≤ x ^ 2)) xs ≤
      sumRat (xs.map (fun x => x ^ 2)) := by
  have ht2 : 0 < t ^ 2 := by
    have e : t ^ 2 = t * t := by grind
    rw [e]; exact Rat.mul_pos ht ht
  have hsq : ∀ x : Rat, 0 ≤ x ^ 2 := by
    intro x
    by_cases hx : 0 ≤ x
    · have e : x ^ 2 = x * x := by grind
      rw [e]; exact Rat.mul_nonneg hx hx
    · have e : x ^ 2 = (-x) * (-x) := by grind
      rw [e]; exact Rat.mul_nonneg (by grind) (by grind)
  have hcount : countRat (fun x => decide (t ^ 2 ≤ x ^ 2)) xs =
      countRat (fun y => decide (t ^ 2 ≤ y)) (xs.map (fun x => x ^ 2)) := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp only [List.map_cons, countRat]; rw [ih]
  have h := markov_count_mul_le_sum (xs := xs.map (fun x => x ^ 2))
    (t := t ^ 2) ht2
    (by intro y hy; obtain ⟨x, -, rfl⟩ := List.mem_map.mp hy; exact hsq x)
  rw [hcount]; exact h

/-- The four levels as asymptotic hypothesis definitions
(Mission C).  Y n is S_main/W at the n-th even N (abstract);
c0 > 0 the heuristic centre.  None is asserted. -/
def AvgLevel (mean : Nat → Rat) (c0 : Rat) : Prop :=
  AvgMainHypothesis mean c0

/-- PROP: a fixed positive proportion of indices have Y ≤ -c0/2,
eventually in window scale.  Abstract proportion sequence. -/
def PropLevel (prop : Nat → Rat) : Prop :=
  ∃ delta : Rat, 0 < delta ∧ ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    delta ≤ prop n

/-- DENS-1: proportion of exceptions tends to 0. -/
def Dens1Level (excProp : Nat → Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    excProp n ≤ eps

/-- UNIF = BIL-MAIN shape: every large even N, no exceptions.
Equivalent-to-MIN modulo BIL-TAIL (proved implication in
BilinearClosure/MobiusBilinear); here the definition. -/
def UnifLevel (Y : Nat → Rat) : Prop :=
  ∃ eta : Rat, 0 < eta ∧ ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    Y n ≤ -eta

/-- UNIF ⇒ PROP (proportion 1) and UNIF ⇒ DENS-1 (exception
proportion 0): the trivial direction of the level separation.
Formalised on the abstract proportion sequences: if Y is uniform
then the constant proportion sequences 1 and 0 satisfy PROP and
DENS-1. -/
theorem unif_implies_prop_dens1 {Y : Nat → Rat} (_h : UnifLevel Y) :
    PropLevel (fun _ => 1) ∧ Dens1Level (fun _ => 0) :=
  ⟨⟨1, by grind, 0, fun _ _ => by grind⟩,
   fun eps heps => ⟨0, fun _ _ => by grind⟩⟩

/-- AVG does NOT imply UNIF: finite/asymptotic counterexample.
The sequence Y n = -1 for n ≠ 0, Y 0 = 100 has mean → -1 in the
epsilon sense for the running-mean sequence supplied abstractly;
the pointwise statement at n = 0 fails for every eta.  Formalised
as: there is a sequence with Y n ≤ -1 for all n ≥ 1 (so any
averaged statement insensitive to finitely many terms can hold)
yet ¬ ∀ n, Y n ≤ -eta for the specified index 0.  The exceptional
set may contain any specified N (Mission C). -/
theorem exceptional_set_may_contain_any_N (N : Nat) :
    ∃ Y : Nat → Rat, (∀ n : Nat, n ≠ N → Y n = -1) ∧
      ∀ eta : Rat, 0 < eta → ¬ Y N ≤ -eta := by
  refine ⟨fun n => if n = N then 1 else -1, fun n hn => by simp [hn],
    fun eta heta hle => by simp at hle; grind⟩

/-- Second moment cannot prove uniform (Mission C): a window with
one exceptional entry 1 and n-1 entries -1 has mean of squares 1
for every n, yet contains an exception.  Finite form: for the
list (-1 repeated) ++ [1], sum of squares = length. -/
theorem second_moment_window_with_exception (n : Nat) :
    sumRat ((List.replicate n (-1 : Rat) ++ [1]).map (fun x => x ^ 2)) =
      n + 1 := by
  induction n with
  | zero => simp only [List.replicate_zero, List.nil_append, List.map_cons, List.map_nil, sumRat]; grind
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, List.map_cons, sumRat] at ih ⊢; grind

/-! ## Prime-pair correlation identity (finite double counting)

Mission C: Σ_N A_*(N)² = Σ_h R_2^*(h) C_c^*(h) in the frozen
model.  The finite content is double counting over pairs; the
termwise Hardy-Littlewood input R_2(h) is OPEN/circular and is
not formalised as a theorem.  Abstract finite form: for
A : Nat → Rat and a finite index list, Σ_N A N * A N expands as
the diagonal of the pair sum; the identity below is the
reindexing-free core: sum over pairs (i,j) of f i * f j equals
(sum f)². -/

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

/-- Finite Fubini / pair-sum identity: (Σ_{i∈xs} f i)² =
Σ_{i∈xs} Σ_{j∈xs} f i · f j.  This is the double-counting core
of Σ_N A(N)² = Σ_h R_2(h)C(h); identifying the h-sum with
Hardy-Littlewood pair counts is the OPEN analytic step. -/
theorem pair_sum_eq_sq (f : Nat → Rat) (xs : List Nat) :
    (sumRat (xs.map f)) ^ 2 =
      sumRat (xs.map (fun i => sumRat (xs.map (fun j => f i * f j)))) := by
  induction xs with
  | nil => simp only [List.map_nil, sumRat]; grind
  | cons x xs ih =>
    have h3 : sumRat (xs.map (fun i => f i * f x)) =
        sumRat (xs.map f) * f x := by
      have hmul := sumRat_map_mul_left (f x) f xs
      have hcong : xs.map (fun i => f i * f x) =
          xs.map (fun i => f x * f i) := by
        apply List.map_congr_left
        intro i _
        grind
      rw [hcong, hmul]; grind
    have h4 : sumRat (xs.map (fun j => f x * f j)) =
        f x * sumRat (xs.map f) := sumRat_map_mul_left (f x) f xs
    simp only [List.map_cons, sumRat]
    rw [sumRat_map_add, h3, h4, ← ih]
    grind

/-- MAJ-C (OPEN, Mission C): major-arc lemma, c_* prime-like in
APs to polylog modulus with local factor gamma_l = -1/(l-1).
Hypothesis definition only; the local-factor value is rational
algebra: gamma_l · (l-1) = -1 for l ≠ 1. -/
theorem gamma_local_factor {l : Rat} (hl : l ≠ 1) :
    (-1 / (l - 1)) * (l - 1) = -1 := by
  have h : l - 1 ≠ 0 := by grind
  grind

/-- VAR-MAIN (OPEN): variance o(1).  Hypothesis definition. -/
def VarMainHypothesis (var : Nat → Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n → var n ≤ eps

/-- VAR-MAIN + AVG centre ⇒ DENS-1 shape, abstract implication:
if exception proportion · t² ≤ var n (Chebyshev, finite form
above) and var → 0 then exception proportion → 0. -/
theorem dens1_of_varMain {var excProp : Nat → Rat} {t : Rat}
    (ht : 0 < t) (hcheb : ∀ n, excProp n * t ^ 2 ≤ var n)
    (hvar : VarMainHypothesis var) : Dens1Level excProp := by
  intro eps heps
  have ht2 : 0 < t ^ 2 := by
    have e : t ^ 2 = t * t := by grind
    rw [e]; exact Rat.mul_pos ht ht
  obtain ⟨N0, hN0⟩ := hvar (eps * t ^ 2) (Rat.mul_pos heps ht2)
  refine ⟨N0, fun n hn => ?_⟩
  have h1 := hcheb n
  have h2 := hN0 n hn
  by_cases hcon : excProp n ≤ eps
  · exact hcon
  · have hlt : eps < excProp n := by grind
    have h3 : eps * t ^ 2 < excProp n * t ^ 2 :=
      Rat.mul_lt_mul_of_pos_right hlt ht2
    grind

end DyasDirective06
