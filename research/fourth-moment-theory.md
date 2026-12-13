# DYAS fourth-moment theory engine

DYAS internal, 13 Dec 2026. Inputs: `objective-variation-band.md` §1,
`objective-attempt.md`, `alternatives.md` BL4, `minimum-theorem.md` §5,
`liouville-limit-heuristic-averaged.md` §3.
**MIN NOT proved. Goldbach NOT proved. No power-saving fourth moment is
proved here or known.**
Labels: PROVED / DERIVABLE (standard adaptation, not in literature in this
exact form) / HEURISTIC / OPEN / FALSE / EQUIVALENT. EQUIVALENT is used
only where both directions are proved or explicitly modelled; otherwise
the exact one-way implication is stated.

Notation: $N$ even, $\mathscr L=S-G$, $R=G+S$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$f(N)=\mathscr L(N)/W(N)$, $f_0=C_2(\ln2-1)=-0.20257$ [HEURISTIC limit],
**(MIN)** $\mathscr L(N)\le -cW(N)$ for all large even $N$, some $c>0$
[OPEN]. Prior inputs used without re-proof: $|f(N)|\le2.6406+o(1)$
[PROVED, prior DYAS], heuristic $\operatorname{Var}f\sim
c_{\rm var}\log^2x/x$, $c_{\rm var}\approx0.57$–$0.61$ fitted
[HEURISTIC + VERIFIED-TO-BOUND], heuristic mean drift
$\bar f-f_0\sim-0.709/\log x$ [HEURISTIC model, prior DYAS].

## 0. Headline verdicts

1. **Centring correction to prior §1** [PROVED arithmetic from HEURISTIC
   drift]: two-sided $\mu_4$ about $f_0$ does **not** have truth
   $\sim1.08\log^4x/x^2$. The mean drift $-0.709/\log x$ dominates it:
   $\mu_4(f-f_0)\sim(0.709/\log x)^4\approx0.25/\log^4x$ [HEURISTIC], so
   $\mu_4(f-f_0)\ll x^{-1-\eta}$ is heuristically **FALSE**. The viable
   targets are (a) window-centred $\mu_4(f-\bar f_I)$, truth
   $\sim1.08\log^4x/x^2$ [HEURISTIC], and (b) one-sided
   $\mu_4^+=\frac1M\sum(e)_+^4$, $e=f-f_0$, whose truth is even smaller
   because the drift is negative [HEURISTIC]. Prior §1's arithmetic is
   correct for (a)/(b); its definition $e=f-f_0$ with two-sided $\mu_4$
   was not.
2. **Sharp threshold** [PROVED]: on a window of $M$ evens, $\mu_4^+$
   (centred or one-sided about $f_0$) forces $<1$ exception at level
   $\delta$ iff $\mu_4^+<\delta^4/M$; $\mu_4^+=o(1/M)$ suffices, no
   $\eta$ needed. Dyadic: $\mu_4^+=o(1/x)$; $H=x^\theta$:
   $\mu_4^+=o(x^{-\theta})$. The commonly quoted $\ll x^{-1-\eta}$ is
   sufficient, not necessary.
3. **Provable today**: $\mu_2,\mu_4\ll_A(\log x)^{-A}$, any fixed $A$,
   dyadic and (for the $G$-analogue, hence DERIVABLE for $\mathscr L$)
   short windows $H\gg x^{1/3+\varepsilon}$ [DERIVABLE, §5]. Best
   provable power of $x$: exponent $0$. Gap to needed: factor
   $\asymp x/(\log x)^A$ dyadic — essentially the whole power.
4. **Logical strength** [PROVED implications + MODEL counterexamples,
   §7]: needed $\mu_4$ bound is **strictly stronger than MIN**, not
   weaker and not equivalent: it implies $\sup_I(f-\bar f_I)=o(1)$,
   i.e. uniform convergence with margin, while MIN (even with mean and
   boundedness) does not imply any $\mu_4$ bound. Its advantage is
   purely formal: an $L^4$/correlation quantity may admit averaged
   technology that a sup bound does not. But the target strength is
   pointwise, and even $\mu_4\ll x^{-\eta}$ for tiny $\eta>0$ would be
   quasi-Riemann-Hypothesis strength in the Siegel-zero scaling
   [MODEL, §6.3].
5. **BL4 translation** [PROVED scaling, §7.3]: BL4
   $\sum_{X<N\le2X}|R_\Lambda(N)-\mathfrak S(N)N|^4=o(X^4)$ is exactly
   normalised $\mu_4=o(1/X)$ for weighted Goldbach — the same sharp
   threshold, borderline sufficient by little-$o$. It implies uniform
   Hardy–Littlewood asymptotic, hence Goldbach, but not MIN; DYAS
   $\mu_4$ implies MIN, hence quantitative Goldbach, but not BL4.
   Neither implies the other without a companion moment for $R$ or $S$
   [PROVED algebra].

