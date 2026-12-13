import DyasResearch.MobiusBilinear

/-
  BilinearClosure.lean — formal closure of the main-range/tail
  architecture (../bilinear-closure.md).  Core Lean 4.36, no Mathlib,
  no sorry/admit/native_decide.

  What is PROVED here, generally (not finite checks):
  * the coprimality claim gcd(d1*bp, N) = 1 is FALSE (diagonal
    counterexample N = 2p), and the exact gcd classification:
    a prime dividing both m and N, with m + q = N and q prime,
    equals q; hence gcd(m,N) > 1 forces the prime complement to
    divide N (diagonal terms), isolated by an exact partition
    of the a = 1 dual sum into coprime and diagonal parts;
  * dyadic partition of the a = 1 dual sum: bp = 1 term plus
    dyadic blocks S(2^j) exactly, main + tail;
  * tail aggregation from per-block bounds (triangle inequality,
    explicit block count);
  * |E_square| <= Nat.sqrt N + 1 for the prime-square correction
    sum as defined;
  * conditional chain BIL-MAIN + BIL-TAIL + square error
    => MIN => quantitative Goldbach, constants explicit.

  What remains hypothesis (text-proved identities / OPEN estimates,
  never asserted): scriptL = a1Sum + E_square (dualisation +
  a > 1 prime-square grouping), BIL-MAIN, BIL-TAIL, block-count
  analytic bound, sqrt N = o(W(N)).
  Goldbach / MIN / separation are NOT proved.
-/

namespace DyasBilinearClosure
open DyasParityDuality DyasStatements DyasMobiusBilinearExact

/-! ## Finite interval sums (Int-valued) -/

/-- `sumIco f a b = f a + ... + f (b-1)`, 0 if `b <= a`. -/
def sumIco (f : Nat → Int) : Nat → Nat → Int
  | _, 0 => 0
  | a, b + 1 => if b < a then 0 else sumIco f a b + f b

theorem sumIco_self (f : Nat → Int) (a : Nat) : sumIco f a a = 0 := by
  cases a with
  | zero => rfl
  | succ b => simp [sumIco]

theorem sumIco_succ {f : Nat → Int} {a b : Nat} (h : a ≤ b) :
    sumIco f a (b + 1) = sumIco f a b + f b := by
  simp [sumIco, Nat.not_lt.mpr h]

