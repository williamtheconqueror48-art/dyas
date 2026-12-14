import DyasResearch.LiouvilleLimit
import DyasResearch.MinimumTheorem
import DyasResearch.ParityDuality
import DyasResearch.Statements
import DyasResearch.FourthMoment
import DyasResearch.RouteFragments

/-
  FrontDoor.lean — DYAS Directive 16, fragment C: the canonical
  front door.  One `Estimate : Prop` hypothesis, one kernel chain

      Estimate  →  MIN  →  QG  →  Goldbach (eventual pair)

  consolidating the pieces previously scattered over
  MinimumTheorem.lean (pointwise MIN/eta/frontier algebra),
  LiouvilleLimit.lean (concrete counts, exact identities
  `𝔏 = S - G`, `R = G + S`, `2G = R - 𝔏`, BL1 → pair, limit form),
  ParityDuality.lean (dualisation, sign collapse, dual error →
  MIN), Statements.lean (statement/interface layer), FourthMoment
  .lean (finite mu4 window step) and RouteFragments.lean (parity
  profile blindness).  Those modules are imported and reused;
  nothing analytic is re-proved or newly formalised here.

  The five equivalent-strength forms of the missing estimate
  (../objective-attempt.md lines 232-239, §7) are stated as
  `Form1`..`Form5` and each is proved sufficient for MIN.
  Equivalence is claimed ONLY where it is true at this interface
  level, with every side input explicit:

    (i)   Form1 = MIN itself (`L ≤ -cW` uniform).  Tautologically
          equivalent; it is the target, not an input.
    (ii)  Form2 = the canonical `Estimate`: one-sided spectral /
          minor-arc error `E ≤ (κ-c)W` against an identified main
          term `main ≤ -κW`, `L = main + E`.  MIN → Form2 is
          proved given a TWO-SIDED main-term identification
          (`-κW ≤ main ≤ -κW` eventually): modulo the main term,
          Form2 *is* MIN relocated onto the error.  The spectral
          content (that `E` is a spectral sum, phases intact) is
          NOT formalised; `E` is an abstract sequence.
    (iii) Form3 = fourth-moment window form: window mean located
          `≤ -m`, normalised one-sided `mu4plus` below the
          one-exception threshold `(m-c)^4 / M`, window covering
          the point `L(N)/W(N)`.  Sufficient by the finite Markov
          step of FourthMoment.lean.  The analytic inputs
          (`mu4 << x^(-1-eta)`, the mean bound, dyadic windows
          covering every large even `N`) are exactly the fields
          of the hypothesis; none is asserted.  No converse is
          claimed: MIN does not formally imply a mu4 bound here.
    (iv)  Form4 = FI axiom (B) band form: `L = B1 + B2` with the
          evaluated band `B1 ≤ -κW` and the FI-controlled band
          `B2 ≤ (κ-c)W`.  At the Lean interface this is the same
          shape as Form2 (proved `Form4 ↔ Form2` by repackaging);
          the FI(B) content — band evaluation for the sequence
          `a_m = 1_{N-m prime}` — is NOT formalised, so this is
          interface equivalence, not analytic equivalence.
    (v)   Form5 = `𝔏 ≤ (1-eta)R` with `eta > 1`, plus `R ≥ c'W`.
          MIN ↔ Form5 is proved modulo two-sided rough-count
          control `c'W ≤ R ≤ KW` (the `R ≍ W` side input, itself
          analytic and not asserted).  Note `eta > 1` is strictly
          stronger than BL1's `eta > 0` (Statements.BL1Statement,
          LiouvilleLimit.BL1Hypothesis), which yields QG only.

  No-go side: the parity twist value `𝔏'/W = +0.9152` violates
  MIN and the Estimate error bound for every margin (finite
  shadow of the Type-I countermodel, cf. Directive15.lean, not
  imported here to keep this module's dependency cone small);
  profile/Type-I statistics are blind (RouteFragments); and the
  coefficient-objective LP domination lemma of
  ../objective-novel.md §1.1 is formalised in finite form:
  domination coefficients are sufficient, each violated
  coefficient has an explicit LP countermodel (normalised form),
  and the multi-scale bound cap is a convex-combination shadow.
  The analytic LP duality (Type-I totals + switching caps have
  optimum exactly `2.6406W`, dual certificate `δ_{α=1/3}`) is
  MODEL/text-only and is not formalised.

  Constants `0.20257` (heuristic `κ = C₂(1-ln2)`, HEURISTIC),
  `0.9152` (Type-I ceiling / twist, PROVED for the abstract
  class, MODEL countermodel), `2.6406` (provable `|𝔏| ≤ 2.6406W`,
  sign unknown, literature/sieve) enter only as exact decimal
  rational proxies; the arithmetic between proxies is proved,
  the analytic values are not asserted.  Compute enters only as
  VERIFIED-TO-BOUND: small concrete values by kernel `decide`,
  plus the quantifier fact that verified-to-bound never implies
  universal (Statements.lean).  The sampled bound at `10^9`
  (../objective-attempt.md §5) is text-only here.

  Goldbach, MIN, separation and every Estimate/Form below are
  OPEN.  Nothing in this file asserts any of them.  Core Lean
  4.36, no Mathlib, rationals throughout.
  No sorry/admit/native_decide/axiom.
-/

namespace DyasFrontDoor

open DyasStatements

/-! ## 0. Constant proxies (decimal rationals; values text-only) -/

/-- Heuristic margin proxy `κ = 0.20257` (`C₂(1-ln2) ≈ 0.2025725`;
HEURISTIC, `𝔏/W → -κ`).  Proxy arithmetic only. -/
def kappaProxy : Rat := 20257 / 100000

/-- Type-I ceiling / parity-twist proxy `0.9152` (`2C₂ln2`;
ceiling PROVED for the abstract Type-I class, twist value MODEL,
../objective-attempt.md §6). -/
def twistProxy : Rat := 9152 / 10000

/-- Provable pointwise bound proxy `2.6406` (`|𝔏| ≤ 2.6406W`,
sign unknown; literature/sieve, text-only). -/
def provableProxy : Rat := 26406 / 10000

/-- Proxy arithmetic: ordering, the twist-to-heuristic gap
`0.9152 + 0.20257 = 1.11777` (the `R/W` heuristic scale), the
provable error allowance `2.6406 + 0.20257 = 2.84317` exceeding
`14κ` (factor-14 shortfall, ../objective-attempt.md §1), and the
twist sitting strictly above every admissible MIN margin
`c < κ`.  All statements are about the proxies. -/
theorem constants_audit :
    0 < kappaProxy ∧ kappaProxy < twistProxy
      ∧ twistProxy < provableProxy
      ∧ twistProxy + kappaProxy = 111777 / 100000
      ∧ provableProxy + kappaProxy = 284317 / 100000
      ∧ 14 * kappaProxy < provableProxy + kappaProxy
      ∧ 5 * kappaProxy < twistProxy + kappaProxy := by
  unfold kappaProxy twistProxy provableProxy
  refine ⟨by grind, by grind, by grind, by grind, by grind,
    by grind, by grind⟩

/-! ## 1. The canonical statements and the single Estimate -/

/-- MIN, the minimum theorem (OPEN): `∃ c > 0, N₀`, `L N ≤ -c·W N`
for all even `N ≥ N₀`.  Abbreviation for the Statements layer. -/
abbrev MIN (L W : Nat → Rat) : Prop := MinStatement L W

/-- Quantitative Goldbach at scale `W` (OPEN in this form):
`G N ≥ c·W N` for all large even `N`. -/
abbrev QG (G W : Nat → Rat) : Prop := QuantitativeGoldbach G W

/-- Eventual Goldbach, concrete: beyond some `N₀` every even
`N ≥ 4` has a pair `p ≤ N/2`, `p` and `N-p` prime
(`DyasLiouville.Prime`).  This is the end of the chain; it is
weaker than full Goldbach (finitely many small evens unchecked)
and is NOT asserted anywhere. -/
def GoldbachEventual : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → DyasLiouville.Even N → 4 ≤ N →
    ∃ p, p ≤ N / 2 ∧ DyasLiouville.Prime p
      ∧ DyasLiouville.Prime (N - p)

/-- **The single Estimate hypothesis** (form (ii), canonical):
an exact decomposition `L = main + E`, an identified main term
`main ≤ -κ·W` eventually, and the one-sided error bound
`E ≤ (κ-c)·W` eventually, with margin `0 < c < κ`.  This is the
weakest one-sided spectral/minor-arc shape of
../objective-attempt.md §7(ii): error at most `(1-δ)|main|` with
`δ = c/κ`.  OPEN; the spectral nature of `E` is not formalised. -/
def Estimate (L main E W : Nat → Rat) (kappa c : Rat) : Prop :=
  0 < c ∧ c < kappa ∧ (∀ N, L N = main N + E N)
    ∧ MainTermBound main W kappa ∧ ErrorEstimate E W (kappa - c)

/-- The Estimate at the heuristic proxy constant `κ = 0.20257`:
any margin `0 < c < 0.20257` suffices for the chain.  Whether
the true main term is identified at this `κ` is analytic input,
not asserted. -/
def EstimateAtProxy (L main E W : Nat → Rat) (c : Rat) : Prop :=
  Estimate L main E W kappaProxy c

/-- Eventual form of the exact identities, as an interface
bundle: `L = S - G`, `R = G + S`, `S ≥ 0`, `W > 0` for all large
even `N`.  Proved for the concrete counts in §3 below
(LiouvilleLimit.lean); here it is the abstract interface.
(Statements.Identities is the all-`N` version.) -/
def EventualIdentities (L R G S W : Nat → Rat) : Prop :=
  ∃ N1 : Nat, ∀ N : Nat, N1 ≤ N → N % 2 = 0 →
    L N = S N - G N ∧ R N = G N + S N ∧ 0 ≤ S N ∧ 0 < W N

/-! ## 2. Exact identities, abstract algebra (reused, not re-proved
    where a module already owns the step) -/

