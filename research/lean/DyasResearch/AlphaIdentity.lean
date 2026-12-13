/-
AlphaIdentity.lean — DYAS Goldbach project, research leg (Line 7).
Core Lean 4.36 only (no Mathlib), standalone: check with

    export PATH="$HOME/.elan/bin:$PATH" && lean AlphaIdentity.lean

THE α = 1/4 IDENTITY. Fix an even `N ≥ 4` and `z = ⌊N^(1/4)⌋`, i.e.
`z^4 ≤ N < (z+1)^4` (hypotheses on a parameter `z`; existence proved
below as `exists_fourth_root_bounds`). Call `m` `z`-rough if no prime
`l ≤ z` divides `m`. Count, with `p` ranging over primes `p ≤ N/2`:

  L_α(N) = #{p : N-p z-rough}                       (`roughCount`)
  G(N)   = #{p : N-p prime}                         (`goldbachHalfCount`)
  S₂(N)  = #{(r,s) prime, z < r ≤ s,
             N/2 ≤ r*s ≤ N-2, N - r*s prime}        (`semiprimeTupleCount`)
  S₃(N)  = #{(r,s,t) prime, z < r ≤ s ≤ t,
             N/2 ≤ r*s*t ≤ N-2, N - r*s*t prime}    (`tripleTupleCount`)

PROVED (`rough_eq_goldbach_add_semiprime_add_triple`):
`L_α(N) = G(N) + S₂(N) + S₃(N)` exactly. A rough complement
`m = N-p ≥ N/2` has every prime factor `> z`; four such factors
would multiply to at least `(z+1)^4 > N ≥ m`, so `Ω(m) ≤ 3`, and
the three cases `Ω = 1, 2, 3` are counted by `G`, `S₂`, `S₃`
(unique factorisation, in ordered form `r ≤ s ≤ t`, makes the
tuple counts biject with the corresponding `p`-side counts
`roughSemiCount`, `roughTripleCount`, also proved equal).

GENERAL FORM. The classification is proved parameterised
(`rough_factorisation_length_le`): for every `k`, a `z`-rough
`m ≥ 2` with `m < (z+1)^(k+1)` has a factorisation into `t` primes
each `> z` with `1 ≤ t ≤ k` (`RoughFac z m t`, the formal
`Ω(m) = t` with all factors `> z`). The cases `k = 2` (cube,
`α = 1/3`, recovering the `Ω ≤ 2` classification of
`RoughComplement.lean`) and `k = 3` (`α = 1/4`, `Ω ≤ 3`) are
corollaries. The matching lower bound `(z+1)^t ≤ m` for a
`RoughFac` is `pow_le_of_roughFac`; for a list of `t ≥ 1` primes
each `> z`, the product exceeds `z^t` (`prod_gt_pow`).

WEIGHTED FORM. For any weight `w : Nat → Rat`
(`weighted_rough_sum_decomp`):

  Σ_{p ≤ N/2 prime, N-p rough} w(Ω(N-p))
      = w(1)·G(N) + w(2)·S₂(N) + w(3)·S₃(N),

where `Ω(N-p)` is computed by `omegaClassB` (prime test, then
semiprime test, else `3` — correct exactly under the hypotheses
above, where `Ω ≤ 3`). Chen's weight `w(t) = 1 - (t-1)/2`, which
halves the semiprime case and kills the triple case, gives
`weighted = G + S₂/2` (`chen_weighted_eq`); the alternating
(Liouville) weight gives `S₂ - G - S₃` (`alt_weighted_eq`), the
parity imbalance of the rough complements.

LIOUVILLE FORM AT `α = 1/3` (BL1 finite identity, added
2026-12-13). With `z = ⌊N^(1/3)⌋` in bound form
`z^3 ≤ N < (z+1)^3`, the triple case is empty
(`roughTripleCount_eq_zero_of_cube`), the weighted decomposition
collapses to two terms (`weighted_rough_sum_decomp_cube`), and
with `R(N) := roughCount N z` and
`𝔏(N) := liouvilleRoughSum N z = Σ λ(N-p)` over the rough
complements (`λ = -1` on prime, `+1` on semiprime complements):

  `R(N) = G(N) + S₂(N)`,  `𝔏(N) = S₂(N) - G(N)`,
  `2·G(N) = R(N) - 𝔏(N)`  (`two_mul_goldbach_eq_rough_sub_liouville`),

plus the finite BL1 implication: `𝔏 ≤ (1-η)·R` with `η > 0`,
`R > 0` forces `η·R ≤ 2·G`, in particular `G > 0`
(`goldbach_pos_of_liouville_le`). This is exact finite
bookkeeping only: neither BL1 input (`R ≫ W`, resp.
`𝔏 ≤ (1-η)R` uniformly in `N`) is proved or claimed here.

WHAT THIS IS NOT. It proves nothing about Goldbach or Chen's
theorem: it is exact finite bookkeeping at roughness exponent
`1/4`, where the sieve parameter `s = log D / log z` reaches `2`
at Bombieri–Vinogradov level — the boundary at which the linear
sieve lower-bound function `f(s)` stops vanishing — at the price
of the extra term `S₃`. No lower bound for `L_α`, no upper bound
for `S₂ + S₃`, and no separation is proved. An averaged-separation
statement is formalised at the end as a definition
(`AveragedSeparationStatement`) and is explicitly NOT proved.

ENCODING. Counts are lengths of `List.filter` over explicit lists
(no Finset in core Lean). `Prime`, `isPrimeB`, `Rough`, the list
counting infrastructure and the elementary number theory are
copied from `RoughComplement.lean` (which see for provenance:
`Prime`/`isPrimeB` are definitionally Dyas's). This file is
self-contained and does not modify `RoughComplement.lean`.
No placeholders or kernel-bypass tactics.
-/

namespace DyasAlpha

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

/-- `L_α(N)`: primes `p ≤ N/2` whose complement `N-p` is `z`-rough. -/
def roughCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && roughB z (N - p))).length

/-- `G(N)`: primes `p ≤ N/2` whose complement `N-p` is prime
(ordered Goldbach representations with the smaller prime first;
`p = N/2` counted once when prime). -/
def goldbachHalfCount (N : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && isPrimeB (N - p))).length

/-- The explicit pair list `[0..N] × [0..N]` over which `S₂` counts. -/
def pairsUpTo (N : Nat) : List (Nat × Nat) :=
  (List.range (N + 1)).flatMap
    (fun r => (List.range (N + 1)).map (fun s => (r, s)))

/-- `S₂(N)`: pairs `(r,s)` of primes with `z < r ≤ s`,
`N/2 ≤ r*s ≤ N-2` and `N - r*s` prime. -/
def semiprimeTupleCount (N z : Nat) : Nat :=
  ((pairsUpTo N).filter
    (fun rs => decide (z < rs.1) && decide (rs.1 ≤ rs.2)
      && decide (N / 2 ≤ rs.1 * rs.2) && decide (rs.1 * rs.2 ≤ N - 2)
      && isPrimeB rs.1 && isPrimeB rs.2
      && isPrimeB (N - rs.1 * rs.2))).length

/-- The non-prime part of `L`: primes `p ≤ N/2` with `N-p` rough
but not prime. At `α = 1/4` this splits further into `S₂ + S₃`. -/
def roughNonPrimeCount (N z : Nat) : Nat :=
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

/-! ## General roughness: factorisation length `Ω` with factors `> z` -/

/-- `RoughFac z m t`: `m` is a product of exactly `t` primes, each
`> z`. This is the formal content of "`Ω(m) = t` and every prime
factor of `m` exceeds `z`", without defining `Ω` as a function
(which would need a uniqueness theorem before it could even be
stated). `t = 0` iff `m = 1`. -/
inductive RoughFac (z : Nat) : Nat → Nat → Prop
  | one : RoughFac z 1 0
  | mul {p m k : Nat} (hp : Prime p) (hzp : z < p)
      (h : RoughFac z m k) : RoughFac z (p * m) (k + 1)

/-- A product of `t` primes each `> z` is at least `(z+1)^t`. -/
theorem pow_le_of_roughFac {z m t : Nat} (h : RoughFac z m t) :
    (z + 1) ^ t ≤ m := by
  induction h with
  | one => simp
  | mul hp hzp _ ih =>
      have hzp' : z + 1 ≤ _ := hzp
      have hmul := Nat.mul_le_mul hzp' ih
      have e : ∀ k, (z + 1) ^ (k + 1) = (z + 1) * (z + 1) ^ k :=
        fun k => by grind
      rw [e]
      exact hmul

/-- A `RoughFac` number is `1` or `z`-rough: any prime divisor
`l ≤ z` of the product divides a factor, hence equals a prime
`> z`, or divides `1`. -/
theorem rough_of_roughFac {z m t : Nat} (h : RoughFac z m t) :
    m = 1 ∨ Rough z m := by
  induction h with
  | one => exact Or.inl rfl
  | mul hp hzp _ ih =>
      right
      intro l hl hlz hdvd
      rcases prime_dvd_mul hl hdvd with hd | hd
      · have := eq_of_prime_dvd_prime hl hp hd; omega
      · rcases ih with rfl | hrough
        · have hle := Nat.le_of_dvd (by omega : 0 < 1) hd
          have := hl.1; omega
        · exact hrough l hl hlz hd

