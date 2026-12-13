/-
  ObjectiveAttempt.lean — DYAS minimum-theorem engine, objective leg.
  Core Lean 4.36, no Mathlib.  Standalone:
      cd ~/workspace/dyas/research/lean && ~/.elan/bin/lean ObjectiveAttempt.lean

  NEW EXACT IDENTITIES (this file):
  (1) FULL-SYMMETRY / ORDERED identity.  For even N >= 4, z^3 <= N < (z+1)^3,
      LFull(N,z) := sum_{p<N, p prime} rho_z(N-p) * lambda(N-p)
                  = SOrd(N,z) - GOrd(N) + SmallGold(N,z) - UnitCount(N),
      where GOrd/SOrd are the ordered (p<N) Goldbach / rough-semiprime
      counts, SmallGold counts ordered Goldbach pairs whose prime
      complement q=N-p is NOT z-rough (equivalently q prime, q <= z:
      proved below), and UnitCount counts p=N-1 prime (complement 1,
      which is z-rough, non-prime, sign 0).  The two correction terms
      are exactly why the naive ordered identity LFull = SOrd - GOrd
      is FALSE: rho kills small prime complements q <= z, and the unit
      complement is counted by SOrd but contributes 0 to LFull.
      Companion: ROrd = GOrd - SmallGold + SOrd and
      ROrd - LFull = 2*(GOrd - SmallGold) + UnitCount.
  (2) BAND SPLIT at N/2: LFull = Lscript (p <= N/2) + LUpper
      (N/2 < p < N), exact finite decomposition; both corrections in
      (1) live in the upper band (small q => p > N/2; unit p = N-1).
  (3) WINDOW MOMENT: for any finite list of even N >= 4 with cube-root
      choices z(N), sum over the window of Lscript = sum S - sum G,
      plus a general finite Fubini (double-sum swap) for sumInt.

  The half-range infrastructure (Prime/isPrimeB, Rough/roughB,
  classification rough_prime_or_semiprime, rho, liouvilleSign, Lscript,
  Lscript_eq_S_sub_G, R_eq_G_add_S) is copied from LiouvilleLimit.lean
  in this directory, namespace renamed, so this file is self-contained
  (same convention as that file).  Nothing here proves Goldbach,
  separation, MIN, or any bound: these are exact finite identities.
  No placeholders; axiom audit at the end.
-/

namespace DyasObjective

/- Copied from RoughComplement.lean (same directory), namespace
renamed, pair-count `S` omitted: definitions, computable tests,
classification, cube-root bounds. -/

/-! ## Definitions matching Dyas.Basic -/

/-- `Even n` means `n = 2 * r` for some natural `r` (as in Dyas). -/
def Even (n : Nat) : Prop := ∃ r, n = 2 * r

/-- The standard divisor definition of primality (as in Dyas):
`n ≥ 2` and every divisor of `n` is `1` or `n`. -/
def Prime (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ d, d ∣ n → d = 1 ∨ d = n

/-! ## Computable primality test (copied from Dyas.Basic, with proof) -/

def noSmallDivisor (n : Nat) : Nat → Nat → Bool
  | _, 0 => true
  | d, fuel + 1 =>
      if n < d * d then true
      else if n % d = 0 then false
      else noSmallDivisor n (d + 1) fuel

/-- Computable primality test (trial division up to `√n`). -/
def isPrimeB (n : Nat) : Bool :=
  decide (2 ≤ n) && noSmallDivisor n 2 n

theorem noSmallDivisor_eq_false_of_dvd :
    ∀ (fuel d e n : Nat), d ≤ e → e * e ≤ n → e ∣ n → e < d + fuel →
      noSmallDivisor n d fuel = false := by
  intro fuel
  induction fuel with
  | zero => intro d e n hde _ _ hlt; omega
  | succ fuel ih =>
      intro d e n hde hee hdvd hlt
      unfold noSmallDivisor
      split
      · rename_i h1
        have hdd : d * d ≤ e * e := Nat.mul_le_mul hde hde
        exfalso; omega
      · split
        · rfl
        · rename_i h1 h2
          apply ih (d + 1) e n
          · by_cases hde' : d = e
            · exact absurd (hde' ▸ Nat.mod_eq_zero_of_dvd hdvd) h2
            · omega
          · exact hee
          · exact hdvd
          · omega

theorem noSmallDivisor_eq_true_of_prime :
    ∀ (fuel d n : Nat), Prime n → 2 ≤ d → noSmallDivisor n d fuel = true := by
  intro fuel
  induction fuel with
  | zero => intro d n _ _; rfl
  | succ fuel ih =>
      intro d n hp hd
      unfold noSmallDivisor
      split
      · rfl
      · rename_i h1
        split
        · rename_i h2
          have hdvd : d ∣ n := by omega
          rcases hp.2 d hdvd with h | h
          · exfalso; omega
          · subst h
            have hle : 2 * d ≤ d * d := Nat.mul_le_mul hp.1 (Nat.le_refl d)
            exfalso; omega
        · exact ih (d + 1) n hp (by omega)

/-- PROVED: the computable test agrees with the divisor definition. -/
theorem isPrimeB_iff_prime (n : Nat) : isPrimeB n = true ↔ Prime n := by
  constructor
  · intro h
    unfold isPrimeB at h
    rw [Bool.and_eq_true] at h
    have hn : 2 ≤ n := of_decide_eq_true h.1
    refine ⟨hn, ?_⟩
    intro d hdvd
    by_cases hd1 : d = 1
    · exact Or.inl hd1
    · by_cases hdn : d = n
      · exact Or.inr hdn
      · exfalso
        have hdvd' := hdvd
        obtain ⟨c, hc⟩ := hdvd
        have hd2 : 2 ≤ d := by
          by_cases hd0 : d = 0
          · subst hd0; simp at hc; omega
          · omega
        have hc2 : 2 ≤ c := by
          by_cases hc0 : c = 0
          · subst hc0; simp at hc; omega
          · by_cases hc1 : c = 1
            · subst hc1; simp at hc; exact absurd hc.symm hdn
            · omega
        have hdn' : d < n := by
          have hle : d ≤ n := Nat.le_of_dvd (by omega) hdvd'
          omega
        rcases Nat.le_total d c with hdc | hcd
        · have hee : d * d ≤ n := by
            have hmul := Nat.mul_le_mul (Nat.le_refl d) hdc
            omega
          have hfalse :=
            noSmallDivisor_eq_false_of_dvd n 2 d n (by omega) hee hdvd' (by omega)
          rw [hfalse] at h
          exact absurd h.2 (by decide)
        · have hcvd : c ∣ n := ⟨d, by rw [hc]; exact Nat.mul_comm d c⟩
          have hee : c * c ≤ n := by
            calc c * c ≤ c * d := Nat.mul_le_mul (Nat.le_refl c) hcd
              _ = n := by rw [hc, Nat.mul_comm]
          have hcn : c < 2 + n := by
            have hle : 2 * c ≤ d * c := Nat.mul_le_mul hd2 (Nat.le_refl c)
            omega
          have hfalse :=
            noSmallDivisor_eq_false_of_dvd n 2 c n (by omega) hee hcvd hcn
          rw [hfalse] at h
          exact absurd h.2 (by decide)
  · intro hp
    unfold isPrimeB
    rw [Bool.and_eq_true]
    exact ⟨decide_eq_true hp.1, noSmallDivisor_eq_true_of_prime n 2 n hp (by omega)⟩

theorem not_prime_of_isPrimeB_eq_false {n : Nat}
    (h : isPrimeB n = false) : ¬ Prime n := by
  intro hp
  rw [(isPrimeB_iff_prime n).mpr hp] at h
  exact Bool.noConfusion h

/-! ## Roughness and the three counts -/

/-- `Rough z m`: no prime `l ≤ z` divides `m` (i.e. `ρ_N(m) = 1`
when `z = ⌊N^(1/3)⌋`). -/
def Rough (z m : Nat) : Prop :=
  ∀ l, Prime l → l ≤ z → ¬ l ∣ m

/-- Computable roughness test. -/
def roughB (z m : Nat) : Bool :=
  (List.range (z + 1)).all (fun l => !(isPrimeB l && decide (l ∣ m)))

theorem roughB_iff (z m : Nat) : roughB z m = true ↔ Rough z m := by
  unfold roughB Rough
  rw [List.all_eq_true]
  constructor
  · intro h l hl hlz hdvd
    have hmem : l ∈ List.range (z + 1) := List.mem_range.mpr (by omega)
    have := h l hmem
    rw [Bool.not_eq_true', Bool.and_eq_false_iff] at this
    rcases this with h1 | h1
    · rw [(isPrimeB_iff_prime l).mpr hl] at h1
      exact Bool.noConfusion h1
    · have : decide (l ∣ m) = true := decide_eq_true hdvd
      rw [this] at h1
      exact Bool.noConfusion h1
  · intro h l hlmem
    rw [List.mem_range] at hlmem
    rw [Bool.not_eq_true', Bool.and_eq_false_iff]
    by_cases hl : Prime l
    · right
      by_cases hdvd : l ∣ m
      · exact absurd hdvd (h l hl (by omega))
      · exact decide_eq_false hdvd
    · left
      cases hb : isPrimeB l with
      | false => rfl
      | true => exact absurd ((isPrimeB_iff_prime l).mp hb) hl

/-- `R(N)` (roughCount): primes `p ≤ N/2` whose complement `N-p` is `z`-rough. -/
def roughCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && roughB z (N - p))).length

/-- `G(N)`: primes `p ≤ N/2` whose complement `N-p` is prime
(ordered Goldbach representations with the smaller prime first;
`p = N/2` counted once when prime). -/
def goldbachHalfCount (N : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && isPrimeB (N - p))).length

def roughSemiprimeCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))).length

