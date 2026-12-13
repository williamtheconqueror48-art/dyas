# DYAS — Liouville limit ℒ/W: Buchstab bands, Vaughan, switching, Harman

DYAS research note, 13 December 2026. Internal. **No proof of Goldbach is
claimed or implied.** Labels: PROVED / CONDITIONAL / HEURISTIC / MODEL /
OPEN / FALSE. MODEL = main-term / level accounting with an explicitly
stated optimistic input; a MODEL threshold is not a theorem. Context:
`rough-complement.md`, `separation-lower-upper.md`,
`separation-alpha-conditional.md`, `routes/01-sieve-parity.md` (same
directory tree). Literature status follows those notes; extraordinary
unrefereed 2026 claims encountered in search are not relied on.

## 0. Headline verdict

Write, for even N large, z = N^{1/3}, ρ_N(m) = 1 iff P⁻(m) > z,
λ(m) = (−1)^{Ω(m)},

  ℒ(N) = Σ_{p≤N/2 prime} ρ_N(N−p) λ(N−p),   R(N) = Σ_{p≤N/2} ρ_N(N−p),
  W(N) = N/(log N)² · ∏_{odd ℓ|N}(ℓ−1)/(ℓ−2),   C₂ = 0.6601618…

Then ℒ = S − G and R = S + G exactly [PROVED, `rough-complement.md` §A],
where G is the unordered Goldbach count and S the balanced-semiprime
contamination, and heuristically [HEURISTIC]

  ℒ/W → C₂(ln 2 − 1) = −0.20257,   R/W → C₂(1 + ln 2) = 1.11775,
  ℒ/R → (ln 2 − 1)/(ln 2 + 1) = −0.18123.

**No fixed-width smallest-prime-factor band in either decomposition
below has a pointwise asymptotic today [OPEN; PROVED that Type-I data
cannot supply one].** The only bands with a provable asymptotic are
trivial or wrong-quantifier ones: the diagonal r = s band and any
shrinking-width band are o(W) [PROVED, §2.3], and every band is
asymptotic on average over N / for almost all N [PROVED, averaged;
wrong quantifier, §5.4]. Type-I *subpieces* of a Vaughan decomposition
are evaluable by Bombieri–Vinogradov [PROVED in principle, §4]; the
Type-II remainder is not.

**Exact failure band.** Lowering the roughness by Buchstab from
β₀ = 1/8 to 1/3 (§3), the signed mass is overwhelmingly in
α = log P⁻(m)/log N ∈ (1/4, 1/3]: heuristic contribution −0.17048W of
the total −0.20257W, with all α ≤ 1/4 bands plus the β₀ = 1/8 terminal
contributing only −0.03209W [HEURISTIC]. α = 1/4 is the exact threshold
at which (i) the cofactor m′ = m/r drops to Ω(m′) ≤ 2, so the band
becomes a difference of prime/semiprime configuration counts
p + rq = N and p + rst = N, and (ii) the unavoidable Vaughan divisor
scale X^{1/3}, X = N^{1−α}, gives modulus exponent (1+2α)/3 > 1/2,
beyond Bombieri–Vinogradov [MODEL accounting, §4.2]. In the terminal
decomposition the same wall appears as the prime band α ≈ 1
(−0.66016W) against the semiprime bands α ∈ (1/3, 1/2] (+0.45759W):
sign is constant inside each band, so no cancellation is available
inside a band, and the cancellation *between* bands is exactly the
parity problem. Even the one-sided bound ℒ ≤ −cW, c > 0, would imply
G = (R − ℒ)/2 ≥ cW/2 since R ≥ 0 [PROVED implication], i.e.
quantitative Goldbach; the sign of ℒ is not provable today. Provable
interval from absolute bounds alone: −2.641 ≤ liminf ℒ/W and
limsup ℒ/W ≤ 2.641 [PROVED, §2.2], against heuristic −0.20257.

## 1. Two exact decompositions [PROVED]

### 1.1 Terminal decomposition by P⁻(m), m = N−p

ρ_N(m) = 1 and N/2 ≤ m ≤ N−2 force Ω(m) ≤ 2. Hence, with
α = log P⁻(m)/log N:

- **Prime band** Ω(m) = 1, α = log m/log N ∈ [1 − log 2/log N, 1]:
  contribution −G.
