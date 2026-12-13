# DYAS minimum theorem, engine 2 — variation/concentration + band

DYAS internal, 13 Dec 2026. Inputs: `minimum-theorem.md` §§1,5,
`liouville-limit-sieve.md`. **Goldbach NOT proved. MIN NOT proved.**
Labels: PROVED / DERIVABLE (standard adaptation, not in literature in
this exact form) / CONDITIONAL / HEURISTIC / MODEL / OPEN / FALSE /
VERIFIED-TO-BOUND.

Notation: $N$ even, $\mathscr L=S-G$, $R=G+S$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$f(N)=\mathscr L(N)/W(N)$, $f_0=C_2(\ln2-1)=-0.20257$ [HEURISTIC limit],
$e(N)=f(N)-f_0$. **(MIN)** $\mathscr L(N)\le -cW(N)$ for all large even
$N$, some $c>0$ [OPEN]. Window $I=[x,x+H]$, $M\approx H/2$ even points,
$\bar f_I$ window mean, one-sided sup deviation
$D_I^+=\max_{N\in I}(f(N)-\bar f_I)$. Transfer
$\bar f_I\le -m$, $D_I^+\le m-c\Rightarrow f\le-c$ on $I$
[PROVED implication, prior DYAS §5]; $D_I^+$ at needed strength is
EQUIVALENT to MIN given the mean [PROVED logic, prior DYAS §5]. This
note asks whether *moments* can supply $D_I^+$, and re-examines the
$\alpha=1/4$ band wall under Harman/Bombieri Type-II extensions.

## 0. Headline verdicts

1. **Second moment can never close MIN on a dyadic window, even at
   heuristic truth** [PROVED arithmetic from HEURISTIC variance]:
   Chebyshev/union bound leaves $\sim30\log^2x$ allowed exceptions.
   **Fourth moment at heuristic truth would close it with room to
   spare** [PROVED arithmetic]: allowed exceptions
   $\sim5400\log^4x/x\to0$. The first viable moment is the fourth.
2. Provable moments today: normalised $\mu_2,\mu_4\ll_A(\log x)^{-A}$
   for any fixed $A$ [DERIVABLE, §1.3]. Needed: $\mu_4\ll x^{-1-\eta}$,
   some $\eta>0$ (dyadic window). **Gap: a full power $x^{1+\eta}$,
   against a truth of $\mu_4\asymp\log^4x/x^2$** [HEURISTIC]. Chaining
   cannot manufacture the missing power from log-saving moments
   [PROVED, MODEL counterexample §1.5].
