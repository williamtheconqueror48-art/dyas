/-
  DYAS parity-duality, part 1: exact dualisation, finite Lean fragment.
  Core Lean 4.36, no Mathlib.  No sorry/admit/native_decide.

  Mathematical content (see ../parity-duality-dualisation.md):
    Lscript(N) = sum_{p <= N/2 prime} rho_N(N-p) * lambda(N-p)   (= S - G)
  with rho_N(m) = [no prime l <= z divides m], z = floor(N^(1/3)).
  Dual expansions
    rho_N(m) = sum_{d | m, P+(d) <= z} mu(d),
    lambda(m) = sum_{a^2 b = m} mu(b)
  give the exact triple sum over (a,b,d).  This file:
   * defines mu/lambda computably via trial-division factor lists
     (no mu existed in RoughComplement.lean; Prime/isPrimeB/roughB are
     copied in the same form as there);
   * verifies the two expansions, the square-convolution form
     1 * lambda = 1_square, mu = lambda * mu^2 pointwise, coprime
     multiplicativity of mu, and the full dual identity (triple form
     and d2-summed form) on concrete finite ranges by `decide`
     (kernel computation; these are finite checks, NOT general proofs
     of the expansions);
   * proves the general finite-sum manipulation: assuming the two
     pointwise expansions for m <= N (hypotheses Hrho/Hlam, the standard
     identities), the m-sum form of Lscript equals the triple sum,
     by distributivity, Fubini swaps and collapsing sum_m [m = a^2 b];
   * proves the gcd decomposition d1 = gcd(d,b), d = d1 d2, b = d1 b'
     with gcd(d2,b') = 1, and the sign collapse
     mu(b) mu(d) = mu(b') mu(d2) from coprime multiplicativity of mu
     plus mu(d1)^2 = 1 (d1's sign disappears);
   * proves the algebraic core: a one-sided dual error bound
     (main + E, E <= (K-c) W, main <= -K W) gives MIN
     Lscript <= -c W, hence G >= c W > 0.  The analytic estimate
     itself is a hypothesis; nothing analytic is asserted.
  Goldbach / MIN / separation are NOT proved.
-/
set_option maxRecDepth 100000

namespace DyasParityDuality

/-! ## Computable arithmetic functions via trial division -/

/-- Prime factors with multiplicity, by trial division from `d`,
fuel-bounded.  `primeFactors n = factorsFrom 2 n n`. -/
def factorsFrom : Nat → Nat → Nat → List Nat
  | _, _, 0 => []
  | d, n, fuel + 1 =>
      if n < 2 then []
      else if n < d * d then [n]
      else if n % d = 0 then d :: factorsFrom d (n / d) fuel
      else factorsFrom (d + 1) n fuel

def primeFactors (n : Nat) : List Nat := factorsFrom 2 n n

/-- Liouville function: `lambda(n) = (-1)^Omega(n)`, `lambda(0) = 0`. -/
def liouville (n : Nat) : Int :=
  if n = 0 then 0 else if (primeFactors n).length % 2 = 0 then 1 else -1

/-- Möbius function via the factor list: 0 if a prime repeats. -/
def mu (n : Nat) : Int :=
  if n = 0 then 0
  else if (primeFactors n).Nodup then liouville n else 0

/-- Primality test copied from RoughComplement.lean (trial division). -/
def noSmallDivisor (n : Nat) : Nat → Nat → Bool
  | _, 0 => true
  | d, fuel + 1 =>
      if n < d * d then true
      else if n % d = 0 then false
      else noSmallDivisor n (d + 1) fuel

def isPrimeB (n : Nat) : Bool := decide (2 ≤ n) && noSmallDivisor n 2 n

/-- `roughB z m`: no prime `l <= z` divides `m` (as in RoughComplement). -/
def roughB (z m : Nat) : Bool :=
  (List.range (z + 1)).all (fun l => !(isPrimeB l && decide (l ∣ m)))

/-- `smoothB z d`: `d >= 1` and every prime factor of `d` is `<= z`
(i.e. `P+(d) <= z`, with `P+(1)` vacuous). -/
def smoothB (z d : Nat) : Bool :=
  decide (1 ≤ d) && (primeFactors d).all (fun l => decide (l ≤ z))

def ind (b : Bool) : Int := if b then 1 else 0

/-! ## The sums: original, m-form, triple dual, d2-summed dual -/

/-- Original signed sum over primes `p <= N/2`. -/
def scriptL (N z : Nat) : Int :=
  ((List.range (N / 2 + 1)).map (fun p =>
    ind (isPrimeB p && roughB z (N - p)) * liouville (N - p))).sum

/-- Same sum reindexed by the complement `m = N - p`
(`N/2 <= m <= N-2`, `N - m` prime).  The bijection `p <-> m` is
elementary; the general theorem below is proved for this form, and
`scriptL = scriptLM` is checked concretely at `N = 30`. -/
def scriptLM (N z : Nat) : Int :=
  ((List.range (N + 1)).map (fun m =>
    if N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true
    then ind (roughB z m) * liouville m else 0)).sum

/-- Exact triple dual: sum over `a,b,d` of `mu(b) mu(d)` with
`d | a^2 b`, `P+(d) <= z`, `N - a^2 b` prime, `N/2 <= a^2 b <= N-2`.
Ranges `a,b,d <= N` are generous finite bounds. -/
def dualTriple (N z : Nat) : Int :=
  ((List.range (N + 1)).map (fun a =>
    ((List.range (N + 1)).map (fun b =>
      ((List.range (N + 1)).map (fun d =>
        if 1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ d ∧ d ∣ a * a * b ∧ smoothB z d = true ∧
            isPrimeB (N - a * a * b) = true ∧ N / 2 ≤ a * a * b ∧
            a * a * b ≤ N - 2
        then mu b * mu d else 0)).sum)).sum)).sum

/-- d2-summed dual (see report §3): after `d1 = gcd(d,b)`,
`d = d1 d2`, `b = d1 b'`, sign `mu(b') mu(d2)`, summing `d2` exactly
leaves sign `mu(b')` only, unsigned z-smooth `d1`, coprime `d1,b'`,
and the coverage condition: every prime factor `l <= z` of `a`
divides `d1 * b'` (checked on the factor list of `a`). -/
def dualSummed (N z : Nat) : Int :=
  ((List.range (N + 1)).map (fun a =>
    ((List.range (N + 1)).map (fun d1 =>
      ((List.range (N + 1)).map (fun bp =>
        if 1 ≤ a ∧ 1 ≤ d1 ∧ 1 ≤ bp ∧ smoothB z d1 = true ∧
            (primeFactors d1).Nodup ∧
            Nat.gcd d1 bp = 1 ∧
            (primeFactors a).all (fun l => decide (z < l ∨ l ∣ d1 * bp)) = true ∧
            isPrimeB (N - a * a * (d1 * bp)) = true ∧
            N / 2 ≤ a * a * (d1 * bp) ∧ a * a * (d1 * bp) ≤ N - 2
        then mu bp else 0)).sum)).sum)).sum

#eval [(30, scriptL 30 3, dualTriple 30 3, dualSummed 30 3),
       (50, scriptL 50 3, dualTriple 50 3, dualSummed 50 3),
       (100, scriptL 100 4, dualTriple 100 4, dualSummed 100 4)]

/-! ## Finite checks of the pointwise expansions (kernel `decide`) -/

/-- `lambda(m) = sum_{a^2 b = m} mu(b)` for `m <= 36` (finite check;
the general identity is the Dirichlet identity
`zeta(2s)/zeta(s) = zeta(2s) * (1/zeta(s))`, report §2). -/
theorem liouville_expansion_up_to_36 :
    (List.range 37).all (fun m =>
      decide (liouville m =
        ((List.range (m + 1)).map (fun a =>
          ((List.range (m + 1)).map (fun b =>
            if a * a * b = m then mu b else 0)).sum)).sum)) = true := by
  decide

/-- `rho_z(m) = sum_{d | m, P+(d) <= z} mu(d)` for `z <= 6`, `1 <= m <= 36`
(finite check; general proof: only `d = 1` survives if `m` is rough,
else `sum_{d | Q} mu(d) = 0` for `Q` the product of small prime
divisors of `m`, report §2). -/
theorem rho_expansion_up_to_36 :
    (List.range 7).all (fun z =>
      (List.range 36).all (fun m0 =>
        let m := m0 + 1
        decide (ind (roughB z m) =
          ((List.range (m + 1)).map (fun d =>
            if 1 ≤ d ∧ d ∣ m ∧ smoothB z d = true then mu d else 0)).sum)))
      = true := by
  decide

/-- Alternative dual: `sum_{d | m} lambda(d) = 1` iff `m` is a square
(`1 * lambda = 1_square`, since `zeta(s) * zeta(2s)/zeta(s) = zeta(2s)`);
Möbius inversion of this is the `a^2 b` expansion.  `1 <= m <= 36`. -/
theorem liouville_divisor_sum_up_to_36 :
    (List.range 36).all (fun m0 =>
      let m := m0 + 1
      decide (((List.range (m + 1)).map (fun d =>
                  if 1 ≤ d ∧ d ∣ m then liouville d else 0)).sum
              = if (List.range (m + 1)).any (fun a => decide (a * a = m))
                then 1 else 0)) = true := by
  decide

/-- Pointwise `mu = lambda * mu^2` (not a convolution): if `m` is
squarefree `lambda(m) = mu(m)`, else `mu(m) = 0`.  `m <= 36`. -/
theorem mu_eq_liouville_mul_mu_sq_up_to_36 :
    (List.range 37).all (fun m =>
      decide (mu m = liouville m * (mu m * mu m))) = true := by
  decide

/-- Coprime multiplicativity of `mu`, `x, y <= 24` (finite check;
used as a hypothesis in the general sign-collapse lemma below). -/
theorem mu_mul_coprime_up_to_24 :
    (List.range 25).all (fun x =>
      (List.range 25).all (fun y =>
        decide (Nat.gcd x y ≠ 1 ∨ mu (x * y) = mu x * mu y))) = true := by
  decide

/-- Full dual identity at `N = 30, z = 3`, triple form (finite check). -/
theorem dual_triple_30 : dualTriple 30 3 = scriptL 30 3 := by decide

/-- Full dual identity at `N = 30, z = 3`, d2-summed form, and the
`p`-sum/`m`-sum agreement (finite checks). -/
theorem dual_summed_30 : dualSummed 30 3 = scriptL 30 3 := by decide
theorem scriptL_eq_scriptLM_30 : scriptL 30 3 = scriptLM 30 3 := by decide

/-! ## Generic finite-sum lemmas (Int-valued, list sums) -/

theorem sum_congr {α : Type} {xs : List α} {f g : α → Int}
    (h : ∀ x ∈ xs, f x = g x) : (xs.map f).sum = (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sum_zero_map {α : Type} (xs : List α) :
    (xs.map (fun _ => (0 : Int))).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]; rw [ih]; grind

theorem sum_add_map {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x + g x)).sum
      = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]; rw [ih]; grind

