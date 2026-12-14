# DYAS Directive 15 — Spectral reciprocity

**Verdict: OPEN.** No new unconditional estimate narrows the factor-14.04
gap, and no sign is proved. MIN, BIL-MAIN, MISS-SPEC, separation and
Goldbach remain unproved.

Fragments: A chain (`directive15-A-chain.md`), B literature
(`directive15-B-literature.md`), C adversarial/Lean
(`directive15-C-adversarial-lean.md`).

## 1. Exact target

With $\mathscr L(N)=S(N)-G(N)$, $W(N)$ the DYAS scale, and smoothed
correlation $\mathcal C_\phi(N)=\sum_{n+m=N}\Lambda(n)b_N(m)\phi(n/N)$
with heuristic main $(\ln2-1)\mathfrak S(N)N/\log N$, the exact target
(objective-spectral.md:296-301) is

> **(MISS-SPEC)** $E_{\rm spec}(N)$ (all spectrum, all Heath–Brown
> pieces, $\mu$-truncations retained, no absolute values inside
> $\mathcal A_j$) satisfies
> $\limsup E_{\rm spec}(N)/(2W\log N)\le 0.2025725-c$ uniformly in
> even $N$. [OPEN; EQUIVALENT at known strength to the minor-arc
> bound / BL1(ii).]

Provable bound remains $\limsup E/W\le2.8432$; $14.04=2.8432/0.2025725$
is trivial-bound-to-needed distance, **not spectral closeness**.
Piece scalings overshoot by $N^{1/6}$–$N^{1/2}$. Source inconsistencies
flagged, not merged: obstruction-note $O(N)/o(N)$ normalisation is
$\Lambda\Lambda$ transplanted to $\Lambda b_N$, too weak by $\log N$;
piece index repaired to $r$ vs spectral form $f$.

## 2. Chain audit

Heath–Brown → $\delta$-symbol ($Q=N^{1/2}$) → Voronoi (dual
$u\ll D$, $v\ll d$) → Kloosterman $S(-N,w;c)$ → Kuznetsov (window
$T_r\le N^{r/(2k)}$) → Motohashi-shaped assembly. Each step labelled
EXACT / SCHEMATIC / HEURISTIC in fragment A; polar assembly,
$\mathcal B_f$ sieve factor and $L(1/2)$ exponent $a\in\{1,2\}$ are
OPEN/not claimed. $\mathcal A_{f,r}$ is a truncated inverse $L$-value:
truncated Möbius is not Hecke, not sign-definite, has no functional
equation or pointwise control; positivity of $L(1/2)^2$ is destroyed.
13-point sign-loss ledger in fragment A §7.1.

Spectrum independence (objective-spectral.md:509-534;
liouville-limit-obstruction-spectral.md:687-704) makes the
reformulation genuinely non-circular; the estimate is
equivalent-strength. Lean proves MISS-SPEC $\iff$ MIN modulo main term
both directions. Non-circular reformulation, not a weaker problem.

## 3. Core sub-problem 1 — mollifier/family ratio

$\mu$-truncation length $M_r=T_r^2=N^{r/k}$ equals spectral family
size: ratio $1$. BHKM Theorem 4 allows Dirichlet-polynomial length
$q^{1/4}$ against family $q$: ratio $1/4$, squarefree support,
absolute bound. Shortening $\mathcal A$ to family$^{1/4}$ breaks the
Heath–Brown identity; tail is main-term scale.

Deshouillers–Iwaniec spectral large sieve
$\ll M^\varepsilon(T^2+M)\|a\|^2$ (Jutila local $K\Delta+M$) sits at
exact balance $M=T^2$: RMS $O((\log N)^{O(1)})$, $\mu$-signs
discarded, zero power saving. $L^2$ mass is sign-flip invariant while
the signed sum flips (Lean counterexample). Decoupling attempts all
cancel: $Q$ cancels in $\sqrt{Nw}/c$ giving $T_r\asymp\sqrt D$ for any
$Q=N^\theta$; worst piece $r=k$ always $D\le N$, $T\le N^{1/2}$;
window narrowing re-enters as dual length; $\phi$ unsmoothing loses
$\log N$. One-coefficient slack is not a literature input:
$\sum_{|t_j|\le T}|\lambda_j(N)|^2/L(1,\mathrm{Ad})\ll T^2+N$ only,
trace-lemma error $O(p^{1+\varepsilon})$; optimistic Cauchy scaling
unproved.

