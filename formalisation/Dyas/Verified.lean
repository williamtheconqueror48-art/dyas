/-
DYAS (δυάς) — Goldbach, made checkable.
VERIFIED-TO-BOUND: kernel-checked finite verification up to 10000.
This is NOT a proof of Goldbach's conjecture. The bound is exactly
what the name says: every even m with 4 ≤ m ≤ 10000.
-/

import Dyas.Cert0
import Dyas.Cert1
import Dyas.Cert2
import Dyas.Cert3
import Dyas.Cert4

namespace Dyas

/-- VERIFIED-TO-BOUND: every even `m` with `4 ≤ m ≤ 10000` is a sum
of two primes. Proved by `checkFrom_sound` (Basic.lean) applied to
the ten certificate chunks, each accepted by kernel `decide`
(Cert0.lean … Cert4.lean). -/
theorem goldbach_up_to_10000 {m : Nat} (hm : Even m) (h4 : 4 ≤ m)
    (hle : m ≤ 10000) : ∃ p q, Prime p ∧ Prime q ∧ p + q = m := by
  obtain ⟨r, hr⟩ := hm
  by_cases hc0 : m ≤ 1002
  · exact checkFrom_sound cert0 4 m ⟨2, rfl⟩ cert0_ok ⟨r, hr⟩ (by omega) (by rw [cert0_length]; omega)
  ·
    by_cases hc1 : m ≤ 2002
    · exact checkFrom_sound cert1 1004 m ⟨502, rfl⟩ cert1_ok ⟨r, hr⟩ (by omega) (by rw [cert1_length]; omega)
    ·
      by_cases hc2 : m ≤ 3002
      · exact checkFrom_sound cert2 2004 m ⟨1002, rfl⟩ cert2_ok ⟨r, hr⟩ (by omega) (by rw [cert2_length]; omega)
      ·
        by_cases hc3 : m ≤ 4002
        · exact checkFrom_sound cert3 3004 m ⟨1502, rfl⟩ cert3_ok ⟨r, hr⟩ (by omega) (by rw [cert3_length]; omega)
        ·
          by_cases hc4 : m ≤ 5002
          · exact checkFrom_sound cert4 4004 m ⟨2002, rfl⟩ cert4_ok ⟨r, hr⟩ (by omega) (by rw [cert4_length]; omega)
          ·
            by_cases hc5 : m ≤ 6002
            · exact checkFrom_sound cert5 5004 m ⟨2502, rfl⟩ cert5_ok ⟨r, hr⟩ (by omega) (by rw [cert5_length]; omega)
            ·
              by_cases hc6 : m ≤ 7002
              · exact checkFrom_sound cert6 6004 m ⟨3002, rfl⟩ cert6_ok ⟨r, hr⟩ (by omega) (by rw [cert6_length]; omega)
              ·
                by_cases hc7 : m ≤ 8002
                · exact checkFrom_sound cert7 7004 m ⟨3502, rfl⟩ cert7_ok ⟨r, hr⟩ (by omega) (by rw [cert7_length]; omega)
                ·
                  by_cases hc8 : m ≤ 9002
                  · exact checkFrom_sound cert8 8004 m ⟨4002, rfl⟩ cert8_ok ⟨r, hr⟩ (by omega) (by rw [cert8_length]; omega)
                  ·
                    exact checkFrom_sound cert9 9004 m ⟨4502, rfl⟩ cert9_ok ⟨r, hr⟩ (by omega) (by rw [cert9_length]; omega)

/-- VERIFIED-TO-BOUND (corollary): Goldbach for evens in `[4, 100]`. -/
theorem goldbach_up_to_100 {m : Nat} (hm : Even m) (h4 : 4 ≤ m)
    (hle : m ≤ 100) : ∃ p q, Prime p ∧ Prime q ∧ p + q = m :=
  goldbach_up_to_10000 hm h4 (by omega)

/-- VERIFIED-TO-BOUND: `GoldbachUpTo 10000` in the packaged form. -/
theorem goldbachUpTo_10000 : GoldbachUpTo 10000 :=
  fun _m hm h4 hle => goldbach_up_to_10000 hm h4 hle

end Dyas

