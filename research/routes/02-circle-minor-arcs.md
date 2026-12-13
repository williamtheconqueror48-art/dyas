# Route 2 — Circle method / minor arcs for binary Goldbach

**Internal research note, DYAS, 13 December 2026. No proof claim, no public claim.**
Context: DYAS has verified binary Goldbach to $10^9$ (499,999,999 evens, 0 failures;
**VERIFIED-TO-BOUND**, not a proof; published frontier $4\times10^{18}$). The operator
route (`../operator-approach.md`) was found **CIRCULAR** at its norm bound. This note
asks the same question of the classical route: exactly what minor-arc statement would
suffice, what is proved, and where the wall is. Labels: **PROVED** (literature theorem
or elementary derivation here), **EQUIVALENT** (equivalent in strength to a known open
statement), **CIRCULAR** (assumes the conclusion in disguise), **FALSE** (false as
stated, or provably insufficient).

## 1. Setup and the precise sufficient statement

Let $e(t)=e^{2\pi i t}$, $\Lambda$ the von Mangoldt function,
$S_X(\alpha)=\sum_{n\le X}\Lambda(n)e(n\alpha)$, and for even $N\asymp X$

$$R(N)=\sum_{n+m=N}\Lambda(n)\Lambda(m)=\int_0^1 S_X(\alpha)^2 e(-N\alpha)\,d\alpha .$$

$R(N)>0$ for all large even $N$ implies Goldbach (proper prime powers contribute
$O(X^{1/2}\log^2 X)$). Split $[0,1)$ into major arcs $\mathfrak M$ (neighbourhoods of
$a/q$, $q\le P$, $(a,q)=1$) and minor arcs $\mathfrak m$. On $\mathfrak M$, primes in
arithmetic progressions give, for $P=(\log X)^B$ (Siegel–Walfisz, ineffective constant),

$$\int_{\mathfrak M} S_X(\alpha)^2 e(-N\alpha)\,d\alpha
= \mathfrak S(N)N + o(X),\qquad
\mathfrak S(N)=2C_2\!\!\prod_{\substack{p\mid N\\p>2}}\frac{p-1}{p-2}\ge 2C_2\approx1.3203,$$

uniformly for even $N\asymp X$. **[PROVED, classical.]** Everything therefore rests on

$$\mathcal E_{\mathfrak m}(N):=\int_{\mathfrak m} S_X(\alpha)^2 e(-N\alpha)\,d\alpha .$$

Three candidate sufficient statements, in decreasing strength:

- **(A) Asymptotic:** $\mathcal E_{\mathfrak m}(N)=o(X)$ uniformly in even $N\asymp X$.
  With the major-arc formula this is exactly the pointwise Hardy–Littlewood asymptotic
  $R(N)\sim\mathfrak S(N)N$. **[EQUIVALENT to known-open; strictly stronger than Goldbach.]**
- **(B) Positivity:** $\operatorname{Re}\mathcal E_{\mathfrak m}(N)\ge
  -(1-\delta)\mathfrak S(N)N$ for some fixed $\delta>0$, all large even $N$. Given the
  major-arc formula with $o(X)$ error, (B) is equivalent to $R(N)>0$ itself, i.e. to
  Goldbach for large $N$. **[EQUIVALENT; CIRCULAR if presented as progress.]** The
  identity is exact, so no weaker one-sided bound of this shape can suffice — the same
  "no free weakening" as in the operator route, §5.3 there.
- **(C) Size-only:** $|\mathcal E_{\mathfrak m}(N)|\le\int_{\mathfrak m}|S_X|^2=o(X)$,
  or any bound through $\sup_{\mathfrak m}|S_X|$ alone. **[FALSE / provably
  insufficient — §2.]** This is the crucial difference from the ternary problem.

## 2. Why size bounds cannot work pointwise: the missing spare factor

Parseval gives $\int_0^1|S_X|^2=\sum_{n\le X}\Lambda(n)^2\sim X\log X$. The major arcs
carry only $\asymp X\log P$ of this $L^2$ mass (the rationals $a/q$ contribute
$\approx X/\varphi(q)$ each, summed over $q\le P$), so

$$\int_{\mathfrak m}|S_X(\alpha)|^2\,d\alpha \;\asymp\; X\log(X/P)\;\gg\;X
\qquad\text{for any }P\le X^{1-\varepsilon}.$$