## 1. Precise definitions

Window $I=I(x,H)=\{N\text{ even}:x<N\le x+H\}$, $M=|I|=H/2+O(1)$.
Dyadic window: $H=x$, $I=(x,2x]$, $M\sim x/2$. Short window:
$H=x^\theta$, $0<\theta\le1$.

$$\bar f_I=\frac1M\sum_{N\in I}f(N),\qquad
e(N)=f(N)-f_0,\qquad d_I(N)=f(N)-\bar f_I .$$

Four distinct fourth moments, which must not be conflated:

$$\mu_4^{f_0}=\frac1M\sum_I e(N)^4,\qquad
\mu_4^{\rm cent}=\frac1M\sum_I d_I(N)^4,\qquad
\mu_{4,I}^{+}=\frac1M\sum_I (d_I(N))_+^4,\qquad
\mu_4^{+}=\frac1M\sum_I (e(N))_+^4,$$
where $(t)_+=\max(t,0)$. Similarly $\mu_2^{\rm cent}=\frac1M\sum d_I^2$.
Weighted variants: for weights $w_N\ge0$, $\sum_I w_N=1$,
$\mu_{4,w}^+=\sum_I w_N(d_I(N))_+^4$; uniform weights $w_N=1/M$ recover
$\mu_{4,I}^+$. Weights of singular-series type ($w_N\propto W(N)$ or
$\mathfrak S(N)$) are $\asymp1/M$ up to $\log\log x$ factors [PROVED,
$1\le\prod_{\ell\mid N}(\ell-1)/(\ell-2)\ll\log\log x$], so they change
constants/log factors, never the exponent [PROVED arithmetic].

Relations [PROVED algebra]: with $\bar e_I=\bar f_I-f_0$,
$$\mu_4^{f_0}=\mu_4^{\rm cent}+4\bar e_I\cdot\tfrac1M{\textstyle\sum}d_I^3
+6\bar e_I^2\mu_2^{\rm cent}+\bar e_I^4 .$$
Since $\bar e_I\sim-0.709/\log x$ [HEURISTIC] while
$\mu_2^{\rm cent}\sim0.6\log^2x/x$ [HEURISTIC], the term $\bar e_I^4$
dominates $\mu_4^{f_0}$: verdict 1. Centring at $f_0+d/\log x$ with any
fixed $d$ does not repair this unless $d$ matches the true drift to
$o(x^{-1/4}\log x)$ accuracy, which no heuristic coefficient supplies
[PROVED arithmetic]. **Only window-mean centring, or one-sided
truncation about $f_0$ (drift negative, hence harmless), gives a target
that is heuristically true at the needed strength** [HEURISTIC].
$\mu_{4,I}^+\le\mu_4^{\rm cent}$ and $\mu_4^+\le\mu_4^{f_0}$ [PROVED];
heuristically $\mu_{4,I}^+\sim\tfrac12\mu_4^{\rm cent}$ by near-symmetry
of fluctuations [HEURISTIC], while $\mu_4^+$ is super-Gaussian small:
$(e)_+>0$ requires a fluctuation exceeding $0.709/\log x\approx
0.9\sqrt x/\log^2x$ standard deviations [HEURISTIC arithmetic]. The
weakest sufficient target is therefore $\mu_4^+$ about $f_0$ — but no
known method bounds the one-sided moment better than the two-sided
centred one, since all current inputs are $L^2$/Parseval (absolute
value) inputs [assessment, §4–5].

## 2. The proved mean input, exact status

The transfer needs $\bar f_I\le-m$ for some fixed $m>0$ (then deviation
$\le m-c$ gives MIN on $I$). Exact status, by window:

- **Ratio of sums, dyadic/cumulative** [PROVED, prior DYAS §3.1]:
  $\sum_{\text{even }N\le x}\mathscr L(N)\sim(\ln2-1)x^2/(4\log^2x)$,
  $\sum W(N)\sim x^2/(4C_2\log^2x)$, ratio $\to f_0$. Proof by swapping
  sums + PNT; no Hardy–Littlewood input. This is a $W$-weighted mean
  of $f$, not $\bar f_I$.
- **Mean of the ratio, dyadic** [DERIVABLE]: $\bar f_I\to f_0$ follows
  from almost-all $f(N)\approx f_0$ (exceptions $O_A(x(\log x)^{-A})$)
  plus $|f|=O(1)$ [PROVED consequence]. Almost-all for weighted $G$ is
  [PROVED lit., 1937/38]; for unweighted $G,S,\mathscr L$ simultaneously
  it is a standard adaptation (replace one $\Lambda$-sequence by
  $(\log m)\mathbf1_{\text{rough semiprime}}$, Siegel–Walfisz on major
  arcs, de-weight dyadically), sketched in prior DYAS but not written
  verbatim in literature found [DERIVABLE, not PROVED lit.].
