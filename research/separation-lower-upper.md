# DYAS separation attempt — Lines 1+2: lower bound for L, upper bound for S

DYAS research note, 13 December 2026. Internal. **No proof of Goldbach is
claimed or implied.** Labels: PROVED / CONDITIONAL / HEURISTIC / OPEN / FALSE.
Context and identity L = G + S: `rough-complement.md` (same directory).

Notation: N even, z = N^{1/3}, L = #{p ≤ N/2 prime : N−p z-rough},
S = semiprime contamination, G = L − S unordered Goldbach count,
W = N/(log N)² · ∏_{odd ℓ|N}(ℓ−1)/(ℓ−2), C₂ = 0.6601618…,
Θ := C₂W (Chen-literature normalisation). Heuristic [HEURISTIC]:
L/W → C₂(1+ln2) = 1.1178, S/W → C₂ln2 = 0.4576, G/W → C₂ = 0.6602.
Separation would be liminf L/W ≥ A > B ≥ limsup S/W, pointwise in N.

**Headline verdict.** Best provable today: liminf L/W ≥ 0 (no positive
constant; OPEN whether any A > 0 is provable), limsup S/W ≤ 2.641
[PROVED, Bombieri–Vinogradov linear sieve via S ≤ L]. Even granting every
dispersion level in the literature (θ ≤ 5/8), the linear-sieve lower
function is identically 0 at roughness 1/3, because positivity needs
θ > 2/3. Even under Elliott–Halberstam (θ → 1) plain sieve gives
L ≥ 0.915W against S ≤ 1.320W: no separation [CONDITIONAL arithmetic].
Sharper: 0.915 = 2C₂ln2 is exactly twice the heuristic S, i.e. the
parity-twist ceiling; Type-I data at *any* level θ ≤ 1 cannot separate
[PROVED method-class ceiling, §3].

---

## 1. Sieve setup and the XV/W constant [PROVED]

Sequence 𝒜 = {N−p : p ≤ N/2 prime}, X = π(N/2) ~ N/(2 log N), dimension 1.
For prime ℓ ∤ N, ℓ odd: ℓ | N−p ⟺ p ≡ N (mod ℓ), density
g(ℓ) = 1/(ℓ−1). For ℓ | N or ℓ = 2: g(ℓ) = 0 (up to the single p = ℓ).
Sifting primes are odd ℓ ≤ z, ℓ ∤ N; moduli d are squarefree, (d, 2N) = 1,
and the remainder is exactly a prime-in-AP discrepancy

  r_d = π(N/2; d, N) − π(N/2)/φ(d),   (N, d) = 1.

**This is the applicability crux: the residue is a = N, growing with
x = N/2 (a = 2x), not a fixed integer.** Every dispersion result quoted
below must be checked for uniformity in a; most are stated for fixed a
with implied constant ≪_a, which does *not* apply as stated.

V(z) = ∏_{odd ℓ≤z, ℓ∤N}(1 − 1/(ℓ−1))
     = ∏_{odd ℓ≤z}(ℓ−2)/(ℓ−1) · ∏_{odd ℓ|N, ℓ≤z}(ℓ−1)/(ℓ−2).
Using (ℓ−2)/(ℓ−1) = [(1−1/ℓ)²(1−1/(ℓ−1)²)]/(1−1/ℓ) and Mertens,
∏_{odd ℓ≤z}(1−1/ℓ) ~ 2e^{−γ}/log z, so
V(z) ~ 2e^{−γ}C₂/(log z) · ∏_{odd ℓ|N}(ℓ−1)/(ℓ−2)
(the factors ℓ|N, ℓ > z contribute 1+o(1) uniformly: at most two such
primes, each factor 1+O(1/z)). With log z = (1/3)log N:

  **XV(z)/W → 3e^{−γ}C₂ = 1.1120**  [PROVED; verifies the constant]

Note XV/W ≠ heuristic L/W = 1.1178: ratio e^{γ}ω(3) = 1.0052, ω the
Buchstab function, ω(3) = (1+ln2)/3. The fundamental lemma (L ~ XV)
needs s = log D/log z → ∞; here s is bounded, so XV is only the sieve
main-term scale, not an asymptotic for L. Claiming L ~ XV(z) at
z = N^{1/3} is FALSE.

