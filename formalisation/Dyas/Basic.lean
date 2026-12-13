/-
DYAS (δυάς) — Goldbach, made checkable.
Lean leg: core Lean 4 only (no Mathlib). See ../README.md.

PROOF HONESTY. Nothing in this file proves Goldbach's conjecture.
Labels used throughout:
  PROVED              kernel-checked theorem in this repository
  VERIFIED-TO-BOUND   kernel-checked finite verification (Verified.lean)
  CONJECTURED         statement only, open (binary Goldbach, Hardy–Littlewood)
  STATEMENT-ONLY      statement only here; may be proved in the literature
                      (Chen, ternary Goldbach) but is NOT proved here
-/

namespace Dyas

/-! ## Elementary definitions (core Lean has no `Even`/`Odd`/`Prime`) -/

/-- `Even n` means `n = 2 * r` for some natural `r`. -/
def Even (n : Nat) : Prop := ∃ r, n = 2 * r

/-- `Odd n` means `n = 2 * k + 1` for some natural `k`. -/
def Odd (n : Nat) : Prop := ∃ k, n = 2 * k + 1

instance (n : Nat) : Decidable (Even n) :=
  if h : n % 2 = 0 then
    isTrue ⟨n / 2, by omega⟩
  else
    isFalse (fun ⟨r, hr⟩ => h (by omega))

instance (n : Nat) : Decidable (Odd n) :=
  if h : n % 2 = 1 then
    isTrue ⟨n / 2, by omega⟩
  else
    isFalse (fun ⟨k, hk⟩ => h (by omega))

/-- The standard divisor definition of primality:
`n ≥ 2` and every divisor of `n` is `1` or `n`. -/
def Prime (n : Nat) : Prop :=
  2 ≤ n ∧ ∀ d, d ∣ n → d = 1 ∨ d = n

/-- A semiprime: a product of two primes (not necessarily distinct). -/
def Semiprime (n : Nat) : Prop :=
  ∃ p q, Prime p ∧ Prime q ∧ n = p * q

/-! ## Computable primality test and its correctness (PROVED)

`noSmallDivisor n d fuel` trial-divides `n` by `d, d+1, …` while
`d * d ≤ n`. `fuel` is a structural-recursion bound; calling it with
`fuel = n` is always enough. `Nat.sqrt` is deliberately avoided: it is
not kernel-reducible, so `decide` cannot evaluate it. -/

def noSmallDivisor (n : Nat) : Nat → Nat → Bool
  | _, 0 => true
  | d, fuel + 1 =>
      if n < d * d then true
      else if n % d = 0 then false
      else noSmallDivisor n (d + 1) fuel

/-- Computable primality test (trial division up to `√n`). -/
def isPrimeB (n : Nat) : Bool :=
  decide (2 ≤ n) && noSmallDivisor n 2 n

/-- PROVED: if `e ∣ n`, `d ≤ e`, `e * e ≤ n` and the fuel reaches `e`,
the trial-division loop finds a divisor and returns `false`. -/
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

/-- PROVED: for a prime `n`, trial division from any `d ≥ 2` finds no
divisor and returns `true`. -/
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

/-- PROVED: the computable test agrees with the divisor definition.
This is what makes the certificate checker below meaningful: the
checker computes with `isPrimeB`, the statements speak of `Prime`. -/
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

/-! ## Prime basics and parity (PROVED) -/

theorem prime_two : Prime 2 := (isPrimeB_iff_prime 2).mp (by decide)
theorem prime_three : Prime 3 := (isPrimeB_iff_prime 3).mp (by decide)
theorem prime_five : Prime 5 := (isPrimeB_iff_prime 5).mp (by decide)

theorem not_prime_zero : ¬ Prime 0 := fun h => by have := h.1; omega
theorem not_prime_one : ¬ Prime 1 := fun h => by have := h.1; omega
theorem not_prime_four : ¬ Prime 4 := by
  rw [← isPrimeB_iff_prime]; decide

/-- PROVED: the only even prime is `2`. -/
theorem prime_eq_two_of_even {p : Nat} (hp : Prime p) (he : Even p) : p = 2 := by
  obtain ⟨r, hr⟩ := he
  have h2 : 2 ∣ p := ⟨r, hr⟩
  rcases hp.2 2 h2 with h | h
  · omega
  · exact h.symm

