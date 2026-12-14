import DyasResearch.Directive09

/-
  Directive11.lean — Directive 11, Workstreams F/G
  (../directive11-C-implication-lean.md).

  Fourier/circle-method connection for the DYAS kernel:
  S_main(N) = sum_{q prime <= N/2} c_main(N-q) is a convolution,
  so on a finite grid Z/M it is exactly a discrete Fourier
  integral (orthogonality + aliasing, proved below over Gaussian
  rationals with orthogonality as an explicit hypothesis — the
  model is omega = exp(2*pi*i/M) in C; core Lean has no C, and
  the hypothesis is satisfiable, e.g. M = 4, omega = i, proved
  below).  Splitting the circle integral into major arcs, minor
  arcs, tail and square error, the conditional implication
  major + minor + tail + err => MIN is proved with constants,
  as is the converse: a one-sided minor-arc bound is equivalent
  to BIL-MAIN modulo a two-sided major-arc evaluation.
  Size-only minor-arc bounds (sup x L1, Cauchy-Schwarz L2)
  cannot certify the needed margin when the factor lower bounds
  multiply past it (arithmetic lemma below; the analytic sizes
  are in the report, labelled there).

  Established here: only exact finite/conditional algebra.
  The major-arc evaluation, the minor-arc estimate, BIL-MAIN,
  BIL-TAIL, MIN and Goldbach are NOT proved; analytic inputs
  enter only as explicit hypotheses, never asserted.
-/

namespace DyasDirective11

open DyasStatements DyasBilinearClosure

/-! ## Gaussian rationals (algebraic stand-in for C) -/

/-- Gaussian rationals `Rat × Rat`, componentwise addition,
complex multiplication.  Core Lean has no complex numbers;
this is the smallest ring in which the finite Fourier algebra
below is exact. -/
abbrev GQ := Rat × Rat

def gadd (x y : GQ) : GQ := (x.1 + y.1, x.2 + y.2)
def gmul (x y : GQ) : GQ :=
  (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)
def gzero : GQ := (0, 0)
def gone : GQ := (1, 0)
def embed (r : Rat) : GQ := (r, 0)

theorem gext {x y : GQ} (h1 : x.1 = y.1) (h2 : x.2 = y.2) :
    x = y := Prod.ext h1 h2

theorem gadd_assoc (a b c : GQ) :
    gadd (gadd a b) c = gadd a (gadd b c) := by
  apply gext <;> simp [gadd] <;> grind

theorem gadd_comm (a b : GQ) : gadd a b = gadd b a := by
  apply gext <;> simp [gadd] <;> grind

theorem gadd_zero (a : GQ) : gadd a gzero = a := by
  apply gext <;> simp [gadd, gzero] <;> grind

theorem zero_gadd (a : GQ) : gadd gzero a = a := by
  apply gext <;> simp [gadd, gzero] <;> grind

theorem gmul_assoc (a b c : GQ) :
    gmul (gmul a b) c = gmul a (gmul b c) := by
  apply gext <;> simp [gmul] <;> grind

theorem gmul_comm (a b : GQ) : gmul a b = gmul b a := by
  apply gext <;> simp [gmul] <;> grind

theorem gmul_one (a : GQ) : gmul a gone = a := by
  apply gext <;> simp [gmul, gone] <;> grind

theorem one_gmul (a : GQ) : gmul gone a = a := by
  apply gext <;> simp [gmul, gone] <;> grind

theorem gmul_zero (a : GQ) : gmul a gzero = gzero := by
  apply gext <;> simp [gmul, gzero] <;> grind

theorem zero_gmul (a : GQ) : gmul gzero a = gzero := by
  apply gext <;> simp [gmul, gzero] <;> grind

theorem gmul_gadd (a b c : GQ) :
    gmul a (gadd b c) = gadd (gmul a b) (gmul a c) := by
  apply gext <;> simp [gadd, gmul] <;> grind

theorem gadd_gmul (a b c : GQ) :
    gmul (gadd a b) c = gadd (gmul a c) (gmul b c) := by
  apply gext <;> simp [gadd, gmul] <;> grind

