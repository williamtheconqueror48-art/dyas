# DYAS separation — Lines 3+5: intermediate roughness α, and conditional constants

DYAS research note, 13 December 2026. Internal. **No proof of Goldbach is
claimed or implied.** Labels: PROVED / CONDITIONAL / HEURISTIC / MODEL /
OPEN / FALSE. MODEL = main-term sieve accounting with an explicitly
optimistic input (usually the parity-optimal upper bound); a MODEL gap is
an upper bound on what the corresponding provable gap could be, not a
theorem. Context: `rough-complement.md` (α = 1/3 identity, heuristic
L/W → 1.118, S/W → 0.458, provable [0, 2.641]) and
`separation-lower-upper.md` (Lines 1+2, parity ceiling), same directory.

Notation: N even, large. W = N/(log N)² · ∏_{odd ℓ|N}(ℓ−1)/(ℓ−2),
C₂ = 0.6601618…, Θ := C₂W. G = #{p ≤ N/2 prime : N−p prime}.
All constants are in W-units, as liminf/limsup constants as N → ∞ through
even N. Separation at roughness α means a provable
liminf L_α/W ≥ A > B ≥ limsup (contamination)/W, which would give
G ≥ (A−B)W.

**Headline verdict.** Intermediate α does not help, in either direction.
For α ∈ [1/4, 1/3] the identity becomes L_α = G + S₂ + S₃ [PROVED], the
heuristic margin L_α − (S₂+S₃) = G ≈ 0.660W is α-independent
[HEURISTIC], but the linear-sieve lower bound is still exactly 0
(s = θ/α ≤ 2 at θ = 1/2) and the plain upper bound is still exactly
4C₂ = 2.641 [PROVED]: the provable gap is −2.641W at every such α, and
even granting the parity-optimal upper bound 2·(heuristic contamination)
the model gap is best at the endpoint α = 1/3 (−0.915W) and worsens
monotonically as α ↓ 1/4 (−1.645W) [MODEL]. For α < 1/4 the lower bound
turns positive but Ω ≥ 4 contamination enters and the parity-model gap
never beats −1.297W (local best near α = 1/6) [MODEL]. Chen-type medium
factor weights, optimised over base roughness β and penalty c in the same
optimistic model, have optimum c = 0, α = 1/3: the weight never pays for
separation, because it cannot penalise balanced semiprimes and its
lower-bound cost exceeds its contamination saving [MODEL]. Conditionally,
EH (θ → 1) gives lower 0.915W vs plain upper 1.320W, gap −0.405W
[CONDITIONAL]; GRH alone gives θ = 1/2, i.e. no constant improvement over
BV [PROVED status]. If the upper bound improved to the parity-optimal
0.915W, separation would need f(s)·XV/W > 0.915, i.e. s > 3, i.e. θ > 1:
infeasible, with equality exactly at θ = 1 [PROVED arithmetic]. The
minimal sufficient hypothesis must therefore contain a parity-breaking
input, quantified in §5.3.

---

## 1. LINE 3 — Identity at intermediate α [PROVED]

Fix α ∈ [1/4, 1/3], z = ⌊N^α⌋, and

  L_α(N) = #{p ≤ N/2 prime : P⁻(N−p) > z},

P⁻ = least prime factor. A counted complement m = N−p satisfies
N/2 ≤ m ≤ N−2 and every prime factor of m exceeds z, hence exceeds N^α
(since a prime > ⌊N^α⌋ is > N^α). Four prime factors would give
m > N^{4α} ≥ N, impossible. **Threshold check:** α > 1/4 gives Ω(m) ≤ 3,
and the edge α = 1/4 also gives Ω(m) ≤ 3, because the roughness condition
is strict (P⁻ > z); with a non-strict convention P⁻ ≥ N^{1/4} the only
extra case would be m = r⁴ = N, excluded by m ≤ N−2 anyway. So
Ω(m) ∈ {1, 2, 3} on the whole closed interval α ∈ [1/4, 1/3]. Define

  S₂,α = #{p ≤ N/2 prime : N−p = rs, z < r ≤ s primes}
       = #{(r,s) primes : z < r ≤ s, N/2 ≤ rs ≤ N−2, N−rs prime},
  S₃,α = #{p ≤ N/2 prime : N−p = rst, z < r ≤ s ≤ t primes}
       = #{(r,s,t) primes : z < r ≤ s ≤ t, N/2 ≤ rst ≤ N−2, N−rst prime}.

