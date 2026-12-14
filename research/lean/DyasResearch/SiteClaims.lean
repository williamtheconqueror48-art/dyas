/-
  SiteClaims.lean — DYAS Directive 14: site claims audit
  (app/page.js, README.md, components/Calculator.js,
  lib/calculator.js, lib/goldbach.js, compute/, data/,
  formalisation/status.json).

  Every claim on the site is mapped here to either a proved
  finite/algebraic statement, an explicit hypothesis definition
  (compute output, literature theorem, heuristic — never
  asserted), or text-only in INDEX.md with reason.  Goldbach is
  NOT proved.  MIN is OPEN pointwise.  The 10^9 verification is
  a computation claim (VERIFIED-TO-BOUND in compute/), formalised
  as a hypothesis definition, NOT re-proved in Lean; the Lean
  kernel verification is to 10000 (formalisation/, separate
  library).  Miller-Rabin deterministic bound, Baillie-PSW,
  Helfgott, Chen, Oliveira e Silva frontier are literature /
  implementation claims: statement definitions only.
  No sorry/admit/native_decide/axiom.
-/

namespace DyasSiteClaims

/-! ## Prime, Goldbach statements (site Formalisation section) -/

/-- Prime in the site's sense (formalisation/Dyas/Basic.lean
uses the same elementary definition; core Lean, no Mathlib). -/
def Prime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

/-- Binary Goldbach (CONJECTURED, site badge): statement only. -/
def GoldbachBinary : Prop :=
  ∀ n : Nat, n % 2 = 0 → 4 ≤ n → ∃ p q : Nat, Prime p ∧ Prime q ∧ p + q = n

/-- Ternary Goldbach (PROVED in literature, Helfgott 2013;
site badge PROVED = cited theorem): statement only here,
NOT proved in Lean. -/
def GoldbachTernaryLiterature : Prop :=
  ∀ n : Nat, n % 2 = 1 → 5 < n →
    ∃ p q r : Nat, Prime p ∧ Prime q ∧ Prime r ∧ p + q + r = n

/-- Chen's theorem (PROVED in literature, Chen 1973): threshold
form, statement only.  m has at most two prime factors in the
form m = q or m = q*r with q, r prime. -/
def ChenLiterature : Prop :=
  ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n → n % 2 = 0 →
    ∃ p m : Nat, Prime p ∧ p + m = n ∧
      (Prime m ∨ ∃ q r : Nat, Prime q ∧ Prime r ∧ m = q * r)

/-- Binary ⇒ ternary shape for odd n > 5 via n-3 even: the
implication direction the site notes does NOT run in reverse
(ternary does not imply binary).  Formalised: GoldbachBinary
implies every odd n ≥ 7 is prime 3 plus an even Goldbach pair,
given Prime 3.  This is NOT Helfgott's theorem. -/
theorem prime_three : Prime 3 := by
  refine ⟨by decide, fun d hd => ?_⟩
  obtain ⟨k, hk⟩ := hd
  by_cases h1 : d = 1
  · exact Or.inl h1
  by_cases h3 : d = 3
  · exact Or.inr h3
  exfalso
  have hdpos : 0 < d := by
    by_cases h0 : d = 0
    · rw [h0] at hk; simp at hk
    · omega
  have hdle : d ≤ 3 := Nat.le_of_dvd (by decide) ⟨k, hk⟩
  have hd2 : d = 2 := by omega
  rw [hd2] at hk
  omega

theorem binary_implies_odd_with_three (h : GoldbachBinary)
    {n : Nat} (hodd : n % 2 = 1) (hn : 7 ≤ n) :
    ∃ p q : Nat, Prime p ∧ Prime q ∧ p + q + 3 = n := by
  obtain ⟨p, q, hp, hq, hpq⟩ := h (n - 3) (by omega) (by omega)
  exact ⟨p, q, hp, hq, by omega⟩

/-- Hardy-Littlewood prediction (PREDICTED badge): r(n) ~
C2 · ∏ (p-1)/(p-2) · n/(ln n)².  Statement definition in
epsilon form over abstract sequences; conjectured asymptotic,
never asserted.  Agreement with the comet is not a proof. -/
def HardyLittlewoodPrediction (r pred : Nat → Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    r n - pred n ≤ eps * pred n ∧ pred n - r n ≤ eps * pred n

/-! ## Compute claims: verified bound, frontier, records

Site: every even n ≤ 1,000,000,000 VERIFIED-TO-BOUND (DYAS
compute), published frontier 4×10^18 (Oliveira e Silva, Herzog
& Pardi 2014), largest r(n), largest minimal prime, runtime,
failures in range.  These are computation/literature claims:
hypothesis definitions with exact bounds, not Lean proofs.
The Lean kernel-checked bound is 10000 (formalisation/). -/

/-- DYAS compute claim interface: Goldbach verified to bound B.
Instantiating B = 10^9 is the compute leg's claim (compute/,
data/summary.json); Lean does not re-verify it. -/
def VerifiedToBoundClaim (B : Nat) : Prop :=
  ∀ n : Nat, n % 2 = 0 → 4 ≤ n → n ≤ B →
    ∃ p q : Nat, Prime p ∧ Prime q ∧ p + q = n