3. $\alpha=1/4$ is a triple coincidence [PROVED identities/MODEL
   accounting]: $\Omega(m')\le2$ above it; Vaughan Type-II bottom
   modulus exponent $(1+2\alpha)/3$ crosses $1/2$ (BV) there; cofactor
   Buchstab parameter $u=(1-\alpha)/\alpha$ crosses $3$ there.
   Dispersion levels $\theta=4/7,3/5,5/8$ formally cover the *bottom
   edge* for all $\alpha\le1/3$ but never the top edge
   ($(2+\alpha)/3\ge3/4$), and do not apply as stated (fixed residue,
   well-factorable weights vs residue $a=N$, $\mu$-weights)
   [PROVED assessment, prior DYAS]. Harman discarding on signed bands
   loses more in absolute bound ($\approx4.4W$ per unit $\alpha$) than
   it gains in signed mass ($1.08$–$2.97W$ per unit $\alpha$)
   [HEURISTIC densities, PROVED arithmetic]. Bombieri's asymptotic
   sieve determines everything except one parity scalar; for
   $\mathscr L$ that scalar *is* $f$ [MODEL identification, §2.4].

## 1. Variation / concentration

### 1.1 Heuristic size of fluctuations [HEURISTIC + VERIFIED-TO-BOUND]

Computed (prior DYAS §5): sd $f=0.00386$ at $10^7$, $0.00144$ at
$10^8$; sup deviation from mean $0.0173$ over $10{,}001$ evens,
$0.0050$ over $1{,}001$ evens [VERIFIED-TO-BOUND]. These fit
$$\sigma^2:=\operatorname{Var} f \sim c_{\rm var}\frac{\log^2x}{x},
\qquad c_{\rm var}\approx0.57\text{--}0.61\ \text{(fitted)},$$
i.e. $\sigma\approx0.78\log x/\sqrt x$ [HEURISTIC; fit arithmetic
PROVED]. Mechanism: $f$ is a sum of $\approx R\approx1.12W$ signed
terms normalised by $W$; if terms were independent,
$\operatorname{Var}\mathscr L\approx R$, so
$\operatorname{Var}f\approx1.12/W\asymp\log^2x/x$ up to the singular
factor [HEURISTIC]. Margin comparison: needed $D_I^+\le0.10$ (say),
truth $\sigma\approx0.004$ at $10^7$ — deviation budget is
$\approx25\sigma$ [VERIFIED-TO-BOUND]. Concentration is overwhelming
in truth; the question is purely what moments can *prove*.

### 1.2 Diagonal / off-diagonal anatomy of moments

Freeze roughness at $x^{1/3}$ on a dyadic window (band-width error
$O(W/\log x)$ heuristic, switching upper of same order [MODEL];
exact $\rho_N$ varies with $N$ and must be handled in any real proof).
Write $\mathscr L(N)=\sum_{p\le N/2}a_{N-p}$,
$a_m=\lambda(m)\mathbf 1_{P^-(m)>x^{1/3}}$, $a_m^2=\rho(m)$.

**Second moment.** $\sum_{N\in I}\mathscr L(N)^2$ expands over
$(p_1,p_2)$:
- *Diagonal* $p_1=p_2$: $\sum_N\sum_p\rho(N-p)=\sum_NR(N)\approx
  1.12\,M W$ [HEURISTIC main; upper bound PROVED]. Normalised by
  $MW^2$: $\approx1.12/W\asymp\log^2x/x$ — exactly variance scale.
- *Off-diagonal* $p_2-p_1=h\ne0$: terms
  $\lambda(m)\lambda(m+h)\rho(m)\rho(m+h)$ with a prime condition —
  Chowla-type shifted Liouville correlations restricted to rough
  $m$ and prime complements [PROVED identification]. These must
  produce the mean-square $f_0^2W^2$ per point ($0.041W^2\gg$ diagonal
  $1.12W$) and then cancel against the centring
  $e(N)=f(N)-f_0$ to leave only $\sigma^2$. **The cancellation of
  off-diagonal against $f_0^2$ is the entire content of a sharp
  variance bound**; it is prime-pair/singular-series input, available
  on average over $N$ (circle method major arcs) but only to
  log-saving accuracy (§1.3) [DERIVABLE assessment].

**Fourth moment.** $\sum_N e(N)^4$ expands over $(p_1,\dots,p_4)$.
Pairings $p_1=p_2\ne p_3=p_4$ etc. give the Gaussian Wick term
$3\sigma^4\approx3c_{\rm var}^2\log^4x/x^2\approx1.08\log^4x/x^2$
normalised [HEURISTIC]. Distinct $p_i$ give 4-point correlations
$\lambda(m+h_1)\lambda(m+h_2)\lambda(m+h_3)$ with three prime
conditions — Hardy–Littlewood $k$-tuple / 4-point Chowla strength
pointwise [PROVED identification], again only averaged-log-saving
available. Centring must cancel $f_0^4$, $6f_0^2\sigma^2$ cross terms
etc. [PROVED algebra].

**Lag-1 correlation.** $\operatorname{Cov}(e(N),e(N+2))$: shared-$m$
terms need twin primes $p,p+2$ *and* $\rho(m)$, costing an extra
$1/\log x$ over diagonal; shared-$p$ terms need
$\lambda(m)\lambda(m+2)\rho(m)\rho(m+2)$ summed over primes $p$,
same extra log factor. Hence covariance $O(\log x/x)$ normalised,
autocorrelation $O(1/\log x)\to0$ [HEURISTIC], matching computed
$-0.015,-0.031$ and sd $\Delta f\approx\sqrt2\,$sd $f$
[VERIFIED-TO-BOUND]. **No Lipschitz/smoothness structure exists to
chain along** [HEURISTIC + VERIFIED-TO-BOUND; prior DYAS §5]:
adjacent values are near-independent draws, so sup control =
concentration of each draw, i.e. MIN itself in disguise — *unless*
moments are strong enough for a union bound, which is a genuinely
averaged input (§1.4).

### 1.3 Provable moments: log saving only

Standard circle method for the convolution $\mathbf1_{\rm prime}*a$
[DERIVABLE — adaptation of almost-all Goldbach; exact $\mathscr L$
version not quoted from literature]: major arcs give main term
$f_0W(N)$ (singular series), minor arcs bounded by
$\sup_{\rm minor}|S_{\rm prime}(\alpha)|\ll_Ax(\log x)^{-A}$
(Vinogradov–Vaughan [PROVED lit.]) times
$\|\hat a\|_2^2=\sum a_m^2\asymp x/\log x$ [PROVED, Mertens].
Parseval then gives, dyadic window,
$$\mu_2:=\frac1M\sum_{N\in I}e(N)^2\ll_A(\log x)^{-A}
\quad\text{any fixed }A\quad\text{[DERIVABLE]}.$$
Crude fourth moment via $\sup_N|e(N)|\ll\log\log x$ (from
$|\mathscr L|\le R\le2.6406W$ limsup and $W\ll x\log\log x/\log^2x$
[PROVED, prior DYAS]) times $\mu_2$:
$\mu_4\ll_A(\log\log x)^2(\log x)^{-A}$ [DERIVABLE]. Same for
$\mu_{2k}$, any fixed $k$, constants depending on $k,A$.
Consequence: exceptions $\{e>\delta\}$ number
$O_{A,\delta}(x(\log x)^{-A})$ — almost-all asymptotic [PROVED lit.
for Goldbach analogue: Fujii, Brüdern–Kaczorowski–Perelli, via prior
DYAS; short intervals $H\gg x^{1/3+\varepsilon}$ Perelli–Pintz
[PROVED lit.], improved exceptional range $H>x^{7/120+\varepsilon}$
(Grimmelt) [PROVED lit.]]. Zero-density refinements give power-saving
exceptional sets for $G(N)=0$ specifically ($E(x)<x^{0.72}$ Pintz;
$x^{1/2}\log^3x$ under GRH [PROVED/CONDITIONAL lit., prior DYAS]) but
**not** $\mu_4\ll x^{-1-\eta}$ for $e(N)$, and $e>\delta$ is a much
larger set than $G=0$ a priori [PROVED logic]. No power-saving
$\mu_2$ or $\mu_4$ for $e$ is known [OPEN]; note $\mu_2\ll x^{-1-\eta}$
is heuristically FALSE (truth $\asymp\log^2x/x$) [HEURISTIC].

### 1.4 Union bound arithmetic: exponents needed vs available

Exceptions in window: $\#\{N\in I:e(N)>\delta\}\le
M\mu_{2k}/\delta^{2k}$ [PROVED, Markov]. To force $<1$ exception
need $\mu_{2k}<\delta^{2k}/M\approx2\delta^{2k}/H$.

| window | moment | needed $\mu_{2k}\ll$ | heuristic truth | verdict at truth |
|---|---|---|---|---|
| $H=x$ | $\mu_2$ | $0.02/x$ ($\delta=0.1$) | $0.6\log^2x/x$ | **fails by $30\log^2x$** |
| $H=x$ | $\mu_4$ | $2\times10^{-4}/x$ | $1.08\log^4x/x^2$ | **passes, margin $x/(5400\log^4x)$** |
| $H=x^\theta$ | $\mu_2$ | $\asymp x^{-\theta}$ | $\log^2x/x$ | passes iff $\theta<1$ (truth) |
| $H=x^\theta$ | $\mu_4$ | $\asymp x^{-\theta}$ | $\log^4x/x^2$ | passes iff $\theta<2$ (truth) |
| any $H=x^\theta,\theta>0$ | provable $\mu_{2k}$ | $x^{-\theta}$ | $(\log x)^{-A}$ available | **fails by $x^{\theta}/(\log x)^A$** |

[PROVED arithmetic from HEURISTIC moments.] Reading:
- **$\mu_2$ route is FALSE in principle on dyadic windows**: even a
  sharp variance theorem cannot union-bound to every $N$; Gaussian
  tails are thinner than Chebyshev sees. $\mu_2$ at truth would only
  cover windows $H\ll\delta^2x/(c_{\rm var}\log^2x)\approx
  0.017x/\log^2x$, and proving the *mean* $\bar f_I\le-m$ on such
  windows still needs short-interval input, while provable $\mu_2$
  there is worse, not better [PROVED arithmetic; OPEN inputs].
- **$\mu_4$ route is the first viable one**: any
  $\mu_4\ll x^{-1-\eta}$ ($\eta>0$, dyadic; $\mu_4\ll x^{-\theta-\eta}$
  for window $x^\theta$) plus proved mean gives MIN on that window
  [PROVED implication]. Truth overshoots the requirement by almost a
  full power of $x$. One-sided version with $(e)_+^4$ suffices
  [PROVED].
- **Available vs needed**: $(\log x)^{-A}=x^{-o(1)}$ vs $x^{-1-\eta}$.
  The missing factor is $x^{1+\eta}/(\log x)^A$ — essentially the
  whole power. This is not a constants problem; no choice of
  $\delta$ (i.e. of $c$ in MIN, $\delta=0.20257-c$) changes the
  exponent [PROVED arithmetic].

Is $\mu_4\ll x^{-1-\eta}$ parity-blocked? It *implies* MIN [PROVED
implication], so any proof contains parity-breaking content
somewhere. But it is an averaged statement: the per-$N$ parity twist
($f\equiv+0.9152$ [MODEL extremal, prior DYAS]) is not a global
counterexample sequence, because averaged $\lambda$-correlations over
shifts are provable (averaged Chowla [PROVED lit.]) and the circle
method already gives log-saving $\mu_4$. **Whether averaged methods
(circle + zero density + dispersion) can reach power-saving $\mu_4$
without pointwise parity input is OPEN** — this is the sharpest
formulation of engine 2: *power saving in the fourth moment*, not
"variation" per se.

### 1.5 Chaining / maximal inequalities cannot help [PROVED]

Dudley chaining needs subgaussian increment tails:
$\mu_{2k}(e(N)-e(N'))^{1/2k}\ll\sigma\sqrt k$ for $k$ up to
$\sim\log M$. At heuristic truth this holds and gives
$\sup_I|e|\ll\sigma\sqrt{\log x}\asymp\log^{3/2}x/\sqrt x\ll\delta$
[HEURISTIC/MODEL]. Provably, increment moments have only log saving,
same as $\mu_{2k}$ itself, and chaining with polynomial tails
reproduces the union bound up to constants [PROVED, standard].
MODEL counterexample showing logical insufficiency: $M$ variables,
one uniformly random spike of size $\delta$, rest $0$: mean
$\approx0$, $\mu_4=\delta^4/M\approx2\delta^4/x$ — wait, that
*satisfies* the needed $\mu_4$ bound borderline and has
$\sup=\delta$; rescale spike $\delta$ with probability
$(\log x)^{-A}$ per coordinate (independent): $\mu_4\approx
\delta^4(\log x)^{-A}$ matches provable bounds, yet
$\sup_I e=\delta$ with probability $\to1$ [PROVED, MODEL]. Hence
log-saving moments + chaining $\not\Rightarrow$ sup bound, as a
matter of logic. Maximal inequalities over dyadic blocks change
nothing: need $<1$ exception per block, summably [PROVED logic].

## 2. Band $\alpha=1/4$: threshold mechanism and Type-II extensions

### 2.1 Exact threshold mechanism [PROVED identities; MODEL accounting]

Buchstab: $\mathscr L=\mathscr L_{1/4}+B(1/4,1/3]$,
$B$ signed mass $-0.17048W$ of total $-0.20257W$;
$\mathscr L_{1/4}$ mass $-0.03209W$ [HEURISTIC, prior DYAS].
Three thresholds coincide at $\alpha=1/4$:
1. **$\Omega$ collapse**: $r>N^\alpha$, $m'\le N/r<N^{1-\alpha}$,
   $P^-(m')\ge r$. $\Omega(m')\ge3\Rightarrow m'\ge r^3>N^{3\alpha}$;
   impossible iff $3\alpha\ge1-\alpha$, i.e. $\alpha\ge1/4$. Above
   $1/4$: $B=-\#\{p+rq=N\}+\#\{p+rst=N\}$ exactly [PROVED identity],
   heuristic $-0.26767W+0.09719W$ [HEURISTIC]. The band *is* a
   prime-configuration difference; no internal $\lambda$-oscillation
   remains beyond prime-vs-semiprime.
2. **Vaughan/BV crossing**: cofactor scale $X=N^{1-\alpha}$, Type-II
   divisor $\ge X^{1/3}$, modulus exponent
   $\alpha+(1-\alpha)/3=(1+2\alpha)/3>1/2\iff\alpha>1/4$ [MODEL
   accounting, prior DYAS §4.2]. Below $1/4$ the bottom of the
   Type-II range is inside BV; above, *no part* of the remainder is.
3. **Buchstab parameter**: $u=(1-\alpha)/\alpha=3$ at $\alpha=1/4$
   [PROVED arithmetic]; signed density
   $dB/W=C_2F(\alpha/(1-\alpha))\,d\alpha/(\alpha(1-\alpha))$ with
   $F$ the delay-equation function [HEURISTIC derivation PROVED given
   integral form, prior DYAS], values $-1.080$ ($\alpha=1/4$),
   $-1.795$ ($0.28$), $-2.239$ ($0.30$), $-2.971$ ($1/3$) per unit
   $\alpha$ [PROVED arithmetic]. Unsigned density averages
   $0.36486/(1/12)\approx4.38$ per unit $\alpha$ [HEURISTIC masses].
   Cancellation factor in band: $2.14$ overall [HEURISTIC], vs
   $12.8$–$3173$ in low bands [HEURISTIC, prior DYAS table].

Granting pieces exact for free still fails: $B$ exact +
$\mathscr L_{1/4}\le2.6406W$ gives $\mathscr L/W\le+2.470$;
$\mathscr L_{1/4}$ exact + switching $B\le0.9699W$ gives $\le+0.938$
[PROVED arithmetic, prior DYAS §1]. **Both sides must be evaluated
to $\lesssim0.17W$ absolute accuracy; there is no dominant-band
shortcut** [PROVED arithmetic].

### 2.2 What Type-II range extension would give, in constants

Formal modulus coverage: level $\theta$ covers Type-II bottom edge
iff $\alpha\le(3\theta-1)/2$; covers top edge
$(2+\alpha)/3$ iff $\alpha\le3\theta-2$ [PROVED arithmetic]:

| $\theta$ | bottom edge $\alpha\le$ | top edge $\alpha\le$ | status |
|---|---|---|---|
| $1/2$ (BV) | $0.250$ | $-0.5$ (none) | PROVED input |
| $4/7\approx0.571$ (BFI dispersion) | $0.357$ | $-0.286$ (none) | fixed residue/well-factorable only |
| $3/5=0.6$ (Maynard) | $0.400$ | $-0.2$ (none) | same caveat |
| $5/8=0.625$ | $0.4375$ | $-0.125$ (none) | same caveat |
| $3/4$ | $0.625$ | $0.25$ | hypothetical |
| $7/9\approx0.778$ | $0.667$ | $1/3$ (full band) | hypothetical |
| $1$ (EH) | $1$ | $1$ | modulus only; $\beta_t$ weight remains |

Fraction of Type-II log-range covered at level $\theta$ (formal):
$[\theta-(1+2\alpha)/3]/[(1-\alpha)/3]$ when positive; e.g.
$\theta=3/5$: $40\%$ at $\alpha=1/4$, $20\%$ at $\alpha=1/3$
[PROVED arithmetic]. **But partial coverage evaluates nothing by
itself**: Vaughan/Heath–Brown decompositions can shift cutoffs so the
remainder sits in a covered sub-range only if bilinear information is
available for the actual sequence $a_m=\mathbf1_{N-m\text{ prime}}$
at fixed $N$, with $\mu$-weights and residue $a=N$ — dispersion
results are variance over moduli at fixed residue with well-factorable
weights, three mismatches [PROVED assessment, prior DYAS §4].
Claiming dispersion $\theta$ evaluates any slice of $B(1/4,1/3]$
today: FALSE as stated.

If (hypothetically) bilinear info covered $\alpha\in[\alpha_1,1/3]$
fully, evaluated signed mass $\approx\int_{\alpha_1}^{1/3}|dB|/W$:
$\alpha_1=0.30$ captures $\approx0.077W$ ($45\%$ of band);
$\alpha_1=0.28$, $\approx0.12W$ [HEURISTIC density integration].
Uncovered $[\,1/4,\alpha_1]$ absolute bound via unsigned mass
$\approx4.38(\alpha_1-1/4)W$: $0.22W$ at $\alpha_1=0.30$ — already
exceeds total margin $0.20257W$ before low bands [PROVED arithmetic
from HEURISTIC densities; provable unsigned bounds are larger].
**Coverage must be essentially complete ($\alpha_1-1/4\lesssim0.02$
even ignoring $\mathscr L_{1/4}$) for discarding arithmetic to close**
[MODEL].

### 2.3 Harman sieve on signed bands [PROVED ceiling for discarding]

Harman's sieve Buchstab-decomposes an *unsigned* count, evaluates
Type-I/II pieces, discards remaining pieces by positivity, loss =
discarded mass [PROVED lit. mechanism]. For $R_\beta$ this yields
linear-sieve constants $f(s)/F(s)$, $s=\theta/\beta$; at
$\beta=1/3,\theta=1/2$: $s=1.5$, $f=0$ — no positive lower bound for
$R$ [PROVED, prior DYAS]. For $\mathscr L$ discarded pieces are
signed: discarding $B(1/4,1/3]$ throws away $-0.17048W$ of main term
(the thing to be proved negative); discarding low bands costs their
unsigned mass ($0.74W,0.37W,0.37W$) against signed masses
($0.0002W,0.003W,0.029W$) [HEURISTIC masses; PROVED that positivity
gives only unsigned bounds]. Per-unit-$\alpha$ accounting (§2.1):
signed gain $\le2.97W$, discarding cost $\approx4.38W$ in the top
band and far worse below — **Harman discarding is net-negative at
every $\alpha$ for the signed problem** [MODEL arithmetic]. Harman
machinery becomes useful only *after* a bilinear axiom evaluates the
discarded pieces, at which point it is bookkeeping, not the engine
[PROVED assessment, prior DYAS §5.2].

### 2.4 Bombieri asymptotic sieve / Friedlander–Iwaniec axiom (B)

Bombieri's asymptotic sieve: distribution level $\theta$ (even
EH $\theta\to1$) determines generalised von Mangoldt sums
$\Lambda_k$, $k\ge2$, and all sieve-accessible statistics, leaving
exactly one undetermined parity scalar $\delta\in[0,2]$ in the twin
analogue; prime case $k=1$ is excluded [PROVED lit.]. For
$\mathscr L$ the scalar is $f$ itself: Type-I data at any
$\theta\le1$ is consistent with twists
$\mathscr L/W=+0.9152$ (even) and $-1.320$ (odd) [MODEL extremal;
ceiling PROVED for method class, prior DYAS]. **No $\theta$-only
extension — BV, dispersion, EH, GEH — moves the band constants at
all** [PROVED ceiling]. What breaks it is Friedlander–Iwaniec axiom
(B): cancellation in $\sum_{m\sim M}\gamma(n)\mu(mn)a_{mn}$,
$M$ around $\sqrt D$, for the sequence $a_m=\mathbf1_{N-m\text{
prime}}$ [PROVED lit. statement; OPEN for this sequence]. FI verify
(B) for thin polynomial sequences ($a^2+b^4$) via harmonic analysis of
the sequence [PROVED lit.]; $\{N-p\}$ at fixed $N$ has no such
structure known [OPEN]. If (B) held at needed scales, *all* bands
evaluate: $B(1/4,1/3]=-0.17048W+o(W)$,
$\mathscr L_{1/4}=-0.03209W+o(W)$, MIN with any $c<0.20257$
[CONDITIONAL implication]. Partial (B) (restricted $M$-range) =
partial $\alpha$-coverage of §2.2, with same completeness requirement
[MODEL].

## 3. Synthesis: engine 2 stopping points

| route | needed | available | gap | label |
|---|---|---|---|---|
| sup deviation $D_I^+$ | $\le0.10$ uniform | trivial $5.281$; truth $0.005$–$0.017$ | proof $\times53$ short | OPEN, EQUIV. MIN |
| $\mu_2$ union bound | $\ll x^{-1}$ dyadic | $(\log x)^{-A}$; truth $\log^2x/x$ | FALSE at truth | FALSE route |
| $\mu_4$ union bound | $\ll x^{-1-\eta}$ | $(\log x)^{-A}$; truth $\log^4x/x^2$ | $x^{1+\eta}$ | OPEN, implies MIN |
| chaining | subgaussian increments $k\lesssim\log x$ | poly tails, log saving | logical insufficiency | FALSE from current inputs |
| band $B(1/4,1/3]$ eval. | $\pm0.17W$ abs. accuracy, both sides | $[-1.511,+0.970]W$ switching | factor $\gtrsim5$ | OPEN |
| Harman discarding | signed gain $>$ unsigned loss | $2.97<4.38$ per unit $\alpha$ | net-negative | FALSE as engine |
| $\theta$ extension (EH/GEH) | move parity scalar | scalar undetermined $\in[-1.32,+0.92]$ | none | PROVED ceiling |
| FI axiom (B) for $\{N-p\}$ | bilinear cancellation | proved only thin polynomial seqs. | — | OPEN, sufficient |

**Minimal missing lemmas, engine 2 form** (any one suffices; each
OPEN): (i) $\mu_4=\frac1M\sum_{N\in I}(e(N))_+^4\ll x^{-1-\eta}$ on
dyadic windows [implies MIN, PROVED implication]; (ii) FI axiom (B)
for $a_m=\mathbf1_{N-m\text{ prime}}$ at scales covering
$\alpha\in(1/4,1/3]$ plus $\mathscr L_{1/4}=o(W)$ [CONDITIONAL
implication]. Note (i) is averaged and not obviously parity-blocked
by twist counterexamples, unlike every pointwise formulation; it is
the one place where "variation" might be more than a reformulation.
But the distance from $(\log x)^{-A}$ to $x^{-1-\eta}$ is a full
power of $x$, and no current averaged technology (circle, zero
density, dispersion) is known to give power saving in $\mu_4$ for
binary prime correlations [OPEN]. **MIN and Goldbach remain
unproved.**

## Sources

Internal: `minimum-theorem.md` §§1,5; `liouville-limit-sieve.md`
(band constants, threshold, switching/Harman accounting);
`separation-lower-upper.md` (levels, twists) via prior DYAS.
External: Friedlander–Iwaniec, *Asymptotic sieve for primes*, Ann.
148 (1998), https://arxiv.org/pdf/math/9811186 (axiom (B), parity
ceiling); Grimmelt, *Goldbach numbers in short intervals*,
https://arxiv.org/pdf/1910.05187 (Perelli–Pintz/Harman exceptional
ranges, $H>x^{7/120+\varepsilon}$); Merikoski, *On the largest square
divisor of shifted primes*, https://arxiv.org/pdf/1907.02246 (Harman
sieve Type-I/II mechanism); Tao, parity problem,
https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ .
