# DYAS — Liouville limit: transformation chain audit

DYAS internal, 13 Dec 2026. Addendum track. Inputs read:
`liouville-limit-obstruction-spectral.md`, `liouville-limit-sieve.md`,
`liouville-dispersion.md` (all DYAS internal, 13 Dec 2026); constants,
ceilings and literature status quoted from those files are labelled as
prior DYAS results.

**Goldbach is not proved. The limit is not proved. No genuinely new
unconditional cancellation sufficient for a positive count for all
large even $N$ is obtained in this note.** The success criterion is
not met; §7 states exactly where each transformation chain stops.

Labels: PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT / FALSE /
MODEL / SKETCH (schematic derivation, constants/exponents not claimed)
/ CLAIMED (unrefereed, not relied on). Restrictions honoured
throughout: Goldbach is not assumed; pointwise Chowla is not assumed;
no averaged estimate is substituted for a pointwise one; truncated
Möbius coefficients are never treated as Hecke eigenvalues; every
transformation is classified exact vs approximate with its error term
tracked; conjectural inputs are quarantined in §6.

## 0. Governing target

$N$ even, $z=N^{1/3}$, $\rho_N(m)=\mathbf 1_{(m,P_z)=1}$ ($z$-rough
indicator), $\lambda(m)=(-1)^{\Omega(m)}$ Liouville,

$$\mathscr L(N)=\sum_{\substack{p\le N/2\\ p\ \mathrm{prime}}}
\rho_N(N-p)\,\lambda(N-p),\qquad
R(N)=\sum_{p\le N/2}\rho_N(N-p),\qquad
W(N)=\frac{N}{\log^2 N}\prod_{\substack{\ell\mid N\\ \ell\ \mathrm{odd}}}
\frac{\ell-1}{\ell-2},\qquad C_2=0.66016\ldots$$

$G(N)$ = prime complements, $S(N)$ = semiprime complements
$N-p=rs$, $z<r\le s$ primes. A $z$-rough $m\le N$ has $\Omega(m)\le2$
[PROVED, elementary: $z^3=N$], so $\lambda=-1$ on prime complements,
$+1$ on semiprime complements, and

$$R=G+S,\qquad \mathscr L=S-G,\qquad 2G=R-\mathscr L
\qquad\text{[PROVED, Lean-checked in prior work].}$$

Governing target (one-sided, pointwise, uniform): there exist
$\eta>0$, $N_0$ such that

$$\mathscr L(N)\le(1-\eta)R(N)\qquad\text{for all even }N\ge N_0
\qquad\text{[OPEN; prior DYAS (BL1)(ii)].}$$

This is parity-sensitive (the parity-twist extremal has
$\mathscr L/R=+1$ with identical Type-I data [PROVED method-class
ceiling, prior DYAS]), pointwise in $N$ (no average over $N$, shifts,
moduli or spectral family may be substituted), and uniform as
$N\to\infty$ through even $N$ (the residue/shift is $N$ itself,
growing with the range). Paired with $R\ge cW$ it is equivalent to
quantitative Goldbach $G\ge c_GW$ modulo the proved upper bound
$R\le2.6406W$ [PROVED equivalence, prior DYAS]. Heuristic truth
[HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.2026$,
$R/W\to C_2(1+\ln2)=1.1178$, $\mathscr L/R\to-0.1812$, so $\eta$ could
heuristically be as large as $1.181$; the margin is wide, the proof
technology is the entire obstruction [prior DYAS compute:
$\mathscr L/R\approx-0.21$ sampled at $10^8$, VERIFIED-TO-BOUND].

Best provable pointwise today [PROVED, prior DYAS]:
$|\mathscr L(N)|\le R(N)\le2.6406\,W(N)$ (limsup form). No sign, no
bias, no $\eta>0$. Averaged/almost-all versions are PROVED
(mean $\sum_{N\le x}\mathscr L(N)\sim(\ln2-1)x^2/(4\log^2x)$,
exceptional set $E(x)\ll x^{0.72}$, Pintz) and are the wrong
quantifier [PROVED lit., prior DYAS].

## 1. Weighted correlation $C_N(F)=M_N(F)+E_N(F)$

### 1.1 Precise definition

Fix once and for all a weight

$$F\in C_c^\infty\bigl((0,\tfrac12)\bigr),\qquad F\ge0,\qquad
F\not\equiv0,\qquad F\ \text{independent of }N,$$

and define, for even $N$,

$$\boxed{\;C_N(F)=\sum_{\substack{p\ \mathrm{prime}}}
F\!\left(\frac pN\right)\rho_N(N-p)\,\lambda(N-p)\;}$$

The support condition forces $p\asymp N$ and $m=N-p\asymp N$ with
$p\le N/2$, so $\log p=\log N+O_F(1)$, $\log m=\log N+O_F(1)$
uniformly on the support [PROVED, elementary], and the exact
decomposition survives weighting [PROVED]:

$$C_N(F)=S_N(F)-G_N(F),\qquad
G_N(F)=\sum_p F(p/N)\mathbf 1_{N-p\ \mathrm{prime}},\qquad
S_N(F)=\sum_p F(p/N)\mathbf 1_{N-p=rs,\ z<r\le s},$$

with $0\le G_N(F)\le(\max F)\,G(N)$ and likewise for $S_N(F)$, since
$F\ge0$ and $\operatorname{supp}F\subset(0,1/2)$ [PROVED]. In
particular $G(N)\ge G_N(F)/\max F$: a positive lower bound for the
weighted prime count is a positive lower bound for $G(N)$ itself
[PROVED]. Smoothing therefore does not weaken the target in any
essential way — see §1.4.

$\Lambda$-weighted companion (the form the $\delta$-method and circle
method naturally produce):

$$C_N^{\Lambda}(F)=\sum_{n\ge1}\Lambda(n)\,
F\!\left(\frac nN\right)\rho_N(N-n)\,\lambda(N-n).$$

Conversion [PROVED, given $R\le2.6406W$ limsup, prior DYAS]:
$C_N^{\Lambda}(F)=(\log N)\,C_N(F)+O_F(W(N))$, because on
$\operatorname{supp}F$, $\Lambda(p)=\log p=\log N+O_F(1)$ for prime
$p$, the $O_F(1)$ part contributes $O_F(R(N))=O_F(W(N))$, and prime
powers $n=q^k$, $k\ge2$, contribute
$O(N^{1/2}\log N)=o(W(N))$ trivially. Hence
$C_N^{\Lambda}(F)/\log N=C_N(F)+O_F(W(N)/\log N)$: the two
normalisations differ by $o(W(N))$, which is below every error scale
discussed below [PROVED modulo cited $R$ upper bound]. Tracking this
conversion is mandatory: an $o(N)$ error in $\Lambda$-normalisation
is an $o(W\log N)$ error after division by $\log N$ only if it is
$o(N/\log N)$ before division — see §1.3 for the exact scales.

### 1.2 Main term $M_N(F)$: derivation of the constant [HEURISTIC]

Local-density heuristic, per slot $p=xN$, $x\in\operatorname{supp}F$
fixed. Write $\mathfrak S(N)=2C_2\prod_{\ell\mid N,\ \ell\
\mathrm{odd}}(\ell-1)/(\ell-2)$ for the Goldbach singular series, so
$\mathfrak S(N)N/\log^2N=2C_2W(N)$ [PROVED arithmetic].

*Prime band* ($m=N-p$ prime, contribution $-G_N(F)$): joint density
of "$p$ prime, $N-p$ prime" per slot is
$\mathfrak S(N)/\log^2N$ (densities $1/\log p$, $1/\log m$, local
correction $\mathfrak S(N)$; $\log p,\log m=\log N+O_F(1)$ on the
support). Hence
$G_N(F)\approx N\int F(x)\,dx\cdot\mathfrak S(N)/\log^2N
=2C_2W(N)\int_0^{1/2}F(x)\,dx$ [HEURISTIC].
Consistency check: $F\to\mathbf 1_{(0,1/2)}$ gives
$\int F=1/2$ and $G/W\to C_2$, matching the unordered heuristic
[PROVED arithmetic from heuristic constants]. The factor $2$ is the
ordered density; the interval length $1/2$ is the unordered
restriction. Dropping either factor is the standard way to lose a
factor of $2$ here.

*Semiprime band* ($m=rs$, $z<r\le s$, contribution $+S_N(F)$): the
singular series for $p+rs=N$ equals Goldbach's [prior DYAS,
`liouville-limit-sieve.md` §2.1]. Density of rough semiprime $m$
with $r=N^\alpha$, $\alpha\in(1/3,1/2]$: $r$ prime contributes
$dr/(r\log r)$, $s=m/r$ prime contributes $1/\log s$, with
$\log r=\alpha\log N$, $\log s=(1-\alpha)\log N+O_F(1)$,
$dr/r=(\log N)\,d\alpha$; integrating,
$\int_{1/3}^{1/2}\frac{d\alpha}{\alpha(1-\alpha)\log N}
=\frac{\ln2}{\log N}$, since
$\int_{1/3}^{1/2}d\alpha/(\alpha(1-\alpha))
=[\ln\frac{\alpha}{1-\alpha}]_{1/3}^{1/2}=\ln2$ [PROVED
arithmetic]. The upper limit $\alpha\le1/2$ is $r\le s$; for
$m=(1-x)N$ with $x$ in a fixed compact subset of $(0,1/2)$ the exact
upper limit is $\frac12+\frac{\log(1-x)}{2\log N}=\frac12+o(1)$,
which does not affect the leading constant [PROVED arithmetic].
Joint density per slot: $\mathfrak S(N)\cdot\frac1{\log N}\cdot
\frac{\ln2}{\log N}$, so
$S_N(F)\approx2C_2\ln2\,W(N)\int F$ [HEURISTIC]. Note the constant
$\ln2$ is independent of $x$ at leading order: the weight $F$ sees
only $\int F$, because both bands have $x$-independent leading
density on $\operatorname{supp}F$ [HEURISTIC identification]. This
$x$-independence fails if $\operatorname{supp}F$ is allowed to touch
$0$ or $1$ (then $\log p$ or $\log m$ is no longer $\log N+O(1)$ and
the semiprime $\alpha$-range degenerates); that is why $F$ is fixed
with compact support inside $(0,1/2)$.

