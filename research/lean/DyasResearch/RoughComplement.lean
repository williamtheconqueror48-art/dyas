/-
RoughComplement.lean — DYAS Goldbach project, research leg.
Core Lean 4.36 only (no Mathlib), standalone: check with

    export PATH="$HOME/.elan/bin:$PATH" && lean RoughComplement.lean

THE IDENTITY. Fix an even `N ≥ 4` and `z = ⌊N^(1/3)⌋`, i.e.
`z^3 ≤ N < (z+1)^3` (taken as hypotheses on a parameter `z`; core
Lean has no cube root, and existence of such a `z` is proved below
as `exists_cube_root_bounds`). Call `m` `z`-rough if no prime
`l ≤ z` divides `m` (the indicator `ρ_N(m)` of the task). Count,
with `p` ranging over primes `p ≤ N/2`:

  L(N) = #{p : ρ_N(N-p) = 1}            (`roughCount`)
  G(N) = #{p : N-p prime}               (`goldbachHalfCount`)
  S(N) = #{(r,s) prime, z < r ≤ s,
            N/2 ≤ r*s ≤ N-2, N - r*s prime}   (`semiprimeCount`)

PROVED (`rough_eq_goldbach_add_semiprime`): `L(N) = G(N) + S(N)`
exactly. This is the elementary Chen-style separation: a rough
complement `m = N-p ≥ N/2` is prime or a product of two primes
both `> z` (three prime factors, each `≥ z+1`, would multiply to
at least `(z+1)^3 > N ≥ m`), and the two cases are counted by
`G` and `S` respectively, with unique factorisation making the
semiprime case a bijection onto the pairs `(r,s)`, `r ≤ s`.

WHAT THIS IS NOT. It proves nothing about Goldbach or Chen's
theorem: it is the exact finite bookkeeping identity separating
the prime complements from the semiprime ones. The analytic
content (lower bounds for `L`, upper bounds for `S`) is absent.

ENCODING. Counts are lengths of `List.filter` over `List.range`
(no Finset in core Lean). `S` ranges over the explicit pair list
`pairsUpTo N = [0..N] × [0..N]` (flatMap/map); the bounds
`r*s ≤ N-2` etc. cut it down to the stated set. `Prime` and the
computable test `isPrimeB` are copied verbatim from
`../../formalisation/Dyas/Basic.lean` (namespace `Dyas`), so the
primality predicate here is definitionally Dyas's; this file is
self-contained because the research directory has no Lake project
to import `Dyas.Basic` from. No placeholders or kernel-bypass tactics.
-/

namespace DyasRough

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

/-- `L(N)`: primes `p ≤ N/2` whose complement `N-p` is `z`-rough. -/
def roughCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && roughB z (N - p))).length

/-- `G(N)`: primes `p ≤ N/2` whose complement `N-p` is prime
(ordered Goldbach representations with the smaller prime first;
`p = N/2` counted once when prime). -/
def goldbachHalfCount (N : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && isPrimeB (N - p))).length

/-- The explicit pair list `[0..N] × [0..N]` over which `S` counts. -/
def pairsUpTo (N : Nat) : List (Nat × Nat) :=
  (List.range (N + 1)).flatMap
    (fun r => (List.range (N + 1)).map (fun s => (r, s)))

/-- `S(N)`: pairs `(r,s)` of primes with `z < r ≤ s`,
`N/2 ≤ r*s ≤ N-2` and `N - r*s` prime. -/
def semiprimeCount (N z : Nat) : Nat :=
  ((pairsUpTo N).filter
    (fun rs => decide (z < rs.1) && decide (rs.1 ≤ rs.2)
      && decide (N / 2 ≤ rs.1 * rs.2) && decide (rs.1 * rs.2 ≤ N - 2)
      && isPrimeB rs.1 && isPrimeB rs.2
      && isPrimeB (N - rs.1 * rs.2))).length

