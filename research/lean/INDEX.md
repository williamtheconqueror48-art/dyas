# DYAS research archive — consolidated claim index (Directives 14–16)

Claim → Lean theorem / hypothesis definition / text-only with reason.
Status labels are the reports' own; open analytic estimates are
explicit hypotheses in Lean, never asserted as theorems or axioms.
**Goldbach, MIN and separation are NOT proved.** Headline names are
kernel-checked in `DyasResearch/Index.lean` (`#check`, all modules)
and axiom-audited in `DyasResearch/Audit.lean` (`#print axioms`,
standard axioms only: propext / Classical.choice / Quot.sound or
subsets; no sorryAx). Build: `lake build` in `research/lean/`
(Lean 4.36.0, core only, no Mathlib). Site formalisation leg is the
separate `formalisation/` library (kernel verification to 10000,
45 theorems in `formalisation/status.json`).

## How to read the Status column

- **PROVED (Lean)**: kernel-checked theorem named in column 3.
- **HYPOTHESIS (Lean)**: definition in Lean, never asserted; the
  conditional implication from it is proved, the estimate is not.
- **TEXT-ONLY**: analytic/literature/compute content core Lean
  cannot carry (log, rho/Dickman, zeta, Mertens/PNT, Siegel-Walfisz,
  characters/L-functions, circle method, sieve constants, probability,
  floating-point/sampled computation). Reason stated per row.
- **VERIFIED-TO-BOUND (compute)**: finite computation in reports /
  `compute/` / `data/`; interface definition in Lean, not re-proved.

## Reports → Lean

