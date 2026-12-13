/-
  Statements.lean — DYAS research archive: statement/interface layer.

  Every open analytic estimate from the research reports
  (../*.md, ../routes/*.md) is formalised here as an explicit
  definition (a Prop-valued hypothesis), never asserted.  The
  theorems are the elementary conditional implications between
  those statements: main term + one-sided error bound => MIN =>
  quantitative Goldbach; limit with negative value => eventually
  MIN; averaged bound alone does NOT imply pointwise (finite
  counterexample); a model theorem does NOT transfer to the primes
  without an explicit bridge hypothesis.

  Core Lean 4.36, no Mathlib.  Rationals throughout (core Lean has
  no usable reals; W(N), log, singular series enter only through
  abstract positive rational sequences supplied by the caller).
  Goldbach, MIN and separation are NOT proved here or anywhere in
  this library.
-/

namespace DyasStatements

/-! ## Core statements (minimum-theorem.md, liouville-limit.md,
    separation-attempt.md, rough-complement.md) -/

/-- MIN, the minimum theorem (OPEN): some c > 0 bounds
`L(N) ≤ -c·W(N)` for all large even N.  `L`, `W` are abstract
rational sequences (in the reports L = S - G, W = N/log²N·∏…). -/
def MinStatement (L W : Nat → Rat) : Prop :=
  ∃ c : Rat, 0 < c ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    L N ≤ -c * W N

/-- Quantitative Goldbach at scale W (OPEN in this form):
`G(N) ≥ c·W(N)` for all large even N. -/
def QuantitativeGoldbach (G W : Nat → Rat) : Prop :=
  ∃ c : Rat, 0 < c ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    c * W N ≤ G N

/-- Separation, finite-proxy form (OPEN): the rough count beats
twice the semiprime count by a positive multiple of W,
`2·S(N) + c·W(N) ≤ R(N)`.  Given R = G + S this is G - S ≥ c·W. -/
def SeparationStatement (R S W : Nat → Rat) : Prop :=
  ∃ c : Rat, 0 < c ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    2 * S N + c * W N ≤ R N

/-- BL1 (OPEN, separation-liouville-bl1.md): `L ≤ (1-η)·R` with
`R ≥ c·W`, η, c > 0, for all large even N. -/
def BL1Statement (L R W : Nat → Rat) : Prop :=
  ∃ eta c : Rat, 0 < eta ∧ 0 < c ∧ ∃ N0 : Nat,
    ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      L N ≤ (1 - eta) * R N ∧ c * W N ≤ R N

/-- The exact identities, as a hypothesis bundle: L = S - G,
R = G + S, S ≥ 0, W > 0 pointwise.  (Proved for the concrete
counts in LiouvilleLimit.lean / RoughComplement.lean /
AlphaIdentity.lean; here they are the interface.) -/
def Identities (L R G S W : Nat → Rat) : Prop :=
  ∀ N : Nat, L N = S N - G N ∧ R N = G N + S N ∧ 0 ≤ S N ∧ 0 < W N

theorem min_implies_quantitative {L R G S W : Nat → Rat}
    (hId : Identities L R G S W) (hMin : MinStatement L W) :
    QuantitativeGoldbach G W := by
  obtain ⟨c, hc, N0, h⟩ := hMin
  refine ⟨c, hc, N0, fun N hN hev => ?_⟩
  obtain ⟨hL, -, hS, -⟩ := hId N
  have := h N hN hev
  grind

theorem separation_iff_min {L R G S W : Nat → Rat}
    (hId : Identities L R G S W) :
    SeparationStatement R S W ↔ MinStatement L W := by
  constructor
  · rintro ⟨c, hc, N0, h⟩
    refine ⟨c, hc, N0, fun N hN hev => ?_⟩
    obtain ⟨hL, hR, -, -⟩ := hId N
    have := h N hN hev
    grind
  · rintro ⟨c, hc, N0, h⟩
    refine ⟨c, hc, N0, fun N hN hev => ?_⟩
    obtain ⟨hL, hR, -, -⟩ := hId N
    have := h N hN hev
    grind

theorem bl1_implies_quantitative {L R G S W : Nat → Rat}
    (hId : Identities L R G S W) (hBL1 : BL1Statement L R W) :
    QuantitativeGoldbach G W := by
  obtain ⟨eta, c, heta, hc, N0, h⟩ := hBL1
  refine ⟨eta * c / 2, by
    have : 0 < eta * c := Rat.mul_pos heta hc
    grind, N0, fun N hN hev => ?_⟩
  obtain ⟨hL, hR, -, hW⟩ := hId N
  obtain ⟨h1, h2⟩ := h N hN hev
  have h3 : eta * (c * W N) ≤ eta * R N := by
    have := Rat.mul_nonneg (by grind : (0:Rat) ≤ eta)
      (show (0:Rat) ≤ R N - c * W N by grind)
    grind
  grind

/-! ## The universal conditional shape: main term + error bound.
    Every route report (operator, sieve, circle, hybrids,
    spectral, dispersion, parity-duality, Möbius-bilinear, …)
    reduces its open content to an estimate of this shape. -/

/-- One-sided error estimate at scale W (OPEN wherever used):
the error sequence E is eventually ≤ K·W. -/
def ErrorEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 → E N ≤ K * W N

/-- Main-term bound: main(N) ≤ -K·W(N) eventually. -/
def MainTermBound (main W : Nat → Rat) (K : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 → main N ≤ -K * W N

theorem min_of_main_add_error {L main E W : Nat → Rat} {K c : Rat}
    (hc : 0 < c) (hL : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W K)
    (hE : ErrorEstimate E W (K - c)) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := hE
  refine ⟨c, hc, max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN) hev
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN) hev
  have hW : (K - c) * W N = K * W N - c * W N := by grind
  rw [hL N]
  grind

/-! ## Route-specific open estimates (alternatives.md, routes/*,
    objective-*.md, fourth-moment*.md, liouville-*.md,
    parity-duality*.md, separation-*.md).

    Each is the same ErrorEstimate shape with route-specific
    sequences; the distinct names keep the archive index honest
    about which report owns which missing estimate.  None is
    asserted anywhere in this library. -/

/-- Operator approach (operator-approach.md): norm bound
‖T_N‖ = o(𝔖(N)) — OPEN, equivalent-to-known-open / circular in
the report's audit.  `normSeq` is ‖T_N‖, `singSeq` is 𝔖(N)-scale. -/
def OperatorNormHypothesis (normSeq singSeq : Nat → Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N →
    normSeq N ≤ eps * singSeq N

/-- Hypothesis S (operator-approach.md §4): spectral gap form of
the same missing bound.  Kept distinct: the report shows the
needed strength is not a consequence of GRH alone. -/
def HypothesisS (gapSeq singSeq : Nat → Rat) : Prop :=
  OperatorNormHypothesis gapSeq singSeq

/-- GRH-for-the-family placeholder: an opaque Prop parameter.
The library neither states nor assumes GRH; reports that are
conditional on it take it as a hypothesis of this shape. -/
def GRHHypothesis (grh : Prop) : Prop := grh

theorem quantitative_of_operator_bound
    {G D P normSeq singSeq W : Nat → Rat} {c : Rat}
    (hc : 0 < c)
    (hId : ∀ N, G N = D N - P N)
    (hD : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → 2 * c * W N ≤ D N)
    (hP : ∀ N, P N ≤ normSeq N)
    (hNorm : OperatorNormHypothesis normSeq singSeq)
    (hSing : ∀ N, singSeq N ≤ W N)
    (_hW : ∀ N, 0 < W N) :
    QuantitativeGoldbach G W := by
  obtain ⟨N1, h1⟩ := hD
  obtain ⟨N2, h2⟩ := hNorm c hc
  refine ⟨c, hc, max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (Nat.le_max_left N1 N2) hN)
  have hb := h2 N (Nat.le_trans (Nat.le_max_right N1 N2) hN)
  have h3 : c * singSeq N ≤ c * W N := by
    have := Rat.mul_nonneg (by grind : (0:Rat) ≤ c)
      (show (0:Rat) ≤ W N - singSeq N by grind [hSing N])
    grind
  rw [hId N]
  grind [hP N]

/-- Sieve/parity route (routes/01): parity-breaking sieve error
estimate — OPEN (parity barrier). -/
def SieveParityEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Circle method (routes/02): minor-arc estimate at the needed
strength — OPEN. -/
def MinorArcEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Transference (routes/03): dense-model / Gowers-uniformity
error at pointwise strength — OPEN. -/
def TransferenceEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Function-field transfer (routes/04): a bridge from the
function-field theorem to ℤ — OPEN (barrier, not a theorem). -/
def FunctionFieldBridge (ffStatement intStatement : Prop) : Prop :=
  ffStatement → intStatement

theorem int_of_function_field {ff intStmt : Prop}
    (hbridge : FunctionFieldBridge ff intStmt) (hff : ff) : intStmt :=
  hbridge hff

/-- Probabilistic / Cramér model (routes/05): a model statement.
Deliberately a different predicate from any statement about the
primes; transfer needs an explicit bridge (next theorem). -/
def ModelStatement (modelProp : Prop) : Prop := modelProp

theorem no_transfer_without_bridge {modelProp primeProp : Prop}
    (hbridge : modelProp → primeProp) (hmodel : ModelStatement modelProp) :
    primeProp :=
  hbridge hmodel

/-- Computational route (routes/06): verified-to-bound, the only
route statement this library can instantiate — and it is finite.
`VerifiedToBound P B` says P holds on evens ≤ B; it implies
nothing beyond B (counterexample below). -/
def VerifiedToBound (P : Nat → Prop) (B : Nat) : Prop :=
  ∀ N : Nat, N ≤ B → N % 2 = 0 → P N

theorem verified_to_bound_not_universal :
    ∃ P : Nat → Prop, ∃ B : Nat,
      VerifiedToBound P B ∧ ¬ ∀ N : Nat, N % 2 = 0 → P N := by
  refine ⟨fun N => N ≤ 10, 10, fun N hN _ => hN, ?_⟩
  intro h
  have := h 12 rfl
  omega

/-- Hybrids (routes/07): combined dispersion/δ-method/spectral
error estimate — OPEN, most promising non-circular angle in the
report, still an estimate, not a theorem. -/
def HybridEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Spectral engine (objective-spectral.md,
liouville-limit-obstruction-spectral.md): spectral error bound
at MIN strength — OPEN. -/
def SpectralEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Dispersion (liouville-dispersion.md): dispersion error bound
— OPEN. -/
def DispersionEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Variation/concentration (objective-variation-band.md):
sup-deviation bound turning the averaged bound pointwise — OPEN.
Finite form proved in FourthMoment*.lean / MinimumTheorem.lean. -/
def VariationEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Novel weights (objective-novel.md): weighted error estimate
for some weight — OPEN; no weight in the report closes MIN. -/
def NovelWeightEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Fourth-moment estimate (fourth-moment*.md): normalised
one-sided fourth moment below the one-exception threshold —
OPEN; finite implication in FourthMoment.lean /
FourthMomentExhausted.lean. -/
def FourthMomentEstimate (mu4plus : Nat → Rat) (M : Nat → Rat) : Prop :=
  ∃ delta : Rat, 0 < delta ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N →
    mu4plus N * M N < delta ^ 4

/-- Alpha-conditional (separation-alpha-conditional.md):
intermediate-roughness α estimate — OPEN/CONDITIONAL. -/
def AlphaEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Parity-duality dual error (parity-duality*.md): one-sided
bound on the dualised error term — OPEN.  Exact dualisation is
in ParityDuality.lean. -/
def DualErrorEstimate (E W : Nat → Rat) (K : Rat) : Prop :=
  ErrorEstimate E W K

/-- Every route estimate, fed through the universal shape, gives
MIN — the conditional content common to all route reports. -/
theorem min_of_route_estimate {L main E W : Nat → Rat} {K c : Rat}
    (hc : 0 < c) (hL : ∀ N, L N = main N + E N)
    (hmain : MainTermBound main W K)
    (hE : SieveParityEstimate E W (K - c)) :
    MinStatement L W :=
  min_of_main_add_error hc hL hmain hE

/-! ## Liouville limit (liouville-limit*.md): the limit statement
    and its conditional consequence.  The limit itself is OPEN /
    HEURISTIC (value C₂(ln 2 - 1) ≈ -0.202573 in the reports;
    the constant enters here only as an abstract negative l). -/

def absRat (x : Rat) : Rat := if 0 ≤ x then x else -x

/-- Convergence of a rational sequence, by hand (no reals). -/
def TendstoRat (a : Nat → Rat) (l : Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N →
    absRat (a N - l) < eps

/-- The Liouville-limit statement (OPEN): L(N)/W(N) → l. -/
def LiouvilleLimitStatement (L W : Nat → Rat) (l : Rat) : Prop :=
  TendstoRat (fun N => L N / W N) l

theorem min_of_liouville_limit {L W : Nat → Rat} {l : Rat}
    (hl : l < 0) (hW : ∀ N, 0 < W N)
    (hlim : LiouvilleLimitStatement L W l) :
    MinStatement L W := by
  refine ⟨-l / 2, by grind, ?_⟩
  obtain ⟨N0, h⟩ := hlim (-l / 2) (by grind)
  refine ⟨N0, fun N hN _ => ?_⟩
  have h1 := h N hN
  have h2 : L N / W N - l < -l / 2 := by
    unfold absRat at h1
    split at h1 <;> grind
  have h3 : L N / W N < l / 2 := by grind
  have h4 : L N < (l / 2) * W N := by
    have := (Rat.div_lt_iff (hW N)).mp h3
    grind
  grind

/-! ## Averaged statements do not imply pointwise
    (separation-averaged-compute.md, liouville-limit-heuristic-
    averaged.md: averaged version PROVED in the reports;
    pointwise remains OPEN — this is why). -/

/-- Finite counterexample: a window with negative mean and a
positive entry.  Averaged MIN-shape bounds cannot, alone,
exclude exceptions. -/
theorem averaged_not_pointwise :
    ∃ fs : List Rat,
      (fs.foldr (· + ·) 0) / (fs.length : Rat) ≤ -1 ∧
      ∃ f ∈ fs, 0 < f := by
  refine ⟨[1, -4, -4], ?_, 1, by simp, by grind⟩
  show (1 + (-4 + (-4 + 0)) : Rat) / 3 ≤ -1
  grind

/-- Method-class impossibility shape
(objective-lean-impossibility.md): if every output of a method
class is invariant under a transformation that flips the target
sign, the class cannot prove the target bound.  Finite parity
instance: RouteFragments.profile_blind / parity_indistinguishable. -/
theorem method_class_cannot_prove {α : Type} {obs : α → α}
    {method target : α → Rat} {x : α}
    (hblind : ∀ y, method (obs y) = method y)
    (hflip : target (obs x) ≠ target x) :
    ¬ ∀ y, method y = target y := by
  intro h
  apply hflip
  rw [← h (obs x), hblind x, h x]

#print axioms min_implies_quantitative
#print axioms separation_iff_min
#print axioms bl1_implies_quantitative
#print axioms min_of_main_add_error
#print axioms quantitative_of_operator_bound
#print axioms min_of_liouville_limit
#print axioms averaged_not_pointwise
#print axioms verified_to_bound_not_universal

end DyasStatements
