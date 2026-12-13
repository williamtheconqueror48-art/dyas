# DYAS research archive — index

Report → Lean module/declarations. Status labels are the reports' own;
open analytic estimates are explicit hypotheses in Lean, never asserted.
Goldbach, MIN and separation are NOT proved. Headline names are
kernel-checked in `DyasResearch/Index.lean` (`#check`) and axiom-audited
in `DyasResearch/Audit.lean`.

| Report | Lean module(s) | Declarations | Status |
|---|---|---|---|
| `research/rough-complement.md` | `RoughComplement` | `DyasRough.rough_eq_goldbach_add_semiprime`, `DyasRough.rough_prime_or_semiprime` | identity R=G+S PROVED; separation OPEN |
| `research/separation-attempt.md` | `Statements + RoughComplement` | `DyasStatements.SeparationStatement`, `DyasStatements.separation_iff_min` | separation OPEN; equivalence to MIN PROVED given identities |
| `research/separation-lower-upper.md` | `Statements` | `DyasStatements.ErrorEstimate`, `DyasStatements.min_of_main_add_error`, `DyasMinimum.frontier_implies_min` | lower/upper bounds OPEN; frontier implication PROVED |
| `research/separation-alpha-conditional.md` | `AlphaIdentity + Statements` | `DyasAlpha.rough_eq_goldbach_add_semiprime_add_triple`, `DyasAlpha.weighted_rough_sum_decomp`, `DyasAlpha.chen_weighted_eq`, `DyasStatements.AlphaEstimate` | α=1/4 identity PROVED; α estimate OPEN/CONDITIONAL |
| `research/separation-averaged-compute.md` | `Statements` | `DyasStatements.averaged_not_pointwise` | averaged PROVED in report; averaged≠pointwise PROVED finite counterexample; compute VERIFIED-TO-BOUND in report |
| `research/separation-liouville-bl1.md` | `LiouvilleLimit + AlphaIdentity + Statements` | `DyasLiouville.goldbach_of_BL1`, `DyasLiouville.conditional_bound`, `DyasAlpha.two_mul_goldbach_eq_rough_sub_liouville`, `DyasStatements.BL1Statement`, `DyasStatements.bl1_implies_quantitative` | BL1 OPEN; BL1⇒quantitative Goldbach PROVED |
| `research/operator-approach.md` | `ToyOperator + Statements` | `DyasToy.quadForm_decomp`, `DyasToy.diagonal_sub_quadForm`, `DyasToy.B_sq_le`, `DyasToy.cauchy_schwarz`, `DyasStatements.OperatorNormHypothesis`, `DyasStatements.HypothesisS`, `DyasStatements.quantitative_of_operator_bound` | toy linear algebra PROVED; norm bound OPEN/CIRCULAR per report |
| `research/alternatives.md` | `RouteFragments + Statements` | `DyasStatements.min_of_route_estimate`, `DyasRoutes.parity_indistinguishable` | synthesis; each route estimate OPEN |
| `research/routes/01-sieve-parity.md` | `RouteFragments + Statements` | `DyasRoutes.profile_blind`, `DyasRoutes.parity_witness`, `DyasStatements.SieveParityEstimate` | parity blindness PROVED finite; estimate OPEN |
| `research/routes/02-circle-minor-arcs.md` | `Statements` | `DyasStatements.MinorArcEstimate`, `DyasStatements.min_of_main_add_error` | minor-arc estimate OPEN |
| `research/routes/03-transference.md` | `Statements` | `DyasStatements.TransferenceEstimate` | transference at pointwise strength OPEN |
| `research/routes/04-function-field.md` | `RouteFragments + Statements` | `DyasRoutes.f3_goldbach_deg2`, `DyasRoutes.f3_counts`, `DyasStatements.FunctionFieldBridge`, `DyasStatements.int_of_function_field` | F₃ finite analogue PROVED by decide; transfer bridge OPEN |
| `research/routes/05-probabilistic.md` | `Statements` | `DyasStatements.ModelStatement`, `DyasStatements.no_transfer_without_bridge` | model≠primes; bridge explicit hypothesis |
| `research/routes/06-computational.md` | `Statements` | `DyasStatements.VerifiedToBound`, `DyasStatements.verified_to_bound_not_universal` | finite verification does not imply universal PROVED |
| `research/routes/07-hybrids.md` | `Statements` | `DyasStatements.HybridEstimate`, `DyasStatements.min_of_main_add_error` | hybrid estimate OPEN |
| `research/liouville-limit.md` | `LiouvilleLimit + Statements` | `DyasLiouville.Lscript_eq_S_sub_G`, `DyasLiouville.two_mul_G_eq_R_sub_Lscript`, `DyasStatements.LiouvilleLimitStatement`, `DyasStatements.min_of_liouville_limit` | identities PROVED; limit OPEN/HEURISTIC; limit⇒MIN PROVED |
| `research/liouville-limit-heuristic-averaged.md` | `LiouvilleLimit + Statements` | `DyasLiouville.tendsto_G_div_W`, `DyasLiouville.eventually_G_ge_of_tendsto`, `DyasStatements.averaged_not_pointwise` | averaged PROVED in report; pointwise limit OPEN |
| `research/liouville-limit-sieve.md` | `Statements` | `DyasStatements.ErrorEstimate`, `DyasStatements.min_of_main_add_error` | sieve estimate OPEN |
| `research/liouville-limit-obstruction-spectral.md` | `Statements` | `DyasStatements.SpectralEstimate` | spectral/obstruction estimate OPEN |
| `research/liouville-limit-transformations.md` | `ObjectiveAttempt + ParityDuality` | `DyasObjective.LFull_eq`, `DyasParityDuality.scriptLM_eq_dualTriple_of_expansions` | exact transformations PROVED; estimates OPEN |
| `research/liouville-limit-compute.md` | `Statements` | `DyasStatements.VerifiedToBound` | compute VERIFIED-TO-BOUND in report; no limit proved |
| `research/liouville-dispersion.md` | `Statements` | `DyasStatements.DispersionEstimate` | dispersion estimate OPEN |
| `research/minimum-theorem.md` | `MinimumTheorem + Statements` | `DyasMinimum.min_implies_G_ge`, `DyasMinimum.min_implies_eta_gt_one`, `DyasMinimum.eta_gt_one_implies_min`, `DyasMinimum.frontier_implies_min`, `DyasStatements.MinStatement` | MIN OPEN; implications PROVED |
| `research/objective-attempt.md` | `ObjectiveAttempt + MinimumTheorem` | `DyasObjective.LFull_eq`, `DyasObjective.LFull_eq_Lscript_add_LUpper`, `DyasObjective.window_Lscript_eq`, `DyasMinimum.mean_add_deviation_implies_pointwise` | exact identities PROVED; MIN OPEN |
| `research/objective-spectral.md` | `Statements` | `DyasStatements.SpectralEstimate`, `DyasStatements.OperatorNormHypothesis` | spectral bound OPEN |
| `research/objective-variation-band.md` | `FourthMoment + Statements` | `DyasFourthMoment.window_all_le_of_mu4plus_lt`, `DyasStatements.VariationEstimate` | finite implication PROVED; variation estimate OPEN |
| `research/objective-novel.md` | `AlphaIdentity + Statements` | `DyasAlpha.weighted_rough_sum_decomp`, `DyasAlpha.alt_weighted_eq`, `DyasStatements.NovelWeightEstimate` | weighted identities PROVED; no weight closes MIN (report) |
| `research/objective-lean-impossibility.md` | `ObjectiveAttempt + RouteFragments + Statements` | `DyasObjective.ROrd_sub_LFull`, `DyasRoutes.parity_indistinguishable`, `DyasStatements.method_class_cannot_prove` | identities + method-class shape PROVED |
| `research/objective-compute.md` | `Statements` | `DyasStatements.VerifiedToBound` | compute VERIFIED-TO-BOUND/sampled in report |
| `research/fourth-moment.md` | `FourthMoment + Statements` | `DyasFourthMoment.markov4_gt`, `DyasStatements.FourthMomentEstimate` | finite Markov PROVED; μ₄ estimate OPEN |
| `research/fourth-moment-theory.md` | `FourthMomentExhausted` | `DyasFourthMomentExhausted.analytic_hypothesis_implies_min`, `DyasFourthMomentExhausted.quadProdSum_eq_pow4` | expansion PROVED; estimate OPEN |
| `research/fourth-moment-compute.md` | `Statements` | `DyasStatements.VerifiedToBound` | compute VERIFIED-TO-BOUND in report |
| `research/fourth-moment-lean.md` | `FourthMoment` | `DyasFourthMoment.window_all_le_of_mu4plus_lt`, `DyasFourthMoment.mu2_bound_does_not_exclude_exception` | finite implication PROVED |
| `research/fourth-moment-exhausted.md` | `FourthMomentExhausted` | `DyasFourthMomentExhausted.analytic_hypothesis_implies_quantitative_goldbach`, `DyasFourthMomentExhausted.min_does_not_imply_mu4Bound` | route exhausted in report; estimate OPEN |
| `research/fourth-moment-exhausted-theory.md` | `FourthMomentExhausted` | `DyasFourthMomentExhausted.quadSumFun_eq_pattern_sum`, `DyasFourthMomentExhausted.centred4_expansion_raw` | 15-pattern expansion PROVED |
| `research/fourth-moment-exhausted-attack.md` | `Statements` | `DyasStatements.FourthMomentEstimate`, `DyasStatements.ErrorEstimate` | off-diagonal attack estimates OPEN |
| `research/fourth-moment-exhausted-lean.md` | `FourthMomentExhausted` | `DyasFourthMomentExhausted.min_finite_of_mu4Bound`, `DyasFourthMomentExhausted.threshold_sharp_spike` | finite/rational formalisation PROVED |
| `research/parity-duality.md` | `ParityDuality + Statements` | `DyasParityDuality.dual_error_implies_G_pos`, `DyasStatements.DualErrorEstimate` | dualisation exact; dual error OPEN |
| `research/parity-duality-dualisation.md` | `ParityDuality` | `DyasParityDuality.scriptLM_eq_dualTriple_of_expansions`, `DyasParityDuality.gcd_decomp`, `DyasParityDuality.sign_collapse` | exact dualisation + gcd collapse PROVED (expansions as hypotheses / finite checks) |
| `research/parity-duality-transformations.md` | `ParityDuality + ObjectiveAttempt` | `DyasParityDuality.sign_collapse`, `DyasObjective.LFull_eq_Lscript_add_LUpper` | transformations PROVED; no closure (report) |
| `research/parity-duality-audit.md` | `Statements + ParityDuality` | `DyasStatements.min_of_main_add_error`, `DyasParityDuality.dual_error_implies_min` | main term/audit in report; error OPEN |
| `research/mobius-bilinear.md` | `MobiusBilinear` | `DyasMobiusBilinearExact.alphaCoeff`, `DyasMobiusBilinearExact.bilinearBlock`, `DyasMobiusBilinearExact.BilinearMainBound`, `DyasMobiusBilinearExact.BilinearTailEstimate`, `DyasMobiusBilinearExact.BilinearTailBound`, `DyasMobiusBilinearExact.min_of_bilinear_main_tail`, `DyasMobiusBilinearExact.quantitative_of_bilinear` (generic `DyasMobiusBilinear.*` interface insufficient: no α/a=1/dyadic) | (BIL) OPEN explicit hypotheses; conditional implications PROVED; block-decomposition finite lemmas are archive obligations, not yet proved |

| `research/bilinear-closure.md` | `BilinearClosure + MobiusBilinear` | `DyasBilinearClosure.gcd_claim_false`, `DyasBilinearClosure.common_prime_eq_complement`, `DyasBilinearClosure.a1Sum_eq_main_add_tail`, `DyasBilinearClosure.scriptL_decomposition`, `DyasBilinearClosure.eSquare_natAbs_le`, `DyasBilinearClosure.tail_aggregation`, `DyasBilinearClosure.min_of_bil_closure`, `DyasBilinearClosure.quantitative_of_bil_closure` | gcd claim FALSE corrected, diagonal O(omega(N)); decomposition/tail/square/conditional chain PROVED; BIL-MAIN/BIL-TAIL OPEN hypotheses |

Modules live in `research/lean/DyasResearch/`; build with `lake build`
in `research/lean/` (Lean 4.36.0, core only, no Mathlib).