- **Short windows $H\gg x^{1/3+\varepsilon}$**: Perelli–Pintz (1992/93)
  almost-all asymptotic in interval for weighted $R_\Lambda$
  [PROVED lit.]; same adaptation gives $\bar f_I\to f_0$ and
  $\mu_2^{\rm cent},\mu_4^{\rm cent}\ll_A(\log x)^{-A}$ on such windows
  [DERIVABLE].
- **Short windows $x^{7/120+\varepsilon}\ll H\ll x^{1/3}$**: Grimmelt
  (2022) gives almost-all *positivity* $G(N)>0$, exceptions
  $O_{A,\varepsilon}(H(\log x)^{-A})$ [PROVED lit.]. This does not give
  $\bar f_I\to f_0$ or any $\mu_4$ bound for $\mathscr L$ [PROVED
  distinction: positivity of $G$ is compatible with $f$ near $+2$].
  Mean of ratio on such windows: [OPEN] as stated; first-moment
  ratio-of-sums on short windows by crude PNT needs
  $H\gg x\exp(-c\sqrt{\log x})$ [PROVED arithmetic from PNT error];
  Bombieri–Vinogradov-type averaging should lower this, but no exact
  theorem is quoted here [OPEN/DERIVABLE assessment].
- **One-sided $\mu_4^+$ about $f_0$ needs no mean input at all**
  [PROVED]: $f(N)>-c\Rightarrow e(N)>|f_0|-c=:\delta$, Markov directly.
  The mean is only needed for the window-centred formulation. Prior
  statements "μ₄ bound + proved mean ⇒ MIN" are correct for centred
  $\mu_4$ and unnecessarily weak for $\mu_4^+$.

## 3. Union/maximal arithmetic, exact

[PROVED throughout.] For $\delta>0$,
$$\#\{N\in I:d_I(N)>\delta\}\le M\mu_{4,I}^+/\delta^4,\qquad
\sup_I d_I\le (M\mu_{4,I}^+)^{1/4},$$
and identically with $e,\mu_4^+$. Both are sharp from $\mu_4$ alone:
one spike of size $\delta$, rest $0$, saturates Markov up to constants
[MODEL]. Hence:

- $\mu_{4,I}^+=o(1/M)$ $\Rightarrow$ $\sup_I d_I=o(1)$; with
  $\bar f_I\to f_0$, MIN on $I$ with any $c<0.20257$ eventually.
  Tiling dyadic windows gives MIN [PROVED implication].
- $\mu_{4,I}^+\ll M^{-1-\eta}$ $\Rightarrow$ $\sup_I d_I\ll M^{-\eta/4}$:
  polynomial-rate uniform convergence [PROVED]. Converse FALSE:
  $d_I\equiv M^{-\eta/4}$ for all $N$ has sup at that rate but
  $\mu_4=M^{-\eta}\gg M^{-1-\eta}$ [MODEL]. So needed $\mu_4$ =
  sup bound **plus sparsity** of near-maximal deviations; strictly
  between $\sup=o(1)$ and $\sup=O(M^{-1/4-\eta/4})$ in strength.
- Needed exponent by window: $H=x^\theta\Rightarrow\mu_4^+=o(x^{-\theta})$
  per window, uniformly in window position to tile $[x,2x]$
  [PROVED arithmetic]. Shorter windows weaken the exponent but not the
  content: each window's bound still excludes every exception inside
  it, and $x/H$ windows must all satisfy it. $H=O(1)$: $\mu_4^+=o(1)$
  is exactly $\sup e_+=o(1)$, the pointwise statement [PROVED].
- Higher moments $\mu_{2k}^+$: needed $o(1/M)$ for every fixed $k$
  [PROVED, Markov]; truth $\sim(2k-1)!!\,\sigma^{2k}\asymp
  \log^{2k}x/x^k$ [HEURISTIC]; provable $\ll_{k,A}(\log x)^{-A}$ via
  $\mu_{2k}\le(\sup|d|)^{2k-2}\mu_2$ [DERIVABLE from §5]. Larger $k$
  shrinks truth, leaves needed and provable unchanged: no gain
  [PROVED arithmetic]. $k$ growing like $\log x$ would need sharp
  moments with controlled constants; Siegel–Walfisz constants depend
  on $k$ through $A$: [OPEN], no current route.