/-- PROVED: every prime is `2` or odd. -/
theorem prime_eq_two_or_odd {p : Nat} (hp : Prime p) : p = 2 ∨ Odd p := by
  by_cases h : p % 2 = 0
  · exact Or.inl (prime_eq_two_of_even hp ⟨p / 2, by omega⟩)
  · exact Or.inr ⟨p / 2, by omega⟩

/-- PROVED (parity constraint): in a Goldbach pair for an even `n > 4`,
both primes are odd. -/
theorem goldbach_pair_odd_of_gt_four {n p q : Nat}
    (hn : Even n) (h4 : 4 < n) (hp : Prime p) (hq : Prime q)
    (hsum : p + q = n) : Odd p ∧ Odd q := by
  obtain ⟨r, hr⟩ := hn
  constructor
  · rcases prime_eq_two_or_odd hp with rfl | hodd
    · exfalso
      have hq_even : Even q := ⟨r - 1, by omega⟩
      have := prime_eq_two_of_even hq hq_even
      omega
    · exact hodd
  · rcases prime_eq_two_or_odd hq with rfl | hodd
    · exfalso
      have hp_even : Even p := ⟨r - 1, by omega⟩
      have := prime_eq_two_of_even hp hp_even
      omega
    · exact hodd

/-- PROVED (wlog reduction): any Goldbach pair can be ordered so that
`p ≤ q`, and then automatically `p ≤ n / 2`. -/
theorem exists_pair_le_half {n p q : Nat}
    (hp : Prime p) (hq : Prime q) (hsum : p + q = n) :
    ∃ p' q', Prime p' ∧ Prime q' ∧ p' + q' = n ∧ p' ≤ q' ∧ p' ≤ n / 2 := by
  rcases Nat.le_total p q with h | h
  · exact ⟨p, q, hp, hq, hsum, h, by omega⟩
  · exact ⟨q, p, hq, hp, by omega, h, by omega⟩

/-! ## The statements -/

/-- CONJECTURED — binary (strong) Goldbach: every even `n > 2` is a sum
of two primes. Statement only; NOT proved here or anywhere. -/
def GoldbachBinary : Prop :=
  ∀ n, Even n → 2 < n → ∃ p q, Prime p ∧ Prime q ∧ p + q = n

/-- The `n ≥ 4` form. -/
def GoldbachGE4 : Prop :=
  ∀ n, Even n → 4 ≤ n → ∃ p q, Prime p ∧ Prime q ∧ p + q = n

/-- The `2n` form: every `2 * n` with `n ≥ 2` is a sum of two primes. -/
def GoldbachTwoN : Prop :=
  ∀ n, 2 ≤ n → ∃ p q, Prime p ∧ Prime q ∧ p + q = 2 * n

/-- The ordered (`p ≤ q`) form. -/
def GoldbachHalf : Prop :=
  ∀ n, Even n → 2 < n → ∃ p q, Prime p ∧ Prime q ∧ p + q = n ∧ p ≤ q

/-- The `p ≤ n / 2` form. -/
def GoldbachHalfDiv : Prop :=
  ∀ n, Even n → 2 < n → ∃ p q, Prime p ∧ Prime q ∧ p + q = n ∧ p ≤ n / 2

/-- PROVED: binary Goldbach ↔ the `n ≥ 4` form. -/
theorem goldbachBinary_iff_ge4 : GoldbachBinary ↔ GoldbachGE4 := by
  constructor
  · intro h n he h4; exact h n he (by omega)
  · intro h n he h2
    obtain ⟨r, hr⟩ := he
    exact h n ⟨r, hr⟩ (by omega)

/-- PROVED: binary Goldbach ↔ the `2n` form. -/
theorem goldbachBinary_iff_twoN : GoldbachBinary ↔ GoldbachTwoN := by
  constructor
  · intro h n hn; exact h (2 * n) ⟨n, rfl⟩ (by omega)
  · intro h n he h2
    obtain ⟨r, hr⟩ := he
    obtain ⟨p, q, hp, hq, hsum⟩ := h r (by omega)
    exact ⟨p, q, hp, hq, by omega⟩