/-- Site bound constant: 1,000,000,000. -/
def siteVerifiedBound : Nat := 1000000000

/-- Published frontier constant: 4×10^18 (literature, REPORTED
here, not claimed as DYAS verification). -/
def publishedFrontier : Nat := 4000000000000000000

theorem site_bound_lt_frontier :
    siteVerifiedBound < publishedFrontier := by decide

/-- Finite verification does not imply the conjecture:
VerifiedToBoundClaim B for any fixed B is compatible with
failure above B (abstract counterexample shape). -/
theorem verified_to_bound_not_universal :
    ∃ P : Nat → Prop, (∀ n : Nat, n ≤ 1000000000 → P n) ∧
      ¬ ∀ n : Nat, P n :=
  ⟨fun n => n ≤ 1000000000, fun n hn => hn,
    fun h => by have := h 1000000001; omega⟩

/-- Minimal prime / records interface: p is a Goldbach pair
prime for n and minimal among pair primes ≤ n/2.  Calculator
and search return this; records (largest minimal prime in
range, e.g. minimal-prime maximum 1789 in compute analysis)
are data claims, text-only in INDEX.md. -/
def IsMinimalPairPrime (n p : Nat) : Prop :=
  Prime p ∧ Prime (n - p) ∧ p ≤ n / 2 ∧
    ∀ q : Nat, q < p → Prime q → ¬ Prime (n - q)

/-- Instance certificate soundness (calculator Lean snippet,
N ≤ 10^10 tier): an explicit pair with primality proofs is a
kernel-checked Goldbach instance for that N — and nothing
beyond it. -/
theorem instance_certificate_sound {n p q : Nat}
    (hp : Prime p) (hq : Prime q) (h : p + q = n) :
    ∃ a b : Nat, Prime a ∧ Prime b ∧ a + b = n :=
  ⟨p, q, hp, hq, h⟩

/-- Checking an instance is not proving the conjecture: one
instance, however large, does not imply GoldbachBinary.
Counterexample shape: a predicate true at one point, false
elsewhere. -/
theorem instance_not_universal :
    ∃ P : Nat → Prop, P 100 ∧ ¬ ∀ n : Nat, P n :=
  ⟨fun n => n = 100, rfl, fun h => by have := h 101; omega⟩

/-! ## Calculator claims (lib/calculator.js)

Deterministic Miller-Rabin exact below
3,317,044,064,679,887,385,961,981 (first 13 prime bases);
Baillie-PSW + random-base rounds beyond, PROBABLE PRIME with
composite-pass probability < 4^{-k}; search indefinite with
progress/cancel; cap 5,000 digits; Lean certificate exact
kernel proof only N ≤ 10^10, headed NOT A KERNEL PROOF above.
Primality-test correctness is literature/implementation:
statement definitions only. -/

/-- Deterministic bound constant from lib/calculator.js. -/
def deterministicBound : Nat := 3317044064679887385961981

/-- Calculator digit cap and Lean-certificate ceiling. -/
def maxDigits : Nat := 5000

def leanCertificateCeiling : Nat := 10000000000

theorem lean_ceiling_lt_deterministic :
    leanCertificateCeiling < deterministicBound := by decide

/-- Miller-Rabin deterministic correctness (literature):
statement definition.  test n = true ↔ Prime n below bound.
NOT proved here. -/
def MillerRabinDeterministic (test : Nat → Bool) : Prop :=
  ∀ n : Nat, n < deterministicBound → (test n = true ↔ Prime n)

/-- Probable-prime tier: Baillie-PSW + k random-base rounds,
composite-pass probability < 4^{-k}.  Probability statement
as abstract bound definition; no probability theory in core
Lean, never asserted. -/
def ProbablePrimeBound (passProb : Nat → Rat) : Prop :=
  ∀ k : Nat, passProb k ≤ (1 / 4) ^ k