| Report | Lean module(s) | Declarations (headline) | Status |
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
| `research/objective-attempt.md` | `ObjectiveAttempt + MinimumTheorem + FrontDoor` | `DyasObjective.LFull_eq`, `DyasObjective.LFull_eq_Lscript_add_LUpper`, `DyasObjective.window_Lscript_eq`, `DyasMinimum.mean_add_deviation_implies_pointwise`, `DyasFrontDoor.Estimate`, `DyasFrontDoor.concrete_estimate_implies_goldbach`, `DyasFrontDoor.five_forms_sufficient`, `DyasFrontDoor.min_iff_form5_of_R_bounds` | exact identities + Estimate→MIN→QG→Goldbach chain PROVED conditional; five forms §7 sufficient, converses only modulo stated side inputs; MIN/Estimate OPEN |
| `research/objective-spectral.md` | `Statements` | `DyasStatements.SpectralEstimate`, `DyasStatements.OperatorNormHypothesis` | spectral bound OPEN |
| `research/objective-variation-band.md` | `FourthMoment + Statements` | `DyasFourthMoment.window_all_le_of_mu4plus_lt`, `DyasStatements.VariationEstimate` | finite implication PROVED; variation estimate OPEN |
| `research/objective-novel.md` | `AlphaIdentity + Statements + FrontDoor` | `DyasAlpha.weighted_rough_sum_decomp`, `DyasAlpha.alt_weighted_eq`, `DyasStatements.NovelWeightEstimate`, `DyasFrontDoor.coeffObjective_ge_L`, `DyasFrontDoor.coeff_necessity_cS`, `DyasFrontDoor.convex_combination_cap` | weighted identities + finite LP domination/countermodels PROVED; analytic LP duality MODEL/text-only; no weight closes MIN (report) |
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
| `research/directive05-pos.md` | `PosTheorem` | `DyasPosTheorem.truncatedMobiusSum_checks`, `DyasPosTheorem.bilmain_of_pos`, `DyasPosTheorem.min_of_pos_tail_square` | POS decomposition exact in report; fixed-constant POS heuristically FALSE (P,E ~ a loglog N W); bounds OPEN hypotheses; AVG-MAIN DERIVABLE |
| `research/bilinear-main-structure.md` (Directive 04) | `BilinearClosure + MobiusBilinear + PosTheorem + Directive06` | `DyasBilinearClosure.a1Sum_eq_main_add_tail`, `DyasBilinearClosure.min_of_bil_closure`, `DyasPosTheorem.bilmain_of_pos`, `DyasDirective06.bilMain_of_pos_bounds`, `DyasDirective06.CancellationForm` | t-split / P-E decomposition PROVED algebra; BIL-MAIN OPEN hypothesis; sizes HEURISTIC/VERIFIED-TO-BOUND text-only |
| `research/directive04.md` | `BilinearClosure + MobiusBilinear + Statements` | `DyasBilinearClosure.gcd_claim_false`, `DyasBilinearClosure.quantitative_of_bil_closure`, `DyasStatements.MinStatement` | verdict unresolved; conditional chain PROVED; BIL-MAIN/BIL-TAIL/MIN OPEN hypotheses; literature transfer audit TEXT-ONLY |
| `research/directive06.md` | `Directive06` | `DyasDirective06.D_eq_neg_Smain`, `DyasDirective06.proportion_of_mean_and_unsigned`, `DyasDirective06.chebyshev_count_mul_le`, `DyasDirective06.exceptional_set_may_contain_any_N`, `DyasDirective06.AvgMainHypothesis` | no new theorem (report); exact algebra + finite level implications PROVED; AVG-MAIN/US2/MAJ-C/VAR-MAIN HYPOTHESIS; Dickman/log TEXT-ONLY |
| `research/directive06-missionA.md` | `Directive06 + Us2Interface` | `DyasDirective06.PrincipalConstants`, `DyasDirective06.coprime_cancellation`, `DyasDirective06.Us2Hypothesis`, `DyasUs2.principalLemma_of_us2` | rho'(3)/c_E*A1=1 conditional algebra PROVED; US2 OPEN hypothesis (later falsified literal form, D07/D10); Perron/Siegel-Walfisz TEXT-ONLY |
| `research/directive06-missionB.md` | `Directive06` | `DyasDirective06.CancellationForm`, `DyasDirective06.D_shift_invariant`, `DyasDirective06.CutoffStability`, `DyasDirective06.pair_sum_eq_sq` | D=P-E=-Smain=R-T1 PROVED algebra; numeric bins VERIFIED-TO-BOUND text-only; cutoff stability OPEN hypothesis |
| `research/directive06-missionC.md` | `Directive06` | `DyasDirective06.AvgLevel`, `DyasDirective06.PropLevel`, `DyasDirective06.Dens1Level`, `DyasDirective06.UnifLevel`, `DyasDirective06.dens1_of_varMain`, `DyasDirective06.second_moment_window_with_exception` | four levels separated, finite Markov/Chebyshev PROVED; AVG/PROP/DENS-1/UNIF HYPOTHESIS definitions; HL pair correlation OPEN text-only |
| `research/directive07-us2.md` | `Us2Interface + Directive10` | `DyasUs2.Us2Expansion`, `DyasUs2.principalLemma_of_us2_remainder_budget`, `DyasDirective10.sq_not_le_const_mul` | US2 as stated FALSE (structured D1/D2); implication from hypothesis PROVED, hypothesis unsatisfiable literal form flagged; US2' DERIVABLE hypothesis; saddle expansion TEXT-ONLY |
| `research/directive08-bivariate-A.md` | `BivariateAudit` | `DyasBivariateAudit.local_factorisation`, `DyasBivariateAudit.prod_local_factorisation` | multiplicative skeleton factorisation PROVED finite; analytic uniformity OPEN text-only |
| `research/directive08-bivariate-B.md` | `BivariateAudit + Statements` | `DyasBivariateAudit.w_zero_local`, `DyasStatements.averaged_not_pointwise` | averaged audit; DERIVABLE retained CONDITIONAL hypothesis; no promotion |
| `research/directive08-bivariate-C.md` | `BivariateAudit + Directive09` | `DyasBivariateAudit.litCoeff_not_multiplicative`, `DyasDirective09.min_of_restricted` | fixed-N factorisation DISPROVED finite counterexample PROVED; parity-breaking estimate OPEN hypothesis |
| `research/directive08-bivariate-audit.md` | `BivariateAudit` | `DyasBivariateAudit.local_coprime_correction`, `DyasBivariateAudit.litCoeff_values`, `DyasBivariateAudit.litCoeff_not_multiplicative` | DISPROVED literal kernel / PROVED skeleton, both finite PROVED; DENS-1/PROP OPEN |
| `research/directive09-A-coefficients.md` | `Directive09` | `DyasDirective09.coeff09`, `DyasDirective09.coeff09_even_bp`, `DyasDirective09.coeff09_diagonal_example` | coefficient dictionary exact finite PROVED; D>=eta W OPEN conjecture hypothesis |
| `research/directive09-B-falsification-literature.md` | `Directive09 + Statements` | `DyasDirective09.min_not_implies_restricted_example` | falsification/literature TEXT-ONLY; finite non-implication PROVED |
| `research/directive09-C-theorem-lean.md` | `Directive09` | `DyasDirective09.RestrictedEstimate09`, `DyasDirective09.bilMain_of_restricted`, `DyasDirective09.restricted_of_bilMain_absTail`, `DyasDirective09.quantitative_of_restricted` | restricted Type-II OPEN hypothesis; equivalence/implications PROVED |
| `research/directive09.md` | `Directive09` | `DyasDirective09.main_add_tail_le_of_restricted`, `DyasDirective09.min_of_restricted` | OPEN; decomposition + conditional implication PROVED |
| `research/directive10.md` | `Directive10` | `DyasDirective10.overstatement_pi_sq_over_four`, `DyasDirective10.sq_not_le_const_mul`, `DyasDirective10.cubic_not_le_const_mul_sq`, `DyasDirective10.no_single_kappa2`, `DyasDirective10.Us2DoublePrimeHypothesis` | US2-Uniform FALSIFIED: four reasons finite algebra PROVED conditional on DERIVABLE expansion; US2'' DERIVABLE hypothesis; rho/log/pi TEXT-ONLY |
| `research/directive10-A-coefficients.md` | `Directive10` | `DyasDirective10.GQ1`, `DyasDirective10.Sfactor`, `DyasDirective10.sfactor_eq_exclusion_prod`, `DyasDirective10.prime_dvd_smooth_le` | local-factor coefficients PROVED algebra; structured expansion DERIVABLE text-only |
| `research/directive10-B-remainder.md` | `Directive10` | `DyasDirective10.cubic_not_le_const_mul_sq`, `DyasDirective10.single_prime_wrong_power` | remainder FALSE as structured expansion; wrong-power finite PROVED |
| `research/directive10-C-accumulation.md` | `Directive10 + Directive13` | `DyasDirective10.sumRat_le_of_forall`, `DyasDirective10.error_budget_three`, `DyasDirective13.f_moment_accumulation` | accumulation finite PROVED; coefficient-class lemma CONDITIONAL hypothesis |
| `research/directive11-A-kernel-arcs.md` | `Directive11` | `DyasDirective11.dft_convolution`, `DyasDirective11.dft_convolution_no_alias`, `DyasDirective11.orth_i_four` | exact finite Fourier kernel PROVED; arc estimates OPEN text-only (no complex analysis in core) |
| `research/directive11-B-falsify-machinery.md` | `Directive11` | `DyasDirective11.size_bound_cannot_certify`, `DyasDirective11.cauchy_bound_cannot_certify` | parity twist / insufficiency finite PROVED; machinery TEXT-ONLY |
| `research/directive11-C-implication-lean.md` | `Directive11` | `DyasDirective11.min_of_major_minor_tail`, `DyasDirective11.bilMain_of_major_minor`, `DyasDirective11.minor_error_of_bilMain_major` | Fourier-to-MIN implication PROVED conditional; minor-arc estimate OPEN hypothesis |
| `research/directive11.md` | `Directive11` | `DyasDirective11.quantitative_of_major_minor_tail` | minor-arc OPEN; insufficiency for MIN PROVED finite |
| `research/directive12-A-gaussian.md` | `Directive12` | `DyasDirective12.gaussNorm_mul`, `DyasDirective12.norm_statistic_angle_blind`, `DyasDirective12.three_rough_factors_exceed`, `DyasDirective12.twist_algebra`, `DyasDirective12.euler_factor_identity`, `DyasDirective12.coherence_factor_cancels` | KILL; norm/identity/twist algebra PROVED; Hecke PNT/equidistribution TEXT-ONLY; annuli/FFT VERIFIED-TO-BOUND text-only |
| `research/directive12-B-functionfield.md` | `Directive12` | `DyasDirective12.ff_omega_le_two`, `DyasDirective12.ff_twist_ratios`, `DyasDirective12.ff_sufficient_input`, `DyasDirective12.centring_trap`, `DyasDirective12.FunctionFieldTransfer` | geometry works there, NO TRANSFER; identity/degree/ratio/sufficient-input algebra PROVED; Weil/Bender-Pollack TEXT-ONLY; enumeration VERIFIED-TO-BOUND |
| `research/directive12-C-spectral.md` | `Directive12` | `DyasDirective12.matched_density_blind`, `DyasDirective12.mixing_contraction`, `DyasDirective12.reflection_kills_unit_example`, `DyasDirective12.disconnected_gap_zero` | KILL; blindness/mixing/reflection finite PROVED; Dirichlet/character theory TEXT-ONLY; computed moduli VERIFIED-TO-BOUND |
| `research/directive12-geometry.md` | `Directive12` | `DyasDirective12.GeometrySurvives`, `DyasDirective12.geometry_killed_of_not_separates`, `DyasDirective12.geometry_killed_of_no_transfer` | no transferable mechanism; falsification-criteria logic PROVED; MIN/BIL-MAIN/Goldbach OPEN |
| `research/directive13-A-lambdaq.md` | `Directive13` | `DyasDirective13.hQ`, `DyasDirective13.hQ_isMuValue`, `DyasDirective13.convolution_split`, `DyasDirective13.SaiasHypothesis` | convolution reduction PROVED algebra; Saias CONDITIONAL hypothesis G5; Lambda_Q analytic TEXT-ONLY |
| `research/directive13-B-assembly.md` | `Directive13` | `DyasDirective13.assembly_error_budget`, `DyasDirective13.avgMain13_of_err`, `DyasDirective13.block_factor_normalisation`, `DyasDirective13.multiplicative_error_scales_limit` | conditional assembly error budget PROVED; US2''+LAYER+SW HYPOTHESIS; Siegel-Walfisz TEXT-ONLY |
| `research/directive13-C-literature-lean.md` | `Directive13 + Us2Interface` | `DyasDirective13.Us2DoublePrime13`, `DyasUs2.Us2Expansion` | literature audit TEXT-ONLY; old US2 hazard flagged: implication true, hypothesis unsatisfiable literal form |
| `research/directive13-avg-main.md` | `Directive13` | `DyasDirective13.G1Hypothesis`, `DyasDirective13.G2Hypothesis`, `DyasDirective13.LayerHypothesis13`, `DyasDirective13.AvgMain13`, `DyasDirective13.avgMain_no_fixed_N`, `DyasDirective13.primorial_remainder_sharp` | AVG-MAIN CONDITIONAL on US2''+LAYER; G1/G3 OPEN, G2 DERIVABLE, all HYPOTHESIS; coefficient algebra PROVED; no fixed-N consequence PROVED shape |