*Signed total.* Defining the main term by the heuristic,

$$\boxed{\;M_N(F)=2C_2(\ln2-1)\,W(N)\int_0^{1/2}F(x)\,dx
=-0.4051\ldots\cdot W(N)\int F\;}\qquad\text{[HEURISTIC constant]}$$

and $E_N(F):=C_N(F)-M_N(F)$ exactly, by definition [PROVED
definition]. In $\Lambda$-normalisation
$M_N^{\Lambda}(F)=(\log N)M_N(F)+O_F(W(N))
=(\ln2-1)\mathfrak S(N)N(\log N)^{-1}\int F+O_F(W)$
[PROVED arithmetic from §1.1 conversion]. The decomposition
$C_N(F)=M_N(F)+E_N(F)$ is exact as a definition; its content is
entirely in the size of $E_N(F)$. $M_N(F)$ is not a proved main term
until $E_N(F)=o(W(N))$ is proved — that estimate is OPEN (§1.3).

### 1.3 Error bound needed vs best known

Needed, in decreasing strength:

1. **Asymptotic form:** $E_N(F)=o(W(N))$ uniformly for all large even
   $N$, i.e. $\sup_{\text{even }N\ge N_0}|E_N(F)|/W(N)\to0$ as
   $N_0\to\infty$ [OPEN]. This is the weighted form of the limit
   $\mathscr L/W\to C_2(\ln2-1)$ restricted to $\operatorname{supp}F$;
   in $\Lambda$-normalisation it is $E_N^{\Lambda}(F)=o(N/\log N)$
   uniformly — note $o(N)$ in $\Lambda$-normalisation is **not**
   sufficient, it is one logarithm too weak [PROVED scaling]. This
   one-logarithm gap is the same parity deficit as everywhere else
   in this problem (§3.6 of the obstruction note: Parseval overshoot
   by exactly one log).
2. **One-sided form (sufficient for quantitative Goldbach):**
   $E_N(F)\le(1-\delta)|M_N(F)|$ for some fixed $\delta>0$ and all
   large even $N$ [OPEN]. Then $C_N(F)\le-\delta|M_N(F)|
   =-c_FW(N)$ with $c_F=2C_2(1-\ln2)\delta\int F>0$, and since
   $G_N(F)=S_N(F)-C_N(F)\ge-C_N(F)$ (as $S_N(F)\ge0$),
   $G(N)\ge G_N(F)/\max F\ge(c_F/\max F)W(N)$: quantitative Goldbach
   [PROVED implication]. No lower bound for $R$ is needed on this
   route; the negative bias alone does it. This is formally weaker
   than $E_N(F)=o(W(N))$ (one-sided, constant-factor slack) and is
   still parity-breaking and OPEN [prior DYAS identification].
3. **Governing-target form:** $\mathscr L(N)\le(1-\eta)R(N)$ is the
   unweighted one-sided analogue [OPEN]. Neither (2) nor (3) is
   known to imply the other by identities alone (different weights,
   $R$ vs $W$ normalisation); both imply quantitative Goldbach
   [PROVED implications, prior DYAS §3.1]. A proof of any one of
   (1)–(3) is a proof of quantitative Goldbach; there is no
   "easier weighted version" that avoids the parity wall, because a
   single fixed non-negative $F\not\equiv0$ already suffices for
   (2) [PROVED identification].

Best known [PROVED, prior DYAS]: pointwise only the trivial bound.
$|C_N(F)|\le(\max F)R(N)$, so $\limsup|C_N(F)|/W(N)\le2.6406\max F$
and

$$\limsup_{N\ \mathrm{even}}\frac{|E_N(F)|}{W(N)}
\le2.6406\max F+2C_2(1-\ln2)\int F,$$

i.e. $E_N(F)=O_F(W(N))$ with an explicit constant, no $o(1)$, no
sign for $C_N(F)$, no $\delta>0$ in (2) [PROVED modulo cited $R$
upper bound]. The gap between best known and needed is not a power
of $N$ or a logarithm of slack in an otherwise-working estimate; it
is the full main-term scale: provable interval for $C_N(F)/W(N)$
contains $0$ and positive values, heuristic value is
$-0.4051\int F$ [PROVED interval; HEURISTIC value]. Averaged over
$N\le x$ / for almost all $N$, $E_N(F)=o(W(N))$ in the averaged
sense is PROVED by the almost-all Hardy–Littlewood results quoted
in §0 [PROVED lit., prior DYAS; translation to this exact weight is
standard but not re-derived here, so the averaged statement for
$C_N(F)$ specifically is labelled SKETCH-level bookkeeping, wrong
quantifier regardless].