**[PROVED, elementary from Parseval + major-arc $L^2$ evaluation.]** Hence the triangle
inequality bound on $|\mathcal E_{\mathfrak m}(N)|$ exceeds the main term
$\mathfrak S(N)N\asymp X$ by a factor $\asymp\log X$, and *no improvement in
$\sup_{\mathfrak m}|S_X|$ can repair this*: the $L^2$ mass on $\mathfrak m$ is genuinely
there. What is needed is cancellation in the oscillatory integral
$\int_{\mathfrak m}S_X(\alpha)^2e(-N\alpha)d\alpha$ at the *specific* frequency $N$ —
phase information that size estimates discard.

Contrast ternary Goldbach: $R_3(N)=\int S_X^3e(-N\alpha)$, main term $\asymp X^2$, and
$\bigl|\int_{\mathfrak m}S_X^3e\bigr|\le\sup_{\mathfrak m}|S_X|\int_0^1|S_X|^2
\ll \sup_{\mathfrak m}|S_X|\,X\log X$. One spare factor of $S_X$ is available to spend:
any bound $\sup_{\mathfrak m}|S_X|\ll X/(\log X)^A$ with $A$ large wins. Vinogradov
(1937) supplied such bounds; Helfgott (2013) made them explicit and removed
"sufficiently large". For binary, the spare-factor count is $s-2=0$. **[PROVED
structural barrier.]**

Note also $\sup_{\mathfrak m}|S_X|$ cannot save more than the major-arc cutoff allows:
at $\alpha=1/q$ with $q$ prime just above $P$, $S_X(\alpha)\approx \mu(q)X/\varphi(q)$,
so $\sup_{\mathfrak m}|S_X|\gg X/P$. A claimed bound
$\sup_{\mathfrak m}|S_X|\ll X^{1-\delta}$ with polylogarithmic $P$ is **[FALSE]**;
power-saving sup bounds require power-sized major arcs, whose treatment is the
zero-density problem of §4.

## 3. What Vaughan / Weyl bounds actually give