/-- **General classification of rough numbers.** For every `k`, a
`z`-rough `m ≥ 2` with `m < (z+1)^(k+1)` factorises into `t`
primes each `> z` with `1 ≤ t ≤ k`. In words: roughness at level
`z` plus the size bound `m < (z+1)^(k+1)` forces `Ω(m) ≤ k`,
because `k+1` prime factors each `≥ z+1` would give
`m ≥ (z+1)^(k+1)`. The proof is induction on `k`, peeling off one
prime divisor (which roughness forces to exceed `z`) at each step;
the cofactor is again rough and drops below `(z+1)^k`. -/
theorem rough_factorisation_length_le (z : Nat) :
    ∀ k m, Rough z m → 2 ≤ m → m < (z + 1) ^ (k + 1) →
      ∃ t, 1 ≤ t ∧ t ≤ k ∧ RoughFac z m t := by
  intro k
  induction k with
  | zero =>
      intro m hrough hm2 hm
      exfalso
      obtain ⟨r, hr, hrm⟩ := exists_prime_dvd m hm2
      have hzr : z < r := by
        by_cases hcon : z < r
        · exact hcon
        · exact absurd hrm (hrough r hr (by omega))
      have hle := Nat.le_of_dvd (by omega : 0 < m) hrm
      have hm' : m < z + 1 := by
        have h := hm
        grind
      omega
  | succ k ih =>
      intro m hrough hm2 hm
      obtain ⟨r, hr, hrm⟩ := exists_prime_dvd m hm2
      obtain ⟨u, hu⟩ := hrm
      have hzr : z < r := by
        by_cases hcon : z < r
        · exact hcon
        · exact absurd ⟨u, hu⟩ (hrough r hr (by omega))
      by_cases hu1 : u = 1
      · refine ⟨1, by omega, by omega, ?_⟩
        rw [hu, hu1]
        exact RoughFac.mul hr hzr RoughFac.one
      · have hu2 : 2 ≤ u := by
          by_cases hu0 : u = 0
          · subst hu0; simp at hu; omega
          · omega
        have hrough_u : Rough z u := by
          intro l hl hlz hdvd
          obtain ⟨c, hc⟩ := hdvd
          exact hrough l hl hlz ⟨r * c, by rw [hu, hc]; grind⟩
        have hu_lt : u < (z + 1) ^ (k + 1) := by
          by_cases hcon : u < (z + 1) ^ (k + 1)
          · exact hcon
          · exfalso
            have hmul := Nat.mul_le_mul (show z + 1 ≤ r by omega)
              (show (z + 1) ^ (k + 1) ≤ u by omega)
            have e : (z + 1) ^ (k + 1 + 1)
                = (z + 1) * (z + 1) ^ (k + 1) := by grind
            omega
        obtain ⟨t, ht1, htk, ht⟩ := ih u hrough_u hu2 hu_lt
        refine ⟨t + 1, by omega, by omega, ?_⟩
        rw [hu]
        exact RoughFac.mul hr hzr ht

/-- Inversion at `t = 1`: a one-factor `RoughFac` is prime, `> z`. -/
theorem prime_of_roughFac_one {z m : Nat} (h : RoughFac z m 1) :
    Prime m ∧ z < m := by
  cases h with
  | mul hp hzp h' =>
      cases h' with
      | one =>
          constructor
          · simpa using hp
          · simpa using hzp

/-- Inversion at `t = 2`: a two-factor `RoughFac` is a product of
two primes, each `> z` (unordered). -/
theorem exists_semiprime_of_roughFac_two {z m : Nat}
    (h : RoughFac z m 2) :
    ∃ r s, Prime r ∧ Prime s ∧ z < r ∧ z < s ∧ m = r * s := by
  cases h with
  | mul hr hzr h' =>
      cases h' with
      | mul hs hzs h'' =>
          cases h'' with
          | one => exact ⟨_, _, hr, hs, hzr, hzs, by grind⟩

/-- Inversion at `t = 3`: a three-factor `RoughFac` is a product
of three primes, each `> z` (unordered). -/
theorem exists_triple_of_roughFac_three {z m : Nat}
    (h : RoughFac z m 3) :
    ∃ r s t, Prime r ∧ Prime s ∧ Prime t
      ∧ z < r ∧ z < s ∧ z < t ∧ m = r * s * t := by
  cases h with
  | mul hr hzr h' =>
      cases h' with
      | mul hs hzs h'' =>
          cases h'' with
          | mul ht hzt h''' =>
              cases h''' with
              | one => exact ⟨_, _, _, hr, hs, ht, hzr, hzs, hzt, by grind⟩

/-- Sorting two prime factors: `r ≤ s` at no cost. -/
theorem exists_sorted_semiprime {z a b : Nat}
    (ha : Prime a) (hb : Prime b) (hza : z < a) (hzb : z < b) :
    ∃ r s, Prime r ∧ Prime s ∧ z < r ∧ r ≤ s ∧ a * b = r * s := by
  rcases Nat.le_total a b with h | h
  · exact ⟨a, b, ha, hb, hza, h, rfl⟩
  · exact ⟨b, a, hb, ha, hzb, h, by grind⟩

/-- Sorting three prime factors: `r ≤ s ≤ t` at no cost. -/
theorem exists_sorted_triple {z a b c : Nat}
    (ha : Prime a) (hb : Prime b) (hc : Prime c)
    (hza : z < a) (hzb : z < b) (hzc : z < c) :
    ∃ r s t, Prime r ∧ Prime s ∧ Prime t
      ∧ z < r ∧ r ≤ s ∧ s ≤ t ∧ a * b * c = r * s * t := by
  rcases Nat.le_total a b with hab | hab <;>
    rcases Nat.le_total b c with hbc | hbc <;>
    rcases Nat.le_total a c with hac | hac <;>
    first
      | (exfalso; omega)
      | exact ⟨a, b, c, ha, hb, hc, hza, hab, hbc, rfl⟩
      | exact ⟨a, c, b, ha, hc, hb, hza, hac, hbc, by grind⟩
      | exact ⟨b, a, c, hb, ha, hc, hzb, hab, hac, by grind⟩
      | exact ⟨b, c, a, hb, hc, ha, hzb, hbc, hac, by grind⟩
      | exact ⟨c, a, b, hc, ha, hb, hzc, hac, hab, by grind⟩
      | exact ⟨c, b, a, hc, hb, ha, hzc, hbc, hab, by grind⟩

/-- **Classification at `α = 1/4` (`Ω ≤ 3`).** If `m ≤ N`,
`N < (z+1)^4`, `2 ≤ m` and `m` is `z`-rough, then `m` is prime, a
product `r*s` of primes with `z < r ≤ s`, or a product `r*s*t` of
primes with `z < r ≤ s ≤ t`. This is `k = 3` of the general
classification; four prime factors each `≥ z+1` would give
`m ≥ (z+1)^4 > N ≥ m`. -/
theorem rough_prime_or_semi_or_triple {z N m : Nat}
    (hz2 : N < (z + 1) ^ 4) (hmN : m ≤ N) (hm2 : 2 ≤ m)
    (hrough : Rough z m) :
    Prime m
    ∨ (∃ r s, Prime r ∧ Prime s ∧ z < r ∧ r ≤ s ∧ m = r * s)
    ∨ (∃ r s t, Prime r ∧ Prime s ∧ Prime t
        ∧ z < r ∧ r ≤ s ∧ s ≤ t ∧ m = r * s * t) := by
  obtain ⟨t, ht1, ht3, ht⟩ :=
    rough_factorisation_length_le z 3 m hrough hm2 (by show m < (z + 1) ^ 4; omega)
  have ht123 : t = 1 ∨ t = 2 ∨ t = 3 := by omega
  rcases ht123 with rfl | rfl | rfl
  · exact Or.inl (prime_of_roughFac_one ht).1
  · right; left
    obtain ⟨a, b, ha, hb, hza, hzb, hm⟩ :=
      exists_semiprime_of_roughFac_two ht
    obtain ⟨r, s, hr, hs, hzr, hrs, hprod⟩ :=
      exists_sorted_semiprime ha hb hza hzb
    exact ⟨r, s, hr, hs, hzr, hrs, by rw [hm, hprod]⟩
  · right; right
    obtain ⟨a, b, c, ha, hb, hc, hza, hzb, hzc, hm⟩ :=
      exists_triple_of_roughFac_three ht
    obtain ⟨r, s, t, hr, hs, ht', hzr, hrs, hst, hprod⟩ :=
      exists_sorted_triple ha hb hc hza hzb hzc
    exact ⟨r, s, t, hr, hs, ht', hzr, hrs, hst, by rw [hm, hprod]⟩

/-- **Classification at `α = 1/3` (`Ω ≤ 2`)**, recovered as `k = 2`
of the general classification (compare
`RoughComplement.rough_prime_or_semiprime`, proved there directly
for the cube). -/
theorem rough_prime_or_semiprime_of_cube {z N m : Nat}
    (hz2 : N < (z + 1) ^ 3) (hmN : m ≤ N) (hm2 : 2 ≤ m)
    (hrough : Rough z m) :
    Prime m ∨ ∃ r s, Prime r ∧ Prime s ∧ z < r ∧ r ≤ s ∧ m = r * s := by
  obtain ⟨t, ht1, ht2, ht⟩ :=
    rough_factorisation_length_le z 2 m hrough hm2 (by show m < (z + 1) ^ 3; omega)
  have ht12 : t = 1 ∨ t = 2 := by omega
  rcases ht12 with rfl | rfl
  · exact Or.inl (prime_of_roughFac_one ht).1
  · right
    obtain ⟨a, b, ha, hb, hza, hzb, hm⟩ :=
      exists_semiprime_of_roughFac_two ht
    obtain ⟨r, s, hr, hs, hzr, hrs, hprod⟩ :=
      exists_sorted_semiprime ha hb hza hzb
    exact ⟨r, s, hr, hs, hzr, hrs, by rw [hm, hprod]⟩