/-! ## Generic list-counting infrastructure (core Lean has no Finset) -/

/-- Partition a filtered list by a second boolean predicate. -/
theorem length_filter_partition {α : Type} (p q : α → Bool) :
    ∀ l : List α,
      (l.filter p).length
        = (l.filter (fun a => p a && q a)).length
          + (l.filter (fun a => p a && !q a)).length := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih =>
      cases hp : p a <;> cases hq : q a <;>
        simp [List.filter, hp, hq, ih] <;> omega

/-! ## Elementary number theory (from scratch, core Lean only) -/

/-- Every `m ≥ 2` has a prime divisor. -/
theorem exists_prime_dvd (m : Nat) (hm : 2 ≤ m) :
    ∃ r, Prime r ∧ r ∣ m := by
  suffices h : ∀ k m, m ≤ k → 2 ≤ m → ∃ r, Prime r ∧ r ∣ m by
    exact h m m (Nat.le_refl m) hm
  intro k
  induction k with
  | zero => intro m hm _; omega
  | succ k ih =>
      intro m hmk hm
      by_cases hp : Prime m
      · exact ⟨m, hp, Nat.dvd_refl m⟩
      · -- a proper divisor `d` of `m` with `2 ≤ d < m`
        have hex : ∃ d, d ∣ m ∧ d ≠ 1 ∧ d ≠ m := by
          by_cases h : ∃ d, d ∣ m ∧ d ≠ 1 ∧ d ≠ m
          · exact h
          · exfalso
            apply hp
            refine ⟨hm, ?_⟩
            intro d hd
            by_cases hd1 : d = 1
            · exact Or.inl hd1
            · by_cases hdm : d = m
              · exact Or.inr hdm
              · exact absurd ⟨d, hd, hd1, hdm⟩ h
        obtain ⟨d, hdvd, hd1, hdm⟩ := hex
        have hd2 : 2 ≤ d := by
          by_cases hd0 : d = 0
          · subst hd0
            obtain ⟨c, hc⟩ := hdvd
            simp at hc
            omega
          · omega
        have hdle : d ≤ m := Nat.le_of_dvd (by omega) hdvd
        obtain ⟨r, hr, hrd⟩ := ih d (by omega) hd2
        exact ⟨r, hr, Nat.dvd_trans hrd hdvd⟩

/-- A prime divisor of a prime equals it. -/
theorem eq_of_prime_dvd_prime {r q : Nat}
    (hr : Prime r) (hq : Prime q) (h : r ∣ q) : r = q := by
  rcases hq.2 r h with h1 | h1
  · have := hr.1; omega
  · exact h1

/-- A prime `q > z` is `z`-rough: its only prime divisor is itself. -/
theorem rough_of_prime_gt {z q : Nat} (hq : Prime q) (hzq : z < q) :
    Rough z q := by
  intro l hl hlz hdvd
  have := eq_of_prime_dvd_prime hl hq hdvd
  omega

/-- A product of two primes is not prime. -/
theorem not_prime_mul {r s : Nat} (hr : Prime r) (hs : Prime s) :
    ¬ Prime (r * s) := by
  intro h
  rcases h.2 r ⟨s, rfl⟩ with h1 | h1
  · have := hr.1; omega
  · have hle : r * 2 ≤ r * s := Nat.mul_le_mul (Nat.le_refl r) hs.1
    have := hr.1
    omega

theorem cube_le_cube {a b : Nat} (h : a ≤ b) : a ^ 3 ≤ b ^ 3 := by
  have h1 : a * a * a ≤ b * b * b :=
    Nat.mul_le_mul (Nat.mul_le_mul h h) h
  grind

/-- Existence of `z = ⌊N^(1/3)⌋` in bound form, for every `N`. -/
theorem exists_cube_root_bounds (N : Nat) :
    ∃ z, z ^ 3 ≤ N ∧ N < (z + 1) ^ 3 := by
  induction N with
  | zero => exact ⟨0, by decide, by decide⟩
  | succ N ih =>
      obtain ⟨z, hz1, hz2⟩ := ih
      by_cases h : (z + 1) ^ 3 ≤ N + 1
      · -- then `(z+1)^3 = N+1`, and `z+1` is the new cube root
        refine ⟨z + 1, h, ?_⟩
        have hlt : (z + 1) ^ 3 < (z + 1 + 1) ^ 3 := by grind
        omega
      · exact ⟨z, by omega, by omega⟩

