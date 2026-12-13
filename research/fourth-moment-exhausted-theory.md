# DYAS fourth moment — exhausted theory / expansion engine

DYAS internal, 13 Dec 2026. Inputs read first:
`fourth-moment.md`, `fourth-moment-theory.md`,
`fourth-moment-compute.md`; heuristic constants also from
`liouville-limit-heuristic-averaged.md`.
**MIN is not proved. Goldbach is not proved. Chowla is not assumed.**
Every substantive claim below carries one of
[PROVED] / [DERIVABLE] / [CONDITIONAL] / [HEURISTIC] / [OPEN] /
[EQUIVALENT-TO-MIN] / [CIRCULAR].  "DERIVABLE" means a standard
adaptation of a cited theorem, not a theorem quoted verbatim for
$\mathscr L$ in the literature.  Finite computation is labelled
[PROVED] with its bound stated; extrapolation from it is [HEURISTIC].

## 0. Verdict

1. The one-sided moment about the Hardy–Littlewood limit,
   $\mu_4^+(f_0)=M^{-1}\sum((f-f_0)_+)^4=o(1/M)$ on dyadic windows,
   is a valid exclusion theorem and the weakest of the three
   centrings: it implies MIN with no mean input at all [PROVED, §3].
   It is nevertheless strictly stronger than MIN as a statement
   [PROVED, §3.4], and no power-saving bound for it is known [OPEN].
2. Dyadic-mean centring is also a valid exclusion theorem, provided
   the empirical mean is bounded away from $0$; that mean input is
   [DERIVABLE] for the mean of the ratio and [PROVED] for the ratio
   of sums (§2).  Its fourth moment has a sawtooth floor
   $\asymp x^{-4/3}$ [HEURISTIC], so it can reach $o(1/x)$ but not
   $O(x^{-1-\eta})$ for $\eta>1/3$ [HEURISTIC].
3. Phase centring is valid only in its empirical-bin form, or in
   one-sided form about an explicit centre bounded away from $0$
   [PROVED implications, §3].  Two-sided phase centring about an
   explicit heuristic formula $m_{\rm heur}(N)$ is not a viable
   target at $o(1/x)$ strength: it requires the formula to match
   the true local mean to $o(x^{-1/4})$, far beyond the
   $1/\log x$ drift accuracy any heuristic coefficient supplies
   [PROVED arithmetic from the Jensen lower bound, §2.4; the size
   of the mismatch is HEURISTIC].
4. In the index expansion, the $4$, $3{+}1$ and $2{+}2$
   configurations are already $O(W^2)$ per $N$ and hence negligible
   at the needed scale [PROVED from pointwise bounds, §5].  The
   entire difficulty is the $W^4$ and $W^3$ cancellation among the
   distinct configuration, the $2{+}1{+}1$ configuration, and the
   centring terms [PROVED algebra, §5.4].  Evaluating that
   cancellation to the needed accuracy is equivalent to the
   $\mu_4=o(1/M)$ bound itself [PROVED, §5.5], hence strictly
   stronger than MIN [PROVED], and requires relative $o(1/x)$
   accuracy in quadruple prime–Liouville correlations at the
   $W^4$ level [PROVED scale].  Provable today is relative
   $(\log x)^{-A}$ [DERIVABLE, §6].  The gap is a full power of $x$
   [PROVED arithmetic].
5. With only the provable bound $\mu_4^+\ll_A(\log x)^{-A}$, the
   exceptional count is $O_A(x(\log x)^{-A})$: almost-all MIN, not
   uniform exclusion [PROVED formula, §7].

## 1. Notation and exact identities

$N$ is even, $z_N=\lfloor N^{1/3}\rfloor$,
$\rho_N(m)=1$ iff no prime $\ell\le z_N$ divides $m$, and
$$\mathscr L(N)=\sum_{\substack{p\le N/2\\ p\ {\rm prime}}}
\rho_N(N-p)\lambda(N-p),\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad f(N)=\frac{\mathscr L(N)}{W(N)}$$
[PROVED definitions].  A rough complement $m\in[N/2,N)$ has
$\Omega(m)\le2$, so with $G$ the prime-complement count, $S$ the
rough-semiprime-complement count and $R=G+S$,
$$\mathscr L=S-G,\qquad R=G+S,\qquad 2G=R-\mathscr L$$
[PROVED, elementary].  The heuristic limit is
$f_0=C_2(\ln2-1)=-0.2025725\ldots$, with
$G/W\to C_2$, $S/W\to C_2\ln2$, $R/W\to\kappa:=C_2(1+\ln2)
=1.1177511\ldots$ [HEURISTIC pointwise; OPEN as theorems].
**(MIN)** is: $\mathscr L(N)\le-cW(N)$ for all large even $N$, some
fixed $c>0$ [OPEN].  Prior DYAS inputs used below: $|f(N)|=O(1)$,
indeed $|f|\le2.6406+o(1)$, and $R/W=O(1)$ [PROVED, prior DYAS
sieve bounds]; $1\le s(N):=\prod_{\text{odd }\ell\mid N}
(\ell-1)/(\ell-2)\ll\log\log N$, so $W(N)\asymp N\log^{-2}N$ up to
$\log\log$ factors [PROVED].

Window $I=I(x,H)=\{N\text{ even}:x<N\le x+H\}$, $M=|I|=H/2+O(1)$;
dyadic means $H=x$, $M\sim x/2$ [PROVED definitions].

## 2. The three centrings, kept separate

### 2.1 (A) Dyadic empirical mean

$\bar f_I=M^{-1}\sum_{I}f(N)$ and
$\mu_4^{\rm cent}=M^{-1}\sum_I(f-\bar f_I)^4$,
$\mu_{4,I}^+=M^{-1}\sum_I((f-\bar f_I)_+)^4$ [PROVED definitions].
The $W$-weighted variant centre is
$\bar f_I^{W}=(\sum_I\mathscr L)/(\sum_IW)$ [PROVED definition];
it is a different scalar from $\bar f_I$ and must not be conflated
with it [PROVED].

Rigorous status of the dyadic mean:

