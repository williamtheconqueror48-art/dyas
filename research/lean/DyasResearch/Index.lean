import DyasResearch.RoughComplement
import DyasResearch.AlphaIdentity
import DyasResearch.LiouvilleLimit
import DyasResearch.MinimumTheorem
import DyasResearch.ToyOperator
import DyasResearch.RouteFragments
import DyasResearch.ObjectiveAttempt
import DyasResearch.FourthMoment
import DyasResearch.FourthMomentExhausted
import DyasResearch.ParityDuality
import DyasResearch.Statements
import DyasResearch.MobiusBilinear

/-
  Index.lean — headline declaration index for the DYAS research
  archive.  The human-readable report -> declaration mapping is
  ../INDEX.md; every #check below is kernel-verified to exist at
  build time, so the index cannot silently rot.  Goldbach, MIN
  and separation are NOT proved; open estimates appear only as
  explicit hypotheses (Statements.lean, MobiusBilinear.lean).
-/

-- rough-complement.md / separation-*.md
#check @DyasRough.rough_eq_goldbach_add_semiprime
#check @DyasAlpha.rough_eq_goldbach_add_semiprime_add_triple
#check @DyasAlpha.weighted_rough_sum_decomp
#check @DyasAlpha.chen_weighted_eq
#check @DyasAlpha.two_mul_goldbach_eq_rough_sub_liouville
-- liouville-limit*.md / separation-liouville-bl1.md
#check @DyasLiouville.Lscript_eq_S_sub_G
#check @DyasLiouville.two_mul_G_eq_R_sub_Lscript
#check @DyasLiouville.conditional_bound
#check @DyasLiouville.goldbach_of_BL1
#check @DyasLiouville.tendsto_G_div_W
#check @DyasLiouville.eventually_G_ge_of_tendsto
#check @DyasStatements.LiouvilleLimitStatement
#check @DyasStatements.min_of_liouville_limit
#check @DyasStatements.BL1Statement
#check @DyasStatements.bl1_implies_quantitative
-- minimum-theorem.md / objective-attempt.md
#check @DyasMinimum.min_implies_G_ge
#check @DyasMinimum.min_implies_eta_gt_one
#check @DyasMinimum.eta_gt_one_implies_min
#check @DyasMinimum.frontier_implies_min
#check @DyasMinimum.mean_add_deviation_implies_pointwise
#check @DyasStatements.MinStatement
#check @DyasStatements.SeparationStatement
#check @DyasStatements.separation_iff_min
#check @DyasStatements.min_implies_quantitative
-- operator-approach.md
#check @DyasToy.cauchy_schwarz
#check @DyasToy.B_sq_le
#check @DyasToy.oddProj_self_adjoint
#check @DyasToy.quadForm_decomp
#check @DyasToy.diagonal_sub_quadForm
#check @DyasStatements.OperatorNormHypothesis
#check @DyasStatements.HypothesisS
#check @DyasStatements.quantitative_of_operator_bound
-- alternatives.md / routes/01-07
#check @DyasRoutes.profile_blind
#check @DyasRoutes.parity_indistinguishable
#check @DyasRoutes.exceptional_bound
#check @DyasRoutes.f3_goldbach_deg2
#check @DyasStatements.SieveParityEstimate
#check @DyasStatements.MinorArcEstimate
#check @DyasStatements.TransferenceEstimate
#check @DyasStatements.FunctionFieldBridge
#check @DyasStatements.ModelStatement
#check @DyasStatements.VerifiedToBound
#check @DyasStatements.verified_to_bound_not_universal
#check @DyasStatements.HybridEstimate
#check @DyasStatements.min_of_route_estimate
-- objective-*.md (spectral / variation / novel / impossibility)
#check @DyasObjective.LFull_eq
#check @DyasObjective.ROrd_sub_LFull
#check @DyasObjective.LFull_eq_Lscript_add_LUpper
#check @DyasObjective.window_Lscript_eq
#check @DyasStatements.SpectralEstimate
#check @DyasStatements.VariationEstimate
#check @DyasStatements.NovelWeightEstimate
#check @DyasStatements.method_class_cannot_prove
-- fourth-moment*.md
#check @DyasFourthMoment.markov4_gt
#check @DyasFourthMoment.window_all_le_of_mu4plus_lt
#check @DyasFourthMomentExhausted.quadProdSum_eq_pow4
#check @DyasFourthMomentExhausted.analytic_hypothesis_implies_min
#check @DyasFourthMomentExhausted.analytic_hypothesis_implies_quantitative_goldbach
#check @DyasFourthMomentExhausted.min_does_not_imply_mu4Bound
#check @DyasStatements.FourthMomentEstimate
-- parity-duality*.md / mobius-bilinear (interface)
#check @DyasParityDuality.scriptLM_eq_dualTriple_of_expansions
#check @DyasParityDuality.gcd_decomp
#check @DyasParityDuality.sign_collapse
#check @DyasParityDuality.dual_error_implies_G_pos
#check @DyasStatements.DualErrorEstimate
#check @DyasMobiusBilinear.bilinearSum
#check @DyasMobiusBilinear.mobiusBilinear
#check @DyasMobiusBilinear.MobiusBilinearEstimate
#check @DyasMobiusBilinear.min_of_mobius_bilinear
#check @DyasMobiusBilinear.quantitative_of_mobius_bilinear
-- mobius-bilinear.md §9 exact interface (generic interface above
-- does not encode alpha / a=1 / dyadic blocks)
#check @DyasMobiusBilinearExact.alphaCoeff
#check @DyasMobiusBilinearExact.bilinearBlock
#check @DyasMobiusBilinearExact.bilinearBlockA
#check @DyasMobiusBilinearExact.BlockDecomposition
#check @DyasMobiusBilinearExact.BilinearMainBound
#check @DyasMobiusBilinearExact.BilinearTailEstimate
#check @DyasMobiusBilinearExact.BilinearTailBound
#check @DyasMobiusBilinearExact.min_of_bilinear_main_tail
#check @DyasMobiusBilinearExact.quantitative_of_bilinear
#check @DyasMobiusBilinearExact.absRat_sum_le
-- averaged vs pointwise
#check @DyasStatements.averaged_not_pointwise
#check @DyasStatements.min_of_main_add_error