- **Semiprime bands** Ω(m) = 2, m = rs, r = P⁻(m) ≤ s,
  α ∈ (1/3, 1/2]: contribution +S_I for α in any subinterval I.

  ℒ = −G + Σ_I S_I.   [PROVED, elementary]

Sign is constant on each band. There is no cancellation to exploit
inside a band; absolute-value bounds are the only sieve output, and
they are one-sided (upper bounds, lower bound 0) because each band is
pure parity.

### 1.2 Buchstab lowering from β₀ = 1/8

For 0 < β < 1/3 define ℒ_β, R_β with roughness P⁻(m) > N^β in place
of z. Partitioning {P⁻(m) > N^β} by whether P⁻(m) > N^{1/3} or
P⁻(m) = r ∈ (N^β, N^{1/3}], and writing m = rm′ with P⁻(m′) ≥ r and
λ(m) = −λ(m′), Buchstab's identity gives [PROVED, exact]

  ℒ_β = ℒ_{1/3} − B(β, 1/3],
  B(a,b] = Σ_{r prime, N^a < r ≤ N^b} Σ_{m′} λ(m′),
    sum over m′ with P⁻(m′) ≥ r, N/2 ≤ rm′ ≤ N−2, N − rm′ prime,

so ℒ_{1/3} = ℒ_β + B(β, 1/3]. We take β₀ = 1/8 (Chen range; R_{1/8}
is lower-bounded positively by the linear sieve, s = 4) and split
B(1/8, 1/3] at α = 1/6, 1/5, 1/4. Unlike §1.1, sign is *not* constant
inside a B-band: λ(m′) oscillates, and the signed constant is a small
difference of large unsigned counts (§3.2). Cancellation inside the
band is essential, not optional.

## 2. Terminal bands: constants, bounds, level [HEURISTIC constants; PROVED bounds]

### 2.1 Heuristic densities

Singular series for p + rs = N equals Goldbach's
(`rough-complement.md`), so with α = log r/log N [HEURISTIC]

  G/W → C₂ = 0.66016,   dS/W = C₂ · dα/(α(1−α)),  α ∈ (1/3, 1/2],
  S/W → C₂ ln 2 = 0.45759.

### 2.2 Provable bounds and level needed

Upper bounds for S_I are by Chen switching (§5.1): fix r, upper-sieve
{N − rs : s prime} at Bombieri–Vinogradov level θ = 1/2 for the
s-progressions (uniform residue, quotable for a = N), giving
(`separation-lower-upper.md` §4.3) [PROVED derivation]

  S_I/W ≤ 4C₂ ∫_I dα/(α(1−α)²)   (θ = 1/2),
  formal level θ:  S_I/W ≤ (2C₂/θ) ∫_I dα/(α(1−α)²).

Ratio to heuristic at density level: 4/(1−α) ∈ [6, 8] at θ = 1/2;
even at Elliott–Halberstam θ = 1 [CONDITIONAL] the ratio is
2/(1−α) ∈ [3, 4]. **No distribution level θ ≤ 1 makes switching
asymptotic** [PROVED arithmetic]: the loss is parity, not level.
Lower bounds: S_I ≥ 0, G ≥ 0, and no positive lower bound for any
fixed-width band is known [OPEN]; a positive lower bound for the prime
band is quantitative Goldbach itself. Upper bound for G:
G/W ≤ 4C₂ = 2.641 [PROVED, BV linear sieve]; 2.582 (Wu double sieve)
and 2.238 (Lichtman, preprint) in the literature
(`separation-lower-upper.md` §4.2). Hence from absolute bounds alone
[PROVED]

  −2.641 ≤ ℒ/W ≤ 2.641   (liminf/limsup form),

and Type-I data at *any* level θ ≤ 1 cannot improve this to a sign:
the parity twists have ℒ_twist = +2S ≈ +0.915W (even twist) and
−2G ≈ −1.320W (odd twist) with identical Type-I densities
[PROVED method-class ceiling, `separation-lower-upper.md` §3;
Selberg/Tao parity problem].