Ranges: in S₂,α, N^α < r ≤ N^{1/2} and s ∈ [max(r, N/(2r)), N/r]; in
S₃,α, N^α < r ≤ N^{1/3}, r ≤ s ≤ (N/r)^{1/2}, t ∈ [max(s, N/(2rs)), N/(rs)].
Ordered factorisation is unique, prime complements are rough
(m ≥ N/2 > z), and rs ≥ N/2 resp. rst ≥ N/2 forces p = N−rs resp.
N−rst ≤ N/2, so exactly as at α = 1/3:

  **L_α = G + S₂,α + S₃,α**  [PROVED, elementary]

with S₃,1/3 = 0 recovering L = G + S. Note S₂,α grows as α decreases
(smaller r admitted) and S₃,α switches on below α = 1/3.

**α < 1/4.** Then Ω(m) ≤ k_max = ⌈1/α⌉ − 1 (strictness as above):
α ∈ (1/5, 1/4) ⇒ Ω ≤ 4; α = 1/5 ⇒ Ω ≤ 4; α ∈ (1/6, 1/5) ⇒ Ω ≤ 5; etc.
The identity becomes L_α = G + S₂,α + S₃,α + S₄,α + … with no clean
three-term form. §4 quantifies why this direction also fails.

(α > 1/3 is out of scope: L_α = G + S₂,α still holds with shrinking S₂,α,
the plain-sieve gap below is unchanged at −2.641W, and the Type-I parity
ceiling A ≤ 2·S₂,α^heur ≤ B of `separation-lower-upper.md` §3 still
forbids Type-I separation.)

## 2. Heuristic constants as functions of α [HEURISTIC]

The singular series for p + rs = N and p + rst = N equals Goldbach's
(2C₂∏_{ℓ|N}(ℓ−1)/(ℓ−2)), as at α = 1/3. Writing u = log r/log N for the
least factor, the standard integral heuristic (density dr/(r log r) for
the least factor, prime density for the cofactor and for p) gives, in
W-units,

  G/W → C₂,
  S₂,α/W → C₂ ∫_α^{1/2} du/(u(1−u)) = C₂ · ln((1−α)/α),
  S₃,α/W → C₂ ∫_{t₁=α}^{1/3} ∫_{t₂=t₁}^{(1−t₁)/2} dt₂dt₁/(t₁t₂(1−t₁−t₂))
         = C₂ ∫_2^{(1−α)/α} ln(t−1)/t dt.

The last equality is the Buchstab check: with u = 1/α ∈ [3, 4],
L_α/W → C₂·u·ω(u) (ω Buchstab's function, ω = 1/u on [1,2],
(uω(u))′ = ω(u−1)), and uω(u) − 1 − ln(u−1) = ∫_2^{u−1} ln(t−1)/t dt,
so L_α = G + S₂,α + S₃,α holds at the level of heuristic constants, with

  L_α/W → C₂[1 + ln((1−α)/α) + ∫_2^{(1−α)/α} ln(t−1)/t dt].

| α | L_α/W | S₂,α/W | S₃,α/W | (S₂+S₃)/W | L/(S₂+S₃) |
|---|---|---|---|---|---|
| 0.25 | 1.4826 | 0.7253 | 0.0972 | 0.8225 | 1.80 |
| 0.27 | 1.3718 | 0.6566 | 0.0551 | 0.7117 | 1.93 |
| 0.29 | 1.2767 | 0.5911 | 0.0254 | 0.6165 | 2.07 |
| 0.30 | 1.2345 | 0.5594 | 0.0150 | 0.5743 | 2.15 |
| 0.31 | 1.1957 | 0.5282 | 0.0073 | 0.5355 | 2.23 |
| 1/3 | 1.1178 | 0.4576 | 0 | 0.4576 | 2.44 |

[HEURISTIC] The absolute margin L_α − (S₂+S₃) = C₂ ≈ 0.660W is
α-independent (lowering α adds equally to both sides); the ratio
deteriorates from 2.44 to 1.80. Heuristic separation is true at every α;
nothing is gained heuristically by moving α, so any gain would have to
come from the provable side. It does not (§3).

## 3. Provable sieve bounds at θ = 1/2

### 3.1 Plain linear sieve: lower 0, upper 2.641, at every α ∈ [1/4, 1/3] [PROVED]

Sieve 𝒜 = {N−p : p ≤ N/2 prime}, X = π(N/2) ~ N/(2 log N), dimension 1,
g(ℓ) = 1/(ℓ−1) (ℓ ∤ N), 0 (ℓ | N or ℓ = 2). Mertens as in
`separation-lower-upper.md` §1, with log z = α log N:

  XV(z)/W → C₂e^{−γ}/α.