- $\mu_2$ dyadic union bound FALSE even at truth (leaves
  $\sim30\log^2x$ allowed exceptions at $\delta=0.1$) [PROVED
  arithmetic from HEURISTIC variance, prior §1.4]. Fourth moment is
  the first viable moment; at truth allowed exceptions
  $\sim5400\log^4x/x\to0$ [PROVED arithmetic from HEURISTIC $\mu_4$].

## 4. Correlation expansion of $\mu_4$

Freeze roughness at $z=x^{1/3}$, $a_m=\lambda(m)\mathbf1_{P^-(m)>z}$,
$a_m^2=\rho(m)$, and write $\mathscr L(N)\approx\sum_{p\le N/2}a_{N-p}$.
[MODEL simplification: exact $\rho_N$ has threshold $N^{1/3}$ varying
with $N$ and $p\le N/2$ boundary; strip error heuristically
$O(W/\log x)$ per $N$, which is $\gg$ fluctuation scale
$\sigma W\asymp W\log x/\sqrt x$ — any real proof must handle
$\rho_N$ exactly, e.g. via major-arc model of $W(N)$; the expansion
below identifies the correlation content, it is not a proof skeleton
with errors controlled.]

$$\sum_{N\in I}\mathscr L(N)^4
=\sum_{p_1,p_2,p_3,p_4}\sum_{N\in I}\prod_{i=1}^4 a_{N-p_i}
=\sum_{p_1}\sum_{h_2,h_3,h_4}\Bigl[\prod_{i\ge2}\mathbf1_{p_1-h_i\
\text{prime}}\Bigr]\sum_m a_m a_{m+h_2}a_{m+h_3}a_{m+h_4}$$
with $h_i=p_1-p_i$, $m=N-p_1$ ranging over a shifted window
[PROVED identity given frozen model]. Classification by equality
pattern of the $p_i$ [PROVED identification]:

- **All equal** ($h_i=0$): $\sum_N\sum_p\rho(N-p)=\sum_NR(N)\approx
  1.118\,MW$ [HEURISTIC main; upper bound PROVED]. Normalised
  contribution to $\mu_4$: $\asymp1/W^3\asymp\log^6x/x^3$, negligible
  vs truth $\log^4x/x^2$ [PROVED arithmetic from HEURISTIC main].
- **Two pairs** (3 pairings, e.g. $p_1=p_2\ne p_3=p_4$): terms
  $\sum_N R(N)^2$-type, normalised $\asymp1/W^2\asymp\log^4x/x^2$ —
  the Wick/Gaussian scale $3\sigma^4$ [HEURISTIC]. Coefficient is
  only correct after centring cancellations against distinct-index
  terms; pairings alone do not give $3c_{\rm var}^2$ [PROVED algebra
  point below].
- **Triple+single / pair+two singles**: $a_m^2a_{m+h}a_{m+k}
  =\rho(m)\lambda(m+h)\lambda(m+k)$-type: two-point Chowla
  correlations of $\lambda$ at shifts $h,k$, restricted to rough $m$,
  with two/three prime conditions on complements [PROVED
  identification]. Pointwise in $(h,k)$: [OPEN] (Chowla-strength).
- **All distinct**: $\lambda(m+h_2)\lambda(m+h_3)\lambda(m+h_4)$
  (times $\lambda(m)$) with four prime conditions
  $p_1,p_1-h_2,p_1-h_3,p_1-h_4$ prime: simultaneous Hardy–Littlewood
  prime-quadruplet + four-point Chowla content pointwise in shifts
  [PROVED identification; OPEN pointwise]. Averaged over shifts with
  prime weights — which is what the expansion actually sums — this is
  exactly the circle-method major-arc computation: singular series
  main term, log-saving error [DERIVABLE, §5]. Averaged Chowla
  precedents (Matomäki–Radziwiłł–Tao shift-averaged; Tao
  logarithmically averaged two-point Chowla [PROVED lit.]) show
  averaged $\lambda$-correlations can break parity, but at $o(1)$
  relative accuracy, not the relative $o(1/x)$ accuracy needed here
  [PROVED scale comparison below].

**Centring cancellation scale** [PROVED arithmetic]: write
$\mathscr L(N)=\mu_N+\Delta(N)$, $\mu_N=\bar f_I W(N)$ (or $f_0W(N)$).
$\sum\Delta^4$ expands into five terms each of size $\asymp MW^4$
($f_0^4$, $4f_0^3\bar f$, …) cancelling to
$MW^4\mu_4^{\rm cent}\asymp MW^4\log^4x/x^2$ at truth, and needing
$\le o(MW^4/x)$ for the union bound. So the quadruple correlation sums
must be evaluated to **relative accuracy $o(1/x)$** (needed) /
$O(\log^4x/x^2)$ (truth), whereas major-arc evaluations deliver
relative accuracy $(\log x)^{-A}$ [DERIVABLE, §5]. The missing factor
is a full power of $x$ in relative accuracy of correlation sums. Same
for $\mu_2$: relative $\log^2x/x$ needed for truth, $(\log x)^{-A}$
available. This is the precise sense in which $\mu_4$ is not a
"variation" softening: it demands power-saving evaluation of
four-point prime–Liouville correlations on average over shifts.