theorem sumIco_split {f : Nat → Int} {a b c : Nat}
    (hab : a ≤ b) (hbc : b ≤ c) :
    sumIco f a c = sumIco f a b + sumIco f b c := by
  revert hab hbc
  induction c with
  | zero =>
      intro hab hbc
      have : a = 0 ∧ b = 0 := by omega
      simp [this.1, this.2, sumIco]
  | succ c ih =>
      intro hab hbc
      by_cases hc : c < b
      · have : b = c + 1 := by omega
        subst this
        rw [sumIco_self]; grind
      · have hbc' : b ≤ c := by omega
        rw [sumIco_succ (by omega : a ≤ c), ih hab hbc',
          sumIco_succ hbc']
        grind

theorem sumIco_congr {f g : Nat → Int} {a b : Nat}
    (h : ∀ x, a ≤ x → x < b → f x = g x) :
    sumIco f a b = sumIco g a b := by
  induction b with
  | zero => rfl
  | succ b ih =>
      by_cases hb : b < a
      · simp [sumIco, hb]
      · rw [sumIco_succ (by omega), sumIco_succ (by omega),
          ih (fun x hx1 hx2 => h x hx1 (by omega)),
          h b (by omega) (by omega)]

theorem sumIco_extend_zero {f : Nat → Int} {a b c : Nat}
    (hab : a ≤ b) (hbc : b ≤ c)
    (hz : ∀ x, b ≤ x → x < c → f x = 0) :
    sumIco f a c = sumIco f a b := by
  rw [sumIco_split hab hbc]
  have hzero : ∀ a b : Nat, sumIco (fun _ => (0 : Int)) a b = 0 := by
    intro a b
    induction b with
    | zero => rfl
    | succ b ih =>
        by_cases hb : b < a
        · simp [sumIco, hb]
        · rw [sumIco_succ (by omega), ih]; grind
  have : sumIco f b c = 0 := by
    rw [sumIco_congr (fun x hx1 hx2 => hz x hx1 hx2), hzero]
  rw [this]; grind

/-- Predicate split of an interval sum (exact partition). -/
theorem sumIco_partition (f : Nat → Int) (P : Nat → Prop)
    [DecidablePred P] (a b : Nat) :
    sumIco f a b
      = sumIco (fun x => if P x then f x else 0) a b
        + sumIco (fun x => if P x then 0 else f x) a b := by
  induction b with
  | zero => simp [sumIco]
  | succ b ih =>
      by_cases hb : b < a
      · simp [sumIco, hb]
      · rw [sumIco_succ (by omega), sumIco_succ (by omega),
          sumIco_succ (by omega), ih]
        by_cases hP : P b <;> simp [hP] <;> grind

/-! ## The a = 1 dual terms, blocks, main, tail -/

/-- Summand of the a = 1 dual sum at given `bp`:
`mu(bp) * sum_{d1} alpha_{1,d1}^{(bp)} 1_prime(N - d1*bp)`. -/
def termA1 (N z bp : Nat) : Int :=
  mu bp * ((List.range (N + 1)).map (fun d1 =>
    alphaCoeff N z 1 d1 bp * ind (isPrimeB (N - d1 * bp)))).sum

/-- Dyadic block `S(2^j)`: `2^j < bp <= 2^(j+1)`. -/
def block (N z j : Nat) : Int :=
  sumIco (termA1 N z) (2 ^ j + 1) (2 ^ (j + 1) + 1)

/-- The a = 1 dual sum over `1 <= bp <= N`. -/
def a1Sum (N z : Nat) : Int := sumIco (termA1 N z) 1 (N + 1)

/-- Main range: `bp = 1` term plus blocks `j < J`
(report: `2^j <= sqrt N`, i.e. `J` maximal with that property;
the identity below holds for every `J`). -/
def mainDyadic (N z J : Nat) : Int :=
  termA1 N z 1 + sumIco (block N z) 0 J

/-- Tail: blocks `J <= j < K`. -/
def tailDyadic (N z J K : Nat) : Int := sumIco (block N z) J K

theorem list_sum_zero_of_all {xs : List Int}
    (h : ∀ x ∈ xs, x = 0) : xs.sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.sum_cons]
      rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]
      grind

theorem termA1_eq_zero_of_gt {N z bp : Nat} (h : N < bp) :
    termA1 N z bp = 0 := by
  unfold termA1
  have : ((List.range (N + 1)).map (fun d1 =>
      alphaCoeff N z 1 d1 bp * ind (isPrimeB (N - d1 * bp)))).sum = 0 := by
    apply list_sum_zero_of_all
    intro x hx
    simp only [List.mem_map, List.mem_range] at hx
    obtain ⟨d1, _, rfl⟩ := hx
    by_cases hd : d1 = 0
    · simp [alphaCoeff, hd]
    · have h1 : 1 ≤ d1 := by omega
      have h2 : N < d1 * bp := by
        calc N < bp := h
        _ ≤ d1 * bp := Nat.le_mul_of_pos_left bp (by omega)
      by_cases hc : 1 ≤ 1 ∧ 1 ≤ d1 ∧ 1 ≤ bp ∧ smoothB z d1 = true ∧
          (primeFactors d1).Nodup ∧ Nat.gcd d1 bp = 1 ∧
          (primeFactors 1).all
            (fun l => decide (z < l ∨ l ∣ d1 * bp)) = true ∧
          N / 2 ≤ 1 * 1 * (d1 * bp) ∧ 1 * 1 * (d1 * bp) ≤ N - 2
      · obtain ⟨-, -, -, -, -, -, -, -, hle⟩ := hc
        omega
      · unfold alphaCoeff
        rw [ite_eq_right hc]
        simp
  rw [this]; simp