/-- `2G = R - L` from `L = S - G`, `R = G + S`: pure algebra,
the identity every conditional bound consumes. -/
theorem two_mul_G_eq_R_sub_L {L R G S : Rat}
    (hL : L = S - G) (hR : R = G + S) : 2 * G = R - L := by grind

/-- `G - S = -L`: MIN's margin is exactly the Goldbach excess
over semiprime contamination. -/
theorem G_sub_S_eq_neg_L {L G S : Rat} (hL : L = S - G) :
    G - S = -L := by grind

/-- Pointwise separation ⟺ pointwise MIN, given the identities
(sequence form: Statements.separation_iff_min). -/
theorem separation_pointwise_iff {L R G S c W : Rat}
    (hL : L = S - G) (hR : R = G + S) :
    2 * S + c * W ≤ R ↔ L ≤ -c * W := by
  constructor <;> intro h <;> grind

/-- Sequence separation ⟺ MIN under all-`N` identities
(reuse of Statements.separation_iff_min). -/
theorem separation_iff_min' {L R G S W : Nat → Rat}
    (hId : Identities L R G S W) :
    SeparationStatement R S W ↔ MIN L W :=
  DyasStatements.separation_iff_min hId

/-- Frontier form (reuse of MinimumTheorem.frontier_implies_min):
`R ≥ A·W`, `S ≤ B·W`, `A - 2B ≥ c` give `G - S ≥ c·W`; the
frontier `B = A/2` is exact.  The bounds on `R, S` are the
analytic input (sieve, OPEN at the needed constants). -/
theorem frontier_implies_margin {Gv Rv Sv A B c W : Rat}
    (hW : 0 < W) (hG : Gv = Rv - Sv)
    (hR : A * W ≤ Rv) (hS : Sv ≤ B * W) (hAB : c ≤ A - 2 * B) :
    c * W ≤ Gv - Sv :=
  DyasMinimum.frontier_implies_min hW hG hR hS hAB

