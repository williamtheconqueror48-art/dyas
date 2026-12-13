# BL1 Liouville decomposition — investigation for DYAS separation

DYAS research note, 13 December 2026. Internal. **Goldbach is not proved
here; no BL1 input is proved here.** Labels: PROVED / CONDITIONAL /
HEURISTIC / MODEL / OPEN / FALSE / VERIFIED-TO-BOUND.
Context: `rough-complement.md` (identity, heuristic, provable [0, 2.641]),
`separation-lower-upper.md` (Lines 1+2, parity ceiling),
`separation-alpha-conditional.md` (Lines 3+5, α and conditional constants),
`alternatives.md` §4 + `routes/01-sieve-parity.md` §3 (BL1 as originally
stated, ordered form), same directory.

**Headline verdict.** BL1 splits into two inputs of different species.
(i) `R(N) ≥ c·𝔖(N)N/log²N` is sieve-shaped but level-blocked: at
roughness `α = 1/3` the linear-sieve parameter is `s = 1.5`, `f(s) = 0`,
so the provable constant today is exactly `c = 0` [PROVED]; any `c > 0`
is OPEN, needs distribution level `θ > 2/3` for Type-I data or a
Type-II/Harman input nobody has published for the balanced slice.
Weak (i) is *not* parity-breaking (the parity twist has
`R = 0.915W`, so `R ≥ 0.1W` is twist-compatible); (i) near the
heuristic `1.118W` would be. (ii) `𝔏(N) ≤ (1−η)R(N)` is parity-shaped:
any `η > 0` is parity-breaking, OPEN pointwise, and — this is the
sharpest statement available — **the pair (i)+(ii) is equivalent, up to
constants, to quantitative Goldbach `G(N) ≥ c_G·W(N)` uniformly**
[PROVED equivalence, using the proved sieve upper bound `R ≤ 4C₂W` for
the reverse direction, §4]. BL1 is therefore not a stepping stone
below Goldbach in strength; it is Goldbach at the right order of
magnitude, factored into a level-blocked factor and a parity-blocked
factor. Heuristically both hold with wide margins: `R/W → 1.118`,
`𝔏/W → −0.203`, `𝔏/R → −0.181`, so `η` could heuristically be as
large as `1.181` [HEURISTIC]; computation to `10⁷` (all even `N`) and
sampled to `10⁸` sits on the favourable side of every limit
[VERIFIED-TO-BOUND, §5]. The finite identity `2G = R − 𝔏` is now
kernel-checked in Lean at `α = 1/3` [PROVED, §6].

---

## 0. Notation clash, resolved precisely

Three documents use `L` for two different objects. This note fixes:

- `N` even, `z = ⌊N^{1/3}⌋`, `m` is `z`-rough iff no prime `ℓ ≤ z`
  divides `m`.
- **`R(N) = #{p ≤ N/2 prime : N−p z-rough}`** — the rough-complement
  count. This is `L(N)` in `rough-complement.md` (renamed `R` here);
  it is `R(N)` in `alternatives.md`/`routes/01` up to the
  ordered/unordered distinction below.
- **`𝔏(N) = Σ_{p ≤ N/2 prime, N−p z-rough} λ(N−p)`** — the
  Liouville-weighted sum over rough complements, `λ(m) = (−1)^{Ω(m)}`.
  This is `L(N)` in `alternatives.md` §4 / `routes/01` §3 (renamed `𝔏`
  here to end the clash). Sign: `λ = −1` on prime complements,
  `λ = +1` on semiprime complements, and at `α = 1/3` those are the
  only cases (`Ω(N−p) ≤ 2` since three prime factors each `> z` would
  multiply past `N`) [PROVED, `rough-complement.md` §A].
- `G(N) = #{p ≤ N/2 prime : N−p prime}` — unordered Goldbach count
  (`C₁^rough(N)` in the tasking; prime complements are automatically
  rough, so "rough" is redundant for `G`).
- `S(N) = #{p ≤ N/2 prime : N−p = rs, z < r ≤ s primes}` — balanced
  semiprime contamination.
