import DyasResearch.BilinearClosure
import DyasResearch.Statements

/-
  PosTheorem.lean — Directive 05 interface.

  Established here: only finite/conditional algebra for the POS
  decomposition S_main = -P + E.  The analytic bounds
  P >= p0 W and E <= e0 W are explicit OPEN hypotheses, never
  asserted.  MIN / Goldbach are NOT proved.
-/

namespace DyasPosTheorem

open DyasStatements

/-- Truncated divisor-Möbius sum M_s(T) = sum_{u|s, u<=T} mu(u),
using the computable mu from ParityDuality.  The u=0 term is
mu(0)=0; for s>=1 it is also excluded by divisibility. -/
def truncatedMobiusSum (s T : Nat) : Int :=
  ((List.range (T + 1)).map (fun u =>
    if u ∣ s then DyasParityDuality.mu u else 0)).sum

/-- Finite checks of the M_s values used in the POS audit:
s_T=1 gives 1; a single prime divisor at the cutoff gives 0;
s=15, T=5 gives -1 (1-1-1+0... over u=1,3,5). -/
theorem truncatedMobiusSum_checks :
    truncatedMobiusSum 1 5 = 1 ∧
    truncatedMobiusSum 3 5 = 0 ∧
    truncatedMobiusSum 15 5 = -1 ∧
    truncatedMobiusSum 15 3 = 0 := by
  decide

/-- POS bounds (OPEN analytic input): P >= p0 W and E <= e0 W
uniformly for large even N. -/
def PosBounds (P E W : Nat → Rat) (p0 e0 : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    p0 * W N ≤ P N ∧ E N ≤ e0 * W N

/-- Conditional: exact decomposition main = -P + E plus POS
bounds with e0 < p0 gives BIL-MAIN shape main <= -(p0-e0) W. -/
theorem bilmain_of_pos {main P E W : Nat → Rat} {p0 e0 : Rat}
    (hdecomp : ∀ N, main N = -P N + E N)
    (hpos : PosBounds P E W p0 e0)
    (_hW : ∀ N, 0 < W N) :
    ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      main N ≤ -(p0 - e0) * W N := by
  obtain ⟨N0, h⟩ := hpos
  refine ⟨N0, fun N hN hev => ?_⟩
  obtain ⟨hP, hE⟩ := h N hN hev
  rw [hdecomp N]
  grind

/-- Conditional full chain: POS + tail + square error => MIN,
provided e0 + tau + eps < p0.  All analytic bounds are
hypotheses; nothing analytic is asserted. -/
theorem min_of_pos_tail_square
    {L main tail errSq P E W : Nat → Rat}
    {p0 e0 tau eps : Rat}
    (hdecompL : ∀ N, L N = main N + tail N + errSq N)
    (hdecomp : ∀ N, main N = -P N + E N)
    (hpos : PosBounds P E W p0 e0)
    (htail : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      tail N ≤ tau * W N)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      errSq N ≤ eps * W N)
    (_hW : ∀ N, 0 < W N)
    (hconst : e0 + tau + eps < p0) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hpos
  obtain ⟨N2, h2⟩ := htail
  obtain ⟨N3, h3⟩ := herr
  refine ⟨p0 - e0 - tau - eps, by grind,
    max (max N1 N2) N3, fun N hN hev => ?_⟩
  obtain ⟨hP, hE⟩ := h1 N (Nat.le_trans (by omega) hN) hev
  have hb := h2 N (Nat.le_trans (by omega) hN) hev
  have hc := h3 N (Nat.le_trans (by omega) hN) hev
  rw [hdecompL N, hdecomp N]
  grind

#print axioms truncatedMobiusSum_checks
#print axioms bilmain_of_pos
#print axioms min_of_pos_tail_square

end DyasPosTheorem