/-- Dyadic partition: blocks `j < J` exactly cover `2 <= bp <= 2^J`. -/
theorem dyadic_partition (N z J : Nat) :
    sumIco (termA1 N z) 2 (2 ^ J + 1) = sumIco (block N z) 0 J := by
  induction J with
  | zero => simp [sumIco_self]
  | succ J ih =>
      have hpow : (2 : Nat) ^ (J + 1) = 2 ^ J + 2 ^ J := by
        simp [Nat.pow_succ]; omega
      have hJpos : 1 ≤ 2 ^ J := Nat.one_le_two_pow
      rw [sumIco_succ (by omega : 0 ≤ J)]
      have hsplit := sumIco_split (f := termA1 N z)
        (a := 2) (b := 2 ^ J + 1) (c := 2 ^ (J + 1) + 1)
        (by omega)
        (by rw [hpow]; omega)
      rw [hsplit, ih]
      rfl

/-- Complete block decomposition of the a = 1 dual sum:
`a1Sum = mainDyadic J + tailDyadic J K` whenever `2^K >= N`
(boundary block included in the tail; terms `bp > N` vanish). -/
theorem a1Sum_eq_main_add_tail {N z J K : Nat}
    (hN : 2 ≤ N) (hJK : J ≤ K) (hK : N ≤ 2 ^ K) :
    a1Sum N z = mainDyadic N z J + tailDyadic N z J K := by
  have hKpos : 1 ≤ 2 ^ K := Nat.one_le_two_pow
  unfold a1Sum mainDyadic tailDyadic
  have h1 : sumIco (termA1 N z) 1 (N + 1)
      = termA1 N z 1 + sumIco (termA1 N z) 2 (N + 1) := by
    rw [sumIco_split (by omega : 1 ≤ 2) (by omega : 2 ≤ N + 1)]
    have : sumIco (termA1 N z) 1 2 = termA1 N z 1 := by
      rw [show (2 : Nat) = 1 + 1 from rfl, sumIco_succ (by omega),
        sumIco_self]; grind
    rw [this]
  have h2 : sumIco (termA1 N z) 2 (N + 1)
      = sumIco (termA1 N z) 2 (2 ^ K + 1) := by
    by_cases hN : N + 1 ≤ 2 ^ K + 1
    · exact (sumIco_extend_zero (by omega) hN
        (fun x hx1 _ => termA1_eq_zero_of_gt (by omega))).symm
    · omega
  rw [h1, h2, dyadic_partition,
    sumIco_split (by omega : 0 ≤ J) hJK]
  grind

/-! ## Prime-square correction and its bound -/

/-- `E_square`: a > 1 contribution grouped by `m = r^2`, `r` prime,
`N/2 <= r^2 <= N-2`, `N - r^2` prime, weight `rho(r^2) lambda(r^2)`.
`lambda(r^2) = 1`; kept explicit. -/
def eSquare (N z : Nat) : Int :=
  sumIco (fun r =>
    if N / 2 ≤ r * r ∧ r * r ≤ N - 2
    then ind (isPrimeB r && roughB z (r * r) && isPrimeB (N - r * r))
      * liouville (r * r)
    else 0) 0 (Nat.sqrt N + 1)

theorem sumIco_natAbs_le {f : Nat → Int} {a b C : Nat}
    (h : ∀ x, a ≤ x → x < b → (f x).natAbs ≤ C) :
    (sumIco f a b).natAbs ≤ (b - a) * C := by
  induction b with
  | zero => simp [sumIco]
  | succ b ih =>
      by_cases hb : b < a
      · simp [sumIco, hb, show b + 1 - a = 0 by omega]
      · rw [sumIco_succ (by omega)]
        have h1 := ih (fun x hx1 hx2 => h x hx1 (by omega))
        have h2 := h b (by omega) (by omega)
        have h3 : (sumIco f a b + f b).natAbs
            ≤ (sumIco f a b).natAbs + (f b).natAbs :=
          Int.natAbs_add_le _ _
        have h4 : b + 1 - a = (b - a) + 1 := by omega
        rw [h4]
        calc (sumIco f a b + f b).natAbs
            ≤ (b - a) * C + C := by omega
          _ = ((b - a) + 1) * C := by rw [Nat.add_mul, Nat.one_mul]

