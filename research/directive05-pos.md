# DYAS Directive 05 — POS theorem: can the main-range sign be proved?

**Verdict: No by this decomposition as stated. The exact identity
$S_{\rm main}=-P+E$ is PROVED, but fixed-constant positivity
$P\ge p_0W$, $E\le e_0W$, $p_0>e_0$ is HEURISTICALLY FALSE:
$P/W$ and $E/W$ both grow like $a\log\log N$,
$a=2C_2e^{-\gamma}\rho(3/2)\approx0.4407$, cancelling to
$(P-E)/W\to C_2(1-\ln2)=0.2025725$ [HEURISTIC]. Hence no fixed
$e_0$ bounds $E/W$ uniformly, $P/E\to1$ heuristically (not
$\approx3.4$; that was a $10^7$ artefact), and separate bounds
need relative precision $o(1/\log\log N)$, i.e. asymptotics for
$P,E$ with error $o(W)$ — EQUIVALENT-TO-MIN in aggregate.
Strongest quotable unconditional lower constant: $p_0=0$
(positive $p_0$ OPEN). AVG-MAIN is DERIVABLE modulo standard
theorems plus one unexecuted principal-term lemma; not proved
here, no OPEN-strength input identified. MIN, BIL-MAIN,
separation and Goldbach remain unproved.**

Labels: PROVED / DERIVABLE / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND. Inputs:
`bilinear-main-structure.md` §§1–2,6, `bilinear-closure.md`,
`mobius-bilinear.md`; compute `directive05_compute.py`,
`directive05-data.json`; Lean `DyasResearch/PosTheorem.lean`.

Notation exact: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$B_0=2^J\le\sqrt N<2^{J+1}$,
$W(N)=N\log^{-2}N\prod_{\rm odd\ \ell\mid N}(\ell-1)/(\ell-2)$,
$\alpha(d_1)=1$ iff $d_1$ $z$-smooth squarefree,
$S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'}$,
$A_{b'}=\#\{d_1:\alpha(d_1)=1,(d_1,b')=1,
N/2\le b'd_1\le N-2,\ N-b'd_1\text{ prime}\}$.

## 1. Audit of the decomposition [PROVED, with two corrections]

Grouping pairs $(b',d_1)$ by $m=b'd_1=N-q$, $q$ prime $\le N/2$:
$b',d_1$ squarefree coprime force $m$ squarefree; conversely
$m=st$ ($s$ $z$-smooth part, $t$ $z$-rough part), $d_1\mid s$,
$u=s/d_1$, $b'=ut$, $\mu(b')=\mu(u)\mu(t)$ (disjoint prime
sets), $b'\le B_0\iff u\le B_0/t$. Hence exactly

$$S_{\rm main}=\sum_{q\le N/2\ {\rm prime}}c_{\rm main}(N-q),
\qquad c_{\rm main}(m)=\mu(t)M_s(B_0/t),$$

$M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$, $c_{\rm main}(m)=0$ for
non-squarefree $m$. Each $u$ once; multiplicity exact;
coprimality $(d_1,b')=1$ essential and not strengthened;
$(m,N)=1$ is FALSE (diagonal $q\mid N$) and is not assumed.

Support: for $N\ge64$, rough composite $t>z^2>\sqrt N\ge B_0$,
so nonzero terms have $t=1$ or $t=r$ prime, $z<r\le B_0$ only
[PROVED]. Signs: $t=1$ contributes $+M_m(B_0)$; $t=r$
contributes $-M_s(B_0/r)$. $M_s(T)$ depends only on
$s_T=\prod_{p\mid s,p\le T}p$: $M=1$ if $s_T=1$, $M=0$ if
$s_T$ prime, arbitrary small integer if $s_T$ composite.

Define
$P=\#\{q\text{ prime}\le N/2:m=rs,\ z<r\le B_0\text{ prime},\
s\ z\text{-smooth sqfree},\ P^-(s)>B_0/r\}$
($P^-(1)=+\infty$ convention; vacuous for $N>4$ since then
$m=r\le B_0<N/2$), i.e. $M_s(B_0/r)=1$ via $s_T=1$, and
$E=S_{\rm main}+P$. Then $S_{\rm main}=-P+E$ exactly [PROVED],
$P\ge0$, $E$ sign-indefinite. Boundaries: $q=2$, $q=N/2$
included; $m=N-1,N$ excluded; prime factor exactly $z$ lies in
$s$; $r=B_0$ vacuous for $N\ge16$; $r$ near $B_0$ gives
$T\in[1,2)$, $M=1$, correctly in $P$. Diagonal/$q=2$ terms in
$S_{\rm main}$ alone are $c_{\rm main}(m)$, $|c|\le\tau(m)$,
total $o(W)$ [PROVED bound]; the $O(\omega(N))$ grouping is
for full $\mathscr L$, not $S_{\rm main}$.