| Band α | Heuristic /W | Provable lower /W | Provable upper /W | Level / input needed for asymptotic | Cancellation? |
|---|---|---|---|---|---|
| Prime, α≈1 (−G) | −0.66016 | −2.641 | 0 | Parity-breaking; θ≤1 insufficient [PROVED ceiling] | None inside; vs semiprime bands |
| Semiprime (1/3, 3/8] | +0.12036 | 0 | 0.74551 (switching, θ=1/2) | Prime-pair p+rs=N asymptotic; OPEN | None inside |
| Semiprime (3/8, 5/12] | +0.11510 | 0 | 0.76219 (switching) | Same; OPEN | None inside |
| Semiprime (5/12, 1/2] | +0.22213 | 0 | 1.64298 (switching) | Same; OPEN | None inside |
| **Total ℒ** | **−0.20257** | **−2.641** | **+2.641** | **Parity-breaking pointwise** | **Between bands only** |

### 2.3 Bands that *are* asymptotic today [PROVED, trivial]

- **Diagonal** r = s, α ∈ (1/3, 1/2]: count ≤ N^{1/2} = o(W).
  Contribution o(W), asymptotic 0.
- **Shrinking bands** I_N with width |I_N| → 0 (anywhere in
  (1/3, 1/2]): switching upper bound is O(|I_N|W) = o(W), so
  S_{I_N} = o(W). Asymptotic 0, but the band carries no fixed mass.
- **Empty bands**: semiprime α > 1/2 does not occur (r ≤ s, rs ≤ N).

No fixed-width band with nonzero heuristic mass is on this list.

## 3. Buchstab bands α ∈ (1/8, 1/3]: constants and cancellation factors

### 3.1 Heuristic signed constants [HEURISTIC; derivation PROVED given heuristic]

Let F(β) be defined by ℒ_β/W → C₂F(β). The Ω = k contribution is
(−1)^k times the ordered-simplex integral
I_k(β) = ∫_{β≤α₁≤…≤α_{k−1}, α_k=1−Σ_{i<k}α_i≥α_{k−1}}
∏_{i<k} dα_i/α_i · 1/α_k (I₁ = 1), so F(β) = Σ_k (−1)^k I_k(β).
Differentiating at the boundary α₁ = β and rescaling the cofactor
exponents by 1−β gives the delay equation [PROVED from the integral
form]

  F′(β) = F(β/(1−β)) / (β(1−β)),   F(β) = −1 + ln((1−β)/β) on [1/3, 1/2].

F decays extremely fast as β decreases: F(1/3) = ln2−1 = −0.30685,
F(1/4) = −0.04861, F(1/5) = −0.00491, F(1/6) = −0.00035,
F(1/8) ≈ −8.7×10⁻⁷ (Appendix). The λ-bias of rough complements is
essentially extinct by roughness 1/8; almost all of ℒ's signed mass
is created in the last Buchstab step α ∈ (1/4, 1/3]. Band constant
B(a,b]/W → C₂(F(b) − F(a)) [HEURISTIC].

### 3.2 Unsigned mass vs signed mass: cancellation required

Unsigned band count is R_a − R_b, heuristic C₂(uω(u)) differences,
ω Buchstab's function [HEURISTIC]. Provable absolute bound
|B(a,b]| ≤ R_a ≤ 2.641W for a ≥ 1/6 and ≤ 3.029W for a = 1/8
(plain upper linear sieve, `separation-alpha-conditional.md` §3)
[PROVED, crude]. The ratio unsigned/|signed| is the cancellation
factor a proof must manufacture inside the band:

| Buchstab band α | Signed heuristic /W | Unsigned heuristic /W | Cancellation factor | Ω(m′) range | Status |
|---|---|---|---|---|---|
| Terminal ℒ_{1/8} | −0.0000006 ≈ 0 | R_{1/8}: 2.96523 | ~5×10⁶ | ≤ 7 | o(W) OPEN pointwise; averaged PROVED |
| B(1/8, 1/6] | −0.00023 | 0.74131 | 3173 | ≤ 5 | OPEN |
| B(1/6, 1/5] | −0.00301 | 0.37067 | 123 | ≤ 4 | OPEN |
| B(1/5, 1/4] | −0.02885 | 0.37064 | 12.8 | ≤ 3 | OPEN |
| B(1/4, 1/3] | **−0.17048** | 0.36486 | 2.14 | **≤ 2** | **OPEN; dominant failure band** |
| **Total ℒ_{1/3}** | **−0.20257** | R: 1.11775 | 5.5 | ≤ 2 | OPEN |