theorem embed_mul (r s : Rat) :
    gmul (embed r) (embed s) = embed (r * s) := by
  apply gext <;> simp [gmul, embed] <;> grind

theorem gmul_rearrange (a b c d e : GQ) :
    gmul (gmul (gmul a b) (gmul c d)) e
      = gmul (gmul a c) (gmul (gmul b d) e) := by
  apply gext <;> simp [gmul] <;> grind

/-- Powers in GQ. -/
def gpow (x : GQ) : Nat → GQ
  | 0 => gone
  | n + 1 => gmul (gpow x n) x

theorem gpow_succ (x : GQ) (n : Nat) :
    gpow x (n + 1) = gmul (gpow x n) x := rfl

theorem gpow_add (x : GQ) (a b : Nat) :
    gpow x (a + b) = gmul (gpow x a) (gpow x b) := by
  induction b with
  | zero => simp [gpow, gmul_one]
  | succ b ih =>
      have h : a + (b + 1) = (a + b) + 1 := by omega
      rw [h, gpow_succ, ih, gpow_succ, gmul_assoc]

theorem gpow_mul (x : GQ) (a b : Nat) :
    gpow (gpow x a) b = gpow x (a * b) := by
  induction b with
  | zero => simp [gpow]
  | succ b ih =>
      rw [gpow_succ, ih, Nat.mul_succ, gpow_add]

theorem gmul_gpow (x y : GQ) (k : Nat) :
    gpow (gmul x y) k = gmul (gpow x k) (gpow y k) := by
  induction k with
  | zero => simp [gpow, gmul_one]
  | succ k ih =>
      rw [gpow_succ, ih, gpow_succ, gpow_succ]
      apply gext <;> simp [gmul] <;> grind

theorem gpow_one (n : Nat) : gpow gone n = gone := by
  induction n with
  | zero => rfl
  | succ n ih => rw [gpow_succ, ih, gmul_one]

/-! ## Finite sums in GQ -/

/-- `gsum f n = f 0 + ... + f (n-1)` in GQ. -/
def gsum (f : Nat → GQ) : Nat → GQ
  | 0 => gzero
  | n + 1 => gadd (gsum f n) (f n)

theorem gsum_congr {f g : Nat → GQ} {n : Nat}
    (h : ∀ i, i < n → f i = g i) : gsum f n = gsum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [gsum]
      rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem gsum_add (f g : Nat → GQ) (n : Nat) :
    gsum (fun i => gadd (f i) (g i)) n
      = gadd (gsum f n) (gsum g n) := by
  induction n with
  | zero => simp [gsum, gadd_zero]
  | succ n ih =>
      simp only [gsum]
      rw [ih]
      apply gext <;> simp [gadd] <;> grind

theorem gsum_mul_left (c : GQ) (f : Nat → GQ) (n : Nat) :
    gsum (fun i => gmul c (f i)) n = gmul c (gsum f n) := by
  induction n with
  | zero => simp [gsum, gmul_zero]
  | succ n ih =>
      simp only [gsum]
      rw [ih, gmul_gadd]

theorem gsum_mul_right (c : GQ) (f : Nat → GQ) (n : Nat) :
    gsum (fun i => gmul (f i) c) n = gmul (gsum f n) c := by
  induction n with
  | zero => simp [gsum, zero_gmul]
  | succ n ih =>
      simp only [gsum]
      rw [ih, gadd_gmul]

theorem gsum_mul_gsum (f g : Nat → GQ) (m n : Nat) :
    gmul (gsum f m) (gsum g n)
      = gsum (fun i => gsum (fun j => gmul (f i) (g j)) n) m := by
  induction m with
  | zero => simp [gsum, zero_gmul]
  | succ m ih =>
      simp only [gsum]
      rw [gadd_gmul, ih, gsum_mul_left]

theorem gsum_swap (f : Nat → Nat → GQ) (m n : Nat) :
    gsum (fun i => gsum (fun j => f i j) n) m
      = gsum (fun j => gsum (fun i => f i j) m) n := by
  induction m with
  | zero =>
      simp only [gsum]
      induction n with
      | zero => rfl
      | succ n ih => simp only [gsum]; rw [← ih]; simp [gadd_zero]
  | succ m ih =>
      simp only [gsum]
      rw [ih, ← gsum_add]