Bombieri–Vinogradov gives level D = N^{1/2}/(log N)^B (θ = 1/2, uniform
in the residue a = N), sieve parameter s = log D/log z → θ/α = 1/(2α)
∈ [1.5, 2]. Jurkat–Richert/Iwaniec [PROVED, sharp for Type-I data]:
f(s) = 0 for s ≤ 2; F(s) = 2e^γ/s for s ≤ 3;
f(s) = 2e^γ ln(s−1)/s for 2 ≤ s ≤ 4; beyond that (sf)′ = F(s−1),
(sF)′ = f(s−1), f, F → 1. Hence

  liminf L_α/W ≥ f(1/(2α))·C₂e^{−γ}/α = 0        (α ≥ 1/4),
  limsup L_α/W ≤ F(1/(2α))·C₂e^{−γ}/α = 2C₂/θ = 4C₂ = 2.6406,

the upper bound being **α-independent** (the 1/α in XV/W cancels the α in
F(s) = 2e^γ·2α): lowering α enlarges the sifted set and the sieve
main-term scale in exactly compensating proportion. Since
S₂,α + S₃,α ≤ L_α, the provable separation gap
(lower L_α) − (upper S₂+S₃) is **−2.6406W at every α ∈ [1/4, 1/3]**
[PROVED]. Positivity of f needs s > 2, i.e. α < θ/2 = 1/4: exactly the
threshold where Ω ≥ 4 enters. The clean identity and the positive lower
bound are on opposite sides of α = 1/4, with f = 0 on the identity side
including the edge.

| α | s = 1/(2α) | f(s) | F(s) | XV/W | lower L_α/W | upper L_α/W | parity-model gap |
|---|---|---|---|---|---|---|---|
| 0.25 | 2.000 | 0 | 1.7811 | 1.4826 | 0 | 2.6406 | −1.6449 |
| 0.27 | 1.852 | 0 | 1.9236 | 1.3728 | 0 | 2.6406 | −1.4233 |
| 0.29 | 1.724 | 0 | 2.0660 | 1.2781 | 0 | 2.6406 | −1.2330 |
| 0.30 | 1.667 | 0 | 2.1373 | 1.2355 | 0 | 2.6406 | −1.1486 |
| 0.31 | 1.613 | 0 | 2.2085 | 1.1957 | 0 | 2.6406 | −1.0710 |
| 1/3 | 1.500 | 0 | 2.3748 | 1.1120 | 0 | 2.6406 | −0.9152 |

Last column [MODEL]: lower L_α minus the parity-optimal upper bound
2·(S₂+S₃)^heur/W (pure-parity upper bounds from Type-I data lose a factor
≥ 2; granting exactly 2 is optimistic and not a proved bound for
S₂+S₃). Even in this optimistic model the gap is maximised at α = 1/3
and worsens monotonically as α ↓ 1/4, because the lower bound stays 0
while contamination grows. **No α ∈ [1/4, 1/3] separates, provably or in
the optimistic model** [PROVED for the plain bounds; MODEL for the
parity-optimal column].

### 3.2 Switching upper bounds for S₂,α, S₃,α: worse than S₂+S₃ ≤ L_α

Chen switching, as derived for S at α = 1/3 in
`separation-lower-upper.md` §4.3 (fix the small factor(s), upper-sieve
{N−a·t : t prime} for prime values at BV level (N/a)^{1/2}; per-a bound
(2C₂/(θa(1−u)²))W, u = log a/log N), generalises to [standard-input
derivation; main-term constants]

  S₂,α/W ≤ (2C₂/θ) ∫_α^{1/2} dt/(t(1−t)²),
  S₃,α/W ≤ (2C₂/θ) ∫_{t₁=α}^{1/3}∫_{t₂=t₁}^{(1−t₁)/2} dt₂dt₁/(t₁t₂(1−t₁−t₂)²)
  (fixing a = rs, ignoring t ≥ s, which only overcounts).

At θ = 1/2 (prefactor 4C₂):

| α | S₂,α switch/W | S₃,α switch/W | sum/W | heuristic (S₂+S₃)/W |
|---|---|---|---|---|
| 0.25 | 4.6615 | 0.9699 | 5.6314 | 0.8225 |
| 0.27 | 4.2904 | 0.5724 | 4.8628 | 0.7117 |
| 0.29 | 3.9265 | 0.2757 | 4.2022 | 0.6165 |
| 0.30 | 3.7464 | 0.1660 | 3.9123 | 0.5743 |
| 0.31 | 3.5671 | 0.0829 | 3.6500 | 0.5355 |
| 1/3 | 3.1507 | 0 | 3.1507 | 0.4576 |