/-- From `z^3 ≤ N`, `N` even, `N ≥ 4`: `z < N/2`. This is what
makes prime complements `N-p ≥ N/2` automatically rough; it fails
without the lower cube bound. -/
theorem lt_half_of_cube_le {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : z ^ 3 ≤ N) : z < N / 2 := by
  obtain ⟨k, hk⟩ := hN
  by_cases hgoal : z < N / 2
  · exact hgoal
  · exfalso
    have hzk : k ≤ z := by omega
    have h1 : k ^ 3 ≤ z ^ 3 := cube_le_cube hzk
    have h2 : 4 * k ≤ k ^ 3 := by
      have hk2 : 2 ≤ k := by omega
      have hkk : 2 * 2 ≤ k * k := Nat.mul_le_mul hk2 hk2
      have h3 : 4 * k ≤ (k * k) * k :=
        Nat.mul_le_mul hkk (Nat.le_refl k)
      grind
    omega

/-- **Classification of rough complements.** If `2 ≤ m ≤ N`,
`N < (z+1)^3` and `m` is `z`-rough, then `m` is prime or
`m = r*s` with `r ≤ s` prime and `z < r` (hence also `z < s`).
Three prime factors would each be `≥ z+1` and multiply to
`≥ (z+1)^3 > N ≥ m`. -/
theorem rough_prime_or_semiprime {z N m : Nat}
    (hz2 : N < (z + 1) ^ 3) (hmN : m ≤ N) (hm2 : 2 ≤ m)
    (hrough : Rough z m) :
    Prime m ∨ ∃ r s, Prime r ∧ Prime s ∧ z < r ∧ r ≤ s ∧ m = r * s := by
  by_cases hm : Prime m
  · exact Or.inl hm
  · right
    obtain ⟨r, hr, hrm⟩ := exists_prime_dvd m hm2
    obtain ⟨t, ht⟩ := hrm
    have hzr : z < r := by
      by_cases hcon : z < r
      · exact hcon
      · exact absurd ⟨t, ht⟩ (hrough r hr (by omega))
    have ht2 : 2 ≤ t := by
      by_cases ht0 : t = 0
      · subst ht0; simp at ht; omega
      · by_cases ht1 : t = 1
        · subst ht1; simp at ht; exact absurd (ht ▸ hr) hm
        · omega
    have ht_prime : Prime t := by
      by_cases ht_not : Prime t
      · exact ht_not
      · exfalso
        obtain ⟨q, hq, hqt⟩ := exists_prime_dvd t ht2
        obtain ⟨u, hu⟩ := hqt
        have hu2 : 2 ≤ u := by
          by_cases hu0 : u = 0
          · subst hu0; simp at hu; omega
          · by_cases hu1 : u = 1
            · subst hu1; simp at hu; exact absurd (hu ▸ hq) ht_not
            · omega
        obtain ⟨w, hw, hwu⟩ := exists_prime_dvd u hu2
        -- r, q, w are prime divisors of m, hence all > z; u ≥ w > z
        have hzq : z < q := by
          by_cases hcon : z < q
          · exact hcon
          · exact absurd ⟨r * u, by rw [ht, hu]; grind⟩
              (hrough q hq (by omega))
        have hzw : z < w := by
          by_cases hcon : z < w
          · exact hcon
          · obtain ⟨v, hv⟩ := hwu
            exact absurd ⟨r * (q * v), by rw [ht, hu, hv]; grind⟩
              (hrough w hw (by omega))
        have hu_ge : z + 1 ≤ u := by
          have := Nat.le_of_dvd (by omega : 0 < u) hwu
          omega
        have hm_eq : m = (r * q) * u := by rw [ht, hu]; grind
        have hge : (z + 1) * (z + 1) * (z + 1) ≤ (r * q) * u :=
          Nat.mul_le_mul (Nat.mul_le_mul (by omega) (by omega)) hu_ge
        -- (z+1)^3 ≤ m, contradicting m ≤ N < (z+1)^3
        have hcube : (z + 1) ^ 3 ≤ m := by
          have e : (z + 1) ^ 3 = (z + 1) * (z + 1) * (z + 1) := by grind
          omega
        omega
    have hzt : z < t := by
      by_cases hcon : z < t
      · exact hcon
      · exact absurd ⟨r, by rw [ht]; grind⟩
          (hrough t ht_prime (by omega))
    rcases Nat.le_total r t with h | h
    · exact ⟨r, t, hr, ht_prime, hzr, h, ht⟩
    · exact ⟨t, r, ht_prime, hr, hzt, h, by rw [ht]; grind⟩

theorem isPrimeB_eq_false_iff (n : Nat) :
    isPrimeB n = false ↔ ¬ Prime n := by
  constructor
  · exact not_prime_of_isPrimeB_eq_false
  · intro h
    cases hb : isPrimeB n with
    | false => rfl
    | true => exact absurd ((isPrimeB_iff_prime n).mp hb) h

/-! ## The notebook objects: `R`, `G`, `S`, `ρ_N`, `𝔏` -/

/-- `z = ⌊N^(1/3)⌋` in bound form: `z^3 ≤ N < (z+1)^3`. -/
def IsCubeRoot (z N : Nat) : Prop := z ^ 3 ≤ N ∧ N < (z + 1) ^ 3

/-- `R(N)`: primes `p ≤ N/2` whose complement `N-p` is `z`-rough. -/
def R (N z : Nat) : Nat := roughCount N z

/-- `G(N)`: primes `p ≤ N/2` whose complement `N-p` is prime
(unordered Goldbach representations, smaller prime first;
`p = N/2` counted once when prime). -/
def G (N : Nat) : Nat := goldbachHalfCount N

/-- `S(N)`: primes `p ≤ N/2` whose complement `N-p` is `z`-rough
but not prime — by `rough_prime_or_semiprime`, semiprime. -/
def S (N z : Nat) : Nat := roughSemiprimeCount N z

/-- `ρ_N(m)`, the rough indicator (with `z = ⌊N^(1/3)⌋`):
`1` if no prime `l ≤ z` divides `m`, else `0`. -/
def rho (z m : Nat) : Int := if roughB z m then 1 else 0

theorem rho_eq_one_iff {z m : Nat} : rho z m = 1 ↔ Rough z m := by
  unfold rho
  cases hb : roughB z m with
  | false =>
      simp only [Bool.false_eq_true, ite_false]
      constructor
      · intro h; exact absurd h (by decide)
      · intro h
        rw [(roughB_iff z m).mpr h] at hb
        exact Bool.noConfusion hb
  | true =>
      simp only [ite_true]
      exact ⟨fun _ => (roughB_iff z m).mp hb, fun _ => trivial⟩

theorem rho_eq_zero_of_not_rough {z m : Nat} (h : ¬ Rough z m) :
    rho z m = 0 := by
  unfold rho
  cases hb : roughB z m with
  | false => rfl
  | true => exact absurd ((roughB_iff z m).mp hb) h

/-- Semiprime, in Prop form: a product of two primes. -/
def Semiprime (m : Nat) : Prop :=
  ∃ r s, Prime r ∧ Prime s ∧ m = r * s

/-- Computable semiprime test: some prime divisor with prime
cofactor. -/
def semiprimeB (m : Nat) : Bool :=
  (List.range (m + 1)).any
    (fun r => isPrimeB r && decide (r ∣ m) && isPrimeB (m / r))