## 5. Circle-method formulation; known bounds

Weighted normalisation (cleaner Fourier): $S(\alpha)=\sum_{n\le x}
\Lambda(n)e(n\alpha)$, $A(\alpha)=\sum_m a_m(\log m)e(m\alpha)$,
$C(N)=\sum_{n+m=N}\Lambda(n)a_m\log m$, main term
$\approx(\ln2-1)\mathfrak S(N)N$ [HEURISTIC pointwise; major-arc model
DERIVABLE], error $E(N)=C(N)-\text{main}(N)$, normalised error
$\asymp e(N)$ up to drift/log factors [MODEL identification].

**Parseval identities** [PROVED]:
$$\sum_N|E(N)|^2=\int_0^1|\widehat E(\alpha)|^2d\alpha,\qquad
\int_0^1|S(\alpha)|^4d\alpha=\sum_N R_\Lambda(N)^2,$$
where $R_\Lambda=\Lambda*\Lambda$ is weighted Goldbach count. The
second is **additive energy of primes**: $\int|S|^4\asymp x^3$
[DERIVABLE: major arcs give main term $cx^3$, minor arcs
$\le\sup_{\rm minor}|S|^2\int|S|^2$ with $\int|S|^2=\sum\Lambda^2\sim
x\log x$ [PROVED] and Vinogradov–Vaughan
$\sup_{\rm minor}|S|\ll_Ax(\log x)^{-A}$ for major arcs
$q\le(\log x)^B$, $B$ large [PROVED lit.]; Ramaré–Ruzsa dense-prime
energy bounds and Bourgain/Green–Tao/Ramaré restriction theory give
$L^r$ bounds $\|S\|_r\ll x^{1-1/r}(\log x)^{O(1)}$, $r>2$ [PROVED
lit.]]. Crucially $\int|S|^4$ controls $\sum_N|R_\Lambda(N)|^2$ —
$\mu_2$-type information about counts — **not** $\sum_N|E(N)|^4$.
Fourth moment over $N$ of a convolution is an 8-variable correlation
($n_i+m_i$ all equal, $i=1..4$) [PROVED identification, §4], with
Fourier form a triple integral over $\alpha_1+\alpha_2+\alpha_3+
\alpha_4=0$ of $\prod S(\alpha_i)A(\alpha_i)$, not a single $L^4$
norm. Hausdorff–Young $\|E\|_{\ell^4}\le\|\widehat E\|_{L^{4/3}}$
loses a factor $\asymp\sqrt x$ against the needed bound [PROVED
scaling]; interpolation $\sum|E|^4\le\sup|E|^2\sum|E|^2$ with trivial
$\sup|e|=O(1)$ is the best current route from $L^2$ inputs
[DERIVABLE]. Large sieve $L^4$ (fourth moments of Dirichlet
$L$-functions, Heath–Brown/Soundararajan/Young [PROVED lit.]) controls
character sums on major arcs in mean over characters; it feeds
exceptional-set bounds, not power-saving $\mu_4$ for $e$ [assessment].

**Provable $\mu_2,\mu_4$** [DERIVABLE, prior §1.3]: major arcs give
main term, minor arcs $\sup_{\rm minor}|S|\ll_Ax(\log x)^{-A}$ times
$\|A\|_2^2=\sum a_m^2\log^2m\asymp x\log x$ [PROVED, Mertens] gives
$\sum_N|E(N)|^2\ll_Ax^3(\log x)^{-A}$, i.e.
$\mu_2^{\rm cent}\ll_A(\log x)^{-A}$ after normalisation, any fixed
$A$; then $\mu_4^{\rm cent}\le(\sup|d|)^2\mu_2^{\rm cent}
\ll_A(\log x)^{-A}$ [DERIVABLE]. Constants ineffective for large $A$
via Siegel–Walfisz [PROVED lit. mechanism]. **Best provable exponent
of $x$ in $\mu_4$: $0$; best log power: arbitrary fixed $A$. No
power-saving $\mu_2$ or $\mu_4$ for $e$ is known** [OPEN];
$\mu_2^{\rm cent}\ll x^{-1-\eta}$ is heuristically FALSE (truth
$\asymp\log^2x/x$) [HEURISTIC].