Switching loses to the plain bound 2.6406 for the sum at every α, by a
factor 6–7 against heuristic for S₂,α (fixing r shrinks the AP level to
(N/r)^θ and costs (1−t)^{−2}). It is useful only where the alternative is
no bound at all (Chen's Ω = 3 term), not here. Best provable upper bound
for S₂,α+S₃,α remains 2.6406W via L_α [PROVED]; B < 1.118 pointwise is
OPEN at every α.

### 3.3 Chen-weight generalisation: optimum is c = 0, α = 1/3 [MODEL]

An ideal Ω-weight (1 on primes, a on semiprimes, b on triples) with
a, b < 1 would shrink the contamination to subtract, but it is not
sieve-accessible: a = b = 0 is G itself. The sieve-accessible proxy is
Chen's medium-factor penalty. Take base roughness β < 1/4 (so f(θ/β) > 0;
at β ≥ 1/4 the weighted lower bound below is ≤ 0 for any c > 0), medium
cutoff γ = 1/3, penalty c ≥ 0:

  𝒲_{β,c} = Σ_{p≤N/2, P⁻(N−p)>N^β} (1 − c·ν(N−p)),
  ν(m) = #{prime factors of m, with multiplicity, in (N^β, N^{1/3}]}.

Prime complements have ν = 0 (weight 1). Semiprime complements have
ν = 1 if r ≤ N^{1/3}, but ν = 0 if r > N^{1/3} (**balanced semiprimes
escape the penalty entirely** — they are exactly the α = 1/3
contamination S). Ω ≥ 3 complements have ν ≥ 1 (least factor ≤ N^{1/3}).
Linear sieve below, upper sieve on each medium-factor subsequence
𝒜_ℓ = {p : ℓ | N−p, P⁻(N−p) > N^β} with level D/ℓ,
s_ℓ = (θ−t)/β for ℓ = N^t, Σ_ℓ 1/(ℓ−1) ~ ∫ dt/t [MODEL main terms;
remainder handling is the standard Chen one in his range β ≤ 1/8]:

  𝒲_{β,c}/W ≥ (C₂e^{−γ}/β)[ f(θ/β) − c ∫_β^{1/3} F((θ−t)/β) dt/t ].

And G = 𝒲_{β,c} − (weighted contamination), where the contamination is
≤ S^heur-balanced + (1−c)₊·(all other Ω ≥ 2 heuristic), i.e. in W-units
≤ C₂[ln 2 + (1−c)₊(uω(u) − 1 − ln 2)], u = 1/β. Granting the
parity-optimal factor 2 on this upper bound [MODEL, optimistic], the gap
(lower 𝒲) − (upper contamination) at θ = 1/2:

| β | c = 0: lower 𝒲/W | c = 0: gap/W | c = 1/2: lower 𝒲/W | c = 1/2: gap/W |
|---|---|---|---|---|
| 0.10 | 3.7000 | −2.3927 | 0.8759 | −2.6281 |
| 0.125 | 2.9010 | −1.7091 | 0.5353 | −2.2273 |
| 1/6 | 1.8304 | −1.2972 | 0.0000 | −2.0214 |
| 0.20 | 1.0707 | −1.3155 | −0.3798 | −2.0305 |
| 0.22 | 0.6368 | −1.4126 | −0.5968 | −2.0790 |
| 0.24 | 0.2114 | −1.5574 | −0.8095 | −2.1515 |

The gap is affine in c with slope
−(C₂e^{−γ}/β)∫_β^{1/3}F((θ−t)/β)dt/t + 2C₂(uω(u)−1−ln2), which is
negative throughout the scanned range β ∈ [0.05, 0.24] (maximum slope
−0.195, at β = 0.08; Appendix code): **increasing the penalty always
worsens the separation gap in this model**, because the lower-bound cost
(upper-sieve loss on 𝒜_ℓ) exceeds the contamination saving (parity loss
already granted). Chen's c = 1/2 works for D_{1,2} because there the
semiprime term is *kept* in the conclusion and only the Ω ≥ 3 switched
term is subtracted; for separation the balanced semiprime term must also
be subtracted, unpenalised, at parity-optimal cost 2C₂ln2 = 0.9152W
already. Optimising the model over β ∈ (0, 1/3], c ∈ [0, 1] (grid scan,
Appendix): **best gap −0.9152W at β = α = 1/3, c = 0** — the unweighted
endpoint. The weight buys nothing for separation [MODEL].

### 3.4 α < 1/4 unweighted [PROVED bounds; MODEL gap]

For α < 1/4, s = 1/(2α) > 2 and the lower bound is positive, but
contamination includes Ω ≥ 4 and heuristic L_α/W = C₂uω(u), u = 1/α,
grows ~ C₂e^{−γ}/α. Plain upper L_α/W ≤ F(s)C₂e^{−γ}/α (= 2.6406 for
α ≥ 1/6, growing below). Parity-model gap
f(s)C₂e^{−γ}/α − 2(L_α^heur − C₂):