/-- The Liouville bound `L ≤ (1-eta)R` is exactly the prime-share
bound `eta·R ≤ 2G`, given `2G = R - L`
(reuse of LiouvilleLimit.liouville_le_iff). -/
theorem liouville_le_iff' {Gv Rv Lv eta : Rat}
    (hId : 2 * Gv = Rv - Lv) :
    Lv ≤ (1 - eta) * Rv ↔ eta * Rv ≤ 2 * Gv :=
  DyasLiouville.liouville_le_iff hId

/-- Pointwise Estimate step, dual form (reuse of
ParityDuality.dual_error_implies_min): `L = main + E`,
`main ≤ -κW`, `E ≤ (κ-c)W` give `L ≤ -cW`.  No lower bound on
`E` is needed; one-sidedness is the whole point. -/
theorem estimate_pointwise {Lv main E kappa c W : Rat}
    (hL : Lv = main + E) (hmain : main ≤ -kappa * W)
    (hE : E ≤ (kappa - c) * W) : Lv ≤ -c * W :=
  DyasParityDuality.dual_error_implies_min hL hmain hE

/- Parity-duality exact pieces, consolidated by reference:
dualisation of the Möbius-weighted sum, gcd decomposition and
sign collapse are proved in ParityDuality.lean; the front door
consumes only their output shape (a main term plus a dual error,
fed to `estimate_pointwise`). -/
#check @DyasParityDuality.scriptLM_eq_dualTriple_of_expansions
#check @DyasParityDuality.gcd_decomp
#check @DyasParityDuality.sign_collapse
#check @DyasParityDuality.dual_error_implies_G_pos

/-! ## 3. Concrete counts: identities and the end of the chain -/

/-- Concrete sequences at a cube-root choice `z : Nat → Nat`:
`L N = 𝔏(N, z N)`, `R N`, `S N` from LiouvilleLimit.lean, cast
to `Rat`; `G N` needs no `z`. -/
def Lseq (z : Nat → Nat) (N : Nat) : Rat :=
  (DyasLiouville.Lscript N (z N) : Rat)

def Rseq (z : Nat → Nat) (N : Nat) : Rat :=
  (DyasLiouville.R N (z N) : Rat)

def Sseq (z : Nat → Nat) (N : Nat) : Rat :=
  (DyasLiouville.S N (z N) : Rat)

def Gseq (N : Nat) : Rat := (DyasLiouville.G N : Rat)

/-- **Concrete exact identities** (reuse of LiouvilleLimit):
for even `N ≥ 4` and cube-root `z`, `𝔏 = S - G`, `R = G + S`,
`2G = R - 𝔏`, over `Rat`.  PROVED, unconditional, finite. -/
theorem concrete_identities {N z : Nat}
    (hN : DyasLiouville.Even N) (h4 : 4 ≤ N)
    (hz : DyasLiouville.IsCubeRoot z N) :
    (DyasLiouville.Lscript N z : Rat)
        = (DyasLiouville.S N z : Rat) - (DyasLiouville.G N : Rat)
      ∧ (DyasLiouville.R N z : Rat)
        = (DyasLiouville.G N : Rat) + (DyasLiouville.S N z : Rat)
      ∧ 2 * (DyasLiouville.G N : Rat)
        = (DyasLiouville.R N z : Rat)
          - (DyasLiouville.Lscript N z : Rat) := by
  refine ⟨?_, DyasLiouville.R_eq_G_add_S_rat hN h4 hz,
    DyasLiouville.two_mul_G_eq_R_sub_Lscript_rat hN h4 hz⟩
  have h := DyasLiouville.Lscript_eq_S_sub_G hN h4 hz
  have h' : ((DyasLiouville.Lscript N z : Int) : Rat)
      = (((DyasLiouville.S N z : Int)
          - (DyasLiouville.G N : Int) : Int) : Rat) := by rw [h]
  simp [Rat.intCast_natCast] at h'
  grind

