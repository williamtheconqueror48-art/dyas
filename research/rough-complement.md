# Rough-complement separation principle — investigation

DYAS research note, 13 December 2026. Internal. Goldbach is not proved here;
no A>B is assumed, no intermediate step assumes Goldbach.

## Definitions

N even, N ≥ 4. z = ⌊N^{1/3}⌋. ρ_N(m) = 1 iff no prime ℓ ≤ z divides m.
L(N) = #{p ≤ N/2 prime : ρ_N(N−p) = 1}.
S(N) = #{(r,s) primes : z < r ≤ s, N/2 ≤ rs ≤ N−2, N−rs prime}.
G(N) = #{p ≤ N/2 prime : N−p prime} (unordered Goldbach count).
W(N) = N/(log N)² · ∏_{odd ℓ|N} (ℓ−1)/(ℓ−2).
C₂ = ∏_{ℓ>2}(1 − 1/(ℓ−1)²) = 0.66016… (twin-prime constant).
Normalisation trap: Chen-literature Θ(N) = C₂W; Hardy–Littlewood singular
series is 2C₂∏(ℓ−1)/(ℓ−2). Constants below are in W-units.

## A. Exact identity L = G + S — PROVED

For p ≤ N/2 prime with ρ_N(N−p) = 1, the complement m = N−p satisfies
N/2 ≤ m ≤ N−2 and every prime factor of m exceeds z. Three prime factors
would each be ≥ z+1, giving m ≥ (z+1)³ > N, impossible; so Ω(m) ≤ 2.
m ≥ N/2 ≥ 2 excludes m = 1. If Ω(m) = 1, m is prime: counted in G.
If Ω(m) = 2, m = rs uniquely with r ≤ s prime, r > z, N/2 ≤ rs ≤ N−2,
N−rs = p prime: counted in S. Conversely an S-pair gives p = N−rs prime
with p ≤ N/2 (since rs ≥ N/2) and ρ_N(rs) = 1 (any prime ℓ ≤ z dividing
rs equals r or s, both > z). The maps are inverse by unique factorisation.
Edge cases: p = 2 (complement N−2; prime only at N = 4; N = 6 gives the
S-pair 4 = 2·2); p = N/2 prime (complement = p, counted once in G, rough
since z < N/2); squares r = s included on both sides. No correction to the
identity as stated is needed. The hypothesis z³ ≤ N is essential: it gives
z < N/2, without which prime complements need not be rough and G ⊄ L.

Möbius form (exact, finite): ρ_N(m) = Σ_{d|m, P⁺(d) ≤ z} μ(d), hence
L(N) = Σ_{p ≤ N/2} Σ_{d | N−p, P⁺(d) ≤ z} μ(d). Purely arithmetic.

## B. Lean formalisation — PROVED, kernel-checked

