import DyasResearch.ParityDuality
import DyasResearch.Statements

/-
  MobiusBilinear.lean — DYAS research archive: interface module
  for the Möbius-bilinear report (../mobius-bilinear.md, being
  written in parallel with this archive).  NOTE: the generic
  interface in the first half of this file (bilinearSum /
  MobiusBilinearEstimate as one-sided ErrorEstimate) does NOT
  encode alpha_{a,d1}^{(b')}, the a=1 reduction, or dyadic
  blocks; the exact §9 interface (namespace
  DyasMobiusBilinearExact, second half) supersedes it for the
  report's (BIL) estimate.

  After dualising L(N) and collapsing the common smooth part
  d₁ = gcd(d, b) (sign collapse: μ(b)μ(d) = μ(b')μ(d₂)), the
  remaining object is a bilinear form in Möbius-weighted
  sequences.  This module defines that bilinear sum, states the
  missing estimate as an explicit hypothesis
  (`MobiusBilinearEstimate`, OPEN — never asserted), and proves
  the conditional implication estimate + main term => MIN =>
  quantitative Goldbach.  No estimate is proved here; Goldbach
  and MIN are NOT proved.
-/

namespace DyasMobiusBilinear

open DyasStatements

/-- Finite bilinear sum over index lists, rational weights:
`Σ_{b ∈ B} Σ_{d ∈ D} α b · β d · K b d`.  In the dualised
L(N) the weights carry μ(b'), μ(d₂) after the gcd collapse and
K carries the congruence / prime-complement condition. -/
def bilinearSum (B D : List Nat) (α β : Nat → Rat)
    (K : Nat → Nat → Rat) : Rat :=
  (B.map (fun b => (D.map (fun d => α b * β d * K b d)).foldr (· + ·) 0)).foldr (· + ·) 0

/-- The Möbius-weighted instance: α = μ (computable μ from
ParityDuality.lean, cast to Rat), β = μ, kernel K abstract. -/
def mobiusBilinear (B D : List Nat) (K : Nat → Nat → Rat) : Rat :=
  bilinearSum B D
    (fun b => (DyasParityDuality.mu b : Rat))
    (fun d => (DyasParityDuality.mu d : Rat)) K

/-- Row additivity (finite, exact). -/
theorem row_add (D : List Nat) (x x' : Rat) (β : Nat → Rat)
    (K : Nat → Rat) :
    (D.map (fun d => (x + x') * β d * K d)).foldr (· + ·) 0
      = (D.map (fun d => x * β d * K d)).foldr (· + ·) 0
        + (D.map (fun d => x' * β d * K d)).foldr (· + ·) 0 := by
  induction D with
  | nil => simp; grind
  | cons d D ih =>
      simp only [List.map_cons, List.foldr_cons]
      rw [ih]
      grind

/-- Bilinearity in the left weight (finite, exact). -/
theorem bilinearSum_add_left (B D : List Nat)
    (α α' β : Nat → Rat) (K : Nat → Nat → Rat) :
    bilinearSum B D (fun b => α b + α' b) β K
      = bilinearSum B D α β K + bilinearSum B D α' β K := by
  induction B with
  | nil => simp [bilinearSum]; grind
  | cons b B ih =>
      simp only [bilinearSum, List.map_cons, List.foldr_cons] at *
      rw [row_add D (α b) (α' b) β (fun d => K b d), ih]
      grind

/-- The gcd sign collapse, re-exported from ParityDuality.lean:
the common smooth part's sign disappears from μ(b)μ(d). -/
theorem gcd_sign_collapse {mu' : Nat → Int}
    (hmul : ∀ x y, Nat.Coprime x y → mu' (x * y) = mu' x * mu' y)
    {d1 d2 bp : Nat}
    (h1 : Nat.Coprime d1 bp) (h2 : Nat.Coprime d1 d2)
    (hsq : mu' d1 * mu' d1 = 1) :
    mu' (d1 * bp) * mu' (d1 * d2) = mu' bp * mu' d2 :=
  DyasParityDuality.sign_collapse hmul h1 h2 hsq

/-- THE MISSING ESTIMATE (OPEN, explicit hypothesis only):
the Möbius-bilinear error sequence E(N) — the collapsed dual
sum minus its main term — is one-sidedly ≤ K·W(N) eventually.
This is the analytic content the mobius-bilinear report must
supply; nothing in this library asserts it. -/
def MobiusBilinearEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Conditional implication: main term + Möbius-bilinear
estimate => MIN. -/
theorem min_of_mobius_bilinear {L main E W : Nat → Rat} {K c : Rat}
    (hc : 0 < c) (hL : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W K)
    (hE : MobiusBilinearEstimate E W (K - c)) :
    MinStatement L W :=
  min_of_main_add_error hc hL hmain hE

/-- Conditional implication, full chain: identities + main term
+ Möbius-bilinear estimate => quantitative Goldbach. -/
theorem quantitative_of_mobius_bilinear
    {L R G S main E W : Nat → Rat} {K c : Rat}
    (hc : 0 < c) (hId : Identities L R G S W)
    (hL : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W K)
    (hE : MobiusBilinearEstimate E W (K - c)) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_mobius_bilinear hc hL hmain hE)

#print axioms bilinearSum_add_left
#print axioms gcd_sign_collapse
#print axioms min_of_mobius_bilinear
#print axioms quantitative_of_mobius_bilinear

end DyasMobiusBilinear

/-! ## Exact interface (mobius-bilinear.md §9): alpha coefficient,
    a=1 dyadic blocks, (BIL-MAIN)/(BIL-TAIL) hypotheses.
    Analytic inputs are explicit hypotheses, never asserted.
    Archive obligations (report §9): dyadic-sum = a=1 dual sum
    and a=1 dual sum = scriptL - prime-square correction are
    finite reindexing/grouping lemmas NOT yet proved in general
    here (BlockDecomposition is the hypothesis interface);
    BilinearTailBound is derived from BilinearTailEstimate only
    with an explicit block-count hypothesis. -/


namespace DyasMobiusBilinearExact
open DyasParityDuality DyasStatements

/-- Exact arithmetic coefficient α_{a,d₁}^{(b')} (§1.1):
d₁ z-smooth squarefree unsigned, (d₁,b')=1, coverage
P_z(a) ⊆ P(d₁b'), interval. Prime condition kept separate. -/
def alphaCoeff (N z a d1 bp : Nat) : Int :=
  if 1 ≤ a ∧ 1 ≤ d1 ∧ 1 ≤ bp ∧ smoothB z d1 = true ∧
      (primeFactors d1).Nodup ∧ Nat.gcd d1 bp = 1 ∧
      (primeFactors a).all
        (fun l => decide (z < l ∨ l ∣ d1 * bp)) = true ∧
      N / 2 ≤ a * a * (d1 * bp) ∧ a * a * (d1 * bp) ≤ N - 2
  then 1 else 0

/-- Dyadic block S(B), a = 1 (§1.2). B < b' ≤ 2B.
Summation ranges generous finite bounds, as in dualSummed. -/
def bilinearBlock (N z B : Nat) : Int :=
  ((List.range (N + 1)).map (fun bp =>
    if B < bp ∧ bp ≤ 2 * B then
      mu bp * ((List.range (N + 1)).map (fun d1 =>
        alphaCoeff N z 1 d1 bp *
          ind (isPrimeB (N - d1 * bp)))).sum
    else 0)).sum

/-- Full a-retained block, for comparison only (§1.2 warning:
do not bound this absolutely per block). -/
def bilinearBlockA (N z B : Nat) : Int :=
  ((List.range (N + 1)).map (fun bp =>
    if B < bp ∧ bp ≤ 2 * B then
      mu bp * ((List.range (N + 1)).map (fun a =>
        ((List.range (N + 1)).map (fun d1 =>
          alphaCoeff N z a d1 bp *
            ind (isPrimeB (N - a * a * (d1 * bp))))).sum)).sum
    else 0)).sum

/-- Archive lemma (finite, exact): sum of dyadic blocks
B = 2^j, j ≤ J, plus b' = 1 term, equals the a = 1 dual sum;
and a = 1 dual sum = scriptL N z - primeSquareCorrection,
|correction| ≤ sqrt N. General proof: §1.2 grouping by m;
finite checks at N = 30, 50, 100 as in ParityDuality.lean.
Statement shape only here; proof is archive work. -/
def BlockDecomposition
    (L main tail errSq _W : Nat → Rat) : Prop :=
  ∀ N : Nat, L N = main N + tail N + errSq N

/-- (BIL-MAIN) OPEN hypothesis: main range one-sided bound.
main N := S_{≤√N} cast to Rat, supplied by caller via
BlockDecomposition; never asserted in the library. -/
def BilinearMainBound (main W : Nat → Rat) (eta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    main N ≤ -eta * W N

/-- (BIL-TAIL) OPEN hypothesis, per dyadic block form.
block N j := bilinearBlock N (cubeRoot N) (2^j) cast to Rat;
logN abstract positive rational sequence (core Lean: no
reals). Condition B > √N written B * B > N. -/
def BilinearTailEstimate
    (block : Nat → Nat → Rat) (W logN : Nat → Rat)
    (delta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    ∀ j : Nat, N < (2 ^ j) * (2 ^ j) → 2 ^ j ≤ N →
      absRat (block N j) ≤ delta * W N / logN N

/-- Tail-sum form actually consumed by the implication.
Deriving this from BilinearTailEstimate needs the block
count ≤ logN/(2 ln 2) + 1 as an analytic input hypothesis
(hcount) plus finite triangle inequality (archive lemma);
do not hide hcount inside the estimate. -/
def BilinearTailBound (tail W : Nat → Rat) (tau : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    absRat (tail N) ≤ tau * W N

/-- Conditional implication: decomposition + main bound +
tail bound + prime-square error bound => MIN.
Constants: eta > tau + eps. E.g. eta = 10/100,
tau = 5/100 (from delta = 5/100 per block, §2),
eps = 1/100 eventually since errSq = O(√N) = o(W):
that last fact is an analytic input (herr), not proved
by the finite algebra. -/
theorem min_of_bilinear_main_tail
    {L main tail errSq W : Nat → Rat} {eta tau eps : Rat}
    (hdecomp : BlockDecomposition L main tail errSq W)
    (hmain : BilinearMainBound main W eta)
    (htail : BilinearTailBound tail W tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (_hW : ∀ N : Nat, 0 < W N)
    (hconst : tau + eps < eta) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := htail
  obtain ⟨N3, h3⟩ := herr
  refine ⟨eta - tau - eps, by grind, max (max N1 N2) N3,
    fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (by omega) hN) hev
  have hb := h2 N (Nat.le_trans (by omega) hN) hev
  have hc := h3 N (Nat.le_trans (by omega) hN) hev
  have hb' : tail N ≤ tau * W N := by
    unfold absRat at hb; split at hb <;> grind
  have hc' : errSq N ≤ eps * W N := by
    unfold absRat at hc; split at hc <;> grind
  rw [hdecomp N]
  grind

/-- Full chain to quantitative Goldbach, via existing
Statements.min_implies_quantitative. G ≥ cW, c > 0. -/
theorem quantitative_of_bilinear
    {L R G S main tail errSq W : Nat → Rat}
    {eta tau eps : Rat}
    (hId : Identities L R G S W)
    (hdecomp : BlockDecomposition L main tail errSq W)
    (hmain : BilinearMainBound main W eta)
    (htail : BilinearTailBound tail W tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (_hW : ∀ N : Nat, 0 < W N)
    (hconst : tau + eps < eta) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_bilinear_main_tail hdecomp hmain htail herr _hW hconst)

/-- Finite triangle inequality for absRat over a list
(archive lemma for obligation (3): tail bound from per-block
estimate + explicit block-count hypothesis). -/
theorem absRat_sum_le (xs : List Rat) :
    absRat (xs.foldr (· + ·) 0)
      ≤ (xs.map absRat).foldr (· + ·) 0 := by
  induction xs with
  | nil => simp [absRat]
  | cons x xs ih =>
      simp only [List.map_cons, List.foldr_cons]
      have hadd : absRat (x + xs.foldr (· + ·) 0)
          ≤ absRat x + absRat (xs.foldr (· + ·) 0) := by
        unfold absRat
        split <;> split <;> split <;> grind
      grind

#print axioms min_of_bilinear_main_tail
#print axioms quantitative_of_bilinear
#print axioms absRat_sum_le

end DyasMobiusBilinearExact