/-- `z^t < (z+1)^t` for `t ≥ 1`. -/
theorem pow_lt_pow_add_one (z : Nat) :
    ∀ t, 1 ≤ t → z ^ t < (z + 1) ^ t := by
  intro t
  induction t with
  | zero => intro h; omega
  | succ t ih =>
      intro _
      cases t with
      | zero => simp
      | succ t =>
          have h := ih (by omega)
          have h1 : (z + 1) * (z ^ (t + 1) + 1)
              ≤ (z + 1) * (z + 1) ^ (t + 1) :=
            Nat.mul_le_mul (Nat.le_refl _) h
          have e1 : z ^ (t + 1 + 1) = z * z ^ (t + 1) := by grind
          have e2 : (z + 1) ^ (t + 1 + 1)
              = (z + 1) * (z + 1) ^ (t + 1) := by grind
          rw [e1, e2]
          have h2 : z * z ^ (t + 1) < (z + 1) * (z ^ (t + 1) + 1) := by
            grind
          omega

/-- A list of primes each `> z` has product at least
`(z+1)^(length)`: the list form of `pow_le_of_roughFac`. -/
theorem pow_length_le_prod {z : Nat} :
    ∀ l : List Nat, (∀ p ∈ l, Prime p ∧ z < p) →
      (z + 1) ^ l.length ≤ l.prod := by
  intro l
  induction l with
  | nil => intro _; simp
  | cons a l ih =>
      intro h
      have ha := h a List.mem_cons_self
      have hl := ih (fun p hp => h p (List.mem_cons_of_mem a hp))
      have hmul := Nat.mul_le_mul (show z + 1 ≤ a by omega) hl
      have e : (z + 1) ^ (l.length + 1)
          = (z + 1) * (z + 1) ^ l.length := by grind
      simp only [List.length_cons, List.prod_cons]
      omega

/-- The product of `t ≥ 1` primes each `> z` exceeds `z^t`
(in fact it is at least `(z+1)^t`, by `pow_length_le_prod`). -/
theorem prod_gt_pow {z : Nat} {l : List Nat} (hl : 1 ≤ l.length)
    (h : ∀ p ∈ l, Prime p ∧ z < p) :
    z ^ l.length < l.prod :=
  Nat.lt_of_lt_of_le (pow_lt_pow_add_one z l.length hl)
    (pow_length_le_prod l h)

/-- A product `r * u` with `r` prime and `u ≥ 2` is not prime. -/
theorem not_prime_mul_of_prime {r u : Nat}
    (hr : Prime r) (hu : 2 ≤ u) : ¬ Prime (r * u) := by
  intro h
  rcases h.2 r ⟨u, rfl⟩ with h1 | h1
  · have := hr.1; omega
  · have hle : r * 2 ≤ r * u := Nat.mul_le_mul (Nat.le_refl r) hu
    have := hr.1
    omega

/-- A product of three primes is `z`-rough if each factor is `> z`
(via `RoughFac`, so no separate Euclid argument is needed). -/
theorem rough_triple_of_prime_gt {z r s t : Nat}
    (hr : Prime r) (hs : Prime s) (ht : Prime t)
    (hzr : z < r) (hzs : z < s) (hzt : z < t) :
    Rough z (r * s * t) := by
  have hfac : RoughFac z (r * s * t) 3 := by
    have e : r * s * t = r * (s * (t * 1)) := by grind
    rw [e]
    exact RoughFac.mul hr hzr
      (RoughFac.mul hs hzs (RoughFac.mul ht hzt RoughFac.one))
  rcases rough_of_roughFac hfac with h1 | hrough
  · have hge : 2 * 2 * 2 ≤ r * s * t :=
      Nat.mul_le_mul (Nat.mul_le_mul hr.1 hs.1) ht.1
    omega
  · exact hrough