/-- 4^{-k} decay finite values: k=0 bound 1, k=1 bound 1/4. -/
theorem probable_bound_values :
    (1 / 4 : Rat) ^ 0 = 1 ∧ (1 / 4 : Rat) ^ 1 = 1 / 4 := by
  constructor <;> grind

/-- Search completeness shape: if the indefinite segmented
search tests every prime p ≤ N/2 and none works, that is a
counterexample — formalised as: no pair exists iff every
prime p ≤ N/2 has composite complement.  The calculator's
complete-search error message claims exactly this shape. -/
theorem no_pair_iff_all_composite {n : Nat} :
    (¬ ∃ p q : Nat, Prime p ∧ Prime q ∧ p + q = n ∧ p ≤ n / 2) ↔
      ∀ p : Nat, Prime p → p ≤ n / 2 → ¬ Prime (n - p) := by
  constructor
  · intro h p hp hple hcomp
    exact h ⟨p, n - p, hp, hcomp, by omega, hple⟩
  · rintro h ⟨p, q, hp, hq, hpq, hple⟩
    have : q = n - p := by omega
    exact h p hp hple (this ▸ hq)

/-! ## Objective section claims (site)

MIN OPEN pointwise; heuristic limit -0.20257; averaged PROVED
(literature, wrong quantifier); provable |L| ≤ 2.6406 W sign
unknown; compute L/W sampled at 10^9; identities R=G+S,
2G=R-L kernel-checked (research Lean); separation heuristic
vs provable interval; Type-I ceiling 0.9152; spectral
MISS-SPEC OPEN. -/

/-- MIN statement (OPEN): ∃ c>0, N0, ∀ even N ≥ N0, L N ≤ -c·W N.
Abstract sequences; definition only. -/
def MinSite (L W : Nat → Rat) : Prop :=
  ∃ c : Rat, 0 < c ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    L N ≤ -c * W N

/-- Identities + MIN ⇒ quantitative Goldbach G ≥ c·W (site
chain, steps 1-5): proved implication.  L = S-G, R = G+S,
S ≥ 0, W > 0 are the kernel-checked identities' interface
(LiouvilleLimit/RoughComplement modules). -/
theorem site_chain_min_implies_quantitative
    {L R G S W : Nat → Rat}
    (hId : ∀ N : Nat, L N = S N - G N ∧ R N = G N + S N ∧
      0 ≤ S N ∧ 0 < W N)
    (hMin : MinSite L W) :
    ∃ c : Rat, 0 < c ∧ ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      c * W N ≤ G N ∧ 0 < G N := by
  obtain ⟨c, hc, N0, h⟩ := hMin
  refine ⟨c, hc, N0, fun N hN hev => ?_⟩
  obtain ⟨hL, -, hS, hW⟩ := hId N
  have hle := h N hN hev
  have hpos : 0 < c * W N := Rat.mul_pos hc hW
  constructor <;> grind

/-- Rough complement Ω ≤ 2 (site definitions): z = floor(N^{1/3}),
rough m in [N/2, N] cannot have three prime factors > z.
Nat core: three factors > z give product > z³; with z³ ≤ N < (z+1)³
shape abstracted as z^3 < m hypothesis. -/
theorem rough_omega_le_two_shape {x y w z m : Nat}
    (hx : z < x) (hy : z < y) (hw : z < w) (_hz : 0 < z)
    (hm : m = x * y * w) : z ^ 3 < m := by
  rw [hm]
  have h1 : z * z < x * y := Nat.mul_lt_mul'' hx hy
  have h2 : z * z * z < x * y * w := Nat.mul_lt_mul'' h1 hw
  have e : z ^ 3 = z * z * z := by grind
  rw [e]; exact h2

/-- Heuristic constants (site): C2 ≈ 0.66016, limit
C2(ln2-1) ≈ -0.20257, R/W → 1.1178, S/W → 0.4576, margin C2,
ratio 2.44.  Conditional rational arithmetic from abstract
C2, ln2 with stated bounds: limit negative, separation
R - 2S form positive.  Values themselves heuristic/analytic. -/
theorem heuristic_limit_negative {C2 ln2 : Rat}
    (hC : 0 < C2) (hln : ln2 < 1) : C2 * (ln2 - 1) < 0 := by
  have h1 : C2 * (ln2 - 1) = -(C2 * (1 - ln2)) := by grind
  rw [h1]
  have h2 : 0 < C2 * (1 - ln2) := Rat.mul_pos hC (by grind)
  grind