Two readings. (i) Low-α bands have negligible signed mass but demand
enormous cancellation to prove even o(W): ℒ_{1/8} = o(W) pointwise is
a Möbius/Liouville-on-prime-complements statement of
Hardy–Littlewood–Chowla type [OPEN pointwise; averaged version
PROVED, Lichtman 2021]. Granting it for free would still leave
B(1/8, 1/4] = −0.03209W unproved. (ii) The (1/4, 1/3] band needs only
a factor-2.14 cancellation, but there Ω(m′) ≤ 2 exactly, so
B(1/4, 1/3] = −#{p + rq = N} + #{p + rst = N} over the band
constraints [PROVED identity], heuristic −0.26767W + 0.09719W.
Switching upper-bounds the pieces separately
(#{p+rq} ≤ 1.51080W, #{p+rst} ≤ 0.96990W at θ = 1/2,
`separation-alpha-conditional.md` §3.2) [PROVED], giving only
−1.511 ≤ B/W ≤ 0.970 against heuristic −0.170. This band is Chen's
architecture with the semiprime term *kept in the subtraction* —
exactly where Chen's ½-weight trick cannot help
(`separation-alpha-conditional.md` §3.3, MODEL optimum c = 0).

## 4. Vaughan-type identity for λ on rough complements

### 4.1 Exact identities [PROVED]

- On terminal support Ω(m) ≤ 2: **λ(m) = −μ(m) + 1_{m=r²}**, squares
  contributing O(N^{1/2}) = o(W). So ℒ = −Σρ_N μ(N−p) + o(W).
- In a Buchstab band, λ(m′) = −μ(m′) off the non-squarefree m′;
  those have a squared prime factor q², q ≥ r ≥ N^{1/8}, and their
  count is o(W) by Brun–Titchmarsh summed over r, q [PROVED sketch:
  Σ_{r,q} N/(φ(rq²)log N) ≪ N^{7/8}/log²N]. So μ may replace −λ in
  every band at o(W) cost.
- **Vaughan identity for μ** [PROVED, convolution algebra from
  μ*μ*1 = μ]: for any cutoffs U, V ≥ 1,
  μ = μ_{≤U} + μ_{≤V} − μ_{≤U}*μ_{≤V}*1 + μ_{>U}*μ_{>V}*1.
  The third term is Type I (short convolution against smooth 1);
  the fourth is Type II (both factors long). Analogous
  Vaughan/Heath–Brown decompositions of λ into O(log^{O(1)}) Type-I
  pieces (divisor scale D ≪ X^{2/3}) and Type-II pieces
  (X^{1/3} ≪ D, M ≪ X^{2/3}, DM ~ X) are standard [PROVED literature;
  Tao, Liouville Fourier-uniformity post].

### 4.2 What BV evaluates, and the α = 1/4 threshold [MODEL accounting]

Insert the μ-decomposition for m′ at scale X = N^{1−α} into a band
sum. A Type-I piece with divisor d becomes, after fixing r, a sum of
primes p = N − rdt in the progression p ≡ N (mod rd): evaluable by
Bombieri–Vinogradov (uniform in residue a = N, arbitrary bounded
weights) while rd ≤ N^{1/2}/(log N)^B, i.e. divisor exponent
δ ≤ 1/2 − α [PROVED input]. But every Vaughan/Heath–Brown
decomposition leaves a Type-II remainder whose divisor scale cannot be
pushed below X^{1/3} (both factors ≫ X^{1/3} in the standard form),
i.e. modulus exponent at least

  α + (1−α)/3 = (1 + 2α)/3,   which exceeds 1/2 iff α > 1/4.

So [MODEL]: for α ≤ 1/4 the *bottom edge* of the Type-II range sits
inside BV level and Type-I subpieces are genuinely evaluable; the top
of the Type-II range, modulus exponent up to (2+α)/3 ∈ [0.708, 0.75]
for α ∈ [1/8, 1/4], exceeds every dispersion level in the literature
(θ ≤ 5/8, and those only for fixed residue and (triply) well-factorable
weights, which μ_{>U} weights and residue a = N are not;
`separation-lower-upper.md` §2). For α > 1/4 even the bottom edge is
beyond BV, simultaneously with Ω(m′) ≤ 2 making the decomposition
degenerate into prime detection. **α = 1/4 is therefore the exact
band boundary where standard-input accounting stops covering any part
of the Type-II remainder, and (1/4, 1/3] is the exact failure band**
[MODEL threshold; OPEN as a theorem either way]. Note the Type-II
piece is not a distribution-in-progressions sum: the cofactor weight
β_t sits on the quotient t = (N−p)/(rd), so Elliott–Halberstam alone
does not evaluate it [PROVED obstruction in the sense of §2.2 parity
ceiling: EH + Type-I cannot fix the sign of ℒ].