/-- Unique factorisation for ordered triples: if `r ≤ s ≤ t`,
`r' ≤ s' ≤ t'` are primes with `r*s*t = r'*s'*t'`, then
`r = r'`, `s = s'`, `t = t'`. The smallest factors agree (each
divides the other product, hence equals one of its factors, hence
is `≥` its smallest factor); cancel and apply
`semiprime_unique`. -/
theorem triple_unique {r s t r' s' t' : Nat}
    (hr : Prime r) (hs : Prime s) (ht : Prime t)
    (hr' : Prime r') (hs' : Prime s') (ht' : Prime t')
    (hrs : r ≤ s) (hst : s ≤ t) (hr's' : r' ≤ s') (hs't' : s' ≤ t')
    (h : r * s * t = r' * s' * t') :
    r = r' ∧ s = s' ∧ t = t' := by
  have hle1 : r' ≤ r := by
    have hdvd : r ∣ r' * s' * t' := ⟨s * t, by rw [← h]; grind⟩
    rcases prime_dvd_mul hr hdvd with hd | hd
    · rcases prime_dvd_mul hr hd with hd | hd
      · have := eq_of_prime_dvd_prime hr hr' hd; omega
      · have := eq_of_prime_dvd_prime hr hs' hd; omega
    · have := eq_of_prime_dvd_prime hr ht' hd; omega
  have hle2 : r ≤ r' := by
    have hdvd : r' ∣ r * s * t := ⟨s' * t', by rw [h]; grind⟩
    rcases prime_dvd_mul hr' hdvd with hd | hd
    · rcases prime_dvd_mul hr' hd with hd | hd
      · have := eq_of_prime_dvd_prime hr' hr hd; omega
      · have := eq_of_prime_dvd_prime hr' hs hd; omega
    · have := eq_of_prime_dvd_prime hr' ht hd; omega
  have hrr : r = r' := by omega
  have hprod : s * t = s' * t' := by
    apply Nat.mul_left_cancel (n := r) (by have := hr.1; omega : 0 < r)
    calc r * (s * t) = r * s * t := by grind
      _ = r' * s' * t' := h
      _ = r * (s' * t') := by rw [← hrr]; grind
  obtain ⟨h1, h2⟩ := semiprime_unique hs ht hs' ht' hst hs't' hprod
  exact ⟨hrr, h1, h2⟩

/-- No number is both a product of two primes and a product of
three primes: `Ω` cannot be both `2` and `3`. (A prime factor of
the pair divides the triple, equals one of its factors, and
cancelling leaves a prime equal to a product of two primes.) -/
theorem not_semiprime_triple {a b r s t : Nat}
    (ha : Prime a) (hb : Prime b)
    (hr : Prime r) (hs : Prime s) (ht : Prime t)
    (h : a * b = r * s * t) : False := by
  have hdvd : a ∣ r * s * t := ⟨b, h.symm⟩
  have hb_eq : ∃ x y, Prime x ∧ Prime y ∧ b = x * y := by
    rcases prime_dvd_mul ha hdvd with hd | hd
    · rcases prime_dvd_mul ha hd with hd | hd
      · have har : a = r := eq_of_prime_dvd_prime ha hr hd
        refine ⟨s, t, hs, ht, ?_⟩
        apply Nat.mul_left_cancel (n := a) (by have := ha.1; omega : 0 < a)
        rw [h, har]; grind
      · have has : a = s := eq_of_prime_dvd_prime ha hs hd
        refine ⟨r, t, hr, ht, ?_⟩
        apply Nat.mul_left_cancel (n := a) (by have := ha.1; omega : 0 < a)
        rw [h, has]; grind
    · have hat : a = t := eq_of_prime_dvd_prime ha ht hd
      refine ⟨r, s, hr, hs, ?_⟩
      apply Nat.mul_left_cancel (n := a) (by have := ha.1; omega : 0 < a)
      rw [h, hat]; grind
  obtain ⟨x, y, hx, hy, hbxy⟩ := hb_eq
  exact not_prime_mul hx hy (hbxy ▸ hb)

/-- Existence of `z = ⌊N^(1/4)⌋` in bound form, for every `N`. -/
theorem exists_fourth_root_bounds (N : Nat) :
    ∃ z, z ^ 4 ≤ N ∧ N < (z + 1) ^ 4 := by
  induction N with
  | zero => exact ⟨0, by decide, by decide⟩
  | succ N ih =>
      obtain ⟨z, hz1, hz2⟩ := ih
      by_cases h : (z + 1) ^ 4 ≤ N + 1
      · refine ⟨z + 1, h, ?_⟩
        have hlt : (z + 1) ^ 4 < (z + 1 + 1) ^ 4 := by grind
        omega
      · exact ⟨z, by omega, by omega⟩

/-- From `z^4 ≤ N`, `N` even, `N ≥ 4`: `z < N/2`. This is what
makes prime complements `N-p ≥ N/2` automatically `z`-rough; it
fails without the lower fourth-power bound. -/
theorem lt_half_of_pow4_le {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : z ^ 4 ≤ N) : z < N / 2 := by
  obtain ⟨k, hk⟩ := hN
  by_cases hgoal : z < N / 2
  · exact hgoal
  · exfalso
    have hzk : k ≤ z := by omega
    have hk2 : 2 ≤ k := by omega
    have h1 : (k * k) * (k * k) ≤ (z * z) * (z * z) :=
      Nat.mul_le_mul (Nat.mul_le_mul hzk hzk) (Nat.mul_le_mul hzk hzk)
    have h2 : (2 * 2) * (2 * 2) ≤ (k * k) * (k * k) :=
      Nat.mul_le_mul (Nat.mul_le_mul hk2 hk2) (Nat.mul_le_mul hk2 hk2)
    have e1 : z ^ 4 = (z * z) * (z * z) := by grind
    have e2 : k ^ 4 = (k * k) * (k * k) := by grind
    have h3 : 8 * k ≤ k ^ 4 := by
      have hkk : 2 * 2 ≤ k * k := Nat.mul_le_mul hk2 hk2
      have h4' : (2 * 2) * (2 * k) ≤ (k * k) * (k * k) :=
        Nat.mul_le_mul hkk (Nat.mul_le_mul hk2 (Nat.le_refl k))
      omega
    omega

/-! ## The `S₃` count and the semiprime test -/

/-- The explicit triple list `[0..N] × [0..N] × [0..N]` over
which `S₃` counts. -/
def triplesUpTo (N : Nat) : List (Nat × Nat × Nat) :=
  (List.range (N + 1)).flatMap
    (fun r => (pairsUpTo N).map (fun st => (r, st.1, st.2)))

theorem mem_triplesUpTo {N r s t : Nat} :
    (r, s, t) ∈ triplesUpTo N ↔ r ≤ N ∧ s ≤ N ∧ t ≤ N := by
  unfold triplesUpTo
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨r', hr', hmem⟩
    rw [List.mem_range] at hr'
    rw [List.mem_map] at hmem
    obtain ⟨⟨s', t'⟩, hst, htriple⟩ := hmem
    rw [mem_pairsUpTo] at hst
    have h1 : r' = r := congrArg Prod.fst htriple
    have h2 : s' = s := congrArg (fun x => x.2.1) htriple
    have h3 : t' = t := congrArg (fun x => x.2.2) htriple
    omega
  · rintro ⟨hr, hs, ht⟩
    exact ⟨r, List.mem_range.mpr (by omega),
      List.mem_map.mpr ⟨(s, t), mem_pairsUpTo.mpr ⟨hs, ht⟩, rfl⟩⟩

theorem nodup_triplesUpTo (N : Nat) : (triplesUpTo N).Nodup := by
  unfold triplesUpTo
  suffices h : ∀ l : List Nat, l.Nodup →
      (l.flatMap (fun r => (pairsUpTo N).map
        (fun st => (r, st.1, st.2)))).Nodup by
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
      · apply nodup_map_injOn _ _ (nodup_pairsUpTo N)
        intro x _ y _ hxy
        have h1 : x.1 = y.1 := congrArg (fun w => w.2.1) hxy
        have h2 : x.2 = y.2 := congrArg (fun w => w.2.2) hxy
        exact Prod.ext h1 h2
      · intro x hx y hy hxy
        rw [List.mem_map] at hx
        obtain ⟨st, _, hst⟩ := hx
        rw [List.mem_flatMap] at hy
        obtain ⟨r', hr', hy⟩ := hy
        rw [List.mem_map] at hy
        obtain ⟨st', _, hst'⟩ := hy
        have h1 : r = r' :=
          congrArg Prod.fst (hst.trans (hxy.trans hst'.symm))
        exact hnd.1 (h1 ▸ hr')

/-- `S₃(N)`: triples `(r,s,t)` of primes with `z < r ≤ s ≤ t`,
`N/2 ≤ r*s*t ≤ N-2` and `N - r*s*t` prime. The prime
`p = N - r*s*t` then satisfies `p ≤ N/2`, so this counts exactly
the `p ≤ N/2` whose rough complement is a product of three
primes (proved as `roughTripleCount_eq_tripleTupleCount`). -/
def tripleTupleCount (N z : Nat) : Nat :=
  ((triplesUpTo N).filter
    (fun rst => decide (z < rst.1) && decide (rst.1 ≤ rst.2.1)
      && decide (rst.2.1 ≤ rst.2.2)
      && decide (N / 2 ≤ rst.1 * rst.2.1 * rst.2.2)
      && decide (rst.1 * rst.2.1 * rst.2.2 ≤ N - 2)
      && isPrimeB rst.1 && isPrimeB rst.2.1 && isPrimeB rst.2.2
      && isPrimeB (N - rst.1 * rst.2.1 * rst.2.2))).length

theorem isPrimeB_eq_false_iff (n : Nat) :
    isPrimeB n = false ↔ ¬ Prime n := by
  constructor
  · exact not_prime_of_isPrimeB_eq_false
  · intro h
    cases hb : isPrimeB n with
    | false => rfl
    | true => exact absurd ((isPrimeB_iff_prime n).mp hb) h

/-- Computable semiprime test: search the pair list for a
factorisation into two primes. Used to split the non-prime rough
complements into `Ω = 2` versus `Ω = 3` on the `p`-side, and to
compute `Ω(N-p)` in the weighted identity. -/
def semiprimeB (m : Nat) : Bool :=
  (pairsUpTo m).any
    (fun rs => isPrimeB rs.1 && isPrimeB rs.2 && decide (rs.1 * rs.2 = m))

theorem semiprimeB_iff (m : Nat) :
    semiprimeB m = true
      ↔ ∃ r s, Prime r ∧ Prime s ∧ r * s = m := by
  unfold semiprimeB
  rw [List.any_eq_true]
  constructor
  · rintro ⟨⟨r, s⟩, -, hb⟩
    simp only [Bool.and_eq_true, isPrimeB_iff_prime,
      decide_eq_true_eq] at hb
    exact ⟨r, s, hb.1.1, hb.1.2, hb.2⟩
  · rintro ⟨r, s, hr, hs, hm⟩
    refine ⟨(r, s), ?_, ?_⟩
    · rw [mem_pairsUpTo]
      have h1 : r ≤ r * s := by
        calc r = r * 1 := by grind
          _ ≤ r * s := Nat.mul_le_mul (Nat.le_refl r)
              (by have := hs.1; omega)
      have h2 : s ≤ r * s := by
        calc s = 1 * s := by grind
          _ ≤ r * s := Nat.mul_le_mul (by have := hr.1; omega)
              (Nat.le_refl s)
      omega
    · rw [Bool.and_eq_true, Bool.and_eq_true]
      exact ⟨⟨(isPrimeB_iff_prime r).mpr hr,
        (isPrimeB_iff_prime s).mpr hs⟩, decide_eq_true hm⟩

theorem semiprimeB_eq_false_iff (m : Nat) :
    semiprimeB m = false
      ↔ ¬ ∃ r s, Prime r ∧ Prime s ∧ r * s = m := by
  constructor
  · intro h hex
    rw [(semiprimeB_iff m).mpr hex] at h
    exact Bool.noConfusion h
  · intro h
    cases hb : semiprimeB m with
    | false => rfl
    | true => exact absurd ((semiprimeB_iff m).mp hb) h

/-- The `Ω = 2` part of `L_α`, counted on the `p`-side: primes
`p ≤ N/2` with `N-p` rough, not prime, and semiprime. Proved
equal to `S₂(N)` (`semiprimeTupleCount`) below. -/
def roughSemiCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => ((isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))
      && semiprimeB (N - p))).length

/-- The `Ω = 3` part of `L_α`, counted on the `p`-side: primes
`p ≤ N/2` with `N-p` rough, not prime, and not semiprime. Under
`N < (z+1)^4` the classification forces `Ω(N-p) = 3` here;
proved equal to `S₃(N)` (`tripleTupleCount`) below. -/
def roughTripleCount (N z : Nat) : Nat :=
  ((List.range (N / 2 + 1)).filter
    (fun p => ((isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))
      && !semiprimeB (N - p))).length

/-- Membership in the `Ω = 2` `p`-side list, in Prop form. -/
theorem mem_roughSemi_filter {N z p : Nat} :
    p ∈ (List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && semiprimeB (N - p))
      ↔ p ≤ N / 2 ∧ Prime p ∧ Rough z (N - p) ∧ ¬ Prime (N - p)
        ∧ ∃ r s, Prime r ∧ Prime s ∧ r * s = N - p := by
  simp only [List.mem_filter, List.mem_range, Bool.and_eq_true,
    Bool.not_eq_true', isPrimeB_iff_prime, roughB_iff,
    isPrimeB_eq_false_iff, semiprimeB_iff]
  constructor
  · rintro ⟨h1, ⟨⟨h2, h3⟩, h4⟩, h5⟩
    exact ⟨by omega, h2, h3, h4, h5⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    exact ⟨by omega, ⟨⟨h2, h3⟩, h4⟩, h5⟩

/-- Membership in the `Ω = 3` `p`-side list, in Prop form. -/
theorem mem_roughTriple_filter {N z p : Nat} :
    p ∈ (List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && !semiprimeB (N - p))
      ↔ p ≤ N / 2 ∧ Prime p ∧ Rough z (N - p) ∧ ¬ Prime (N - p)
        ∧ ¬ ∃ r s, Prime r ∧ Prime s ∧ r * s = N - p := by
  simp only [List.mem_filter, List.mem_range, Bool.and_eq_true,
    Bool.not_eq_true', isPrimeB_iff_prime, roughB_iff,
    isPrimeB_eq_false_iff, semiprimeB_eq_false_iff]
  constructor
  · rintro ⟨h1, ⟨⟨h2, h3⟩, h4⟩, h5⟩
    exact ⟨by omega, h2, h3, h4, h5⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    exact ⟨by omega, ⟨⟨h2, h3⟩, h4⟩, h5⟩

/-- Membership in the `S₂`-list, in Prop form. -/
theorem mem_semiprimeTuple_filter {N z r s : Nat} :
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
        _ ≤ r * s := Nat.mul_le_mul (Nat.le_refl r)
            (by have := hs.1; omega)
    have h2 : s ≤ r * s := by
      calc s = 1 * s := by grind
        _ ≤ r * s := Nat.mul_le_mul (by have := hr.1; omega)
            (Nat.le_refl s)
    omega

/-- Membership in the `S₃`-list, in Prop form. -/
theorem mem_tripleTuple_filter {N z r s t : Nat} :
    (r, s, t) ∈ (triplesUpTo N).filter
        (fun rst => decide (z < rst.1) && decide (rst.1 ≤ rst.2.1)
          && decide (rst.2.1 ≤ rst.2.2)
          && decide (N / 2 ≤ rst.1 * rst.2.1 * rst.2.2)
          && decide (rst.1 * rst.2.1 * rst.2.2 ≤ N - 2)
          && isPrimeB rst.1 && isPrimeB rst.2.1 && isPrimeB rst.2.2
          && isPrimeB (N - rst.1 * rst.2.1 * rst.2.2))
      ↔ z < r ∧ r ≤ s ∧ s ≤ t ∧ N / 2 ≤ r * s * t ∧ r * s * t ≤ N - 2
        ∧ Prime r ∧ Prime s ∧ Prime t ∧ Prime (N - r * s * t) := by
  simp only [List.mem_filter, Bool.and_eq_true, decide_eq_true_eq,
    isPrimeB_iff_prime]
  constructor
  · rintro ⟨-, ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩⟩
    exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
  · intro h
    obtain ⟨hzr, hrs, hst, hge, hle, hr, hs, ht, hp⟩ := h
    refine ⟨?_, ⟨⟨⟨⟨⟨⟨⟨⟨hzr, hrs⟩, hst⟩, hge⟩, hle⟩, hr⟩, hs⟩, ht⟩,
      hp⟩⟩
    rw [mem_triplesUpTo]
    have hrs_le : r * s ≤ r * s * t := by
      calc r * s = (r * s) * 1 := by grind
        _ ≤ (r * s) * t := Nat.mul_le_mul (Nat.le_refl _)
            (by have := ht.1; omega)
    have h1 : r ≤ r * s * t := by
      have hr_le : r ≤ r * s := by
        calc r = r * 1 := by grind
          _ ≤ r * s := Nat.mul_le_mul (Nat.le_refl r)
              (by have := hs.1; omega)
      omega
    have h2 : s ≤ r * s * t := by
      have hs_le : s ≤ r * s := by
        calc s = 1 * s := by grind
          _ ≤ r * s := Nat.mul_le_mul (by have := hr.1; omega)
              (Nat.le_refl s)
      omega
    have h3 : t ≤ r * s * t := by
      calc t = 1 * t := by grind
        _ ≤ (r * s) * t := Nat.mul_le_mul
            (by have h4 : 2 * 2 ≤ r * s :=
                  Nat.mul_le_mul hr.1 hs.1
                omega)
            (Nat.le_refl t)
    omega

/-! ## Bijections between the `p`-side counts and `S₂`, `S₃` -/

/-- The `Ω = 2` `p`-side count equals `S₂(N)`, via `p = N - r*s`
and ordered semiprime uniqueness. No hypothesis on `z` is needed:
roughness of `N-p` forces both semiprime factors `> z`, and
conversely `z < r ≤ s` makes `r*s` rough. -/
theorem roughSemiCount_eq_semiprimeTupleCount {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) :
    roughSemiCount N z = semiprimeTupleCount N z := by
  obtain ⟨k, hk⟩ := hN
  unfold roughSemiCount semiprimeTupleCount
  have hlen :
      ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && semiprimeB (N - p))).length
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
      · rintro ⟨r, s⟩ ha ⟨r', s'⟩ hb hab
        rw [mem_semiprimeTuple_filter] at ha hb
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
      rw [mem_roughSemi_filter, List.mem_map]
      constructor
      · rintro ⟨hp_half, hp_prime, hp_rough, -, a, b, ha, hb, hab⟩
        have hp2 : 2 ≤ p := hp_prime.1
        have hza : z < a := by
          by_cases hcon : z < a
          · exact hcon
          · exact absurd ⟨b, hab.symm⟩ (hp_rough a ha (by omega))
        have hzb : z < b := by
          by_cases hcon : z < b
          · exact hcon
          · exact absurd ⟨a, by rw [← hab]; grind⟩
              (hp_rough b hb (by omega))
        obtain ⟨r, s, hr, hs, hzr, hrs, hprod⟩ :=
          exists_sorted_semiprime ha hb hza hzb
        have hprod_eq : r * s = N - p := by rw [← hprod]; exact hab
        refine ⟨(r, s), ?_, ?_⟩
        · rw [mem_semiprimeTuple_filter]
          refine ⟨hzr, hrs, by change N / 2 ≤ r * s; omega,
            by change r * s ≤ N - 2; omega, hr, hs, ?_⟩
          have heq : N - r * s = p := by omega
          rw [heq]
          exact hp_prime
        · change N - r * s = p
          omega
      · rintro ⟨⟨r, s⟩, hrs_mem, hfp⟩
        rw [mem_semiprimeTuple_filter] at hrs_mem
        obtain ⟨hzr, hrs, hge, hle, hr, hs, hp_prime⟩ := hrs_mem
        change N - r * s = p at hfp
        have hcomp : N - (N - r * s) = r * s := by omega
        refine ⟨by omega, ?_, ?_, ?_, ?_⟩
        · rw [← hfp]
          exact hp_prime
        · rw [← hfp, hcomp]
          exact rough_mul_of_prime_gt hr hs hzr (by omega)
        · rw [← hfp, hcomp]
          exact not_prime_mul hr hs
        · rw [← hfp, hcomp]
          exact ⟨r, s, hr, hs, rfl⟩
  rw [hlen, List.length_map]

/-- The `Ω = 3` `p`-side count equals `S₃(N)`, via
`p = N - r*s*t` and ordered triple uniqueness. The hypothesis
`N < (z+1)^4` is essential in the forward direction: it is what
forces a rough, non-prime, non-semiprime complement to have
`Ω = 3` rather than `Ω ≥ 4`. -/
theorem roughTripleCount_eq_tripleTupleCount {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz2 : N < (z + 1) ^ 4) :
    roughTripleCount N z = tripleTupleCount N z := by
  obtain ⟨k, hk⟩ := hN
  unfold roughTripleCount tripleTupleCount
  have hlen :
      ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && !semiprimeB (N - p))).length
      = (((triplesUpTo N).filter
        (fun rst => decide (z < rst.1) && decide (rst.1 ≤ rst.2.1)
          && decide (rst.2.1 ≤ rst.2.2)
          && decide (N / 2 ≤ rst.1 * rst.2.1 * rst.2.2)
          && decide (rst.1 * rst.2.1 * rst.2.2 ≤ N - 2)
          && isPrimeB rst.1 && isPrimeB rst.2.1 && isPrimeB rst.2.2
          && isPrimeB (N - rst.1 * rst.2.1 * rst.2.2))).map
        (fun rst => N - rst.1 * rst.2.1 * rst.2.2)).length := by
    apply length_eq_of_nodup_of_mem_iff
    · exact nodup_filter _ List.nodup_range
    · apply nodup_map_injOn
      · rintro ⟨r, s, t⟩ ha ⟨r', s', t'⟩ hb hab
        rw [mem_tripleTuple_filter] at ha hb
        obtain ⟨-, hrs, hst, -, hle, hr, hs, ht, -⟩ := ha
        obtain ⟨-, hr's', hs't', -, hle', hr', hs', ht', -⟩ := hb
        have hprod : r * s * t = r' * s' * t' := by
          change N - r * s * t = N - r' * s' * t' at hab
          omega
        obtain ⟨h1, h2, h3⟩ := triple_unique hr hs ht hr' hs' ht'
          hrs hst hr's' hs't' hprod
        simp [h1, h2, h3]
      · exact nodup_filter _ (nodup_triplesUpTo N)
    · intro p
      rw [mem_roughTriple_filter, List.mem_map]
      constructor
      · rintro ⟨hp_half, hp_prime, hp_rough, hp_not_prime, hp_nonsemi⟩
        have hp2 : 2 ≤ p := hp_prime.1
        have hm2 : 2 ≤ N - p := by omega
        rcases rough_prime_or_semi_or_triple hz2 (by omega) hm2
            hp_rough with
          hprime | ⟨r, s, hr, hs, -, -, hm⟩
          | ⟨r, s, t, hr, hs, ht, hzr, hrs, hst, hm⟩
        · exact absurd hprime hp_not_prime
        · exact absurd ⟨r, s, hr, hs, hm.symm⟩ hp_nonsemi
        · have hprod_eq : r * s * t = N - p := hm.symm
          refine ⟨(r, s, t), ?_, ?_⟩
          · rw [mem_tripleTuple_filter]
            refine ⟨hzr, hrs, hst,
              by change N / 2 ≤ r * s * t; omega,
              by change r * s * t ≤ N - 2; omega, hr, hs, ht, ?_⟩
            have heq : N - r * s * t = p := by omega
            rw [heq]
            exact hp_prime
          · change N - r * s * t = p
            omega
      · rintro ⟨⟨r, s, t⟩, hrst_mem, hfp⟩
        rw [mem_tripleTuple_filter] at hrst_mem
        obtain ⟨hzr, hrs, hst, hge, hle, hr, hs, ht, hp_prime⟩ :=
          hrst_mem
        change N - r * s * t = p at hfp
        have hcomp : N - (N - r * s * t) = r * s * t := by omega
        refine ⟨by omega, ?_, ?_, ?_, ?_⟩
        · rw [← hfp]
          exact hp_prime
        · rw [← hfp, hcomp]
          exact rough_triple_of_prime_gt hr hs ht hzr (by omega)
            (by omega)
        · rw [← hfp, hcomp]
          have e : r * s * t = r * (s * t) := by grind
          rw [e]
          exact not_prime_mul_of_prime hr
            (by have h4' : 2 * 2 ≤ s * t := Nat.mul_le_mul hs.1 ht.1
                omega)
        · rw [← hfp, hcomp]
          rintro ⟨a, b, ha, hb, hab⟩
          exact not_semiprime_triple ha hb hr hs ht hab
  rw [hlen, List.length_map]

