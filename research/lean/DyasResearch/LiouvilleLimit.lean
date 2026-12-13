/-
LiouvilleLimit.lean — DYAS Goldbach project, research leg (engine 7).
Core Lean 4.36 only (no Mathlib, no Lake project), standalone: check with

    cd ~/workspace/dyas/research/lean && ~/.elan/bin/lean LiouvilleLimit.lean

THE NOTEBOOK FORMULA, EXACTLY. Fix even `N ≥ 4` and
`z = ⌊N^(1/3)⌋` in bound form `IsCubeRoot z N : z^3 ≤ N < (z+1)^3`
(core Lean has no cube root; existence of such a `z` is
`exists_cube_root_bounds`). `ρ_N(m)` is the `z`-rough indicator:
`rho z m = 1` iff no prime `l ≤ z` divides `m`, else `0`. Then

  𝔏(N) = Σ_{p ≤ N/2, p prime} ρ_N(N-p) · (-1)^{Ω(N-p)}   (`Lscript`, an `Int` sum)
  R(N) = #{p ≤ N/2 prime : N-p z-rough}                    (`R`)
  G(N) = #{p ≤ N/2 prime : N-p prime}                      (`G`)
  S(N) = #{p ≤ N/2 prime : N-p z-rough, N-p not prime}     (`S`)

`S` counts the prime `p`; by the classification below the complement
is then semiprime. (The pair-count form of `S`, over `(r,s)` with
`r ≤ s`, is proved equal to this count in `RoughComplement.lean`,
`rough_eq_goldbach_add_semiprime`; the finite identity `2G = R - 𝔏`
also appears in `AlphaIdentity.lean`. This file is the standalone
algebraic core: exact `ρ`/`𝔏` integer-sum definitions, the abstract
conditional with a scale `W'`, the BL1 hypothesis-to-Goldbach-pair
implication, and the ε-limit version.)

THE SIGN, WITHOUT A GENERAL `Ω`. On a rough complement
`2 ≤ m ≤ N < (z+1)^3` the classification
(`rough_prime_or_semiprime`) says `m` is prime or semiprime, i.e.
the true `Ω(m)` is `1` or `2` — three prime factors, each `> z`,
would multiply to at least `(z+1)^3 > N ≥ m`. So `omegaRough m`
is defined by that classification (`1` if prime, `2` if semiprime,
`0` otherwise) and `liouvilleSign m` is `-1` / `+1` / `0` in the
three cases; `sign_eq_neg_one_pow_omegaRough` states the
equivalence on the domain where it is used: there
`liouvilleSign m = (-1)^{omegaRough m}` with `omegaRough m ∈ {1,2}`,
prime iff `omegaRough m = 1`, semiprime iff `omegaRough m = 2`.
No claim is made that `omegaRough` equals `Ω` off that domain
(it does not: it is `0` on triple products, where `Ω = 3`).

PROVED HERE (kernel-checked, no placeholders):
  * `Lscript_eq_S_sub_G` : `𝔏 = S - G` (integers),
  * `R_eq_G_add_S` : `R = G + S` (naturals, hence rationals),
  * `two_mul_G_eq_R_sub_Lscript` : `2G = R - 𝔏` (integers and rationals),
  * `conditional_bound` : abstract rationals — if
    `𝔏 ≤ (1-η)R`, `c·W' ≤ R`, `2G = R - 𝔏`, `η,c,W' > 0`, then
    `η·c·W'/2 ≤ G` and `0 < G`. `W'` is an abstract positive
    rational scale (the notebook's `W(N) = 𝔖(N)N/log²N`-type
    quantity, kept reals-free: no `log`, no singular series here),
  * `goldbach_of_BL1` : the BL1 hypothesis (`BL1Hypothesis`, the two
    bounds above for every even `N ≥ N₀`, every cube-root `z`)
    implies `η·c·W'(N)/2 ≤ G(N)`, `0 < G(N)`, and an actual
    Goldbach pair `p ≤ N/2`, `p` and `N-p` prime,
  * ε-limit version over `Rat` with convergence defined by hand
    (`TendstoRat`, `absRat`): `tendsto_G_div_W` — if `R/W' → r` and
    `𝔏/W' → l` (pointwise `2G = R - 𝔏`, `W' ≠ 0`) then
    `G/W' → (r-l)/2`; `eventually_G_ge_of_tendsto` — if moreover
    `l < r` and `W' > 0` then eventually `G ≥ ((r-l)/4)·W' > 0`.

WHAT THIS IS NOT. It does not prove Goldbach, BL1, or any bound on
`R` or `𝔏`: both BL1 inputs are hypotheses here (they are OPEN —
see `../separation-liouville-bl1.md`, where the pair is shown
equivalent in strength to quantitative Goldbach). This file proves
only that the algebra from those hypotheses to `G > 0` is exact,
with the constants as stated, and that the normalised limit
statement is the ε-statement proved below.

ENCODING. Counts are lengths of `List.filter` over `List.range`
(no Finset in core Lean); `𝔏` is a `sumInt` over the same range.
`Prime`, `isPrimeB`, `Rough`, `roughB`, the classification and the
cube-root bounds are copied from `RoughComplement.lean` (namespace
renamed) so this file is self-contained; primality is definitionally
Dyas's. No `sorry`/`admit`/`native_decide` (the words occur only in
this header). `#print axioms` at the end audits the headlines.
-/

namespace DyasLiouville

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

/-! ## The conditional theorem (algebraic core, abstract `W'`) -/

/-- Pointwise equivalence, pure algebra: given `2G = R - 𝔏`,
the one-sided Liouville bound `𝔏 ≤ (1-η)R` is exactly
`ηR ≤ 2G` — `η` is twice the guaranteed prime share of rough
complements. -/
theorem liouville_le_iff {Gv Rv Lv eta : Rat}
    (hId : 2 * Gv = Rv - Lv) :
    Lv ≤ (1 - eta) * Rv ↔ eta * Rv ≤ 2 * Gv := by
  constructor <;> intro h <;> grind

/-- **Conditional bound, abstract form.** If `𝔏 ≤ (1-η)R`
(the parity-breaking input), `c·W' ≤ R` (the rough-count lower
bound at abstract positive scale `W'`), `2G = R - 𝔏`, and
`η, c, W' > 0`, then `G ≥ η·c·W'/2 > 0`: Goldbach at the scale
`W'`, with the constant exactly `ηc/2`. Both inputs are
hypotheses; neither is proved here (both are OPEN). -/
theorem conditional_bound {Gv Rv Lv eta c W' : Rat}
    (heta : 0 < eta) (hc : 0 < c) (hW : 0 < W')
    (hL : Lv ≤ (1 - eta) * Rv) (hR : c * W' ≤ Rv)
    (hId : 2 * Gv = Rv - Lv) :
    eta * c * W' / 2 ≤ Gv ∧ 0 < Gv := by
  have hshare : eta * Rv ≤ 2 * Gv := (liouville_le_iff hId).mp hL
  have hmul : eta * (c * W') ≤ eta * Rv := by
    have h1 : 0 ≤ eta * (Rv - c * W') :=
      Rat.mul_nonneg (by grind : (0 : Rat) ≤ eta) (by grind)
    have h2 : eta * (Rv - c * W') = eta * Rv - eta * (c * W') := by
      grind
    grind
  have hpos : 0 < eta * c * W' :=
    Rat.mul_pos (Rat.mul_pos heta hc) hW
  constructor <;> grind

/-- **Conditional bound at a single `N`.** The two BL1 inputs at
one even `N ≥ 4` (cube-root `z`, abstract scale value `W' > 0`)
give `G(N) ≥ η·c·W'/2 > 0`. -/
theorem conditional_bound_at_N {N z : Nat} {eta c W' : Rat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : IsCubeRoot z N)
    (heta : 0 < eta) (hc : 0 < c) (hW : 0 < W')
    (hL : (Lscript N z : Rat) ≤ (1 - eta) * (R N z : Rat))
    (hR : c * W' ≤ (R N z : Rat)) :
    eta * c * W' / 2 ≤ (G N : Rat) ∧ 0 < G N := by
  obtain ⟨hbound, hpos⟩ := conditional_bound heta hc hW hL hR
    (two_mul_G_eq_R_sub_Lscript_rat hN h4 hz)
  refine ⟨hbound, ?_⟩
  by_cases hG : G N = 0
  · rw [hG] at hpos
    simp at hpos
  · omega

/-- A positive Goldbach count is an actual Goldbach pair. -/
theorem exists_goldbach_pair_of_G_pos {N : Nat} (hG : 0 < G N) :
    ∃ p, p ≤ N / 2 ∧ Prime p ∧ Prime (N - p) := by
  unfold G goldbachHalfCount at hG
  cases hfilter :
      (List.range (N / 2 + 1)).filter
        (fun p => isPrimeB p && isPrimeB (N - p)) with
  | nil => rw [hfilter] at hG; simp at hG
  | cons p rest =>
      have hmem : p ∈ (List.range (N / 2 + 1)).filter
          (fun p => isPrimeB p && isPrimeB (N - p)) := by
        rw [hfilter]; exact List.mem_cons_self
      rw [List.mem_filter, List.mem_range, Bool.and_eq_true] at hmem
      exact ⟨p, by omega,
        (isPrimeB_iff_prime p).mp hmem.2.1,
        (isPrimeB_iff_prime (N - p)).mp hmem.2.2⟩

/-- **The BL1 hypothesis**, reals-free: there is an abstract
positive scale `W' : Nat → Rat` (the notebook's `W(N)`, up to
the constant absorbed in `c`) and constants `c, η > 0` such that
for every even `N ≥ N₀` and every cube-root `z`,
`𝔏(N) ≤ (1-η)·R(N)` and `c·W'(N) ≤ R(N)`. This is a hypothesis
definition only — BL1 is OPEN, and nothing here asserts it. -/
def BL1Hypothesis (W' : Nat → Rat) (c eta : Rat) (N0 : Nat) : Prop :=
  ∀ N z, Even N → N0 ≤ N → IsCubeRoot z N →
    (Lscript N z : Rat) ≤ (1 - eta) * (R N z : Rat)
      ∧ c * W' N ≤ (R N z : Rat)

/-- **BL1 ⟹ quantitative Goldbach, eventually.** Under
`BL1Hypothesis W' c eta N0` with `c, η > 0` and `W' > 0`, every
even `N ≥ max N₀ 4` (any cube-root `z`) satisfies
`G(N) ≥ η·c·W'(N)/2`, `0 < G(N)`, and has a Goldbach pair
`p ≤ N/2` with `p`, `N-p` prime. The implication is proved;
the hypothesis is not. -/
theorem goldbach_of_BL1 {W' : Nat → Rat} {c eta : Rat} {N0 N z : Nat}
    (hc : 0 < c) (heta : 0 < eta) (hW : ∀ n, 0 < W' n)
    (hBL1 : BL1Hypothesis W' c eta N0)
    (hN : Even N) (h4 : 4 ≤ N) (hN0 : N0 ≤ N) (hz : IsCubeRoot z N) :
    eta * c * W' N / 2 ≤ (G N : Rat) ∧ 0 < G N
      ∧ ∃ p, p ≤ N / 2 ∧ Prime p ∧ Prime (N - p) := by
  obtain ⟨hL, hR⟩ := hBL1 N z hN hN0 hz
  obtain ⟨hbound, hGpos⟩ :=
    conditional_bound_at_N hN h4 hz heta hc (hW N) hL hR
  exact ⟨hbound, hGpos, exists_goldbach_pair_of_G_pos hGpos⟩

/-! ## ε-limit version over `Rat` (convergence defined by hand) -/

/-- Absolute value on `Rat` (core Lean has no `|·|` for `Rat`). -/
def absRat (x : Rat) : Rat := if 0 ≤ x then x else -x

theorem absRat_lt_iff {x e : Rat} :
    absRat x < e ↔ x < e ∧ -e < x := by
  unfold absRat
  split <;> constructor <;> intro h <;> grind

/-- Convergence of a rational sequence, ε-definition by hand:
`a n → l` iff every `ε > 0` eventually bounds `|a n - l|`. -/
def TendstoRat (a : Nat → Rat) (l : Rat) : Prop :=
  ∀ eps : Rat, 0 < eps → ∃ N0, ∀ n, N0 ≤ n → absRat (a n - l) < eps

/-- **Limit form of the identity.** For sequences with pointwise
`2·Gₙ = Rₙ - 𝔏ₙ` and scale `W'ₙ ≠ 0`, if `Rₙ/W'ₙ → r` and
`𝔏ₙ/W'ₙ → l` then `Gₙ/W'ₙ → (r - l)/2`. (Instantiate
`Rₙ = R(Nₙ)`, `𝔏ₙ = 𝔏(Nₙ)`, `Gₙ = G(Nₙ)` for any even
`Nₙ → ∞` with cube-root choices, via
`two_mul_G_eq_R_sub_Lscript_rat`; the heuristic values are
`r = C₂(1+ln 2)`, `l = C₂(ln 2 - 1)` in `W`-units — HEURISTIC,
not asserted here.) -/
theorem tendsto_G_div_W {Rseq Lseq Gseq Wseq : Nat → Rat} {r l : Rat}
    (hId : ∀ n, 2 * Gseq n = Rseq n - Lseq n)
    (hW : ∀ n, Wseq n ≠ 0)
    (hR : TendstoRat (fun n => Rseq n / Wseq n) r)
    (hL : TendstoRat (fun n => Lseq n / Wseq n) l) :
    TendstoRat (fun n => Gseq n / Wseq n) ((r - l) / 2) := by
  intro eps heps
  obtain ⟨N1, hN1⟩ := hR eps heps
  obtain ⟨N2, hN2⟩ := hL eps heps
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have hn1 : N1 ≤ n := Nat.le_trans (Nat.le_max_left N1 N2) hn
  have hn2 : N2 ≤ n := Nat.le_trans (Nat.le_max_right N1 N2) hn
  have hR' := absRat_lt_iff.mp (hN1 n hn1)
  have hL' := absRat_lt_iff.mp (hN2 n hn2)
  have heq : Gseq n / Wseq n - (r - l) / 2
      = ((Rseq n / Wseq n - r) - (Lseq n / Wseq n - l)) / 2 := by
    have hIdn := hId n
    have hWn := hW n
    grind
  rw [heq]
  apply absRat_lt_iff.mpr
  constructor <;> grind

/-- A sequence converging to a positive limit is eventually
above half the limit. -/
theorem eventually_gt_half_of_tendsto {a : Nat → Rat} {l : Rat}
    (ha : TendstoRat a l) (hl : 0 < l) :
    ∃ N0, ∀ n, N0 ≤ n → l / 2 < a n := by
  obtain ⟨N0, hN0⟩ := ha (l / 2) (by grind)
  refine ⟨N0, fun n hn => ?_⟩
  have h := absRat_lt_iff.mp (hN0 n hn)
  grind

/-- **Limit form of the conditional theorem.** If `Rₙ/W'ₙ → r`,
`𝔏ₙ/W'ₙ → l` with `l < r`, pointwise `2Gₙ = Rₙ - 𝔏ₙ` and
`W'ₙ > 0`, then eventually `Gₙ ≥ ((r-l)/4)·W'ₙ > 0` — the
ε-version of `G ≥ ηcW'/2`, with `ηc/2` replaced by the limit
gap `(r-l)/4` (half of `(r-l)/2`, the eventual slack). The
convergence hypotheses are exactly that: hypotheses. -/
theorem eventually_G_ge_of_tendsto {Rseq Lseq Gseq Wseq : Nat → Rat}
    {r l : Rat}
    (hId : ∀ n, 2 * Gseq n = Rseq n - Lseq n)
    (hW : ∀ n, 0 < Wseq n)
    (hR : TendstoRat (fun n => Rseq n / Wseq n) r)
    (hL : TendstoRat (fun n => Lseq n / Wseq n) l)
    (hlr : l < r) :
    ∃ N0, ∀ n, N0 ≤ n →
      (r - l) / 4 * Wseq n < Gseq n ∧ 0 < Gseq n := by
  have hWne : ∀ n, Wseq n ≠ 0 := fun n => by have h := hW n; grind
  obtain ⟨N0, hN0⟩ := eventually_gt_half_of_tendsto
    (tendsto_G_div_W hId hWne hR hL) (by grind)
  refine ⟨N0, fun n hn => ?_⟩
  have hgt : (r - l) / 2 / 2 < Gseq n / Wseq n := hN0 n hn
  have hWn : 0 < Wseq n := hW n
  have hmul : ((r - l) / 4) * Wseq n < Gseq n := by
    have hdiff : 0 < (Gseq n / Wseq n - (r - l) / 4) * Wseq n :=
      Rat.mul_pos (by grind) hWn
    have heq : (Gseq n / Wseq n - (r - l) / 4) * Wseq n
        = Gseq n - (r - l) / 4 * Wseq n := by
      have hWne' : Wseq n ≠ 0 := by grind
      grind
    grind
  have hpos : 0 < (r - l) / 4 * Wseq n :=
    Rat.mul_pos (by grind) hWn
  exact ⟨hmul, by grind⟩

/-! ## Numeric sanity checks (`#eval`, printed on build)

`(R, G, S, 𝔏)` at `z = ⌊N^(1/3)⌋`; each line satisfies
`R = G + S`, `𝔏 = S - G`, `2G = R - 𝔏`:
`N=4, z=1: (1,1,0,-1)`; `N=6, z=1: (2,1,1,0)`;
`N=30, z=3: (4,3,1,-2)`; `N=100, z=4: (8,6,2,-4)`;
`N=1000, z=10: (41,28,13,-15)`. -/

#eval (R 4 1, G 4, S 4 1, Lscript 4 1)
#eval (R 6 1, G 6, S 6 1, Lscript 6 1)
#eval (R 30 3, G 30, S 30 3, Lscript 30 3)
#eval (R 100 4, G 100, S 100 4, Lscript 100 4)
#eval (R 1000 10, G 1000, S 1000 10, Lscript 1000 10)

/-! ## Axiom audit (printed on build) -/

#print axioms sign_eq_neg_one_pow_omegaRough
#print axioms Lscript_eq_S_sub_G
#print axioms R_eq_G_add_S
#print axioms two_mul_G_eq_R_sub_Lscript_rat
#print axioms conditional_bound
#print axioms goldbach_of_BL1
#print axioms tendsto_G_div_W
#print axioms eventually_G_ge_of_tendsto

end DyasLiouville