### 1.4 Why smoothing does not circumvent anything

$F$ fixed and smooth buys: rapid decay of Fourier/Mellin transforms,
clean Poisson/Voronoi dual weights, no boundary terms at $p=N/2$.
It costs: constants depending on $\|F^{(k)}\|$, and the main term
shrinks to $\int F$ of the full mass. It does not buy cancellation:
(2) for one fixed $F$ is already quantitative Goldbach [PROVED,
§1.3]. Letting $F$ sharpen toward $\mathbf 1_{(0,1/2)}$ as
$N\to\infty$ makes derivative norms blow up, lengthens every dual
sum in §2, and reintroduces boundary strips $p\le\delta N$ whose
rough-complement count is controlled only by absolute sieve upper
bounds, not $o(W)$ uniformly in the strip without further input
[SKETCH identification]. Unsmoothing is a separate step with its own
error; it is unnecessary for the governing target (one fixed $F$
suffices) and unavailable as a free move [PROVED identification].

## 2. The transformation chain, step by step

Chain under audit:

$$\mathscr L(N)\ \xrightarrow{\text{smooth}}\ C_N(F)\
\xrightarrow{\text{Heath--Brown}}\ \text{multilinear convolutions}\
\xrightarrow{\ \delta\text{-method}\ }\ \text{Kloosterman sums}\
\xrightarrow{\text{Poisson/Voronoi}}\ \text{dual sums}\
\xrightarrow{\text{Kuznetsov}}\ \text{spectral sum}\
\xrightarrow{\text{reciprocity / Type-II--III}}\ \text{dual family}$$

with the estimate at the end required pointwise in $N$, uniformly as
$N\to\infty$. Each step below: what is exact, what approximation is
introduced, what error it costs, and where it stops.

### 2.1 Smoothing / weighting: $\mathscr L(N)\to C_N(F)$