| `research/directive15-spectral-reciprocity.md` (+ A/B/C fragments) | `Directive15` | `DyasDirective15.min_of_missSpec`, `DyasDirective15.missSpec_of_min`, `DyasDirective15.ratio_one_not_quarter`, `DyasDirective15.worst_piece_always_overshoots`, `DyasDirective15.joint_cancellation_is_extra_input`, `DyasDirective15.twist_test` | MISS-SPEC/NEG-MOLL OPEN hypothesis; equivalence to MIN modulo main term + ratio/overshoot/twist finite algebra PROVED; spectral estimates TEXT-ONLY; factor 14.04 unchanged |
| `research/directive16-mu4-u3-lean.md` (+ A/B/C fragments, U³ data/script) | `FrontDoor + FourthMomentExhausted` | `DyasFrontDoor.Estimate`, `DyasFrontDoor.concrete_estimate_implies_goldbach`, `DyasFrontDoor.five_forms_sufficient`, `DyasFrontDoor.min_false_at_twist` | μ₄⁺=o(1/M) OPEN (implication to MIN PROVED, majorants restate); FI(B) OPEN calibration, literal G~C₂W does not give MIN; U³ parity-blind CLOSED (compute VERIFIED-TO-BOUND); Estimate→MIN→QG→GoldbachEventual chain PROVED conditional |