- `W(N) = N/(log N)² · ∏_{odd ℓ|N} (ℓ−1)/(ℓ−2)`,
  `C₂ = 0.6601618…`, `Θ = C₂W`,
  `𝔖(N) = 2C₂∏_{odd ℓ|N}(ℓ−1)/(ℓ−2)` (Hardy–Littlewood singular
  series), so **`𝔖(N)N/log²N = 2C₂W(N) = 1.32032…·W(N)`** [PROVED
  arithmetic]. Every constant below is in `W`-units unless marked
  "𝔖-units" (i.e. divided by `𝔖(N)N/log²N = 2C₂W`).

**Ordered vs unordered.** BL1 as stated in `alternatives.md` §4 and
`routes/01` §3 counts ordered `p < N`: `R_ord`, `𝔏_ord`,
`C₁^rough,ord = (R_ord − 𝔏_ord)/2`. This note (per tasking) uses
unordered `p ≤ N/2`. The two differ at finite `N` (ordered includes
`p > N/2` with rough semiprime complement `N−p < N/2`, which has no
unordered counterpart), but heuristically every ordered constant is
exactly twice the unordered one and the ratio `𝔏/R` is the same
[HEURISTIC]: `R_ord/W → 2.236`, `𝔏_ord/W → −0.405`,
`𝔏_ord/R_ord → −0.181`. Finite-`N` asymmetry is large and slow to
decay: at `N = 10⁸`, unordered `𝔏/R = −0.210` vs ordered `−0.262`
(computed §5); `routes/01`'s `L/R ≈ −0.299` at `N = 10⁶` is the
ordered ratio, not comparable to the unordered `−0.224` at the same
`N` without this conversion. In 𝔖-units the heuristic `c` in (i) is
`(1+ln2)/2 = 0.847` unordered vs `1+ln2 = 1.693` ordered — quoting a
`c` without the convention is meaningless. `η` is convention-free.

## 1. Identity and heuristic constants

**Identity [PROVED, elementary + Lean §6].** At `α = 1/3`:

```
R = G + S,        𝔏 = S − G,        G = (R − 𝔏)/2,   S = (R + 𝔏)/2.
```

**Heuristic constants [HEURISTIC, Hardy–Littlewood; derivation in
`rough-complement.md`].** Singular series for `p + rs = N` equals
Goldbach's; `S` picks up `∫_{1/3}^{1/2} du/(u(1−u)) = ln 2`:

| quantity | `W`-units | 𝔖-units | value |
|---|---|---|---|
| `R/W → C₂(1+ln2)` | 1.1178 | `(1+ln2)/2` | 0.8466 |
| `G/W → C₂` | 0.6602 | `1/2` | 0.5000 |
| `S/W → C₂ln2` | 0.4576 | `(ln2)/2` | 0.3466 |
| `𝔏/W → C₂(ln2−1)` | **−0.2026** | `(ln2−1)/2` | −0.1534 |
| `𝔏/R → (ln2−1)/(1+ln2)` | **−0.1812** | — | — |
| `G/R → 1/(1+ln2)` | 0.5906 | — | — |
| `S/R → ln2/(1+ln2)` | 0.4094 | — | — |

Note `𝔏` has a **negative main term**, `−0.203W ≈ −0.181R`: naive
cancellation `𝔏 = o(R)` is FALSE heuristically (contrast the Chen set,
where the Liouville sum has a *positive* main term,
`L_W/W ≈ +0.13…+0.17`, `routes/01` §5 — the sign of the main term
depends entirely on which set the sum runs over). BL1 (ii) asks only
for the one-sided bound `𝔏 ≤ (1−η)R`; against the heuristic
`𝔏/R = −0.181` the slack is `1.181 − η` in ratio units, i.e. (ii)
would survive even a sign flip of `𝔏` almost all the way to `+R`.
That slack is real but buys nothing provable: §4 shows any `η > 0`
is already parity-breaking. Maximal heuristic `η` is
`1 − 𝔏/R → 2/(1+ln2) = 1.1812` — `η` may exceed 1; `η = 1` is the
statement `𝔏 ≤ 0`, i.e. `S ≤ G`, i.e. `G ≥ R/2`, heuristically true
with margin `0.181R`.

## 2. BL1, stated as a named lemma with constants