/-- The semiprime-complement part of `L`: primes `p ≤ N/2` with
`N-p` rough but not prime. The proof shows this count is `S(N)`. -/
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

theorem nodup_filter {α : Type} (p : α → Bool) :
    ∀ {l : List α}, l.Nodup → (l.filter p).Nodup := by
  intro l
  induction l with
  | nil => intro _; exact List.nodup_nil
  | cons a l ih =>
      intro h
      rw [List.nodup_cons] at h
      cases hp : p a with
      | false =>
          simp only [List.filter, hp]
          exact ih h.2
      | true =>
          simp only [List.filter, hp]
          rw [List.nodup_cons]
          refine ⟨?_, ih h.2⟩
          intro hmem
          rw [List.mem_filter] at hmem
          exact h.1 hmem.1

theorem nodup_map_injOn {α β : Type} (f : α → β) :
    ∀ {l : List α},
      (∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) →
      l.Nodup → (l.map f).Nodup := by
  intro l
  induction l with
  | nil => intro _ _; exact List.nodup_nil
  | cons a l ih =>
      intro hinj h
      rw [List.nodup_cons] at h
      simp only [List.map_cons]
      rw [List.nodup_cons]
      refine ⟨?_, ih (fun x hx y hy => hinj x (List.mem_cons_of_mem a hx)
        y (List.mem_cons_of_mem a hy)) h.2⟩
      intro hmem
      rw [List.mem_map] at hmem
      obtain ⟨b, hb, hfb⟩ := hmem
      have : a = b := hinj a List.mem_cons_self
        b (List.mem_cons_of_mem a hb) hfb.symm
      exact h.1 (this ▸ hb)

theorem exists_append_cons_of_mem {α : Type} {a : α} :
    ∀ {l : List α}, a ∈ l → ∃ s t, l = s ++ a :: t := by
  intro l
  induction l with
  | nil => intro h; exact absurd h List.not_mem_nil
  | cons b l ih =>
      intro h
      rw [List.mem_cons] at h
      rcases h with rfl | h
      · exact ⟨[], l, rfl⟩
      · obtain ⟨s, t, rfl⟩ := ih h
        exact ⟨b :: s, t, rfl⟩