| α | Ω_max | L_α^heur/W | contamination^heur/W | s | lower L_α/W | upper L_α/W | parity-model gap/W |
|---|---|---|---|---|---|---|---|
| 0.24 | 4 | 1.5446 | 0.8844 | 2.083 | 0.2114 | 2.6406 | −1.5574 |
| 0.22 | 4 | 1.6849 | 1.0247 | 2.273 | 0.6368 | 2.6406 | −1.4126 |
| 0.20 | 4 | 1.8533 | 1.1931 | 2.500 | 1.0707 | 2.6406 | −1.3155 |
| 1/6 | 5 | 2.2239 | 1.5638 | 3.000 | 1.8304 | 2.6406 | −1.2972 |
| 0.125 | 7 | 2.9652 | 2.3051 | 4.000 | 2.9010 | 3.0294 | −1.7091 |
| 0.10 | 9 | 3.7065 | 3.0464 | 5.000 | 3.7000 | 3.7130 | −2.3927 |

The lower bound approaches heuristic L_α as α → 0 (f → 1), but
contamination grows at the same rate and its parity-optimal upper bound
is twice heuristic, so the gap dives. Local best near α = 1/6
(−1.297W), still far worse than α = 1/3 (−0.915W). Combined with §3.1
and §3.3: **within plain sieve + switching + Chen weights, at θ = 1/2,
no α and no weight separates; the closest point is the original
α = 1/3, unweighted, with provable gap −2.641W and optimistic-model gap
−0.915W** [PROVED plain; MODEL optimistic]. This is the parity ceiling
of `separation-lower-upper.md` §3 seen from the α direction: Type-I
lower A ≤ 2·(even-Ω heuristic) ≤ B at every α.

## 4. LINE 5 — Conditional constants

Fix α = 1/3 (the optimum above), level θ ∈ [1/2, 1], s = 3θ,
XV/W = 3e^{−γ}C₂ = 1.1120. For θ ∈ (2/3, 1] (s ∈ (2, 3]):

  lower L/W ≥ f(3θ)·XV/W = 2C₂·ln(3θ−1)/θ,
  upper L/W ≤ F(3θ)·XV/W = 2C₂/θ        (hence upper S/W ≤ 2C₂/θ).

| θ | s = 3θ | f(s) | F(s) | lower L/W | upper S/W (plain) | gap plain/W | gap vs parity-upper/W | κ_max |
|---|---|---|---|---|---|---|---|---|
| 0.50 (BV) | 1.50 | 0 | 2.3748 | 0 | 2.6406 | −2.6406 | −0.9152 | 0 |
| 0.57 | 1.71 | 0 | 2.0831 | 0 | 2.3164 | −2.3164 | −0.9152 | 0 |
| 0.62 | 1.86 | 0 | 1.9151 | 0 | 2.1296 | −2.1296 | −0.9152 | 0 |
| 2/3 | 2.00 | 0 | 1.7811 | 0 | 1.9805 | −1.9805 | −0.9152 | 0 |
| 0.75 | 2.25 | 0.3533 | 1.5832 | 0.3928 | 1.7604 | −1.3676 | −0.5223 | 0.859 |
| 0.80 | 2.40 | 0.4994 | 1.4842 | 0.5553 | 1.6504 | −1.0951 | −0.3599 | 1.214 |
| 0.90 | 2.70 | 0.7001 | 1.3193 | 0.7784 | 1.4670 | −0.6886 | −0.1367 | 1.701 |
| 0.95 | 2.85 | 0.7689 | 1.2499 | 0.8550 | 1.3898 | −0.5348 | −0.0602 | 1.869 |
| 1.00 (EH) | 3.00 | 0.8230 | 1.1874 | 0.9152 | 1.3203 | −0.4051 | 0.0000 | 2.000 |

[CONDITIONAL arithmetic for θ > 1/2; θ ≤ 5/8 rows also carry the
applicability caveats of `separation-lower-upper.md` §2 — dispersion
levels are not quotable for this sequence, and in any case θ ≤ 5/8 < 2/3
gives f = 0.] κ_max(θ) = lower(θ)/(C₂ln2) is the largest upper-bound
factor over heuristic S (B = κ·0.4576W) compatible with separation at
level θ. Parity-optimal κ = 2 is reached only at θ = 1.

**GRH alone [PROVED status]: no improvement.** GRH gives
ψ(x;q,a) = x/φ(q) + O(x^{1/2}log²x) pointwise in q, so the averaged
distribution level is still θ = 1/2 (sum over q ≤ Q of the error is
≪ x/log^A only for Q ≪ x^{1/2}/log^A); GRH says nothing about
Q ≫ x^{1/2} in the Elliott–Halberstam sum. BV already delivers θ = 1/2
unconditionally for this sequence. Under GRH alone: s = 1.5, f = 0,
F = 2.3748, constants (0, 2.6406) — identical to unconditional. Cleaner
error terms, same constants.