/-! ## Discrete Fourier transform and orthogonality -/

/-- DFT of a rational sequence `c` on the grid `Z/M` at
frequency `k`, with root of unity `omega`:
`dft omega c M k = sum_{m<M} c_m * (omega^k)^m`.
In the application `c = c_main`, `omega = exp(2*pi*i/M)`. -/
def dft (omega : GQ) (c : Nat → Rat) (M k : Nat) : GQ :=
  gsum (fun m => gmul (embed (c m)) (gpow (gpow omega k) m)) M

/-- Orthogonality of the character table (explicit hypothesis;
true for `omega = exp(2*pi*i/M)`, `omegaInv = omega^(-1)` in
C, and satisfiable in GQ, e.g. `M = 4`, `omega = i` below):
`sum_{k<M} (omega^s * omegaInv^t)^k = M` if `s = t (mod M)`,
else `0`. -/
def Orth (omega omegaInv : GQ) (M : Nat) : Prop :=
  ∀ s t : Nat,
    gsum (fun k => gpow (gmul (gpow omega s) (gpow omegaInv t)) k) M
      = if s % M = t % M then embed (M : Rat) else gzero

/-- Exact finite Fourier convolution identity, with aliasing:
the grid circle integral of `dft c * dft a * omega^(-kN)`
equals `M` times the sum of `c_m * a_q` over `m, q < M` with
`m + q = N (mod M)`.  This is the discrete form of
`S_main = int_0^1 F(alpha) P(alpha) e(-N alpha) d alpha`
for `c = c_main`, `a = 1_prime`; the congruence (not equality)
is the aliasing of the finite grid. -/
theorem dft_convolution {omega omegaInv : GQ} {M N : Nat}
    (horth : Orth omega omegaInv M) (c a : Nat → Rat) :
    gsum (fun k => gmul (gmul (dft omega c M k) (dft omega a M k))
      (gpow (gpow omegaInv k) N)) M
    = gmul (embed (M : Rat))
        (gsum (fun m => gsum (fun q =>
          if (m + q) % M = N % M then embed (c m * a q)
          else gzero) M) M) := by
  -- Per-frequency expansion of the product of the two DFTs.
  have hexp : ∀ k : Nat,
      gmul (gmul (dft omega c M k) (dft omega a M k))
          (gpow (gpow omegaInv k) N)
      = gsum (fun m => gsum (fun q =>
          gmul (embed (c m * a q))
            (gpow (gmul (gpow omega (m + q))
              (gpow omegaInv N)) k)) M) M := by
    intro k
    unfold dft
    rw [gsum_mul_gsum, ← gsum_mul_right]
    apply gsum_congr
    intro m _
    rw [← gsum_mul_right]
    apply gsum_congr
    intro q _
    -- Term algebra: embed(c_m) (omega^k)^m * embed(a_q) (omega^k)^q
    --   * (omegaInv^k)^N
    -- = embed(c_m a_q) (omega^(m+q) omegaInv^N)^k.
    have h1 : gpow (gpow omega k) m = gpow (gpow omega m) k := by
      rw [gpow_mul, gpow_mul, Nat.mul_comm]
    have h2 : gpow (gpow omega k) q = gpow (gpow omega q) k := by
      rw [gpow_mul, gpow_mul, Nat.mul_comm]
    have h3 : gpow (gpow omegaInv k) N
        = gpow (gpow omegaInv N) k := by
      rw [gpow_mul, gpow_mul, Nat.mul_comm]
    rw [h1, h2, h3, gmul_rearrange, ← embed_mul,
      ← gmul_gpow, ← gmul_gpow, ← gpow_add]
  rw [gsum_congr (fun k _ => hexp k)]
  -- Swap the k-sum inside, then apply orthogonality.
  rw [gsum_swap]
  rw [← gsum_mul_left]
  apply gsum_congr
  intro m _
  rw [gsum_swap, ← gsum_mul_left]
  apply gsum_congr
  intro q _
  rw [gsum_mul_left, horth (m + q) N]
  by_cases h : (m + q) % M = N % M
  · rw [ite_eq_left h, ite_eq_left h, gmul_comm]
  · rw [ite_eq_right h, ite_eq_right h, gmul_zero, gmul_zero]