theorem semiprimeB_iff (m : Nat) :
    semiprimeB m = true ↔ Semiprime m := by
  unfold semiprimeB Semiprime
  rw [List.any_eq_true]
  constructor
  · rintro ⟨r, hr_mem, hr⟩
    rw [List.mem_range] at hr_mem
    rw [Bool.and_eq_true, Bool.and_eq_true] at hr
    obtain ⟨⟨hr_prime, hr_dvd⟩, hq_prime⟩ := hr
    have hrP : Prime r := (isPrimeB_iff_prime r).mp hr_prime
    have hdvd : r ∣ m := of_decide_eq_true hr_dvd
    have hqP : Prime (m / r) := (isPrimeB_iff_prime (m / r)).mp hq_prime
    refine ⟨r, m / r, hrP, hqP, ?_⟩
    obtain ⟨c, hc⟩ := hdvd
    have hrpos : 0 < r := by have := hrP.1; omega
    have hdiv : m / r = c := by
      rw [hc]
      exact Nat.mul_div_cancel_left c hrpos
    rw [hdiv, hc]
  · rintro ⟨r, s, hrP, hsP, rfl⟩
    refine ⟨r, List.mem_range.mpr ?_, ?_⟩
    · have hle : r ≤ r * s := by
        calc r = r * 1 := by grind
          _ ≤ r * s :=
            Nat.mul_le_mul (Nat.le_refl r) (by have := hsP.1; omega)
      omega
    · have hrpos : 0 < r := by have := hrP.1; omega
      have hdiv : r * s / r = s := Nat.mul_div_cancel_left s hrpos
      rw [Bool.and_eq_true, Bool.and_eq_true]
      exact ⟨⟨(isPrimeB_iff_prime r).mpr hrP,
        decide_eq_true ⟨s, rfl⟩⟩,
        by rw [hdiv]; exact (isPrimeB_iff_prime s).mpr hsP⟩

/-- `Ω` restricted to the classification domain: `1` if prime,
`2` if semiprime, `0` otherwise. On rough complements
`2 ≤ m ≤ N < (z+1)^3` this is the true `Ω(m)`
(`sign_eq_neg_one_pow_omegaRough`); off that domain it is not
`Ω` and is not claimed to be. -/
def omegaRough (m : Nat) : Nat :=
  if isPrimeB m then 1 else if semiprimeB m then 2 else 0

/-- The Liouville sign by classification: `-1` on primes, `+1` on
semiprimes, `0` otherwise. On rough complements this is
`(-1)^{Ω(m)}` (`sign_eq_neg_one_pow_omegaRough`). -/
def liouvilleSign (m : Nat) : Int :=
  if isPrimeB m then -1 else if semiprimeB m then 1 else 0

theorem liouvilleSign_of_prime {m : Nat} (h : Prime m) :
    liouvilleSign m = -1 ∧ omegaRough m = 1 := by
  unfold liouvilleSign omegaRough
  rw [(isPrimeB_iff_prime m).mpr h]
  exact ⟨rfl, rfl⟩

theorem liouvilleSign_of_semiprime {m : Nat}
    (h : Semiprime m) (hnot : ¬ Prime m) :
    liouvilleSign m = 1 ∧ omegaRough m = 2 := by
  unfold liouvilleSign omegaRough
  rw [(isPrimeB_eq_false_iff m).mpr hnot, (semiprimeB_iff m).mpr h]
  exact ⟨rfl, rfl⟩

/-- **Sign equivalence on the domain of use.** If `m` is
`z`-rough, `2 ≤ m ≤ N` and `N < (z+1)^3`, then `m` is prime with
`omegaRough m = 1` and sign `-1 = (-1)^1`, or semiprime with
`omegaRough m = 2` and sign `+1 = (-1)^2`. This is the sense in
which `liouvilleSign m = (-1)^{Ω(m)}` in `Lscript`: the true
`Ω(m)` is `1` in the first case and `2` in the second, since a
third prime factor would exceed the cube bound. -/
theorem sign_eq_neg_one_pow_omegaRough {z N m : Nat}
    (hz2 : N < (z + 1) ^ 3) (hmN : m ≤ N) (hm2 : 2 ≤ m)
    (hrough : Rough z m) :
    liouvilleSign m = (-1 : Int) ^ omegaRough m
      ∧ ((Prime m ∧ omegaRough m = 1)
        ∨ (Semiprime m ∧ omegaRough m = 2)) := by
  rcases rough_prime_or_semiprime hz2 hmN hm2 hrough with
    hprime | ⟨r, s, hr, hs, -, -, hm⟩
  · obtain ⟨hsign, homega⟩ := liouvilleSign_of_prime hprime
    refine ⟨?_, Or.inl ⟨hprime, homega⟩⟩
    rw [hsign, homega]; decide
  · have hsemi : Semiprime m := ⟨r, s, hr, hs, hm⟩
    have hnot : ¬ Prime m := by
      rw [hm]
      exact not_prime_mul hr hs
    obtain ⟨hsign, homega⟩ := liouvilleSign_of_semiprime hsemi hnot
    refine ⟨?_, Or.inr ⟨hsemi, homega⟩⟩
    rw [hsign, homega]; decide

/-! ## Integer sums over a list (core Lean has no `Finset.sum`) -/

