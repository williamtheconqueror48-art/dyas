import DyasResearch.Index

/-
  Audit.lean — axiom audit for headline theorems of every module.
  Expected: only the standard axioms propext, Classical.choice,
  Quot.sound (or subsets / none).  No sorryAx anywhere.
-/

#print axioms DyasRough.rough_eq_goldbach_add_semiprime
#print axioms DyasAlpha.rough_eq_goldbach_add_semiprime_add_triple
#print axioms DyasAlpha.two_mul_goldbach_eq_rough_sub_liouville
#print axioms DyasLiouville.Lscript_eq_S_sub_G
#print axioms DyasLiouville.goldbach_of_BL1
#print axioms DyasLiouville.eventually_G_ge_of_tendsto
#print axioms DyasMinimum.min_implies_G_ge
#print axioms DyasMinimum.frontier_implies_min
#print axioms DyasToy.quadForm_decomp
#print axioms DyasToy.diagonal_sub_quadForm
#print axioms DyasToy.B_sq_le
#print axioms DyasRoutes.parity_indistinguishable
#print axioms DyasRoutes.f3_goldbach_deg2
#print axioms DyasObjective.LFull_eq
#print axioms DyasObjective.LFull_eq_Lscript_add_LUpper
#print axioms DyasFourthMoment.window_all_le_of_mu4plus_lt
#print axioms DyasFourthMomentExhausted.analytic_hypothesis_implies_min
#print axioms DyasFourthMomentExhausted.analytic_hypothesis_implies_quantitative_goldbach
#print axioms DyasParityDuality.scriptLM_eq_dualTriple_of_expansions
#print axioms DyasParityDuality.sign_collapse
#print axioms DyasParityDuality.dual_error_implies_G_pos
#print axioms DyasStatements.min_of_main_add_error
#print axioms DyasStatements.min_of_liouville_limit
#print axioms DyasStatements.bl1_implies_quantitative
#print axioms DyasStatements.quantitative_of_operator_bound
#print axioms DyasMobiusBilinear.min_of_mobius_bilinear
#print axioms DyasMobiusBilinear.quantitative_of_mobius_bilinear
#print axioms DyasMobiusBilinearExact.min_of_bilinear_main_tail
#print axioms DyasMobiusBilinearExact.quantitative_of_bilinear
#print axioms DyasMobiusBilinearExact.absRat_sum_le
