/-
  DYAS minimum theorem — abstract conditional implications.
  Core Lean 4.36, no Mathlib.  Hypotheses are OPEN analytic inputs;
  nothing here asserts them.  Target (MIN): exists c > 0, N0 such that
  for all large even N, Lscript(N) <= -c * W(N), i.e. G(N) - S(N) >= c*W(N).
  This file kernel-checks only the elementary implications used in
  ../minimum-theorem.md.
-/

namespace DyasMinimum

/-- MIN at one N implies G - S >= cW and hence G >= cW (quantitative
Goldbach at that N), given L = S - G and S >= 0. -/
theorem min_implies_G_ge {Gv Sv Lv c W : Rat}
    (hL : Lv = Sv - Gv) (hS : 0 <= Sv) (hmin : Lv <= -c * W) :
    c * W <= Gv - Sv ∧ c * W <= Gv := by
  constructor <;> grind

/-- MIN is BL1(ii) with eta > 1: if L <= -cW and 0 <= R <= K*W, then
for any d > 0 with d * K <= c (e.g. d = c/K), L <= (1 - (1+d)) * R,
i.e. eta = 1 + d > 1. -/
theorem min_implies_eta_gt_one {Lv Rv c d K W : Rat}
    (hd : 0 < d) (hW : 0 < W) (_hR0 : 0 <= Rv) (hR : Rv <= K * W)
    (hdc : d * K <= c) (hmin : Lv <= -c * W) :
    Lv <= (1 - (1 + d)) * Rv ∧ 1 < 1 + d := by
  have h1 : d * Rv <= c * W := by
    have h2 : d * Rv <= d * (K * W) := by
      have h3 : 0 <= d * (K * W - Rv) :=
        Rat.mul_nonneg (by grind) (by grind)
      grind
    have h4 : d * (K * W) <= c * W := by
      have h5 : 0 <= (c - d * K) * W :=
        Rat.mul_nonneg (by grind) (by grind)
      grind
    grind
  constructor <;> grind

/-- Converse: BL1(ii) with eta > 1 plus R >= c'W gives MIN with
constant (eta - 1) * c'.  (eta <= 1 gives only quantitative Goldbach,
via conditional_bound in LiouvilleLimit.lean.) -/
theorem eta_gt_one_implies_min {Lv Rv eta c' W : Rat}
    (heta : 1 < eta) (hR : c' * W <= Rv)
    (hL : Lv <= (1 - eta) * Rv) :
    Lv <= -((eta - 1) * c') * W := by
  have h1 : (eta - 1) * (c' * W) <= (eta - 1) * Rv := by
    have h2 : 0 <= (eta - 1) * (Rv - c' * W) :=
      Rat.mul_nonneg (by grind) (by grind)
    grind
  grind

/-- Frontier form: R >= A*W and S <= B*W with A - 2B >= c > 0 imply
G - S >= c*W, given G = R - S.  The frontier B = A/2 is exact. -/
theorem frontier_implies_min {Gv Rv Sv A B c W : Rat}
    (hW : 0 < W) (hG : Gv = Rv - Sv)
    (hR : A * W <= Rv) (hS : Sv <= B * W) (hAB : c <= A - 2 * B) :
    c * W <= Gv - Sv := by
  have h1 : (A - 2 * B) * W <= Rv - 2 * Sv := by
    have h2 : 0 <= (Rv - A * W) + 2 * (B * W - Sv) := by grind
    grind
  have h3 : c * W <= (A - 2 * B) * W := by
    have h4 : 0 <= (A - 2 * B - c) * W :=
      Rat.mul_nonneg (by grind) (by grind)
    grind
  grind

/-- Averaging-to-pointwise transfer, abstract form: a window mean
<= -m plus sup deviation <= m - c gives the pointwise bound <= -c.
The deviation hypothesis is the entire content; it is OPEN. -/
theorem mean_add_deviation_implies_pointwise {f mean dev m c : Rat}
    (hdev : f <= mean + dev) (hmean : mean <= -m) (hgap : dev <= m - c) :
    f <= -c := by grind

#print axioms min_implies_G_ge
#print axioms min_implies_eta_gt_one
#print axioms eta_gt_one_implies_min
#print axioms frontier_implies_min
#print axioms mean_add_deviation_implies_pointwise

end DyasMinimum