## 4. Core sub-problem 2 — joint alternating sum

Pieces must cancel jointly:
$\sum_r(-1)^{r-1}\binom{k}{r}E_r\le(1-\delta)|\text{main}|$
one-sided, uniform, signs retained. Separate piecewise bounds are
fatal: pieces $r/k>1/2$ overshoot, worst piece $r=k$ overshoots
$N^{1/2}\log N$ in scaling for **every** $k$ (Lean
`worst_piece_always_overshoots`), with bounded divisor cofactor and
no long automorphic variable. Grouping $\mu$-blocks creates no
Voronoi-able coefficient; no modulus average exists at fixed shift
$N$. No literature theorem bounds the joint alternating sum below
sum-of-pieces here — that cancellation **is** the parity content.
Contrast priced: Deshouillers–Iwaniec shifted divisor
$\sum\tau(n)\tau(n+h)=$ main $+O(X^{2/3+\varepsilon})$ would pass
easily; unavailable because $\zeta(2s)/\zeta(s)$ and $-\zeta'/\zeta$
are not GL(2) $L$-functions.

## 5. Core sub-problem 3 — no Motohashi identity for $\lambda$

Motohashi/BHKM reciprocity and Blomer–Khan twisted fourth moment are
exact automorphic-moment identities for $\tau$-type coefficients.
$\lambda$ has Dirichlet series $\zeta(2s)/\zeta(s)$, not GL(2); no
identity transplants. Formal analogue is a **negative moment** with
truncated-$\mu$ $\mathcal A_f$ at mollifier length = family size,
sign-indefinite (Lean `inverse_product_no_sign`). Negative-moment
literature is conditional (Chowla/GRH), lower-bound, or GL(1) only.
Reciprocity has no smaller family to trade to: twist $=N$, family
$T_r^2\le N$. Honest $\lambda$-weighted negative-moment reciprocity
with $\lambda_f(N)$ plus short Dirichlet polynomial is OPEN; naming
it does not advance it.

## 6. Literature exponents vs needed saving

Needed: $N^{-1/6}$ at piece $r=2$, $N^{-1/2}$ at $r=k$, then
one-sided constant $<0.2025725$.

- Weyl/cubic moments save $C^{-1/12}\le N^{-1/12}$ on one factor
  ($L(1/2,f)\ll|t_f|^{1/3}$; $1/6$ is conductor exponent,
  Petrow–Young cube-free). Even Lindelöf $N^{-1/4}$ leaves $N^{1/4}$
  overshoot. Saving gap $N^{5/12}$ (Lean `saving_gaps`).
- Bilinear Kloosterman (DFI, not DI): $1/48$ DFI, $1/20$
  Bettin–Chandee refereed; $1/16$ Dong–Robles–Zeindler and $1/12$
  Pascadi are 2026 preprints, still $<1/6$; Pascadi hypothesis
  $|a|\ll X^{4/3}$ fails at $r=2$ ($a=N>X^{4/3}$, $X\le N^{2/3}$);
  sum shape mismatched. Gaps $N^{7/60}$ at $r=2$, $N^{9/20}$ at $r=k$.
- Kim–Sarnak $\vartheta=7/64$ unchanged, not bottleneck.
- BHKM Cor. 3 level $q^{1/5+\theta/15}\ll q^{0.2073}$; Blomer–Khan
  optimal $\ell\le q^{1/2}$, level $\approx q^{0.217}$ — automorphic
  moments, true on countermodel.