**Exceptional-set power savings are a different statement** [PROVED
distinction]: Montgomery–Vaughan (1975) $E(x)=\#\{\text{even }N\le x:
G(N)=0\}\ll x^{1-\delta}$, $\delta>0$ effective [PROVED lit.];
Pintz (2018) $E(x)<x^{0.72}$, ineffective [PROVED lit.]; Zhao
$x^{0.70}$ claimed in preprint [CLAIMED, not verified here, not used].
Mechanism: if $G(N)=0$, minor-arc integral must cancel major-arc main
$\asymp N$; summing over the exceptional set and bounding major-arc
contributions via zero-density estimates (Gallagher; Heath–Brown
zero-free/density refinements) with Pintz's explicit formula retaining
near-$1$ zero contributions in the "main term" bounds how many $N$
can cancel fully [PROVED lit. mechanism]. It bounds the **zero set**,
not moderate deviations: $e(N)>\delta$ on a set of density
$(\log x)^{-A}$ is fully compatible with $E(x)<x^{0.72}$ [PROVED
logic]. GRH gives $E(x)\ll x^{1/2}\log^3x$ [CONDITIONAL lit.] and
still no power-saving $\mu_4$ by known arguments [assessment]:
minor-arc sup remains Vinogradov–Vaughan log-saving at
$q\le(\log x)^B$ cutoffs, and widening major arcs imports
primes-in-progressions errors that are log-saving in $L^2$ without
zero-free input beyond GRH's $\sqrt x$ scale.
Short intervals: Perelli–Pintz $H\gg x^{1/3+\varepsilon}$ almost-all
asymptotic [PROVED lit.]; Matomäki (2008) $H=x^\theta$, $\theta>1/5$:
exceptions $\ll H^{1-\delta(\theta)}$ [PROVED lit.]; Harman
$H>x^{11/180+\varepsilon}$, Grimmelt $H>x^{7/120+\varepsilon}$
almost-all positivity [PROVED lit.]. Fujii (1991, under RH) and
Brüdern–Kaczorowski–Perelli (unconditional Cesàro/Riesz-smoothed)
give explicit formulae with power-saving error for **smoothed first
moments** $\sum_{n\le x}R_\Lambda(n)$ [PROVED/CONDITIONAL lit.] —
smoothing width $\asymp x$; exceptions and $\mu_4$ are invisible to it
[PROVED distinction]. Smoothed minor-arc fourth moments
$\int_{\rm minor}|S_\varphi|^4\ll x^3(\log x)^{-A}$ [DERIVABLE as
above]; power-saving versions under quasi-RH are claimed in recent
preprints [CLAIMED, not used here] and concern exceptional sets, not
$\mu_4^{\rm cent}$.

## 6. Smoothing and window optimisation

6.1 **Window length trade** [PROVED arithmetic + DERIVABLE inputs]:
needed $\mu_4^+=o(x^{-\theta})$ vs provable $(\log x)^{-A}$ for
$\theta>1/3$ (Perelli–Pintz adaptation), nothing for $\theta\le1/3$
beyond positivity. Gap factor $x^\theta/(\log x)^A$ is minimised at
smallest $\theta$, but provability collapses at $\theta=1/3$ and the
statement's content (exclude every exception in every window) is
$\theta$-independent. Optimal formal choice $\theta\downarrow1/3$:
needed $o(x^{-1/3})$, gap still $x^{1/3}/(\log x)^A$ [PROVED
arithmetic]. No window choice closes a power gap with log-saving
inputs [PROVED].

6.2 **Weights/smoothing** [PROVED implications]: (i) $N$-kernel
smoothing proves smoothed $\bar f$ near $f_0$; transfer to a point is
sup deviation = MIN given mean [EQUIVALENT, prior DYAS]. (ii)
$p$-smoothing $\phi(p/N)$, $\phi\ne\mathbf1_{(0,1/2)}$: moment bound
for smoothed $\mathscr L_\phi$ does not imply MIN (unweighted $S$
uncontrolled) [PROVED, prior novel-weights]. (iii) $\Lambda$/log
weights: same exponent, drift changes but window centring absorbs it
[MODEL]. (iv) Concentrated weights $w_N$ = short window in disguise:
excluding exception at $N_0$ needs $w_{N_0}\gg\mu_{4,w}^+/\delta^4$
[PROVED, Markov]. Smoothing buys log factors and explicit-formula
structure (Fujii/BKP), never the missing power [assessment].