> **BL1 (Liouville form, unordered).** There exist `c > 0`, `η > 0`
> and `N₀` such that for every even `N ≥ N₀`, with `R, 𝔏` as in §0:
> **(i)** `R(N) ≥ c·𝔖(N)N/log²N`  [= `2cC₂·W(N) = 1.3203c·W(N)`];
> **(ii)** `𝔏(N) ≤ (1−η)·R(N)`.
> Then `G(N) = (R−𝔏)/2 ≥ ηR/2 ≥ ηcC₂·W(N) > 0` [PROVED implication]:
> Goldbach at the right order of magnitude, uniformly.

Measured/heuristic constants: heuristic `c_max = 0.847` (𝔖-units),
`η_max = 1.181`; finite-`N` observed minima are on the favourable
side (`R/W ≥ 1.213` on `[10⁶,10⁷]`, i.e. observed `c ≥ 0.919`;
`𝔏/R ≤ −0.187` there, i.e. observed `η` up to `1.187` — above the
heuristic ceiling, a finite-`log N` correction that must decay, §5).
Status: **(i) OPEN, (ii) OPEN, pair EQUIVALENT to quantitative
Goldbach (§4)**. Neither input is implied by Chen, BV, dispersion,
GRH, or EH (§3–§4).

## 3. Input (i): the rough-complement lower bound

### 3.1 Provable constant today is `c = 0` [PROVED]

Sieve `𝒜 = {N−p : p ≤ N/2 prime}`, dimension 1, `XV(z)/W → 3e^{−γ}C₂
= 1.1120`, level `D = N^θ`, parameter `s = θ/α = 3θ`
(`separation-lower-upper.md` §1). Linear sieve: `f(s) = 0` for
`s ≤ 2`, `F(s) = 2e^γ/s` for `s ≤ 3`, sharp for Type-I data.
Bombieri–Vinogradov gives `θ = 1/2` uniformly in the residue `a = N`
(the quantifier this sequence needs), so `s = 1.5`, `f = 0`:

```
0 ≤ liminf R/W,     limsup R/W ≤ 4C₂ = 2.6406        [PROVED]
```

i.e. in BL1 form, provable `c = 0` exactly; the upper bound is what
§4's equivalence consumes. `f, F` sharpness means no argument using
only congruence densities at level `N^{1/2}` can give `c > 0` — a
method-class ceiling, not an impossibility proof for (i) itself:
`R` is parity-mixed (`Ω = 1, 2`), so (i) is level-blocked, not
parity-blocked, in principle.

### 3.2 What level would give `c > 0`, and what exists

`f(3θ) > 0 ⟺ θ > 2/3` [PROVED arithmetic]. For `θ ∈ (2/3, 1]`:
`R/W ≥ 2C₂·ln(3θ−1)/θ`, i.e. `c ≥ ln(3θ−1)/θ` in 𝔖-units:

| `θ` | `s = 3θ` | lower `R/W` | `c` (𝔖-units) | status |
|---|---|---|---|---|
| 1/2 (BV) | 1.50 | **0** | **0** | PROVED, applicable |
| 5/8 (Pascadi, max anywhere) | 1.875 | 0 | 0 | fixed-`a`, triply-well-factorable: not applicable as stated; `f = 0` anyway |
| 2/3 | 2.00 | 0 | 0 | threshold; OPEN whether any method reaches it |
| 0.75 | 2.25 | 0.393 | 0.298 | CONDITIONAL on level |
| 0.90 | 2.70 | 0.778 | 0.590 | CONDITIONAL |
| 1 (EH) | 3.00 | 0.915 | `ln2 = 0.693` | CONDITIONAL (EH OPEN) |