- Post-2024 audit: Pascadi exceptional large sieve (wrong
  spectrum/hypotheses), Hu–Petrow–Young square-full Weyl (exponent
  unchanged), reciprocity widenings, GL(2)×GL(2)/GL(3)×GL(2)
  subconvexity preprints — none narrows the gap. Only bilinear
  $1/20\to1/12$ (preprint) moved, below smallest needed saving.
  Provable $\limsup E/W\le2.8432$ unchanged.

Subconvexity's track record is real but misaligned here: it finds
savings in family-averaged absolute moments; DYAS needs one-sided
signed cancellation at fixed $N$ with mollifier as long as family.

## 7. Gate, adversarial, quantifiers

Gate applied to every idea: name the input false in countermodel
$G'=0$, $S'=+0.9152W$ (parity-duality audit), or it is Type-I in
disguise. Every proved spectral input — Kuznetsov identity, large
sieve, Weyl law, Kim–Sarnak, moments, subconvexity, reciprocity,
bilinear Kloosterman, GRH/EH — is true there / for adversarial
coefficients. Only MISS-SPEC itself is false there, equivalently
BIL-MAIN / one-sided minor-arc / joint HB cancellation.

Adversarial coefficient table (fragment C): sign flips, $\mu\to|\mu|$
exact difference in Lean, truncation dropped/shortened/lengthened,
twist-aligned, $\lambda$-for-$\mu$, prime-only — each breaks or
trivialises a proposed escape. Quantifier mismatch formalised with
finite counterexamples: family average / RMS / per-form bounds do
not imply fixed-$N$ uniform; amplifier net loss $\sqrt L$; no
chosen prime, no known-large Hecke eigenvalue singling out $N$.
Constants: allowance one-sided $E/W\le0.2025725-c$, twist error
$+1.1178$, provable $2.8432$; $o(N/\log N)$ not $o(N)$; $\log$
losses fatal. 14 proposed escapes tested, none passes
twist/circularity/uniformity. Dead routes not revived: amplifier,
shift-averaging, GRH/EH $\theta$-only, $L^2$-positivity, parameter
tuning, Gaussian angular, spectral graph, Fourier kernel alone.

## 8. Lean

New module `Directive15.lean`, 30 theorems, wired into
`DyasResearch.lean`; full `lake build` clean, 56 jobs, Lean 4.36
core, no Mathlib; `#print axioms` standard only
(propext/Classical.choice/Quot.sound subsets, `twist_test`
axiom-free); no sorry/admit/native_decide/axiom. **MISS-SPEC /
Motohashi analytic estimate not formalised** — hypothesis definition
only (`MissSpec15` aliasing `SpectralEstimate`), exact conditional
algebra only: equivalence to MIN both directions, ratio/balance/
overshoot/saving-gap arithmetic, sign-flip and quantifier
counterexamples. INDEX/README counts not updated (Directive 14
artefacts).

## 9. Strongest bet and next precise lemma

Strongest bet remains spectral $\lambda$ negative moment with short
mollifier — factor 14.04, not close. Precise open lemma (NEG-MOLL):
signed $\lambda_f(N)$-twisted negative moment with short
family$^{1/4}$ $\mu$-mollifier $\ll T^{2-\delta}$ one-sidedly,
**plus** tail replacement $\mathcal A_f\to\mathcal M_f$ costing
$o(N/\log N)$ uniformly in even $N$. Passes twist gate in principle
(false on countermodel); random-sign heuristic predicts $\approx T$;
but tail clause is currently equivalent-strength joint-HB
cancellation. That is the next lemma, stated honestly as open and
equivalent-strength, not a reduction.

**Final verdict: OPEN.** Spectral reciprocity is the only
non-circular reformulation and the strongest bet; today it produces
no bound beyond $|\mathscr L|\le2.6406W$ / $E/W\le2.8432$, no sign,
no narrowing of 14.04. MIN, separation, Goldbach unproved.