`research/lean/RoughComplement.lean`, 814 lines, standalone core Lean 4.36,
no Mathlib. Prime/Even copied verbatim from `formalisation/Dyas/Basic.lean`
(definitionally Dyas's primality). Counts are `List.filter` lengths over
explicit ranges/pair lists; z is a parameter with z³ ≤ N < (z+1)³ plus a
proved existence lemma (core Lean has no cube root).

Main theorem `DyasRough.rough_eq_goldbach_add_semiprime`:
for even N ≥ 4 and z³ ≤ N < (z+1)³,
roughCount N z = goldbachHalfCount N + semiprimeCount N z.
Supporting infrastructure built from scratch: prime divisor existence,
Euclid's lemma, ordered semiprime uniqueness, classification
`rough_prime_or_semiprime`. Build exit 0 (parent re-verified), no
sorry/admit/native_decide, axiom audit: main theorem depends only on
[propext, Classical.choice, Quot.sound]. Numeric sanity #eval:
N=100 → (L,G,S) = (8,6,2); N=1000 → (41,28,13).

## C. Computation to 10⁷ — VERIFIED-TO-BOUND (empirical)

All even N, 4 ≤ N ≤ 10⁷ (4,999,999 values), FFT convolutions, 42.7 s.
Direct r,s enumeration confirms S = L−G for all even N ≤ 2000; brute-force
agreement at 206 points to 10⁷. Script `research/rough_compute.py`,
aggregates `research/rough-data.json`.

Window means [min, max]:

| Window | L/W | S/W | G/W | S/L |
|---|---|---|---|---|
| [10⁵, 2·10⁵] | 1.276 [1.196, 1.331] | 0.482 [max 0.551] | 0.794 [0.734, 0.853] | 0.377 [max 0.422] |
| [10⁶, 2·10⁶] | 1.250 [1.213, 1.292] | 0.480 [0.520] | 0.770 [0.746, 0.797] | 0.384 [0.406] |
| [9·10⁶, 10⁷] | 1.243 [1.227, 1.254] | 0.487 [0.500] | 0.756 [0.744, 0.767] | 0.392 [0.400] |

For N ≥ 10⁶: min G/W = 0.7438 (N = 6,051,632); min L/W = 1.2133;
max S/W = 0.5203; max S/L = 0.4064. Margin G/W minimum flat ≈ 0.744
across the top decade, no downward creep. W normalisation collapses the
divisor bands essentially completely: class means of G/W over
[N ∈ 5·10⁶, 10⁷] by odd-divisor class lie in [0.75741, 0.75750] (raw
means range 0.758 to 2.510). Residual L/W, S/W class drift ≈ 0.15%
(finite-z effect).

## Heuristic constants — HEURISTIC (Hardy–Littlewood)

Singular series for p + rs = N equals Goldbach's: 2C₂∏_{ℓ|N}(ℓ−1)/(ℓ−2).
Hence G/W → C₂ ≈ 0.6602 (unordered half);
S/W → C₂·ln 2 ≈ 0.4576, from
S ≈ 𝔖∫∫ dr ds/(ln r ln s ln(N−rs)), u = ln r/ln N,
integral (N/(2(ln N)²))∫_{1/3}^{1/2} du/(u(1−u)) = (ln 2 /2)·N/(ln N)²;
L/W → C₂(1 + ln 2) ≈ 1.1178; S/L → ln2/(1+ln2) ≈ 0.4094.
Buchstab check: L ~ XV(z)·e^γ·ω(3), ω(3) = (1+ln2)/3; the naive Mertens
product 3e^{−γ}C₂ ≈ 1.1120 is 0.5% low. Observed means sit above limits
by the O(1/log N) integral correction (factor 1.148 at 7.5·10⁶, predicting
G/W ≈ 0.758 vs observed 0.7575 — essentially exact).

**Separation is heuristically TRUE with a wide margin**: L/W → 1.118,
S/W → 0.458, ratio 2.44, margin exactly C₂. The unweighted separation is
not false; Chen needed weights for provability, not because constants cross.

## D. Analysis: this is Chen's architecture, and where it breaks

**Lower bound for L — linear sieve gives exactly 0 [PROVED].**
Sieve 𝒜 = {N−p : p ≤ N/2 prime}, dimension 1, density g(ℓ) = 1/(ℓ−1)
(ℓ ∤ N), 0 (ℓ | N or ℓ = 2). XV(z) ~ 3e^{−γ}C₂W = 1.112W.
Bombieri–Vinogradov gives level D ≈ N^{1/2} (average over moduli, pointwise
in N — the right quantifier). Linear-sieve parameter
s = log D / log z = (1/2)/(1/3) = 1.5. Jurkat–Richert/Iwaniec:
f(s) = 0 for s ≤ 2, F(s) = 2e^γ/s for 1 < s ≤ 3, and f, F are sharp for
Type-I data (parity-twisted extremal sequences). So provable:
0 ≤ liminf L/W, limsup L/W ≤ F(1.5)·XV/W = 4C₂ = 2.641.
Fundamental lemma needs s → ∞; at s = 1.5 it is vacuous below.
Dispersion levels θ ≈ 0.57–0.62 (BFI, Maynard/Lichtman, factorable
weights) still give s < 2; positive plain lower bound needs θ > 2/3, unknown.
Even Elliott–Halberstam (θ → 1, s → 3) gives L ≥ 0.915W vs S ≤ 1.320W via
plain sieve: still no separation. [EH OPEN; arithmetic PROVED]

**Upper bound for S [PROVED status].** Direct: S ≤ L ≤ 4C₂W = 2.641W,
a factor 5.8 over heuristic 0.458. Switching (Chen): re-sum over the
factorised side, upper linear sieve at s ≈ 1 on the semiprime sequence,
losing ≈ factor 2 to parity; best analogue, Chen double-sieve upper bound
for G itself, is 7.8209Θ = 3.91× heuristic (parity factor paid twice).
No published bound approaches B < 1.118.

**Parity barrier location [PROVED obstruction for Type-I methods].**
L is parity-mixed (Ω = 1,2), so its lower bound is not parity-blocked in
principle — only level-blocked at roughness 1/3. S is pure even parity,
G pure odd; separation is asymptotically a one-sided Liouville bound
Σ λ(N−p) over rough complements = S − G ≤ −(A−B)W. Type-I sieve data
cannot distinguish a sequence from its parity twist; pure-parity upper
bounds lose ≥ factor 2, lower bounds collapse to 0. Note parity alone does
not forbid separation (2·0.458 = 0.915 < 1.118): if L were lower-bounded
near truth and S upper-bounded within the parity factor, separation would
follow. Both fail today, by entirely (0 vs 1.118) and by 2.4× respectively.

**Chen's theorem vs this proposal [PROVED, classical].**
Chen retreats to z₀ = N^{1/10} (original) or N^{1/8} (modern expositions),
where s = 5 or 4 and f(s) > 0, and applies weight
w(m) = 1 − ½#{ℓ ∈ (z₀, N^{1/3}] : ℓ | m} minus half the switched
Ω = 3 term. The coefficient ½ is essential: unweighted Buchstab subtraction
at coefficient 1 gives subtraction log 6 = 1.792 > main term log 3 = 1.099
(Tao's constants) and collapses; ½·log 6 = 0.896 leaves room. Output:
D_{1,2}(N) = #{p < N : Ω(N−p) ≤ 2} ≥ 0.67Θ(N) (Chen 1973; 0.899Θ, Wu),
a parity-mixed lower bound with no roughness requirement and no separation
of G from S. Chen's representations heuristically mostly have a small
factor; D_{1,2} is dominated by semiprime complements of size ≍ W log log N.
A positive liminf L/W at roughness exponent 1/3 is not in the classical
literature. [OPEN]

**Provable modifications:** (1) Chen weights + smaller z₀ → D_{1,2} ≫ W,
not separation. (2) Roughness α < 1/4 unweighted: positive lower bound,
but count includes Ω ≥ 3, no clean identity. (3) Averaged over N:
asymptotics and almost-all results (Fujii; Brüdern–Kaczorowski–Perelli) —
averaged separation holds, quantifier wrong for pointwise Goldbach.
(4) Conditional EH: 0.915 vs 1.320, still unseparated; Polymath8b parity
ceiling: sieve-only under GEH cannot force a specified prime pair.

## E. Verdict ledger

| Claim | Label |
|---|---|
| L = G + S exactly, z = ⌊N^{1/3}⌋, p ≤ N/2 | PROVED (elementary + Lean kernel-checked) |
| Möbius expansion of ρ_N, L | PROVED (exact finite identity) |
| Heuristic limits L/W → 1.118, S/W → 0.458, G/W → 0.660 | HEURISTIC |
| Separation A > B heuristically true, margin C₂, ratio 2.44 | HEURISTIC |
| Empirical separation to 10⁷, G/W ≥ 0.744 for N ≥ 10⁶ | VERIFIED-TO-BOUND |
| BV level θ = 1/2; linear sieve f(1.5) = 0, F(1.5)XV = 4C₂W, sharp | PROVED |
| Fundamental lemma asymptotic at s = 1.5 | FALSE |
| Dispersion level θ > 2/3 for primes in AP | OPEN (known ≲ 0.62) |
| EH ⇒ separation via plain linear sieve | FALSE (0.915 vs 1.320) |
| Chen D_{1,2} ≥ 0.67Θ, weighted, z₀ = N^{1/10}–N^{1/8}, switching | PROVED |
| Unweighted Buchstab at coefficient 1 proves Chen | FALSE (log 6 > log 3) |
| liminf L/W ≥ A > 0 at roughness 1/3 | OPEN |
| S/W ≤ B < 1.118 pointwise | OPEN (proved B = 2.641) |
| Separation liminf L/W ≥ A > B ≥ limsup S/W | OPEN; implies quantitative Goldbach, slightly stronger (also controls S oscillation) |
| Parity obstruction for Type-I separation | PROVED (method-class ceiling) |

The decomposition is cleanest exactly where the sieve is weakest:
identity L = G + S is special to roughness exponent ≥ 1/3, which forces
s ≤ 1.5 < 2, where the lower-bound sieve function vanishes. The heuristic
margin is huge; the proof barrier is total. Cracking separation requires
either level of distribution θ > 2/3 with constants beating parity on the
upper side, or a parity-breaking input (Liouville correlation pointwise
in N) — the same wall as every other route, now measured in constants:
provable interval [0, 2.641] versus heuristic point (1.118, 0.458).

## Sources

- Tao, 254A Supplement 5: linear sieve and Chen's theorem —
  https://readpipe.org/posts/ef8b11af-6498-43b4-bed9-0fd30a456af7
- Tao, parity problem — https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/
- Bombieri–Vinogradov statement — https://kskedlaya.org/ant/chap-bombieri.html
- Chen constants / Wu — https://arxiv.org/pdf/2203.07871 ;
  https://www.impan.pl/shop/publication/transaction/download/product/82961
- Weighted sieves with switching —
  https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C
- Polymath8b parity ceiling — https://ar5iv.labs.arxiv.org/html/1407.4897v1
- Averaged Goldbach — https://arxiv.org/pdf/1801.08475
- Buchstab function — https://en.wikipedia.org/wiki/Buchstab_function
- Level of distribution survey — https://arxiv.org/pdf/2207.08805
