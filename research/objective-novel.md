# DYAS minimum theorem, engine 3 — novel weights, symmetry, generating functions, circle method

DYAS internal, 13 Dec 2026. Inputs: `minimum-theorem.md` §6,
`separation-alpha-conditional.md`. **Goldbach is NOT proved. MIN is NOT
proved. No weight below proves MIN or quantitative Goldbach.** Every
claim labelled PROVED / CONDITIONAL / HEURISTIC / MODEL / OPEN /
EQUIVALENT / FALSE. MODEL = optimisation inside an explicitly stated
accounting model (heuristic densities, switching band caps, Type-I
totals); a MODEL optimum is not a theorem about primes. Identities
marked "derived here" are new to DYAS; priority in the literature is
NOT ESTABLISHED and not claimed.

Notation. $N$ even large, $z=N^{1/3}$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.66016$,
$$G=\#\{p\le N/2\text{ prime}:N-p\text{ prime}\},\quad
S=\#\{p\le N/2\text{ prime}:N-p=rs,\ z<r\le s\text{ primes}\},$$
$R=G+S$ (rough complements, $P^-(N-p)>z$), $\mathscr L=S-G$.
Heuristic [HEURISTIC]: $G/W\to C_2$, $S/W\to C_2\ln2=0.45759$,
$\mathscr L/W\to C_2(\ln2-1)=-0.20257$, $R/W\to1.11775$.
Provable inputs [PROVED, prior DYAS]: $\limsup R/W\le2.6406$;
switching $\limsup S/W\le3.1507$; linear-sieve bounds
$L_\alpha\le R_\alpha/W\le U_\alpha$ for roughness $\alpha$
($R_\alpha=\#\{p\le N/2:P^-(N-p)>N^\alpha\}$), with $U_\alpha=2.6406$
for $\alpha\ge1/6$, $L_\alpha=0$ for $\alpha\ge1/4$, $L_\alpha>0$ for
$\alpha<1/4$ (`separation-alpha-conditional.md` §§3–4).

**(MIN)** $\mathscr L\le-cW$, some $c>0$, all large even $N$.
**(QG)** $G\ge cW$, some $c>0$. MIN $\Rightarrow$ QG since
$G\ge cW+S\ge cW$ [PROVED]. The question for every novel objective
$\mathcal O$ below: does $\mathcal O\le-cW$ imply MIN, only QG, or
neither without extra input; what is its heuristic main term; what is
provable; and where is the optimum over the weight family?

**Headline.** Every weight family optimises at a boundary that is
already known: constant $w(p)$, coefficient $a(u)\equiv1$ on
semiprimes, single-scale roughness $\delta_{\alpha=1/3}$ for MIN
($\delta_{\alpha=1/2}$ for QG), $\Omega$-weight $y=1$, constant
circle-method test function. Interior/smooth/multi-scale weights are
Pareto-dominated: they either lose the implication to MIN (keeping at
most QG) or lose heuristic margin and provable bound simultaneously.
Symmetry $p>N/2$ exactly doubles the heuristic margin and exactly
doubles every provable bound; constants do not move. The weakest
one-sided circle-method form is EQUIVALENT to MIN given major arcs,
not progress. The genuinely useful outputs are exact identities
(§§2.1, 3.1, 4.1) and an LP-duality proof that Type-I totals +
switching caps have optimum exactly the trivial bound $2.6406W$
(§2.3), so no roughness profile can spend them better.

## 1. Weighted $\mathscr L$: $w(p)$, factor-size weights $a(u)$, general coefficients

### 1.1 The domination lemma — all coefficient weights at once [PROVED]

Partition configurations into prime complements ($G$), rough
semiprime complements ($S$), and everything else a weight might touch
(triples, small-factor semiprimes, semiprime+semiprime, …; "other").
Any coefficient-weighted objective has the form
$$\mathcal O_c=-\int c_G\,dG+\int c_S\,dS+\int c_O\,d(\text{other}),$$
where $c_G,c_S,c_O$ may depend on $p/N$, on factor sizes, on residues,
on anything attached to the configuration.

- **Sufficiency.** If $c_G\le1$, $c_S\ge1$, $c_O\ge0$ pointwise, then
  $\mathcal O_c\ge\mathscr L$ pointwise, so $\mathcal O_c\le-cW$
  implies MIN with the same $c$ [PROVED, elementary].
- **Necessity for coefficient logic alone.** If $c_S\le\kappa<1$ on
  some band, the mass distribution $G$-mass $g$, $S$-mass $s$ with
  $g<s<g/\kappa$ (concentrated on that band, total $<2.6406W$ for
  $g$ small) gives $\mathcal O_c<0<\mathscr L$; if $c_G>1$ somewhere,
  $g<s<c_Gg$ does the same; if $c_O<0$ somewhere, other-mass alone
  makes $\mathcal O_c$ negative with $\mathscr L=0$. So without extra
  band bounds, domination is also necessary [PROVED, LP countermodels].
- **Domination costs margin and bound.** Under heuristic densities
  (§1.2), $c_G<1$ shrinks the negative term, $c_S>1$ enlarges the
  positive term, $c_O>0$ adds positive mass: heuristic main term of
  $\mathcal O_c$ is $\ge$ that of $\mathscr L$ (less negative), with
  equality iff $c_G=1$ a.e. on $G$-density, $c_S=1$ a.e. on
  $S$-density, $c_O=0$ a.e. Likewise the provable bound obtained by
  dropping the negative term and applying switching/$R$ upper bounds
  to the positive terms is minimised at $c_S=1$, $c_O=0$ [PROVED
  within MODEL accounting; heuristic part HEURISTIC].

**Verdict [PROVED/MODEL]:** any weight that implies MIN by domination
is dominated by $\mathscr L$ itself in heuristic margin and in
provable bound. A novel weight can only help through arithmetic
structure that makes $\mathcal O_c$ *provably* smaller than its
coefficient bound — i.e. cancellation — which is exactly the
parity-breaking input MIN was supposed to avoid assuming. Weights
that violate domination imply at most QG, and only when the violation
is one-sided in the right direction (next sections).

### 1.2 Weight $w(p)$ on the prime summand

$\mathscr L_w=\sum_{p\le N/2}w(p/N)\,(\mathbf 1_{S}(p)-\mathbf 1_G(p))$,
$x=p/N\in(0,1/2]$. Heuristic densities factorise [HEURISTIC]:
$dG/W\sim2C_2\,dx$ and $dS/W\sim2C_2\,dx\cdot du/(u(1-u))$,
$u=\log r/\log N\in[1/3,1/2]$ (integrating $x$ over $(0,1/2]$ and $u$
recovers $C_2$ and $C_2\ln2$). Hence
$$\mathscr L_w/W\ \sim\ 2C_2(\ln2-1)\int_0^{1/2}w(x)\,dx
\qquad\text{[HEURISTIC]},$$
the *same* linear functional of $w$ for $G$ and $S$: the ratio
$S_w/G_w\to\ln2$ for every fixed $w\ge0$, $w\not\equiv0$. Signed or
oscillatory $w$ (e.g. $w(x)=e^{it\log(1-x)}$) multiplies both terms
by the same integral to leading order; cancelling the leading term
leaves heuristic size $O(W/\log N)$, so $\mathscr L_w\le-cW$ becomes
heuristically FALSE, not easier [HEURISTIC].

Implication: $0<w\le w_{\max}$ and $\mathscr L_w\le-cW$ give
$G_w\ge cW+S_w\ge cW$, hence $G\ge cW/w_{\max}$: **QG only**
[PROVED]. MIN follows only if $w$ is constant (then
$\mathscr L_w=w\mathscr L$ exactly), or near-constant using the
provable $S_w\le2.6406\,w_{\max}W$:
$G-S\ge c/w_{\max}-2.6406\,w_{\max}(1/w_{\min}-1/w_{\max})$ in
$W$-units, positive only if $w_{\max}/w_{\min}\lesssim1.08$ at the
heuristic-maximal $c$ [PROVED arithmetic]. Support in a subinterval
$I\subsetneq(0,1/2]$: $\mathscr L_I\le-cW\Rightarrow G_I\ge cW$
(QG), never MIN, since $S$ outside $I$ is uncontrolled [PROVED].
Support at $p\le N^\beta$, $\beta<1$: heuristic size
$O(N^\beta/\log^2N)=o(W)$, so $\le-cW$ is heuristically FALSE
[HEURISTIC]. Weight in $t=\log p/\log N$: $G$-mass density in $t$ is
$\sim2C_2N^{t-1}/t\,dt$, exponentially concentrated at $t=1$; any
$w(t)$ not $\approx$ constant near $t=1$ throws away the main term
[HEURISTIC].

Provable bound and optimisation [MODEL]: linear-sieve upper bound
$R_w/W\le2.6406\cdot2\int_0^{1/2}w$ for smooth $w\ge0$ (main term
$X_wVF(s)$ scales with $\int w$), trivial bound
$|\mathscr L_w|\le w_{\max}R\le2.6406w_{\max}W$. Heuristic margin
$\propto\int w$; margin/trivial-bound ratio is maximised iff $w$ is
constant a.e. (maximise $\int w$ subject to $\max w$ fixed), and
margin/sieve-bound ratio is exactly constant in $w$. Residue-class
weights $w(p)=\mathbf1_{p\bmod M\in A}$ with $A$ chosen so
$\ell\nmid N-p$ for $\ell\le y$: $p$-count multiplies by
$\prod(\ell-2)/(\ell-1)$, rough-complement density by the inverse
factor; product invariant — this is sieve weighting, whose optimum
at level $D$ is the Jurkat–Richert $F(s)$, $s=3\theta$, already
accounted [PROVED lit./prior DYAS]. Finite-$N$ correction: at fixed
$x$, $S/G$ ratio differs from $\ln2$ by $O(\log(1-x)/\log N)$;
concentrating $w$ near $x=1/2$ gains $o(1)$, no constant [HEURISTIC].

**Verdict:** $w(p)$ optimisation is flat-to-dominated; optimum
$w\equiv$ const [MODEL]; nonconstant $w$ implies QG only [PROVED].

### 1.3 Factor-size weight $a(u)$ on semiprimes

$\mathscr L_a=-G+\int a(u)\,dS(u)$, $u\in[1/3,1/2]$, heuristic
$S$-density $s(u)=C_2/(u(1-u))$ ($2.9707$ at $u=1/3$, $2.6406$ at
$u=1/2$), switching upper density
$b(u)=4C_2/(u(1-u)^2)$ at $\theta=1/2$ ($17.82$ at $1/3$, $21.13$ at
$1/2$; $\int b=3.1507$, $\int s=0.45759$) [HEURISTIC $s$; PROVED
switching form, prior DYAS]. Note $b(u)/s(u)=4/(1-u)\in[6,8]$:
balanced semiprimes ($u\to1/2$) are the most expensive per unit
heuristic mass under switching.

$$\mathscr L_a/W\sim C_2\Big[-1+\int_{1/3}^{1/2}a(u)\tfrac{du}{u(1-u)}\Big]
\qquad\text{[HEURISTIC]}.$$
Implication [PROVED, §1.1]: $a\ge1$ everywhere $\Rightarrow$
$\mathscr L_a\le-cW$ implies MIN; $a\le1$ (e.g. $a=u^k$, $k>0$;
$a=\mathbf1_{u>\alpha}$, $\alpha>1/3$) implies QG only
($G\ge cW+\int a\,dS\ge cW$), and is heuristically more negative
precisely because it discounts $S$.

Optimisation [MODEL, LP]: objectives are heuristic margin
$M(a)=C_2-\int a s$ and provable switching bound $B(a)=\int a b$
(dropping $-G$). Both are linear in $a$ with $s,b>0$. On the
MIN-implying region $a\ge1$: $M$ is maximised and $B$ minimised
simultaneously at $a\equiv1$; every $a>1$ on positive measure is
strictly worse in both. On the QG region $a\le1$: minimising $B$
subject to a margin gain $\int(1-a)s\ge\delta$ is an LP whose
extreme point discounts where $b/s$ is maximal first, i.e.
$a=\mathbf1_{u\le u_0}$ — a sharp roughness cutoff $\alpha=u_0>1/3$
(§2), never a smooth interior profile; pushing $\delta$ to its max
gives $a\equiv0$, i.e. $-G$, QG itself. Conversion back to MIN:
$\mathscr L=\mathscr L_a+\int(1-a)dS\le\mathscr L_a+\int(1-a)_+b$,
so for $a\le1$ the converted bound $=\int ab+\int(1-a)b=\int b=3.1507$
is *invariant* in $a$ (and $\ge\int b$ if $a>1$ somewhere)
[PROVED accounting]. Discounting $S$ and paying the switching
price to add it back nets exactly zero; with the parity-optimal
model cap $b=2s$ it nets $-\int(1-a)s<0$ (a loss), and even at the
truth $b=s$ it nets zero. Only $b<s$ would pay, impossible
asymptotically if the heuristic holds [MODEL].

Calculus check, $a(u)=u^k$: MIN region is $k\le0$;
$M'(0)=-C_2\int_{1/3}^{1/2}\frac{\ln u}{u(1-u)}du=+0.4055>0$, so
margin increases into the QG region $k>0$ and decreases into the
MIN region; optimum on $k\le0$ is the boundary $k=0$ [HEURISTIC
derivative, PROVED sign]. Same for $a$ a function of the large
factor $v=1-u$, of the ratio $s/r$ (function of $u$ alone since
$rs\asymp N$), or of $(x,u)$ jointly: §1.1 applies verbatim.

**Verdict:** $a\equiv1$ is the unique Pareto optimum for MIN
[MODEL]; $a<1$ buys heuristic margin with implication currency,
exchange rate exactly $b/s\in[6,8]$ against you on conversion.

### 1.4 $\Omega$-weights and multiplicative weights

$\mathscr L^{(y)}=-yG+y^2S$ (weight $y^{\Omega(m)}$ on rough $m$):
heuristic $C_2(-y+y^2\ln2)W$, negative for $y<1/\ln2=1.4427$,
margin magnitude maximised at $y^*=1/(2\ln2)=0.7213$ with value
$C_2/(4\ln2)=0.2381$ [HEURISTIC]. Implication [PROVED]:
$\mathscr L^{(y)}/y=-G+yS$, so MIN iff $y\ge1$, QG only iff $y<1$.
Constrained optimum on $y\ge1$ is the boundary $y=1$ (margin
$0.20257$); the unconstrained optimum $y^*$ is QG-strength. This is
`minimum-theorem.md` §6's $\Omega$-weight with the calculus done:
the margin gain $0.2381$ vs $0.20257$ is exactly the price of
dropping from MIN to QG.

Multiplicative $h$ with $h(\text{prime})=-1$ for all primes $>z$
forces $h(rs)=h(r)h(s)=+1$: $\mathscr L$ is the *unique*
multiplicative objective with prime coefficient $-1$ [PROVED].
Per-factor weights $\prod a(\ell)$ over prime factors of $m$ either
reproduce $\mathscr L$ (if $a(u)a(1-u)=1$ and prime coefficient
normalised — gauge freedom, same object) or reduce to §1.3/§1.4
after normalisation. No new multiplicative objective exists.

## 2. Multi-scale roughness

### 2.1 Exact coefficient form [PROVED, derived here]

For $\alpha\in[0,1/2]$ let
$T_\alpha=\sum_{p\le N/2}\lambda(N-p)\mathbf1_{P^-(N-p)>N^\alpha}$
($\lambda=(-1)^\Omega$). Then $T_{1/3}=\mathscr L$ (roughness
$1/3$ forces $\Omega\le2$); for $\alpha\in[1/3,1/2]$,
$T_\alpha=S_\alpha-G$ with $S_\alpha$ the semiprimes with
$r>N^\alpha$; for $\alpha<1/3$,
$T_\alpha=-G+S_{2,\alpha}-S_{3,\alpha}+S_{4,\alpha}-\cdots$.
For a signed measure $\mu$ on $[0,1/2]$, $M_\mu=\int T_\alpha\,d\mu$
has coefficient, on a complement with $\Omega=k$ and least-factor
exponent $u=\log P^-(m)/\log N$,
$$c_k(u)=(-1)^k\Phi(u),\qquad \Phi(u)=\mu([0,u))\quad\text{[PROVED]},$$
since $\mathbf1_{\alpha<u}$ integrates to $\Phi(u)$. Prime
complements have $u\to1$, coefficient $-\Phi(1)$; $S$-band
semiprimes coefficient $\Phi(u)$, $u\in[1/3,1/2]$; triples
$u\le1/3$ coefficient $-\Phi(u)$; small-$r$ semiprimes $+\Phi(u)$.

Domination (§1.1) for MIN requires $\Phi(1)\le1$, $\Phi(u)\ge1$ on
$[1/3,1/2]$, $\Phi(u)\le0$ for $u\le1/3$ (triples), $\Phi(u)\ge0$
for $u<1/3$ (small-$r$ semiprimes and quadruples): hence
$\Phi=\mathbf1_{u>1/3}$ a.e., i.e. $\mu=\delta_{1/3}$ [PROVED].
**Single-scale roughness at exactly $1/3$ is the unique multi-scale
profile implying MIN by domination.** Positive $\mu$ gives $\Phi$
nondecreasing, so $\Phi(u)\le\Phi(1)$ on the $S$-band: normalising
$\Phi(1)=1$ discounts $S$, QG only, equality iff $\mu=\delta_{1/3}$
[PROVED]. Signed $\mu$ can overshoot $\Phi>1$ on the band, but then
heuristic margin worsens (§1.1) and every sieve bound applied to
$M_\mu$ pays total variation $\|\mu\|_{TV}>1$; minimising
$\|\mu\|_{TV}$ + margin loss subject to domination gives the step
$\Phi$, $\|\mu\|_{TV}=1$ [MODEL LP].

Heuristic main terms [HEURISTIC]: $T_\alpha/W\to
C_2[\ln\frac{1-\alpha}{\alpha}-1]$ for $\alpha\in[1/3,1/2]$
(negative iff $\alpha>1/(1+e)=0.26894$; $-0.20257$ at $1/3$,
$-0.39249$ at $0.4$, $-C_2$ at $1/2$); $T_{1/4}/W\to-0.03209$,
$T_{1/5}/W\to-0.003$ (prior DYAS), and $T_\alpha/W\to0$ as
$\alpha\to0$ at rate $O(1/\log N)$-relative (mean of $\lambda$ over
shifted primes; roughness truncation is what keeps the margin
$\Theta(W)$). Mixing $\delta_{1/3}$ with mass $\varepsilon$ at
small $\alpha$ loses margin $\approx\varepsilon\cdot0.20257W$ and
imports other-band mass $\varepsilon R_\alpha\asymp\varepsilon W/\alpha$
to be converted back; optimum $\varepsilon=0$ [MODEL].

### 2.2 Profile $\phi(\alpha)$ on $[1/3,1/2]$: Pareto frontier is $\alpha$ itself

$M_\phi=\int_{1/3}^{1/2}\phi(\alpha)T_\alpha d\alpha$,
$\phi\ge0$, $\int\phi=1$: heuristic margin
$\int\phi(\alpha)C_2[\ln\frac{1-\alpha}{\alpha}-1]d\alpha$ is
minimised (most negative) at $\phi=\delta_{1/2}$ (integrand
decreasing in $\alpha$), provable switching bound
$\int\phi(\alpha)\int_\alpha^{1/2}b(u)du\,d\alpha$ also minimised
at $\delta_{1/2}$ (value $0$, object $-G$), implication to MIN
holds only at $\delta_{1/3}$. Converted-to-MIN bound:
$\int\phi(\alpha)[\int_\alpha^{1/2}b+\int_{1/3}^{\alpha}b]d\alpha
=\int_{1/3}^{1/2}b=3.1507$, invariant in $\phi$ [PROVED accounting].
The family $\alpha\in[1/3,1/2]$ is exactly the interpolation
MIN$\to$QG; smoothing the profile moves along the frontier, never
outside it. Smooth transition of $\Phi$ across $u=1/3$ over width
$\delta$: heuristic gain $\approx s(1/3)\delta W=2.97\delta W$,
conversion deficit $\approx b(1/3)\delta W=17.82\delta W$; net loss
factor $6$ [MODEL]. Sieve lower bounds do not rescue smoothing:
$\int L_\alpha d\mu=0$ for $\mu$ supported on $\alpha\ge1/4$
[PROVED input], and $\alpha<1/4$ support imports $\Omega\ge4$
contamination whose parity-model gap is best $-1.297W$ near
$\alpha=1/6$, worse than $-0.9152W$ at $1/3$
(`separation-alpha-conditional.md` §3.4) [MODEL].

### 2.3 LP duality: Type-I totals + switching caps optimum is the trivial bound [PROVED in MODEL]

Variables (in $W$-units): $g\ge0$ ($G$), $s(u)\ge0$ on $[1/3,1/2]$
($S$-density, capped $s(u)\le b(u)$ by switching), extra density
$e(t)\ge0$ on $(0,1/3)$ (all other rough$_\alpha$ complements).
Constraints: for all $\alpha\in[\alpha_0,1/3]$, any fixed $\alpha_0>0$,
$L_\alpha\le g+\int_{1/3}^{1/2}s+\int_\alpha^{1/3}e\le U_\alpha$,
and $g+\int_\alpha^{1/2}s\le U_\alpha=2.6406$ for
$\alpha\in[1/3,1/2]$. Maximise $\int s-g$ (worst-case $\mathscr L$
consistent with all Type-I totals and switching caps).

- Upper bound: $\alpha=1/3$ constraint gives
  $\int s-g\le2.6406-2g\le2.6406$. Dual certificate: weight
  $y=\delta_{\alpha=1/3}$ on that single upper constraint, $0$
  elsewhere; dual objective $U_{1/3}=2.6406$, dual constraints
  $1\ge-1$ ($g$), $1\ge1$ ($s(u)$), $0\ge0$ ($e(t)$) [PROVED].
- Feasibility attaining it: $g=0$,
  $s(u)=(2.6406/3.1507)b(u)$ (so $\int s=2.6406$, $s\le b$),
  cumulative extra $E(\alpha)=\max(0,L_\alpha-2.6406)$, a positive
  measure since $L_\alpha=2C_2e^{-\gamma}sf(s)$, $s=1/(2\alpha)$,
  is nonincreasing in $\alpha$ ($(sf)'=F(s-1)\ge0$), and total
  $\max(2.6406,L_\alpha)\le U_\alpha$ since $U_\alpha\ge2.6406$
  for all $\alpha$ ($sF(s)$ increasing, $=2e^\gamma$ at $s=3$) and
  $L_\alpha\le U_\alpha$ [PROVED given sieve $f,F$ inputs].

**Verdict [MODEL]:** the LP optimum is exactly $2.6406W$, dual
optimum is the single scale $\alpha=1/3$. Multi-scale roughness
data (all $R_\alpha$ totals, all switching caps) cannot improve
the trivial bound on $\mathscr L$ by any amount; the parity twist
is, in LP form, the feasible point $g=0$, $s$ at $84\%$ of switching
cap. Any improvement must add a constraint outside this LP —
a band lower bound, a correlation, a phase — i.e. parity-breaking
input. (Granting exact heuristic $s(u)$ shape does not help: scale
$s$ by $5.77$ and the same point is feasible with $g=0$.)

## 3. Symmetry: $p>N/2$, full sum, ordered representations

### 3.1 Exact decomposition [PROVED, derived here]

Full sums over $p<N$ prime: $G_{\rm full}=\#\{p<N:N-p\text{ prime}\}$,
$S_{\rm full}=\#\{p<N:N-p=rs,\ z<r\le s\}$,
$\mathscr L_{\rm full}=S_{\rm full}-G_{\rm full}$. Roughness still
forces $\Omega(N-p)\le2$ (triple product $>z^3=N$), so
$R_{\rm full}=G_{\rm full}+S_{\rm full}$ exactly. Split at $N/2$:
$G_-=G$, $G_+=\#\{p>N/2:N-p\text{ prime}\}$,
$S_-=S$, $S_+=\#\{p>N/2:N-p=rs,\ z<r\le s\}$ (nonempty: $rs$ ranges
over $(N^{2/3},N/2)$, $p=N-rs$). Bijection $p\leftrightarrow N-p$
gives $G_+=G-\varepsilon$, $\varepsilon=\mathbf1_{N/2\text{ prime}}$.
Hence, with $\mathscr L_\pm=S_\pm-G_\pm$,
$$\mathscr L_{\rm full}=\mathscr L_-+\mathscr L_+,\qquad
\mathscr L_--\mathscr L_+=S-S_+-\varepsilon\qquad\text{[PROVED]}.$$
There is no involution exchanging the halves inside the counted
set: $p\leftrightarrow N-p$ sends an $S$-configuration to a
composite first summand. $S_+$ has no exact relation to $S$.

Heuristic [HEURISTIC]: densities in $x=p/N$ are uniform on $(0,1)$
to leading order ($dG_{\rm full}/W\sim2C_2dx$,
$dS_{\rm full}/W\sim2C_2\ln2\,dx$; endpoint strips
$p>N-N^{2/3}$ contribute $o(W)$ since then $N-p\le N^{2/3}$ rough
forces $N-p$ prime, count $\le\pi(N^{2/3})=o(W)$ [PROVED bound]).
So $G_{\rm full}/W\to2C_2$, $S_{\rm full}/W\to2C_2\ln2$,
$\mathscr L_{\rm full}/W\to2C_2(\ln2-1)=-0.40515$: margin exactly
doubled. Provable: $R_{\rm full}\le2\cdot2.6406W=5.2812W$ (sieve
main term doubles with $X=\pi(N)$), switching
$S_{\rm full}\le6.3014W$; ratio bound/margin
$5.2812/0.40515=13.04=2.6406/0.20257$, identical [PROVED scaling].

Implication [PROVED]: $\mathscr L_{\rm full}\le-cW$ implies
$G_{\rm full}\ge cW$, i.e. QG with $c/2$; it does **not** imply MIN
(one half may be positive, the other very negative; LP countermodel
$\mathscr L_-=+W$, $\mathscr L_+=-2W$). MIN implies
$\mathscr L_{\rm full}\le-cW+o(W)$ only via the heuristic
$\mathscr L_+\approx\mathscr L_-$, not pointwise. Recovering MIN
from full + difference:
$\mathscr L_-=(\mathscr L_{\rm full}+(S-S_+-\varepsilon))/2$, so
full bound plus $|S-S_+|\le(c/2)W$ would give MIN; but $S-S_+$ is
the semiprime-complement imbalance between halves, heuristic $0$,
provable only $|S-S_+|\le R_{\rm full}\le5.2812W$, and bounding it
is a Hardy–Littlewood correlation of the same strength [OPEN].
Symmetric weight $w(x)=w(1-x)$: §1.2 verbatim, ratio invariant.
Antisymmetric weight isolates $S-S_+-\varepsilon$: heuristic main
term $0$, no margin to spend [HEURISTIC].

**Verdict:** symmetry doubles margin and bound together; constants
unchanged; implication drops MIN$\to$QG [PROVED]. FALSE as a
constant improvement.

### 3.2 Ordered representations

Ordered prime pairs $=G_{\rm full}=2G-\varepsilon$ [PROVED].
Ordered semiprime factorisations (half sum):
$S_{\rm ord}=2S-S_{\rm diag}$,
$S_{\rm diag}=\#\{p\le N/2:N-p=r^2\}\le\pi(N^{1/2})=o(W)$
[PROVED bound]; heuristic $\mathscr L_{\rm ord}=S_{\rm ord}-G\sim
C_2(2\ln2-1)W=+0.25502W>0$: $\le-cW$ heuristically FALSE
[HEURISTIC]. Ordering semiprime factors without ordering prime
pairs destroys the margin; ordering both is §3.1. Weight $1/2$ per
ordering is the original $S$.

Both-summands convolution: $f(m)=\lambda(m)\mathbf1_{P^-(m)>z}$
($-1$ prime, $+1$ rough semiprime, $0$ else),
$Q=\sum_{a=2}^{N-2}f(a)f(N-a)$. Expanding [PROVED identity]:
$$Q=G_{\rm full}-2S_{\rm full}+D,\qquad
D=\#\{a+N\text{-}a=N:\text{both rough semiprime}\}\ge0,$$
heuristic $D/W\to2C_2(\ln2)^2=0.63435$,
$Q/W\to2C_2(1-\ln2)^2=+0.12432$ [HEURISTIC] — a perfect square,
the convolution of the margin with itself. $Q\ge cW$ implies
neither MIN nor QG without an upper bound on $D$ and lower bound
on $S_{\rm full}$ ($D$ alone can carry $Q$ in LP countermodels)
[PROVED logic]. $Q$ is the coefficient of $F(\theta)^2$, not
$|F(\theta)|^2$, in §5: no positivity at fixed $N$. Averaged over even
$N\le x$, $Q(N)$ has heuristic mean $\asymp x/\log^2x$ of the same
sign [HEURISTIC]: wrong quantifier again.

## 4. Generating functions

### 4.1 Dirichlet series of rough $\lambda$ [PROVED identity, derived here]

For fixed $z$, $\Re s>1$, Euler product over $\ell>z$:
$$\sum_{P^-(m)>z}\lambda(m)m^{-s}
=\prod_{\ell>z}(1+\ell^{-s})^{-1}
=\frac{\zeta(2s)}{\zeta(s)}\prod_{\ell\le z}(1+\ell^{-s})
\qquad\text{[PROVED]},$$
using $(1-\ell^{-2s})/(1-\ell^{-s})=1+\ell^{-s}$. Hence Dirichlet
convolution $f_z=\lambda*h_z$ with $h_z(d)=\mathbf1_{d\mid P_z,
\text{ squarefree}}$, $P_z=\prod_{\ell\le z}\ell$, and
$\mathscr L_{\rm full}=\sum_{d\mid P_z}\sum_{p:\,d\mid N-p}
\lambda((N-p)/d)$ [PROVED]: $d=1$ term is the full Liouville
shift $\sum_p\lambda(N-p)$ (heuristic $o(W)$, §2.1), corrections
enforce roughness. This is a sieve decomposition in Dirichlet
clothing: $d$ ranges over squarefree $z$-smooth numbers, BV
controls $d\le N^{1/2}$ in aggregate, the tail is the parity
problem. Optimising a truncation $d\le N^\delta$ trades main-term
error against level exactly as in §2; no $\delta$ closes MIN
[MODEL]. Similarly $\sum_{P^-(m)>z}\mu(m)m^{-s}
=\zeta(s)^{-1}\prod_{\ell\le z}(1-\ell^{-s})^{-1}$ [PROVED], and
$\sum_p\mu(N-p)\mathbf1_{P^->z}=\mathscr L+o(W)$ since $\mu$ and
$\lambda$ differ only on prime squares $r^2$, count $o(W)$
[PROVED]. Dirichlet generating functions encode multiplicative
convolution; $\mathscr L$ is additive convolution, so they enter
only through such decompositions (Vaughan/Heath–Brown for
$\Lambda(N-p)$ isolating $G$ up to $o(W\log N)$: proving its lower
bound is QG/HL, cutoff optimisation moves log powers, not the
constant margin or parity [OPEN]).

Ordinary generating function: for fixed $z$,
$(\sum_px^p)(\sum_mf_z(m)x^m)$ has coefficient at $N$ equal to
$\mathscr L_{\rm full}$ *only when* $z=N^{1/3}$; $z$ depending on
$N$ means there is no single fixed product whose coefficients are
$\mathscr L(N)$ for all $N$ [PROVED caveat]. Coefficient extraction
is §5. Mellin/Dirichlet series in $N$,
$\sum_N\mathscr L(N)N^{-s}$, has no pole at $s=1$ (prime series
$\sim\log\frac1{s-1}$ times $f_z$-series $\sim(s-1)\log z$),
reflecting margin $\Theta(N/\log^2N)$; Perron/contour optimisation
gives averaged $\mathscr L$, not pointwise [HEURISTIC/MODEL].

### 4.2 Twists: archimedean and character weights

$\Re[e^{-it\log N}\sum_pf(N-p)(N-p)^{it}]$ has semiprime
coefficient $\cos(t(u-1)\log N)\le1$ in $u$: §1.3 with oscillatory
$a(u)$, QG at best, and in fact not even QG without separately
bounding the oscillatory $S$-integral, whose heuristic main term
is $O(W/(t\log N))$ by Riemann–Lebesgue in $u$ but whose error
bound $o(W)$ is semiprime-correlation (HL) strength [HEURISTIC
main term; OPEN error]. Character twist $\chi(N-p)$,
$\chi\bmod q$ nonprincipal: prime and semiprime complements are
equidistributed over residue classes mod $q$ to leading heuristic
order (semiprime symbol $\chi(r)\chi(s)$ symmetric), ratio
$S_\chi/G_\chi\to\ln2$ on each class with $\chi\ne0$; classes with
$\chi(N-p)=0$ kill both terms (roughness). No constant gain
[HEURISTIC]. Weight $(m/N)^k$ on complement $=$ §1.2 weight
$(1-x)^k$; weight $(\log m/\log N)^k=1+O(1/\log N)$ on
$m\in[N/2,N]$: negligible [PROVED expansion].

**Verdict:** generating functions repackage sieve/Vaughan/circle
decompositions; every optimisation inside them lands on a boundary
already listed. No new implication [MODEL].

## 5. Circle method, weakest one-sided $\Re$ form

Full sum (half sum identical with $A_-$ over $p\le N/2$, margin
halved): $A(\theta)=\sum_{p<N}e(p\theta)$,
$B(\theta)=\sum_{m<N}f(m)e(m\theta)$,
$\mathscr L_{\rm full}=\int_0^1A(\theta)B(\theta)e(-N\theta)d\theta$
[PROVED identity]. Major arcs $\theta\approx a/q$, $q\le(\log N)^A$:
$A$ by Siegel–Walfisz, $B$ by distribution of rough $\lambda$ in
residue classes mod $q$ (prime part Siegel–Walfisz; semiprime part
sum over $r>z$ of prime counts in APs mod $q$) — main term
$-0.40515W+o(W)$ is a standard-adaptation claim, **not proved in
this note** [MODEL]. Granting it, MIN is equivalent to the weakest
one-sided minor-arc bound
$$\Re\int_{\mathfrak m}A(\theta)B(\theta)e(-N\theta)d\theta
\le(0.40515-c)W\quad\text{[EQUIVALENT to MIN given major arcs]},$$
formally weaker than $|\text{minor}|\le(0.40515-c)W$ or $o(W)$:
error may be large imaginary or negative-real. No known estimate
sees this sign at fixed $N$; all minor-arc technology is
absolute-value/$L^2$ [PROVED assessment, prior DYAS spectral §].

Why absolute bounds cannot reach it [PROVED arithmetic]:
$\|A\|_2^2=\pi(N)\sim N/\log N$,
$\|B\|_2^2=R_{\rm full}\sim2.23550W$ [HEURISTIC $R_{\rm full}$;
PROVED $\le5.2812W$], so Cauchy gives
$|\mathscr L_{\rm full}|\le\sqrt{\pi(N)R_{\rm full}}
\sim\sqrt{2.23550\log N}\,W$: overshoot $\sqrt{\log N}$ over the
$W$ scale, before constants. Minor arcs retain a positive
proportion of $\|A\|_2^2$ (major arcs with $q\le(\log N)^A$ capture
only an $O(\log\log N/\log N)$ proportion of the $L^2$ mass in the
standard major-arc model), so the
needed bound is asymptotic orthogonality of $A$ and
$\overline{Be(-N\cdot)}$ on $\mathfrak m$ with inner product
$\le0.40515/\sqrt{2.23550\log N}\to0$ relative to norms — the HL
correlation itself [MODEL]. Sup-norm route:
$\int_{\mathfrak m}|AB|\le\sup_{\mathfrak m}|A|\cdot\|B\|_1$,
$\|B\|_1\le\|B\|_2\sim\sqrt N/\log N$, needs
$\sup_{\mathfrak m}|A|\ll\sqrt N\log N$; but $\theta$ near $a/q$
with $q$ just above the major-arc cutoff $Q$ has
$|A(\theta)|\asymp N/(Q\log N)$ [HEURISTIC sharpness], forcing
$Q\gg\sqrt N$, where major-arc AP approximation pointwise is
unavailable (BV/GRH level $1/2$ is averaged, and $B$'s roughness
level is $z=N^{1/3}$). Optimising $Q$ moves the wall, never
through it: threshold $Q\asymp\sqrt N$ exactly [MODEL].

Test-function weight $F(p/N)$ in $A$: heuristic margin
$\propto\int_0^1F$, $L^2$ cost $\propto\sqrt{\int_0^1F^2}$; ratio
maximised iff $F$ constant (Cauchy–Schwarz), narrow support loses
$\sqrt{|\operatorname{supp}F|}$ [PROVED variational]. Weight
$F(\theta)\ge0$ inside the circle integral $=$ convolution
smoothing in $p$/$N$ $=$ §1.2/§2, QG only unless $F\equiv1$.
Positivity kernel $|A(\theta)|^2$ gives prime-difference
autocorrelations $\sum_{p_1,p_2}f(N-p_1+p_2)$, an averaged/shifted
objective, not $\mathscr L(N)$ [PROVED identity; wrong quantifier].

**Verdict:** weakest $\Re$ form is the cleanest statement of the
missing estimate and is EQUIVALENT to MIN modulo major arcs;
provable bound overshoots by $\sqrt{\log N}$ in $L^2$ and by
$N^{1/2}/Q$ in sup norm [MODEL]. OPEN.

## 6. Synthesis

| family | implies | heuristic margin | provable bound | optimum | verdict |
|---|---|---|---|---|---|
| $w(p)$, $x=p/N$ | QG; MIN iff const | $-0.20257\cdot2\!\int\!w$ | $2.6406\max w$ | $w\equiv$const | dominated [MODEL] |
| $a(u)$ semiprime | MIN iff $a\ge1$ | $C_2[-1+\int a\,du/u(1-u)]$ | $\int ab$, $b/s\in[6,8]$ | $a\equiv1$ | Pareto [MODEL] |
| $\Omega$-weight $y$ | MIN iff $y\ge1$ | $C_2(-y+y^2\ln2)$ | — | $y=1$ (boundary); $y^*=0.7213$ QG | [HEURISTIC] |
| multi-scale $\mu$ | MIN iff $\mu=\delta_{1/3}$ | $\int\phi\,m(\alpha)$ | LP opt $2.6406$ | $\delta_{1/3}$ MIN, $\delta_{1/2}$ QG | [PROVED/MODEL] |
| full sum $p<N$ | QG | $-0.40515W$ | $5.2812W$ | — | constants invariant [PROVED] |
| ordered $S_{\rm ord}$ | neither | $+0.25502W$ | — | — | FALSE margin [HEURISTIC] |
| $Q=\sum f(a)f(N-a)$ | neither | $+0.12432W$ | — | — | $D$ uncontrolled [PROVED] |
| Dirichlet/twists | QG at best | ratio $\ln2$ invariant | sieve/Vaughan | boundary | repackaging [MODEL] |
| circle $\Re$ minor | MIN (given major) | $-0.40515W$ main | $\sqrt{\log N}\,W$ $L^2$ | $F\equiv$const, $Q\asymp\sqrt N$ wall | EQUIVALENT, OPEN |

Three exact identities derived here, for reuse: coefficient form
$c_k(u)=(-1)^k\Phi(u)$ for multi-scale roughness with uniqueness
$\mu=\delta_{1/3}$ (§2.1); half/full decomposition
$\mathscr L_{\rm full}=\mathscr L_-+\mathscr L_+$,
$\mathscr L_--\mathscr L_+=S-S_+-\varepsilon$ (§3.1); Dirichlet
series $\sum_{P^->z}\lambda(m)m^{-s}
=\zeta(2s)\zeta(s)^{-1}\prod_{\ell\le z}(1+\ell^{-s})$ (§4.1).
One LP theorem: Type-I totals at all roughness scales plus
switching caps have worst-case $\mathscr L$ exactly $2.6406W$,
dual certificate $\delta_{\alpha=1/3}$ (§2.3) [MODEL].

**Bottom line.** Novel weights do not move the minimum theorem.
The optimisation landscape has no interior optimum: every family
is linear in the weight with positive densities, so optima are
extreme points, and the extreme points are the known objectives —
$\mathscr L$ itself for MIN, $-G$ for QG, $-R_\alpha$ for sieve
lower bounds. What a weight gains in heuristic margin it pays in
implication strength at an exchange rate set by $b/s\in[6,8]$
(switching), $2$ (parity-optimal model), or $1$ (truth) — never
below $1$, which is the parity wall restated as a price. Symmetry
and generating functions are exact repackagings with invariant
constants. The circle method's one-sided $\Re$ bound is the
weakest sufficient form and is equivalent to MIN given major
arcs. **MIN, QG, and Goldbach remain unproved; the missing input
is still a single parity-breaking estimate, and no choice of
objective function manufactures it.**