/-- Sum of an integer-valued function over a list. -/
def sumInt {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | a :: l, f => f a + sumInt l f

theorem sumInt_congr {α : Type} {f g : α → Int} :
    ∀ {l : List α}, (∀ a ∈ l, f a = g a) → sumInt l f = sumInt l g := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons a l ih =>
      intro h
      have ha : f a = g a := h a List.mem_cons_self
      have hl : sumInt l f = sumInt l g :=
        ih (fun x hx => h x (List.mem_cons_of_mem a hx))
      show f a + sumInt l f = g a + sumInt l g
      rw [ha, hl]

theorem sumInt_sub {α : Type} (f g : α → Int) :
    ∀ l : List α,
      sumInt l (fun a => f a - g a) = sumInt l f - sumInt l g := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih =>
      show (f a - g a) + sumInt l (fun a => f a - g a)
          = (f a + sumInt l f) - (g a + sumInt l g)
      rw [ih]; omega

/-- Summing a boolean indicator counts the filtered list. -/
theorem sumInt_indicator {α : Type} (q : α → Bool) :
    ∀ l : List α,
      sumInt l (fun a => if q a then (1 : Int) else 0)
        = ((l.filter q).length : Int) := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih =>
      cases hq : q a with
      | false => simp [sumInt, List.filter, hq, ih]
      | true =>
          simp [sumInt, List.filter, hq, ih]
          omega

/-- `𝔏(N) = Σ_{p ≤ N/2, p prime} ρ_N(N-p) · (-1)^{Ω(N-p)}`,
as an integer sum, with the sign by classification
(`liouvilleSign`, equal to `(-1)^{Ω(N-p)}` on every term that
survives `ρ_N`, by `sign_eq_neg_one_pow_omegaRough`). -/
def Lscript (N z : Nat) : Int :=
  sumInt (List.range (N / 2 + 1))
    (fun p => if isPrimeB p then rho z (N - p) * liouvilleSign (N - p)
              else 0)

/-- Indicator of a Goldbach term: `p` and `N-p` prime. -/
def goldInd (N p : Nat) : Int :=
  if isPrimeB p && isPrimeB (N - p) then 1 else 0

/-- Indicator of a semiprime-contamination term: `p` prime,
`N-p` rough but not prime. -/
def semiInd (N z p : Nat) : Int :=
  if (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p)
    then 1 else 0

/-! ## The finite identities `𝔏 = S - G`, `R = G + S`, `2G = R - 𝔏` -/

/-- Termwise identity: each summand of `𝔏` is the semiprime
indicator minus the Goldbach indicator. Prime complements are
automatically rough (they are `≥ N/2 > z`); rough non-prime
complements are semiprime, sign `+1`; non-rough complements are
killed by `ρ_N`. -/
theorem term_eq_semiInd_sub_goldInd {N z p : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N)
    (hp_half : p ≤ N / 2) :
    (if isPrimeB p then rho z (N - p) * liouvilleSign (N - p) else 0)
      = semiInd N z p - goldInd N p := by
  obtain ⟨hz1, hz2⟩ := hz
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz1
  obtain ⟨k, hk⟩ := hN
  by_cases hp : Prime p
  · have hpB : isPrimeB p = true := (isPrimeB_iff_prime p).mpr hp
    by_cases hq : Prime (N - p)
    · -- prime complement: rough automatically, sign `-1`
      have hrough : Rough z (N - p) :=
        rough_of_prime_gt hq (by omega)
      have hrB : roughB z (N - p) = true := (roughB_iff z (N - p)).mpr hrough
      have hqB : isPrimeB (N - p) = true := (isPrimeB_iff_prime (N - p)).mpr hq
      have hrho : rho z (N - p) = 1 := rho_eq_one_iff.mpr hrough
      have hsign : liouvilleSign (N - p) = -1 :=
        (liouvilleSign_of_prime hq).1
      simp [goldInd, semiInd, hpB, hqB, hrB, hrho, hsign]
    · have hqB : isPrimeB (N - p) = false :=
        (isPrimeB_eq_false_iff (N - p)).mpr hq
      by_cases hrough : Rough z (N - p)
      · -- rough semiprime complement: sign `+1`
        have hrB : roughB z (N - p) = true :=
          (roughB_iff z (N - p)).mpr hrough
        have hrho : rho z (N - p) = 1 := rho_eq_one_iff.mpr hrough
        have hsemi : Semiprime (N - p) := by
          rcases rough_prime_or_semiprime hz2 (by omega) (by omega)
              hrough with hprime | ⟨r, s, hr, hs, -, -, hm⟩
          · exact absurd hprime hq
          · exact ⟨r, s, hr, hs, hm⟩
        have hsign : liouvilleSign (N - p) = 1 :=
          (liouvilleSign_of_semiprime hsemi hq).1
        simp [goldInd, semiInd, hpB, hqB, hrB, hrho, hsign]
      · -- killed by `ρ_N`
        have hrB : roughB z (N - p) = false := by
          cases hb : roughB z (N - p) with
          | false => rfl
          | true => exact absurd ((roughB_iff z (N - p)).mp hb) hrough
        have hrho : rho z (N - p) = 0 := rho_eq_zero_of_not_rough hrough
        simp [goldInd, semiInd, hpB, hqB, hrB, hrho]
  · have hpB : isPrimeB p = false := (isPrimeB_eq_false_iff p).mpr hp
    simp [goldInd, semiInd, hpB]

/-- **PROVED: `𝔏(N) = S(N) - G(N)`** as integers, for even
`N ≥ 4` and `z = ⌊N^(1/3)⌋` in bound form. -/
theorem Lscript_eq_S_sub_G {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    Lscript N z = (S N z : Int) - (G N : Int) := by
  unfold Lscript
  rw [sumInt_congr (g := fun p => semiInd N z p - goldInd N p)
    (fun p hp_mem => by
      rw [List.mem_range] at hp_mem
      exact term_eq_semiInd_sub_goldInd hN h4 hz (by omega))]
  rw [sumInt_sub]
  have hS : sumInt (List.range (N / 2 + 1)) (semiInd N z)
      = (S N z : Int) := by
    unfold semiInd S roughSemiprimeCount
    exact sumInt_indicator _ _
  have hG : sumInt (List.range (N / 2 + 1)) (goldInd N)
      = (G N : Int) := by
    unfold goldInd G goldbachHalfCount
    exact sumInt_indicator _ _
  rw [hS, hG]

/-- **PROVED: `R(N) = G(N) + S(N)`** for even `N ≥ 4` and
`z = ⌊N^(1/3)⌋` in bound form. Prime complements are
automatically rough, so splitting `R` by primality of the
complement gives `G` plus `S`. -/
theorem R_eq_G_add_S {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    R N z = G N + S N z := by
  obtain ⟨hz1, -⟩ := hz
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz1
  obtain ⟨k, hk⟩ := hN
  unfold R G S roughCount goldbachHalfCount roughSemiprimeCount
  rw [length_filter_partition
    (fun p => isPrimeB p && roughB z (N - p))
    (fun p => isPrimeB (N - p)) (List.range (N / 2 + 1))]
  congr 1
  apply congrArg List.length
  apply List.filter_congr
  intro p hp
  rw [List.mem_range] at hp
  by_cases hq : Prime (N - p)
  · have hrough : roughB z (N - p) = true :=
      (roughB_iff z (N - p)).mpr (rough_of_prime_gt hq (by omega))
    have hqB : isPrimeB (N - p) = true := (isPrimeB_iff_prime _).mpr hq
    simp [hrough, hqB]
  · have hqB : isPrimeB (N - p) = false :=
      (isPrimeB_eq_false_iff _).mpr hq
    simp [hqB]

/-- `R = G + S` over the rationals. -/
theorem R_eq_G_add_S_rat {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    (R N z : Rat) = (G N : Rat) + (S N z : Rat) := by
  have h := R_eq_G_add_S hN h4 hz
  rw [h]
  simp

/-- **PROVED: `2·G(N) = R(N) - 𝔏(N)`** as integers. -/
theorem two_mul_G_eq_R_sub_Lscript {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    2 * (G N : Int) = (R N z : Int) - Lscript N z := by
  have hR : (R N z : Int) = (G N : Int) + (S N z : Int) := by
    rw [R_eq_G_add_S hN h4 hz]
    simp
  rw [Lscript_eq_S_sub_G hN h4 hz]
  omega

/-- **PROVED: `2·G(N) = R(N) - 𝔏(N)`** over the rationals —
the form the conditional theorem consumes. -/
theorem two_mul_G_eq_R_sub_Lscript_rat {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    2 * (G N : Rat) = (R N z : Rat) - (Lscript N z : Rat) := by
  have h := two_mul_G_eq_R_sub_Lscript hN h4 hz
  have h' : ((2 * (G N : Int) : Int) : Rat)
      = (((R N z : Int) - Lscript N z : Int) : Rat) := by rw [h]
  simp [Rat.intCast_natCast] at h'
  grind


/-! ## New: ordered (full-symmetry) counts and correction indicators -/

/-- Ordered Goldbach count: primes `p < N` with `N-p` prime. -/
def GOrd (N : Nat) : Nat :=
  ((List.range N).filter
    (fun p => isPrimeB p && isPrimeB (N - p))).length

/-- Ordered rough count: primes `p < N` with `N-p` `z`-rough. -/
def ROrd (N z : Nat) : Nat :=
  ((List.range N).filter
    (fun p => isPrimeB p && roughB z (N - p))).length

/-- Ordered rough-nonprime count: primes `p < N` with `N-p` `z`-rough
but not prime.  Unlike the half-range `S`, this includes the unit
complement `p = N-1` when `N-1` is prime. -/
def SOrd (N z : Nat) : Nat :=
  ((List.range N).filter
    (fun p => (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))).length

/-- Ordered Goldbach pairs killed by `rho`: `p`, `N-p` prime but
`N-p` not `z`-rough (equivalently `N-p ≤ z`, proved below). -/
def SmallGold (N z : Nat) : Nat :=
  ((List.range N).filter
    (fun p => (isPrimeB p && isPrimeB (N - p)) && !roughB z (N - p))).length

/-- Unit-complement count: `p = N-1` prime (complement `1`). -/
def UnitCount (N : Nat) : Nat :=
  ((List.range N).filter
    (fun p => isPrimeB p && decide (p + 1 = N))).length

/-- Full ordered Liouville sum `Σ_{p<N, p prime} rho_z(N-p) λ(N-p)`,
sign by classification (`liouvilleSign`). -/
def LFull (N z : Nat) : Int :=
  sumInt (List.range N)
    (fun p => if isPrimeB p then rho z (N - p) * liouvilleSign (N - p)
              else 0)

/-- Indicator of a small-prime-complement Goldbach pair. -/
def smallInd (N z p : Nat) : Int :=
  if (isPrimeB p && isPrimeB (N - p)) && !roughB z (N - p) then 1 else 0

/-- Indicator of the unit complement `p + 1 = N`, `p` prime. -/
def unitInd (N p : Nat) : Int :=
  if isPrimeB p && decide (p + 1 = N) then 1 else 0

/-- Indicator of an ordered rough term. -/
def roughInd (N z p : Nat) : Int :=
  if isPrimeB p && roughB z (N - p) then 1 else 0

theorem rough_one (z : Nat) : Rough z 1 := by
  intro l hl _ hdvd
  have hle : l ≤ 1 := Nat.le_of_dvd (by decide) hdvd
  have := hl.1
  omega

theorem liouvilleSign_one : liouvilleSign 1 = 0 := by decide

/-! ## Sum infrastructure (add / append / zero / Fubini) -/

theorem sumInt_add {α : Type} (f g : α → Int) :
    ∀ l : List α,
      sumInt l (fun a => f a + g a) = sumInt l f + sumInt l g := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih =>
      show (f a + g a) + sumInt l (fun a => f a + g a)
          = (f a + sumInt l f) + (g a + sumInt l g)
      rw [ih]; omega

theorem sumInt_append {α : Type} (f : α → Int) :
    ∀ l₁ l₂ : List α,
      sumInt (l₁ ++ l₂) f = sumInt l₁ f + sumInt l₂ f := by
  intro l₁
  induction l₁ with
  | nil =>
      intro l₂
      show sumInt l₂ f = 0 + sumInt l₂ f
      omega
  | cons a l₁ ih =>
      intro l₂
      show f a + sumInt (l₁ ++ l₂) f
          = (f a + sumInt l₁ f) + sumInt l₂ f
      rw [ih l₂]; omega

theorem sumInt_zero {α : Type} :
    ∀ l : List α, sumInt l (fun _ => (0 : Int)) = 0 := by
  intro l
  induction l with
  | nil => rfl
  | cons a l ih =>
      show (0 : Int) + sumInt l (fun _ => (0 : Int)) = 0
      rw [ih]
      decide

/-- **Finite Fubini for `sumInt`**: double sums over lists swap. -/
theorem sumInt_fubini {α β : Type} (f : α → β → Int) :
    ∀ (l : List α) (m : List β),
      sumInt l (fun a => sumInt m (f a))
        = sumInt m (fun b => sumInt l (fun a => f a b)) := by
  intro l
  induction l with
  | nil =>
      intro m
      apply Eq.symm
      calc sumInt m (fun b => sumInt ([] : List α) (fun a => f a b))
          = sumInt m (fun _ => (0 : Int)) :=
            sumInt_congr (fun b _ => rfl)
        _ = 0 := sumInt_zero m
  | cons a l ih =>
      intro m
      show sumInt m (f a) + sumInt l (fun a => sumInt m (f a))
          = sumInt m (fun b => f a b + sumInt l (fun a => f a b))
      rw [ih m, sumInt_add]

/-! ## The ordered termwise identity, with its two corrections -/

/-- Termwise ordered identity: for `p < N` (no half-range restriction),
each summand of `LFull` is `semiInd - goldInd + smallInd - unitInd`.
The corrections are forced: a prime complement `q ≤ z` is killed by
`rho` (counted by `goldInd`, restored by `smallInd`), and the unit
complement `q = 1` is rough non-prime (counted by `semiInd`) with
sign `0` (removed by `unitInd`).  Every other rough non-prime
complement is semiprime by the cube classification, sign `+1`. -/
theorem term_full_eq {N z p : Nat}
    (_hN : Even N) (_h4 : 4 ≤ N) (hz : IsCubeRoot z N) (hpN : p < N) :
    (if isPrimeB p then rho z (N - p) * liouvilleSign (N - p) else 0)
      = semiInd N z p - goldInd N p + smallInd N z p - unitInd N p := by
  obtain ⟨-, hz2⟩ := hz
  by_cases hp : Prime p
  · have hpB : isPrimeB p = true := (isPrimeB_iff_prime p).mpr hp
    by_cases hq : Prime (N - p)
    · have hqB : isPrimeB (N - p) = true := (isPrimeB_iff_prime _).mpr hq
      have hunit : decide (p + 1 = N) = false :=
        decide_eq_false (by have := hq.1; omega)
      by_cases hrough : Rough z (N - p)
      · have hrB : roughB z (N - p) = true :=
          (roughB_iff z (N - p)).mpr hrough
        have hrho : rho z (N - p) = 1 := rho_eq_one_iff.mpr hrough
        have hsign : liouvilleSign (N - p) = -1 :=
          (liouvilleSign_of_prime hq).1
        simp [goldInd, semiInd, smallInd, unitInd, hpB, hqB, hrB,
          hrho, hsign, hunit]
      · have hrB : roughB z (N - p) = false := by
          cases hb : roughB z (N - p) with
          | false => rfl
          | true => exact absurd ((roughB_iff z (N - p)).mp hb) hrough
        have hrho : rho z (N - p) = 0 := rho_eq_zero_of_not_rough hrough
        simp [goldInd, semiInd, smallInd, unitInd, hpB, hqB, hrB,
          hrho, hunit]
    · have hqB : isPrimeB (N - p) = false :=
        (isPrimeB_eq_false_iff (N - p)).mpr hq
      by_cases hrough : Rough z (N - p)
      · have hrB : roughB z (N - p) = true :=
          (roughB_iff z (N - p)).mpr hrough
        have hrho : rho z (N - p) = 1 := rho_eq_one_iff.mpr hrough
        by_cases hq1 : N - p = 1
        · have hunit : decide (p + 1 = N) = true :=
            decide_eq_true (by omega)
          have hsign : liouvilleSign (N - p) = 0 := by
            rw [hq1]; exact liouvilleSign_one
          simp [goldInd, semiInd, smallInd, unitInd, hpB, hqB, hrB,
            hrho, hsign, hunit]
        · have hq2 : 2 ≤ N - p := by omega
          have hunit : decide (p + 1 = N) = false :=
            decide_eq_false (by omega)
          have hsemi : Semiprime (N - p) := by
            rcases rough_prime_or_semiprime hz2 (by omega) hq2
                hrough with hprime | ⟨r, s, hr, hs, -, -, hm⟩
            · exact absurd hprime hq
            · exact ⟨r, s, hr, hs, hm⟩
          have hsign : liouvilleSign (N - p) = 1 :=
            (liouvilleSign_of_semiprime hsemi hq).1
          simp [goldInd, semiInd, smallInd, unitInd, hpB, hqB, hrB,
            hrho, hsign, hunit]
      · have hrB : roughB z (N - p) = false := by
          cases hb : roughB z (N - p) with
          | false => rfl
          | true => exact absurd ((roughB_iff z (N - p)).mp hb) hrough
        have hrho : rho z (N - p) = 0 := rho_eq_zero_of_not_rough hrough
        have hq1 : N - p ≠ 1 := by
          intro h1
          exact hrough (h1 ▸ rough_one z)
        have hunit : decide (p + 1 = N) = false :=
          decide_eq_false (by omega)
        simp [goldInd, semiInd, smallInd, unitInd, hpB, hqB, hrB,
          hrho, hunit]
  · have hpB : isPrimeB p = false := (isPrimeB_eq_false_iff p).mpr hp
    simp [goldInd, semiInd, smallInd, unitInd, hpB]

/-- **PROVED: ordered identity with corrections.**
`LFull = SOrd - GOrd + SmallGold - UnitCount` (integers), for even
`N ≥ 4` and `z = ⌊N^{1/3}⌋` in bound form.  The naive ordered
identity without the last two terms is false in general. -/
theorem LFull_eq {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    LFull N z = (SOrd N z : Int) - (GOrd N : Int)
      + (SmallGold N z : Int) - (UnitCount N : Int) := by
  unfold LFull
  rw [sumInt_congr
    (g := fun p => semiInd N z p - goldInd N p
      + smallInd N z p - unitInd N p)
    (fun p hp_mem => by
      rw [List.mem_range] at hp_mem
      exact term_full_eq hN h4 hz hp_mem)]
  rw [sumInt_sub, sumInt_add, sumInt_sub]
  have hS : sumInt (List.range N) (semiInd N z) = (SOrd N z : Int) := by
    unfold semiInd SOrd
    exact sumInt_indicator _ _
  have hG : sumInt (List.range N) (goldInd N) = (GOrd N : Int) := by
    unfold goldInd GOrd
    exact sumInt_indicator _ _
  have hSm : sumInt (List.range N) (smallInd N z)
      = (SmallGold N z : Int) := by
    unfold smallInd SmallGold
    exact sumInt_indicator _ _
  have hU : sumInt (List.range N) (unitInd N) = (UnitCount N : Int) := by
    unfold unitInd UnitCount
    exact sumInt_indicator _ _
  rw [hS, hG, hSm, hU]

/-- Termwise rough-count identity (pure Bool algebra, no
classification): `roughInd = goldInd - smallInd + semiInd`. -/
theorem roughInd_eq (N z p : Nat) :
    roughInd N z p
      = goldInd N p - smallInd N z p + semiInd N z p := by
  unfold roughInd goldInd smallInd semiInd
  cases isPrimeB p <;> cases isPrimeB (N - p) <;> cases roughB z (N - p) <;>
    simp

/-- **PROVED: `ROrd = GOrd - SmallGold + SOrd`** (integers). -/
theorem ROrd_eq {N z : Nat} :
    (ROrd N z : Int) = (GOrd N : Int) - (SmallGold N z : Int)
      + (SOrd N z : Int) := by
  have hR : sumInt (List.range N) (roughInd N z) = (ROrd N z : Int) := by
    unfold roughInd ROrd
    exact sumInt_indicator _ _
  rw [← hR, sumInt_congr (g := fun p => goldInd N p - smallInd N z p
      + semiInd N z p) (fun p _ => roughInd_eq N z p),
    sumInt_add, sumInt_sub]
  have hG : sumInt (List.range N) (goldInd N) = (GOrd N : Int) := by
    unfold goldInd GOrd
    exact sumInt_indicator _ _
  have hSm : sumInt (List.range N) (smallInd N z)
      = (SmallGold N z : Int) := by
    unfold smallInd SmallGold
    exact sumInt_indicator _ _
  have hS : sumInt (List.range N) (semiInd N z) = (SOrd N z : Int) := by
    unfold semiInd SOrd
    exact sumInt_indicator _ _
  rw [hG, hSm, hS]

/-- **PROVED: ordered analogue of `2G = R - L`.**
`ROrd - LFull = 2 * (GOrd - SmallGold) + UnitCount`: twice the
ordered Goldbach pairs that survive `rho`, plus the unit term. -/
theorem ROrd_sub_LFull {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N) :
    (ROrd N z : Int) - LFull N z
      = 2 * ((GOrd N : Int) - (SmallGold N z : Int))
        + (UnitCount N : Int) := by
  have h1 := LFull_eq hN h4 hz
  have h2 := ROrd_eq (N := N) (z := z)
  omega

/-! ## What the corrections are, and where they live -/

/-- **PROVED: `smallInd = 1` iff `p` and `N-p` are prime and
`N-p ≤ z`** — the correction is exactly the small prime complements
that `rho` kills. -/
theorem smallInd_eq_one_iff {N z p : Nat} :
    smallInd N z p = 1 ↔ Prime p ∧ Prime (N - p) ∧ N - p ≤ z := by
  constructor
  · intro h
    have hb : ((isPrimeB p && isPrimeB (N - p))
        && !roughB z (N - p)) = true := by
      cases hb : ((isPrimeB p && isPrimeB (N - p))
          && !roughB z (N - p)) with
      | false => simp [smallInd, hb] at h
      | true => rfl
    rw [Bool.and_eq_true, Bool.and_eq_true] at hb
    obtain ⟨⟨hpB, hqB⟩, hrB⟩ := hb
    have hp : Prime p := (isPrimeB_iff_prime p).mp hpB
    have hq : Prime (N - p) := (isPrimeB_iff_prime _).mp hqB
    refine ⟨hp, hq, ?_⟩
    by_cases hle : N - p ≤ z
    · exact hle
    · exfalso
      have hrough : Rough z (N - p) := rough_of_prime_gt hq (by omega)
      have hrB' : roughB z (N - p) = true :=
        (roughB_iff z (N - p)).mpr hrough
      rw [hrB'] at hrB
      exact Bool.noConfusion hrB
  · rintro ⟨hp, hq, hle⟩
    have hpB : isPrimeB p = true := (isPrimeB_iff_prime p).mpr hp
    have hqB : isPrimeB (N - p) = true := (isPrimeB_iff_prime _).mpr hq
    have hnotrough : ¬ Rough z (N - p) := by
      intro hrough
      exact hrough (N - p) hq hle ⟨1, by omega⟩
    have hrB : roughB z (N - p) = false := by
      cases hb : roughB z (N - p) with
      | false => rfl
      | true => exact absurd ((roughB_iff z (N - p)).mp hb) hnotrough
    simp [smallInd, hpB, hqB, hrB]

/-- **PROVED: `unitInd = 1` iff `p` is prime and `p + 1 = N`.** -/
theorem unitInd_eq_one_iff {N p : Nat} :
    unitInd N p = 1 ↔ Prime p ∧ p + 1 = N := by
  constructor
  · intro h
    have hb : (isPrimeB p && decide (p + 1 = N)) = true := by
      cases hb : (isPrimeB p && decide (p + 1 = N)) with
      | false => simp [unitInd, hb] at h
      | true => rfl
    rw [Bool.and_eq_true] at hb
    exact ⟨(isPrimeB_iff_prime p).mp hb.1, of_decide_eq_true hb.2⟩
  · rintro ⟨hp, h1⟩
    simp [unitInd, (isPrimeB_iff_prime p).mpr hp, h1]

/-- Both corrections live in the upper band: a small-prime term has
`p > N/2` (since `N-p ≤ z < N/2`). -/
theorem gt_half_of_smallInd_eq_one {N z p : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N)
    (h : smallInd N z p = 1) : N / 2 < p := by
  obtain ⟨hp, hq, hle⟩ := smallInd_eq_one_iff.mp h
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz.1
  obtain ⟨k, hk⟩ := hN
  have := hp.1
  have := hq.1
  omega

/-- The unit term also lives in the upper band: `p = N-1 > N/2`. -/
theorem gt_half_of_unitInd_eq_one {N p : Nat}
    (h4 : 4 ≤ N) (h : unitInd N p = 1) : N / 2 < p := by
  obtain ⟨-, h1⟩ := unitInd_eq_one_iff.mp h
  omega

/-! ## Band split at `N/2` -/

/-- Upper-band Liouville sum: `p` with `N/2 < p < N`, written as
`p = N/2 + 1 + i`. -/
def LUpper (N z : Nat) : Int :=
  sumInt ((List.range (N - (N / 2 + 1))).map (fun i => N / 2 + 1 + i))
    (fun p => if isPrimeB p then rho z (N - p) * liouvilleSign (N - p)
              else 0)

/-- **PROVED: band decomposition `LFull = Lscript + LUpper`**
(half range `p ≤ N/2` plus upper band `N/2 < p < N`), exact for
`N ≥ 2`.  By the two lemmas above, both correction terms of
`LFull_eq` are supported in `LUpper`; the half-range identity
`Lscript = S - G` needs no correction. -/
theorem LFull_eq_Lscript_add_LUpper {N z : Nat} (h2 : 2 ≤ N) :
    LFull N z = Lscript N z + LUpper N z := by
  have hN' : N = (N / 2 + 1) + (N - (N / 2 + 1)) := by omega
  have hrange : List.range N
      = List.range (N / 2 + 1)
        ++ (List.range (N - (N / 2 + 1))).map (fun i => N / 2 + 1 + i) := by
    have h := List.range_add (n := N / 2 + 1) (m := N - (N / 2 + 1))
    rw [← hN'] at h
    exact h
  unfold LFull Lscript LUpper
  rw [hrange, sumInt_append]

/-! ## Window moment identity -/

/-- **PROVED: window moment.** For any finite list of even `N ≥ 4`
with cube-root choices `z(N)`, the window sum of `Lscript` is the
window sum of `S` minus the window sum of `G`, exactly. -/
theorem window_Lscript_eq (Ns : List Nat) (z : Nat → Nat)
    (h : ∀ N ∈ Ns, Even N ∧ 4 ≤ N ∧ IsCubeRoot (z N) N) :
    sumInt Ns (fun N => Lscript N (z N))
      = sumInt Ns (fun N => (S N (z N) : Int))
        - sumInt Ns (fun N => (G N : Int)) := by
  rw [sumInt_congr (g := fun N => (S N (z N) : Int) - (G N : Int))
    (fun N hNmem => by
      obtain ⟨hN, h4, hz⟩ := h N hNmem
      exact Lscript_eq_S_sub_G hN h4 hz)]
  exact sumInt_sub _ _ Ns

/-- **PROVED: window expansion.** The window sum of `Lscript`
expands, term by term, as the double sum over the window and the
half range of `semiInd - goldInd` (swap the two sums with
`sumInt_fubini` after extending the inner range). -/
theorem window_Lscript_expansion (Ns : List Nat) (z : Nat → Nat)
    (h : ∀ N ∈ Ns, Even N ∧ 4 ≤ N ∧ IsCubeRoot (z N) N) :
    sumInt Ns (fun N => Lscript N (z N))
      = sumInt Ns (fun N => sumInt (List.range (N / 2 + 1))
          (fun p => semiInd N (z N) p - goldInd N p)) := by
  apply sumInt_congr
  intro N hNmem
  obtain ⟨hN, h4, hz⟩ := h N hNmem
  unfold Lscript
  apply sumInt_congr
  intro p hp_mem
  rw [List.mem_range] at hp_mem
  exact term_eq_semiInd_sub_goldInd hN h4 hz (by omega)

/-! ## Numeric sanity checks (`#eval`, printed on build)

`(LFull, SOrd, GOrd, SmallGold, UnitCount, ROrd, Lscript, LUpper)`:
each line satisfies `LFull = SOrd - GOrd + SmallGold - UnitCount`,
`ROrd = GOrd - SmallGold + SOrd`, `LFull = Lscript + LUpper`, with
nonzero corrections visible (e.g. `N=100`: small prime complement
`100-97=3 ≤ z=4`; `N=12`: unit complement `12-11=1`). -/

#eval (LFull 12 2, SOrd 12 2, GOrd 12, SmallGold 12 2, UnitCount 12,
  ROrd 12 2, Lscript 12 2, LUpper 12 2)
#eval (LFull 30 3, SOrd 30 3, GOrd 30, SmallGold 30 3, UnitCount 30,
  ROrd 30 3, Lscript 30 3, LUpper 30 3)
#eval (LFull 100 4, SOrd 100 4, GOrd 100, SmallGold 100 4, UnitCount 100,
  ROrd 100 4, Lscript 100 4, LUpper 100 4)
#eval (LFull 1000 10, SOrd 1000 10, GOrd 1000, SmallGold 1000 10,
  UnitCount 1000, ROrd 1000 10, Lscript 1000 10, LUpper 1000 10)

/-! ## Axiom audit (printed on build) -/

#print axioms LFull_eq
#print axioms ROrd_eq
#print axioms ROrd_sub_LFull
#print axioms smallInd_eq_one_iff
#print axioms LFull_eq_Lscript_add_LUpper
#print axioms window_Lscript_eq
#print axioms window_Lscript_expansion
#print axioms sumInt_fubini

end DyasObjective