**Correction 1:** $M=1\not\iff s_T=1$. Composite $s_T$ can give
$M=1$: $s_T=3\cdot5\cdot7$, $T=35$: $1-3+3=1$ [PROVED
counterexample]. So $P$ is not all $M=1$ terms; $E$ eventually
contains extra negative $M=1$ terms. Extra count is $0$ to
$10^8$ only because $T_{\max}=B_0/z\le17.6$ and odd $s$ needs
$T\ge35$ [VERIFIED-TO-BOUND].

**Correction 2:** finite heuristic limits $p_\infty,e_\infty$
in `bilinear-main-structure.md` §2 do not exist [HEURISTIC,
§2 below]. The conditional implication
(POS) $\Rightarrow$ BIL-MAIN remains valid algebra [PROVED,
Lean `bilmain_of_pos`], but its hypotheses are heuristically
false at fixed constants.

## 2. Heuristic size of $P,E$: $\log\log N$ growth [HEURISTIC]

Put $K=B_0/r\in[1,B_0/z]$, $K_{\max}\sim N^{1/6}$. Counting
$(r,s)$ pairs times prime-complement probability with
$K$-scale local factors (primes $\ell\le K$ see $\ell\nmid m$
forced; $\ell>K$ see $\Pr(\ell\nmid q)=1-1/\ell$):

$$\frac PW\approx2\int_1^{K_{\max}}d_s(K)
\frac{C_2(K)S_K(N)}{S(N)}\frac{dK}{K},$$

$d_s(K)$ density of $z$-smooth squarefree odd $s$ with
$P^-(s)>K$, $C_2(K)=\prod_{\rm odd\ \ell\le K}(1-(\ell-1)^{-2})$,
$S_K(N)=\prod_{\rm odd\ \ell\mid N,\ell\le K}(\ell-1)/(\ell-2)$.
For $K\to\infty$, $K=N^{o(1)}$:
$d_s(K)\sim\rho(3/2)e^{-\gamma}/\log K$ (Dickman
$\rho(3/2)=1-\log\frac32$, Mertens, squarefree correction
$\to1$), integrand $\sim a/(K\log K)$,
$a=2C_2e^{-\gamma}\rho(3/2)\approx0.4407$. Hence

$$P/W=a\log\log N+b_P(N)+o(1),\qquad
E/W=a\log\log N+b_E(N)+o(1),$$

$b_P-b_E\to0.2025725$ using prior
$S_{\rm main}/W\to-C_2(1-\ln2)$ [HEURISTIC]. $b_P,b_E$ depend
on small prime divisors of $N$ (via $S_K/S<1$) and
$c_B=B_0/\sqrt N\in(1/2,1]$; sampled $b_P\in[-1.11,-0.71]$,
$b_E\in[-1.29,-0.96]$. Dyadic fuzz changes $P,E$ individually
by $O(W)$, cancelling in $P-E$ [HEURISTIC]. Truncating
$r\le N^{1/2-\delta}$ gives finite limits
$p_\delta\approx K\log(1/\delta)+O(1)$ but margin ratio
$0.2026/p_\delta$ tiny or $P_\delta\to0$; no sweet spot
[HEURISTIC]. Every variant needs absolute precision
$<0.2026W$ on both sides.

Computation [VERIFIED-TO-BOUND, exact counts; brute force vs
original definition all even $N\le300$ passed]:

| $N$ | odd divs | $S/W$ | $P/W$ | $E/W$ | $t{=}1$ | $P/E$ |
|---:|---|---:|---:|---:|---:|---:|
| $10^6$ | 5 | $-0.2199$ | 0.2489 | 0.0291 | +0.0291 | 8.6 |
| $10^7$ | 5 | $-0.2452$ | 0.3486 | 0.1034 | +0.0961 | 3.4 |
| $10^8$ | 5 | $-0.2508$ | 0.4343 | 0.1836 | +0.1502 | 2.4 |
| 99,549,450 | 3,5,7,11,13,17 | $-0.1763$ | 0.1742 | $-0.0021$ | $-0.0021$ | — |
| 99,999,982 $=2p$ | $p$ large | $-0.2520$ | 0.5595 | 0.3075 | +0.2081 | 1.8 |

At $\sim10^8$, sampled $\inf P/W\approx0.174<\sup E/W\approx
0.314$: uniform fixed-constant separation already fails across
sampled $N$ at fixed scale [VERIFIED-TO-BOUND], before
asymptotic growth. Integral model predicts $P/W$ within
$\sim14\%$ at sampled large $N$ [HEURISTIC fit].

## 3. Attack on $P\ge p_0W$ [OPEN; quotable $p_0=0$]

$P$ is a prime-complement count, $q$ prime, $m=N-q$ in
restricted class $\mathcal F_P$ ($\Omega(m)\ge3$: $r$ plus
composite $s\ge\sqrt N/2>z$). Chen/Wu $D_{1,2}$ counts
$\Omega(m)\le2$: disjoint, contributes exactly $0$ to $P,E$
[PROVED]. Chen switching bounds $\Omega(m)=3$ subpart only,
constant $O(W)$, wrong scale. Linear sieve: (A) detect $q$
prime in $\{N-m:m\in\mathcal F_P\}$, $z_{\rm sieve}=\sqrt N$,
level $N^\theta$, $s=2\theta$, lower $f(2\theta)=0$ for
$\theta\le1$ — even Elliott–Halberstam gives $0$ [PROVED lit.:
Jurkat–Richert/Iwaniec, $f=0$ on $[1,2]$, optimal Type-I].
(B) detect $s$ $y$-rough, $y=B_0/r$, given $r$, $q$ prime AP
mod $r$: BV level $1/2$ uniform residue gives
$s_{\rm param}\approx1$, again $f=0$, $F(1)=2e^\gamma\approx
3.562$ [PROVED lit.]. Threshold $P^-(s)>B_0/r$ sits exactly at
BV boundary. Dispersion levels $>1/2$ (BFI $4/7$, Maynard,
Lichtman, Pascadi) require fixed residue and well-factorable
weights; residue here $a=N$ growing, weights not known
triply well-factorable, lower weights $\lambda^-$ not upper
$\lambda^+$: transfer FAILS as stated [PROVED audit].
Harman asymptotic sieve needs Type-II for
$a_m=1_{\{N-m\text{ prime}\}}$, $\alpha\in[1/3,1/2]$, fixed
$N$ [OPEN; at $o(W)$ precision EQUIVALENT-TO-MIN aggregate].
Formal opening at level $\theta>1-\alpha$ ($f>0$,
$\beta<0.098$ at $\theta=0.598$) requires subtracting
non-$z$-smooth $s$ part with upper losses under failed
hypotheses: unperformed, so $p_0>0$ OPEN, not disproved.
Quoting $p_0>0$ today would be manufactured.

## 4. Attack on $E\le e_0W$ [no finite $e_0$ heuristically]

$E=E_1+E_r$ exactly [PROVED]:
$E_1=\sum_{q,m\ z\text{-smooth sqfree}}M_m(B_0)$,
$E_r=\sum_{q,m=rs}(1_{\{M_s(B_0/r)=1\}}-M_s(B_0/r))$.
$E_r$ supported on $s_T$ composite, not termwise nonnegative
($M_s(T)>1$ occurs, e.g. $s_T=2\cdot3\cdot5\cdot7\cdot11$,
$T=50$, $M=2$) [PROVED example]; numerically $M\le1$ to
$10^8$, $E_r/W=0.0334$ there [VERIFIED-TO-BOUND].
$E_1$ dominates ($0.1502W$ at $10^8$), $M_m(B_0)$
sign-indefinite unbounded (values $-3,\dots,6$ at $10^7$)
[PROVED]; signed vs absolute $0.1502$ vs $0.1653$ at $10^8$,
mild cancellation [VERIFIED-TO-BOUND], but $\sum|M_m|$
needs AP averages of $M_m^+$, not standard sieve input;
$|M_m|\le\tau(m)$ loses log factors, no $\log\log$ coefficient
[DERIVABLE assessment]. Heuristically
$E_1\sim K_1(\log\log N)W$, $E_r\sim K_r(\log\log N)W$,
$K_1+K_r=a$ [HEURISTIC]. Strongest honest upper scale
$E=O(W\log\log N)$ sieve route, no quotable coefficient
[DERIVABLE route, constant OPEN]; formal linear-sieve
$P/W\lesssim4C_2\log\log N\approx2.64\log\log N$ has three
unclosed gaps (boundary $\beta$, remainder not literally BV,
$y$-small regime) and must not be quoted as proved. Explicit
useless bound $P/W\le(0.693+o(1))\log N/\prod$ by
Brun–Titchmarsh per $r$ dropping $s$-restrictions [DERIVABLE].
Prior file's "$\approx0.37W$" ($F(1)\times0.103$) is invalid:
finite-$N$ value times $F(1)$, ignoring growth and weights.