/-- Congruence on the grid, unpacked: for `m, q, N < M`,
`m + q = N (mod M)` iff `m + q = N` or `m + q = N + M`
(the alias). -/
theorem mod_eq_iff_alias {m q N M : Nat}
    (hm : m < M) (hq : q < M) (hN : N < M) :
    (m + q) % M = N % M ↔ m + q = N ∨ m + q = N + M := by
  have hNM : N % M = N := Nat.mod_eq_of_lt hN
  constructor
  · intro h
    rw [hNM] at h
    by_cases hlt : m + q < M
    · left
      rwa [Nat.mod_eq_of_lt hlt] at h
    · right
      have hsplit : m + q = M + (m + q - M) := by omega
      have hr : m + q - M < M := by omega
      rw [hsplit, Nat.add_mod_left, Nat.mod_eq_of_lt hr] at h
      omega
  · rintro (h | h)
    · rw [h]
    · rw [h, hNM, Nat.add_comm N M, Nat.add_mod_left,
        Nat.mod_eq_of_lt hN]

/-- No-alias corollary: if no supported pair aliases
(`m + q = N + M` never contributes — in the application
`m <= N`, `q <= N/2`, `N < M` gives `m + q <= 3N/2 < N + M`),
the grid integral is exactly `M` times the convolution
`sum_{m+q=N} c_m a_q`, i.e. `M * S_main` for the DYAS kernel. -/
theorem dft_convolution_no_alias {omega omegaInv : GQ}
    {M N : Nat} (horth : Orth omega omegaInv M)
    (hN : N < M) (c a : Nat → Rat)
    (hsupp : ∀ m q : Nat, m < M → q < M →
      c m ≠ 0 → a q ≠ 0 → m + q ≠ N + M) :
    gsum (fun k => gmul (gmul (dft omega c M k) (dft omega a M k))
      (gpow (gpow omegaInv k) N)) M
    = gmul (embed (M : Rat))
        (gsum (fun m => gsum (fun q =>
          if m + q = N then embed (c m * a q)
          else gzero) M) M) := by
  rw [dft_convolution horth c a]
  congr 1
  apply gsum_congr
  intro m hm
  apply gsum_congr
  intro q hq
  by_cases h : m + q = N
  · have hmod : (m + q) % M = N % M := by rw [h]
    rw [ite_eq_left hmod, ite_eq_left h]
  · by_cases halias : m + q = N + M
    · by_cases hc : c m = 0
      · have hmod : (m + q) % M = N % M :=
          (mod_eq_iff_alias hm hq hN).mpr (Or.inr halias)
        rw [ite_eq_left hmod, ite_eq_right h, hc]
        apply gext <;> simp [embed, gzero]
      · by_cases ha : a q = 0
        · have hmod : (m + q) % M = N % M :=
            (mod_eq_iff_alias hm hq hN).mpr (Or.inr halias)
          rw [ite_eq_left hmod, ite_eq_right h, ha]
          apply gext <;> simp [embed, gzero] <;> grind
        · exact absurd halias (hsupp m q hm hq hc ha)
    · have hmod : (m + q) % M ≠ N % M := by
        intro hmod
        rcases (mod_eq_iff_alias hm hq hN).mp hmod with h1 | h1
        · exact h h1
        · exact halias h1
      rw [ite_eq_right hmod, ite_eq_right h]

/-! ## Orthogonality is satisfiable in GQ: M = 4, omega = i -/

theorem gpow_i_four : gpow (0, 1) 4 = gone := by
  apply gext <;> simp [gpow, gmul, gone] <;> grind

theorem gpow_mod_four {x : GQ} (hx : gpow x 4 = gone) (s : Nat) :
    gpow x s = gpow x (s % 4) := by
  by_cases h : s < 4
  · rw [Nat.mod_eq_of_lt h]
  · have hmod : ((s - 4) + 4) % 4 = s % 4 := by omega
    rw [show s = (s - 4) + 4 from by omega, hmod, gpow_add, hx,
      gmul_one]
    have hmod2 : (s - 4) % 4 = s % 4 := by omega
    rw [← hmod2]
    exact gpow_mod_four hx (s - 4)