6.3 **Even tiny power saving is quasi-RH strength** [MODEL scaling]:
a Siegel-type zero at $\beta=1-\kappa$ for a character mod $q$
contributes relative deviation $\asymp x^{-\kappa}/\varphi(q)$-scale
to $f(N)$ on a positive-density set of $N$ (Pintz explicit-formula
term). Then $\mu_4^{\rm cent}\gtrsim x^{-4\kappa}$ up to $q$-factors,
so $\mu_4^{\rm cent}\ll x^{-\eta}$ forces $\kappa\gtrsim\eta/4$:
a zero-free half-plane $\Re s\le1-\eta/4$ for relevant $L$-functions
[MODEL implication, not proved here in full]. Needed
$\mu_4=o(1/x)$ corresponds to $\kappa>1/4$, i.e. $\beta<3/4$ scale.
Conversely quasi-RH $\Theta<1$ heuristically gives
$\mu_4^{\rm cent}\ll x^{-4(1-\Theta)+o(1)}$-type power saving via
explicit formula + widened major arcs [HEURISTIC scaling; exact
implication OPEN]. This is why log-saving is the natural unconditional
limit of current $\mu_4$ technology: it is exactly what Siegel-zero
uncertainty permits [assessment].

## 7. Equivalence analysis

7.1 **$\mu_4$ needed $\Rightarrow$ MIN** [PROVED]: §3. With
$\mu_4^+$ about $f_0$, no mean needed; with $\mu_4^{\rm cent}$, plus
$\bar f_I\to f_0$ [DERIVABLE dyadic]. Gives MIN with any
$c<0.20257$, hence $G=S-\mathscr L\ge cW$ quantitative Goldbach
[PROVED algebra, $S\ge0$].

7.2 **Converse FALSE** [MODEL counterexamples, PROVED logic]: sequences
$f$ on $M$ points with $|f|=O(1)$, $\bar f=f_0$, $f\le-c$ everywhere
(MIN on window) but $\mu_4^{\rm cent}\gg1/M$: e.g. $f=-c$ on density
$\rho=1/\log x$ of points, compensated downward elsewhere to keep mean
$f_0$; then $\mu_{4,I}^+\asymp\rho\delta^4\gg1/M$. Downward spikes
separate two-sided from one-sided similarly. Hence needed $\mu_4$ is
**strictly stronger than MIN** as a statement; not EQUIVALENT.
Goldbach alone is weaker still [PROVED: MIN$\Rightarrow$quantitative
Goldbach; converse MODEL]. What is true: $\mu_4$ is averaged in
*form*, so its proof could in principle use averaged parity-breaking
technology (circle method, averaged Chowla, dispersion) that pointwise
MIN cannot directly use — the per-$N$ parity twist
$f\equiv+0.9152$ [MODEL extremal, prior DYAS] has $\mu_4\asymp1.56$,
so it is not a counterexample to the $\mu_4$ bound; it only shows
Type-I-only inputs cannot prove $\mu_4$ (abstract class countermodel
[PROVED for class]; literal twist remainders [OPEN], prior status
split). **Verdict: strictly stronger statement, averaged form,
parity-breaking content necessary, not known equivalent-strength to
MIN/Goldbach, and by §6.3 at least quasi-RH strength in scaling.**
Whether averaged methods can reach power-saving $\mu_4$ is [OPEN] —
the sharpest formulation of the variation engine.

7.3 **BL4 vs DYAS $\mu_4$, exact scaling** [PROVED arithmetic]:
BL4 uses $R_\Lambda(N)=\sum_{m_1+m_2=N}\Lambda(m_1)\Lambda(m_2)$,
main $\mathfrak S(N)N$ (note: not DYAS $R=G+S$). Write error
$=N\cdot e_G(N)$, $e_G$ dimensionless. Then
$\sum_{X<N\le2X}|\text{error}|^4=o(X^4)\iff\sum|e_G|^4=o(1)
\iff\mu_4^G:=\frac2X\sum_{\text{even }N}|e_G|^4=o(1/X)$:
identical sharp threshold to §3, borderline sufficient by little-$o$,
and it implies $\sup_N|e_G|=o(1)$, uniform Hardy–Littlewood
asymptotic [PROVED]. Truth $\sum|\text{error}|^4\sim X^3\log^4X$
[HEURISTIC, alternatives.md], i.e. $\mu_4^G\sim\log^4X/X^2$, same
shape as DYAS centred truth. DYAS $\mu_4\ll x^{-1-\eta}$ is stronger
than BL4-threshold by $x^{-\eta}$ vs $o(1)$ factor [PROVED
arithmetic]. Implications: BL4 $\Rightarrow$ Goldbach, $\not\Rightarrow$
MIN ($S$ uncontrolled) [PROVED/MODEL]; DYAS $\mu_4$ $\Rightarrow$ MIN
$\Rightarrow$ quantitative Goldbach, $\not\Rightarrow$ BL4 (no
asymptotic for $G$ alone; downward $f$ spikes compatible with small
$\mu_{4}^+$ but large $G$ deviation) [MODEL]. With companion moments,
$L^4$ triangle inequality transfers: BL4($G$)+BL4-analogue($S$)
$\Rightarrow$ DYAS $\mu_4^{\rm cent}$; DYAS $\mu_4$+$\mu_4$($R$)
$\Rightarrow$ BL4 [PROVED algebra, normalisations aligned]. Note BL4
centring at $\mathfrak S(N)N$ has no $1/\log X$ drift term because
$\Lambda$-weights remove the density-integral drift [HEURISTIC];
unweighted analogue centred at $C_2W$ would inherit the §1 drift
obstruction [HEURISTIC arithmetic].