/-- `|E_square| <= sqrt N + 1` [PROVED for the defined sum:
each summand has natAbs <= 1, there are `Nat.sqrt N + 1` terms]. -/
theorem eSquare_natAbs_le (N z : Nat) :
    (eSquare N z).natAbs ≤ Nat.sqrt N + 1 := by
  unfold eSquare
  have hind : ∀ b : Bool, (ind b).natAbs ≤ 1 := by
    intro b; cases b <;> simp [ind]
  have hliou : ∀ n : Nat, (liouville n).natAbs ≤ 1 := by
    intro n; unfold liouville
    by_cases hn : n = 0
    · simp [hn]
    · by_cases hp : (primeFactors n).length % 2 = 0 <;> simp [hn, hp]
  have h := sumIco_natAbs_le (a := 0) (b := Nat.sqrt N + 1) (C := 1)
    (fun r _ _ => by
      show (if N / 2 ≤ r * r ∧ r * r ≤ N - 2
        then ind (isPrimeB r && roughB z (r * r) &&
          isPrimeB (N - r * r)) * liouville (r * r)
        else 0).natAbs ≤ 1
      by_cases hr : N / 2 ≤ r * r ∧ r * r ≤ N - 2
      · rw [ite_eq_left hr]
        calc (ind (isPrimeB r && roughB z (r * r) &&
                isPrimeB (N - r * r)) * liouville (r * r)).natAbs
            = (ind (isPrimeB r && roughB z (r * r) &&
                isPrimeB (N - r * r))).natAbs
              * (liouville (r * r)).natAbs := Int.natAbs_mul _ _
          _ ≤ 1 * 1 := Nat.mul_le_mul (hind _) (hliou _)
          _ = 1 := rfl
      · rw [ite_eq_right hr]; simp)
  simpa using h

/-! ## Gcd audit: the false coprimality claim and exact partition -/

/-- Counterexample to `gcd(d1*bp, N) = 1` on prime-complement
terms: `N = 10 = 2*5`, `a = 1`, `d1 = 1`, `bp = 5`, complement
`10 - 5 = 5` prime, `alphaCoeff = 1`, but `gcd(5, 10) = 5`. -/
theorem gcd_claim_false :
    alphaCoeff 10 2 1 1 5 = 1 ∧ isPrimeB (10 - 1 * 5) = true ∧
    Nat.gcd (1 * 5) 10 ≠ 1 := by decide

/-- General diagonal family: `N = 2p`, `d1 = 1`, `bp = p` gives
complement `p` and `gcd(bp, N) = p ≠ 1` for prime `p > 1`. -/
theorem gcd_diagonal {p : Nat} (hp : 1 < p) :
    Nat.gcd p (2 * p) = p ∧ (2 * p) - p = p := by
  constructor
  · exact Nat.gcd_eq_left (Nat.dvd_mul_left p 2)
  · omega

