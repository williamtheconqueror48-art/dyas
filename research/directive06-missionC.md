# DYAS Directive 06 — Mission C: average / proportion / density-one / uniform for $S_{\rm main}/W$

**Verdict. The four levels are strictly separated as statements.
AVG-MAIN (mean $\to-c_0$) is DERIVABLE modulo the Directive-05
principal lemma, not proved. Mean + the easy unsigned bound
$|S_{\rm main}/W|=O(\log^2X)$ [DERIVABLE, Brun–Titchmarsh; sharpening
Directive 05's crude $\log^3X$] gives only a vanishing proportion
$\gg(\log X)^{-2}$ of $N$ with $S_{\rm main}\le-(c_0/2)W$ — not a fixed
positive proportion. Fixed positive proportion needs a bounded second
moment; density-one needs variance $o(1)$ about $-c_0$; uniform sign
is BIL-MAIN, EQUIVALENT-TO-MIN modulo BIL-TAIL and Type-I
twist-blocked. The second-moment strengthening (VAR-MAIN) expands
exactly to an averaged prime-pair correlation
$\sum_h R_2^*(h)C_c^*(h)$; termwise Hardy–Littlewood for $R_2(h)$ is
OPEN and stronger than needed, but the averaged form is the classical
almost-all-Goldbach variance template: minor arcs are sign-blind
fluctuation control, major arcs carry the sign through a concrete
lemma MAJ-C for the frozen coefficient $c_*$ (local factor
$\mu(q)/\phi(q)$, profile $g=-(1-\ln2)$). VAR-MAIN is therefore OPEN
as stated in the DYAS ledger, DERIVABLE modulo MAJ-C + block transfer,
and not a new Hardy–Littlewood-strength open problem. MIN, BIL-MAIN,
separation and Goldbach remain unproved.**

Labels: PROVED / DERIVABLE / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND. Inputs:
`directive05-pos.md` §6 (AVG-MAIN architecture, density paragraph),
`fourth-moment.md` (centring, $\mu_2$ insufficiency for uniform,
$\mu_4^+=o(1/M)$ threshold), `bilinear-main-structure.md` §6
(AVG-MAIN candidate, variance-form remark).

Notation: $c_0=C_2(1-\ln2)=0.2025725\ldots$,
$Y_N=S_{\rm main}(N)/W(N)$, $N$ even in $[X,2X]$, $M\sim X/2$ values,
$\mathbb E_X$ = average over those $N$, $z=\lfloor N^{1/3}\rfloor$,
$B_0=2^J\le\sqrt N<2^{J+1}$ as before. Heuristically $Y_N\to-c_0$
[HEURISTIC, prior DYAS].

## 1. The four levels, and strictness

- **(AVG)** $\mathbb E_XY_N\to-c_0$. [DERIVABLE modulo principal
  lemma, Directive 05 §6; not proved. Error
  $O(\log\log X/\log X)$ derivable, ineffective threshold
  (Siegel–Walfisz); drift $\approx-0.709/\log N$ in the mean.]
- **(PROP)** Fixed positive proportion: $\exists\,\eta\in(0,c_0)$,
  $\delta>0$ with $\#\{N:Y_N\le-\eta\}\ge\delta M$ for large $X$.
  [OPEN as stated; §3.]
- **(DENS-1)** Density-one / almost-all: for some (equivalently every)
  fixed $\eta\in(0,c_0)$, $\#\{N:Y_N\le-\eta\}=(1-o(1))M$; exceptional
  set $o(X)$. Stronger form: $Y_N\to-c_0$ in probability / $L^2$.
  [OPEN as stated; §3.]
- **(UNIF)** Uniform sign: $\sup_{N\ge N_0,\ N\ {\rm even}}Y_N\le-\eta$
  (BIL-MAIN). [OPEN, EQUIVALENT-TO-MIN modulo BIL-TAIL, prior DYAS.]
  Stronger still: $\sup_N|Y_N+c_0|\to0$ [OPEN; HEURISTIC only —
  drift $O(1/\log N)$ plus fluctuation $O(\log N/\sqrt N)$ scale].

Implications UNIF $\Rightarrow$ DENS-1 $\Rightarrow$ PROP are
[PROVED, trivial]. No reverse implication holds as statements
[PROVED by models]: AVG alone is compatible with $Y_N>0$ on
$1-\varepsilon$ of $N$ (negative spike $-M$ with probability
$\approx c_0/M$ carries the mean); PROP is compatible with a
$\Theta(X)$ exceptional set; DENS-1 is compatible with an exceptional
set of size e.g. $X/\log X$ containing any specified $N$. Actual
constraints on $Y_N$ (unsigned bound, §2) narrow the AVG$\to$PROP gap
to a vanishing proportion, but do not close it. DENS-1 for
$S_{\rm main}$ alone implies neither MIN nor Goldbach for every $N$:
the exceptional $o(X)$ set could contain every counterexample
[PROVED logic]. With a separate density-one tail bound it would give
density-one quantitative Goldbach, which is classical almost-all
Goldbach territory, not a uniform result.

## 2. Density from mean + unsigned bound: $\gg(\log X)^{-2}$, no more

**Unsigned bound [DERIVABLE, sharpening Directive 05 §6].**
$|S_{\rm main}(N)|\le\sum_{b'\le B_0}A_{b'}$ and
$A_{b'}\le\#\{q\le N/2\ {\rm prime}:q\equiv N\bmod b'\}$.
If $(N,b')>1$ this count is $\le1$ (the common factor must be $q$
itself, diagonal case). If $(N,b')=1$, Brun–Titchmarsh
[PROVED lit.] gives $\ll N/(\phi(b')\log(N/b'))$ with
$\log(N/b')\ge\tfrac12\log N$ for $b'\le B_0\le\sqrt N$.
Summing, $\sum_{b'\le\sqrt N}1/\phi(b')\ll\log N$, so
$|S_{\rm main}(N)|\ll N$ and, since $W(N)\ge N/\log^2N$,

$$|Y_N|\le M_X=O(\log^2X)\qquad\text{[DERIVABLE modulo BT].}$$

This replaces the crude $|c_{\rm main}(m)|\le\tau(m)$ bound
$M_X\ll\log^3X$ of Directive 05 §6. It is essentially sharp for the
ungrouped sum $\sum_{b'}A_{b'}$, whose heuristic size is $\Theta(N)$
[HEURISTIC]: prime density $1/\log N$ cancels
$\sum_{b'}1/\phi(b')\asymp\log N$. The grouped unsigned mass
$\sum_q|c_{\rm main}(N-q)|$ is heuristically only
$\Theta(W\log\log N)$ [HEURISTIC, Directive 05 §§2,4], but an upper
bound $O(W\log\log N)$ is the sieve estimate for $P$ and $|E|$ with
the three unclosed gaps recorded there [OPEN coefficient/route].
Quoting $M_X=O(\log\log X)$ today would be manufactured.

**Proportion consequence [PROVED consequence of AVG + bound].**
Let $p=\Pr(Y_N\le-\eta)$, $0<\eta<c_0$, $Y_N\ge-M_X$. Splitting the
mean at $-\eta$: $\mathbb E_XY_N\ge-\eta-(M_X-\eta)p$. With
$\mathbb E_XY_N\to-c_0$,

$$p\ge\frac{c_0-\eta-o(1)}{M_X-\eta}\gg(\log X)^{-2},
\qquad\text{e.g. }\eta=c_0/2.$$

So AVG + BT gives a vanishing proportion $\gg(\log X)^{-2}$
[DERIVABLE modulo AVG principal lemma]. Audit of prior claims:
the $c/\sqrt{\log X}$ proportion in `bilinear-main-structure.md` §6
required $M_X=O(\sqrt{\log X})$ or a second moment and is **not**
established [correction, already flagged in Directive 05 §6];
$M_X=O(\log\log X)$ would give $p\gg1/\log\log X$, stronger than
$c/\sqrt{\log X}$, but is OPEN as above. Mean alone gives no
positive proportion at all [PROVED model, §1]; the lower-tail cap
$M_X$ is exactly what converts mean into mass, and a growing cap
gives only vanishing mass. An averaged bound
$\mathbb E_X|Y_N|=O(\log\log X)$ [HEURISTIC size] would not by itself
improve this: $L^1$ control permits spikes, and reverse Markov needs
a moment $>1$ or a sup cap [PROVED].

**Moment thresholds [PROVED inequalities].** With
$Z=(-Y_N-\eta)_+$, $\mathbb E_XZ\ge c_0-\eta-o(1)$ under AVG, and
Cauchy gives $p=\Pr(Z>0)\ge(\mathbb E_XZ)^2/\mathbb E_XZ^2$. Hence:

| input | consequence |
|---|---|
| AVG + $M_X=O(\log^2X)$ | $p\gg(\log X)^{-2}$ [DERIVABLE mod AVG] |
| AVG + $\mathbb E_XY_N^2=O(1)$ | PROP, fixed $\delta>0$ |
| $\mathbb E_X(Y_N+c_0)^2=o(1)$ | AVG + DENS-1, exceptional $o(X)$ |
| $\mathbb E_X(Y_N-m(N))^2\ll(\log X)^{-A}$, $\sup_N|m(N)+c_0|=o(1)$ | exceptional proportion $O((\log X)^{-A})$ |
| $\mathbb E_X((Y_N+\eta)_+^2)=o(1/X)$ | no exceptions: UNIF via Chebyshev |

The last line is heuristically false even at truth [HEURISTIC]:
residual variance about any refined main term $m(N)$ is
$\asymp\log^2X\log\log X/X$ (diagonal fluctuation, §4), so second
moment leaves $\gg\log^2X$ allowed exceptions — the $S_{\rm main}$
analogue of the $\mu_2$ insufficiency in `fourth-moment.md` §3.
Uniform via moments needs one-sided fourth moment
$\mathbb E_X((Y_N+\eta)_+^4)=o(1/X)$ about a refined centre
[PROVED threshold arithmetic], whose power saving is OPEN at
quasi-RH scaling in the $\mathscr L$ case [`fourth-moment.md` §§5–6];
no such estimate is established for $S_{\rm main}$ either.
Variance $o(1)$ is sufficient, not necessary, for DENS-1
[PROVED model: sign always negative with heavy negative spikes].

## 3. Second moment: VAR-MAIN

> **(VAR-MAIN)** $\displaystyle
> \mathbb E_X\bigl|Y_N+c_0\bigr|^2=o(1)$ as $X\to\infty$.
> [OPEN as stated; DERIVABLE modulo MAJ-C + transfer, §5.]

VAR-MAIN $\Rightarrow$ AVG (Cauchy) and DENS-1 (Chebyshev:
$\Pr(Y_N>-\eta)\le\mathbb E_X(Y_N+c_0)^2/(c_0-\eta)^2=o(1)$)
[PROVED]. The weaker bounded form
$\mathbb E_X(Y_N-\mathbb E_XY_N)^2=O(1)$ plus AVG $\Rightarrow$ PROP
[PROVED, §2 table]; bounded second moment alone, without AVG, gives
no sign [PROVED model: $Y_N\equiv0$].

**Centring warning [HEURISTIC + PROVED arithmetic].** Centring at
the constant $-c_0$ caps the attainable rate: $Y_N$ has a
divisor-dependent drift $d(N)/\log N$ with $d(N)$ varying by $O(1)$
across $N$ (sampled $Y_N$ at $\sim10^8$ ranges $-0.176$ to $-0.252$
by prime-divisor class [VERIFIED-TO-BOUND, Directive 05 §2]), so
$\mathbb E_X(Y_N+c_0)^2$ is heuristically $\Theta(1/\log^2X)$, and
$\ll(\log X)^{-A}$ for $A>2$ about $-c_0$ is heuristically **false**.
Arbitrary log-power exceptional bounds need the refined centre
$m(N)$ = major-arc main term divided by $W(N)$, absorbing drift and
singular factor, exactly as phase centring is needed in
`fourth-moment.md` §1. Note also that variance about the dyadic mean
of the *unnormalised* $S_{\rm main}(N)/(X/\log^2X)$ does **not**
vanish: the singular factor $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$
varies by $O(1)$ across $N$ [PROVED, multiplicative average]. The
residual must be taken about $-c_0W(N)$, i.e. in ratio form.

## 4. Prime-pair correlation, explicit

Freeze coefficients at scale $X$ ($z_*,B_*$ fixed, smooth profile
$\Psi(m/X)$ for the $m$-range; block transfer to exact $S_{\rm main}$
in §5) and set
$A_*(N)=\sum_m c_*(m)\Psi(m/X)\mathbf 1_{N-m\ {\rm prime}}$.
Then exactly [PROVED identity in the frozen model], summing over
all integers $N$,

$$\sum_N A_*(N)^2=\sum_h R_2^*(h)\,C_c^*(h),$$

$$R_2^*(h)=\#\{q\le2X\ {\rm prime}:q+h\ {\rm prime}\},\qquad
C_c^*(h)=\sum_m c_*(m)\Psi(m/X)c_*(m-h)\Psi((m-h)/X),$$

by writing $m=N-q_1$, $h=q_2-q_1$. Diagonal $h=0$:
$R_2^*(0)=\pi(2X)$, $C_c^*(0)=\sum_mc_*(m)^2\Psi^2\ll X\log^3X$
crude via $|c_*|\le\tau$ [PROVED standard], contribution
$\ll X^2\log^2X$, negligible against the main scale $X^3/\log^4X$
by $\log^6X/X$ [PROVED arithmetic]; heuristically
$C_c^*(0)\approx0.62\,X/\log X$ at $10^7$ [VERIFIED-TO-BOUND,
prior DYAS]. Odd $h$: one of $q,q+h$ is $2$, contribution
$\ll X^2\log^2X$ by Cauchy against the crude Parseval bound
$\sum_NA_*(N)^2\ll X^3\log X$ [DERIVABLE]. Even $h\ne0$ carries the
main term: heuristically
$R_2^*(h)\sim\mathfrak S_2(h)X/\log^2X$ and
$C_c^*(h)\sim g^2\mathfrak S_2(h)X/\log^2X$ with
$\mathfrak S_2(h)=2C_2\prod_{\ell\mid h,\ \ell\ {\rm odd}}
(\ell-1)/(\ell-2)$, $g=-(1-\ln2)$ [HEURISTIC, §5 local factors],
and $\sum_h\mathfrak S_2(h)^2$ over even $h$ has finite mean
[PROVED, multiplicative], giving total $\Theta(X^3/\log^4X)$.

VAR-MAIN is equivalent, in the frozen model and modulo the
cross/main terms $\sum_NA_*(N)W(N)$, $\sum_NW(N)^2$ (each
$\Theta(X^3/\log^4X)$, cancelling against the prime-pair sum to
$o(X^3/\log^4X)$), to the **averaged** prime-pair correlation
asymptotic [PROVED identification]:

$$\sum_{h\ {\rm even}\ne0}R_2^*(h)C_c^*(h)
=\text{(main term)}+o\!\left(X^3/\log^4X\right).$$

Two readings must not be conflated:

- **Termwise** $R_2^*(h)\sim\mathfrak S_2(h)X/\log^2X$ for each even
  $h$ is Hardy–Littlewood prime pairs [OPEN]; termwise
  $C_c^*(h)$ asymptotics are shifted-convolution/Chowla-type for
  $c_*$ [OPEN pointwise in $h$]. Assuming either to prove VAR-MAIN
  assumes a stronger open statement [CIRCULAR as a proof strategy].
- **Averaged** over $h$ against $C_c^*(h)$ (equivalently, Fourier
  dual in $\alpha$), this is Bombieri–Davenport/Montgomery–Hooley
  territory and the classical almost-all-Goldbach variance template
  [PROVED lit. template]: major arcs evaluate, minor arcs bound.
  Assuming the averaged form unlabelled is assuming VAR-MAIN itself
  [CIRCULAR]; proving it via §5 is the route.

## 5. Circle-method route and the precise missing lemma MAJ-C

Parseval: $\sum_N|A_*(N)-\mathcal M_*(N)|^2
=\int_0^1|C_*(\alpha)P_*(\alpha)-\widehat{\mathcal M_*}(\alpha)|^2d\alpha$
with $C_*(\alpha)=\sum_mc_*(m)\Psi(m/X)e(\alpha m)$,
$P_*(\alpha)=\sum_{q\le2X\ {\rm prime}}e(\alpha q)$, and
$\mathcal M_*$ the major-arc main term. Restricting the residual sum
to even $N\in[X,2X]$ only decreases it [PROVED].

**Minor arcs [DERIVABLE, standard].**
$\int_{\rm minor}|C_*P_*|^2\le\sup_{\rm minor}|P_*|^2\sum_m|c_*\Psi|^2$.
Vinogradov–Vaughan [PROVED lit.] gives
$\sup_{\rm minor}|P_*|\ll X/(\log X)^B$ for major-arc cutoff
$q\le(\log X)^{B'}$, $B$ arbitrary at cost of $B'$; with
$\sum_mc_*^2\ll X\log^3X$ the minor contribution is
$\ll X^3/(\log X)^{2B-3}$, i.e. normalised residual
$\ll(\log X)^{7-2B}$: arbitrary log saving. This step is sign-blind;
it bounds fluctuations around whatever main term major arcs produce.

**Major arcs: MAJ-C [the unexecuted lemma].** Needed, uniformly for
$q\le(\log X)^{B'}$, $(a,q)=1$, $|\beta|\le(\log X)^{B'}/(qX)$, and
block profiles $\Psi$ with polylog derivative bounds:

$$C_*\!\left(\tfrac aq+\beta\right)
=\frac{\mu(q)}{\phi(q)}\,I_C(\beta)+\text{error},\qquad
I_C(\beta)=\frac{g}{\log X}\int\Psi(t/X)e(\beta t)\,dt,\
g=-(1-\ln2),$$

with error small in $L^2$ over $a\bmod q$ at relative scale
$o(1)$ for VAR-MAIN, $O(1)$ for PROP, $(\log X)^{-A/2}$ for refined
exceptional bounds [scaling DERIVABLE from §2 table]. Content:
$c_*$ behaves prime-like in APs to polylog modulus. Local factor:
for prime $\ell\le(\log X)^{B'}$, mean density of $c_*(m)$ over
$m\equiv0\bmod\ell$ is $o(g/\log X)$ (truncation cancellation:
local factor $1+\ell^{-s}-\ell^{-s-w}$ vanishes at $w=0$ in the
$b'$-cutoff Mellin integral), while unit classes share the total
mean equally, density $\frac{\ell}{\ell-1}\cdot\frac{g}{\log X}$
each; Fourier coefficient at $a/\ell$ is then
$-\frac1{\ell-1}I_C=\frac{\mu(\ell)}{\phi(\ell)}I_C$
[DERIVABLE heuristic derivation; execution OPEN]. Sanity check at
$X=10^7$, $z_*=215$, $B_*=2048$, $m\in[X/2,X]$: $(\log X)\times$
mean of $c_*(m)$ over unit classes mod $\ell$ is
$-0.619,-0.459,-0.377,-0.355,-0.331$ for $\ell=2,3,5,7,11$,
against $g\ell/(\ell-1)=-0.614,-0.460,-0.384,-0.358,-0.338$;
over $m\equiv0\bmod\ell$ it is $-0.018,-0.037,-0.085,-0.097,-0.192$,
small and growing with $\ell$ as the $O(\log\ell/\log X)$ correction
predicts [VERIFIED-TO-BOUND, single scale, exact enumeration].
Nonprincipal character sums $\sum_mc_*(m)\chi(m)\Psi(m/X)$ must be
$o(X/\log X)$ uniformly for $\chi\bmod q$, $q\le(\log X)^{B'}$:
Dirichlet-series local factors plus Siegel–Walfisz zero-free input,
same family as the AVG principal lemma (which is the principal
character, $\beta=0$ case) but uniform in $\chi$ and $\beta$
[DERIVABLE route, lengthy, ineffective threshold; not executed].

Given MAJ-C, $P_*(a/q+\beta)=\frac{\mu(q)}{\phi(q)}I_P(\beta)+$
Siegel–Walfisz error [PROVED lit.], the product main term has
singular series $\sum_q\mu(q)^2\phi(q)^{-2}c_q(N)
=2C_2\prod_{\ell\mid N,\ \ell\ {\rm odd}}(\ell-1)/(\ell-2)$ for even
$N$ (zero for odd $N$) [PROVED arithmetic], $\beta$-integral profile
(block $\Psi\approx\mathbf1_{[1/2,1]}$)
$\int_{1/2}^1g\,du=g/2=-(1-\ln2)/2$ [HEURISTIC profile, constant
fixed by AVG principal lemma], hence
$\mathcal M_*(N)=-c_0W(N)+O(W(N)/\log X)$ in $L^2$ over even dyadic
$N$, singular-series tail $q>(\log X)^{B'}$ controlled by divisor
expansion $g(d)\ll\tau(d)\log\log d/d$ [DERIVABLE scaling].
**Transfer** frozen $A_*$ to exact $S_{\rm main}$: blocks of length
$H=X/(\log X)^K$ freezing $B_0$ exactly (bad block at the dyadic
jump: proportion $(\log X)^{-K}$, cost $\ll(\log X)^{4-K}$ against
sup $|Y_N|^2=O(\log^4X)$), freezing $z$ and the $m\ge N/2$ cutoff
with transition strips of width $H$ (mean absolute ratio error
$\ll(\log X)^{2-K}$ by divisor-sum swapping, $L^2$ via sup bound
$O(\log^2X)$: total $\ll(\log X)^{4-K}$) [DERIVABLE sketch, same
architecture as Directive 05 §6; choose $K$ large]. Conclusion:
VAR-MAIN, hence DENS-1, and a fortiori PROP, are DERIVABLE modulo
MAJ-C + transfer execution. None is proved here.

## 6. Parity-twist audit, per level

Abstract Type-I countermodel $\mathscr L'/W=+0.9152$, $G'=0$
[PROVED abstract, prior DYAS]; tail density $\approx0$ in both
models [HEURISTIC], so $S_{\rm main}'/W\approx+0.9152$ in the
countermodel, but the $P'/E'$ split is unspecified
[Directive 05 §5] and must not be quoted as proved.

- **AVG / PROP / DENS-1:** not twist-blocked as statements. A per-$N$
  Type-I twist chosen independently for each $N$ would flip every
  level, but it violates the global inputs the averaged proof uses:
  prime distribution in APs (Siegel–Walfisz), large-sieve character
  control, and the actual AP means of $c_*$ (MAJ-C local factor
  $\mu(q)/\phi(q)$, profile $g<0$). The literal coherent twist
  $c_*(m)(1+\lambda(m))$ changes those AP means and the major-arc
  main term [HEURISTIC size $+0.9152W$]; a proof that computes the
  local factor visibly breaks on the twist, as required. A proof
  that merely *assumes* a negative major-arc main term without
  computing $\gamma_\ell=-1/(\ell-1)$ and $g=-(1-\ln2)$ would be
  CIRCULAR.
- **VAR-MAIN:** parity-sensitive statement (twist residual about
  $-c_0$ would be $(0.9152+c_0)^2\approx1.25$, not $o(1)$ [PROVED
  arithmetic on HEURISTIC twist value]); sign enters only through
  major arcs, minor-arc bound is sign-blind fluctuation control.
  This is exactly how averaged parity-breaking works here, cf.
  averaged Chowla / circle method in `fourth-moment.md` verdict.
- **UNIF:** twist-blocked for Type-I inputs at any level
  $\theta\le1$ [PROVED abstract]. Moment route to UNIF is not
  statement-blocked but needs fourth-moment power saving
  $o(1/X)$, OPEN and quasi-RH-scaled [`fourth-moment.md` §§5–6];
  second moment cannot reach it even at truth (§2).

## 7. Is there a new open problem?

No new Hardy–Littlewood-strength problem. The precise intermediate
statements are VAR-MAIN (§3) and its major-arc core MAJ-C (§5):
uniform AP/character control of the truncated Möbius–smooth
coefficient $c_*$ to polylog modulus, with $\beta$-twist and block
profiles. VAR-MAIN is OPEN as stated in the DYAS ledger (prior files
record the variance form as OPEN, `bilinear-main-structure.md` §6;
Directive 05 §6), but it is an adaptation of classical almost-all
Goldbach variance, not a literature-open prime-pair problem: the
averaged correlation of §4 is provable by the §5 template modulo
MAJ-C, and MAJ-C is of AVG-principal-lemma type (smooth-squarefree
density, Möbius pole cancellation, Siegel–Walfisz), strengthened to
all characters mod $q\le(\log X)^{B'}$. If MAJ-C execution stalls,
the named obstruction is that uniformity — not prime pairs, not
parity. Refined exceptional bound $O((\log X)^{-A})$ additionally
needs refined centring $m(N)$ (§3) and MAJ-C at relative error
$(\log X)^{-A/2}$ [OPEN/DERIVABLE modulo stronger MAJ-C].

## 8. Classification

| statement | status |
|---|---|
| AVG-MAIN mean $\to-c_0$ | DERIVABLE mod principal lemma; not proved |
| $|Y_N|=O(\log^2X)$ unsigned | DERIVABLE (Brun–Titchmarsh) |
| proportion $Y_N\le-c_0/2$ is $\gg(\log X)^{-2}$ | PROVED consequence of AVG + unsigned |
| grouped unsigned $O(\log\log X)$; proportion $\gg1/\log\log X$ | OPEN (sieve gaps, Directive 05 §4) |
| PROP fixed positive proportion | OPEN as stated; DERIVABLE mod VAR-$O(1)$/MAJ-C |
| VAR-MAIN $\mathbb E_X(Y_N+c_0)^2=o(1)$; DENS-1 | OPEN as stated; DERIVABLE mod MAJ-C + transfer |
| exceptional $O((\log X)^{-A})$, refined centre | OPEN; DERIVABLE mod stronger MAJ-C |
| termwise $R_2(h)$ HL; termwise $C_c(h)$ | OPEN; stronger than needed, assuming = CIRCULAR strategy |
| averaged prime-pair correlation $=$ VAR-MAIN | PROVED identification (frozen model) |
| UNIF sign (BIL-MAIN) | OPEN, EQUIVALENT-TO-MIN mod tail, Type-I twist-blocked |
| UNIF via second moment | impossible at heuristic truth [HEURISTIC variance scale] |
| MAJ-C local factor $\mu(q)/\phi(q)$, $g=-(1-\ln2)$ | DERIVABLE derivation; VERIFIED-TO-BOUND at $10^7$; execution OPEN |

**Stop point.** Strongest density statement currently quotable
(modulo AVG execution): proportion $\gg(\log X)^{-2}$ below
$-(c_0/2)W$. Density-one is one named lemma (MAJ-C) away by a
classical template; uniform sign remains the parity problem itself.
No manufactured constant, no density-one claim asserted as proved.
MIN, BIL-MAIN, separation, Goldbach unproved.

Sources: Directive 05 §6; `fourth-moment.md`;
`bilinear-main-structure.md` §6; Brun–Titchmarsh
(Montgomery–Vaughan form); Siegel–Walfisz; Vinogradov–Vaughan minor
arcs; Montgomery–Vaughan / Perelli–Pintz almost-all Goldbach
variance template [PROVED lit.].