Linear sieve (Jurkat–Richert/Iwaniec) [PROVED, sharp for Type-I data]:
with level D = N^{θ}, s = log D/log z = 3θ,

  XV·f(s) ≤ L ≤ XV·F(s),
  F(s) = 2e^{γ}/s  (1 ≤ s ≤ 3),   f(s) = 0 (s ≤ 2),
  f(s) = 2e^{γ}·log(s−1)/s  (2 ≤ s ≤ 4).

Hence in W-units, for θ ∈ (2/3, 1] resp. θ ≤ 1:

  lower: L/W ≥ 2C₂·log(3θ−1)/θ,     upper: L/W ≤ 2C₂/θ.

(The e^{±γ} cancel against XV/W = 3e^{−γ}C₂.) f(s) > 0 ⟺ s > 2
⟺ **θ > 2/3**. This threshold is exact, not an artefact of constants:
f, F are best possible given only Type-I remainder data at level D
(parity-twisted extremal sequences attain them).

---

## 2. LINE 1 — Level of distribution for {N−p} and lower bound for L

### 2.1 What levels exist, and for which weights/residues [PROVED literature]

| Result | θ | Weights λ_q | Residue a | Applies to a = N, lower sieve? |
|---|---|---|---|---|
| Bombieri–Vinogradov (1965) | 1/2 | arbitrary, absolute values | uniform, max_{(a,q)=1} | **Yes** |
| Fouvry–Iwaniec (1980s) | 9/17 = 0.529 | well-factorable | fixed a | No (a-dependence) |
| Bombieri–Friedlander–Iwaniec (1986) | 4/7 = 0.571 | well-factorable | fixed a | No |
| Maynard II (2020/25) | 3/5 = 0.600 | triply well-factorable | fixed a | No |
| Maynard II, upper linear-sieve weights | 7/12 = 0.583 | λ⁺ (Iwaniec) | fixed a | No; upper only |
| Lichtman (2023, preprint) | 66/107 = 0.617 | triply well-factorable | fixed a | No |
| Lichtman (2023), uniform variant | 153/256 = 0.598 | triply well-factorable | uniform, \|a\| < x^{1+δ} | Residue OK; weights are not linear-sieve weights |
| Lichtman modified linear sieve (2021; ANT 2025) | 10/17 = 0.588 | modified λ±, strong factorisation | fixed shift (twin); Goldbach upper bound via uniform variant | Upper bound for G only, §4.2 |
| Pascadi (2025, preprint) | 5/8 = 0.625 | triply well-factorable | fixed a | No |
| Pascadi, upper linear-sieve weights | 3/5 = 0.600 | λ⁺ well-factorable | fixed a | No; upper only |
| Zhang/Polymath/Stadlmann smooth moduli | 1/2+7/300, 1/2+1/40 = 0.525 | moduli q \| P(x^δ), CRT-structured residues | structured | No, §2.3 |
| Elliott–Halberstam | θ → 1 | arbitrary, absolute values | uniform | CONDITIONAL (OPEN) |

Dispersion (Linnik; Motohashi; Bombieri–Friedlander–Iwaniec spectral
theory of Kloosterman sums; Deshouillers–Iwaniec) is the engine behind
every θ > 1/2 row; it is not a separate level. The mechanism: replace
absolute values by a signed sum against factorable weights λ_q, open the
square (dispersion), and estimate Kloosterman-sum bilinear forms.
Well-factorable = λ splits as a convolution over any factorisation
Q = Q₁Q₂ with 1-bounded pieces; triply = three-way split. Iwaniec showed
Rosser–Iwaniec linear-sieve weights λ± can be chosen well-factorable,
which is why BFI-type levels feed sieve upper/lower bounds at all — but
only at the well-factorable level (≤ 3/5 for λ⁺ today), not at the
triply-well-factorable level 5/8, and the published statements are for
fixed a.

### 2.2 Best θ for THIS sequence, pointwise in N [PROVED status]

- Quotable today for the lower-bound linear sieve with a = N:
  **θ = 1/2 (BV)**. No published result gives θ > 1/2 for lower
  linear-sieve weights uniformly in a residue a ≍ x. (Maynard III gives
  uniform-residue estimates beyond 1/2 only for moduli with a
  conveniently-sized divisor and/or weaker error terms; Lichtman's
  uniform 153/256 is for triply-well-factorable weights, which the
  lower linear sieve does not supply.)
- This gap is immaterial to the conclusion: even *granting* θ = 5/8
  (the largest dispersion level anywhere in the literature, fixed-a,
  triply-well-factorable) for the lower sieve, s = 15/8 = 1.875 < 2 and
  f(s) = 0. Every known θ satisfies θ ≤ 0.625 < 2/3.
- θ > 2/3 for primes in AP in any of these weight classes: **OPEN**.
  θ > 1/2 with absolute values and uniform a (i.e. beyond BV in full
  generality): **OPEN** (this is the Elliott–Halberstam direction).

**Therefore best provable liminf L/W today = 0** [PROVED that the linear
sieve gives 0; OPEN whether any method gives A > 0]. No positive lower
bound for L at roughness exponent 1/3 is in the literature. Chen's
theorem does not supply one: it lower-bounds D_{1,2}(N) = #{p < N :
Ω(N−p) ≤ 2} ≥ 0.67Θ (Chen 1973), improved to 0.899Θ (Wu), using
sifting limit z₀ = N^{1/10}–N^{1/8} (s = 5 or 4, f > 0) and the
½-weighted Buchstab subtraction with switching. D_{1,2} is dominated
heuristically by semiprime complements with a *small* factor
(≍ W log log N of them); the balanced part counted by L is a thin slice
the weighted argument does not isolate. Li–Liu-type (1+α) results,
α < 2, restrict r ≤ q^{α−1} — the *unbalanced* direction, opposite to
L's r > N^{1/3}. Balanced Chen representations (r, s > N^{1/3}) with a
positive lower bound: OPEN, no published result found.

### 2.3 Constants table [PROVED arithmetic; θ > 1/2 rows CONDITIONAL on applicability]

| θ | s = 3θ | f(s) | F(s) | lower L/W ≥ f·3e^{−γ}C₂ | upper L/W ≤ F·3e^{−γ}C₂ = 2C₂/θ |
|---|---|---|---|---|---|
| 0.50 (BV) | 1.50 | 0 | 2.375 | **0** | 2.641 |
| 0.57 | 1.71 | 0 | 2.083 | **0** | 2.316 |
| 0.62 | 1.86 | 0 | 1.915 | **0** | 2.130 |
| 2/3 | 2.00 | 0 | 1.781 | **0** | 1.980 |
| 0.75 | 2.25 | 0.353 | 1.583 | 0.393 | 1.760 |
| 1 (EH) | 3.00 | 0.823 | 1.187 | 0.915 | 1.320 |

Reference: heuristic L/W = 1.118, S/W = 0.458. Even the EH lower bound
0.915 exceeds heuristic S, but separation needs it to exceed a *proved
upper* bound for S, not the heuristic (§4). Lower bound exceeds
heuristic S only for θ ≳ 0.769 [PROVED arithmetic], a level nobody has.

### 2.4 Smooth moduli and Maynard–Tao weights do not apply [FALSE if plugged in]

- **Smooth moduli** (Zhang θ = 1/2+1/168-ish, Polymath8 1/2+7/300,
  Stadlmann 1/2+1/40): moduli q are x^δ-smooth (q | P(x^δ), δ small)
  and residues obey CRT structure. Our sieve weights are supported on
  d | P(z) with prime factors up to z = N^{1/3} — not smooth. Restricting
  λ_d to smooth d destroys the linear sieve at sifting limit z (it only
  sifts by small primes; fundamental-lemma regime). θ_smooth = 0.525
  cannot be inserted into f(3θ). FALSE applicability.
- **Maynard–Tao multidimensional weights**: nonnegative divisor-sum
  weights over an admissible k-tuple, averaged over translates n ∈ [N,2N],
  detecting ≥2 primes among k shifts when M_k > 2/θ. Here there is one
  fixed N and one linear form (k = 1, M₁ never beats 2/θ); there is no
  averaging variable and no tuple. The weights are parity-blind
  (nonnegative, Type-I). They give bounded gaps / almost-all results,
  never a pointwise lower bound for a single Goldbach-type count.
  FALSE applicability to L(N) at fixed N. Under generalised EH,
  Polymath8b's parity ceiling formalises this: sieve weights alone
  cannot force a specified prime pair.

### 2.5 Harman asymptotic sieve [OPEN for L]

Harman's sieve adds Type-II (bilinear) information to Buchstab
decompositions, evaluating some subtracted terms asymptotically instead
of upper-bounding them by F(s). It is the tool behind improvements to
Chen-type constants and largest-prime-factor results. For L at
roughness 1/3 it would have to overcome the same threshold in disguise:
the non-evaluable Buchstab range is governed by θ vs 2·(1/3), and with
θ ≤ 5/8 < 2/3 the loss terms (F − e^{γ}ω) over that range exceed the
heuristic main term 1.118W in every published-style accounting; no
Harman-sieve lower bound L ≫ W is in the literature. Claiming one today:
OPEN/unsupported. (This is a literature-status statement, not an
impossibility proof for Type-II methods in principle — L is
parity-mixed, so it is level-blocked, not parity-blocked.)

---

## 3. The parity ceiling: why even EH + Type-I cannot separate [PROVED]

Separation is G = L − S ≥ (A−B)W > 0, i.e. a one-sided bound on the
Liouville sum over rough complements: Σ λ(N−p) = S − G ≤ −(A−B)W.
Type-I data (densities g(d), level D) cannot distinguish 𝒜 from its
parity twist 𝒜_even = {m ∈ 𝒜 : Ω(m) even} with doubled weights, whose
sifted count is 2S ~ 2C₂ln2·W = 0.915W and which contains no primes.
Consequences, all [PROVED] as method-class ceilings:

- Any lower bound for L from Type-I data at level θ ≤ 1 is ≤ 0.915W,
  with equality only at θ = 1: lower(θ) = 2C₂log(3θ−1)/θ ≤ 2C₂ln2,
  since log(3θ−1)/θ is increasing on (2/3, 1] and equals ln2 at θ = 1.
  The EH value 0.915 is not a coincidence: f(3)·XV/W = 2C₂ln2 exactly.
- Any upper bound for S from Type-I data is ≥ 0.915W (the twisted
  sequence has S_twist = 0.915W, G_twist = 0, same densities).
- Hence A ≤ 0.915 ≤ B for every Type-I argument, at every level
  including EH. **Separation by sieve/Type-I methods is impossible, not
  merely unproved** [PROVED ceiling]. Breaking it requires genuinely
  parity-sensitive input (pointwise Liouville correlation / Type-II
  structure of the factorisation rs that the twist does not preserve),
  which is the same wall as binary Goldbach itself.

---

## 4. LINE 2 — Upper bound for S

### 4.1 Via S ≤ L and the upper linear sieve [PROVED]

S ≤ L ≤ F(3θ)·XV, i.e. limsup S/W ≤ 2C₂/θ. With the only level
quotable for a = N without adaptation, θ = 1/2 (BV):

  **limsup S/W ≤ 4C₂ = 2.641**  [PROVED]

a factor 5.8 above heuristic 0.458 and 2.36 above heuristic L = 1.118.
Formal values at dispersion levels (applicability caveats §2.1):
θ = 10/17 → 2.245; θ = 3/5 → 2.201; θ = 5/8 → 2.113; EH θ = 1 → 1.320.
None is < 1.118; even EH leaves S-upper above L-heuristic, and §3 shows
no Type-I upper bound can go below 0.915, which already equals the best
possible Type-I lower bound for L. No published bound approaches
B < 1.118, let alone B < A for any provable A. B < 1.118 pointwise:
**OPEN**.

### 4.2 Goldbach upper bounds r₂(N): conversions [PROVED literature]

Ordered count D(N) = #{p < N : N−p prime}; heuristic D(N) ~ 2Θ.
Unordered G = (D(N) + 1_{N/2 prime})/2, heuristic G ~ Θ = C₂W.

| Bound | D(N) ≤ c·Θ (ordered) | G/W ≤ (c/2)C₂ (unordered) | Source/status |
|---|---|---|---|
| Selberg sieve | 8 (×2 without BV input in some normalisations) | 2.641 | classical |
| BV linear sieve (Bombieri–Davenport) | 8 | 2.641 | PROVED; same constant as §4.1 |
| Chen double sieve | 7.8342 | 2.586 | Chen; record stood 26 years |
| Wu double sieve (2004) | **7.8209** | 2.582 | PROVED |
| Lichtman (2023 preprint) | **6.7814** | 2.238 | modified sieve + level > 1/2, handles a = N |

Conversion check [PROVED arithmetic]: 7.8209Θ ordered = 3.91045Θ
unordered = 3.91045·C₂W = 2.582W; ratio to heuristic G is 3.91, i.e.
the parity factor 2 paid nearly twice. Lichtman 6.7814Θ ordered
= 3.3907Θ unordered = 2.238W, ratio 3.39. These bound G, **not S**:
G and S are disjoint, so no Goldbach upper bound bounds S. Their value
here is (i) calibration of what double-sieve/switching refinements buy
(8 → 7.82, a 2% gain, at BV level), and (ii) proof that Lichtman's
modified-sieve machinery does handle the growing residue a = N for an
upper-bound sieve — so an L/S upper bound near the formal θ ≈ 0.59
value ≈ 2.24W is plausibly derivable by adaptation, but it is **not a
published constant for L or S at z = N^{1/3}** and must not be quoted
as one. Label: CONDITIONAL/derivable-in-principle, not PROVED-in-print.

Montgomery–Vaughan (1975) is **not** an upper-bound constant for
r₂(N): it is the exceptional-set bound E(x) ≪ x^{1−δ} (almost-all
Goldbach with power saving), later Pintz δ = 0.28. Attributing a
pointwise r₂ constant to Montgomery–Vaughan is FALSE. Almost-all
asymptotics (Fujii; Brüdern–Kaczorowski–Perelli) likewise have the
wrong quantifier for pointwise separation.

### 4.3 Switching for S directly: worse than S ≤ L [PROVED derivation]

Chen switching re-sums over the factorised side. Fix the smaller factor
r = N^{α}, α ∈ [1/3, 1/2], and upper-sieve {N−rs : s prime,
N/(2r) ≤ s ≤ N/r} for prime values. Densities are again g(ℓ) = 1/(ℓ−1)
(ℓ ∤ Nr), X_r ~ N/(2r(1−α)log N), V(z₁) ~ 2e^{−γ}C₂∏(ℓ−1)/(ℓ−2)/log z₁.
BV level for primes s in AP (uniform residue a = Nr⁻¹ mod d, which BV
handles) is D_r = (N/r)^{1/2}; with sifting limit z₁ = N^{β} the sieve
parameter is (1−α)/(2β) and β cancels:

  #{s : N−rs prime} ≤ (4C₂W)/(r(1−α)²) · (1+o(1))   [θ = 1/2]

Summing over primes r (density d(Σ1/r) = dα/α):

  S/W ≤ 4C₂ ∫_{1/3}^{1/2} dα/[α(1−α)²] = 4C₂·1.1931 = **3.151**,

worse than 2.641 from S ≤ L. With a formal level θ for the s-APs the
bound is 2C₂·1.1931/θ = 1.575/θ: θ = 0.6 → 2.626, θ = 1 (EH) → 1.575 —
still worse than S ≤ L at the same θ (2C₂/θ) for every θ, because
fixing r shrinks the AP level to (N/r)^{θ} while the interval
rs ∈ [N/2, N] costs the (1−α)⁻² factor. Per-r ratio to heuristic is
4/(1−α) ∈ [6, 8] at BV level. **Naive switching loses; it does not
improve B** [PROVED]. Chen's switching gains in his theorem because the
switched sum counts Ω = 3 complements where the alternative is no bound
at all, and the ½-weight makes the switched term affordable — neither
feature is present for an upper bound on S alone.

Double-sieve refinement of S ≤ L (Buchstab at z₀ < z, lower-bounding
subtracted terms): the subtracted terms have f = 0 in the relevant
range (§2), so the gain over F(1.5) is at most of the Chen-double-sieve
type (percent-level, cf. 8 → 7.82 for G), not the factor 2.36 needed.
No such constant for S is published. Harman asymptotic sieve for S:
S is pure even parity, so §3's floor B ≥ 0.915 applies to any argument
using only Type-I data of 𝒜; Type-II/switching input is exactly what
§4.3 shows losing at current levels. Best provable B remains 2.641
(quotable) / ≈2.24 (Lichtman-machinery adaptation, unpublished for S).

---

## 5. Verdict ledger