Vaughan's identity (1977) decomposes $\Lambda$ into convolutions: Type I sums
(short coefficient sequence times a smooth $\log$ or $1$ factor, estimated by geometric
series) and Type II sums (two long variables, estimated by Cauchy–Schwarz and spacing
of the phases $e(\alpha mn)$). The classical output (Vinogradov–Vaughan; see e.g. Tao,
*Every odd number greater than 1 is the sum of at most five primes*,
https://arxiv.org/pdf/1201.6656, eq. (1.3)) is, for $\alpha\approx a/q$,

$$|S_X(\alpha)|\ll\Bigl(\frac{X}{\sqrt q}+\sqrt{Xq}+X^{4/5}\Bigr)\log^3 X .$$

**[PROVED.]** With major arcs of level $P=X^{2/5}$ this gives
$\sup_{\mathfrak m}|S_X|\ll X^{4/5+\varepsilon}$. Maynard–Pandey–Radziwiłł
(*Exponential sums over primes*, arXiv:2608.14777, August 2026, **preprint,
unrefereed** as of this note; https://arxiv.org/pdf/2608.14777) claim the improvement
$|S_X(\alpha)|\le X^{o(1)}(X/B^{1/2}+X^{19/24})$, $B=\max(q,qX|\alpha-a/q|)$,
replacing $4/5=0.8$ by $19/24\approx0.7917$ — the first improvement of Vinogradov's
exponent in this shape, via large-values estimates for Dirichlet polynomials rather
than zero-density alone. Even if refereed, §2 shows a sup bound of *any* strength
$X^{\theta}$, $\theta<1$, does not yield pointwise binary Goldbach through size
estimates: it must be combined with averaging over $N$ (§4) or with phase cancellation
nobody has.

## 4. Averaging: exceptional sets, zero-density, and the current frontier

Averaging is where the circle method wins. If $N$ is exceptional ($R(N)=0$), the minor
arcs (plus major-arc error) must cancel a main term $\gg X$, so by Parseval/Chebyshev

$$E(X)\,X^2 \;\ll\; \sum_{N\le X}|\mathcal E(N)|^2
\;=\;\int_{\mathfrak m}|S_X|^4 + (\text{major-arc mean-square error})
\;\le\; \sup_{\mathfrak m}|S_X|^2\cdot X\log X + \cdots$$

With $P=(\log X)^B$ and $\sup_{\mathfrak m}|S_X|\ll X/(\log X)^A$ this gives
$E(X)\ll_A X(\log X)^{-A}$ (Chudakov–van der Corput–Estermann, 1937/38: almost all
evens are Goldbach). **[PROVED.]** Two upgrades compete:

- **Minor-arc exponent.** With level $P=X^{2/5}$ and $\sup_{\mathfrak m}|S_X|\ll
  X^{4/5+\varepsilon}$, the display gives $E(X)\ll X^{3/5+\varepsilon}$; with the
  claimed $19/24$ sup bound, $E(X)\ll X^{7/12+\varepsilon}$ ($2\cdot\tfrac{19}{24}-1$).
  This is a hard floor for the mean-square method in another sense too:
  $\int_{\mathfrak m}|S_X|^4\ge(\int_{\mathfrak m}|S_X|^2)^2\gg X^2\log^2X$ by
  Cauchy–Schwarz, so Chebyshev can never certify $E(X)=0$ — it certifies rarity, not
  absence. **[PROVED limitation.]**
- **Major-arc zeros.** Level $P=X^{2/5}$ major arcs are *not* controlled by
  Siegel–Walfisz. Zeros of Dirichlet $L$-functions near $\operatorname{Re}s=1$ —
  above all a possible Siegel zero — pollute the main term. Montgomery–Vaughan (1975),
  using Gallagher's log-free zero-density estimates
  ($N(\alpha,T,q)\ll T^{c(1-\alpha)}$ for the family mod $q$) and treating the
  exceptional zero separately, first obtained a power saving $E(X)\ll X^{1-\delta}$,
  $\delta>0$ effective. **[PROVED.]** Pintz's explicit formula retains the
  near-$1$ zero contributions in the major-arc main term instead of bounding them away,
  and shows (via Heath-Brown/Pintz log-free density theorems and zero repulsion) that
  they can cancel the main term only rarely: $E(X)<X^{0.72}$ for large $X$, ineffective
  constant (Pintz 2018, arXiv:1804.09084). **[PROVED as cited in the survey literature
  (Bhowmik–Grimmelt, https://arxiv.org/html/2607.27282v2); DYAS should verify refereeing
  status of Part II before calling it refereed.]**

**Frontier update (searched 13 Dec 2026).** The $0.72$ is no longer the best claimed
exponent. Zhao (*The exceptional set of Goldbach problem and Linnik's constant*,
arXiv:2511.05631, https://arxiv.org/pdf/2511.05631) refines Pintz's zero-packet
coefficient ($25/7\to10/3$) to $E(X)=O(X^{7/10})$, ineffective constant.
**[Claimed, preprint.]** Further unrefereed refinements of the same packet report
$X^{23/33+\varepsilon}\approx X^{0.697}$ (Schiavone, computer-assisted, self-declared
unrefereed) and $X^{183/263}\approx X^{0.696}$ (Zhou, Zenodo). **[Claimed,
unrefereed.]** Conditional results go lower but rest on an unrefereed input: Pintz–
Althöfer (arXiv:2610.15559, https://arxiv.org/html/2610.15559v1) prove
$E(X)\ll_\varepsilon X^{7/12+\varepsilon}$ *assuming* a fixed zero-free half-plane
$\operatorname{Re}s>\theta_0$, $\theta_0<1$, for all Dirichlet $L$-functions
(combined with the Maynard–Pandey–Radziwiłł sup bound), where the only proposed source
of that half-plane (zero-free for $\operatorname{Re}s>7/8$) is an unrefereed October
2026 OpenAI manuscript. **[CONDITIONAL on unrefereed claims; not an unconditional
record.]** Under full GRH, Hardy–Littlewood (1924) give $E(X)\ll_\varepsilon
X^{1/2+\varepsilon}$ — still not emptiness. No proof of binary Goldbach from GRH alone
is known. **[PROVED conditional bound; pointwise conclusion FALSE as a claim from
known inputs.]**

Zero-density context: Ingham–Huxley $N(\sigma,T)\ll T^{\frac{12}{5}(1-\sigma)}\log^cT$
for $\zeta$, and Guth–Maynard's recent improvement of the $\zeta$ density exponent,
govern primes in short intervals; the exceptional-set exponent is instead governed by
*log-free* density near $\sigma=1$ for the Dirichlet family (Gallagher, Heath-Brown,
Pintz), where a single Siegel-type zero, not the bulk density, is the obstruction.
Improving bulk density exponents does not by itself move $E(X)$.

**Exponent needed, pointwise vs averaged — summary.** Averaged: each improvement
$\sup_{\mathfrak m}|S_X|\ll X^{\theta}$ (at compatible major level) buys
$E(X)\ll X^{2\theta-1+\varepsilon}$; $\theta=4/5\to3/5$, $\theta=19/24\to7/12$,
GRH-scale $\theta=3/4\to1/2$. Pointwise: no $\theta$ suffices via size bounds (§2);
what is needed is $\mathcal E_{\mathfrak m}(N)=o(X)$ with phase cancellation at every
$N$, equivalently (A). The gap is not an exponent gap but a quantifier gap:
mean-square over $N$ versus every $N$ — exactly the operator route's
average-to-pointwise wall, in Fourier coordinates.

## 5. Computational test with DYAS-scale data

Discrete circle method at $X=2^{20}=1{,}048{,}576$ (inside DYAS's verified range):
$S(k/M)$, $M=2^{21}$, by FFT of $\Lambda(n)$, $n<X$; major arcs on the grid
$|\alpha-a/q|\le Q/(qX)$, $q\le Q$; $R(N)$ split *exactly* as
$R_{\mathfrak M}(N)+R_{\mathfrak m}(N)$ (grid Parseval, no approximation). For even
$N\in[X/2,X)$:

| $Q$ | major frac. | $\sup_{\mathfrak m}|S|/X$ | $\int_{\mathfrak m}|S|^2$ (trivial bound) | mean $|R_{\mathfrak m}|/N$ | max $|R_{\mathfrak m}|/N$ |
|---|---|---|---|---|---|
| 10 | 0.00015 | 0.165 | $9.28X$ | 0.111 | 1.826 |
| 50 | 0.00376 | 0.0495 | $7.69X$ | 0.0257 | 0.619 |
| 200 | 0.0592 | 0.0213 | $6.12X$ | 0.0113 | 0.188 |

Reading: the trivial bound $7.69X$ at $Q=50$ overshoots the minimum main term
$1.3203\,N$ by a factor $\approx6$ (and grows like $\log X$), while the actual minor-arc
integral is at most $0.62N$ and typically $0.026N$ — phase cancellation of a factor
$\sim$12 (worst case) to $\sim$300 (typical) that current theory cannot prove
pointwise. This matches DYAS's comet data ($r(n)/\text{predicted}$ within
$[0.965,1.030]$ on $[10^6,10^7]$, worst near-miss still thousands of partitions):
the cancellation is real, enormous, and unproved uniformly. **[VERIFIED-TO-BOUND
numerics; finite $X$, grid arcs — evidence about the barrier's shape, not about the
asymptotic.]** Script: inline FFT computation, reproducible from `data/comet.json`
range; not yet committed as a DYAS artefact.

## 6. Lean fragment idea

Honest, kernel-checkable, and about the barrier rather than the conjecture, in the
style of `research/lean/ToyOperator.lean`: formalise the *abstract* mean-square
exceptional-set lemma and the $L^2$ insufficiency. Concretely, over a finite index set
with rational/complex weights (Mathlib `Finset.sum`, or core-Lean `Rat` sums as in the
toy model): (i) Chebyshev step — if $|e_N|\ge c$ on $E$ then
$|E|\,c^2\le\sum_N|e_N|^2$; (ii) Cauchy–Schwarz floor —
$(\sum_\alpha w_\alpha)^2\le(\#\alpha)\sum_\alpha w_\alpha^2$ applied to
$w=|S|^2$ on minor arcs, showing the mean-square route has a floor; (iii) optionally
Vaughan's identity as a Dirichlet-convolution identity
($\mu*\mathbf 1=\epsilon$, $\Lambda*\mathbf 1=\log$) with truncations, using Mathlib's
`ArithmeticFunction`. Each is **PROVED**-able; none touches the analytic estimate,
and the file must say so. The analytic inputs (Parseval mass $\sim X\log X$, Vaughan
bound, zero-density) enter only as hypotheses, labelled as such.

## 7. Claim-strength ledger

| Claim | Label |
|---|---|
| Major-arc formula, $P=(\log X)^B$, $\mathfrak S(N)N+o(X)$ | PROVED (Siegel–Walfisz, ineffective) |
| $\int_{\mathfrak m}|S_X|^2\asymp X\log(X/P)$; triangle bound insufficient | PROVED |
| $\sup_{\mathfrak m}|S_X|\ll X^{1-\delta}$ at polylog level | FALSE ($\alpha=1/q$, $q\gtrsim P$) |
| Vaughan Type I/II bound, $X^{4/5}$ term | PROVED |
| Maynard–Pandey–Radziwiłł $X^{19/24}$ sup bound | CLAIMED (preprint, unrefereed) |
| (A) $\mathcal E_{\mathfrak m}(N)=o(X)$ uniformly | EQUIVALENT to pointwise Hardy–Littlewood (open) |
| (B) one-sided minor-arc bound | EQUIVALENT to Goldbach; CIRCULAR as progress |
| Almost-all, $E(X)\ll_A X(\log X)^{-A}$ | PROVED (1937/38) |
| $E(X)\ll X^{1-\delta}$ | PROVED (Montgomery–Vaughan 1975) |
| $E(X)<X^{0.72}$ | PROVED as cited (Pintz 2018; ineffective; verify refereeing) |
| $E(X)=O(X^{7/10})$ | CLAIMED (Zhao, arXiv:2511.05631, ineffective) |
| $E(X)\ll X^{0.697}$-type refinements | CLAIMED, unrefereed |
| $E(X)\ll X^{7/12+\varepsilon}$ | CONDITIONAL on unrefereed zero-free half-plane + MPR |
| GRH $\Rightarrow E(X)\ll X^{1/2+\varepsilon}$; GRH $\Rightarrow$ Goldbach | PROVED conditional / FALSE as known claim |
| FFT minor-arc numerics at $X=2^{20}$ | VERIFIED-TO-BOUND (finite, grid) |

## 8. Verdict

The circle method is not a failed route; it is the route that proved ternary Goldbach
and every almost-all binary result, and its exceptional-set exponent is still moving
($0.72\to0.70$ claimed, $7/12$ conditional). But for *pointwise* binary Goldbach it
hits a proved structural wall, not a technical one: with $s=2$ there is no spare
factor, the minor-arc $L^2$ mass provably exceeds the main term by $\log X$, and
closing the gap requires phase cancellation at every frequency $N$ — statement (A),
equivalent to the pointwise Hardy–Littlewood asymptotic. Improvements in Weyl/Vaughan
exponents ($4/5\to19/24$) and in zero-density buy exceptional-set exponents through
averaging; they do not change the quantifier. Any DYAS claim along this route must
therefore be an averaged claim, or must name the new cancellation input that breaks
the $L^2$ barrier — and that input, if it existed, would be the theorem, not a lemma.

## Sources

- Hardy–Littlewood, *Partitio Numerorum* V (1924): GRH exceptional set $X^{1/2+\varepsilon}$.
- Vinogradov (1937); Chudakov, van der Corput, Estermann (1937/38): ternary; almost-all binary.
- Montgomery–Vaughan (1975): $E(X)\ll X^{1-\delta}$ via Gallagher log-free zero-density.
- Vaughan (1977), identity; Tao, arXiv:1201.6656, eq. (1.3) for the classical bound.
- Helfgott (2013): ternary Goldbach complete.
- Pintz (2018), arXiv:1804.09084: $E(X)<X^{0.72}$, explicit-formula method.
- Bhowmik–Grimmelt, *The exceptional set of the Goldbach problem*,
  https://arxiv.org/html/2607.27282v2 (survey).
- Zhao, arXiv:2511.05631, https://arxiv.org/pdf/2511.05631: $E(X)=O(X^{7/10})$, claimed.
- Maynard–Pandey–Radziwiłł, arXiv:2608.14777, https://arxiv.org/pdf/2608.14777:
  $X^{19/24}$ sup bound, claimed/unrefereed.
- Pintz–Althöfer, arXiv:2610.15559, https://arxiv.org/html/2610.15559v1:
  $X^{7/12+\varepsilon}$ conditional on a fixed zero-free half-plane.
- DYAS `data/summary.json`, `compute/ANALYSIS.md`: verification to $10^9$, comet ratios.