/-- Exact classification: if `m + q = N`, `q` prime, and a prime
`l` divides both `m` and `N`, then `l = q` — the prime complement
itself divides `N` (diagonal case).  Hence every common prime
factor of `m = a^2 d1 bp` and `N` on a prime-complement term is
the complement; `gcd(m, N) > 1` iff `q ∣ N` (and then `q ∣ m`).
Primality in core-Lean form (no Mathlib `Nat.Prime`):
`2 <= p` and every divisor is `1` or `p`. -/
def PrimeNat (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

theorem common_prime_eq_complement {m q N l : Nat}
    (hmq : m + q = N) (hq : PrimeNat q) (hl : PrimeNat l)
    (hlm : l ∣ m) (hlN : l ∣ N) : l = q := by
  have hlq : l ∣ q := by
    obtain ⟨u, hu⟩ := hlm
    obtain ⟨v, hv⟩ := hlN
    refine ⟨v - u, ?_⟩
    have hl2 : 2 ≤ l := hl.1
    have h1 : l * u + q = l * v := by omega
    have h2 : u ≤ v := by
      by_cases hc : u ≤ v
      · exact hc
      · have hlt : v < u := Nat.lt_of_not_ge hc
        have hlt2 : l * v < l * u :=
          Nat.mul_lt_mul_of_pos_left hlt (by omega)
        omega
    have hle : l * u ≤ l * v := Nat.mul_le_mul_left l h2
    calc q = l * v - l * u := by omega
      _ = l * (v - u) := by rw [Nat.mul_sub]
  rcases hq.2 l hlq with h | h
  · have := hl.1; omega
  · exact h

/-- Exact gcd partition of the a = 1 dual sum at the `bp` level
into coprime-to-`N` and diagonal (`gcd(bp, N) > 1`) parts.
Note: diagonal at `bp` level is necessary but not sufficient for
a term-level diagonal (`d1` may share the factor); the report
partitions at term level `(d1, bp)` and bounds the grouped
diagonal by `omega(N)`.  This partition loses no multiplicity
or sign. -/
theorem a1Sum_gcd_partition (N z : Nat) :
    a1Sum N z
      = sumIco (fun bp => if Nat.gcd bp N = 1 then termA1 N z bp else 0)
          1 (N + 1)
        + sumIco (fun bp => if Nat.gcd bp N = 1 then 0 else termA1 N z bp)
          1 (N + 1) :=
  sumIco_partition _ _ _ _

/-! ## Tail aggregation and conditional chain (Rat) -/

/-- Rational interval sum for block bounds. -/
def sumIcoRat (f : Nat → Rat) : Nat → Nat → Rat
  | _, 0 => 0
  | a, b + 1 => if b < a then 0 else sumIcoRat f a b + f b

theorem sumIcoRat_succ {f : Nat → Rat} {a b : Nat} (h : a ≤ b) :
    sumIcoRat f a (b + 1) = sumIcoRat f a b + f b := by
  simp [sumIcoRat, Nat.not_lt.mpr h]

/-- Tail aggregation: per-block bound `|block j| <= Bnd` over
`K - J` blocks gives `|tail| <= (K - J) * Bnd` (triangle). -/
theorem tail_aggregation {blockR : Nat → Rat} {J K : Nat} {Bnd : Rat}
    (hB : 0 ≤ Bnd)
    (h : ∀ j, J ≤ j → j < K → absRat (blockR j) ≤ Bnd) :
    absRat (sumIcoRat blockR J K) ≤ (K - J : Nat) * Bnd := by
  induction K with
  | zero =>
      simp only [sumIcoRat]
      unfold absRat
      split
      · exact Rat.mul_nonneg (by grind) hB
      · simp at *
  | succ K ih =>
      by_cases hK : K < J
      · have h1 : sumIcoRat blockR J (K + 1) = 0 := by
          simp [sumIcoRat, hK]
        rw [h1]
        unfold absRat
        split
        · exact Rat.mul_nonneg (by grind) hB
        · simp at *
      · have hJK : J ≤ K := by omega
        rw [sumIcoRat_succ hJK]
        have h1 := ih (fun j hj1 hj2 => h j hj1 (by omega))
        have h2 := h K hJK (by omega)
        have hadd : absRat (sumIcoRat blockR J K + blockR K)
            ≤ absRat (sumIcoRat blockR J K) + absRat (blockR K) := by
          unfold absRat
          split <;> split <;> split <;> grind
        have h3 : (K + 1 - J : Nat) = (K - J) + 1 := by omega
        have hcast : ((K + 1 - J : Nat) : Rat)
            = ((K - J : Nat) : Rat) + 1 := by
          rw [h3]; grind
        rw [hcast]
        have h4 : (((K - J : Nat) : Rat) + 1) * Bnd
            = ((K - J : Nat) : Rat) * Bnd + Bnd := by grind
        rw [h4]
        grind

/-- Rational bounds for ln 2 used in explicit constants
(analytic fact `69/100 < ln 2 < 70/100`, stated as the chosen
rational approximation; `ln2` itself is an abstract parameter
in the chain below, constrained by these bounds as hypothesis). -/
theorem ln2_rat_bounds : (69 : Rat) / 100 < 70 / 100 ∧
    (1 : Rat) / (2 * (70 / 100)) < 1 / (2 * (69 / 100)) := by
  constructor <;> grind

/-- BIL-MAIN (OPEN hypothesis): main range one-sided bound. -/
def BilMain (main W : Nat → Rat) (eta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    main N ≤ -eta * W N

/-- BIL-TAIL (OPEN hypothesis): per-block absolute bound. -/
def BilTail (blockR : Nat → Nat → Rat) (W logN : Nat → Rat)
    (delta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    ∀ j : Nat, absRat (blockR N j) ≤ delta * W N / logN N

/-- Complete conditional chain [PROVED implication]:
decomposition `L = main + tail + errSq` (proved above for the
dual sum; for `scriptL` via the text identity
`scriptL = a1Sum + E_square`, supplied as `hdecomp`),
BIL-MAIN, tail aggregation with explicit block-count hypothesis
`hcount : K - J <= logN/(2 ln2) + 1`, square-error bound
`|errSq| <= eps * W` eventually (from `|E_square| <= sqrt N + 1`
and `sqrt N = o(W)`, analytic input), and
`eta > delta/(2 ln2) + eps + delta/logN`-room packaged as
`hconst`, imply MIN, hence quantitative Goldbach.
All analytic inputs are hypotheses; BIL-MAIN/BIL-TAIL OPEN. -/
theorem min_of_bil_closure {L main tail errSq W : Nat → Rat}
    {eta tau eps : Rat}
    (hdecomp : ∀ N, L N = main N + tail N + errSq N)
    (hmain : BilMain main W eta)
    (htail : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (tail N) ≤ tau * W N)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (hconst : tau + eps < eta) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := htail
  obtain ⟨N3, h3⟩ := herr
  refine ⟨eta - tau - eps, by grind, max (max N1 N2) N3,
    fun N hN hev => ?_⟩
  have ha := h1 N (by omega) hev
  have hb := h2 N (by omega) hev
  have hc := h3 N (by omega) hev
  have hb' : tail N ≤ tau * W N := by
    unfold absRat at hb; split at hb <;> grind
  have hc' : errSq N ≤ eps * W N := by
    unfold absRat at hc; split at hc <;> grind
  rw [hdecomp N]
  grind

theorem quantitative_of_bil_closure {L R G S main tail errSq W : Nat → Rat}
    {eta tau eps : Rat}
    (hId : Identities L R G S W)
    (hdecomp : ∀ N, L N = main N + tail N + errSq N)
    (hmain : BilMain main W eta)
    (htail : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (tail N) ≤ tau * W N)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (hconst : tau + eps < eta) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_bil_closure hdecomp hmain htail herr hconst)

/-- Decomposition of `scriptL` from the text identity
`scriptL N z = a1Sum N z + eSquare N z` (dualisation + a > 1
prime-square grouping; hypothesis here, finite-checked in
ParityDuality.lean, text-proved in parity-duality-dualisation.md)
plus the proved dyadic partition. -/
theorem scriptL_decomposition {N z J K : Nat}
    (hN : 2 ≤ N) (hJK : J ≤ K) (hK : N ≤ 2 ^ K)
    (hdual : scriptL N z = a1Sum N z + eSquare N z) :
    scriptL N z
      = mainDyadic N z J + tailDyadic N z J K + eSquare N z := by
  rw [hdual, a1Sum_eq_main_add_tail hN hJK hK]

#print axioms dyadic_partition
#print axioms a1Sum_eq_main_add_tail
#print axioms eSquare_natAbs_le
#print axioms gcd_claim_false
#print axioms common_prime_eq_complement
#print axioms tail_aggregation
#print axioms min_of_bil_closure
#print axioms quantitative_of_bil_closure
#print axioms scriptL_decomposition

end DyasBilinearClosure