/-- Two duplicate-free lists with the same elements have the same
length (the counting principle used for the bijection below). -/
theorem length_eq_of_nodup_of_mem_iff {α : Type} :
    ∀ {l l' : List α}, l.Nodup → l'.Nodup →
      (∀ a, a ∈ l ↔ a ∈ l') → l.length = l'.length := by
  intro l
  induction l with
  | nil =>
      intro l' _ _ hm
      cases l' with
      | nil => rfl
      | cons b l' =>
          have : b ∈ ([] : List α) := (hm b).mpr List.mem_cons_self
          exact absurd this List.not_mem_nil
  | cons a l ih =>
      intro l' hnd hnd' hm
      rw [List.nodup_cons] at hnd
      have ha : a ∈ l' := (hm a).mp List.mem_cons_self
      obtain ⟨s, t, rfl⟩ := exists_append_cons_of_mem ha
      -- `s ++ t` is duplicate-free, being `s ++ a :: t` minus `a`
      rw [List.nodup_append] at hnd'
      obtain ⟨hs, hat, hdisj⟩ := hnd'
      rw [List.nodup_cons] at hat
      have hnd_st : (s ++ t).Nodup := by
        rw [List.nodup_append]
        refine ⟨hs, hat.2, ?_⟩
        intro x hx y hy hxy
        exact hdisj x hx y (List.mem_cons_of_mem a hy) hxy
      have ha_not_st : a ∉ s ++ t := by
        rw [List.mem_append]
        rintro (h | h)
        · exact hdisj a h a List.mem_cons_self rfl
        · exact hat.1 h
      have hm' : ∀ x, x ∈ l ↔ x ∈ s ++ t := by
        intro x
        constructor
        · intro hx
          have hx' : x ∈ s ++ a :: t :=
            (hm x).mp (List.mem_cons_of_mem a hx)
          rw [List.mem_append, List.mem_cons] at hx'
          rw [List.mem_append]
          rcases hx' with h | rfl | h
          · exact Or.inl h
          · exact absurd hx hnd.1
          · exact Or.inr h
        · intro hx
          have hx' : x ∈ s ++ a :: t := by
            rw [List.mem_append] at hx ⊢
            rcases hx with h | h
            · exact Or.inl h
            · exact Or.inr (List.mem_cons_of_mem a h)
          have := (hm x).mpr hx'
          rw [List.mem_cons] at this
          rcases this with rfl | h
          · exact absurd hx ha_not_st
          · exact h
      have hlen := ih hnd.2 hnd_st hm'
      simp only [List.length_cons, List.length_append] at hlen ⊢
      omega

theorem mem_pairsUpTo {N r s : Nat} :
    (r, s) ∈ pairsUpTo N ↔ r ≤ N ∧ s ≤ N := by
  unfold pairsUpTo
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨r', hr', hmem⟩
    rw [List.mem_range] at hr'
    rw [List.mem_map] at hmem
    obtain ⟨s', hs', hpair⟩ := hmem
    rw [List.mem_range] at hs'
    have h1 : r' = r := congrArg Prod.fst hpair
    have h2 : s' = s := congrArg Prod.snd hpair
    omega
  · rintro ⟨hr, hs⟩
    exact ⟨r, List.mem_range.mpr (by omega),
      List.mem_map.mpr ⟨s, List.mem_range.mpr (by omega), rfl⟩⟩

theorem nodup_pairsUpTo (N : Nat) : (pairsUpTo N).Nodup := by
  unfold pairsUpTo
  -- induction over the outer range, generalised to any nodup list
  suffices h : ∀ l : List Nat, l.Nodup →
      (l.flatMap (fun r => (List.range (N + 1)).map (fun s => (r, s)))).Nodup by
    exact h _ List.nodup_range
  intro l
  induction l with
  | nil => intro _; exact List.nodup_nil
  | cons r l ih =>
      intro hnd
      rw [List.nodup_cons] at hnd
      simp only [List.flatMap_cons]
      rw [List.nodup_append]
      refine ⟨?_, ih hnd.2, ?_⟩
      · apply nodup_map_injOn _ _ List.nodup_range
        intro x _ y _ hxy
        exact congrArg Prod.snd hxy
      · intro x hx y hy hxy
        rw [List.mem_map] at hx
        obtain ⟨s, _, hs⟩ := hx
        rw [List.mem_flatMap] at hy
        obtain ⟨r', hr', hy⟩ := hy
        rw [List.mem_map] at hy
        obtain ⟨s', _, hs'⟩ := hy
        have h1 : r = r' := by
          have := congrArg Prod.fst (hs.trans (hxy.trans hs'.symm))
          exact this
        exact hnd.1 (h1 ▸ hr')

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

/-- Euclid's lemma: a prime dividing a product divides a factor.
Via core Lean's `Nat.Coprime.dvd_of_dvd_mul_left`. -/
theorem prime_dvd_mul {r a b : Nat} (hr : Prime r) (h : r ∣ a * b) :
    r ∣ a ∨ r ∣ b := by
  by_cases ha : r ∣ a
  · exact Or.inl ha
  · right
    have hcop : Nat.Coprime r a := by
      unfold Nat.Coprime
      rcases hr.2 (Nat.gcd r a) (Nat.gcd_dvd_left r a) with h1 | h1
      · exact h1
      · exfalso
        apply ha
        rw [← h1]
        exact Nat.gcd_dvd_right r a
    exact Nat.Coprime.dvd_of_dvd_mul_left hcop h

/-- A prime divisor of a prime equals it. -/
theorem eq_of_prime_dvd_prime {r q : Nat}
    (hr : Prime r) (hq : Prime q) (h : r ∣ q) : r = q := by
  rcases hq.2 r h with h1 | h1
  · have := hr.1; omega
  · exact h1

/-- Unique factorisation for ordered semiprimes: if `r ≤ s`,
`r' ≤ s'` are primes with `r*s = r'*s'`, then `r = r'` and
`s = s'`. (Squares `r = s` included.) -/
theorem semiprime_unique {r s r' s' : Nat}
    (hr : Prime r) (hs : Prime s) (hr' : Prime r') (hs' : Prime s')
    (hrs : r ≤ s) (hr's' : r' ≤ s') (h : r * s = r' * s') :
    r = r' ∧ s = s' := by
  have hle1 : r' ≤ r := by
    have hdvd : r ∣ r' * s' := ⟨s, h.symm⟩
    rcases prime_dvd_mul hr hdvd with hd | hd
    · have := eq_of_prime_dvd_prime hr hr' hd; omega
    · have := eq_of_prime_dvd_prime hr hs' hd; omega
  have hle2 : r ≤ r' := by
    have hdvd : r' ∣ r * s := ⟨s', h⟩
    rcases prime_dvd_mul hr' hdvd with hd | hd
    · have := eq_of_prime_dvd_prime hr' hr hd; omega
    · have := eq_of_prime_dvd_prime hr' hs hd; omega
  have hrr : r = r' := by omega
  refine ⟨hrr, ?_⟩
  apply Nat.mul_left_cancel (n := r) (by have := hr.1; omega : 0 < r)
  rw [h, hrr]

/-- A prime `q > z` is `z`-rough: its only prime divisor is itself. -/
theorem rough_of_prime_gt {z q : Nat} (hq : Prime q) (hzq : z < q) :
    Rough z q := by
  intro l hl hlz hdvd
  have := eq_of_prime_dvd_prime hl hq hdvd
  omega

/-- A product of two primes both `> z` is `z`-rough (Euclid). -/
theorem rough_mul_of_prime_gt {z r s : Nat}
    (hr : Prime r) (hs : Prime s) (hzr : z < r) (hzs : z < s) :
    Rough z (r * s) := by
  intro l hl hlz hdvd
  rcases prime_dvd_mul hl hdvd with hd | hd
  · have := eq_of_prime_dvd_prime hl hr hd; omega
  · have := eq_of_prime_dvd_prime hl hs hd; omega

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

/-- Membership in the semiprime-complement list, in Prop form. -/
theorem mem_roughSemiprime_filter {N z p : Nat} :
    p ∈ (List.range (N / 2 + 1)).filter
        (fun p => (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))
      ↔ p ≤ N / 2 ∧ Prime p ∧ Rough z (N - p) ∧ ¬ Prime (N - p) := by
  simp only [List.mem_filter, List.mem_range, Bool.and_eq_true,
    Bool.not_eq_true', isPrimeB_iff_prime, roughB_iff,
    isPrimeB_eq_false_iff]
  constructor
  · rintro ⟨h1, ⟨h2, h3⟩, h4⟩
    exact ⟨by omega, h2, h3, h4⟩
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨by omega, ⟨h2, h3⟩, h4⟩

/-- Membership in the `S`-list, in Prop form. -/
theorem mem_semiprime_filter {N z r s : Nat} :
    (r, s) ∈ (pairsUpTo N).filter
        (fun rs => decide (z < rs.1) && decide (rs.1 ≤ rs.2)
          && decide (N / 2 ≤ rs.1 * rs.2) && decide (rs.1 * rs.2 ≤ N - 2)
          && isPrimeB rs.1 && isPrimeB rs.2
          && isPrimeB (N - rs.1 * rs.2))
      ↔ z < r ∧ r ≤ s ∧ N / 2 ≤ r * s ∧ r * s ≤ N - 2
        ∧ Prime r ∧ Prime s ∧ Prime (N - r * s) := by
  simp only [List.mem_filter, Bool.and_eq_true, decide_eq_true_eq,
    isPrimeB_iff_prime]
  constructor
  · rintro ⟨-, ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩⟩
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · intro h
    obtain ⟨hzr, hrs, hge, hle, hr, hs, hp⟩ := h
    refine ⟨?_, ⟨⟨⟨⟨⟨⟨hzr, hrs⟩, hge⟩, hle⟩, hr⟩, hs⟩, hp⟩⟩
    rw [mem_pairsUpTo]
    have h1 : r ≤ r * s := by
      calc r = r * 1 := by grind
        _ ≤ r * s := Nat.mul_le_mul (Nat.le_refl r) (by have := hs.1; omega)
    have h2 : s ≤ r * s := by
      calc s = 1 * s := by grind
        _ ≤ r * s := Nat.mul_le_mul (by have := hr.1; omega) (Nat.le_refl s)
    omega

/-! ## The separation identity -/

/-- **PROVED: `L(N) = G(N) + S(N)`** for even `N ≥ 4` and
`z = ⌊N^(1/3)⌋` in bound form `z^3 ≤ N < (z+1)^3`.

Edge cases, all covered by the proof as written: `p = 2`
(complement `N-2`, prime only for `N = 4`, else rough-composite
or not rough); `p = N/2` prime (complement equals `p`, counted
once in `G`, and rough since `z < N/2`); squares `r = s` in `S`
(uniqueness `semiprime_unique` includes them). -/
theorem rough_eq_goldbach_add_semiprime {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    roughCount N z = goldbachHalfCount N + semiprimeCount N z := by
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz1
  obtain ⟨k, hk⟩ := hN
  -- Step 1: split L by whether the complement is prime.
  -- Prime complements are automatically rough (they are ≥ N/2 > z),
  -- so that part is exactly G.
  have hpart : roughCount N z
      = goldbachHalfCount N + roughSemiprimeCount N z := by
    unfold roughCount goldbachHalfCount roughSemiprimeCount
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
        (roughB_iff z (N - p)).mpr
          (rough_of_prime_gt hq (by omega))
      have hqB : isPrimeB (N - p) = true := (isPrimeB_iff_prime _).mpr hq
      simp [hrough, hqB]
    · have hqB : isPrimeB (N - p) = false :=
        (isPrimeB_eq_false_iff _).mpr hq
      simp [hqB]
  -- Step 2: the rough-but-not-prime complements are in bijection
  -- with the pairs (r,s) counted by S, via p = N - r*s.
  have hbij : roughSemiprimeCount N z = semiprimeCount N z := by
    unfold roughSemiprimeCount semiprimeCount
    have hlen :
        ((List.range (N / 2 + 1)).filter
          (fun p => (isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p))).length
        = (((pairsUpTo N).filter
          (fun rs => decide (z < rs.1) && decide (rs.1 ≤ rs.2)
            && decide (N / 2 ≤ rs.1 * rs.2)
            && decide (rs.1 * rs.2 ≤ N - 2)
            && isPrimeB rs.1 && isPrimeB rs.2
            && isPrimeB (N - rs.1 * rs.2))).map
          (fun rs => N - rs.1 * rs.2)).length := by
      apply length_eq_of_nodup_of_mem_iff
      · exact nodup_filter _ List.nodup_range
      · apply nodup_map_injOn
        · -- injectivity on the S-list: unique factorisation
          rintro ⟨r, s⟩ ha ⟨r', s'⟩ hb hab
          rw [mem_semiprime_filter] at ha hb
          obtain ⟨-, hrs, -, hle, hr, hs, -⟩ := ha
          obtain ⟨-, hr's', -, hle', hr', hs', -⟩ := hb
          have hprod : r * s = r' * s' := by
            change N - r * s = N - r' * s' at hab
            omega
          obtain ⟨h1, h2⟩ :=
            semiprime_unique hr hs hr' hs' hrs hr's' hprod
          simp [h1, h2]
        · exact nodup_filter _ (nodup_pairsUpTo N)
      · intro p
        rw [mem_roughSemiprime_filter, List.mem_map]
        constructor
        · rintro ⟨hp_half, hp_prime, hp_rough, hp_not_prime⟩
          have hp2 : 2 ≤ p := hp_prime.1
          -- classify the complement m = N - p
          have hm2 : 2 ≤ N - p := by omega
          rcases rough_prime_or_semiprime hz2 (by omega) hm2 hp_rough with
            hprime | ⟨r, s, hr, hs, hzr, hrs, hm⟩
          · exact absurd hprime hp_not_prime
          · have hprod_eq : r * s = N - p := hm.symm
            refine ⟨(r, s), ?_, ?_⟩
            · rw [mem_semiprime_filter]
              refine ⟨hzr, hrs, by change N / 2 ≤ r * s; omega,
                by change r * s ≤ N - 2; omega, hr, hs, ?_⟩
              have : N - r * s = p := by omega
              rw [this]
              exact hp_prime
            · change N - r * s = p
              omega
        · rintro ⟨⟨r, s⟩, hrs_mem, hfp⟩
          rw [mem_semiprime_filter] at hrs_mem
          obtain ⟨hzr, hrs, hge, hle, hr, hs, hp_prime⟩ := hrs_mem
          change N - r * s = p at hfp
          have hcomp : N - (N - r * s) = r * s := by omega
          refine ⟨by omega, ?_, ?_, ?_⟩
          · rw [← hfp]
            exact hp_prime
          · rw [← hfp, hcomp]
            exact rough_mul_of_prime_gt hr hs hzr (by omega)
          · rw [← hfp, hcomp]
            exact not_prime_mul hr hs
    rw [hlen, List.length_map]
  rw [hpart, hbij]

/-- Corollary with `z` supplied by `exists_cube_root_bounds`:
for every even `N ≥ 4` there is a `z` with `z^3 ≤ N < (z+1)^3`
(the floor cube root) for which `L(N) = G(N) + S(N)`. -/
theorem rough_eq_goldbach_add_semiprime_exists_z {N : Nat}
    (hN : Even N) (h4 : 4 ≤ N) :
    ∃ z, z ^ 3 ≤ N ∧ N < (z + 1) ^ 3
      ∧ roughCount N z = goldbachHalfCount N + semiprimeCount N z := by
  obtain ⟨z, hz1, hz2⟩ := exists_cube_root_bounds N
  exact ⟨z, hz1, hz2,
    rough_eq_goldbach_add_semiprime hN h4 hz1 hz2⟩

/-! ## Numeric sanity checks (`#eval`, printed on build)

`(L, G, S)` at `z = ⌊N^(1/3)⌋`; each line satisfies `L = G + S`:
N=4, z=1: (1,1,0); N=6, z=1: (2,1,1) — complement 4 = 2*2 is the
S-pair; N=10, z=2: (2,2,0); N=30, z=3: (4,3,1);
N=100, z=4: (8,6,2); N=1000, z=10: (41,28,13). -/

#eval (roughCount 4 1, goldbachHalfCount 4, semiprimeCount 4 1)
#eval (roughCount 6 1, goldbachHalfCount 6, semiprimeCount 6 1)
#eval (roughCount 10 2, goldbachHalfCount 10, semiprimeCount 10 2)
#eval (roughCount 30 3, goldbachHalfCount 30, semiprimeCount 30 3)
#eval (roughCount 100 4, goldbachHalfCount 100, semiprimeCount 100 4)
#eval (roughCount 1000 10, goldbachHalfCount 1000, semiprimeCount 1000 10)

end DyasRough