/-- The concrete sequences satisfy the eventual-identities
interface, given a cube-root choice at every large even `N`
(such a choice exists by LiouvilleLimit.exists_cube_root_bounds;
supplying it is the caller's) and a positive scale `W`. -/
theorem concrete_eventual_identities {z : Nat → Nat}
    {W : Nat → Rat}
    (hz : ∀ N, DyasLiouville.Even N → 4 ≤ N →
      DyasLiouville.IsCubeRoot (z N) N)
    (hW : ∀ N, 0 < W N) :
    EventualIdentities (Lseq z) (Rseq z) Gseq (Sseq z) W := by
  refine ⟨4, fun N hN hev => ?_⟩
  have hEven : DyasLiouville.Even N := ⟨N / 2, by omega⟩
  obtain ⟨hL, hR, -⟩ := concrete_identities hEven hN (hz N hEven hN)
  refine ⟨hL, hR, ?_, hW N⟩
  unfold Sseq
  by_cases hS : DyasLiouville.S N (z N) = 0
  · rw [hS]; grind
  · have hpos : 0 < DyasLiouville.S N (z N) := by omega
    have := DyasFourthMoment.natCast_pos_of_pos hpos
    grind

/-! ## 4. The kernel chain: Estimate → MIN → QG → Goldbach -/

/-- **Estimate → MIN** (reuse of Statements.min_of_main_add_error,
the universal main-term-plus-error shape).  Conditional: the
Estimate is the OPEN hypothesis. -/
theorem estimate_implies_min {L main E W : Nat → Rat}
    {kappa c : Rat} (hEst : Estimate L main E W kappa c) :
    MIN L W := by
  obtain ⟨hc, -, hdecomp, hmain, hE⟩ := hEst
  exact DyasStatements.min_of_main_add_error hc hdecomp hmain hE

/-- **MIN → QG** under eventual identities: margin `c` is
preserved (`G ≥ G - S ≥ cW`, since `S ≥ 0`). -/
theorem min_implies_qg {L R G S W : Nat → Rat}
    (hId : EventualIdentities L R G S W) (hMin : MIN L W) :
    QG G W := by
  obtain ⟨c, hc, N0, h⟩ := hMin
  obtain ⟨N1, hId'⟩ := hId
  refine ⟨c, hc, max N0 N1, fun N hN hev => ?_⟩
  have hle := h N (Nat.le_trans (Nat.le_max_left N0 N1) hN) hev
  obtain ⟨hL, -, hS, -⟩ :=
    hId' N (Nat.le_trans (Nat.le_max_right N0 N1) hN) hev
  grind

/-- **QG → Goldbach (eventual pair)**: quantitative Goldbach
for the concrete count `Gseq` at a positive scale gives an
actual prime pair at every large even `N`
(reuse of LiouvilleLimit.exists_goldbach_pair_of_G_pos). -/
theorem qg_implies_goldbachEventual {W : Nat → Rat}
    (hW : ∀ N, 0 < W N) (hQG : QG Gseq W) : GoldbachEventual := by
  obtain ⟨c, hc, N0, h⟩ := hQG
  refine ⟨max N0 4, fun N hN hEven h4 => ?_⟩
  have hN0 : N0 ≤ N :=
    Nat.le_trans (Nat.le_max_left N0 4) hN
  have hev : N % 2 = 0 := by
    obtain ⟨r, hr⟩ := hEven; omega
  have hle := h N hN0 hev
  have hpos : 0 < c * W N := Rat.mul_pos hc (hW N)
  have hGpos : 0 < DyasLiouville.G N := by
    by_cases hG : DyasLiouville.G N = 0
    · exfalso
      unfold Gseq at hle
      rw [hG] at hle
      simp at hle
      grind
    · omega
  exact DyasLiouville.exists_goldbach_pair_of_G_pos hGpos

/-- **The full abstract chain**: Estimate + eventual identities
give MIN and QG with the same margin `c`. -/
theorem estimate_implies_min_and_qg {L R G S W main E : Nat → Rat}
    {kappa c : Rat}
    (hId : EventualIdentities L R G S W)
    (hEst : Estimate L main E W kappa c) :
    MIN L W ∧ QG G W :=
  ⟨estimate_implies_min hEst,
    min_implies_qg hId (estimate_implies_min hEst)⟩

/-- **The full concrete chain**: an Estimate for the concrete
Liouville sequence `Lseq z` at any positive scale `W` gives
MIN, QG for the concrete count, and an eventual Goldbach pair.
Every analytic input is inside `hEst` (and the scale/cube-root
choices); the implication is kernel-checked.  This is the
front door: prove the Estimate, and Goldbach follows.  Nobody
has proved the Estimate. -/
theorem concrete_estimate_implies_goldbach {z : Nat → Nat}
    {W main E : Nat → Rat} {kappa c : Rat}
    (hz : ∀ N, DyasLiouville.Even N → 4 ≤ N →
      DyasLiouville.IsCubeRoot (z N) N)
    (hW : ∀ N, 0 < W N)
    (hEst : Estimate (Lseq z) main E W kappa c) :
    MIN (Lseq z) W ∧ QG Gseq W ∧ GoldbachEventual := by
  have hId := concrete_eventual_identities hz hW
  obtain ⟨hMin, hQG⟩ := estimate_implies_min_and_qg hId hEst
  exact ⟨hMin, hQG, qg_implies_goldbachEventual hW hQG⟩

/-- BL1 (`eta > 0`) reaches QG but not MIN: sequence form
(reuse of Statements.bl1_implies_quantitative).  The gap
between BL1 and Form5 is exactly `eta > 1` vs `eta > 0`. -/
theorem bl1_implies_qg {L R G S W : Nat → Rat}
    (hId : Identities L R G S W) (hBL1 : BL1Statement L R W) :
    QG G W :=
  DyasStatements.bl1_implies_quantitative hId hBL1

/-- Liouville-limit form (reuse of Statements.min_of_liouville_
limit): if `L/W → l < 0` then MIN with margin `-l/2`.  The
limit (heuristic value `-0.20257`) is OPEN/HEURISTIC; only the
conditional step is proved.  Limit form of the identity itself:
LiouvilleLimit.tendsto_G_div_W. -/
theorem min_of_liouville_limit' {L W : Nat → Rat} {l : Rat}
    (hl : l < 0) (hW : ∀ N, 0 < W N)
    (hlim : LiouvilleLimitStatement L W l) : MIN L W :=
  DyasStatements.min_of_liouville_limit hl hW hlim

#check @DyasLiouville.tendsto_G_div_W
#check @DyasLiouville.eventually_G_ge_of_tendsto
#check @DyasLiouville.goldbach_of_BL1

/-! ## 5. The five forms (objective-attempt.md §7, lines 232-239)

Each form is a `Prop` hypothesis, never asserted.  Sufficiency
for MIN is proved for all five; converses only where stated. -/

/-- Form (i): MIN itself, uniform one-sided bound.  The target. -/
def Form1 (L W : Nat → Rat) : Prop := MIN L W

/-- Form (ii): one-sided spectral/minor-arc error against an
identified main term — the canonical Estimate, existentially
packaged.  OPEN. -/
def Form2 (L W : Nat → Rat) : Prop :=
  ∃ main E : Nat → Rat, ∃ kappa c : Rat, Estimate L main E W kappa c

/-- Form (iii): fourth-moment window form.  For every large even
`N` there is a window `fs` of normalised values containing
`L N / W N`, with mean `mu ≤ -m` (mean located) and normalised
one-sided fourth moment below the one-exception threshold
`(m-c)^4 / |fs|`.  The analytic content — `mu4 << x^(-1-eta)`
on dyadic windows plus the mean bound — is exactly this
hypothesis; the finite step to pointwise is proved below via
FourthMoment.window_all_le_of_mu4plus_lt.  OPEN. -/
def Form3 (L W : Nat → Rat) : Prop :=
  ∃ m c : Rat, 0 < c ∧ c < m ∧ ∃ N0 : Nat,
    ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      ∃ fs : List Rat, ∃ mu : Rat,
        (fs.length : Rat) * mu = DyasFourthMoment.sumRat fs
          ∧ mu ≤ -m ∧ c < m ∧ 0 < fs.length
          ∧ DyasFourthMoment.mu4plus mu fs
              < (m - c) ^ 4 / (fs.length : Rat)
          ∧ L N / W N ∈ fs ∧ 0 < W N

/-- Form (iv): FI axiom (B) band form.  `L = B1 + B2`, evaluated
band `B1 ≤ -κW`, FI-controlled band `B2 ≤ (κ-c)W`, eventually.
Interface shape only; FI(B) for `a_m = 1_{N-m prime}` is not
formalised.  OPEN. -/
def Form4 (L W : Nat → Rat) : Prop :=
  ∃ B1 B2 : Nat → Rat, ∃ kappa c : Rat,
    0 < c ∧ c < kappa ∧ (∀ N, L N = B1 N + B2 N)
      ∧ MainTermBound B1 W kappa ∧ ErrorEstimate B2 W (kappa - c)

/-- Form (v): `L ≤ (1-eta)R` with `eta > 1`, plus `R ≥ c'W`,
eventually.  Strictly stronger than BL1 (`eta > 0`).  OPEN. -/
def Form5 (L R W : Nat → Rat) : Prop :=
  ∃ eta c' : Rat, 1 < eta ∧ 0 < c' ∧ ∃ N0 : Nat,
    ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      L N ≤ (1 - eta) * R N ∧ c' * W N ≤ R N

theorem form1_implies_min {L W : Nat → Rat} (h : Form1 L W) :
    MIN L W := h

theorem min_implies_form1 {L W : Nat → Rat} (h : MIN L W) :
    Form1 L W := h

theorem form2_implies_min {L W : Nat → Rat} (h : Form2 L W) :
    MIN L W := by
  obtain ⟨main, E, kappa, c, hEst⟩ := h
  exact estimate_implies_min hEst

/-- Form3 → MIN: the finite mu4 window step, pointwise at each
large even `N` (window covering is part of the hypothesis). -/
theorem form3_implies_min {L W : Nat → Rat} (h : Form3 L W) :
    MIN L W := by
  obtain ⟨m, c, hc, -, N0, hwin⟩ := h
  refine ⟨c, hc, N0, fun N hN hev => ?_⟩
  obtain ⟨fs, mu, hlen, hmean, hcm, hposlen, hmu4, hMem, hW⟩ :=
    hwin N hN hev
  have hle := DyasFourthMoment.window_all_le_of_mu4plus_lt
    hlen hmean hcm hposlen hmu4 (L N / W N) hMem
  have hWne : W N ≠ 0 := by grind
  have hmul : 0 ≤ (-c - L N / W N) * W N :=
    Rat.mul_nonneg (by grind) (by grind)
  have heq : (-c - L N / W N) * W N = -c * W N - L N := by grind
  grind

theorem form4_implies_min {L W : Nat → Rat} (h : Form4 L W) :
    MIN L W := by
  obtain ⟨B1, B2, kappa, c, hc, -, hdecomp, hB1, hB2⟩ := h
  exact DyasStatements.min_of_main_add_error hc hdecomp hB1 hB2

/-- Form4 ⟺ Form2 at the Lean interface (repackaging only).
This is NOT analytic equivalence: what FI(B) would supply —
the band evaluation producing `B1, B2` — is not formalised. -/
theorem form4_iff_form2 {L W : Nat → Rat} :
    Form4 L W ↔ Form2 L W := by
  constructor
  · rintro ⟨B1, B2, kappa, c, hc, hck, hdecomp, hB1, hB2⟩
    exact ⟨B1, B2, kappa, c, hc, hck, hdecomp, hB1, hB2⟩
  · rintro ⟨main, E, kappa, c, hc, hck, hdecomp, hmain, hE⟩
    exact ⟨main, E, kappa, c, hc, hck, hdecomp, hmain, hE⟩

/-- Form5 → MIN with margin `(eta-1)·c'`
(reuse of MinimumTheorem.eta_gt_one_implies_min pointwise). -/
theorem form5_implies_min {L R W : Nat → Rat} (h : Form5 L R W) :
    MIN L W := by
  obtain ⟨eta, c', heta, hc', N0, hbound⟩ := h
  refine ⟨(eta - 1) * c', Rat.mul_pos (by grind) hc', N0,
    fun N hN hev => ?_⟩
  obtain ⟨hL, hR⟩ := hbound N hN hev
  exact DyasMinimum.eta_gt_one_implies_min heta hR hL

/-- All five forms suffice for MIN, hence (with eventual
identities) for QG, and concretely for an eventual Goldbach
pair.  Sufficiency is proved; no form is asserted. -/
theorem five_forms_sufficient {L R W : Nat → Rat} :
    (Form1 L W → MIN L W) ∧ (Form2 L W → MIN L W)
      ∧ (Form3 L W → MIN L W) ∧ (Form4 L W → MIN L W)
      ∧ (Form5 L R W → MIN L W) :=
  ⟨form1_implies_min, form2_implies_min, form3_implies_min,
    form4_implies_min, form5_implies_min⟩

/-! ### Converses, with side inputs explicit -/

/-- Margin shrinking: a MIN margin can always be taken below
any given `kappa > 0` (at positive scale).  Elementary; this is
what lets MIN feed Form2 at the identified `kappa`. -/
theorem exists_margin_below {c kappa : Rat}
    (hc : 0 < c) (hk : 0 < kappa) :
    ∃ c', 0 < c' ∧ c' < kappa ∧ c' ≤ c := by
  refine ⟨c * kappa / (2 * (c + kappa)), ?_, ?_, ?_⟩
  · rw [Rat.lt_div_iff (by grind : (0 : Rat) < 2 * (c + kappa))]
    have h1 : 0 < c * kappa := Rat.mul_pos hc hk
    grind
  · rw [Rat.div_lt_iff (by grind : (0 : Rat) < 2 * (c + kappa))]
    have h3 : 0 < kappa * (c + 2 * kappa) :=
      Rat.mul_pos hk (by grind)
    grind
  · by_cases h : c * kappa / (2 * (c + kappa)) ≤ c
    · exact h
    · exfalso
      have hlt : c < c * kappa / (2 * (c + kappa)) := by grind
      rw [Rat.lt_div_iff (by grind : (0 : Rat) < 2 * (c + kappa))]
        at hlt
      have heq : c * (2 * (c + kappa))
          = 2 * (c * c) + 2 * (c * kappa) := by grind
      have hcc : 0 < c * c := Rat.mul_pos hc hc
      have hck : 0 < c * kappa := Rat.mul_pos hc hk
      grind

/-- **MIN → Form2 modulo main-term identification**: given a
two-sided main term (`-κW ≤ main ≤ -κW` eventually, `κ > 0`,
`W > 0`), MIN at any margin yields the Estimate with
`E := L - main` at some margin `c' < κ`.  So Form2 is
equivalent in strength to MIN modulo the main term — a
relocation, not a weakening.  The main-term identification is
analytic input, not asserted. -/
theorem min_implies_form2_of_main {L main W : Nat → Rat}
    {kappa : Rat} (hk : 0 < kappa) (hW : ∀ N, 0 < W N)
    (hmainUp : MainTermBound main W kappa)
    (hmainLo : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ main N)
    (hMin : MIN L W) : Form2 L W := by
  obtain ⟨c, hc, N0, h⟩ := hMin
  obtain ⟨c', hc'pos, hc'kappa, hc'c⟩ := exists_margin_below hc hk
  obtain ⟨N1, hLo⟩ := hmainLo
  refine ⟨main, fun N => L N - main N, kappa, c',
    hc'pos, hc'kappa, fun N => by grind, hmainUp, ?_⟩
  refine ⟨max N0 N1, fun N hN hev => ?_⟩
  have hle := h N (Nat.le_trans (Nat.le_max_left N0 N1) hN) hev
  have hlo := hLo N (Nat.le_trans (Nat.le_max_right N0 N1) hN) hev
  have hWn := hW N
  have hshrink : c' * W N ≤ c * W N := by
    have := Rat.mul_nonneg (show (0 : Rat) ≤ c - c' by grind)
      (show (0 : Rat) ≤ W N by grind)
    grind
  have heq : (kappa - c') * W N = kappa * W N - c' * W N := by
    grind
  grind

/-- **MIN → Form5 modulo rough-count control**: given
`c'W ≤ R ≤ KW` eventually (`K > 0`, `W > 0`, `R ≥ 0`), MIN
yields Form5 with `eta = 1 + c/K > 1`
(reuse of MinimumTheorem.min_implies_eta_gt_one pointwise).
The `R ≍ W` control is analytic input, not asserted. -/
theorem min_implies_form5_of_R_bounds {L R W : Nat → Rat}
    {c' K : Rat} (hc' : 0 < c') (hK : 0 < K)
    (hW : ∀ N, 0 < W N)
    (hR : ∃ N1 : Nat, ∀ N : Nat, N1 ≤ N → N % 2 = 0 →
      c' * W N ≤ R N ∧ R N ≤ K * W N ∧ 0 ≤ R N)
    (hMin : MIN L W) : Form5 L R W := by
  obtain ⟨c, hc, N0, h⟩ := hMin
  obtain ⟨N1, hRb⟩ := hR
  refine ⟨1 + c / K, c', ?_, hc', max N0 N1, fun N hN hev => ?_⟩
  · have hdiv : 0 < c / K := by
      rw [Rat.lt_div_iff hK]; grind
    grind
  · have hle := h N (Nat.le_trans (Nat.le_max_left N0 N1) hN) hev
    obtain ⟨hRlo, hRhi, hR0⟩ :=
      hRb N (Nat.le_trans (Nat.le_max_right N0 N1) hN) hev
    have hdK : c / K * K ≤ c := by
      have hKne : K ≠ 0 := by grind
      have heq : c / K * K = c := by grind
      grind
    obtain ⟨hEta, -⟩ := DyasMinimum.min_implies_eta_gt_one
      (d := c / K) (K := K) (W := W N)
      (by rw [Rat.lt_div_iff hK]; grind) (hW N) hR0 hRhi hdK hle
    exact ⟨hEta, hRlo⟩

/-- **MIN ⟺ Form5 modulo `R ≍ W`**: the honest equivalence
statement for form (v).  Both directions proved above; the
rough-count control is the explicit side input. -/
theorem min_iff_form5_of_R_bounds {L R W : Nat → Rat}
    {c' K : Rat} (hc' : 0 < c') (hK : 0 < K)
    (hW : ∀ N, 0 < W N)
    (hR : ∃ N1 : Nat, ∀ N : Nat, N1 ≤ N → N % 2 = 0 →
      c' * W N ≤ R N ∧ R N ≤ K * W N ∧ 0 ≤ R N) :
    MIN L W ↔ Form5 L R W :=
  ⟨min_implies_form5_of_R_bounds hc' hK hW hR, form5_implies_min⟩

/-! ## 6. Twist and LP no-go (finite shadows)

Analytic statements (Type-I ceiling at any level, literal twist
remainders, LP duality optimum `2.6406W`) are PROVED-for-abstract
-class / MODEL / HEURISTIC per ../objective-attempt.md §6 and are
NOT formalised.  What is formalised: the twist value violates
every margin, Type-I/profile data is blind, and the coefficient
LP domination lemma in finite form. -/

/-- MIN fails at the twist value `L' = +0.9152·W` for every
margin `c > 0`, `W > 0`.  Any argument whose inputs hold in the
twist model and which concludes MIN is therefore unsound; a
valid proof must use an input false there (parity-sensitive
cancellation).  Finite shadow; cf. Directive15.min_false_at_twist. -/
theorem min_false_at_twist {W c : Rat} (hW : 0 < W) (hc : 0 < c) :
    ¬ twistProxy * W ≤ -c * W := by
  intro h
  have h1 : 0 < twistProxy * W :=
    Rat.mul_pos (by unfold twistProxy; grind) hW
  have h2 : -c * W < 0 := by
    have := Rat.mul_pos hc hW
    grind
  grind

/-- The Estimate error bound also fails at the twist: with main
term `-κW` at the proxy `κ = 0.20257`, the twist error is
`(0.9152 + 0.20257)W = 1.11777W`, strictly above every
admissible allowance `(κ-c)W`, `c > 0`.  The gap is sign, not
size: provable `|L| ≤ 2.6406W` does not separate `+0.9152W`
from `-cW`. -/
theorem estimate_error_false_at_twist {W c : Rat}
    (hW : 0 < W) (hc : 0 < c) :
    ¬ (twistProxy + kappaProxy) * W ≤ (kappaProxy - c) * W := by
  intro h
  have hgap : 0 < (twistProxy + c) * W :=
    Rat.mul_pos (by unfold twistProxy; grind) hW
  have heq1 : (twistProxy + kappaProxy) * W
      = twistProxy * W + kappaProxy * W := by grind
  have heq2 : (kappaProxy - c) * W
      = kappaProxy * W - c * W := by grind
  have heq3 : (twistProxy + c) * W
      = twistProxy * W + c * W := by grind
  grind

/-- Abstract twist test (logic): inputs true in a model where
the conclusion fails cannot validly imply the conclusion. -/
theorem twist_test {inputs conclusion : Prop}
    (harg : inputs → conclusion) (hin : inputs)
    (hout : ¬ conclusion) : False :=
  hout (harg hin)

/-- Type-I/profile blindness (reuse of
RouteFragments.parity_indistinguishable): the prime `11` and
the semiprime `121 = 11²` have identical small-divisor profiles
at level `7`, so no profile statistic separates them.  Finite
shadow of the parity barrier. -/
theorem typeI_profile_blind {α : Type} (f : List Bool → α) :
    f (DyasRoutes.profile [2, 3, 5, 7] 11)
      = f (DyasRoutes.profile [2, 3, 5, 7] 121) :=
  DyasRoutes.parity_indistinguishable f

/-- Method-class impossibility shape (reuse of
Statements.method_class_cannot_prove): a method invariant under
a sign-flipping transformation cannot compute the target. -/
theorem method_class_cannot_prove' {α : Type} {obs : α → α}
    {method target : α → Rat} {x : α}
    (hblind : ∀ y, method (obs y) = method y)
    (hflip : target (obs x) ≠ target x) :
    ¬ ∀ y, method y = target y :=
  DyasStatements.method_class_cannot_prove hblind hflip

/-! ### Coefficient-objective LP domination (objective-novel §1.1)

Finite form.  Masses `G, S, Oth ≥ 0` (prime / rough-semiprime /
other complements), objective `O_c = -cG·G + cS·S + cO·Oth`,
target `L = S - G`. -/

/-- The coefficient-weighted objective, finite form. -/
def coeffObjective (cG cS cO G S Oth : Rat) : Rat :=
  -cG * G + cS * S + cO * Oth

/-- Exact excess identity: `O_c - L = (1-cG)G + (cS-1)S + cO·Oth`.
Domination, margin loss and equality cases all read off this. -/
theorem coeffObjective_sub_L (cG cS cO G S Oth : Rat) :
    coeffObjective cG cS cO G S Oth - (S - G)
      = (1 - cG) * G + (cS - 1) * S + cO * Oth := by
  unfold coeffObjective; grind

/-- Sufficiency: domination coefficients `cG ≤ 1`, `cS ≥ 1`,
`cO ≥ 0` give `O_c ≥ L` on nonnegative masses, so
`O_c ≤ -cW` implies MIN at that point with the same margin. -/
theorem coeffObjective_ge_L {cG cS cO G S Oth : Rat}
    (hcG : cG ≤ 1) (hcS : 1 ≤ cS) (hcO : 0 ≤ cO)
    (hG : 0 ≤ G) (hS : 0 ≤ S) (hO : 0 ≤ Oth) :
    S - G ≤ coeffObjective cG cS cO G S Oth := by
  have h1 : 0 ≤ (1 - cG) * G :=
    Rat.mul_nonneg (by grind) hG
  have h2 : 0 ≤ (cS - 1) * S :=
    Rat.mul_nonneg (by grind) hS
  have h3 : 0 ≤ cO * Oth := Rat.mul_nonneg hcO hO
  have heq := coeffObjective_sub_L cG cS cO G S Oth
  grind

theorem min_of_coeffObjective {cG cS cO G S Oth c W : Rat}
    (hcG : cG ≤ 1) (hcS : 1 ≤ cS) (hcO : 0 ≤ cO)
    (hG : 0 ≤ G) (hS : 0 ≤ S) (hO : 0 ≤ Oth)
    (hObj : coeffObjective cG cS cO G S Oth ≤ -c * W) :
    S - G ≤ -c * W :=
  Rat.le_trans (coeffObjective_ge_L hcG hcS hcO hG hS hO) hObj

/-- Equality case: under domination coefficients, `O_c = L`
iff each excess term vanishes — margin is lost exactly where a
coefficient is strict on positive mass.  (Heuristic-density
version: equality iff `cG = 1`, `cS = 1`, `cO = 0` a.e. on the
respective densities; HEURISTIC, text-only.) -/
theorem coeffObjective_eq_L_iff {cG cS cO G S Oth : Rat}
    (hcG : cG ≤ 1) (hcS : 1 ≤ cS) (hcO : 0 ≤ cO)
    (hG : 0 ≤ G) (hS : 0 ≤ S) (hO : 0 ≤ Oth) :
    coeffObjective cG cS cO G S Oth = S - G
      ↔ (1 - cG) * G = 0 ∧ (cS - 1) * S = 0 ∧ cO * Oth = 0 := by
  have h1 : 0 ≤ (1 - cG) * G := Rat.mul_nonneg (by grind) hG
  have h2 : 0 ≤ (cS - 1) * S := Rat.mul_nonneg (by grind) hS
  have h3 : 0 ≤ cO * Oth := Rat.mul_nonneg hcO hO
  have heq := coeffObjective_sub_L cG cS cO G S Oth
  constructor
  · intro h; grind
  · rintro ⟨ha, hb, hc⟩; grind

/-- Necessity, LP countermodels (normalised form): each violated
domination coefficient admits nonnegative masses with
`O_c < 0 < L` (or `O_c < 0 = L` for `cO`), so coefficient logic
alone cannot imply MIN.  Unnormalised band version
(../objective-novel.md §1.1) is text-only. -/
theorem coeff_necessity_cS {cS : Rat} (hcS : cS < 1) :
    ∃ G S : Rat, 0 ≤ G ∧ 0 ≤ S
      ∧ coeffObjective 1 cS 0 G S 0 < 0 ∧ 0 < S - G := by
  by_cases hpos : 0 < cS
  · refine ⟨1, (1 + 1 / cS) / 2, by grind, ?_, ?_, ?_⟩
    · have hdiv : 0 < 1 / cS := by
        rw [Rat.lt_div_iff hpos]; grind
      grind
    · unfold coeffObjective
      have hne : cS ≠ 0 := by grind
      have heq : cS * ((1 + 1 / cS) / 2) = (cS + 1) / 2 := by
        grind
      grind
    · have hdiv : 1 < 1 / cS := by
        rw [Rat.lt_div_iff hpos]; grind
      grind
  · refine ⟨1, 2, by grind, by grind, ?_, by grind⟩
    unfold coeffObjective; grind

theorem coeff_necessity_cG {cG : Rat} (hcG : 1 < cG) :
    ∃ G S : Rat, 0 ≤ G ∧ 0 ≤ S
      ∧ coeffObjective cG 1 0 G S 0 < 0 ∧ 0 < S - G := by
  refine ⟨1, (1 + cG) / 2, by grind, by grind, ?_, by grind⟩
  unfold coeffObjective; grind

theorem coeff_necessity_cO {cO : Rat} (hcO : cO < 0) :
    ∃ Oth : Rat, 0 ≤ Oth
      ∧ coeffObjective 1 1 cO 0 0 Oth < 0 ∧ (0 : Rat) - 0 = 0 := by
  refine ⟨1, by grind, ?_, by grind⟩
  unfold coeffObjective; grind

/-- Multi-scale cap, finite convex shadow: any convex
combination of scale bounds each `≥ K·W` is `≥ K·W`.  With
`K = 2.6406` this is the shape of the LP-duality cap (Type-I
totals + switching cannot beat the trivial bound; dual
certificate `δ_{α=1/3}`) — the analytic LP is MODEL/text-only,
only this convexity step is formalised. -/
theorem convex_combination_cap {w1 w2 B1 B2 K W : Rat}
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) (hw : w1 + w2 = 1)
    (hB1 : K * W ≤ B1) (hB2 : K * W ≤ B2) :
    K * W ≤ w1 * B1 + w2 * B2 := by
  have h1 : 0 ≤ w1 * (B1 - K * W) :=
    Rat.mul_nonneg hw1 (by grind)
  have h2 : 0 ≤ w2 * (B2 - K * W) :=
    Rat.mul_nonneg hw2 (by grind)
  have heq1 : w1 * (B1 - K * W) = w1 * B1 - w1 * (K * W) := by
    grind
  have heq2 : w2 * (B2 - K * W) = w2 * B2 - w2 * (K * W) := by
    grind
  have heq3 : w1 * (K * W) + w2 * (K * W) = K * W := by
    have : w1 * (K * W) + w2 * (K * W) = (w1 + w2) * (K * W) := by
      grind
    rw [this, hw]; grind
  grind

/-! ## 7. Finite shadow: VERIFIED-TO-BOUND, never universal -/

/-- Concrete values at `N = 100, z = 4` and `N = 30, z = 3` by
kernel computation: `(R, G, S, 𝔏) = (8, 6, 2, -4)` and
`(4, 3, 1, -2)`, each satisfying `R = G + S`, `𝔏 = S - G`.
Finite shadow only; the sampled verification to `10^9`
(worst sampled `𝔏/W = -0.24258`, ../objective-attempt.md §5)
is VERIFIED-TO-BOUND compute, text-only here. -/
theorem finite_shadow_values :
    DyasLiouville.R 100 4 = 8 ∧ DyasLiouville.G 100 = 6
      ∧ DyasLiouville.S 100 4 = 2
      ∧ DyasLiouville.Lscript 100 4 = -4
      ∧ DyasLiouville.R 30 3 = 4 ∧ DyasLiouville.G 30 = 3
      ∧ DyasLiouville.S 30 3 = 1
      ∧ DyasLiouville.Lscript 30 3 = -2 := by
  decide

/-- Verified-to-bound does not imply universal (reuse of
Statements.verified_to_bound_not_universal): no finite check,
at `10^9` or anywhere, closes MIN or Goldbach. -/
theorem verified_to_bound_not_universal' :
    ∃ P : Nat → Prop, ∃ B : Nat,
      VerifiedToBound P B ∧ ¬ ∀ N : Nat, N % 2 = 0 → P N :=
  DyasStatements.verified_to_bound_not_universal

/-- Averaged does not imply pointwise (reuse of
Statements.averaged_not_pointwise): the quantifier gap behind
every almost-all result. -/
theorem averaged_not_pointwise' :
    ∃ fs : List Rat,
      (fs.foldr (· + ·) 0) / (fs.length : Rat) ≤ -1
        ∧ ∃ f ∈ fs, 0 < f :=
  DyasStatements.averaged_not_pointwise

/-! ## 8. Axiom audit (headline theorems; expected: standard
    axioms only — propext, Classical.choice, Quot.sound — or
    subsets/none; no sorryAx) -/

#print axioms constants_audit
#print axioms concrete_identities
#print axioms concrete_eventual_identities
#print axioms estimate_implies_min
#print axioms min_implies_qg
#print axioms qg_implies_goldbachEventual
#print axioms estimate_implies_min_and_qg
#print axioms concrete_estimate_implies_goldbach
#print axioms five_forms_sufficient
#print axioms form3_implies_min
#print axioms form4_iff_form2
#print axioms form5_implies_min
#print axioms min_implies_form2_of_main
#print axioms min_implies_form5_of_R_bounds
#print axioms min_iff_form5_of_R_bounds
#print axioms min_false_at_twist
#print axioms estimate_error_false_at_twist
#print axioms coeffObjective_ge_L
#print axioms coeffObjective_eq_L_iff
#print axioms coeff_necessity_cS
#print axioms coeff_necessity_cG
#print axioms coeff_necessity_cO
#print axioms convex_combination_cap
#print axioms finite_shadow_values
#print axioms verified_to_bound_not_universal'

end DyasFrontDoor