**EH (θ → 1) [CONDITIONAL]:** s → 3, f(3) = 2e^γln2/3 = 0.8230,
F(3) = 2e^γ/3 = 1.1874, lower L/W ≥ 2C₂ln2 = 0.9152, plain upper
S/W ≤ 2C₂ = 1.3203, gap −0.4051W. Switching at θ = 1 gives
S/W ≤ (2C₂)·1.1931 = 1.575 (§3.2 formula), worse than plain. Even the
parity-optimal upper 0.9152 only ties the lower bound. EH ⇒ separation
via sieve: FALSE. Intermediate α under EH is worse: for α ∈ [1/4, 1/3],
s = 1/α ∈ [3, 4], lower L_α/W ≥ 2C₂ln((1−α)/α) = 2S₂,α^heur/W exactly,
so the parity-model gap is −2S₃,α^heur/W (−0.194 at α = 0.25, −0.110 at
0.27, −0.051 at 0.29, −0.030 at 0.30, −0.015 at 0.31, 0 at 1/3)
[CONDITIONAL + MODEL]: the triple term is precisely the deficit.

## 5. Minimal hypothesis for separation

### 5.1 θ threshold against the parity-optimal upper bound

Grant B = 2·0.4576 = 2C₂ln2 = 0.9152 (parity-optimal, itself unproved).
Separation needs f(s)·XV/W > 0.9152 with XV/W = 1.1120, i.e.
f(s) > 0.8230 = f(3). f is increasing, so **s > 3, θ = s/3 > 1**:
infeasible for a distribution level (moduli beyond N), with equality
exactly at θ = 1 (EH). [PROVED arithmetic] There is no feasible θ; the
threshold sits exactly on the EH boundary and only ties there.

### 5.2 If the lower bound were at truth

Grant A = L^heur/W = C₂(1+ln2) = 1.1178. Then separation needs
B < 1.1178, i.e. κ = B/(C₂ln2) < (1+ln2)/ln2 = 2.443. Parity-optimal
B = 0.9152 (κ = 2) would separate with margin 0.2026W; but the plain
upper B = 2C₂/θ < 1.1178 needs θ > 2/(1+ln2) = 1.181, again infeasible:
at EH plain B = 1.3203, gap −0.2026W. Symmetrically, granting B at truth
(0.4576) and A at EH (0.9152) separates by 0.4576W, but B at truth is
κ = 1, maximally parity-breaking. Combination table (gap = A − B, W-units):

| lower A \ upper B | plain EH 1.3203 | parity-optimal 0.9152 | truth 0.4576 |
|---|---|---|---|
| BV 0 | −1.3203* | −0.9152 | −0.4576 |
| EH 0.9152 | −0.4051 | 0.0000 | +0.4576 |
| truth 1.1178 | −0.2026 | +0.2026 | +0.6602 |

(*BV lower against EH upper, for scale; matched BV plain gap is −2.6406.)
Every cell with a positive gap has at least one side beyond Type-I
reach; the diagonal meeting point is exactly (0.9152, 0.9152).

### 5.3 Minimal sufficient hypothesis [PROVED ceiling; CONDITIONAL sufficiency]

Type-I data at any θ ≤ 1 gives A ≤ 2C₂ln2 ≤ B
(`separation-lower-upper.md` §3, parity twist), so **no hypothesis purely
about distribution level θ suffices** — not BV, not dispersion, not GRH,
not EH, not GEH for sieve weights (Polymath8b parity ceiling). A minimal
sufficient hypothesis must add a parity-breaking input, quantified by
any one of:

- **(EH + κ < 2):** θ = 1 and an upper bound S/W ≤ κC₂ln2 with
  κ = 2 − δ, any δ > 0. Margin δ·C₂ln2 = 0.4576δ W. κ < 2 is exactly a
  parity-breaking upper bound.
- **(θ < 1 + κ < κ_max(θ)):** κ_max from the §4 table (0.859 at
  θ = 0.75, 1.214 at 0.80, 1.701 at 0.90, 1.869 at 0.95): strictly
  stronger parity-breaking the smaller θ is; at θ ≤ 2/3, κ_max = 0, so
  no upper bound at all compensates — a positive lower bound A > 0 at
  α = 1/3 is itself part of the hypothesis there.
- **(A > 2C₂ln2 + ε at some θ, B parity-optimal):** a lower bound
  exceeding the linear-sieve f(s) value by any ε > 0 at θ = 1 (Type-II /
  parity-sensitive lower input), with B = 0.9152 granted. Against the
  plain upper B = 1.3203 this route needs A > 1.3203 > L^heur, i.e. it
  would refute the Hardy–Littlewood heuristic: impossible if HL holds.

In words: separation is equivalent, at the level of constants, to
breaking parity by an arbitrarily small amount *on top of* EH-level
distribution, or by a quantified larger amount at lower θ. The heuristic
margin C₂ is exactly what parity withholds, at every α and every θ ≤ 1.