termination_by s
decreasing_by omega

theorem gpow_i_mod (s : Nat) :
    gpow (0, 1) s = gpow (0, 1) (s % 4) :=
  gpow_mod_four gpow_i_four s

theorem gpow_neg_i_mod (t : Nat) :
    gpow (0, -1) t = gpow (0, -1) (t % 4) := by
  have h4 : gpow (0, -1) 4 = gone := by
    apply gext <;> simp [gpow, gmul, gone] <;> grind
  exact gpow_mod_four h4 t

/-- `Orth i (-i) 4`: the orthogonality hypothesis is not
vacuous in GQ.  (For general `M` it is the usual character
orthogonality in C, supplied as hypothesis above.) -/
theorem orth_i_four : Orth (0, 1) (0, -1) 4 := by
  intro s t
  rw [gpow_i_mod s, gpow_neg_i_mod t]
  have hs : s % 4 < 4 := Nat.mod_lt s (by omega)
  have ht : t % 4 < 4 := Nat.mod_lt t (by omega)
  have hs4 : s % 4 = 0 ∨ s % 4 = 1 ∨ s % 4 = 2 ∨ s % 4 = 3 := by
    omega
  have ht4 : t % 4 = 0 ∨ t % 4 = 1 ∨ t % 4 = 2 ∨ t % 4 = 3 := by
    omega
  rcases hs4 with h1 | h1 | h1 | h1 <;>
    rcases ht4 with h2 | h2 | h2 | h2 <;>
    simp only [h1, h2] <;>
    (apply gext <;> simp [gsum, gpow, gadd, gmul, embed, gzero, gone] <;>
      grind)

/-! ## Conditional implication: major + minor + tail => MIN -/