theorem sum_mul_left {α : Type} (xs : List α) (f : α → Int) (t : Int) :
    t * (xs.map f).sum = (xs.map (fun x => t * f x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]; rw [← ih]; grind

theorem sum_mul_right {α : Type} (xs : List α) (f : α → Int) (t : Int) :
    (xs.map f).sum * t = (xs.map (fun x => f x * t)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]; rw [← ih]; grind

/-- Fubini swap for finite list sums. -/
theorem sum_swap {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → Int) :
    (xs.map (fun x => (ys.map (fun y => f x y)).sum)).sum
      = (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil =>
      simp only [List.map_nil, List.sum_nil]
      symm
      calc (ys.map (fun y => (([] : List α).map (fun x => f x y)).sum)).sum
          = (ys.map (fun _ => (0 : Int))).sum :=
            sum_congr (fun y _ => rfl)
        _ = 0 := sum_zero_map ys
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [ih, ← sum_add_map]

/-- Product of two finite sums as a double sum. -/
theorem sum_prod {α β : Type} (xs : List α) (ys : List β)
    (f : α → Int) (g : β → Int) :
    (xs.map f).sum * (ys.map g).sum
      = (xs.map (fun x => (ys.map (fun y => f x * g y)).sum)).sum := by
  rw [sum_mul_right]
  apply sum_congr
  intro x _
  rw [sum_mul_left]

/-- `sum_x f(x) * sum_y g(y) = sum_y sum_x f(x) g(y)`. -/
theorem sum_mul_sum_swap {α β : Type} (xs : List α) (ys : List β)
    (f : α → Int) (g : β → Int) :
    (xs.map (fun x => f x * (ys.map g).sum)).sum
      = (ys.map (fun y => (xs.map (fun x => f x * g y)).sum)).sum := by
  have h : (xs.map (fun x => f x * (ys.map g).sum)).sum
      = (xs.map (fun x => (ys.map (fun y => f x * g y)).sum)).sum :=
    sum_congr (fun x _ => sum_mul_left ys g (f x))
  rw [h, sum_swap]

theorem sum_append_map {α : Type} (xs ys : List α) (f : α → Int) :
    ((xs ++ ys).map f).sum = (xs.map f).sum + (ys.map f).sum := by
  induction xs with
  | nil => simp only [List.nil_append, List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
      simp only [List.cons_append, List.map_cons, List.sum_cons]
      rw [ih]; grind

/-- Collapsing `sum_{m <= N} [m = k] F(m)`. -/
theorem sum_range_ite_eq (N k : Nat) (F : Nat → Int) :
    ((List.range (N + 1)).map (fun m => if m = k then F m else 0)).sum
      = if k ≤ N then F k else 0 := by
  induction N with
  | zero =>
      show (if (0 : Nat) = k then F 0 else 0) + 0
          = if k ≤ 0 then F k else 0
      by_cases hk : k = 0
      · subst hk; simp
      · have hle : ¬ k ≤ 0 := by omega
        simp [hle, Ne.symm hk]
  | succ N ih =>
      rw [List.range_succ, sum_append_map, ih]
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      by_cases hk : k ≤ N
      · have hne : ¬ (N + 1 = k) := by omega
        simp [hk, hne, show k ≤ N + 1 by omega]
      · by_cases hk2 : k = N + 1
        · subst hk2; simp [hk]
        · have hle : ¬ k ≤ N + 1 := by omega
          have hne : ¬ (N + 1 = k) := by omega
          simp [hk, hle, hne]

/-! ## General dual identity from the pointwise expansions -/

/-- If the rho and lambda expansions hold for every `m <= N`
(hypotheses `Hrho`, `Hlam` — standard identities, finite-checked
above, not proved in general here), then the m-sum form of Lscript
equals the exact triple dual sum.  Pure finite-sum manipulation:
distribute the product of the two expansions, swap `m` past
`a, b, d` (Fubini), collapse `sum_m [a^2 b = m]`. -/
theorem scriptLM_eq_dualTriple_of_expansions {N z : Nat}
    (Hrho : ∀ m ≤ N, ind (roughB z m) =
      ((List.range (N + 1)).map (fun d =>
        if 1 ≤ d ∧ d ∣ m ∧ smoothB z d = true then mu d else 0)).sum)
    (Hlam : ∀ m ≤ N, liouville m =
      ((List.range (N + 1)).map (fun a =>
        ((List.range (N + 1)).map (fun b =>
          if 1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m then mu b else 0)).sum)).sum) :
    scriptLM N z = dualTriple N z := by
  unfold scriptLM dualTriple
  -- Step 1: expand each m-term into a triple sum over a, b, d.
  have step1 : ∀ m ∈ List.range (N + 1),
      (if N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true
       then ind (roughB z m) * liouville m else 0)
      = ((List.range (N + 1)).map (fun a =>
          ((List.range (N + 1)).map (fun b =>
            ((List.range (N + 1)).map (fun d =>
              if (N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true) ∧
                  1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m ∧
                  1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
              then mu b * mu d else 0)).sum)).sum)).sum := by
    intro m hm
    rw [List.mem_range] at hm
    have hmN : m ≤ N := by omega
    by_cases hC : N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true
    · rw [ite_eq_left hC, Hrho m hmN, Hlam m hmN, sum_prod]
      -- sum_d sum_a (rho-term d) * (sum_b lambda-term a b)
      rw [sum_swap]
      apply sum_congr; intro a _
      rw [sum_mul_sum_swap]
      apply sum_congr; intro b _
      apply sum_congr; intro d _
      by_cases hd : 1 ≤ d ∧ d ∣ m ∧ smoothB z d = true <;>
        by_cases hab : 1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m <;>
        simp [hC, hd, hab] <;> grind
    · rw [ite_eq_right hC]
      symm
      calc ((List.range (N + 1)).map (fun a =>
              ((List.range (N + 1)).map (fun b =>
                ((List.range (N + 1)).map (fun d =>
                  if (N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true) ∧
                      1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m ∧
                      1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
                  then mu b * mu d else 0)).sum)).sum)).sum
          = ((List.range (N + 1)).map (fun _ => (0 : Int))).sum := by
            apply sum_congr; intro a _
            calc ((List.range (N + 1)).map (fun b =>
                    ((List.range (N + 1)).map (fun d =>
                      if (N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true) ∧
                          1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m ∧
                          1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
                      then mu b * mu d else 0)).sum)).sum
                = ((List.range (N + 1)).map (fun _ => (0 : Int))).sum := by
                  apply sum_congr; intro b _
                  calc ((List.range (N + 1)).map (fun d =>
                          if (N / 2 ≤ m ∧ m ≤ N - 2 ∧
                              isPrimeB (N - m) = true) ∧
                              1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m ∧
                              1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
                          then mu b * mu d else 0)).sum
                      = ((List.range (N + 1)).map
                          (fun _ => (0 : Int))).sum := by
                        apply sum_congr; intro d _
                        rw [ite_eq_right (fun h => hC h.1)]
                    _ = 0 := sum_zero_map _
              _ = 0 := sum_zero_map _
        _ = 0 := sum_zero_map _
  rw [sum_congr step1]
  -- Step 2: swap m past a, then b, then d.
  rw [sum_swap]
  apply sum_congr; intro a _
  rw [sum_swap]
  apply sum_congr; intro b _
  rw [sum_swap]
  apply sum_congr; intro d _
  -- Step 3: collapse the m-sum at m = a^2 b.
  have step3 : ((List.range (N + 1)).map (fun m =>
        if (N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true) ∧
            1 ≤ a ∧ 1 ≤ b ∧ a * a * b = m ∧
            1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
        then mu b * mu d else 0)).sum
      = ((List.range (N + 1)).map (fun m =>
          if m = a * a * b
          then (if (N / 2 ≤ m ∧ m ≤ N - 2 ∧ isPrimeB (N - m) = true) ∧
                    1 ≤ a ∧ 1 ≤ b ∧
                    1 ≤ d ∧ d ∣ m ∧ smoothB z d = true
                then mu b * mu d else 0)
          else 0)).sum := by
    apply sum_congr; intro m _
    by_cases h : a * a * b = m
    · subst h; simp [and_assoc]
    · have h' : ¬ m = a * a * b := fun hh => h hh.symm
      simp [h, h']
  rw [step3, sum_range_ite_eq]
  -- Step 4: the collapsed condition is the dualTriple condition
  -- (a^2 b <= N is implied by a^2 b <= N - 2 when a, b >= 1).
  by_cases hdual : 1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ d ∧ d ∣ a * a * b ∧
      smoothB z d = true ∧ isPrimeB (N - a * a * b) = true ∧
      N / 2 ≤ a * a * b ∧ a * a * b ≤ N - 2
  · have hdual' := hdual
    obtain ⟨ha, hb, hd1, hdvd, hsm, hpr, hlo, hhi⟩ := hdual
    have hk : 1 ≤ a * a * b := Nat.mul_pos (Nat.mul_pos ha ha) hb
    have hkN : a * a * b ≤ N := by omega
    rw [ite_eq_left hkN, ite_eq_left hdual']
    rw [ite_eq_left ⟨⟨hlo, hhi, hpr⟩, ha, hb, hd1, hdvd, hsm⟩]
  · rw [ite_eq_right hdual]
    by_cases hkN : a * a * b ≤ N
    · rw [ite_eq_left hkN]
      rw [ite_eq_right]
      intro h
      apply hdual
      obtain ⟨⟨hlo, hhi, hpr⟩, ha, hb, hd1, hdvd, hsm⟩ := h
      exact ⟨ha, hb, hd1, hdvd, hsm, hpr, hlo, hhi⟩
    · rw [ite_eq_right hkN]

/-! ## Gcd decomposition and sign collapse -/

/-- Gcd decomposition: with `d1 = gcd(d, b)`, write `d = d1 * d2`,
`b = d1 * b'` with `gcd(d2, b') = 1`.  (In the dual sum `d, b` are
squarefree where `mu` is nonzero, which further gives `d1, d2, b'`
pairwise coprime and `d2 | a`; see report §3.) -/
theorem gcd_decomp {d b : Nat} (h : 0 < Nat.gcd d b) :
    ∃ d1 d2 bp, d1 = Nat.gcd d b ∧ d = d1 * d2 ∧ b = d1 * bp ∧
      Nat.Coprime d2 bp := by
  refine ⟨Nat.gcd d b, d / Nat.gcd d b, b / Nat.gcd d b, rfl, ?_, ?_,
    Nat.coprime_div_gcd_div_gcd h⟩
  · rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left d b)]
  · rw [Nat.mul_div_cancel' (Nat.gcd_dvd_right d b)]

/-- Sign collapse: if `mu'` is coprime-multiplicative and
`mu'(d1)^2 = 1` (i.e. `d1` squarefree), then for `b = d1 * b'`,
`d = d1 * d2` with `gcd(d1,b') = gcd(d1,d2) = 1`,
`mu'(b) * mu'(d) = mu'(b') * mu'(d2)`: the sign of the common
smooth part `d1` disappears entirely. -/
theorem sign_collapse {mu' : Nat → Int}
    (hmul : ∀ x y, Nat.Coprime x y → mu' (x * y) = mu' x * mu' y)
    {d1 d2 bp : Nat}
    (h1 : Nat.Coprime d1 bp) (h2 : Nat.Coprime d1 d2)
    (hsq : mu' d1 * mu' d1 = 1) :
    mu' (d1 * bp) * mu' (d1 * d2) = mu' bp * mu' d2 := by
  rw [hmul d1 bp h1, hmul d1 d2 h2]
  grind

/-! ## Algebraic core: dual error bound => MIN => G > 0 -/

/-- One-sided dual estimate implies MIN at one `N`: if
`Lscript = main + E` with `main <= -K * W` and the one-sided error
bound `E <= (K - c) * W` (the analytic input, OPEN), then
`Lscript <= -c * W`.  No lower bound on `E` is needed. -/
theorem dual_error_implies_min {Lv main E K c W : Rat}
    (hL : Lv = main + E) (hmain : main ≤ -K * W)
    (hE : E ≤ (K - c) * W) :
    Lv ≤ -c * W := by
  have h : (K - c) * W = K * W - c * W := by grind
  grind

/-- MIN at one `N` implies quantitative Goldbach there:
`Lscript = S - G <= -c * W`, `S >= 0`, `c, W > 0` give
`G >= c * W > 0`. -/
theorem min_implies_G_pos {Gv Sv Lv c W : Rat}
    (hL : Lv = Sv - Gv) (hS : 0 ≤ Sv) (hc : 0 < c) (hW : 0 < W)
    (hmin : Lv ≤ -c * W) :
    c * W ≤ Gv ∧ 0 < Gv := by
  have hpos : 0 < c * W := Rat.mul_pos hc hW
  constructor <;> grind

/-- Combined: dual main term + one-sided error bound + `L = S - G`
give `G >= c * W > 0` directly.  All analytic content is in the
hypotheses `hmain`, `hE`. -/
theorem dual_error_implies_G_pos {Gv Sv Lv main E K c W : Rat}
    (hL : Lv = main + E) (hLS : Lv = Sv - Gv) (hS : 0 ≤ Sv)
    (hc : 0 < c) (hW : 0 < W)
    (hmain : main ≤ -K * W) (hE : E ≤ (K - c) * W) :
    c * W ≤ Gv ∧ 0 < Gv :=
  min_implies_G_pos hLS hS hc hW
    (dual_error_implies_min hL hmain hE)

#print axioms liouville_expansion_up_to_36
#print axioms rho_expansion_up_to_36
#print axioms dual_triple_30
#print axioms dual_summed_30
#print axioms scriptLM_eq_dualTriple_of_expansions
#print axioms gcd_decomp
#print axioms sign_collapse
#print axioms dual_error_implies_G_pos

end DyasParityDuality