## 6. Verdict ledger

| Claim | Label |
|---|---|
| L_α = G + S₂,α + S₃,α, α ∈ [1/4, 1/3] (edge α = 1/4 included, strict roughness) | PROVED |
| α < 1/4: Ω ≤ ⌈1/α⌉−1, identity acquires S₄,α + … | PROVED |
| Heuristic S₂,α/W = C₂ln((1−α)/α), S₃,α/W = C₂∫₂^{(1−α)/α}ln(t−1)/t dt, margin C₂ α-independent | HEURISTIC |
| θ = 1/2: lower L_α = 0, upper L_α = 4C₂ = 2.6406, all α ∈ [1/4, 1/3]; gap −2.6406W | PROVED |
| Switching S₂,α + S₃,α bounds (5.63W at α = 1/4 → 3.15W at 1/3) beat plain 2.6406 | FALSE |
| Parity-optimal upper 2·contamination^heur is a proved bound | FALSE (MODEL input, optimistic) |
| Parity-model gap best at α = 1/3 (−0.9152W), worsens to −1.6449W at α = 1/4 | MODEL |
| α < 1/4 parity-model gap local best −1.297W near α = 1/6, never beats α = 1/3 | MODEL (scan) |
| Chen weight c > 0 improves separation gap (β < 1/4, γ = 1/3) | FALSE in model (slope < 0 throughout scan); optimum c = 0, α = 1/3 |
| Some α ∈ (0, 1/3] separates provably today | FALSE for plain/switching/Chen-weight methods; separation itself OPEN |
| GRH alone improves constants over BV (θ = 1/2 both) | FALSE |
| EH: lower 0.9152 vs plain upper 1.3203, gap −0.4051; switching upper 1.575 | CONDITIONAL |
| EH + parity-optimal upper separates | FALSE (exact tie 0.9152 = 0.9152) |
| θ threshold vs parity-optimal upper: need θ > 1, equality at θ = 1 | PROVED arithmetic |
| Lower at truth + plain upper separates at some θ ≤ 1 | FALSE (needs θ > 1.181) |
| Minimal sufficient hypothesis = EH + κ < 2, or quantified variants §5.3 | CONDITIONAL sufficiency; PROVED that θ-only hypotheses cannot suffice (Type-I ceiling) |
| Separation A > B by any current method | OPEN; implies quantitative Goldbach |

**Bottom line for DYAS.** Line 3 is a dead end with a clean shape: the
identity survives to α = 1/4, the heuristic margin never moves, and every
provable or optimistic-model gap is maximised at the original α = 1/3,
unweighted. Line 5 locates the exact price of separation: EH-level
distribution plus an arbitrarily small parity-breaking excess (κ < 2, or
A > 2C₂ln2), and nothing weaker in the θ direction — GRH included —
moves the constants at all.

## Appendix: reproducible numerics

Python (numpy + mpmath); prints every table above and the two scans
(parity-model gap over α ∈ [0.05, 1/3], weight slope at γ = 1/3).
Buchstab ω and sieve f, F are computed from their delay equations on a
grid; α ≥ 1/4 heuristics use the exact integral formulas of §2.