Dispersion levels (`4/7` BFI, `3/5` Maynard, `66/107` Lichtman,
`5/8` Pascadi) are all `< 2/3` and, except BV, are stated for fixed
residue or weight classes the lower linear sieve at `a = N` does not
supply (`separation-lower-upper.md` §2.1) — doubly inapplicable.
GRH alone gives `θ = 1/2`, identical constants to BV [PROVED status].
Smooth-moduli levels and Maynard–Tao weights do not apply to this
sequence at fixed `N` [FALSE applicability, ibid. §2.4]. Even EH
gives only `c = ln2 < 0.847 = c_heur`, and `0.915W = 2C₂ln2` is
exactly the parity-twist value `2S^heur`: **Type-I data at any
`θ ≤ 1` caps a lower bound for `R` at `0.915W`** [PROVED ceiling,
ibid. §3]. So weak (i) (`R ≥ 0.1W`, say) is not parity-breaking and
could in principle come from Type-II/Harman input; (i) with
`R/W > 0.915` (i.e. `c > ln2`) is parity-breaking by itself. No
Harman-sieve or other lower bound `R ≫ W` at roughness `1/3` is in
the literature [OPEN; literature-status statement].

### 3.3 Chen does not give (i); smaller `α` and weights change the identity

Chen's theorem lower-bounds a *weighted, small-roughness* count:
sifting limit `z₀ = N^{1/10}`–`N^{1/8}` (`s = 5` or `4`, `f > 0`),
weight `1 − ½#{medium prime factors}` minus half the switched
`Ω = 3` term, output `D_{1,2}(N) ≥ 0.67Θ` unordered (`0.899Θ`, Wu)
[PROVED, classical]. `D_{1,2}` is dominated by semiprime complements
with a *small* factor (`≍ W log log N` of them); the balanced slice
counted by `R` (both factors `> N^{1/3}`) is not isolated, and
balanced Chen representations with a positive lower bound are OPEN.
"`D_{1,2} ≫ W` implies (i)" is FALSE.

Retreating in `α` trades the identity for provability
(`separation-alpha-conditional.md` §§1–3):

- `α ∈ [1/4, 1/3]`: identity `R_α = G + S₂,α + S₃,α`,
  `𝔏_α = −G + S₂,α − S₃,α` (`λ` signs `−, +, −`), so
  `(R_α − 𝔏_α)/2 = G + S₃,α ≠ G`: the Liouville bound alone no
  longer isolates `G`; an upper bound on `S₃,α` is also needed.
  Provable lower bound is still exactly `0` (`s = 1/(2α) ≤ 2`) and
  plain upper still `2.6406W` at every such `α` [PROVED]. Heuristic
  `𝔏_α/R_α` deteriorates from `−0.181` (`α = 1/3`) to `−0.022`
  (`α = 1/4`, where `S₃/W = 0.097`, `𝔏/W = −0.032`): the parity
  imbalance nearly vanishes at `α = 1/4` because `S₂` growth cancels
  `G`. `α = 1/3` is the best point in the interval on every axis
  [HEURISTIC constants; PROVED bounds; MODEL gap].
- `α < 1/4`: `f > 0`, positive lower bound provable (e.g.
  `α = 1/6`: `R_α ≥ 1.830W`; `α = 0.24`: `≥ 0.211W` [PROVED plain
  sieve]), but `Ω ≤ ⌈1/α⌉−1 ≥ 4` and
  `(R_α − 𝔏_α)/2 = G + S₃ + S₅ + …`: odd-`Ω` composite contamination
  enters, heuristic contamination grows like `C₂e^{−γ}/α`, and the
  optimistic parity-model gap never beats `−1.297W` [MODEL].
- `α > 1/3`: `S` shrinks, `𝔏/R` improves (`α = 0.4`: `−0.423`;
  `α = 0.45`: `−0.666` [HEURISTIC]), but `s < 1.5`, lower bound
  still `0`, and as `α → 1/2`, `R → G`: (i) becomes Goldbach itself.
- Weights: an ideal `Ω`-weight with `w(1) = 1`, `w(≥2) = 0` *is*
  primality (circular); Chen's medium-factor weight is
  sieve-accessible but balanced semiprimes (`r > N^{1/3}`) escape the
  penalty entirely, and optimising base roughness `β` and penalty
  `c` in the optimistic model gives optimum `c = 0, α = 1/3` — the
  weight never pays for separation [MODEL,
  `separation-alpha-conditional.md` §3.3]. The Liouville weight
  itself is the parity weight: `Σ(1−λ)/2` over rough complements is
  `G` exactly, so "lower-bound the `λ`-weighted count" is (ii)
  renamed [CIRCULAR if assumed].