Constant comparison: provable ${\rm LB}(P)-{\rm UB}(E)\le0$;
heuristic margin $0.2026W$ is cancellation between two
$a(\log\log N)W$ masses. Closing needs asymptotics both sides
error $o(W)$: EQUIVALENT-TO-MIN aggregate, stronger separately;
assuming unlabelled CIRCULAR.

## 5. Adversarial audits

- **Parity twist.** Abstract Type-I countermodel
  $\mathscr L'/W=+0.9152$, $G'=0$ [PROVED abstract, prior DYAS]
  does not specify $P',E'$ separately; it blocks any Type-I-only
  proof of gap $P-E\ge\eta W$. $m$-coefficient twist
  $a_m(1\pm\lambda(m))$: $E$ strongly $\lambda$-correlated
  ($E^+$ bounded, $E^-$ carries growth), $\mathcal F_P$
  $\Omega$-even biased [VERIFIED-TO-BOUND/HEURISTIC].
  $q$-prime Selberg twist: $P^{\rm tw}-E^{\rm tw}\sim0.2026W$
  same sign [HEURISTIC] — $P\ge p_0W$ not parity-blocked in
  principle, linear-sieve $f=0$ is method limitation; parity
  blocks constant-factor precision ($F(1)$ loss, $f=0$).
- **Circularity.** $P$ or $E$ asymptotic $o(W)$ error, Harman
  evaluation $\mathcal F_P$ at $o(W)$, dispersion at residue
  $N$ with $\lambda^-$, Chen constants on $\Omega\ge3$ classes:
  CIRCULAR if unlabelled. $P-E\ge\eta W$ EQUIVALENT-TO-MIN
  modulo BIL-TAIL [PROVED implication].
- **Uniformity.** Every even $N\ge N_0$, uniform in
  $\prod_{\ell\mid N}$ (in $W$; $\ell>y$ local factors
  $1+O(1/y)$ [DERIVABLE]) and $B_0/\sqrt N\in(1/2,1]$ ($O(W)$
  separate effect [HEURISTIC]). Averaged results do not transfer.
- **Constants.** No fixed $p_0>e_0$ exists heuristically;
  $p_0(N)-e_0(N)\ge\eta$ at $\log\log$ scale needs matching
  coefficients, relative $o(1/\log\log N)$ precision.
- **Dependency.** BV, linear sieve $f/F$, Brun–Titchmarsh:
  PROVED lit. Dispersion/Harman/FI(B) for this sequence: OPEN.
  Dickman/Mertens heuristic inputs: HEURISTIC application.

## 6. AVG-MAIN [DERIVABLE, not proved; no MIN consequence]

$$\frac2X\sum_{\substack{X\le N\le2X\\N\ {\rm even}}}
\frac{S_{\rm main}(N)}{W(N)}\to-C_2(1-\ln2),$$
error $O(\log\log X/\log X)$ derivable, ineffective threshold
(Siegel–Walfisz); $O(1/\log X)$ attainable refined, order-optimal
(drift $\approx-0.709/\log N$) [DERIVABLE rate].