Exact as a definition; $C_N(F)$ is a different (weighted) sum, not
an approximation to $\mathscr L(N)$ with small error. The difference
$\mathscr L(N)-C_N(F)/(\text{normalisation})$ is $\Theta(W(N))$ in
general [HEURISTIC size; PROVED that no $o(W)$ comparison is known,
since either side's asymptotic is OPEN]. Status: legitimate
reformulation because (2) of §1.3 for fixed $F$ already implies
quantitative Goldbach [PROVED]. Stopping point: none at this step;
the difficulty is fully preserved, by design.

### 2.2 Heath–Brown decomposition of the prime variable

For $z_0=N^{1/k}$ ($k=3$ aligns $z_0$ with the roughness $z=N^{1/3}$;
other $k$ are possible and change the piece structure),

$$\Lambda=\sum_{j=1}^{k}(-1)^{j-1}\binom{k}{j}\,
\mu_{\le z_0}^{*j}*\log*\mathbf 1^{*(j-1)}
\qquad\text{on }n\le N$$

[PROVED identity, elementary convolution algebra; prior DYAS].
Inserting into $C_N^{\Lambda}(F)$ is exact: $C_N^{\Lambda}(F)$ is
the signed sum of $k$ multilinear convolution correlations, each a
fixed-sum ($n+m=N$) correlation of a divisor-like factor
($\log$, $\mathbf 1$ variables, which have Voronoi formulae) against
truncated-$\mu$ variables (length $\le z_0$ each) and the
$\rho_N\lambda$ factor [PROVED identity]. No error is introduced
**provided all pieces are kept together with their signs**
[PROVED identification]. The parity information lives in the
cancellation between pieces and inside the $\mu_{\le z_0}$
coefficients: estimating pieces separately by absolute values, or
dropping the truncation, destroys exactly the input the target
needs, at a cost of the full main-term scale $\Theta(N/\log N)$ in
$\Lambda$-normalisation [PROVED identification, prior DYAS: same
loss as bounding operator components separately, $(\log N)^2$ in
that normalisation].

Piece classification [PROVED machinery identification, prior DYAS]:
$j=1$ is Type-I (one short $\mu$ variable against smooth
$\log*\mathbf 1^{0}$): evaluable by Bombieri–Vinogradov-type input
in the relevant ranges and parity-blind — it reproduces part of the
major-arc main term and cannot by itself produce the sign of
$C_N(F)$ [prior DYAS]. Pieces $j\ge2$ contain the parity-sensitive
remainder. In the Buchstab-band picture the same wall is at
$\alpha=1/4$: the unavoidable Type-II divisor scale $X^{1/3}$,
$X=N^{1-\alpha}$, gives modulus exponent $(1+2\alpha)/3>1/2$ beyond
Bombieri–Vinogradov exactly when $\alpha>1/4$, simultaneously with
$\Omega(m')\le2$ making the decomposition degenerate into prime
detection [MODEL accounting, prior DYAS `liouville-limit-sieve.md`
§4.2; identity part PROVED]. The dominant signed mass
($-0.17048W$ of $-0.20257W$) sits in that band [HEURISTIC constants,
prior DYAS].

Stopping point: the identity is exact and useful; it does not
evaluate anything. It converts "prime variable" into "truncated-$\mu$
coefficients", which is where §2.3 bites.

### 2.3 Truncated Möbius structure: what $\mu_{\le z_0}$ is and is not

$\mu_{\le z_0}(d)=\mu(d)\mathbf 1_{d\le z_0}$ is an arithmetic
coefficient sequence. It is **not** a Hecke eigenvalue sequence, has
no automorphic spectral expansion, no functional equation, and no
Voronoi formula [PROVED identification]. Its Dirichlet series is a
truncated Euler product, not an $L$-function. Three specific
illegal moves, each of which appears in informal versions of this
chain and each of which is FALSE as stated:

1. *Replacing $\mu_{\le z_0}$ by $\mu$* (removing the truncation):
   changes the Heath–Brown identity; the difference is not $o(W)$
   by any known estimate — it is part of the parity-sensitive
   remainder [FALSE as approximation; OPEN as estimate].
2. *Replacing the spectral coefficient*
   $\mathcal M_j(z_0)=\sum_{d\le z_0}\mu(d)\lambda_j(d)d^{-1/2}
   \times(\text{smooth/log factors})$ [SKETCH form, prior DYAS]
   *by $L(1/2,\psi_j)^{-1}$*: formally
   $\sum_d\mu(d)\lambda_j(d)d^{-s}=1/L(s,\psi_j)$ as Euler products
   for $\Re s$ large [PROVED formal identity], but at $s=1/2$ with
   truncation $z_0=N^{1/3}$ the short Dirichlet polynomial has no
   proved pointwise approximation to the inverse central value, and
   no functional equation to exploit [SKETCH identification, prior
   DYAS]. The error in this replacement is uncontrolled pointwise
   in $j$ and $N$; it is not a small error term, it is the problem.
3. *Treating $\mu_{\le z_0}$ coefficients by $L^2$ norm* (spectral
   large sieve, Cauchy–Schwarz over coefficients): legitimate as an
   inequality, but parity-blind — the parity-flipped coefficient
   sequence has the same $L^2$ norm, exactly as Type-I data cannot
   distinguish the twists of §0 [PROVED identification, prior
   DYAS]. Every known bound that passes through coefficient $L^2$
   norms loses the one logarithm / factor-of-2 parity margin.

Size bookkeeping [PROVED arithmetic]: trivially
$|\mathcal M_j(z_0)|\le\sum_{d\le z_0}d^{-1/2}\asymp z_0^{1/2}
=N^{1/6}$; $\sum_{d\le z_0}|\mu(d)|^2/d\asymp\log z_0$. The spectral
large sieve (§2.6) controls $\mathcal M_j$ in mean square over the
family $|t_j|\le T$ only when $T^2$ is at least comparable to the
polynomial length $z_0=N^{1/3}$, i.e. $T\gtrsim N^{1/6}$; for
$T\ll N^{1/6}$ the length term dominates and the mean-square bound
is weak [PROVED formula, SKETCH application]. Low-lying spectrum is
not controlled by this tool at all.

Stopping point: $\mu_{\le z_0}$ survives every exact transformation
as arbitrary-looking coefficients. No step in the chain gives it an
automorphic home. This is the spectral restatement of Selberg
parity [PROVED identification, prior DYAS].

### 2.4 $\delta$-method at fixed sum

Detect $n+m-N=0$ by a Duke–Friedlander–Iwaniec / Heath–Brown
$\delta$-symbol with parameter $Q\asymp N^{1/2}$ [PROVED machinery;
scaling SKETCH, prior DYAS]:

$$\delta_{h=0}\approx Q^{-2}\sum_{q\le Q}\sum_{a(q)}^{*}e(ah/q)
\times(\text{smooth weight in }q/Q,\ h/Q^2).$$

Exactness audit: the full $\delta$-symbol identity (complete sum
over $q$, exact smooth weight retained) is an exact identity for
$h$ in the stated range [PROVED machinery]. Approximations enter
when (i) the $q$-sum is truncated or the weight replaced by $1$,
(ii) zero frequency / small-$q$ part is separated and identified as
"main term", (iii) the remaining off-diagonal is bounded rather
than evaluated. Each of (i)–(iii) introduces an error that must be
proved $o(N/\log N)$ in $\Lambda$-normalisation uniformly in $N$;
(ii) is the major-arc evaluation, in principle standard for small
$q$ [PROVED machinery identification, prior DYAS §3.6] but its
error term at the required uniformity (residue $a=N$ growing,
$\rho_N\lambda$ factor present) is part of what must be tracked,
not a free main term [SKETCH status for the exact error]. The
$\delta$-method does not create cancellation; it rewrites a
fixed-sum condition as an average over moduli $q\le Q$ and additive
characters, at the price of introducing Kloosterman sums after
Poisson/Voronoi (§2.5). Averaging over $q$ is not averaging over
$N$: $N$ remains fixed inside every phase $e(aN/q)$ and every
Kloosterman argument [PROVED identification]. This is the precise
sense in which the method is pointwise-compatible in form but not
in available estimates.

Stopping point: exact rewriting, no estimate. Output is a sum over
moduli $c\lesssim Q\asymp N^{1/2}$ of Kloosterman sums
$S(u,v;c)$ with $u,v$ built from $N$, $\mu$-truncation variables
and dual frequencies [SKETCH structure, prior DYAS]. The required
bound on the off-diagonal is EQUIVALENT to the minor-arc bound /
(BL1)(ii) at known strength [prior DYAS identification].

### 2.5 Poisson / Voronoi dualisation

Poisson summation in a smooth variable is exact [PROVED machinery].
Voronoi summation is exact for divisor-like arithmetic functions
($\mathbf 1$, $\log$, $\tau$, $d_k$, and automorphic coefficients)
with smooth weights, producing dual sums with Bessel-transform
weights and Kloosterman sums [PROVED machinery]. Audit:

- Applied to the $\mathbf 1/\log$ variables from Heath–Brown:
  exact, and this is where the method earns its keep — dual sums
  are shorter [PROVED machinery identification].
- Applied to $\rho_N\lambda$ as a whole, or to $\mu_{\le z_0}$:
  **no Voronoi formula exists** [PROVED identification]. Poisson in
  that variable is still exact but the dual side is the Fourier
  transform of an arbitrary coefficient sequence: no shortening, no
  closed form, no gain [PROVED identification]. Whichever side of
  the convolution carries $\lambda/\mu$, that side survives into
  the Kloosterman/spectral side as coefficients (§2.3).
- Zero dual frequency: produces Ramanujan-sum / diagonal terms,
  part of the main-term bookkeeping; nonzero frequencies produce
  the off-diagonal Kloosterman sums. Separating them is exact;
  bounding the nonzero part is the open estimate [PROVED
  identification].
- Truncating dual sums (using rapid decay of transforms): legitimate
  approximation with error controlled by derivative norms of $F$
  and the transform decay, **provided** coefficient sizes on the
  discarded tail are bounded trivially and the tail is genuinely
  negligible at scale $o(N/\log N)$ [SKETCH: standard in principle,
  constants depend on $F$; not derived here]. This is the one
  approximation in the chain whose error is routinely controllable;
  it is not where the chain stops.

Stopping point: dualisation is exact where applicable and
inapplicable exactly where parity lives ($\rho_N\lambda$,
$\mu_{\le z_0}$). Output: bilinear/trilinear forms in Kloosterman
sums at fixed shift $N$ (§2.7).

### 2.6 Kuznetsov / spectral reciprocity

Kuznetsov's trace formula: for suitable test function $\phi$ and
nonzero arguments $u,v$,

$$\sum_{c\ge1}\frac{S(u,v;c)}{c}\,
\phi\!\left(\frac{4\pi\sqrt{uv}}{c}\right)
=\sum_j\widetilde\phi(t_j)\lambda_j(u)\lambda_j(v)
+\text{(holomorphic)}+\text{(Eisenstein)}$$

with harmonic weights suppressed [PROVED formula; prior DYAS].
Exact as an identity when all three parts of the spectrum and the
full $c$-sum are retained [PROVED machinery]. Approximations and
their costs:

- *Truncating the spectrum* $|t_j|\le T$: approximation; tail error
  requires bounds on $\lambda_j(u)\lambda_j(v)$ and transform decay
  of $\widetilde\phi$. With $u$ or $v$ involving $N$, pointwise
  Hecke bounds are Kim–Sarnak $|\lambda_j(N)|\ll N^{7/64+\varepsilon}$
  [PROVED lit., prior DYAS]; termwise estimation against Weyl-law
  family size $\asymp T^2$ overshoots $o(N/\log N)$ by a power of
  $N$ unless $T$ is tiny, while $\widetilde\phi$ forces
  $T$ up to $\asymp N^{1/2}$-scale frequencies from §2.4 [SKETCH
  scaling, prior DYAS]. Cancellation *within* the $j$-sum (phases
  of $\lambda_j(N)L(1/2,\psi_j)^a\mathcal M_j(z_0)$) is required;
  no known theorem provides it uniformly in $N$ [OPEN].
- *Degenerate arguments* $u=0$ or $v=0$: Kuznetsov in the above
  form does not apply; these are Ramanujan/diagonal terms handled
  separately [PROVED machinery identification]. Forgetting them
  corrupts the main term.
- *Schematic spectral expression* for the whole correlation
  [SKETCH, prior DYAS, exponent $a\in\{1,2\}$ not derived and not
  claimed]:

  $$C_N^{\Lambda}(F)=\text{main}
  +\sum_j\widetilde w(t_j)\,
  \frac{\lambda_j(N)\,L(1/2,\psi_j)^{a}\,\mathcal M_j(z_0)}
  {L(1,\psi_j,\mathrm{Ad})}
  +\text{(hol.)}+\text{(Eis.)}$$

  The exact missing estimate (MISS-SPEC): this spectral sum, all
  three spectral parts, all Heath–Brown pieces $j\ge2$,
  $\mu$-truncations retained, no absolute values inside
  $\mathcal M_j$, is $o(N/\log N)$ — or one-sided
  $\le(1-\delta)|\text{main}|$ in the favourable direction —
  uniformly for all large even $N$ [OPEN; EQUIVALENT to minor-arc
  bound / (BL1)(ii) at required strength, prior DYAS].

- *Motohashi model:* for $\tau\tau$ correlations the spectral
  decomposition is PROVED (fourth moment of $\zeta$ $\leftrightarrow$
  cubic moment of GL(2) $L$-functions) because $\tau$ **is** an
  Eisenstein Hecke eigenvalue sequence [PROVED lit., prior DYAS].
  Our correlation has the extra factor $\mathcal M_j(z_0)$ with no
  automorphic home; Motohashi's formula does not apply to it
  [PROVED identification]. Citing Motohashi as if it evaluated
  $C_N(F)$ is FALSE.
- *Blomer–Khan spectral reciprocity / Blomer–Humphries–Khan–
  Milinovich:* exact identities relating twisted moments of
  $L$-functions to dual moments, giving amplified moment bounds and
  subconvexity [PROVED lit., prior DYAS]. Application to $C_N(F)$
  requires first identifying our spectral sum as such a moment;
  the $\mathcal M_j(z_0)$ factor and the single fixed shift $N$
  prevent that identification [PROVED identification]. Reciprocity
  moves a deficit to a dual family; it does not remove the need
  for (MISS-SPEC)-strength input, and all its proved outputs are
  family averages (level, twist, spectral parameter) — wrong
  quantifier for a single $N$ [PROVED lit. status as surveyed,
  prior DYAS].

Stopping point: Kuznetsov is an exact, non-circular reformulation
(the spectrum is external data, defined independently of Goldbach
[assessment, prior DYAS]); reciprocity is exact where its
hypotheses hold. Neither supplies the estimate. The chain stops at
(MISS-SPEC), which is OPEN and EQUIVALENT at known strength to the
original minor-arc / parity problem.

### 2.7 Type-II / Type-III bilinear forms

After §2.2–§2.5 the off-diagonal is a collection of bilinear and
trilinear forms, schematically
$\sum_{m\sim M}\sum_{n\sim N'}a_mb_nS(m,n;c)$ and variants with the
shift $N$ fixed in the Kloosterman arguments or phases, moduli
$c\lesssim N^{1/2}$, coefficients $a_m,b_n$ containing
$\mu_{\le z_0}$ / $\lambda$ signs [SKETCH structure; PROVED identity
machinery, prior DYAS]. Grouping Heath–Brown variables into
Type-I (one short factor, evaluable), Type-II (two medium factors,
bilinear) and Type-III (three factors) pieces is exact reindexing
[PROVED identification]; estimating the pieces is where everything
stops:

- Known bilinear Kloosterman bounds (Duke–Friedlander–Iwaniec,
  Bettin–Chandee, spectral improvements) give power savings in
  **averaged** bilinear forms with arbitrary coefficients in
  restricted length/modulus ranges [PROVED lit. classical, prior
  DYAS; 2026 $N^{1/12}$ balanced saving CLAIMED unrefereed, not
  relied on]. Our ranges — moduli to $N^{1/2}$, coefficient lengths
  set by $z_0=N^{1/3}$ truncations, shift fixed at the growing $N$,
  residue $a=N$ — are not covered uniformly [PROVED assessment,
  prior DYAS]. The deficit is the familiar one logarithm / parity
  factor 2.
- Dispersion estimates (Bombieri–Friedlander–Iwaniec level $4/7$,
  Maynard $3/5$) are variance-over-moduli results for **fixed
  residue** and well-factorable weights [PROVED lit., prior DYAS].
  Here the residue is $a=N$, growing, and the weights are
  $\mu$-weights, not well-factorable in the required sense;
  dispersion levels are inapplicable as stated and $<2/3$ anyway
  [PROVED assessment, prior DYAS]. Substituting a dispersion
  (averaged-over-moduli, fixed-residue) estimate for the pointwise
  fixed-$N$ estimate is exactly the averaged-for-pointwise
  substitution this audit forbids.
- Harman-sieve discarding: legitimate for unsigned counts by
  positivity; for $C_N(F)$ the discarded pieces are signed and
  carry main-term mass (Buchstab band $(1/4,1/3]$ carries
  $-0.17048W$ [HEURISTIC]), so discarding is sign-blind and FALSE
  as an asymptotic route without the Friedlander–Iwaniec bilinear
  axiom (B) for the sequence $\mathbf 1_{N-m\ \mathrm{prime}}$,
  which is OPEN at fixed $N$ [prior DYAS].
- Chen switching upper-bounds $S_N(F)$-type pieces losing factor
  $4/(1-\alpha)$ at level $\theta=1/2$, $2/(1-\alpha)$ even at
  Elliott–Halberstam $\theta=1$ [PROVED arithmetic, prior DYAS]:
  no distribution level makes switching asymptotic. It bounds the
  positive part of $C_N(F)$ and says nothing about its sign.

Stopping point: Type-II/III forms are exact reformulations whose
required bound (MISS-S in prior DYAS notation: cancellation across
$r$ at fixed $N$ to $o(W)$, or $\limsup S/W<0.9152$) is OPEN,
parity-breaking, and Goldbach-strength at asymptotic strength
[EQUIVALENT, prior DYAS].

### 2.8 Pointwise vs averaged spectral estimates; amplifier obstruction

Every proved spectral estimate in reach is an average over a family:
spectral large sieve (Deshouillers–Iwaniec) mean square over
$|t_j|\le T$ [PROVED lit.]; Motohashi / cubic moments over the
family [PROVED lit.]; Blomer–Khan reciprocity outputs averaged over
level/twist/spectral parameter [PROVED lit.]. (MISS-SPEC) is a
single sum at a single $N$ with phases intact. Averaging
(MISS-SPEC) over $N$ in a window recovers the almost-all result,
already PROVED by other means [PROVED lit., prior DYAS]; it does
not imply the pointwise statement, and no amplifier bridges the
gap [PROVED obstructions, prior DYAS]:

- Amplify over forms $j$: target is the integer $N$, not a form;
  no known-large $\lambda_j(N)$ singles out $N$, and choosing $j$
  depending on $N$ to make $\lambda_j(N)$ large is circular
  [PROVED identification].
- Amplify over shifts $N'$ near $N$: window average permits $N$
  itself exceptional; an amplifier distinguishing one even integer
  from neighbours needs correlation with $\mathfrak S(N+h)$ beyond
  smooth small-prime dependence — that correlation is the
  conjecture [FALSE as route without new input, prior DYAS].
- Amplify over characters $\chi\bmod N$: breaks the exact identity
  unless the amplifier is $\equiv1$ on all odd $\chi$, impossible
  for amplifier length $\ll N$ by orthogonality [PROVED
  obstruction, prior DYAS].
- Amplify over zeros: average inside an EQUIVALENT reformulation
  [PROVED identification, prior DYAS].

Subconvexity amplification works because Hecke eigenvalues at
*chosen* primes are known-large at the target by Hecke relations
(e.g. $\lambda_f(p)^2-\lambda_f(p^2)=1$). Goldbach has no chosen
prime and no known-large quantity singling out $N$ [PROVED
identification, prior DYAS]. This asymmetry is structural, not a
matter of current technique alone — though "structural" here means
"no known mechanism", not a proved impossibility [OPEN].

### 2.9 Uniformity as $N$ grows

The required uniformity is $\sup_{\text{even }N\ge N_0}
|E_N(F)|/W(N)\to0$ (or the one-sided analogue). Four distinct
uniformity hazards, each invisible to averaged results [PROVED
identifications]:

1. **Singular series:** $W(N)$ absorbs
   $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$, which is $\ge1$ and can
   grow like $\log\log N$ for primorial-like $N$ [PROVED
   arithmetic, standard Mertens-type bound]. Main term is uniform
   relative to $W(N)$ by construction [HEURISTIC constant];
   error terms proved relative to $N$ must be re-examined relative
   to $W(N)$ for $N$ with many small prime factors.
2. **Residue $a=N$:** every progression is $p\equiv N\pmod d$ with
   $d$ up to $N^{1/2}$ (or beyond in Type-II ranges). Fixed-residue
   results (dispersion levels, §2.7) do not apply; Bombieri–
   Vinogradov is the quotable level $\theta=1/2$ for this sequence
   [prior DYAS assessment], giving sieve parameter $s=3\theta=1.5$,
   lower-bound function $f(s)=0$: no positive lower bound for $R$
   at all [PROVED sieve theory, prior DYAS].
3. **$\lambda_j(N)$ at composite, highly divisible $N$:** the
   spectral side sees $N$ through Hecke eigenvalues at the target
   integer itself. Averaged bounds over $j$ or over $N$ hide
   exceptional $N$; pointwise uniformity requires control for
   *every* large even $N$, including those maximising
   $|\lambda_j(N)|$ across the relevant family [OPEN].
4. **Truncation scale $z_0=N^{1/3}$ grows with $N$:** $\mathcal
   M_j(z_0)$ is a different Dirichlet polynomial for each $N$;
   estimates must be uniform jointly in $(j,N)$ with
   $z_0\to\infty$. Fixed-length polynomial results do not transfer
   [PROVED identification].

## 3. Exactness ledger: identities vs approximations

Exact identities (no error, provided nothing is dropped):
$R=G+S$, $\mathscr L=S-G$, $2G=R-\mathscr L$ [PROVED, Lean];
$C_N(F)=S_N(F)-G_N(F)$ [PROVED]; Buchstab lowering
$\mathscr L_{1/3}=\mathscr L_{1/8}+B(1/8,1/3]$ [PROVED];
Heath–Brown decomposition of $\Lambda$ on $n\le N$ [PROVED];
$\lambda(m)=-\mu(m)+\mathbf 1_{m=r^2}$ on terminal rough support,
squares $O(N^{1/2})=o(W)$ [PROVED, prior DYAS]; full $\delta$-symbol
identity [PROVED machinery]; Poisson summation [PROVED]; Voronoi
for divisor-like functions [PROVED]; Kuznetsov with full spectrum
[PROVED]; spectral reciprocity where hypotheses hold [PROVED lit.];
Type-I/II/III regrouping [PROVED reindexing];
$C_N(F)=M_N(F)+E_N(F)$ as definition of $E_N(F)$ [PROVED definition,
$M_N(F)$ HEURISTIC constant].

Approximations with tracked errors:
$\Lambda\to$ prime sum conversion, error $O_F(W/\log N)$ after
normalisation [PROVED modulo $R$ upper bound, §1.1]; dual-sum tail
truncation, error controlled by $F$-derivative norms [SKETCH,
standard]; major-arc / zero-frequency evaluation, error part of
required uniformity [SKETCH status, §2.4]; spectrum truncation
$|t_j|\le T$, tail uncontrolled at required strength [OPEN];
$\mathcal M_j(z_0)\approx L(1/2,\psi_j)^{-1}$, error uncontrolled
pointwise [FALSE as approximation, §2.3]; $\mu_{\le z_0}\to\mu$,
error is parity remainder [FALSE as approximation, §2.3];
piece-by-piece absolute values, cost full main-term scale [PROVED
identification]; coefficient $L^2$ norms, parity-blind [PROVED
identification]; switching/Harman discarding, factor $\ge2/(1-\alpha)$
loss / signed-mass loss [PROVED, prior DYAS].

The pattern [PROVED identification]: every exact step preserves the
correlation and the difficulty; every approximation that would
actually evaluate something either loses the parity margin (one
logarithm / factor 2) or assumes an estimate EQUIVALENT to the
target. No step in the chain is both exactness-preserving and
estimate-supplying at pointwise strength.

## 4. Master table: where each chain stops

| Step | Exact / approx | Error introduced | Status | Stopping point |
|---|---|---|---|---|
| Smooth $\mathscr L\to C_N(F)$, fixed $F\in C_c^\infty((0,1/2))$, $F\ge0$ | Exact reformulation (different sum) | None; difference from $\mathscr L$ is $\Theta(W)$ heuristic, no $o(W)$ comparison known | PROVED that one-sided bound for one $F$ ⇒ quantitative Goldbach | Does not stop; difficulty preserved by design (§2.1) |
| Main term $M_N(F)=2C_2(\ln2-1)W\int F$ | Heuristic identification | $E_N(F)$ defined as remainder; size unknown | Constant HEURISTIC; $E_N(F)=o(W)$ uniform OPEN; best known $E_N(F)=O_F(W)$ explicit constant | Provable interval for $C_N(F)/W$ contains $0$; no sign (§1.3) |
| $\Lambda$-normalisation conversion | Approx | $O_F(W/\log N)$ after dividing by $\log N$; prime powers $o(W)$ | PROVED modulo $R\le2.6406W$ | Benign; but $o(N)$ $\Lambda$-error is one log too weak (§1.1, §1.3) |
| Heath–Brown $\Lambda$ decomposition, $z_0=N^{1/3}$ | Exact identity on $n\le N$ | None if pieces kept signed together; $\Theta(N/\log N)$ loss if pieces bounded separately | PROVED identity; $j=1$ Type-I evaluable, parity-blind | Converts primes to $\mu_{\le z_0}$ coefficients; evaluates nothing (§2.2) |
| Truncated Möbius $\mu_{\le z_0}$ / $\mathcal M_j(z_0)$ | Exact coefficient; approx only if replaced | $\mu_{\le z_0}\to\mu$: parity remainder; $\mathcal M_j\to L(1/2,\psi_j)^{-1}$: uncontrolled pointwise; $L^2$-norm bounds: parity-blind | Not Hecke eigenvalues [PROVED]; replacements FALSE as approximations | No automorphic home; parity re-enters here (§2.3) |
| Buchstab bands / Vaughan pieces | Exact identities | None exact; Type-II remainder modulus exponent $(1+2\alpha)/3>1/2$ for $\alpha>1/4$ | $\alpha=1/4$ threshold MODEL accounting; band constants HEURISTIC | Dominant band $(1/4,1/3]$ ($-0.17048W$) beyond BV, degenerate prime detection (§2.2) |
| $\delta$-method, $Q\asymp N^{1/2}$, fixed sum $N$ | Exact full symbol; approx on truncation / main-term separation | Truncation and zero-frequency errors must be $o(N/\log N)$ uniform in $N$; not established at required uniformity | PROVED machinery; scaling SKETCH | Rewrites as moduli average; $N$ fixed in every phase; off-diagonal bound EQUIVALENT to minor arcs (§2.4) |
| Poisson / Voronoi | Exact where applicable | Dual tail truncation: $F$-norm controlled [SKETCH] | PROVED for $\mathbf1,\log,\tau$; no Voronoi for $\rho_N\lambda$, $\mu_{\le z_0}$ | Inapplicable exactly where parity lives (§2.5) |
| Kuznetsov trace formula | Exact with full spectrum | Spectrum truncation tail uncontrolled; degenerate $u v=0$ terms separate | PROVED formula; spectral expression for $C_N(F)$ SKETCH, exponent $a$ not claimed | Stops at (MISS-SPEC): spectral sum $o(N/\log N)$ uniform in $N$, OPEN (§2.6) |
| Motohashi formula | Exact for $\tau\tau$ | N/A — hypotheses fail here ($\mathcal M_j$ factor) | PROVED lit. for $\tau$; application to $C_N(F)$ FALSE | $\tau$ is Eisenstein Hecke; $\mu_{\le z_0}$ is not (§2.6) |
| Spectral reciprocity (Blomer–Khan etc.) | Exact identities for moments | Identification of our sum as a moment fails | PROVED lit.; outputs family-averaged | Moves deficit to dual family; wrong quantifier (§2.6) |
| Spectral large sieve / moment bounds | Inequalities (approx) | Coefficient $L^2$ norms discard $\mu$ signs; mean square over family only; weak for $T\ll N^{1/6}$ vs length $z_0$ | PROVED lit. | Family average ≠ single $N$; parity-blind (§2.3, §2.6, §2.8) |
| Type-II/III bilinear Kloosterman bounds | Exact forms; bounds approx | Power savings only averaged, restricted ranges | PROVED lit. classical; $N^{1/12}$ CLAIMED unrefereed | Ranges exclude moduli to $N^{1/2}$, residue $a=N$, fixed growing shift uniformly (§2.7) |
| Dispersion (BFI $4/7$, Maynard $3/5$) | Averaged variance estimates | Fixed residue, well-factorable weights assumed | PROVED lit.; inapplicable as stated here | Residue $a=N$ grows; $\mu$-weights; averaged-for-pointwise substitution forbidden (§2.7) |
| Chen switching / Harman discarding | Inequalities | Switching loss $4/(1-\alpha)$ at $\theta=1/2$, $2/(1-\alpha)$ at $\theta=1$; discarding loses signed main-term mass | PROVED bounds; asymptotic route FALSE | Bounds positive part only; sign of $C_N(F)$ untouched (§2.7) |
| Amplifier (forms / shifts / characters / zeros) | Attempted approx bridge average→pointwise | Each breaks exactness or is circular | PROVED obstructions / FALSE as route, prior DYAS | No known-large quantity singles out $N$ (§2.8) |
| Uniformity in growing $N$ | Requirement, not a step | Singular series, residue $a=N$, $\lambda_j(N)$, $z_0=N^{1/3}$ all move with $N$ | OPEN | Averaged results hide exceptional $N$; sup over even $N$ is the content (§2.9) |

## 5. What is genuinely new here, and what is not

Genuinely external / non-circular [assessment, prior DYAS]: the
automorphic spectrum in §2.6 is defined independently of Goldbach,
so a proof of (MISS-SPEC) by spectral means would be new
cancellation, not a restatement. The weighted formulation §1 makes
the required estimate a single checkable statement,
$E_N(F)=o(W(N))$ uniform (or one-sided $E_N(F)\le(1-\delta)|M_N(F)|$),
with explicit constant $M_N(F)=2C_2(\ln2-1)W(N)\int F$ [HEURISTIC
constant, PROVED implication to quantitative Goldbach]. The
exactness audit §3 separates the chain into identity steps (which
preserve difficulty) and estimate steps (which lose parity or assume
the target) with no step doing both [PROVED identification].

Not new / not obtained: no bound on $\mathscr L(N)$ or $C_N(F)$
beyond $|\mathscr L|\le2.6406W$, $|C_N(F)|\le2.6406(\max F)W$
(limsup) [PROVED status, prior DYAS]; no $\eta>0$ in
$\mathscr L\le(1-\eta)R$; no sign for $C_N(F)$; no positive count
for all large even $N$. The transformation chain is a reformulation
programme whose every estimate step currently stops at an OPEN,
parity-breaking, pointwise-uniform bound EQUIVALENT at known
strength to minor-arc control / (BL1)(ii) [prior DYAS identification].

## 6. Conjectural inputs, quarantined

None of the following is assumed anywhere above. Each is labelled
with what it would and would not give [prior DYAS assessments]:

- **GRH** [CONDITIONAL]: distribution quality $\theta=1/2$ pointwise
  in modulus, exceptional set $E(x)\ll_\varepsilon
  x^{1/2+\varepsilon}$; sieve parameter $s=1.5$, $f(s)=0$, no lower
  bound for $R$, no sign for $\mathscr L$ or $C_N(F)$. No known proof
  of Goldbach / (BL1)(ii) / $E_N(F)=o(W)$ from GRH alone [OPEN].
- **Elliott–Halberstam $\theta\to1$** [CONDITIONAL arithmetic]:
  $\liminf R/W\ge0.9152$, $\limsup S/W\le1.3203$, unseparated; lower
  constant equals parity-twist value. EH does not imply Goldbach
  [PROVED barrier identification, Polymath8b parity, prior DYAS].
- **Ramanujan conjecture $\theta=0$ for $\lambda_j(N)$**
  [CONDITIONAL]: improves pointwise Hecke bound $N^{7/64}$ to
  $N^\varepsilon$; family size $\asymp T^2$ and $\mathcal M_j(z_0)$
  correlation remain. No known deduction of (MISS-SPEC) [OPEN].
- **Lindelöf / moment conjectures for $L(1/2,\psi_j)$**
  [CONDITIONAL]: control central values on average/pointwise; the
  $\mathcal M_j(z_0)$ factor (inverse-$L$ approximation) and phase
  cancellation in the $j$-sum at fixed $N$ remain [OPEN].
- **Pointwise two-point Chowla** [OPEN ordinary form; log-averaged
  PROVED, Tao 2016]: fixed-shift translation correlation averaged
  over $n$; different geometry (reflection at growing $N$) and
  quantifier from $C_N(F)$; neither implies the other by known
  results [PROVED identification, prior DYAS]. Not assumed.
- **Hardy–Littlewood (HL-G)+(HL-S)** [HEURISTIC/OPEN]: equivalent to
  $E_N(F)=o(W)$-strength plus $R$ asymptotic via linear algebra
  [PROVED equivalence of packages, prior DYAS §3.1]; assuming it is
  assuming the conclusion.
- **Unrefereed 2026 claims** (fixed-shift Chowla / $\mu(p+2)$,
  bilinear Kloosterman $N^{1/12}$ saving) [CLAIMED]: even if correct,
  averaged over the free variable at fixed shift / restricted
  ranges; do not bound $C_N(F)$ at a single $N$ [prior DYAS
  assessment]. Not relied on.

Even granting GRH + EH + Ramanujan + Lindelöf simultaneously, no
known argument in the surveyed literature deduces
$\mathscr L(N)\le(1-\eta)R(N)$ or $E_N(F)=o(W(N))$ uniformly
[OPEN; stated as literature status, not as a proved logical
non-implication]. The missing input is not a distribution level or
an $L$-value bound; it is pointwise parity-sensitive cancellation
at fixed growing shift $N$.

## 7. Verdict

Success criterion — genuinely new unconditional cancellation
sufficient for a positive count for all large even $N$ — **not
achieved** [PROVED status]. Exactly where each chain stops:

1. **Sieve / Type-I chain** stops at the parity twist:
   $\mathscr L/R=+1$ extremal with identical congruence data at any
   level $\theta\le1$; BV gives $f(1.5)=0$, EH gives $0.9152$ vs
   $1.3203$ unseparated [PROVED ceilings / CONDITIONAL arithmetic,
   prior DYAS].
2. **Buchstab / Vaughan / Harman chain** stops at band
   $\alpha\in(1/4,1/3]$ carrying $-0.17048W$ of the $-0.20257W$
   signed mass, where Type-II modulus exponent exceeds $1/2$,
   $\Omega(m')\le2$ degenerates the decomposition, switching loses
   factor $\ge3$ at any level, and discarding is sign-blind
   [HEURISTIC constants; MODEL threshold; PROVED bounds, prior
   DYAS].
3. **Dispersion / Type-II chain** stops at residue $a=N$ growing,
   $\mu$-weights not well-factorable, variance-over-moduli
   quantifier vs single $N$ [PROVED assessment, prior DYAS].
4. **Circle-method chain** stops at minor arcs:
   $\int_{\mathfrak m}S(\alpha)A(\alpha)e(-N\alpha)d\alpha
   =o(N/\log N)$-strength uniform in $N$ is EQUIVALENT to the
   weighted target; Parseval overshoots by one logarithm, sup
   bounds are false at needed strength, binary problem has no
   spare factor [EQUIVALENT / PROVED structural shortfall, prior
   DYAS].
5. **Heath–Brown + $\delta$ + Poisson/Voronoi + Kuznetsov chain**
   is exact as reformulation and stops at (MISS-SPEC): spectral
   sum with $\lambda_j(N)L(1/2,\psi_j)^a\mathcal M_j(z_0)$ phases
   intact, $\mu$-truncations retained, $o(N/\log N)$ uniformly in
   $N$ [OPEN]. Parity re-enters through $\mathcal M_j(z_0)$ treated
   by $L^2$ norm; Motohashi/reciprocity hypotheses fail on that
   factor; all proved spectral bounds are family averages.
6. **Amplifier bridge** from averaged to pointwise stops at the
   absence of a known-large quantity singling out $N$ [PROVED
   obstructions, prior DYAS].
7. **Chowla chain** stops at geometry/quantifier mismatch:
   fixed-shift averaged translation vs reflection at growing $N$,
   pointwise [PROVED identification, prior DYAS].

The weighted decomposition $C_N(F)=M_N(F)+E_N(F)$ with
$M_N(F)=2C_2(\ln2-1)W(N)\int F$ [HEURISTIC constant] isolates the
entire difficulty in one uniform estimate: $E_N(F)=o(W(N))$ for all
large even $N$, or one-sided $E_N(F)\le(1-\delta)|M_N(F)|$, either
of which implies quantitative Goldbach [PROVED implication] and
neither of which is known [OPEN]. Best known pointwise:
$E_N(F)=O_F(W(N))$ with explicit constant and no sign [PROVED].
That is the exact stopping point of every transformation chain
audited here.

## 8. Claim ledger

| Claim | Label |
|---|---|
| $R=G+S$, $\mathscr L=S-G$, $2G=R-\mathscr L$ | PROVED (Lean, prior) |
| $\mathscr L\le(1-\eta)R$ all large even $N$, some $\eta>0$ | OPEN (governing target) |
| $C_N(F)=S_N(F)-G_N(F)$ for fixed $F\in C_c^\infty((0,1/2))$, $F\ge0$ | PROVED |
| $M_N(F)=2C_2(\ln2-1)W(N)\int F$ | HEURISTIC constant |
| $E_N(F)=o(W(N))$ uniform in even $N$ | OPEN |
| One-sided $E_N(F)\le(1-\delta)|M_N(F)|$ ⇒ $G\ge cW$ | PROVED implication; hypothesis OPEN |
| Best known pointwise $E_N(F)=O_F(W(N))$, explicit constant, no sign | PROVED modulo $R$ upper bound (prior) |
| Averaged/almost-all $E_N(F)=o(W)$ | PROVED lit. averaged (prior); exact-weight translation SKETCH; wrong quantifier |
| Heath–Brown, $\delta$-symbol, Poisson, Voronoi (divisor-like), Kuznetsov identities | PROVED machinery |
| Voronoi for $\rho_N\lambda$ / $\mu_{\le z_0}$ as a whole | FALSE (no such formula) |
| $\mu_{\le z_0}$ are Hecke eigenvalues / $\mathcal M_j(z_0)\approx L(1/2,\psi_j)^{-1}$ pointwise | FALSE as stated; approximation OPEN/uncontrolled |
| Spectral expression for $C_N^{\Lambda}(F)$ with exponent $a$ | SKETCH ($a$ not claimed) |
| (MISS-SPEC) spectral sum $o(N/\log N)$ uniform in $N$ | OPEN; EQUIVALENT at known strength |
| Motohashi / reciprocity / large sieve suffice pointwise | FALSE as stated (hypotheses fail / family averages) |
| Dispersion levels apply at residue $a=N$ with $\mu$-weights | FALSE as stated (prior assessment) |
| Switching/Harman gives asymptotic or sign | FALSE (prior) |
| Amplifier singles out $N$ | FALSE / PROVED obstruction (prior) |
| GRH / EH / Ramanujan / Lindelöf / Chowla ⇒ target by known proof | OPEN; no known deduction (prior) |
| New unconditional cancellation for all large even $N$ obtained | FALSE — not achieved; §7 |

## Sources

Internal (DYAS, 13 Dec 2026): `liouville-limit-obstruction-spectral.md`
(implication diagram, twist range, $\theta$ ceilings, minor-arc
equivalence, spectral sketch, (MISS-SPEC), amplifier obstructions),
`liouville-limit-sieve.md` (Buchstab bands, $\alpha=1/4$ threshold,
switching constants, Harman axiom (B)), `liouville-dispersion.md`
((MISS-S), dispersion mismatches, compute to $10^8$, Heath–Brown +
Kuznetsov addendum). External literature status and URLs are as
cited in those files (Motohashi, Blomer–Khan,
Blomer–Humphries–Khan–Milinovich, Deshouillers–Iwaniec spectral
large sieve, Duke–Friedlander–Iwaniec $\delta$-method, Tao
log-averaged Chowla, Pintz exceptional set, Polymath8b parity);
no new external claims are introduced here beyond standard
arithmetic explicitly marked PROVED above.