**Verdict on (i): OPEN.** Provable `c = 0`; `c > 0` needs `θ > 2/3`
(Type-I) or unpublished Type-II input for the balanced slice; Chen,
smaller `α`, and weights each prove a neighbouring statement whose
identity no longer feeds BL1. (i) is implied by quantitative
Goldbach (`R ≥ G`) and does not imply it (§4): strictly weaker than
Goldbach, still beyond every current method at `α = 1/3`.

## 4. Input (ii): equivalence strength, proved

**Pointwise algebra [PROVED].** For `R(N) > 0`, from `G = (R−𝔏)/2`:

```
𝔏 ≤ (1−η)R   ⟺   G ≥ ηR/2   ⟺   G/R ≥ η/2   ⟺   𝔏/R ≤ 1−η.
```

No analytic content; `η` is exactly twice the guaranteed prime
share of rough complements. Heuristic prime share `0.591` vs the
`η/2` any proof must guarantee.

**Proposition (BL1 ⟺ quantitative Goldbach) [PROVED, modulo the
proved sieve upper bound].** The following are equivalent up to
constants and `N₀`:

(a) BL1: `∃c, η > 0, N₀: ∀` even `N ≥ N₀`,
    `R ≥ c·𝔖N/log²N ∧ 𝔏 ≤ (1−η)R`.
(b) `∃c_G > 0, N₁: ∀` even `N ≥ N₁`, `G ≥ c_G·W`.

*Proof.* (a)⇒(b): `G ≥ ηR/2 ≥ ηcC₂W`, so `c_G = ηcC₂`.
(b)⇒(a): prime complements are rough, so `R ≥ G ≥ c_GW`, giving (i)
with `c = c_G/(2C₂)`. The BV linear sieve gives
`R ≤ (4C₂+o(1))W ≤ 3W` for `N` large [PROVED, §3.1], hence
`G/R ≥ c_G/3`, `𝔏/R = 1 − 2G/R ≤ 1 − 2c_G/3`, giving (ii) with
`η = min(1/2, 2c_G/3) > 0`. ∎

Three consequences, each labelled:

1. **BL1 is not weaker than Goldbach at the right order.** Any proof
   of (i)+(ii) proves `G ≫ W` uniformly; any proof of `G ≫ W`
   uniformly yields (i)+(ii) with explicit constants. The
   factorisation's value is diagnostic — it locates the difficulty
   in two named places — not logical. In particular (ii) cannot be
   proved "first, cheaply": with (i) granted at any `c > 0`, (ii) is
   equivalent to `G ≥ (ηcC₂)W` given the `R` upper bound, i.e. to
   quantitative Goldbach itself. [PROVED equivalence; both sides
   OPEN.]
2. **Each input alone is insufficient** [PROVED, sequence-level
   countermodels]: (ii) alone is compatible with `R = G = 0`
   (`𝔏 = 0 ≤ (1−η)·0`); (i) alone is compatible with `G = 0, S = R`,
   `𝔏 = R`. The pair is the lemma; neither half is.
3. **BL1 is strictly weaker than separation `A > B`**
   (`liminf R/W ≥ A > B ≥ limsup S/W`): separation implies BL1
   (`c = A/(2C₂)`, `𝔏/R = 2S/R − 1 ≤ 2B/A − 1`, so
   `η = 2(1 − B/A)`) [PROVED], but BL1 allows `S/W` to oscillate up
   to the sieve ceiling `2.641` while `R/W` sits at its floor, so
   BL1 does not imply `A > B`. Separation additionally controls `S`
   oscillation; BL1 does not need to. This is BL1's one genuine
   weakening relative to the separation programme — and it still
   lands exactly on quantitative Goldbach.

**Why (ii) is parity-breaking at any strength [PROVED method-class
ceiling].** The parity twist of `𝒜` (even-`Ω` complements, doubled
weights) has identical Type-I densities, `G_twist = 0`,
`𝔏_twist = R_twist ≈ 0.915W`, violating (ii) for every `η > 0`.
Hence no Type-I argument at any level `θ ≤ 1` (BV, dispersion, GRH,
EH, GEH sieve weights — Polymath8b ceiling) proves (ii)
(`separation-lower-upper.md` §3). (ii) is a one-sided pointwise
Liouville correlation against the complementary-prime weight —
Hardy–Littlewood–Chowla type; averaged/log-averaged Chowla–Elliott
results are PROVED but have the wrong quantifier (average over `N`
or shifts vs every even `N`). Assuming `λ` behaves randomly against
this specific weight to obtain (ii) is CIRCULAR (`routes/01` §3).
Minimal sufficient hypotheses quantified in
`separation-alpha-conditional.md` §5.3: EH plus an arbitrarily small
parity-breaking excess (`κ < 2`, or `A > 2C₂ln2`), and nothing purely
about distribution level suffices.

**Verdict on (ii): OPEN, EQUIVALENT-TO-OPEN in strength** — with
(i) granted it *is* quantitative Goldbach; alone it is the
parity-breaking core. Heuristic margin is wide (`𝔏/R → −0.181` vs
threshold `1−η`), and that width is precisely what parity withholds:
the twist sits at `𝔏/R = +1`, on the wrong side of every threshold
`1−η < 1`.

## 5. Computation: `R, 𝔏, 𝔏/R, G/R` to `10⁷` (all `N`), sampled to `10⁸`

Method [VERIFIED-TO-BOUND]: all even `N ≤ 10⁷` from the FFT
convolutions of `rough_compute.py` (rerun 13 Dec 2026, arrays dumped;
206-point brute-force verification, 0 mismatches, max FFT rounding
deviation `1.2×10⁻¹⁰`; aggregates identical to `rough-data.json`).
Sampled to `10⁸` by direct counting over primes `p ≤ N/2` with a
sieve to `10⁸` (`liouville_compute.py`, seed 20261213, cross-checked
against the FFT values at `N = 10⁶, 10⁷` exactly); aggregates in
`separation-liouville-data.json`. `𝔏 = S − G`, `R = G + S` throughout.

**All even `N`, windows** (mean; worst = max `𝔏/R` in window):

| window | `R/W` mean [min] | `𝔏/W` mean [max] | `𝔏/R` mean [max] | `G/R` mean [min] | worst `N` |
|---|---|---|---|---|---|
| [10³,10⁴] | 1.292 [1.067] | −0.402 [−0.057] | −0.312 [−0.043] | 0.656 [0.521] | 4,472 |
| [10⁴,10⁵] | 1.285 [1.136] | −0.334 [−0.146] | −0.260 [−0.111] | 0.630 [0.556] | 23,678 |
| [10⁵,10⁶] | 1.264 [1.196] | −0.298 [−0.198] | −0.236 [−0.156] | 0.618 [0.578] | 144,128 |
| [10⁶,10⁷] | 1.246 [1.213] | −0.275 [−0.236] | −0.221 [−0.187] | 0.610 [0.594] | 1,018,856 |
| [9·10⁶,10⁷] | 1.243 [1.227] | −0.269 [−0.249] | −0.216 [−0.200] | 0.608 [0.600] | 9,354,766 |
| heuristic limit | 1.118 | −0.203 | −0.181 | 0.591 | — |

Worst cases over thresholds: max `𝔏/R` for `N ≥ 10⁶` is `−0.1872`
at `N = 1,018,856` (`R = 7151, G = 4245, S = 2906, 𝔏 = −1339`);
for `N ≥ 10⁵`, `−0.1563` at `N = 144,128`; `𝔏 ≥ 0` occurs only for
10 even `N`, all `< 1000` (max `𝔏/R = +0.200` at `N = 68`). Every
window sits strictly on the favourable side of the heuristic limit
for both BL1 inputs, approaching it from that side: finite-`log N`
corrections inflate `G/W` proportionally more than `S/W`
(`rough-complement.md` §C), so `𝔏/R` is more negative than `−0.181`
and `R/W` above `1.118`, both decaying like `1/log N`. Observed
`η_max = 1.187` on `N ≥ 10⁶` exceeds the heuristic ceiling `1.181`
for exactly this reason and must not be extrapolated.

**Sampled to `10⁸`** (random even `N`; structured families near
`10⁸` agree to three decimals, including `N = 2·prime`, the extremal
`W`-factor-1 class):