```python
import numpy as np, mpmath as mp
C2=float(mp.mpf('0.6601618158468696')); eg=float(mp.e**mp.euler); emg=1/eg
# Buchstab omega and sieve f,F on grids via delay equations
h=0.0005; x=np.arange(0,12+h,h); om=np.zeros_like(x); cum=np.zeros_like(x)
om[(x>=1)&(x<=2)]=1/x[(x>=1)&(x<=2)]; cum[(x>=1)&(x<=2)]=np.log(x[(x>=1)&(x<=2)])
sh=int(round(1/h))
for i in range(len(x)):
    if x[i]>2:
        om[i]=(1+cum[i-sh])/x[i]; cum[i]=cum[i-1]+h*(om[i]+om[i-1])/2
F=np.where((x>0)&(x<=3),2*eg/np.maximum(x,1e-9),0); f=np.zeros_like(x)
m=(x>2)&(x<=4); f[m]=2*eg*np.log(x[m]-1)/x[m]
sF=x*F; sf=x*f
for i in range(len(x)):
    if x[i]>3: sF[i]=sF[i-1]+h*(f[i-sh]+f[i-1-sh])/2; F[i]=sF[i]/x[i]
    if x[i]>4: sf[i]=sf[i-1]+h*(F[i-sh]+F[i-1-sh])/2; f[i]=sf[i]/x[i]
OM=lambda u:np.interp(u,x,om); FF=lambda s:np.interp(s,x,F); ff=lambda s:np.interp(s,x,f)
def heur(a):  # returns L^heur/W, S2^heur/W (contamination^heur/W if a<1/4), S3^heur/W
    if a>=0.25:
        I2=np.log((1-a)/a); v=(1-a)/a
        I3=float(mp.quad(lambda t:mp.log(t-1)/t,[2,v])) if v>2 else 0.0
        return C2*(1+I2+I3),C2*I2,C2*I3
    L=C2*(1/a)*OM(1/a); return L,L-C2,0.0
print("alpha L S2 S3 s f F XV LB UBplain gap_parity")
for a in [0.25,0.27,0.29,0.30,0.31,1/3,0.24,0.22,0.20,1/6,0.125,0.10]:
    L,S2,S3=heur(a); cont=L-C2; s=0.5/a; XV=C2*emg/a
    print(f"{a:.4f} {L:.4f} {S2:.4f} {S3:.4f} {s:.3f} {ff(s):.4f} {FF(s):.4f} {XV:.4f} {ff(s)*XV:.4f} {FF(s)*XV:.4f} {ff(s)*XV-2*cont:.4f}")
print("switching S2 S3 (theta=1/2)")
for a in [0.25,0.27,0.29,0.30,0.31,1/3]:
    I=float(mp.quad(lambda t:1/(t*(1-t)**2),[a,mp.mpf('0.5')]))
    J=float(mp.quad(lambda t1:mp.quad(lambda t2:1/(t1*t2*(1-t1-t2)**2),[t1,(1-t1)/2]),[a,mp.mpf(1)/3])) if a<1/3 else 0
    print(f"{a:.4f} {4*C2*I:.4f} {4*C2*J:.4f}")
print("weighted beta c LBw gap_parity (gamma=1/3)")
for beta in [0.10,0.125,1/6,0.20,0.22,0.24]:
    ts=np.linspace(beta,1/3,2001); integ=np.trapz([FF((0.5-t)/beta)/t for t in ts],ts)
    cont=heur(beta)[0]-C2; other=cont/C2-np.log(2)
    for c in [0,0.5]:
        LB=C2*emg/beta*(ff(0.5/beta)-c*integ)
        print(f"{beta:.4f} {c:.1f} {LB:.4f} {LB-2*C2*(np.log(2)+(1-c)*other):.4f}")
print("theta LB UBplain gap_plain gap_parity kappa_max (alpha=1/3)")
for th in [0.5,0.57,0.62,2/3,0.75,0.8,0.9,0.95,1.0]:
    s=3*th; XV=3*C2*emg; LB=ff(s)*XV; UB=FF(s)*XV
    print(f"{th:.4f} {LB:.4f} {UB:.4f} {LB-UB:.4f} {LB-2*C2*np.log(2):.4f} {LB/(C2*np.log(2)):.4f}")
alphas=np.linspace(0.05,1/3,2001); gaps=[ff(0.5/a)*C2*emg/a-2*(heur(a)[0]-C2) for a in alphas]
print("best parity gap scan",max(gaps),alphas[int(np.argmax(gaps))])
slopes=[]
for beta in np.linspace(0.05,0.24,20):
    ts=np.linspace(beta,1/3,1001); integ=np.trapz([FF((0.5-t)/beta)/t for t in ts],ts)
    other=(heur(beta)[0]-C2)/C2-np.log(2); slopes.append(-C2*emg/beta*integ+2*C2*other)
print("max dGap/dc gamma=1/3 scan",max(slopes))
```

Output (abridged): best parity gap scan −0.9152 at α = 1/3;
max dGap/dc = −0.195 < 0.

## Sources

- Internal: `rough-complement.md`, `separation-lower-upper.md` (same
  directory) — α = 1/3 identity/heuristic/provable constants; Lines 1+2
  levels, switching derivation, parity ceiling.
- Buchstab function (definition, delay equation, ω(3) = (1+ln2)/3):
  https://en.wikipedia.org/wiki/Buchstab_function
- Linear sieve f, F (Jurkat–Richert/Iwaniec; f = 0 for s ≤ 2,
  F = 2e^γ/s for s ≤ 3, f = 2e^γ ln(s−1)/s for 2 ≤ s ≤ 4):
  Halberstam–Richert, *Sieve Methods* (1974); Iwaniec–Kowalski,
  *Analytic Number Theory* (2004), Ch. 11.
- Chen weights and switching (0.67Θ; medium-factor penalty ½):
  https://arxiv.org/pdf/2203.07871
- Elliott–Halberstam vs GRH level (GRH ⇒ q ≲ N^{1/2}; EH(θ) for θ < 1):
  https://arxiv.org/pdf/0710.0823
- Parity problem: https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/
- Polymath8b parity ceiling under GEH: https://ar5iv.labs.arxiv.org/html/1407.4897v1