## 8. Summary table

| quantity | needed (dyadic) | provable | truth | label |
|---|---|---|---|---|
| $\mu_4^{f_0}$ two-sided | $o(1/x)$ would suffice | $(\log x)^{-A}$ | $\sim0.25/\log^4x$ (drift) | needed bound FALSE heuristically |
| $\mu_4^{\rm cent}$ | $o(1/x)$ | $(\log x)^{-A}$ [DERIVABLE] | $\sim1.08\log^4x/x^2$ [HEUR.] | OPEN, implies MIN |
| $\mu_4^+$ about $f_0$ | $o(1/x)$, no mean needed | $(\log x)^{-A}$ [DERIVABLE] | super-Gaussian small [HEUR.] | OPEN, weakest sufficient |
| $\mu_4^{\rm cent}$, $H=x^\theta$ | $o(x^{-\theta})$ | $(\log x)^{-A}$, $\theta>1/3$ | $\log^4x/x^2$ | OPEN; gap $x^\theta/(\log x)^A$ |
| $\mu_2^{\rm cent}$ union | $\ll1/x$ | $(\log x)^{-A}$ | $\sim0.6\log^2x/x$ | FALSE route at truth |
| $E(x)$ zero set | $0$ = Goldbach | $x^{0.72}$ Pintz | $0$ [HEUR.] | PROVED lit.; different statement |
| BL4 $\sum|\text{err}|^4$ | $o(X^4)$ | $X^5(\log X)^{-A}$ via $\sup^2\mu_2$ [DERIVABLE] | $X^3\log^4X$ [HEUR.] | OPEN, implies uniform HL |

**Minimal missing lemma, fourth-moment form** [OPEN]: 
$\mu_4^+=\frac1M\sum_{N\in I}((f(N)-f_0)_+)^4=o(1/M)$ on dyadic
windows (equivalently centred version + mean). It implies MIN
[PROVED], is strictly stronger than MIN [MODEL], requires relative
$o(1/x)$ evaluation of quadruple prime–Liouville correlations
[PROVED scale], and in Siegel scaling implies zero-free
$\beta<3/4$-type input [MODEL]. Available: $(\log x)^{-A}$. The gap
is a full power of $x$, and no current averaged technology — circle
method, zero density, dispersion, averaged Chowla, restriction/large
sieve $L^4$ — is known to give any power saving in $\mu_4$ for binary
prime correlations [OPEN]. **MIN and Goldbach remain unproved.**

## Sources

Internal: `objective-variation-band.md` §1; `objective-attempt.md` §2;
`alternatives.md` BL4; `minimum-theorem.md` §5;
`liouville-limit-heuristic-averaged.md` §3 (mean status, Fujii/BKP
attribution, Montgomery–Vaughan/Pintz distinction).
External: Montgomery–Vaughan 1975 and Pintz 2018 exceptional sets,
surveyed in Bhowmik–Grimmelt, https://arxiv.org/html/2607.27282v2 ;
Pintz, *A new explicit formula… II*, https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ($E(x)<x^{0.72}$);
Zhao $x^{0.70}$ claimed, https://arxiv.org/pdf/2511.05631 (not used);
Grimmelt, *Goldbach numbers in short intervals*,
https://arxiv.org/pdf/1910.05187 ($H>x^{7/120+\varepsilon}$);
Perelli–Pintz 1993 via Kaczorowski–Perelli–Pintz,
https://link.springer.com/article/10.1007/BF01301533 ($H\gg x^{1/3+\varepsilon}$,
GRH short-interval corollary); Matomäki 2008,
https://users.utu.fi/ksmato/publications/ ;
Vaughan identity / Vinogradov–Vaughan minor-arc bound,
https://encyclopediaofmath.org/wiki/Vaughan_identity ;
Fujii average formula, Goldston–Suriajaya,
https://arxiv.org/pdf/2110.14250 ;
Tao, logarithmically averaged Chowla, https://arxiv.org/pdf/1509.05422 ;
Ramaré, restriction theory in the primes,
https://ramare-olivier.github.io/Maths/RestrictionTheory-IJM-06.pdf ;
Ramana–Ramaré, additive energy of dense sets of primes,
https://hal.science/hal-02572807v1/file/dense_primes_israel.pdf ;
Heath–Brown/Soundararajan fourth moment of Dirichlet $L$-functions,
https://arxiv.org/html/math/0507150 .