/-- Exact conditional chain [PROVED implication]: decomposition
`L = major + minor + tail + err` (circle integral split plus
tail and square error, supplied as hypothesis), major-arc main
term `major <= -kappa * W` eventually, one-sided minor-arc
bound `minor <= tau * W`, tail `<= tau' * W`, error
`<= eps * W`, and `tau + tau' + eps < kappa` imply MIN with
constant `c = kappa - tau - tau' - eps`.  All analytic bounds
are hypotheses; the minor-arc estimate at this strength is
OPEN (equivalent to BIL-MAIN modulo the major evaluation,
next theorems). -/
theorem min_of_major_minor_tail
    {L major minor tail err W : Nat → Rat}
    {kappa tau tau' eps : Rat}
    (hdecomp : ∀ N, L N = major N + minor N + tail N + err N)
    (hmajor : MainTermBound major W kappa)
    (hminor : ErrorEstimate minor W tau)
    (htail : ErrorEstimate tail W tau')
    (herr : ErrorEstimate err W eps)
    (hconst : tau + tau' + eps < kappa) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hmajor
  obtain ⟨N2, h2⟩ := hminor
  obtain ⟨N3, h3⟩ := htail
  obtain ⟨N4, h4⟩ := herr
  refine ⟨kappa - tau - tau' - eps, by grind,
    max (max N1 N2) (max N3 N4), fun N hN hev => ?_⟩
  have ha := h1 N (by omega) hev
  have hb := h2 N (by omega) hev
  have hc := h3 N (by omega) hev
  have hd := h4 N (by omega) hev
  rw [hdecomp N]
  grind

/-- Full chain to quantitative Goldbach, same constant,
via `Statements.min_implies_quantitative`. -/
theorem quantitative_of_major_minor_tail
    {L R G S major minor tail err W : Nat → Rat}
    {kappa tau tau' eps : Rat}
    (hId : Identities L R G S W)
    (hdecomp : ∀ N, L N = major N + minor N + tail N + err N)
    (hmajor : MainTermBound major W kappa)
    (hminor : ErrorEstimate minor W tau)
    (htail : ErrorEstimate tail W tau')
    (herr : ErrorEstimate err W eps)
    (hconst : tau + tau' + eps < kappa) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_major_minor_tail hdecomp hmajor hminor htail herr
      hconst)

/-- Major + minor gives BIL-MAIN for `main = major + minor`
with `eta = kappa - tau`: the Fourier split does not weaken
the main-range statement, it relocates it. -/
theorem bilMain_of_major_minor
    {main major minor W : Nat → Rat} {kappa tau : Rat}
    (hdecomp : ∀ N, main N = major N + minor N)
    (hmajor : MainTermBound major W kappa)
    (hminor : ErrorEstimate minor W tau) :
    BilMain main W (kappa - tau) := by
  obtain ⟨N1, h1⟩ := hmajor
  obtain ⟨N2, h2⟩ := hminor
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (by omega) hev
  have hb := h2 N (by omega) hev
  rw [hdecomp N]
  grind

/-- Converse: BIL-MAIN plus a major-arc lower bound
`major >= -kappa * W` (major term not more negative than the
identified main term) gives the one-sided minor-arc bound
with constant `kappa - eta`.  Together with the previous
theorem: modulo a two-sided major-arc evaluation, the
minor-arc estimate and BIL-MAIN are the same statement. -/
theorem minor_error_of_bilMain_major
    {main major minor W : Nat → Rat} {kappa eta : Rat}
    (hdecomp : ∀ N, main N = major N + minor N)
    (hmain : BilMain main W eta)
    (hmajor : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      -kappa * W N ≤ major N) :
    ErrorEstimate minor W (kappa - eta) := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := hmajor
  refine ⟨max N1 N2, fun N hN hev => ?_⟩
  have ha := h1 N (by omega) hev
  have hb := h2 N (by omega) hev
  have hd := hdecomp N
  grind

/-! ## Size-only bounds cannot certify the margin -/

/-- Arithmetic core of the size insufficiency: if a minor-arc
bound is obtained as `sup * L1` (sup norm of one factor times
L1 norm of the other) and the factors are bounded below by
`r, l >= 0` with `r * l` already exceeding the allowed margin
`kappa * W`, then that bound cannot certify
`minor <= kappa * W`.  Instantiations (report §5): `r` = RMS
of `F` on minor arcs (sup >= RMS by Parseval), `l` = L1 norm
of the prime exponential sum; or `r` = Vinogradov sup bound
scale for the prime sum, `l` = L1 norm of `F`.  The analytic
sizes are hypotheses here, labelled in the report. -/
theorem size_bound_cannot_certify
    {sup L1 r l kappa W : Rat}
    (hr : 0 ≤ r) (hl : 0 ≤ l) (hsup : r ≤ sup) (hL1 : l ≤ L1)
    (hmargin : kappa * W < r * l) :
    kappa * W < sup * L1 := by
  have h1 := Rat.mul_nonneg (show (0:Rat) ≤ sup - r by grind)
    (show (0:Rat) ≤ L1 - l by grind)
  have h2 := Rat.mul_nonneg hr (show (0:Rat) ≤ L1 - l by grind)
  have h3 := Rat.mul_nonneg hl (show (0:Rat) ≤ sup - r by grind)
  grind

/-- Squared form for Cauchy-Schwarz: if the L2 masses multiply
past `(kappa * W)^2`, the Cauchy-Schwarz bound (any
nonnegative `B` with `B^2 = massF * massP`) exceeds the
margin `kappa * W`. -/
theorem cauchy_bound_cannot_certify
    {B massF massP kappa W : Rat}
    (hB : 0 ≤ B) (_hmargin : 0 ≤ kappa * W)
    (hB2 : B * B = massF * massP)
    (hmass : (kappa * W) * (kappa * W) < massF * massP) :
    kappa * W < B := by
  by_cases hc : kappa * W < B
  · exact hc
  · have h1 := Rat.mul_nonneg
      (show (0:Rat) ≤ kappa * W - B by grind)
      (show (0:Rat) ≤ kappa * W + B by grind)
    grind

#print axioms dft_convolution
#print axioms dft_convolution_no_alias
#print axioms orth_i_four
#print axioms min_of_major_minor_tail
#print axioms quantitative_of_major_minor_tail
#print axioms bilMain_of_major_minor
#print axioms minor_error_of_bilMain_major
#print axioms size_bound_cannot_certify
#print axioms cauchy_bound_cannot_certify

end DyasDirective11