- $\sum_{\text{even }N\le x}\mathscr L(N)\sim
  (\ln2-1)x^2/(4\log^2x)$ and
  $\sum_{\text{even }N\le x}W(N)\sim x^2/(4C_2\log^2x)$, by
  swapping sums and the prime number theorem, with no
  Hardy–Littlewood input; hence the ratio of sums tends to $f_0$
  [PROVED, prior DYAS].  The one-variable inputs are
  $\pi(y)\sim y/\log y$ and rough-semiprime count
  $\sim(\ln2)y/\log y$ at cube-root roughness, the latter being
  the Buchstab value $3\omega(3)=1+\ln2$ split as $1+\ln2$
  [PROVED; Buchstab function and rough-number asymptotic, Fan,
  https://pure.mpg.de/rest/items/item_3579850_1/component/file_3579851/content ].
- Mean of the ratio $\bar f_I\to f_0$ on dyadic windows
  [DERIVABLE]: almost-all $f(N)\approx f_0$ plus $|f|=O(1)$
  [PROVED consequence]; almost-all asymptotic for the weighted
  Goldbach count is classical (van der Corput, Chudakov,
  Estermann 1937/38) [PROVED, literature, surveyed in Pintz,
  https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ],
  but the simultaneous unweighted $G,S,\mathscr L$ version is a
  standard adaptation (replace one $\Lambda$-sequence by
  $(\log m)\mathbf 1_{\text{rough semiprime}}$, Siegel–Walfisz on
  major arcs, de-weight dyadically), not a verbatim literature
  theorem [DERIVABLE, not PROVED lit.].
- Short windows $H\gg x^{1/3+\varepsilon}$: $\bar f_I\to f_0$
  [DERIVABLE] by the same adaptation of Perelli–Pintz almost-all
  asymptotic in intervals [PROVED lit. for weighted $R_\Lambda$;
  statement quoted in Kaczorowski–Perelli–Pintz,
  https://www.denisevellachemla.eu/lien-HRG-CG.pdf ].
- Short windows $H\le x^{1/3}$: mean of the ratio [OPEN].
  Grimmelt's theorem gives almost-all positivity $G(N)>0$ for
  $H>x^{7/120+\varepsilon}$ [PROVED lit.,
  https://arxiv.org/pdf/1910.05187 ], which does not imply
  $\bar f_I\to f_0$ or any $\mu_4$ bound, since $G>0$ is
  compatible with $f$ near $+2$ [PROVED distinction].
- Drift rate $\bar f_I-f_0\sim-0.70900/\log x$ [HEURISTIC]:
  coefficient from expanding the density integrals for $G/W$
  (relative drift $2/\log N$) and $S/W$ (relative drift
  $1.3360/\log N$) [HEURISTIC model; expansion arithmetic
  PROVED].  The sign and coefficient are not proved at this
  precision [OPEN]; finite-$x$ means sit below $f_0$ by
  $0.082,0.064,0.056,0.043$ at $10^6,10^7,10^8,10^9$ in the main
  compute blocks [PROVED, finite, to $10^9$].

### 2.2 (B) One-sided Hardy–Littlewood limit

$\mu_4^+(f_0)=M^{-1}\sum_I((f(N)-f_0)_+)^4$ and the two-sided
$\mu_4^{f_0}=M^{-1}\sum_I(f(N)-f_0)^4$ [PROVED definitions].
These are different statements and only the one-sided one is
viable [PROVED implications below; HEURISTIC sizes]:

- $\mu_4^{f_0}\ge(\bar f_I-f_0)^4$ by Jensen [PROVED].  With the
  heuristic drift this is $\sim(0.709/\log x)^4\approx
  0.25/\log^4x$, so $\mu_4^{f_0}=o(1/x)$ is heuristically false
  [HEURISTIC; the Jensen step is PROVED, the drift input is
  HEURISTIC].  Centring two-sidedly at $f_0+d/\log x$ for any
  fixed $d$ does not repair this unless $d$ matches the true
  drift to $o(x^{-1/4}\log x)$ accuracy [PROVED arithmetic].
- $\mu_4^+(f_0)$ is heuristically super-Gaussian small, because
  exceeding $f_0$ requires a fluctuation larger than the
  $0.709/\log x$ drift gap, i.e. $\asymp\sqrt x/\log^2x$
  standard deviations at heuristic $\operatorname{sd}(f)\asymp
  \log x/\sqrt x$ [HEURISTIC arithmetic].  Empirically
  $\mu_4^+(f_0)=0$ exactly in all compute blocks to $10^9$; no
  sampled $N$ reaches $f_0$, max $f=-0.2375$ [PROVED, finite,
  800,000 block-evens to $10^9$].  Extrapolation is [HEURISTIC].
- No mean input is needed for (B) to exclude exceptions
  [PROVED, §3.1].

### 2.3 (C) Phase-dependent local mean, and the sawtooth derivation

Let $t$ be the largest prime $\le N^{1/3}$ and $t'$ the next
prime.  On the bin $B_t=\{N\text{ even}:t^3\le N<t'^3\}$,
$\rho_N(m)=1$ iff $\operatorname{lpf}(m)>t$ exactly, because the
primes $\le\lfloor N^{1/3}\rfloor$ are exactly the primes $\le t$
[PROVED].  Bin size $|B_t|\approx\tfrac32t^2g_t$ where
$g_t=t'-t$ is the prime gap [PROVED arithmetic]; even for
$g_t=2$ this is $\asymp x^{2/3}\gg x^{1/3}$ [PROVED arithmetic].
Two different objects are both called "$m(N)$" in prior notes
and must be separated [PROVED distinction]:

- **(C-emp)** $m_{\rm bin}(N)=$ empirical mean of $f$ over the
  bin $B_t\ni N$ (or a phase sub-bin).  This is a deterministic
  function of the values $f$ on the bin [PROVED definition].
- **(C-expl)** an explicit formula $m_{\rm heur}(N)$ (below).
  This is a deterministic function of $N$ alone [PROVED
  definition].

**Sawtooth derivation** [HEURISTIC assembly; each arithmetic
step PROVED].  Put $\alpha=\log t/\log N\le1/3$.  The density
integral for $S$ at roughness exponent $\alpha$ (small factor
$r=N^u$, $u\in[\alpha,\tfrac12]$, common singular series with
$G$) gives
$$\frac{S}{W}\approx C_2\int_\alpha^{1/2}\frac{du}{u(1-u)}
=C_2\log\frac{1-\alpha}{\alpha},\qquad
\frac{G}{W}\approx C_2,$$
so
$$f_{\rm heur}(\alpha)\approx
C_2\Bigl[\log\frac{1-\alpha}{\alpha}-1\Bigr]
-\frac{0.70900}{\log N}$$
[HEURISTIC; integral evaluation PROVED arithmetic; at
$\alpha=1/3$, $\log2$ is recovered, PROVED arithmetic].  The
local factors for $G$ and $S$ coincide, which is why one
singular series, hence $W(N)$, normalises both [HEURISTIC
assembly; local residue counts PROVED arithmetic].  Then
$$\frac{df_{\rm heur}}{d\alpha}
=-\frac{C_2}{\alpha(1-\alpha)},\qquad
\left.\frac{df_{\rm heur}}{d\alpha}\right|_{\alpha=1/3}
=-\frac{9C_2}{2}=-2.9707\ldots$$
[PROVED arithmetic], matching the measured
$df/d\alpha\approx-2.6$ to $-3.3$ at $10^8$–$10^9$ [PROVED,
finite compute; agreement HEURISTIC].  Within a bin $t$ is
fixed and $N$ grows, so $\alpha=\log t/\log N$ decreases from
$1/3$ to $\log t/(3\log t')$, a drop
$\Delta\alpha\approx-g_t/(3t\log t)$ [PROVED arithmetic
expansion].  Hence $f$ rises within the bin by
$$\Delta f\approx\frac{9C_2}{2}\cdot\frac{g_t}{3t\log t}
=0.9902\,\frac{g_t}{t\log t},$$
and drops back at $N=t'^3$ when $\alpha$ resets to $1/3$
[HEURISTIC model; arithmetic PROVED].  With average gap
$g_t\sim\log t$ [PROVED on average, PNT], the typical amplitude
is $A\approx0.990/t\approx0.990\,x^{-1/3}$ [HEURISTIC].
Equivalently, the drop is the removal of semiprime complements
with small factor exactly $r=t'$, whose heuristic count is
$C_2W/(t'(1-\tfrac13))=0.990\,W/t'$ [HEURISTIC].  Measured
amplitude is $A\cdot t=1.07,1.22,1.34,1.23$ at
$10^6,10^7,10^8,10^9$ [PROVED, finite compute], i.e. the
leading constant $0.990$ with a finite-$x$ correction factor
$\approx1.2$ [HEURISTIC].  A linear sawtooth of amplitude $A$
with uniform phase has variance $A^2/12$ and centred fourth
moment $A^4/80$ [PROVED arithmetic given the model], i.e.
phase contribution $\approx0.0120\,x^{-4/3}$ at leading
constant, $\approx0.0259\,x^{-4/3}$ at measured amplitude
[HEURISTIC].  Since $A\asymp x^{-1/3}$ while the drift gap is
$0.709/\log x\gg A$, $m_{\rm heur}(N)<f_0$ for all large $N$
despite the sawtooth rise [HEURISTIC drift input; comparison
PROVED arithmetic].

Define therefore
$$m_{\rm heur}(N)=f_0-\frac{0.70900}{\log N}
+C_2\Bigl[\log\frac{1-\alpha}{\alpha}-\ln2\Bigr],
\qquad\alpha=\frac{\log t}{\log N}$$
[PROVED definition].  Then $\sup_N m_{\rm heur}(N)\le-0.19$ for
large $N$ [PROVED arithmetic from the definition].  That
$m_{\rm heur}$ approximates the true local mean is [HEURISTIC];
at $10^8$ the integral model overpredicts the mean by
$\approx0.012$, diagnosed as the $\pi(r)<\operatorname{li}(r)$
deficit at the small-factor scale $r\asymp N^{1/3}$ [PROVED,
finite compute; asymptotic size of the deficit HEURISTIC].

**Bounded-away-from-zero status for phase means:**

- $\sup m_{\rm heur}\le-0.19$ eventually [PROVED, definition].
- Empirical bin means $m_{\rm bin}\to f_0$, hence
  $\sup_{\text{bins}}m_{\rm bin}\le-0.1$ eventually [DERIVABLE]:
  bin length $\asymp x^{2/3}\gg x^{1/3+\varepsilon}$, so the
  Perelli–Pintz interval adaptation of §2.1 applies bin by bin
  [DERIVABLE; uniformity in interval position is part of the
  cited weighted theorem, PROVED lit., the $\mathscr L$
  adaptation is DERIVABLE].
- Rate of bin-mean variation,
  $M^{-1}\sum|m_{\rm bin}-\bar f_I|^4\asymp x^{-4/3}$
  [HEURISTIC]; a rigorous upper bound $o(1/x)$ for this
  variation is [OPEN] — it does not follow from
  $m_{\rm bin}\to f_0$, which gives only $o(1)$ variation
  [PROVED distinction].
- A "true pointwise local mean" $m(N)$ defined from $f(N)$
  itself (extreme case $m(N)=f(N)$, giving $\mu_4=0$ and
  $\sup m\le-c$ exactly MIN) is [CIRCULAR] /
  [EQUIVALENT-TO-MIN] and proves nothing [PROVED logic].

### 2.4 Why (C-expl) two-sided fails as a target

For any deterministic centre $m(N)$,
$M^{-1}\sum(f-m)^4\ge(\bar f_I-\bar m_I)^4$ by Jensen [PROVED].
So $\mu_4$ about $m_{\rm heur}$ being $o(1/x)$ requires
$\bar f_I-\bar m_{{\rm heur},I}=o(x^{-1/4})$ [PROVED].  The
heuristic drift is an asymptotic expansion in $1/\log x$;
truncating at any fixed order leaves error $\gg x^{-1/4}$
[PROVED arithmetic], and the $\pi-\operatorname{li}$ bias at
scale $x^{1/3}$ is heuristically $\gg x^{-1/4}$ in $f$-units
[HEURISTIC].  Hence two-sided (C-expl) at $o(1/x)$ is
heuristically false [HEURISTIC], and in any case proving the
required mean accuracy is [OPEN] and beyond zero-free-region
technology, which controls means only to
$\exp(-c\sqrt{\log x})$ relative accuracy [PROVED lit.
mechanism].  One-sided (C-expl),
$M^{-1}\sum((f-m_{\rm heur})_+)^4=o(1/M)$, does not have this
defect, because a centre sitting above the true mean by
$\gg\operatorname{sd}(f)$ only helps the one-sided moment
[PROVED inequality direction]; its truth depends on the sign
of the model bias [HEURISTIC] and its proof is [OPEN].
Sawtooth-only centring (omitting the drift term) has the same
split: two-sided heuristically false by the drift Jensen bound
[HEURISTIC], one-sided viable because the omitted drift is
negative [HEURISTIC sign; PROVED inequality given the sign].

## 3. Which centrings give valid exclusion theorems

Throughout, $I$ is dyadic, $M\sim x/2$, and statements are
required on every dyadic window to tile $[x,\infty)$ [PROVED
tiling arithmetic].

### 3.1 The three valid implications

- **(B)** $\mu_4^+(f_0)=o(1/M)$ $\Rightarrow$ MIN [PROVED]:
  $f(N)>-c$ implies $f(N)-f_0>|f_0|-c=:\delta$, and Markov gives
  $\#\{N\in I:f(N)>-c\}\le M\mu_4^+(f_0)/\delta^4=o(1)$, hence
  $0$ for large $x$, for any fixed $c<|f_0|$ [PROVED].  No mean
  input is used [PROVED].
- **(A)** $\mu_{4,I}^+=o(1/M)$ plus $\bar f_I\le-m<0$ eventually
  $\Rightarrow$ MIN [PROVED]: same Markov step with
  $\delta=m-c$ [PROVED].  The mean hypothesis is [DERIVABLE]
  (§2.1); with the $W$-weighted centre $\bar f_I^W$ it is
  [PROVED] (§2.1), and $\mu_4$ about $\bar f_I^W$ being
  $o(1/M)$ then also implies MIN [PROVED implication].  Without
  any mean hypothesis (A) does not imply MIN: $f\equiv0$ has
  $\mu_4^{\rm cent}=0$ and violates MIN [PROVED counterexample].
- **(C-emp)** Pooled within-bin one-sided moment
  $M^{-1}\sum_I((f-m_{\rm bin})_+)^4=o(1/M)$ plus
  $\sup_{\rm bins}m_{\rm bin}\le-m_0<0$ $\Rightarrow$ MIN
  [PROVED]: $f(N)>-c$ forces $(f-m_{\rm bin})_+>m_0-c$ [PROVED].
  The bin-mean hypothesis is [DERIVABLE] (§2.3).  Note the
  pooled form is the right one: per-bin
  $\mu_{4,{\rm bin}}^+=o(1/M_{\rm bin})$ without a uniform rate
  does not sum over $\asymp x^{1/3}/\log x$ bins to $o(1)$
  total exceptions [PROVED arithmetic].
- **(C-expl, one-sided)** $M^{-1}\sum((f-m_{\rm heur})_+)^4
  =o(1/M)$ plus $\sup m_{\rm heur}\le-0.19$ [PROVED, §2.3]
  $\Rightarrow$ MIN [PROVED].  Two-sided (C-expl) also implies
  MIN formally [PROVED implication] but the hypothesis is
  heuristically false (§2.4) [HEURISTIC], so it is not a usable
  exclusion theorem [PROVED logic from the heuristic input].
- Two-sided $\mu_4^{f_0}=o(1/M)$ $\Rightarrow$ (B)
  $\Rightarrow$ MIN [PROVED], but the hypothesis is
  heuristically false by drift (§2.2) [HEURISTIC].  It would
  also force $\bar f_I-f_0=o(M^{-1/4})$ [PROVED, Jensen],
  contradicting the heuristic drift [HEURISTIC].

Sharpness: $\sup_I(f-\text{centre})_+\le(M\mu_4^+)^{1/4}$
[PROVED], and one spike of size $\delta$ saturates Markov up
to constants, so $o(1/M)$ is the exact threshold for excluding
even one exception from $\mu_4^+$ alone; $\ll x^{-1-\eta}$ is
sufficient, not necessary [PROVED].  On a window $H=x^\theta$
the needed bound is $\mu_4^+=o(x^{-\theta})$ uniformly in
window position [PROVED arithmetic]; at $H=O(1)$,
$\mu_4^+=o(1)$ is exactly $\sup(f-f_0)_+=o(1)$, a pointwise
statement strictly stronger than MIN [PROVED].

### 3.2 Implications among the centrings

- (C-emp or C-expl one-sided) $\Rightarrow$ (B) if the centre
  satisfies $m(N)\le f_0$ for all $N$, since then
  $(f-f_0)_+\le(f-m)_+$ pointwise [PROVED].  For $m_{\rm heur}$
  this holds eventually [HEURISTIC drift; §2.3].  For
  $m_{\rm bin}$ it is not known pointwise, since bin means
  could exceed $f_0$ by $o(1)$ [OPEN at that precision]; the
  shifted version $(f-(f_0+\varepsilon))_+$ is implied
  eventually for any fixed $\varepsilon>0$ given
  $m_{\rm bin}\to f_0$ [DERIVABLE], and that shifted one-sided
  bound still implies MIN [PROVED].
- (A) $\Rightarrow$ shifted (B) at $f_0+\varepsilon$ eventually,
  given $\bar f_I\to f_0$ [DERIVABLE mean; PROVED inequality
  $(f-(f_0+\varepsilon))_+\le(f-\bar f_I)_+$ once
  $\bar f_I\le f_0+\varepsilon$].  (A) $\Rightarrow$ (B) at
  exactly $f_0$ would require
  $(\bar f_I-f_0)_+=o(x^{-1/4})$ [PROVED requirement], which is
  [OPEN] rigorously and [HEURISTIC] true via negative drift.
- (B) $\not\Rightarrow$ (A) and (B) $\not\Rightarrow$ (C)
  [PROVED counterexamples]: $f=f_0-1$ on a set of density
  $\rho=1/\log x$ and $f=f_0$ elsewhere has $\mu_4^+(f_0)=0$
  and satisfies MIN, but $\mu_4^{\rm cent}\asymp\rho\gg1/M$
  [PROVED model].  Downward spikes are invisible to (B) and
  fatal to two-sided centrings [PROVED].  Hence (B) is strictly
  the weakest sufficient statement [PROVED].
- (A) vs (C-emp) at the $o(1/M)$ threshold: Minkowski gives
  $\|f-\bar f_I\|_4\le\|f-m_{\rm bin}\|_4+
  \|m_{\rm bin}-\bar f_I\|_4$ and the reverse inequality with
  roles swapped [PROVED].  So (A) $\Leftrightarrow$ (C-emp) at
  $o(1/M)$ would follow from bin-mean variation
  $M^{-1}\sum|m_{\rm bin}-\bar f_I|^4=o(1/M)$ [PROVED
  implication], but that variation bound is [OPEN] rigorously
  and $\asymp x^{-4/3}=o(1/x)$ [HEURISTIC].  At rates
  $x^{-1-\eta}$ they differ: (C-emp) heuristically allows
  $\eta$ up to $<1$ (fluctuation scale $\log^4x/x^2$
  [HEURISTIC]), (A) is capped at $\eta\le1/3$ by the sawtooth
  floor [HEURISTIC].
- One-sided vs two-sided within any centring: one-sided is
  strictly weaker [PROVED, downward-spike model] and already
  sufficient [PROVED, §3.1].  No known method bounds the
  one-sided moment better than the two-sided centred one,
  because current inputs are $L^2$/Parseval absolute-value
  inputs [DERIVABLE assessment, §6]; exploiting the drift gap
  via large-deviation/exponential moments is [OPEN].

### 3.3 Truth sizes, for calibration

Within-bin fluctuation $\mu_4\approx C_4\log^4x/x^2$ with
$C_4$ measured $1.14\to1.87$ from $10^6$ to $10^9$ and rising
[PROVED, finite compute]; Gaussian-model constant
$C_4\approx1.08$ [HEURISTIC, §5.3]; whether $C_4$ converges to
the Gaussian value or drifts is [OPEN] empirically and
theoretically.  Kurtosis $3.25\to3.66$ with a right tail
thinner than Gaussian and $\mu_4^+/\mu_4$ falling to $0.32$
[PROVED, finite compute]; extrapolation [HEURISTIC].  Dyadic
(A) $\mu_4$ is phase-dominated $\sim x^{-4/3}$ eventually
[HEURISTIC], already visible in wide-window samples with
$\eta_{\rm eff}=0.338$ at $10^9$ [PROVED, finite compute].

### 3.4 Strength versus MIN

$\mu_4^+=o(1/M)$ implies $\sup_I(f-f_0)_+=o(1)$, i.e. uniform
convergence with margin, not merely $f\le-c$ [PROVED].  MIN
plus mean plus boundedness does not imply any $\mu_4$ bound
[PROVED model, §3.2].  Hence every sufficient $\mu_4$
statement above is strictly stronger than MIN, not
[EQUIVALENT-TO-MIN] [PROVED].  Its advantage is purely formal:
an $L^4$/correlation quantity may admit averaged technology
that a sup bound does not [HEURISTIC assessment].  The per-$N$
parity twist $f\equiv+0.9152$ has $\mu_4\asymp1.56$, so it is
not a counterexample to the $\mu_4$ bound; it only shows
Type-I-only inputs cannot prove it [PROVED for the abstract
method class, prior DYAS; literal twist remainders OPEN].
Assuming $\sup_N(f-m(N))_+=o(1)$ in order to bound $\mu_4$
(e.g. via $\mu_4\le\sup^2\mu_2$) assumes a statement already
implying MIN with margin, so that route is [CIRCULAR] as an
exclusion proof [PROVED logic].  A bounded sup deviation
$\sup_N(f-m(N))_+\le\delta$ with explicit $m$ bounded between
two negative constants is, up to constants, [EQUIVALENT-TO-MIN]
[PROVED]; the $o(1)$ version is strictly stronger [PROVED].

## 4. Expansion setup: exact summand algebra

For fixed $N$ define, for prime $p\le N/2$,
$a_p=a_p(N)=\rho_N(N-p)\lambda(N-p)\in\{-1,0,+1\}$, and
$a_p=0$ otherwise [PROVED definition].  Then
$\mathscr L(N)=\sum_pa_p$, and on the support
$a_p^2=\rho_N(N-p)$, $a_p^3=a_p$, $a_p^4=\rho_N(N-p)$, so
$$\sum_pa_p=\mathscr L,\qquad\sum_pa_p^2=R,\qquad
\sum_pa_p^3=\mathscr L,\qquad\sum_pa_p^4=R$$
[PROVED].  Sign content: $\lambda(m)=-1$ for prime $m$ and
$+1$ for rough semiprime $m$ [PROVED], so $a_p=-1$ on
$G$-terms and $+1$ on $S$-terms [PROVED].  A block of equal
indices of even size contributes $\rho_N(m)\ge0$ (sign erased);
a block of odd size contributes $\rho_N(m)\lambda(m)$ (sign
preserved) [PROVED, from $\rho^2=\rho$, $\lambda^2=1$ on
support].  This parity-of-block-size rule governs every sign
below [PROVED].

Normalisation warning: $\sum_N(\mathscr L(N)-\mu_N)^4/W(N)^4$
does not swap sums cleanly, because $W(N)^{-4}$ and $\rho_N$
both depend on $N$ [PROVED identification].  The expansion is
therefore done for unnormalised $\sum_N\mathscr L(N)^4$ (and
lower powers), with $W(N)\asymp x\log^{-2}x$ up to $\log\log$
factors converting scales [PROVED]; a frozen-$W_x$,
frozen-roughness model is used only for scale identification
[HEURISTIC model].  Freezing roughness at $z=x^{1/3}$ over a
whole dyadic window changes $f$ by $O(1/\log x)$ varying with
phase, by the sawtooth derivative [HEURISTIC magnitude;
PROVED that the threshold genuinely varies], which destroys
$o(1/x)$-scale centred moments unless the centre absorbs it;
within a phase bin $B_t$ freezing at $t$ is exact [PROVED,
§2.3].  Any real proof must carry $\rho_N$ and $s(N)$ exactly
[PROVED requirement].

## 5. Complete index-configuration expansion

### 5.1 Per-$N$ exact formulas with combinatorial coefficients

$\mathscr L(N)^4=\sum_{p_1,p_2,p_3,p_4}a_{p_1}a_{p_2}a_{p_3}
a_{p_4}$ over ordered tuples [PROVED].  Grouping by equality
partition of $\{1,2,3,4\}$ [PROVED]:

| config | # position patterns | exact per-$N$ sum $T(N)$ | sign factor |
|---|---|---|---|
| $4$ | $1$ | $T_4=\sum_pa_p^4=R$ | $\rho(m)$, positive |
| $3{+}1$ | $4$ (choose singleton) | $T_{31}=4\sum_{p\ne q}a_p^3a_q=4(\mathscr L^2-R)$ | $\rho\lambda(m)\cdot\rho\lambda(m')$ |
| $2{+}2$ | $3$ (pairings) | $T_{22}=3\sum_{p\ne q}a_p^2a_q^2=3(R^2-R)$ | $\rho(m)\rho(m')$, positive |
| $2{+}1{+}1$ | $6$ (choose pair) | $T_{211}=6(R-2)(\mathscr L^2-R)$ | $\rho(m)\cdot\rho\lambda(m')\cdot\rho\lambda(m'')$ |
| $1{+}1{+}1{+}1$ | $1$ ordered ($24$ per unordered set) | $T_{1111}=\mathscr L^4-6\mathscr L^2R+3R^2+8\mathscr L^2-6R$ | $\prod\rho\lambda(m_i)$ |

All entries [PROVED]: $T_{31}$ from
$\sum_{p\ne q}a_pa_q=\mathscr L^2-R$; $T_{22}$ from
$\sum_{p\ne q}1=R(R-1)$ on support; $T_{211}$ from, for fixed
pair value $p$, $\sum_{q\ne p,r\ne p,q\ne r}a_qa_r
=(\mathscr L-a_p)^2-(R-1)$, summed over $p$ giving
$(R-2)(\mathscr L^2-R)$; $T_{1111}$ by subtraction, equivalently
Newton's identities with power sums
$(\mathscr L,R,\mathscr L,R)$ [PROVED algebra].  Check:
$T_4+T_{31}+T_{22}+T_{211}+T_{1111}=\mathscr L^4$ identically
[PROVED].  The polynomial forms are a tautology, not an
estimate: they show exactly which cancellations any
correlation-side evaluation must reproduce [PROVED].

### 5.2 Exact correlation form after summing over $N$

Write $h_i=p_1-p_i$ ($h_1=0$), $m=N-p_1$, so $N=m+p_1$,
$m+h_i=N-p_i$ [PROVED change of variables].  Constraints,
exact: $m+p_1\in I$ even, $p_1$ and $p_1-h_i$ prime,
$p_i\le N/2$ for all $i$ (equivalently $m+h_i\ge p_1-h_i$),
and $\rho_{m+p_1}$ has threshold $(m+p_1)^{1/3}$ [PROVED].
Note $h_i$ are even (difference of odd primes, up to the
prime $2$ boundary) and range up to $\asymp x$ [PROVED]; these
are not fixed shifts [PROVED].  Then [PROVED identities]:

- $4$: $\sum_NT_4=\sum_NR(N)$ [PROVED].  No correlation content;
  a first moment [PROVED].
- $3{+}1$: $\sum_NT_{31}=4\sum_{h\ne0}\sum_{p,\,p-h\ {\rm prime}}
  \sum_m[\rho\lambda](m)\,[\rho\lambda](m+h)$ with
  $N=m+p$ and constraints above, $\rho=\rho_{m+p}$ [PROVED].
  Content: two-point Liouville correlation at shift $h$,
  restricted to rough arguments, weighted by the prime pair
  $(p,p-h)$ [PROVED identification].  Pointwise in $h$ this is
  Chowla-strength [OPEN]; fixed-shift Chowla
  $\sum_{n\le x}\lambda(n)\lambda(n+h)=o(x)$ is unproved for
  every $h\ne0$ [OPEN; averaged forms PROVED lit., §6].
- $2{+}2$: $\sum_NT_{22}=3\sum_{h\ne0}\sum_{p,\,p-h\ {\rm prime}}
  \sum_m\rho(m)\rho(m+h)$ [PROVED].  Content: rough-pair
  correlation with prime-pair weight, all terms nonnegative
  [PROVED].  No Liouville sign survives [PROVED].
- $2{+}1{+}1$: $\sum_NT_{211}=6\sum_{h,k\ne0,\,h\ne k}
  \sum_{p,\,p-h,\,p-k\ {\rm prime}}\sum_m\rho(m)\,
  [\rho\lambda](m+h)\,[\rho\lambda](m+k)$ [PROVED].  Content:
  two-point Liouville correlation at shift $k-h$ with an extra
  rough condition at $m$ and a prime-triple weight
  $(p,p-h,p-k)$ [PROVED identification]; pointwise in
  $(h,k)$ [OPEN].
- Distinct: $\sum_NT_{1111}=\sum_{h_2,h_3,h_4\ {\rm distinct},
  \ne0}\sum_{p,\,p-h_2,\,p-h_3,\,p-h_4\ {\rm prime}}
  \sum_m\prod_{i=1}^4[\rho\lambda](m+h_i)$, $h_1=0$ [PROVED].
  Content: four-point Liouville correlation at shifts
  $(0,h_2,h_3,h_4)$ weighted by a prime quadruplet
  $(p,p-h_2,p-h_3,p-h_4)$ [PROVED identification].  Pointwise
  in shifts this is simultaneous Hardy–Littlewood prime
  $k$-tuple plus four-point Chowla content [OPEN]; the
  Hardy–Littlewood prediction for a fixed admissible tuple
  $\mathcal H$ is $\sum_{n\le x}\prod\Lambda(n+h_i)
  \sim\mathfrak S(\mathcal H)x$ with
  $\mathfrak S(\mathcal H)=\prod_\ell(1-\nu_{\mathcal H}(\ell)/
  \ell)(1-1/\ell)^{-k}$ [CONDITIONAL conjecture; singular
  series definition PROVED arithmetic; see Kowalski,
  https://people.math.ethz.ch/~kowalski/singular-series-distribution.pdf ].
  Even assuming fixed-tuple Hardy–Littlewood and Chowla
  [CONDITIONAL], it would not suffice here, because shifts
  range to $\asymp x$ and the needed error is power-saving
  after summing $\asymp x^3$ shift triples [PROVED logic:
  fixed-shift $o(1)$ relative error does not sum to the
  required bound].

In the frozen model $a_m=\lambda(m)\mathbf 1_{P^-(m)>z}$ the
inner sums become translation correlations
$\sum_ma_ma_{m+h_2}a_{m+h_3}a_{m+h_4}$ etc. [HEURISTIC model;
exact form is the $\rho_{m+p}$ version above, PROVED].
Averaged over shifts with prime weights, the distinct term is
exactly the circle-method major-arc computation: singular
series main term, log-saving error [DERIVABLE, §6].  Gallagher's
theorem that singular series average to $1$ over tuples
$\sum_{\mathcal H\in\{1,\dots,x\}^k}\mathfrak S(\mathcal H)
\sim x^k$ [PROVED lit.; see Kuperberg,
https://arxiv.org/pdf/2210.09775 ] is what makes the averaged
main term consistent [PROVED lit.]; it gives no power saving
in the correlation error [PROVED distinction].

### 5.3 Diagonal and small-configuration constants

Heuristic per-$N$ sizes with $\mathscr L\approx f_0W$,
$R\approx\kappa W$ [HEURISTIC], averaged over dyadic $N$ using
$\mathbb E[(x/N)^j]=\int_1^2t^{-j}dt$ ($j=1,2,3$:
$\ln2,\tfrac12,\tfrac38$) and
$\mathbb E[s(N)^{-1}]=\prod_{\ell>2}(1-\tfrac1\ell+
\tfrac1\ell(\tfrac{\ell-2}{\ell-1}))\approx0.7479$,
$\mathbb E[s(N)^{-2}]\approx0.6142$,
$\mathbb E[s(N)^{-3}]\approx0.5367$ over even $N$ [PROVED
Euler-product arithmetic; numerics PROVED to the stated
digits], giving
$\mathbb E[W^{-1}]\approx0.518\log^2x/x$,
$\mathbb E[W^{-2}]\approx0.307\log^4x/x^2$,
$\mathbb E[W^{-3}]\approx0.201\log^6x/x^3$ [HEURISTIC assembly
of PROVED factors; $N$–$s(N)$ independence is heuristic at
this precision]:

| config | heuristic $\mathbb E[T/W^4]$ | proved upper bound |
|---|---|---|
| $4$ | $\kappa\,\mathbb E[W^{-3}]\approx0.225\log^6x/x^3$ | $O(\log^6x/x^3)$ |
| $3{+}1$ | $4f_0^2\mathbb E[W^{-2}]\approx0.0504\log^4x/x^2$ | $O(\log^4x/x^2)$ |
| $2{+}2$ | $3\kappa^2\mathbb E[W^{-2}]\approx1.151\log^4x/x^2$ | $O(\log^4x/x^2)$ |
| $2{+}1{+}1$ | $6\kappa f_0^2\mathbb E[W^{-1}]\approx0.1426\log^2x/x$ (leading) | $O(\log^2x/x)$ |
| distinct | $f_0^4-6\kappa f_0^2\mathbb E[W^{-1}]+\cdots\approx0.001684-0.1426\log^2x/x+\cdots$ | $O(1)$ |

Heuristic column [HEURISTIC]; upper-bound column [PROVED from
$|\mathscr L|,R=O(W)$ and $W\ge N/\log^2N$].  In particular
$\sum_NR(N)$ over dyadic $I$ has average
$\bar R\sim\tfrac32\kappa x/\log^2x$ and
$\bar W\sim\tfrac{3}{2C_2}x/\log^2x$, ratio $\kappa$
[PROVED from §2.1 first moments].  The $W^2$-scale
coefficients in $T_{211}$ and $T_{1111}$ are
$-(6\kappa^2+12f_0^2)$ and $(3\kappa^2+8f_0^2)$ respectively
[PROVED algebra from §5.1], and all $W^2$ coefficients across
the five configs sum to $0$ in the deterministic model
$\mathscr L=f_0W$, $R=\kappa W$ [PROVED arithmetic], as they
must since then $\mathscr L^4=f_0^4W^4$ exactly [PROVED].
Fluctuation scale: random-model
$\operatorname{Var}(\mathscr L)\approx R-\mathscr L^2/R
=(\kappa-f_0^2/\kappa)W\approx1.081W$ [HEURISTIC], so
$\operatorname{Var}(f)\approx1.081\,\mathbb E[W^{-1}]
\approx0.560\log^2x/x$ and Gaussian
$\mu_4\approx3(1.081)^2\mathbb E[W^{-2}]
\approx1.076\log^4x/x^2$ [HEURISTIC], consistent with prior
$c_{\rm var}\approx0.57$–$0.61$ and $1.08\log^4x/x^2$
[HEURISTIC; finite compute §3.3].

### 5.4 Centring cancellation, by powers of $W$

With centre $\mu_N=mW(N)$, $m\approx f_0$,
$(\mathscr L-\mu_N)^4=\mathscr L^4-4\mu_N\mathscr L^3
+6\mu_N^2\mathscr L^2-4\mu_N^3\mathscr L+\mu_N^4$
[PROVED, binomial coefficients $1,-4,6,-4,1$].  Lower powers
expand likewise: $\mathscr L^2=R+(\mathscr L^2-R)$ (diagonal
$+$ distinct pair) and
$\mathscr L^3=\mathscr L+3(R-1)\mathscr L
+[\mathscr L^3-(3R-2)\mathscr L]$ (triple, $2{+}1$, distinct)
[PROVED algebra].  Hierarchy [PROVED arithmetic given the
heuristic main sizes]:

- $W^4$ level: distinct config leading $f_0^4W^4$ cancels
  against centring terms $(1-4+6-4+1)f_0^4W^4=0$ [PROVED
  arithmetic].  Needed residual: $o(W^4/x)$ per $N$ on
  average, i.e. relative $o(1/x)$ accuracy in the distinct
  correlation sum at its main term [PROVED scale].
- $W^3$ level: $T_{211}$ leading $+6\kappa f_0^2W^3$ cancels
  distinct subleading $-6\kappa f_0^2W^3$ [PROVED arithmetic];
  centring terms contribute no $W^3$ term in the deterministic
  model because $\mathscr L^3=f_0^3W^3$ and
  $\mathscr L^2=f_0^2W^2$ exactly there [PROVED arithmetic].
  Needed residual $o(W^4/x)=o(W^3/\log^2x)$, i.e. relative
  $o(1/\log^2x)$ accuracy at the $W^3$ coefficient [PROVED
  scale] — log-saving, the level major arcs can in principle
  reach [DERIVABLE assessment], unlike the $W^4$ level.
- $W^2$ level and below: $T_4,T_{31},T_{22}$ and the $W^2$
  parts of $T_{211},T_{1111}$ are $O(W^2)$ per $N$ [PROVED
  bounds, §5.3], and $W^2=o(W^4/x)$ since
  $x/W^2\asymp\log^4x/x$ [PROVED arithmetic].  So these
  configurations are automatically negligible for the
  $o(1/M)$ exclusion threshold, with no correlation input
  [PROVED].  They are not negligible for the exact constant
  $C_4$ [HEURISTIC, §5.3].

For empirical dyadic centring, a common shift of all
$\mathscr L(N)$ is absorbed by $\bar f_I$ [PROVED], so the
$W^4$ relative-accuracy statement is about fluctuation
correlations after removing the empirical mean, not about the
raw main term [PROVED distinction]; a Siegel-zero-type
deviation varying with $N$ through a character is not a
common shift and is not absorbed [HEURISTIC model, §6].

### 5.5 Equivalence of the correlation bound to $\mu_4$

Since $T_4+T_{31}+T_{22}=O(W^2)$ per $N$ [PROVED], the bound
$$\sum_N\bigl[T_{211}+T_{1111}
-4\mu_N\mathscr L^3+6\mu_N^2\mathscr L^2
-4\mu_N^3\mathscr L+\mu_N^4\bigr]=o(MW_x^4/x)$$
(with $W_x=x/\log^2x$, up to $\log\log$ factors from $s(N)$)
holds iff centred $\mu_4=o(1/x)$ [PROVED, by §5.1 identities
and §5.4 scales].  Hence evaluating the distinct $+$
$2{+}1{+}1$ correlations to the needed accuracy is equivalent
to the $\mu_4$ bound itself [PROVED], which is strictly
stronger than MIN [PROVED, §3.4]; it is not
[EQUIVALENT-TO-MIN] and assuming it is assuming the conclusion
in correlation form [PROVED logic].  The one-sided moment
$\mu_4^+(f_0)$ has no such expansion at all: $((f-f_0)_+)^4$
is not a polynomial in $f$, so no index expansion exists for
it directly [PROVED]; every expansion proof of (B) goes
through a centred two-sided or one-sided moment and thereby
proves a stronger statement than (B) [PROVED, §3.2].

### 5.6 Absolute-value destruction, quantified

Bounding configurations by absolute values [PROVED bounds;
ratios PROVED arithmetic from heuristic signed sizes]:

- Distinct: $\sum_{\rm distinct}|a_{p_1}\cdots a_{p_4}|
  =R(R-1)(R-2)(R-3)\approx\kappa^4W^4\approx1.561W^4$ versus
  signed leading $f_0^4W^4\approx0.001684W^4$: destruction
  factor $\approx928$ at the $W^4$ level, and factor
  $\asymp W^2$ against the centred target scale $W^2$
  [PROVED arithmetic].  Absolute values erase exactly the
  $S$–$G$ sign imbalance $f_0/\kappa=-0.181$ that makes the
  signed sum small [PROVED identification].
- $2{+}1{+}1$: absolute $\approx6R^3\approx8.38W^3$ versus
  signed leading $0.275W^3$: factor $\approx30$ at $W^3$
  level, $\asymp W$ against target [PROVED arithmetic].
- $3{+}1$: absolute $\le4R^2\approx5.00W^2$ versus signed
  $4f_0^2W^2\approx0.164W^2$: factor $\kappa^2/f_0^2\approx
  30.4$, but same order $W^2$, hence harmless for the
  exclusion threshold and fatal only for the constant
  [PROVED].
- $2{+}2$ and $4$: nonnegative already; no destruction
  [PROVED].
- Shift-side absolute values: averaged Chowla bounds of
  Matomäki–Radziwiłł–Tao type,
  $\sum_{h_1,\dots,h_k\le H}|\sum_{n\le X}
  \lambda(n+h_1)\cdots\lambda(n+h_k)|=o(H^kX)$ for
  $H\to\infty$ [PROVED lit.,
  https://arxiv.org/abs/1503.05121 ], and Tao's logarithmically
  averaged two-point Chowla
  $\sum_{x/\omega<n\le x}\lambda(n)\lambda(n+h)/n
  =o(\log\omega)$ [PROVED lit.,
  https://arxiv.org/abs/1509.05422 ], break parity at $o(1)$
  relative accuracy [PROVED scale].  Inserting absolute values
  over shifts in §5.2 destroys the signed singular-series main
  term whose cancellation against centring is the whole
  $W^4$ mechanism [PROVED identification], and $o(1)$ relative
  accuracy is a factor $\asymp x$ short of the needed
  $o(1/x)$ [PROVED arithmetic].  These theorems also have no
  prime-tuple weights, no rough restriction, and no power
  saving [PROVED statement comparison]; the needed weighted,
  power-saving version is [OPEN].

## 6. What is provable: log saving, and why

Major arcs give the singular-series main term; minor arcs use
$\sup_{\rm minor}|S(\alpha)|\ll_Ax(\log x)^{-A}$ for
$S(\alpha)=\sum_{n\le x}\Lambda(n)e(n\alpha)$ with major arcs
$q\le(\log x)^B$, via the Vinogradov–Vaughan bound
$|S(\alpha)|\ll(Nq^{-1/2}+N^{4/5}+(Nq)^{1/2})\log^4N$
[PROVED lit.; statement in
https://arxiv.org/html/2607.27282v2 ], times Parseval
$\int|S|^2=\sum\Lambda^2\sim x\log x$ [PROVED].  Hence
$\mu_2^{\rm cent},\mu_4^{\rm cent}\ll_A(\log x)^{-A}$ for any
fixed $A$, dyadic and (adapted) for $H\gg x^{1/3+\varepsilon}$,
via $\mu_4\le(\sup|d|)^2\mu_2$ [DERIVABLE, prior theory file
§5].  Best provable power of $x$: exponent $0$ [DERIVABLE
assessment]; any power saving $\mu_4\ll x^{-\eta}$, $\eta>0$,
is [OPEN].  Parseval $\int_0^1|S|^4=\sum_NR_\Lambda(N)^2$ is
additive energy of primes, a $\mu_2$-type quantity, not
$\sum_N|E(N)|^4$, which is an 8-variable correlation with a
triple Fourier integral [PROVED identification];
Hausdorff–Young loses $\asymp\sqrt x$ against the needed
bound [PROVED scaling].  Exceptional-set power savings —
Montgomery–Vaughan $E(x)\ll x^{1-\delta}$ [PROVED lit.] and
Pintz $E(x)<x^{0.72}$ [PROVED lit.,
https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ]
— bound the zero set $G(N)=0$ only; moderate deviations
$f(N)>-c$ on a set of density $(\log x)^{-A}$ are compatible
with them [PROVED distinction].  In Siegel-zero scaling, a
zero at $\beta=1-\kappa$ contributes relative deviation
$\asymp x^{-\kappa}$ on a positive-density set, so
$\mu_4^{\rm cent}\ll x^{-\eta}$ would force
$\kappa\gtrsim\eta/4$ and needed $\mu_4=o(1/x)$ corresponds to
$\beta<3/4$ scale [HEURISTIC model]; under GRH
[CONDITIONAL] $E(x)\ll x^{1/2}\log^3x$ [CONDITIONAL lit.] but
no power-saving $\mu_4$ follows by known arguments
[DERIVABLE assessment].  GRH, quasi-RH, Hardy–Littlewood and
Chowla are not assumed anywhere in the unconditional claims
above [PROVED by inspection of the labels].

## 7. Weaker bounds: quantified exceptional count

For any centre with margin $\delta>0$ (deviation needed to
reach $f>-c$), Markov gives the exact formula
$$\#\{N\in I:f(N)>-c\}\le\frac{M\mu_4^+}{\delta^4}$$
[PROVED], with $\delta=|f_0|-c$ for (B), $\delta=m-c$ for (A)
given $\bar f_I\le-m$, $\delta=m_0-c$ for (C-emp) given
$\sup m_{\rm bin}\le-m_0$ [PROVED].  Consequences [PROVED
arithmetic from the stated hypothesis in each row]:

| hypothesis on $\mu_4^+$ (dyadic) | exceptional count | status of hypothesis |
|---|---|---|
| $\ll_A(\log x)^{-A}$, any fixed $A$ | $O_A\!\bigl(x(\log x)^{-A}/\delta^4\bigr)$ | [DERIVABLE] |
| $\ll x^{-\eta}$, $0<\eta<1$ | $O\!\bigl(x^{1-\eta}/\delta^4\bigr)$ | [OPEN] |
| $\ll x^{-1}(\log x)^B$ | $O\!\bigl((\log x)^B/\delta^4\bigr)$, still not $<1$ if $B\ge0$ | [OPEN] |
| $=o(1/x)$ | $o(1)$, hence $0$: MIN | [OPEN]; implication [PROVED] |
| truth $\sim C_4\log^4x/x^2$ (C-emp) | allowed $\sim C_4\log^4x/(2x\delta^4)\to0$ | [HEURISTIC] |

The $\mu_2$ analogue $\#\le M\mu_2/\delta^2$ with provable
$\mu_2\ll_A(\log x)^{-A}$ gives the same almost-all quality
[DERIVABLE], while at heuristic truth
$\mu_2\sim0.56\log^2x/x$ it leaves $\asymp\log^2x$ allowed
exceptions, so $\mu_2$ can never exclude uniformly even if
evaluated exactly [PROVED arithmetic from HEURISTIC
variance]; $\mu_4$ is the first viable moment [PROVED
arithmetic].  Higher moments $\mu_{2k}^+$ need the same
$o(1/M)$ for every fixed $k$ [PROVED, Markov] with provable
bound still $(\log x)^{-A}$ [DERIVABLE]: no gain [PROVED
arithmetic].  Comparison with Pintz: MIN exceptions include
Goldbach exceptions ($G(N)=0\Rightarrow\mathscr L(N)=S(N)\ge0
>-cW$) [PROVED], but $f(N)>-c$ does not imply $G(N)=0$
[PROVED], so the $O_A(x(\log x)^{-A})$ bound above neither
improves nor is improved by $E(x)<x^{0.72}$ [PROVED logic];
they bound different sets [PROVED].

## 8. Ledger

| claim | label |
|---|---|
| $\mathscr L=S-G$, block-parity sign rule, config identities §5.1 | [PROVED] |
| Ratio-of-sums dyadic mean $\to f_0$ | [PROVED] |
| Mean-of-ratio dyadic / $H\gg x^{1/3+\varepsilon}$ $\to f_0$ | [DERIVABLE] |
| Mean-of-ratio $H\le x^{1/3}$ | [OPEN] |
| Drift $-0.709/\log x$; $f\to f_0$ pointwise | [HEURISTIC]; pointwise [OPEN] |
| Sawtooth amplitude $\approx0.990/t$ leading, $\approx1.2/t$ measured | [HEURISTIC]; measured [PROVED finite] |
| $\sup m_{\rm heur}\le-0.19$ | [PROVED] (definition) |
| Empirical bin means bounded away from $0$ | [DERIVABLE] |
| Bin-mean variation $\asymp x^{-4/3}$; rigorous $o(1/x)$ | [HEURISTIC]; [OPEN] |
| (B) $o(1/M)\Rightarrow$ MIN, no mean needed | [PROVED] |
| (A) $+$ mean, (C-emp) $+$ bin means $\Rightarrow$ MIN | [PROVED] implications |
| Two-sided $f_0$ / (C-expl) $\mu_4=o(1/x)$ | [HEURISTIC] false |
| (B) strictly weakest; $\mu_4$ bounds strictly stronger than MIN | [PROVED] |
| $m(N)=f(N)$ centring; sup-deviation route to $\mu_4$ | [CIRCULAR] |
| Bounded sup deviation about explicit $m$ | [EQUIVALENT-TO-MIN] up to constants [PROVED] |
| Config correlation identifications §5.2 | [PROVED] identification |
| Pointwise Chowla / prime-quadruplet content | [OPEN]; HL form [CONDITIONAL] |
| Small configs $O(W^2)$, negligible at threshold | [PROVED] |
| $W^4$ cancellation needs relative $o(1/x)$ | [PROVED] scale |
| Correlation bound $\Leftrightarrow$ $\mu_4=o(1/M)$ | [PROVED] |
| Provable $\mu_4\ll_A(\log x)^{-A}$; exceptional formula §7 | [DERIVABLE]; formula [PROVED] |
| Any power-saving $\mu_4$; $\mu_4^+=o(1/M)$ | [OPEN] |
| GRH exceptional bound; Siegel scaling | [CONDITIONAL]; [HEURISTIC] model |
| MIN; Goldbach; Chowla | [OPEN]; none assumed |

**Minimal missing lemma, exhausted form** [OPEN]:
$\mu_4^+(f_0)=o(1/M)$ on dyadic windows — equivalently, by
§5.5, evaluation of the distinct $+$ $2{+}1{+}1$ quadruple
prime–Liouville correlations with centring cancellation to
relative $o(1/x)$ at the $W^4$ level.  It implies MIN
[PROVED], is strictly stronger than MIN [PROVED], is not
[EQUIVALENT-TO-MIN] [PROVED], and is a full power of $x$
beyond the provable $(\log x)^{-A}$ [DERIVABLE vs OPEN].
The three centrings do not change this: (B) is the weakest
sufficient statement but has no expansion [PROVED]; (A) is
valid but sawtooth-capped at $\eta\le1/3$ [HEURISTIC];
(C-emp) is valid and rate-optimal heuristically but its
bin-mean variation bound is [OPEN]; (C-expl) two-sided is
heuristically false [HEURISTIC].  No centring choice, window
choice, or absolute-value correlation input closes the power
gap [PROVED arithmetic from §§3,5,6].

## Sources

Internal: `fourth-moment.md`, `fourth-moment-theory.md`,
`fourth-moment-compute.md`,
`liouville-limit-heuristic-averaged.md`.
External (web-verified 13 Dec 2026):
Matomäki–Radziwiłł–Tao, averaged Chowla,
https://arxiv.org/abs/1503.05121 ;
Tao, logarithmically averaged Chowla,
https://arxiv.org/abs/1509.05422 ;
Pintz, exceptional set $E(x)<x^{0.72}$ and history,
https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ;
Grimmelt, Goldbach numbers in short intervals,
https://arxiv.org/pdf/1910.05187 ;
Kaczorowski–Perelli–Pintz, short intervals (Perelli–Pintz
statement), https://www.denisevellachemla.eu/lien-HRG-CG.pdf ;
Kuperberg, Gallagher singular-series averages,
https://arxiv.org/pdf/2210.09775 ;
Kowalski, singular series / Hardy–Littlewood tuples,
https://people.math.ethz.ch/~kowalski/singular-series-distribution.pdf ;
Fan, rough numbers / Buchstab function,
https://pure.mpg.de/rest/items/item_3579850_1/component/file_3579851/content ;
Vinogradov–Vaughan bound statement,
https://arxiv.org/html/2607.27282v2 .