/-! ## The `α = 1/4` separation identity -/

/-- **PROVED: `L_α(N) = G(N) + S₂(N) + S₃(N)`** for even `N ≥ 4`
and `z = ⌊N^(1/4)⌋` in bound form `z^4 ≤ N < (z+1)^4`.

The lower bound `z^4 ≤ N` is used only through `z < N/2`
(`lt_half_of_pow4_le`), which makes prime complements
automatically rough, so `G ⊆ L_α`. The upper bound
`N < (z+1)^4` is what caps `Ω(N-p) ≤ 3`. Edge cases: `p = 2`;
`p = N/2` prime (complement `= p`, counted once in `G`, rough
since `z < N/2`); equal factors `r = s`, `s = t` in `S₂`, `S₃`
(uniqueness lemmas include them); small `N` with `z = 1`
(e.g. `N = 16`, `z = 2` is the first case with `z ≥ 2`). -/
theorem rough_eq_goldbach_add_semiprime_add_triple {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 4 ≤ N) (hz2 : N < (z + 1) ^ 4) :
    roughCount N z
      = goldbachHalfCount N + semiprimeTupleCount N z
        + tripleTupleCount N z := by
  have hzhalf : z < N / 2 := lt_half_of_pow4_le hN h4 hz1
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  -- Step 1: split `L_α` by whether the complement is prime.
  -- Prime complements are automatically rough (they are `≥ N/2 > z`),
  -- so that part is exactly `G`.
  have hpart : roughCount N z
      = goldbachHalfCount N + roughNonPrimeCount N z := by
    unfold roughCount goldbachHalfCount roughNonPrimeCount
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
  -- Step 2: split the non-prime rough complements by the
  -- semiprime test: `Ω = 2` versus `Ω = 3`.
  have hpart2 : roughNonPrimeCount N z
      = roughSemiCount N z + roughTripleCount N z := by
    unfold roughNonPrimeCount roughSemiCount roughTripleCount
    exact length_filter_partition
      (fun p => (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))
      (fun p => semiprimeB (N - p)) (List.range (N / 2 + 1))
  rw [hpart, hpart2,
    roughSemiCount_eq_semiprimeTupleCount hN h4,
    roughTripleCount_eq_tripleTupleCount hN h4 hz2]
  omega