## 5. Chen switching, Harman sieve, averaging

### 5.1 Chen switching [PROVED bounds; FALSE as asymptotic route]

Switching re-sums S_I over the factorised side and upper-sieves the
prime values N − rs. It is what produces every upper bound in §2.2,
losing factor 4/(1−α) at θ = 1/2 and 2/(1−α) even at θ = 1. In
Chen's theorem switching is affordable because the switched Ω = 3
term is subtracted with weight ½ from a lower bound that *keeps*
semiprimes. For ℒ the semiprime term must be subtracted at weight 1
against a prime term with lower bound 0, so switching bounds the
positive part of ℒ and says nothing about its sign. Claiming a
switching asymptotic for any S_I, or ℒ ≤ −cW from switching: FALSE.

### 5.2 Harman asymptotic sieve [OPEN for ℒ; PROVED ceiling for discarding]

Harman's sieve Buchstab-decomposes an *unsigned* count, evaluates
Type-I/II pieces, and discards the remaining pieces by positivity,
bounding the loss with sieve upper bounds. For R_β this works
quantitatively (f/F accounting). For ℒ the discarded pieces are
signed: discarding B(1/4, 1/3] throws away −0.17048W of main term,
and discarding low-α bands, whose signed mass is tiny, cannot be
justified by positivity because their absolute bound is the unsigned
mass (0.74W, 0.37W, …), not the signed constant. A Harman-style
asymptotic for ℒ requires the Friedlander–Iwaniec bilinear axiom (B)
for the sequence a_m = 1_{N−m prime} — cancellation in
Σ_{m~M} γ(n)μ(mn)a_{mn} at scales M around √D — which is precisely
the parity-breaking input, proved for thin polynomial sequences
(a² + b⁴) and OPEN for {N−p} at fixed N [PROVED literature status;
`routes/01-sieve-parity.md` §2].

### 5.3 Level summary per band [MODEL]

| Band | BV θ=1/2 covers | Dispersion θ≤5/8 would cover* | EH θ=1 covers | Asymptotic needs |
|---|---|---|---|---|
| α ≤ 1/6 (Buchstab) | Type-I subpieces; Type-II bottom edge | More Type-II range | Modulus range, not β_t weight | Bilinear parity input |
| α ∈ (1/6, 1/4] | Type-I subpieces; bottom edge at α=1/4 exactly | Bottom edge | Same caveat | Bilinear parity input |
| α ∈ (1/4, 1/3] | Nothing of Type-II remainder | Bottom edge only, weights/residue inapplicable | Modulus only | p+rq / p+rst asymptotics |
| Semiprime (1/3, 1/2] | Switching upper, factor 6–8 loss | Factor ~5–6 loss | Factor 3–4 loss | Prime-pair asymptotic |
| Prime α≈1 | Upper 2.641 | Upper ~2.13 formal | Upper 1.320 | Goldbach asymptotic |

*Dispersion rows are formal: published levels are fixed-residue
and/or triply-well-factorable and do not apply as stated to residue
a = N with μ-weights (`separation-lower-upper.md` §2.1).

### 5.4 Averaged bands [PROVED, wrong quantifier]

On average over shifts/N, Möbius cancellation on shifted primes is
proved (Lichtman 2021: Σ_{h≤H}|Σ_{p≤X}μ(p+h)| = o(Hπ(X)) for
log H/log log X → ∞), and almost-all Goldbach asymptotics hold
(Fujii; Brüdern–Kaczorowski–Perelli). Every band above is therefore
asymptotic for almost all N. Binary Goldbach needs every large even
N; the quantifier is wrong, exactly as on the other DYAS routes.

## 6. Verdict ledger