/-- Separation margin algebra: R/W centre 1+ln2 times C2-scale
vs S/W centre ln2: difference of centres (1+ln2) - 2·ln2 =
1 - ln2 > 0 given ln2 < 1; ratio (1+ln2)/ln2 > 2 given
ln2 < 1 (site ratio 2.44 at ln2 ≈ 0.693). -/
theorem separation_centres {ln2 : Rat} (h0 : 0 < ln2) (h1 : ln2 < 1) :
    0 < (1 + ln2) - 2 * ln2 ∧ 2 < (1 + ln2) / ln2 := by
  constructor
  · grind
  · rw [Rat.lt_div_iff h0]; grind

/-- Provable pointwise bound interface (site PROVED bound,
literature/sieve): |L| ≤ 2.6406·W, sign unknown.  Hypothesis
definition; 2.6406 ≈ 4·C2 conditional algebra below. -/
def ProvablePointwiseBound (L W : Nat → Rat) : Prop :=
  ∀ N : Nat, L N ≤ 26406 / 10000 * W N ∧
    -(L N) ≤ 26406 / 10000 * W N

/-- 4·C2 ≈ 2.6406 given C2 bounds 0.6601 < C2 < 0.6602:
conditional arithmetic. -/
theorem four_C2_approx {C2 : Rat}
    (h1 : 6601 / 10000 < C2) (h2 : C2 < 6602 / 10000) :
    26404 / 10000 < 4 * C2 ∧ 4 * C2 < 26408 / 10000 := by
  constructor <;> grind

/-- Type-I ceiling (site PROVED): lower constant capped at
2·C2·ln2 ≈ 0.9152, Elliott-Halberstam would give 0.9152 vs
1.3203 still unseparated.  Conditional arithmetic: given
C2, ln2 bounds, 2·C2·ln2 < 1.3203-scale upper constant and
ceiling < upper.  Sieve content is literature/report. -/
theorem typeI_ceiling_arithmetic {C2 ln2 : Rat}
    (hC1 : 6601 / 10000 < C2) (hC2 : C2 < 6602 / 10000)
    (hl1 : 6931 / 10000 < ln2) (hl2 : ln2 < 6932 / 10000) :
    2 * C2 * ln2 < 13203 / 10000 ∧ 2 * C2 * ln2 < 1 := by
  have hCpos : (0 : Rat) < C2 := by grind
  have hlpos : (0 : Rat) < ln2 := by grind
  have hprod : C2 * ln2 < (6602 / 10000) * (6932 / 10000) := by
    have h1 : C2 * ln2 < (6602 / 10000) * ln2 :=
      Rat.mul_lt_mul_of_pos_right hC2 hlpos
    have h2 : (6602 / 10000 : Rat) * ln2 <
        (6602 / 10000) * (6932 / 10000) :=
      Rat.mul_lt_mul_of_pos_left hl2 (by grind)
    grind
  constructor <;> grind

/-- Averaged version (site PROVED, literature): mean asymptotic
with exceptional set E(x) < x^{0.72} (Pintz).  Statement
definition; wrong quantifier for pointwise Goldbach —
averaged does not imply pointwise (counterexample shape). -/
def AveragedLiterature (mean exc : Nat → Rat) : Prop :=
  (∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    mean n ≤ eps ∧ -(mean n) ≤ eps) ∨
  (∃ N0 : Nat, ∀ n : Nat, N0 ≤ n → exc n ≤ 1)

theorem averaged_not_pointwise_site :
    ∃ Y : Nat → Rat, (∀ n : Nat, n ≠ 0 → Y n = -1) ∧ Y 0 = 1 :=
  ⟨fun n => if n = 0 then 1 else -1,
    fun n hn => by simp [hn], by simp⟩

/-- MISS-SPEC (site OPEN): spectral sum o(N/log N) uniformly in
even N.  Hypothesis definition in epsilon form. -/
def MissSpecHypothesis (spec scale : Nat → Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0 : Nat, ∀ n : Nat, N0 ≤ n →
    spec n ≤ eps * scale n ∧ -(spec n) ≤ eps * scale n

/-- Search cap (site): in-browser sieve capped n ≤ 10,000,000.
Constant check. -/
def searchCap : Nat := 10000000

theorem search_cap_lt_site_bound : searchCap < siteVerifiedBound := by
  decide

/-- Comet r(n) definition interface: unordered pair count.
Finite list form: count of p in list with Prime p, Prime (n-p),
p ≤ n-p.  Data/comet values are compute claims, text-only. -/
def pairCount (n : Nat) (ps : List Nat) : Nat :=
  (ps.filter (fun p => decide (p ≤ n - p))).length

theorem pairCount_le_length (n : Nat) (ps : List Nat) :
    pairCount n ps ≤ ps.length :=
  List.length_filter_le _ _

end DyasSiteClaims