| sample | `n` | `R/W` mean [min,max] | `𝔏/W` mean [max] | `𝔏/R` mean [max] | `G/R` mean [min] |
|---|---|---|---|---|---|
| random [10⁷,2·10⁷] | 1000 | 1.241 [1.229,1.253] | −0.265 [−0.252] | −0.214 [−0.202] | 0.607 [0.601] |
| random [5·10⁷,6·10⁷] | 1000 | 1.233 [1.227,1.238] | −0.257 [−0.250] | −0.209 [−0.203] | 0.604 [0.601] |
| random [9·10⁷,10⁸] | 2000 | 1.229 [1.222,1.232] | −0.256 [−0.250] | −0.208 [−0.203] | 0.604 [0.602] |
| `N=2·prime` (9·10⁷,10⁸] | 500 | 1.229 [1.224,1.233] | −0.255 [−0.251] | −0.208 [−0.204] | 0.604 [0.602] |
| `3|N` [9·10⁷,10⁸] | 500 | 1.228 [1.222,1.232] | −0.256 [−0.250] | −0.208 [−0.204] | 0.604 [0.602] |

Spot: `N = 10⁸`: `R = 481646, G = 291400, S = 190246,
𝔏 = −101154`, `R/W = 1.226`, `𝔏/R = −0.210`, `G/R = 0.605`.
Ordered check at `N = 10⁸`: `R_ord = 923858, 𝔏_ord = −241742,
𝔏_ord/R_ord = −0.262` (heuristic ratio same `−0.181`, constants
double; finite asymmetry as flagged in §0). No sampled or exhaustive
point comes near violating either BL1 input at any `c ≤ 0.9`,
`η ≤ 1.18`; equally, this is evidence for the heuristic only —
VERIFIED-TO-BOUND, proof of nothing asymptotic. A drift of max
`𝔏/R` toward `+1` would kill (ii) as a route; the observed drift is
toward `−0.181` from below, as predicted.

## 6. Lean formalisation [PROVED, kernel-checked]

Extended `research/lean/AlphaIdentity.lean` (core Lean 4.36, no
Mathlib; the `α = 1/4` weighted machinery already there, rather than
a standalone duplicate file). New section "Liouville identity at
`α = 1/3`": `lt_half_of_cube_le`, `roughTripleCount_eq_zero_of_cube`
(triple case empty under `N < (z+1)³`),
`weighted_rough_sum_decomp_cube` (two-term weighted decomposition),
`rough_eq_goldbach_add_semiprime_cube` (`R = G + S₂`),
`liouvilleRoughSum` (definition: alternating-weight sum over rough
complements, `−1` prime / `+1` semiprime),
`liouville_rough_sum_cube` (`𝔏 = S₂ − G`),
**`two_mul_goldbach_eq_rough_sub_liouville` (`2G = R − 𝔏`)**, and
`goldbach_pos_of_liouville_le` (finite BL1 implication: `𝔏 ≤ (1−η)R`,
`η > 0`, `R > 0` ⇒ `ηR ≤ 2G`, in particular `G > 0`, at a single
`N`). Build exit 0 (12 s), no `sorry`/`admit`/`native_decide`; axiom
audit on all five new headline theorems: only
`[propext, Classical.choice, Quot.sound]`. `#eval` sanity:
`N = 100, z = 4: (R, G, S₂, 𝔏) = (8, 6, 2, −4)`, `2G = 12 = R − 𝔏`;
`N = 1000, z = 10: (41, 28, 13, −15)`. What is formalised is the
finite identity and implication only; BL1 inputs (i)/(ii) as uniform
analytic statements are not formalised as theorems (they are OPEN);
no averaged-separation statement is proved (the pre-existing
`AveragedSeparationStatement` remains STATEMENT-ONLY).

## 7. Verdict ledger