| `research/directive17-strength-separation.md` (+ A/B/C fragments) | `Directive17` (41 theorems) | `DyasDirective17.missSpec_iff_minAtMargin`, `DyasDirective17.min_of_negMoll`, `DyasDirective17.negMoll_strictness_summary`, `DyasDirective17.min_of_mu4Plus`, `DyasDirective17.strength_lattice_summary` | Literal NEG-MOLL RETIRED: insufficient/incomparable, twist decomposition satisfies it; repaired NEG-MOLL* strictly stronger than MIN; MISS-SPEC ⇔ MIN modulo fixed side-input package S0 — meta-result scoped 'MIN-implying, fixed side-input package', NOT 'no weaker target' (QG is logically weaker); μ₄⁺ conditional strongest asset; Goldbach/MIN/QG/AVG unconditional OPEN |

## Site claims → Lean (`app/page.js`, `README.md`, calculator, compute)

| Site claim | Lean | Status |
|---|---|---|
| Binary Goldbach CONJECTURED | `DyasSiteClaims.GoldbachBinary`, `formalisation/` `Dyas.GoldbachBinary` | statement only, OPEN |
| Ternary Goldbach PROVED (Helfgott 2013) | `DyasSiteClaims.GoldbachTernaryLiterature` | literature statement only, NOT Lean-proved |
| Chen 1+2 PROVED (1973) | `DyasSiteClaims.ChenLiterature` | literature statement only |
| Hardy-Littlewood PREDICTED | `DyasSiteClaims.HardyLittlewoodPrediction` | conjectured asymptotic, hypothesis definition |
| Verified every even n ≤ 1,000,000,000 | `DyasSiteClaims.VerifiedToBoundClaim`, `siteVerifiedBound` | VERIFIED-TO-BOUND compute claim, interface only; Lean kernel bound is 10000 (`Dyas.goldbach_up_to_10000`) |
| Published frontier 4×10^18 | `DyasSiteClaims.publishedFrontier`, `site_bound_lt_frontier` | literature REPORTED, constant check PROVED |
| Largest r(n) / largest minimal prime / runtime / failures | `DyasSiteClaims.pairCount`, `IsMinimalPairPrime` | data claims TEXT-ONLY (compute/data files); definitions formalised |
| Calculator deterministic MR below 3.317×10^24 | `DyasSiteClaims.deterministicBound`, `MillerRabinDeterministic` | literature/implementation statement only |
| Baillie-PSW + random rounds PROBABLE, pass < 4^-k | `DyasSiteClaims.ProbablePrimeBound`, `probable_bound_values` | hypothesis definition; probability TEXT-ONLY |
| Lean certificate exact only N ≤ 10^10 | `DyasSiteClaims.leanCertificateCeiling`, `instance_certificate_sound`, `instance_not_universal` | instance soundness PROVED; ceiling implementation claim |
| Search indefinite / complete-search counterexample shape | `DyasSiteClaims.no_pair_iff_all_composite` | finite equivalence PROVED |
| MIN OPEN pointwise, chain G ≥ -L ≥ cW > 0 | `DyasSiteClaims.MinSite`, `site_chain_min_implies_quantitative` | MIN hypothesis; implication PROVED |
| Identities R=G+S, 2G=R-L kernel-checked | `DyasRough.rough_eq_goldbach_add_semiprime`, `DyasLiouville.two_mul_G_eq_R_sub_Lscript` | PROVED (research Lean) |
| Heuristic limit -0.20257, separation centres, ratio 2.44 | `DyasSiteClaims.heuristic_limit_negative`, `separation_centres` | conditional arithmetic PROVED; values HEURISTIC |
| Averaged ℒ (Pintz) PROVED in literature, wrong quantifier — distinct from AVG-MAIN, which is CONDITIONAL on US2″+LAYER | `DyasSiteClaims.AveragedLiterature`, `averaged_not_pointwise_site`, `DyasDirective13.AvgMain13` | literature statement only; non-implication shape PROVED; AVG-MAIN hypothesis |
| Provable \|L\| ≤ 2.6406 W sign unknown | `DyasSiteClaims.ProvablePointwiseBound`, `four_C2_approx` | sieve/literature hypothesis; constant arithmetic PROVED |
| Type-I ceiling 0.9152, EH 0.9152 vs 1.3203 | `DyasSiteClaims.typeI_ceiling_arithmetic` | conditional arithmetic PROVED; sieve content TEXT-ONLY |
| Spectral MISS-SPEC OPEN | `DyasSiteClaims.MissSpecHypothesis`, `DyasDirective17.missSpec_iff_minAtMargin` | hypothesis; equivalence to MIN modulo fixed side-input package PROVED at implication level |
| Literal NEG-MOLL RETIRED; NEG-MOLL* strictly stronger than MIN | `DyasDirective17.negMoll_strictness_summary`, `DyasDirective17.strength_lattice_summary` | negative logic PROVED (abstract countermodels); analytic statements OPEN |
| QG logically weaker than MIN, OPEN | `DyasFrontDoor.min_implies_qg` | implication PROVED; QG itself OPEN — the qualifier on every 'minimal target' claim |
| Search cap n ≤ 10,000,000; calculator cap 5,000 digits | `DyasSiteClaims.searchCap`, `maxDigits` | constants formalised |
| Compute L/W sampled at 10^9, drift, HL ratio, min-prime max | — | TEXT-ONLY: sampled/floating computation in compute/reports, no exact finite statement to kernel-check |
| Timeline / prior-art rows | — | TEXT-ONLY: cited literature history |

## Counts (Directives 15–17, this library)

Research library: 778 theorems, 343 definitions across 26 content modules
(plus Index/Audit), counted by `grep -c '^theorem'` / `grep -c '^def'` per
module (additionally 2 lemmas, 5 abbreviations, 1 inductive). See
`README.md` in this directory for the module table. Formalisation leg
counts are in `../../formalisation/status.json` (45 theorems, bound
10000). Goldbach, MIN, QG and unconditional AVG-MAIN are NOT proved.