| Claim | Label |
|---|---|
| ℒ = S − G, R = S + G; Buchstab ℒ_{1/3} = ℒ_{1/8} + B(1/8,1/3] | PROVED (exact) |
| ℒ/W → C₂(ln2−1) = −0.20257; band constants §2–3 | HEURISTIC |
| F′(β) = F(β/(1−β))/(β(1−β)); F(1/8) ≈ −8.7×10⁻⁷ | PROVED (given heuristic integral form) |
| Semiprime band switching uppers 0.746 / 0.762 / 1.643 (θ=1/2) | PROVED |
| Switching asymptotic at some θ ≤ 1 | FALSE (ratio ≥ 2/(1−α) at θ=1) |
| Positive lower bound, any fixed-width terminal band | OPEN (prime band = quantitative Goldbach) |
| ℒ ≤ −cW for some c > 0 | OPEN; implies G ≥ cW/2 [PROVED implication] |
| Diagonal / shrinking bands = o(W) | PROVED |
| ℒ_{1/8} = o(W), low-α B-bands asymptotic, pointwise | OPEN (HLC-type); averaged PROVED |
| Type-I Vaughan subpieces evaluable by BV (rd ≤ N^{1/2}) | PROVED input |
| α = 1/4 threshold: (1+2α)/3 = 1/2 and Ω(m′) ≤ 2 above it | MODEL accounting; identity part PROVED |
| Harman discarding gives ℒ asymptotic | FALSE (signed discarded mass; needs axiom (B), OPEN here) |
| EH ⇒ sign/asymptotic of ℒ via sieve | FALSE (parity ceiling: twists +0.915W / −1.320W) |
| Any fixed-width band pointwise asymptotic today | OPEN; none known |

**Bottom line.** The Buchstab picture sharpens the parity wall to a
single band: everything below α = 1/4 is signed-negligible
(−0.032W total, itself unproved pointwise), and the band
α ∈ (1/4, 1/3] carrying −0.170W is already a difference of
prime-configuration counts where Vaughan degenerates, BV level is
exceeded at the bottom of the Type-II range, switching loses a factor
≥ 3 at any level, and Harman discarding is sign-blind. The terminal
prime-vs-semiprime split is the same wall one Buchstab step later.
A proof of ℒ/W → C₂(ln2−1), or even ℒ ≤ −cW, is a parity-breaking
pointwise input, not a sieve refinement.

## Appendix: numerics

F(β) by integrating F′(β) = F(β/(1−β))/(β(1−β)) downward from
F(β) = −1 + ln((1−β)/β) on [1/3, 1/2] on a grid h = 2.4×10⁻⁶
(midpoint rule); band constants C₂(F(b)−F(a)). Unsigned constants
from Buchstab ω via (uω(u))′ = ω(u−1), ω = 1/u on [1,2], grid
5×10⁻⁴. Semiprime/switching constants are the exact integrals of
§2.2 (mpmath quadrature). Values: F(1/4) = −0.048608,
F(1/5) = −0.004911, F(1/6) = −0.000355, F(1/8) = −8.75×10⁻⁷;
R_β/W heuristic 2.96523 (β=1/8), 2.22393 (1/6), 1.85325 (1/5),
1.48261 (1/4), 1.11775 (1/3).

## Sources

- Internal: `rough-complement.md` (identity, heuristic constants,
  parity ceiling inputs); `separation-lower-upper.md` (levels,
  switching derivation, twists); `separation-alpha-conditional.md`
  (α-bounds, Chen-weight MODEL); `routes/01-sieve-parity.md`
  (parity obstruction, axiom (B) status).
- Tao, *Open question: the parity problem in sieve theory* (2007):
  https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/
- Tao, *A conjectural local Fourier-uniformity of the Liouville
  function* (Vaughan/Heath–Brown Type-I/II decomposition of λ,
  X^{1/3} ≪ D,M ≪ X^{2/3}):
  https://readpipe.org/posts/523a6edd-c637-4758-92a4-32b7755569c3
- Friedlander–Iwaniec, *Asymptotic sieve for primes*, Ann. of Math.
  148 (1998) (bilinear axiom (B)): https://arxiv.org/pdf/math/9811186
- Lichtman, *Averages of the Möbius function on shifted primes*
  (2021) (averaged HLC): https://arxiv.org/pdf/2009.08969
- Chen explicit constants / switching exposition:
  https://arxiv.org/pdf/2203.07871
- Buchstab function: https://en.wikipedia.org/wiki/Buchstab_function