| Claim | Label |
|---|---|
| Identity `R = G+S`, `𝔏 = S−G`, `2G = R−𝔏` at `α = 1/3`, unordered | PROVED (elementary + Lean kernel-checked) |
| `𝔖(N)N/log²N = 2C₂W`; heuristic `c_max = 0.847` 𝔖-units unordered, `1.693` ordered | PROVED arithmetic; HEURISTIC limit |
| Heuristic `R/W → 1.118`, `𝔏/W → −0.203`, `𝔏/R → −0.181`, `η_max → 1.181` | HEURISTIC |
| `𝔏 = o(R)` (naive cancellation on rough set) | FALSE heuristically (main term `−0.181R`) |
| (i) provable constant today | `c = 0` PROVED (`s = 1.5`, `f = 0`, BV); `c > 0` OPEN |
| (i) via dispersion `θ ≤ 5/8`, GRH, smooth moduli, Maynard–Tao | FALSE applicability / `f = 0` regardless |
| (i) under EH: `c = ln2`, `R ≥ 0.915W` = parity-twist ceiling | CONDITIONAL; ceiling PROVED for Type-I |
| Chen `D_{1,2} ≫ W` implies (i) | FALSE (balanced slice not isolated) |
| Smaller `α` / Chen weights prove BL1-shaped statement | FALSE (identity acquires `S₃`/odd-`Ω` terms; MODEL optimum `α = 1/3, c = 0`) |
| (ii) pointwise, any `η > 0` | OPEN; parity-breaking (twist violates it); Type-I proof FALSE at any `θ ≤ 1` |
| (ii) ⟺ `G/R ≥ η/2` pointwise (`R > 0`) | PROVED algebra |
| BL1 pair (i)+(ii) ⟺ quantitative Goldbach `G ≥ c_GW` uniform | PROVED equivalence (uses proved `R ≤ 4C₂W`); both sides OPEN |
| Either input alone implies Goldbach | FALSE (countermodels §4) |
| Separation `A > B` ⟹ BL1; BL1 ⟹ separation | PROVED; FALSE resp. (BL1 strictly weaker than separation) |
| Averaged Chowla/Elliott implies (ii) | FALSE (wrong quantifier) |
| Numerics: all `N ≤ 10⁷`, sampled `≤ 10⁸`, worst `𝔏/R = −0.187` (`N ≥ 10⁶`) | VERIFIED-TO-BOUND |
| Lean `2G = R − 𝔏` + finite implication, clean axioms | PROVED |

**Bottom line for DYAS.** BL1 is the right factorisation and the
wrong hope of a shortcut: it decomposes quantitative Goldbach into
a level-blocked rough-count lower bound (provable constant exactly
0, threshold `θ > 2/3`, EH ceiling `c = ln2` at the parity twist)
and a parity-blocked one-sided Liouville bound (any `η > 0` breaks
parity; heuristic `η` up to `1.181`), and the pair is *equivalent*
to `G ≫ W` uniformly. Progress on BL1 means progress on one of
those two walls by non-Type-I means — Type-II structure in
`{N−p}` at fixed `N`, or a pointwise Liouville correlation — which
is the same wall every route in `alternatives.md` reaches, now with
the constants on both sides measured: provable `(c, η) = (0, 0)`,
heuristic `(0.847, 1.181)`, observed at `10⁷`–`10⁸` beyond the
heuristic point on the favourable side.

## Sources

- Internal: `rough-complement.md`, `separation-lower-upper.md`,
  `separation-alpha-conditional.md`, `alternatives.md` §4,
  `routes/01-sieve-parity.md` §§3,5 (same directory) — identity,
  levels table, parity ceiling, α/weight model, BL1 origin, Chen-set
  Liouville main term. Computation: `rough_compute.py`,
  `liouville_compute.py`, `separation-liouville-data.json`.
  Lean: `lean/AlphaIdentity.lean` (Liouville section),
  `lean/RoughComplement.lean`.
- Linear sieve `f, F`, BV/EH levels, parity problem, Polymath8b
  ceiling, Chen constants: sources as cited in
  `separation-lower-upper.md` and `routes/01-sieve-parity.md`
  (Tao parity-problem post; Polymath8b arXiv:1407.4897; Chen/Wu
  constants arXiv:2203.07871; Maynard ICM survey; Pascadi
  arXiv:2505.00653).
- Hardy–Littlewood–Chowla / log-averaged Chowla status:
  https://arxiv.org/html/2111.08912v3 ;
  https://arxiv.org/abs/1509.05422 (via `routes/01`).