/-- PROVED: binary Goldbach ↔ the ordered `p ≤ q` form. -/
theorem goldbachBinary_iff_half : GoldbachBinary ↔ GoldbachHalf := by
  constructor
  · intro h n he h2
    obtain ⟨p, q, hp, hq, hsum⟩ := h n he h2
    obtain ⟨p', q', hp', hq', hsum', hle, _⟩ := exists_pair_le_half hp hq hsum
    exact ⟨p', q', hp', hq', hsum', hle⟩
  · intro h n he h2
    obtain ⟨p, q, hp, hq, hsum, _⟩ := h n he h2
    exact ⟨p, q, hp, hq, hsum⟩

/-- PROVED: binary Goldbach ↔ the `p ≤ n / 2` form. -/
theorem goldbachBinary_iff_halfDiv : GoldbachBinary ↔ GoldbachHalfDiv := by
  constructor
  · intro h n he h2
    obtain ⟨p, q, hp, hq, hsum⟩ := h n he h2
    obtain ⟨p', q', hp', hq', hsum', _, hle⟩ := exists_pair_le_half hp hq hsum
    exact ⟨p', q', hp', hq', hsum', hle⟩
  · intro h n he h2
    obtain ⟨p, q, hp, hq, hsum, _⟩ := h n he h2
    exact ⟨p, q, hp, hq, hsum⟩

/-- STATEMENT-ONLY here — ternary (weak) Goldbach: every odd `n > 5`
is a sum of three primes. (Proved in the literature by Helfgott,
2013; NOT proved in this repository.) -/
def GoldbachTernary : Prop :=
  ∀ n, Odd n → 5 < n → ∃ p q r, Prime p ∧ Prime q ∧ Prime r ∧ p + q + r = n

/-- PROVED, conditional: binary Goldbach implies ternary Goldbach.
This does NOT prove either conjecture. -/
theorem goldbachBinary_imp_ternary (h : GoldbachBinary) : GoldbachTernary := by
  intro n hn h5
  obtain ⟨k, hk⟩ := hn
  obtain ⟨p, q, hp, hq, hsum⟩ := h (n - 3) ⟨k - 1, by omega⟩ (by omega)
  exact ⟨p, q, 3, hp, hq, prime_three, by omega⟩

/-- STATEMENT-ONLY here — Chen's theorem, threshold form: there is a
threshold `N₀` beyond which every even `n` is `p + m` with `p` prime
and `m` prime or semiprime. (Proved by Chen Jingrun, 1973;
NOT proved in this repository, and no threshold value is asserted.) -/
def ChenStatement : Prop :=
  ∃ N₀, ∀ n, Even n → N₀ ≤ n →
    ∃ p m, Prime p ∧ (Prime m ∨ Semiprime m) ∧ p + m = n

/-- Number of ordered Goldbach representations of `n`. -/
def goldbachCount (n : Nat) : Nat :=
  (List.range (n + 1)).countP (fun p => isPrimeB p && isPrimeB (n - p))

/-- PROVED by kernel computation: `100` has 12 ordered representations. -/
theorem goldbachCount_100 : goldbachCount 100 = 12 := by decide

/-- CONJECTURED — Hardy–Littlewood, finitary shadow.
The full conjecture is an asymptotic
`goldbachCount n ~ 2·C₂·(∏_{p ∣ n, p > 2} (p-1)/(p-2))·n / (log n)²`,
which needs reals, `log` and the singular series (Mathlib), not
imported here. Stated here is a precise finitary consequence:
the representation count is unbounded along even `n`.
Strictly weaker than Hardy–Littlewood; NOT proved. -/
def HardyLittlewoodFinitary : Prop :=
  ∀ k, ∃ N, ∀ n, Even n → N ≤ n → k ≤ goldbachCount n

/-! ## Certificate checker and its soundness (PROVED) -/

/-- Check a certificate list against consecutive evens from `start`:
the `i`-th entry `p` must satisfy `p ≤ start + 2i` with both `p`
and `start + 2i - p` prime. -/
def checkFrom : Nat → List Nat → Bool
  | _, [] => true
  | n, p :: ps =>
      isPrimeB p && isPrimeB (n - p) && decide (p ≤ n) && checkFrom (n + 2) ps

/-- PROVED (checker soundness): if `checkFrom start cert = true` and
`start` is even, every even `m` with `start ≤ m < start + 2 *
cert.length` is a sum of two primes. -/
theorem checkFrom_sound :
    ∀ (cert : List Nat) (start m : Nat),
      Even start → checkFrom start cert = true →
      Even m → start ≤ m → m < start + 2 * cert.length →
      ∃ p q, Prime p ∧ Prime q ∧ p + q = m := by
  intro cert
  induction cert with
  | nil =>
      intro start m _ _ _ hle hlt
      simp at hlt
      omega
  | cons p ps ih =>
      intro start m hstart hcheck hm hle hlt
      unfold checkFrom at hcheck
      rw [Bool.and_eq_true, Bool.and_eq_true, Bool.and_eq_true] at hcheck
      obtain ⟨⟨⟨hpB, hqB⟩, hple⟩, hrest⟩ := hcheck
      have hple' : p ≤ start := of_decide_eq_true hple
      by_cases hms : m = start
      · exact ⟨p, start - p,
          (isPrimeB_iff_prime p).mp hpB,
          (isPrimeB_iff_prime (start - p)).mp hqB,
          by omega⟩
      · obtain ⟨r, hr⟩ := hstart
        obtain ⟨s, hs⟩ := hm
        apply ih (start + 2) m ⟨r + 1, by omega⟩ hrest ⟨s, hs⟩ (by omega)
        simp only [List.length_cons] at hlt
        omega

/-! ## Decidability of Goldbach up to a bound (PROVED) -/

/-- Goldbach for all evens in `[4, B]`. -/
def GoldbachUpTo (B : Nat) : Prop :=
  ∀ m, Even m → 4 ≤ m → m ≤ B → ∃ p q, Prime p ∧ Prime q ∧ p + q = m

/-- Brute-force search for a Goldbach pair for `n`. -/
def hasGoldbachPairB (n : Nat) : Bool :=
  (List.range (n + 1)).any (fun p => isPrimeB p && isPrimeB (n - p))

theorem hasGoldbachPairB_iff (n : Nat) :
    hasGoldbachPairB n = true ↔ ∃ p q, Prime p ∧ Prime q ∧ p + q = n := by
  unfold hasGoldbachPairB
  rw [List.any_eq_true]
  constructor
  · rintro ⟨p, hp_mem, hpB⟩
    rw [List.mem_range] at hp_mem
    rw [Bool.and_eq_true] at hpB
    exact ⟨p, n - p,
      (isPrimeB_iff_prime p).mp hpB.1,
      (isPrimeB_iff_prime (n - p)).mp hpB.2,
      by omega⟩
  · rintro ⟨p, q, hp, hq, hsum⟩
    refine ⟨p, by rw [List.mem_range]; omega, ?_⟩
    rw [Bool.and_eq_true]
    constructor
    · exact (isPrimeB_iff_prime p).mpr hp
    · have hnp : n - p = q := by omega
      rw [hnp]
      exact (isPrimeB_iff_prime q).mpr hq

/-- Brute-force check of Goldbach for all evens in `[4, B]`. -/
def goldbachUpToB (B : Nat) : Bool :=
  (List.range (B + 1)).all
    (fun m => if Even m ∧ 4 ≤ m then hasGoldbachPairB m else true)

theorem goldbachUpToB_iff (B : Nat) :
    goldbachUpToB B = true ↔ GoldbachUpTo B := by
  unfold goldbachUpToB GoldbachUpTo
  rw [List.all_eq_true]
  constructor
  · intro h m hm h4 hmB
    have hmem := h m (by rw [List.mem_range]; omega)
    rw [ite_eq_left ⟨hm, h4⟩] at hmem
    exact (hasGoldbachPairB_iff m).mp hmem
  · intro h m hm_mem
    rw [List.mem_range] at hm_mem
    by_cases hm : Even m ∧ 4 ≤ m
    · rw [ite_eq_left hm]
      exact (hasGoldbachPairB_iff m).mpr (h m hm.1 hm.2 (by omega))
    · rw [ite_eq_right hm]

/-- PROVED: `GoldbachUpTo B` is decidable for every bound `B`. -/
instance (B : Nat) : Decidable (GoldbachUpTo B) :=
  decidable_of_decidable_of_iff (goldbachUpToB_iff B)

end Dyas