| Claim | Label |
|---|---|
| XV(z)/W → 3e^{−γ}C₂ = 1.1120; L ~ XV at z = N^{1/3} | PROVED; FALSE resp. |
| f(s) > 0 ⟺ θ > 2/3 at roughness 1/3; f, F sharp for Type-I data | PROVED |
| BV θ = 1/2 uniform in a = N; applicable to lower/upper linear sieve | PROVED |
| Dispersion θ = 4/7 (BFI), 3/5 (Maynard), 66/107 (Lichtman), 5/8 (Pascadi) | PROVED (Pascadi/Lichtman-2023 as preprints); fixed-a and/or triply-well-factorable — not applicable as stated to lower sieve at a = N |
| Best θ for {N−p} lower sieve, pointwise, quotable today | 1/2 PROVED; θ > 2/3 OPEN |
| liminf L/W ≥ A > 0 | OPEN (provable A = 0) |
| Smooth-moduli θ = 0.525 plugged into f(3θ); Maynard–Tao weights for fixed-N L | FALSE applicability |
| Chen D_{1,2} ≥ 0.67Θ / 0.899Θ (Wu) implies L ≫ W | FALSE (small-factor dominated; balanced slice not isolated) |
| limsup S/W ≤ 4C₂ = 2.641 via S ≤ L, BV | PROVED |
| limsup S/W ≤ ≈2.24 via Lichtman machinery adapted to z = N^{1/3} | CONDITIONAL (unpublished adaptation) |
| Switching upper bound for S beats S ≤ L | FALSE (3.151 at BV; 1.575/θ formal, always worse) |
| Wu D(N) ≤ 7.8209Θ ordered = 2.582W unordered G; Lichtman 6.7814Θ = 2.238W | PROVED (Lichtman preprint); bounds G, not S |
| Montgomery–Vaughan pointwise r₂(N) constant | FALSE (exceptional set, almost-all) |
| EH ⇒ separation via plain sieve (0.915 vs 1.320) | FALSE |
| Type-I separation at any θ ≤ 1 (A ≤ 2C₂ln2 = 0.915 ≤ B) | FALSE — PROVED parity ceiling |
| Separation A > B by any current method | OPEN; implies quantitative Goldbach |

**Bottom line for DYAS.** Line 1 is blocked by level (need θ > 2/3, have
θ ≤ 5/8 in the most generous inapplicable form, θ = 1/2 quotable) and
Line 2 is blocked by parity (B ≥ 0.915 for Type-I, B = 2.641 provable,
heuristic L = 1.118). The two blocks meet exactly at 2C₂ln2: the
separation margin C₂ in the heuristic is precisely what parity
withholds. Any successful separation must import parity-sensitive
information pointwise in N; sieve levels, switching, double sieve,
Harman decomposition, smooth moduli, and Maynard–Tao weights, singly or
combined at known levels, do not.

## Sources

- Maynard, Counting primes (ICM 2022 survey; BFI 4/7, triply-well-factorable 3/5, Lichtman modification): https://www.mathunion.org/fileadmin/IMU/Prizes/Fields/2022/jm.pdf
- Fiorilli, On a theorem of Bombieri, Friedlander and Iwaniec (BFI statements, fixed a, well-factorable 4/7): https://arxiv.org/pdf/1108.0439
- Maynard, Primes in AP to large moduli III: uniform residue classes (uniformity caveats): https://arxiv.org/pdf/2006.08250
- Pascadi, On the exponents of distribution of primes and smooth numbers (5/8 triply-well-factorable; 3/5 upper linear-sieve weights), arXiv:2505.00653: https://searcharxiv.org/abs/2505.00653
- Stadlmann, Primes in AP and bounded gaps (smooth moduli 1/2+1/40): https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/2309/2309.00425v3.pdf
- Wu, Chen's double sieve II (D_{1,2} > 0.899Θ; D(N) ≤ 7.8209Θ history): https://archive.org/download/arxiv-0709.3764/0709.3764.pdf
- Quarel, Numerical upper bound for extended Goldbach (Θ normalisation, C* ≤ 7.8209, conjectured 2): https://arxiv.science/abs/1801.01813
- Linnik–Goldbach update (Lichtman C* = 6.7814 for Goldbach representations, arXiv:2309.08522 Thm 1.2; classical C* = 8): https://arxiv.org/pdf/2605.17825v2
- Explicit Chen's theorem and the linear sieve (Chen weights, switching, 0.67Θ): https://arxiv.org/pdf/2203.07871
- Effective BV for sifting problems (Selberg 8 vs BV 4 constants, twin/Goldbach): https://ar5iv.labs.arxiv.org/html/2510.10853
- Lichtman, A modification of the linear sieve, and the count of twin primes, Algebra & Number Theory 19 (2025), π₂ ≤ 3.29956× prediction (peer-reviewed record; 3.2290 in 2023 preprint, 3.203 claimed Pascadi preprint).