Architecture: freeze $z,B_0$ on blocks $H=X/(\log X)^K$ smooth
partition, bad blocks $O((\log X)^{2-K})$ via unsigned control
+ Brun–Titchmarsh [PROVED modulo BT]. Singular expansion
$1/W(N)=\log^2N/N\sum_{d\mid N}a(d)$, $a(d)=\mu(d)/\phi(d)$
odd squarefree [PROVED]; swap pairs $(q,m)$, diagonal costs
small [PROVED]. Characters mod $d$: large $d$ Parseval/large
sieve error $O((\log X)^{-9+o(1)})$ using
$\sum\tau(m)^2\ll Y\log^3Y$; small $d$ nonprincipal
Siegel–Walfisz [PROVED modulo SW]. Principal: singular
averaging exact $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2=C_2$
[PROVED]; prime density $H/\log Y$, $\int_{1/2}^1\Phi=1/2$.
Remaining principal lemma [DERIVABLE, one real gap]:
$C_d(\Phi)=-(1-\ln2)(Y/\log Y)\int\Phi+
O(Y\log\log Y/\log^2Y)$ uniform odd $d\le(\log Y)^B$, via
smooth-squarefree density (Dickman, Hildebrand–Tenenbaum),
coprimality local factors, $\mu$-mean-value pole cancellation
($\rho'(3)=-(1-\ln2)/3$; §6 shorthand $-(\log X)^{-1}\int f'$
incorrect for sharp cutoff). Uniformity $b\le B^*$ needs
saddle-point $\Psi_{\rm sq,odd}$ or double-Mellin: standard,
lengthy, not executed. No FI(B)/dispersion/Chowla input —
averaging supplies cancellation fixed $N$ lacks.

Density: mean alone gives no positive proportion
(counterexample mass $M$ prob. $c_0/M$) [PROVED]. With
$|S_{\rm main}/W|\le M_X\ll\log^3X$ crude, proportion
$S_{\rm main}\le-(c_0/2)W$ is $\gg(\log X)^{-3}$ [PROVED
consequence]. $c/\sqrt{\log X}$ proportion needs
$M_X=O(\sqrt{\log X})$ or second moment [OPEN/HEURISTIC as
stated]. Variance $o(1)$ ($1-o(1)$ proportion) needs prime-pair
autocorrelation adaptation [OPEN]. AVG-MAIN permits exceptional
set containing any specified $N$; must not be cited toward
uniform BIL-MAIN/MIN without sup-deviation transfer,
EQUIVALENT-TO-MIN strength.

## 7. Lean status

`DyasResearch/PosTheorem.lean`: `truncatedMobiusSum` definition
+ finite $M_s$ checks ($s_T=1\to1$, prime $\to0$, $15,T=5\to-1$),
`PosBounds` OPEN hypothesis definition, `bilmain_of_pos`,
`min_of_pos_tail_square` conditional implications [PROVED,
standard axioms only]. No analytic bound asserted; POS bounds
explicit hypotheses. Full library build reported in synthesis.

## 8. Deliverables / verdict

- Decomposition: **PROVED exact**, corrections $M=1\not\iff
  s_T=1$, diagonal size, $P^-(1)$ convention.
- Strongest lower $P$: $p_0=0$ quotable; $p_0>0$ OPEN.
- Strongest upper $E$: no finite $e_0$ heuristically;
  $O(W\log\log N)$ route, coefficient OPEN.
- Constant comparison: heuristic $P,E\sim0.4407(\log\log N)W$,
  difference $0.2026W$; provable LB$-$UB $\le0$.
- AVG-MAIN: DERIVABLE modulo standard theorems + one principal
  lemma; density $\gg(\log X)^{-3}$ consequence; no MIN claim.
- New intermediate theorem: none unconditional advancing sign;
  correction that POS fixed constants heuristically false is
  the phase result, plus AVG-MAIN architecture sharpened.
- Open: BIL-MAIN uniform (parity-sensitive input), $P/E$
  asymptotics $o(W)$, Harman Type-II $\mathcal F_P$, principal
  lemma execution, variance form.

**Success criterion not met. Exact obstruction: $P,E$ are
growing cancelling masses; sign is $\log\log$ cancellation,
original parity problem. Stop; no manufactured constant.
MIN, BIL-MAIN, separation, Goldbach unproved.**

Sources: Jurkat–Richert 1965; Iwaniec 1980; Chen 1973; Wu 2004;
Montgomery–Vaughan 1973; Iwaniec 1982; BV 1965; Harman 2007;
Hildebrand–Tenenbaum smooth numbers; Siegel–Walfisz; prior DYAS
ledger files cited above.