/-- Corollary with `z` supplied by `exists_fourth_root_bounds`:
for every even `N ≥ 4` there is a `z` with `z^4 ≤ N < (z+1)^4`
(the floor fourth root) for which `L_α(N) = G(N) + S₂(N) + S₃(N)`. -/
theorem rough_eq_goldbach_add_semiprime_add_triple_exists_z {N : Nat}
    (hN : Even N) (h4 : 4 ≤ N) :
    ∃ z, z ^ 4 ≤ N ∧ N < (z + 1) ^ 4
      ∧ roughCount N z
        = goldbachHalfCount N + semiprimeTupleCount N z
          + tripleTupleCount N z := by
  obtain ⟨z, hz1, hz2⟩ := exists_fourth_root_bounds N
  exact ⟨z, hz1, hz2,
    rough_eq_goldbach_add_semiprime_add_triple hN h4 hz1 hz2⟩

/-! ## Weighted identity -/

theorem eq_false_of_not_eq_true {b : Bool} (h : (!b) = true) :
    b = false := by
  cases b with
  | false => rfl
  | true => simp at h

/-- Sum of a rational-valued function over a list (core Lean has
no `Finset.sum`). -/
def sumRat {α : Type} (l : List α) (f : α → Rat) : Rat :=
  l.foldr (fun a acc => f a + acc) 0

theorem sumRat_cons {α : Type} (a : α) (l : List α) (f : α → Rat) :
    sumRat (a :: l) f = f a + sumRat l f := rfl

/-- Partition a filtered rational sum by a second boolean
predicate (the additive analogue of `length_filter_partition`). -/
theorem sumRat_filter_partition {α : Type} (p q : α → Bool)
    (f : α → Rat) :
    ∀ l : List α,
      sumRat (l.filter p) f
        = sumRat (l.filter (fun a => p a && q a)) f
          + sumRat (l.filter (fun a => p a && !q a)) f := by
  intro l
  induction l with
  | nil => show (0 : Rat) = 0 + 0; grind
  | cons a l ih =>
      cases hp : p a <;> cases hq : q a <;>
        simp [List.filter, hp, hq, sumRat_cons, ih] <;> grind

/-- A constant summand sums to the constant times the length. -/
theorem sumRat_const {α : Type} {f : α → Rat} {c : Rat} :
    ∀ l : List α, (∀ a ∈ l, f a = c) →
      sumRat l f = c * (l.length : Rat) := by
  intro l
  induction l with
  | nil => intro _; simp [sumRat]
  | cons a l ih =>
      intro h
      rw [sumRat_cons,
        ih (fun x hx => h x (List.mem_cons_of_mem a hx)),
        h a List.mem_cons_self]
      simp only [List.length_cons]
      grind

/-- Computable `Ω(m)` class, truncated at `3`: `1` if `m` is
prime, `2` if `m` is semiprime, else `3`. This equals the true
`Ω(m)` exactly when `Ω(m) ≤ 3` — in particular for rough
complements `m = N-p ≤ N < (z+1)^4` by the classification above,
which is the only use made of it. For `Ω(m) ≥ 4` it returns `3`
and is simply wrong; no claim is made there. -/
def omegaClassB (m : Nat) : Nat :=
  if isPrimeB m then 1 else if semiprimeB m then 2 else 3

/-- The weighted rough count
`Σ_{p ≤ N/2 prime, N-p rough} w(Ω(N-p))` for a rational weight
`w`, with `Ω` computed by `omegaClassB`. -/
def weightedRoughSum (N z : Nat) (w : Nat → Rat) : Rat :=
  sumRat ((List.range (N / 2 + 1)).filter
    (fun p => isPrimeB p && roughB z (N - p)))
    (fun p => w (omegaClassB (N - p)))

/-- **PROVED: weighted decomposition at `α = 1/4`.** For every
weight `w : Nat → Rat`, even `N ≥ 4` and `z^4 ≤ N < (z+1)^4`,

  `Σ_{p ≤ N/2 prime, N-p rough} w(Ω(N-p))
     = w(1)·G(N) + w(2)·S₂(N) + w(3)·S₃(N)`.

The unweighted identity is the case `w ≡ 1` (not separately
derived, since `rough_eq_goldbach_add_semiprime_add_triple` is
proved directly over `Nat`). -/
theorem weighted_rough_sum_decomp {N z : Nat} (w : Nat → Rat)
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 4 ≤ N) (hz2 : N < (z + 1) ^ 4) :
    weightedRoughSum N z w
      = w 1 * (goldbachHalfCount N : Rat)
        + w 2 * (semiprimeTupleCount N z : Rat)
        + w 3 * (tripleTupleCount N z : Rat) := by
  have hzhalf : z < N / 2 := lt_half_of_pow4_le hN h4 hz1
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  -- The three pieces of the sum, each constant.
  have hG : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => (isPrimeB p && roughB z (N - p))
          && isPrimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = w 1 * (goldbachHalfCount N : Rat) := by
    rw [sumRat_const (c := w 1) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true] at hp
      simp [omegaClassB, hp.2])]
    congr 1
    unfold goldbachHalfCount
    apply congrArg (fun n : Nat => (n : Rat))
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
  have hS2 : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && semiprimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = w 2 * (semiprimeTupleCount N z : Rat) := by
    rw [sumRat_const (c := w 2) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true, Bool.and_eq_true] at hp
      have h1 : isPrimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.1.2
      simp [omegaClassB, h1, hp.2.2])]
    congr 1
    have hlen : ((List.range (N / 2 + 1)).filter
          (fun p => ((isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p)) && semiprimeB (N - p))).length
        = semiprimeTupleCount N z :=
      roughSemiCount_eq_semiprimeTupleCount hN h4
    rw [hlen]
  have hS3 : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && !semiprimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = w 3 * (tripleTupleCount N z : Rat) := by
    rw [sumRat_const (c := w 3) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true, Bool.and_eq_true] at hp
      have h1 : isPrimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.1.2
      have h2 : semiprimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.2
      simp [omegaClassB, h1, h2])]
    congr 1
    have hlen : ((List.range (N / 2 + 1)).filter
          (fun p => ((isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p)) && !semiprimeB (N - p))).length
        = tripleTupleCount N z :=
      roughTripleCount_eq_tripleTupleCount hN h4 hz2
    rw [hlen]
  -- Split the sum by primality, then by the semiprime test.
  calc weightedRoughSum N z w
      = sumRat ((List.range (N / 2 + 1)).filter
            (fun p => (isPrimeB p && roughB z (N - p))
              && isPrimeB (N - p)))
            (fun p => w (omegaClassB (N - p)))
        + sumRat ((List.range (N / 2 + 1)).filter
            (fun p => ((isPrimeB p && roughB z (N - p))
              && !isPrimeB (N - p)) && semiprimeB (N - p)))
            (fun p => w (omegaClassB (N - p)))
        + sumRat ((List.range (N / 2 + 1)).filter
            (fun p => ((isPrimeB p && roughB z (N - p))
              && !isPrimeB (N - p)) && !semiprimeB (N - p)))
            (fun p => w (omegaClassB (N - p))) := by
        unfold weightedRoughSum
        rw [sumRat_filter_partition
          (fun p => isPrimeB p && roughB z (N - p))
          (fun p => isPrimeB (N - p)) _
          (List.range (N / 2 + 1)),
          sumRat_filter_partition
          (fun p => (isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p))
          (fun p => semiprimeB (N - p)) _
          (List.range (N / 2 + 1))]
        grind
    _ = w 1 * (goldbachHalfCount N : Rat)
        + w 2 * (semiprimeTupleCount N z : Rat)
        + w 3 * (tripleTupleCount N z : Rat) := by
        rw [hG, hS2, hS3]

/-- Chen's weight `w(t) = 1 - (t-1)/2`: `1` on primes, `1/2` on
semiprimes, `0` on triple products. (In Chen's theorem the
analogue is `1 - (1/2)·#{medium prime factors}`, with a further
switched term subtracted; here, at roughness `1/4`, the medium
factor count of a rough complement is exactly `Ω - 1 ∈ {0,1,2}`,
so the weight is a function of `Ω` alone.) -/
def chenWeight (t : Nat) : Rat := 1 - ((t : Rat) - 1) / 2

/-- **PROVED: Chen-weighted count at `α = 1/4`** is
`G(N) + S₂(N)/2`: the weight kills `S₃` outright and halves
`S₂`. This is bookkeeping only — no lower bound for the weighted
count is proved or claimed. -/
theorem chen_weighted_eq {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 4 ≤ N) (hz2 : N < (z + 1) ^ 4) :
    weightedRoughSum N z chenWeight
      = (goldbachHalfCount N : Rat)
        + (semiprimeTupleCount N z : Rat) / 2 := by
  rw [weighted_rough_sum_decomp chenWeight hN h4 hz1 hz2]
  unfold chenWeight
  grind

/-- The alternating (Liouville) weight on `Ω ∈ {1,2,3}`:
`-1, +1, -1`. -/
def altWeight : Nat → Rat
  | 1 => -1
  | 2 => 1
  | 3 => -1
  | _ => 0

/-- **PROVED: alternating-weighted count at `α = 1/4`** is
`S₂(N) - G(N) - S₃(N)`, the parity imbalance of the rough
complements. Separation `G > S₂ + S₃` would in particular force
this to be negative with room to spare; nothing of the sort is
proved here. -/
theorem alt_weighted_eq {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 4 ≤ N) (hz2 : N < (z + 1) ^ 4) :
    weightedRoughSum N z altWeight
      = (semiprimeTupleCount N z : Rat)
        - (goldbachHalfCount N : Rat)
        - (tripleTupleCount N z : Rat) := by
  rw [weighted_rough_sum_decomp altWeight hN h4 hz1 hz2]
  show (-1 : Rat) * (goldbachHalfCount N : Rat)
      + 1 * (semiprimeTupleCount N z : Rat)
      + (-1) * (tripleTupleCount N z : Rat) = _
  grind

/-! ## Liouville identity at `α = 1/3` (BL1 finite identity) -/

/-- From `z^3 ≤ N`, `N` even, `N ≥ 4`: `z < N/2` (cube analogue of
`lt_half_of_pow4_le`). Prime complements `N-p ≥ N/2` are then
automatically `z`-rough. -/
theorem lt_half_of_cube_le {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz : z ^ 3 ≤ N) : z < N / 2 := by
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  by_cases hgoal : z < N / 2
  · exact hgoal
  · exfalso
    have hzk : k ≤ z := by omega
    have hk2 : 2 ≤ k := by omega
    have h1 : k ^ 3 ≤ z ^ 3 := Nat.pow_le_pow_left hzk 3
    have h2 : 4 * k ≤ k ^ 3 := by
      have hkk : 2 * 2 ≤ k * k := Nat.mul_le_mul hk2 hk2
      have h3 : 4 * k ≤ (k * k) * k :=
        Nat.mul_le_mul hkk (Nat.le_refl k)
      grind
    omega

/-- **The triple case is empty at `α = 1/3`.** Under
`N < (z+1)^3` a rough complement is prime or semiprime
(`rough_prime_or_semiprime_of_cube`), so no rough complement is
counted by `roughTripleCount` (rough, non-prime, non-semiprime). -/
theorem roughTripleCount_eq_zero_of_cube {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    roughTripleCount N z = 0 := by
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  unfold roughTripleCount
  rw [List.length_eq_zero_iff, List.filter_eq_nil_iff]
  intro p hp htrue
  have hmem : p ∈ (List.range (N / 2 + 1)).filter
      (fun p => ((isPrimeB p && roughB z (N - p))
        && !isPrimeB (N - p)) && !semiprimeB (N - p)) :=
    List.mem_filter.mpr ⟨hp, htrue⟩
  rw [mem_roughTriple_filter] at hmem
  obtain ⟨hp_half, -, hp_rough, hp_not_prime, hp_not_semi⟩ := hmem
  rcases rough_prime_or_semiprime_of_cube hz2 (by omega)
      (by omega) hp_rough with hprime | ⟨r, s, hr, hs, -, -, hprod⟩
  · exact hp_not_prime hprime
  · exact hp_not_semi ⟨r, s, hr, hs, hprod.symm⟩

/-- **PROVED: weighted decomposition at `α = 1/3`.** For every
weight `w : Nat → Rat`, even `N ≥ 4` and `z^3 ≤ N < (z+1)^3`,

  `Σ_{p ≤ N/2 prime, N-p rough} w(Ω(N-p)) = w(1)·G(N) + w(2)·S₂(N)`,

the `α = 1/4` decomposition with the triple term vanished.
`omegaClassB` is the true `Ω` here because `Ω(N-p) ≤ 2`. -/
theorem weighted_rough_sum_decomp_cube {N z : Nat} (w : Nat → Rat)
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    weightedRoughSum N z w
      = w 1 * (goldbachHalfCount N : Rat)
        + w 2 * (semiprimeTupleCount N z : Rat) := by
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz1
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  have hG : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => (isPrimeB p && roughB z (N - p))
          && isPrimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = w 1 * (goldbachHalfCount N : Rat) := by
    rw [sumRat_const (c := w 1) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true] at hp
      simp [omegaClassB, hp.2])]
    congr 1
    unfold goldbachHalfCount
    apply congrArg (fun n : Nat => (n : Rat))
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
  have hS2 : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && semiprimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = w 2 * (semiprimeTupleCount N z : Rat) := by
    rw [sumRat_const (c := w 2) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true, Bool.and_eq_true] at hp
      have h1 : isPrimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.1.2
      simp [omegaClassB, h1, hp.2.2])]
    congr 1
    have hlen : ((List.range (N / 2 + 1)).filter
          (fun p => ((isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p)) && semiprimeB (N - p))).length
        = semiprimeTupleCount N z :=
      roughSemiCount_eq_semiprimeTupleCount hN h4
    rw [hlen]
  have hS3 : sumRat ((List.range (N / 2 + 1)).filter
        (fun p => ((isPrimeB p && roughB z (N - p))
          && !isPrimeB (N - p)) && !semiprimeB (N - p)))
        (fun p => w (omegaClassB (N - p)))
      = 0 := by
    rw [sumRat_const (c := w 3) _ (fun p hp => by
      rw [List.mem_filter, Bool.and_eq_true, Bool.and_eq_true] at hp
      have h1 : isPrimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.1.2
      have h2 : semiprimeB (N - p) = false :=
        eq_false_of_not_eq_true hp.2.2
      simp [omegaClassB, h1, h2])]
    have hlen : ((List.range (N / 2 + 1)).filter
          (fun p => ((isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p)) && !semiprimeB (N - p))).length
        = roughTripleCount N z := rfl
    rw [hlen, roughTripleCount_eq_zero_of_cube hN h4 hz2]
    simp
  calc weightedRoughSum N z w
      = sumRat ((List.range (N / 2 + 1)).filter
            (fun p => (isPrimeB p && roughB z (N - p))
              && isPrimeB (N - p)))
            (fun p => w (omegaClassB (N - p)))
        + sumRat ((List.range (N / 2 + 1)).filter
            (fun p => ((isPrimeB p && roughB z (N - p))
              && !isPrimeB (N - p)) && semiprimeB (N - p)))
            (fun p => w (omegaClassB (N - p)))
        + sumRat ((List.range (N / 2 + 1)).filter
            (fun p => ((isPrimeB p && roughB z (N - p))
              && !isPrimeB (N - p)) && !semiprimeB (N - p)))
            (fun p => w (omegaClassB (N - p))) := by
        unfold weightedRoughSum
        rw [sumRat_filter_partition
          (fun p => isPrimeB p && roughB z (N - p))
          (fun p => isPrimeB (N - p)) _
          (List.range (N / 2 + 1)),
          sumRat_filter_partition
          (fun p => (isPrimeB p && roughB z (N - p))
            && !isPrimeB (N - p))
          (fun p => semiprimeB (N - p)) _
          (List.range (N / 2 + 1))]
        grind
    _ = w 1 * (goldbachHalfCount N : Rat)
        + w 2 * (semiprimeTupleCount N z : Rat) := by
        rw [hG, hS2, hS3]
        grind

/-- **PROVED: `R(N) = G(N) + S₂(N)` at `α = 1/3`**, where
`R(N) := roughCount N z`. (Compare
`RoughComplement.rough_eq_goldbach_add_semiprime`, proved there
directly; here it is the two-term collapse of the `α = 1/4`
identity.) -/
theorem rough_eq_goldbach_add_semiprime_cube {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    roughCount N z
      = goldbachHalfCount N + semiprimeTupleCount N z := by
  have hzhalf : z < N / 2 := lt_half_of_cube_le hN h4 hz1
  have hN' := hN
  obtain ⟨k, hk⟩ := hN'
  have hpart : roughCount N z
      = goldbachHalfCount N + roughNonPrimeCount N z := by
    unfold roughCount goldbachHalfCount roughNonPrimeCount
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
  have hpart2 : roughNonPrimeCount N z
      = roughSemiCount N z + roughTripleCount N z := by
    unfold roughNonPrimeCount roughSemiCount roughTripleCount
    exact length_filter_partition
      (fun p => (isPrimeB p && roughB z (N - p)) && !isPrimeB (N - p))
      (fun p => semiprimeB (N - p)) (List.range (N / 2 + 1))
  rw [hpart, hpart2,
    roughSemiCount_eq_semiprimeTupleCount hN h4,
    roughTripleCount_eq_zero_of_cube hN h4 hz2]
  omega

/-- The Liouville-weighted rough sum at `α = 1/3`:
`𝔏(N) = Σ_{p ≤ N/2 prime, N-p rough} λ(N-p)`, with
`λ(N-p) = altWeight (Ω(N-p))`, i.e. `-1` on prime complements and
`+1` on semiprime complements (the only cases at roughness
`1/3`). Rational-valued because the weighted-sum infrastructure
is; the value is always an integer (`liouville_rough_sum_cube`). -/
def liouvilleRoughSum (N z : Nat) : Rat :=
  weightedRoughSum N z altWeight

/-- **PROVED: `𝔏(N) = S₂(N) - G(N)` at `α = 1/3`.** -/
theorem liouville_rough_sum_cube {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    liouvilleRoughSum N z
      = (semiprimeTupleCount N z : Rat)
        - (goldbachHalfCount N : Rat) := by
  unfold liouvilleRoughSum
  rw [weighted_rough_sum_decomp_cube altWeight hN h4 hz1 hz2]
  show (-1 : Rat) * (goldbachHalfCount N : Rat)
      + 1 * (semiprimeTupleCount N z : Rat) = _
  grind

/-- **PROVED: the BL1 finite identity `2·G(N) = R(N) - 𝔏(N)`**
at `α = 1/3`, with `R(N) := roughCount N z` and
`𝔏(N) := liouvilleRoughSum N z`. Pure bookkeeping from
`R = G + S₂` and `𝔏 = S₂ - G`; no lower bound for `R` and no
upper bound for `𝔏` is proved or claimed. -/
theorem two_mul_goldbach_eq_rough_sub_liouville {N z : Nat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3) :
    2 * (goldbachHalfCount N : Rat)
      = (roughCount N z : Rat) - liouvilleRoughSum N z := by
  have hR : (roughCount N z : Rat)
      = (goldbachHalfCount N : Rat)
        + (semiprimeTupleCount N z : Rat) := by
    have h := rough_eq_goldbach_add_semiprime_cube hN h4 hz1 hz2
    rw [h]
    simp
  rw [hR, liouville_rough_sum_cube hN h4 hz1 hz2]
  grind

/-- **PROVED: finite BL1 implication.** If `𝔏(N) ≤ (1-η)·R(N)`
for some rational `η > 0` and `R(N) > 0`, then
`η·R(N) ≤ 2·G(N)`, in particular `G(N) > 0`: a prime pair
exists. The hypothesis is exactly BL1 input (ii) at a single
`N`; its uniformity in `N` is the open analytic content, not
formalised here. -/
theorem goldbach_pos_of_liouville_le {N z : Nat} {eta : Rat}
    (hN : Even N) (h4 : 4 ≤ N)
    (hz1 : z ^ 3 ≤ N) (hz2 : N < (z + 1) ^ 3)
    (heta : 0 < eta) (hR : 0 < (roughCount N z : Rat))
    (hL : liouvilleRoughSum N z
      ≤ (1 - eta) * (roughCount N z : Rat)) :
    eta * (roughCount N z : Rat)
      ≤ 2 * (goldbachHalfCount N : Rat)
      ∧ 0 < goldbachHalfCount N := by
  have hId := two_mul_goldbach_eq_rough_sub_liouville hN h4 hz1 hz2
  have hkey : eta * (roughCount N z : Rat)
      ≤ 2 * (goldbachHalfCount N : Rat) := by grind
  refine ⟨hkey, ?_⟩
  by_cases hG : goldbachHalfCount N = 0
  · exfalso
    have hpos : 0 < eta * (roughCount N z : Rat) :=
      Rat.mul_pos heta hR
    rw [hG] at hkey
    simp at hkey
    grind
  · omega

/-! ## Averaged separation: statement only, NOT proved -/

/-- Sum of `f N` over even `N` in the dyadic window `[X, 2X)`. -/
def windowSum (f : Nat → Nat) (X : Nat) : Nat :=
  ((List.range (2 * X)).filter
    (fun N => decide (X ≤ N) && decide (N % 2 = 0))).foldr
    (fun N acc => f N + acc) 0

/-- **STATEMENT ONLY — NOT PROVED, and not asserted anywhere in
this file.** Averaged separation at `α = 1/4`: for `z` the floor
fourth root (given by its bound form), the averaged non-prime
rough count `S₂ + S₃` over even `N ∈ [X, 2X)` is eventually at
most a fixed proportion `c < 1` of the averaged rough count
`L_α`. Given the pointwise identity `L_α = G + S₂ + S₃` proved
above, this would say the averaged Goldbach count `G` retains a
positive proportion `≥ 1 - c` of `L_α` on average. Averaged
Goldbach results of this flavour are classical (Fujii;
Brüdern–Kaczorowski–Perelli), but the quantifier is averaged over
`N`, not pointwise, so even a proof would not give separation
for individual `N`. The definition is recorded so the statement
is pinned down exactly; its truth is not claimed here. -/
def AveragedSeparationStatement (z : Nat → Nat) : Prop :=
  (∀ N, z N ^ 4 ≤ N ∧ N < (z N + 1) ^ 4) →
  ∃ c : Rat, 0 ≤ c ∧ c < 1 ∧ ∃ X0 : Nat, ∀ X : Nat, X0 ≤ X →
    ((windowSum
      (fun N => semiprimeTupleCount N (z N)
        + tripleTupleCount N (z N)) X : Nat) : Rat)
      ≤ c * ((windowSum (fun N => roughCount N (z N)) X : Nat) : Rat)

/-! ## Numeric sanity checks (`#eval`, printed on build)

`(L_α, G, S₂, S₃)` at `z = ⌊N^(1/4)⌋`; each line satisfies
`L_α = G + S₂ + S₃`: `N=16, z=2: (3,2,1,0)`;
`N=30, z=2: (5,3,1,1)` — the `S₃` term is `27 = 3·3·3`, `p = 3`;
`N=100, z=3: (8,6,2,0)`. Chen-weighted sum at `N=100` is `7`,
agreeing with `G + S₂/2 = 6 + 1`. (`tripleTupleCount` enumerates
`[0..N]³`, so `#eval` is kept to small `N`; the identity itself
was also brute-force checked outside Lean for all even
`N ≤ 10^5`, e.g. `N=1000, z=5: 48 = 28 + 18 + 2`,
`N=10^4, z=10: 280 = 127 + 137 + 16`.) -/

#eval (roughCount 16 2, goldbachHalfCount 16,
  semiprimeTupleCount 16 2, tripleTupleCount 16 2)
#eval (roughCount 30 2, goldbachHalfCount 30,
  semiprimeTupleCount 30 2, tripleTupleCount 30 2)
#eval (roughCount 100 3, goldbachHalfCount 100,
  semiprimeTupleCount 100 3, tripleTupleCount 100 3)
#eval weightedRoughSum 100 3 chenWeight
-- BL1 identity at `α = 1/3`: `N=100, z=4: (R, G, S₂) = (8, 6, 2)`,
-- `𝔏 = S₂ - G = -4`, and `2G = 12 = 8 - (-4) = R - 𝔏`.
#eval (roughCount 100 4, goldbachHalfCount 100,
  semiprimeTupleCount 100 4, liouvilleRoughSum 100 4)
#eval (roughCount 1000 10, goldbachHalfCount 1000,
  semiprimeTupleCount 1000 10, liouvilleRoughSum 1000 10)

/-! ## Axiom audit -/

#print axioms rough_factorisation_length_le
#print axioms rough_prime_or_semi_or_triple
#print axioms rough_eq_goldbach_add_semiprime_add_triple
#print axioms weighted_rough_sum_decomp
#print axioms chen_weighted_eq
#print axioms weighted_rough_sum_decomp_cube
#print axioms rough_eq_goldbach_add_semiprime_cube
#print axioms liouville_rough_sum_cube
#print axioms two_mul_goldbach_eq_rough_sub_liouville
#print axioms goldbach_pos_of_liouville_le

end DyasAlpha
