# DYAS Directive 10 — Workstream C: accumulation in AVG-MAIN

Date: 14 December 2026. Sources: `directive05-pos.md` §6,
`directive06-missionA.md`, `directive07-us2.md`,
`directive08-bivariate-B.md`, `bilinear-main-structure.md` §6.
Labels: PROVED / PROVED sketch / DERIVABLE / CONDITIONAL (modulo a
named unexecuted lemma) / HEURISTIC / OPEN / FALSE. Prior files'
DERIVABLE is retained only as CONDITIONAL where the named lemma is
unexecuted. No MIN, BIL-MAIN, separation or Goldbach claim is made.

## Verdict

**Accumulation is not the obstruction, provided the remainder is in
relative US2$'$ form and the $D_1,D_2$ terms are kept structured.**
A hypothetical pointwise absolute remainder
$O_B(\log\log Y/\log^3Y)$ in the bracket of $I(b';d)$ would accumulate
over $b'$ to exactly the principal-lemma target
$O_B(Y\log\log Y/\log^2Y)$ [PROVED arithmetic, §3] — but that pointwise
hypothesis is **FALSE** (primorial $b'$, Directive 07 §4). The correct
relative remainder $O(D_0(1+S_1(Q))^3/\log^3Y)$ accumulates, via the
$f$-moment $\sum f(b')(1+S_1)^3\ll\log Y$, to
$O(Y(\log\log\log Y)^3/\log^2Y)$, stronger than target by a factor
$\asymp\log\log Y/(\log\log\log Y)^3$ [CONDITIONAL on US2$'$].
What does **not** cancel: a multiplicative error in $D_0$'s local
factors, in $c_EA_1$, in $F'(0)=1-\ln2$ (i.e. $\rho'(3)$), or in
$m_0=\int\Phi$ — each scales the main term proportionally [PROVED
arithmetic, §4]. What **does** cancel, via the Möbius pole, is any
$\alpha$-constant structured perturbation of $D_0$ and every structured
error in $D_1,D_2$ at main order [PROVED sketch, §2]. Unstructured
pointwise errors in $D_j$ do not cancel at all and lose a factor
$\asymp\log Y$ against the structured treatment [PROVED, §4].
Principal lemma: CONDITIONAL on US2$'$. AVG-MAIN: CONDITIONAL on
US2$'$ + Siegel–Walfisz + block transfer. DENS-1: OPEN, CONDITIONAL on
the strictly stronger MAJ-C$^*$; accumulation success here implies
nothing toward it [§6].

## 1. Exact objects and substitution [RECONSTRUCTION, forced]

The sources do not define $C_d,\Phi,Y,B$ (Directive 06 §1, PROVED
audit); the following is the Directive 06 §2 / Directive 07 §1
reconstruction, with the odd restriction forced by the factor check.
$L=\log Y$, $X\le Y\le2X$ a block scale, $z=Y^{1/3}$,
$B_0=c_B\sqrt Y$, $c_B\in(1/2,1]$, frozen on the block; $d$ odd,
$d\le L^B$, $B$ fixed ($B\ge14$ in the AVG-MAIN application);
$\Phi$ smooth, supported in $[1/2,1]$, vanishing to sufficient order at
the endpoints, $m_0=\int\Phi$ ($m_0=1/2$ in the application),
$m_k=\int\Phi(t)(\log t)^k\,dt$. The principal lemma is

$$
C_d(\Phi)=\sum_{\substack{b'\le B_0\\(b',2d)=1}}\mu(b')\,I(b';d),
\qquad
I(b';d)=\sum_{\substack{n\ z\text{-smooth sqfree}\\(n,\,2db')=1}}
\Phi\!\left(\frac{b'n}{Y}\right),
$$

target, uniformly in odd $d\le L^B$:

$$
C_d(\Phi)=-(1-\ln2)\,\frac{Y}{L}\,m_0
+O_{\Phi,B}\!\left(\frac{Y\log\log Y}{L^2}\right). \tag{$\ast$}
$$

Fix $b'$. Put $x=Y/b'$, $\alpha=\alpha_b=\log b'/L\in[0,\tfrac12+O(1/L)]$,
$u=\log x/\log z=3(1-\alpha)+o(1)\in[3/2,3]$,
$E=\{\ell:\ell\mid2d\}$, $Q=E\cup\{\ell:\ell\mid b'\}$,
$S_1(Q)=\sum_{\ell\in Q,\ell\le z}\frac{\log\ell}{\ell+1}$,
$c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\frac{\ell}{\ell+1}$,
$F(\alpha)=\rho(3-3\alpha)$. The US2$'$ expansion (Directive 07 §§3–4)
in bracket form is

$$
I(b';d)=x\,m_0\Bigl[D_0+\frac{D_1}{L}+\frac{D_2^{\rm sm}}{L^2}+R\Bigr],
$$

$$
D_0=c_E\,F(\alpha)\!\!\prod_{\substack{\ell\mid b'\\\ell\le z}}
\frac{\ell}{\ell+1},\qquad
D_1=-c_E\!\!\prod_{\substack{\ell\mid b'\\\ell\le z}}
\frac{\ell}{\ell+1}\,F'(\alpha)
\Bigl[S_1(Q)+c_{\rm sq}+\gamma+\frac{m_1}{m_0}\Bigr],
$$

$$
D_2^{\rm sm}=c_E\!\!\prod_{\substack{\ell\mid b'\\\ell\le z}}
\frac{\ell}{\ell+1}\,F''_{\rm sm}(\alpha,L)
\Bigl[\frac{\mu_2}2+h_1\mu_1+h_2\Bigr],
$$

where $c_{\rm sq}=\sum_\ell\frac{2\log\ell}{\ell^2-1}$,
$\mu_1=1+m_1/m_0$, $\mu_2=m_2/m_0+2m_1/m_0$,
$h_1=\gamma-1+c_{\rm sq}+S_1(Q)$,
$h_2=(1-\gamma-\gamma_1)+(\gamma-1)(c_{\rm sq}+S_1(Q))
+\tfrac12[(c_{\rm sq}+S_1(Q))^2+c_{\rm sq}'-S_2(Q)]$,
$F''_{\rm sm}$ is the $\Phi$-smoothed $F''$ across the $u=2$
($\alpha=1/3$) Dickman kink, and the $D_1,D_2$ rewritings use
$3\rho'(u)=-F'(\alpha)$, $9\rho''(u)=F''(\alpha)$ [PROVED arithmetic
from Directive 07 §3]. Note $D_1/D_0=O(\log\log Y)$,
$D_2/D_0=O((\log\log Y)^2)$ worst case (primorial $b'$:
$S_1\sim\log\log Y$, $S_2\sim(\log\log Y)^2/2$ [PROVED, Mertens]).

**Substitution.** Since $x=Y/b'$, with
$a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\frac{\ell}{\ell+1}$ for
$(b',2d)=1$ and $a(b')=0$ otherwise ($\mu$ forces $b'$ squarefree;
primes $\ell>z$ dividing $b'$ — at most one, since $b'\le\sqrt Y<z^2$ —
contribute no local factor),

$$
\boxed{\;
C_d(\Phi)=Y m_0 c_E\sum_{b'\le B_0}\frac{a(b')}{b'}
\Bigl[F(\alpha)-\frac{F'(\alpha)\,[S_1(Q)+c_{\rm sq}+\gamma+m_1/m_0]}{L}
+\frac{F''_{\rm sm}(\alpha,L)\,[\mu_2/2+h_1\mu_1+h_2]}{L^2}\Bigr]
+Y m_0\!\!\sum_{b'\le B_0}\frac{\mu(b')R(b')}{b'}\;}
$$

[PROVED regrouping]. Every accumulation question is now: how does a
term of the form $Y L^{-j}\sum a(b')b'^{-1}P(b')G(\alpha_b)$, or an
unstructured remainder $Y\sum\mu(b')R(b')/b'$, size up against the main
term $\Theta(Y/L)$ and the target error $O(Y\log\log Y/L^2)$?
Note $o(Y/L^2)$ is **not** the requirement and is generically false:
the structured $D_1$ and $D_0$-Taylor terms contribute a genuine
$\Theta(Y/L^2)$ second term unless its coefficient happens to vanish
[PROVED sketch, §2]; $(\ast)$ with $O(Y\log\log Y/L^2)$, and a fortiori
$o(Y/L)$, is what AVG-MAIN consumes (§6).

## 2. The Möbius pole gain: structured terms [PROVED sketch]

$A(w)=\sum a(b')b'^{-w}=\zeta(w)^{-1}H_z(w)$ with
$H_z,H_z'=O(\log\log\log Y)$ in the zero-free region, $A(1)=0$,
$A_1:=A'(1)=\frac{\pi^2}6\prod_{\ell\mid2d}\frac{\ell+1}{\ell}
(1+O(1/(z\log z)))$, and

$$
\boxed{c_EA_1=1}\qquad\text{[PROVED arithmetic].}
$$

Coefficient-class lemma (Directive 06 §4, Directive 07 §5): for $P$ a
polynomial in additive sums $\sum_{\ell\mid b'}O((\log\ell)^k/\ell^k)$
and $G$ of bounded variation / $C^{0,1}$ in $\alpha$,

$$
\sum_{b'\le B_0}\frac{a(b')}{b'}P(b')G(\alpha_b)
=-\frac{H_P(1)\,G'(0^+)}{L}
+O\!\left(\frac{(\log\log\log Y)^{A_P}}{L^2}\right),
\qquad H_P(1)=A_1\cdot O(1),
$$

marking derivatives being summable; a jump of $G$ at $\alpha=1/3$
contributes $O(e^{-c\sqrt L})$. Mechanism: $S_0(x)=\sum_{b'\le x}a(b')/b'$
and $S_1(x)+A_1$ are $O((\log\log\log Y)e^{-c\sqrt{\log x}})$ (Perron +
de la Vallée Poussin), so the $\alpha$-constant part of $G$ is killed
by the zero of $1/\zeta$ at $w=1$ and only $G'(0)$ survives, at cost
$1/L$. In particular the sharp cutoff $b'\le B_0=c_B\sqrt Y$ contributes
**no** boundary term at order $1/L$: $F(1/2)S_0(B_0)=O(e^{-c\sqrt L})$,
and the shorthand $-(\log X)^{-1}\int f'$ in
`bilinear-main-structure.md` §6 is wrong; the correct coefficient is
$-f'(0)/L$ [PROVED, Directive 06 §4; test $f\equiv1$: $o(1/L)$, not
$1/L$].

Applied to §1: $F(0)=\rho(3)$, $F'(0)=-3\rho'(3)=1-\ln2$ since
$\rho(2)=1-\ln2$ and $3\rho'(3)=-\rho(2)$ [PROVED]. Hence

| term | contribution to $C_d(\Phi)$ | label |
|---|---|---|
| $D_0$ | $Ym_0c_E\bigl[-A_1(1-\ln2)/L+O(\log\log\log Y/L^2)\bigr]=-(1-\ln2)m_0Y/L+O(Y\log\log\log Y/L^2)$ | PROVED sketch |
| $D_1/L$ | $O(Y\log\log\log Y/L^2)$: prefactor $1/L$ $\times$ pole gain $1/L$ | PROVED sketch |
| $D_2^{\rm sm}/L^2$ | $O(Y(\log\log\log Y)^2/L^3)$ | PROVED sketch |

The main term is therefore a **derivative** phenomenon: it is
$F'(0)$, not $F(0)$, that enters, and $c_EA_1=1$ is the exact
cancellation of squarefree factor $6/\pi^2$, $E$-exclusion
$\prod\ell/(\ell+1)$, and $b'$-exclusion $\prod\ell/(\ell+1)$ against
the $\mu$-series. Neither factor alone is $1$; their product is.

## 3. Remainder accumulation

Write $\Delta C_d=Y m_0\sum_{b'\le B_0}\mu(b')R(b')/b'$. Absolute
summation discards $\mu$; that is legitimate for a remainder bound and
is what both cases below do. Harmonic input [PROVED]:
$\sum_{b'\le B_0}1/b'=\log B_0+\gamma+o(1)=L/2+O(1)$, and with
$(b',2d)=1$ imposed it is $\Theta(L)$ already at $d=1$
($\sim L/4$, odd $b'$ only) and $\le L/2+O(1)$ uniformly in $d$.

**Case A: pointwise absolute remainder.** If
$|R(b')|\le K_B\,\log\log Y/L^3$ for all $b'\le B_0$, $(b',2d)=1$, then

$$
|\Delta C_d|\le Y m_0 K_B\frac{\log\log Y}{L^3}
\Bigl(\frac L2+O(1)\Bigr)=O_B\!\left(\frac{Y\log\log Y}{L^2}\right),
$$

exactly the target error in $(\ast)$, ratio $O(\log\log Y/L)=o(1)$ to
the main term [PROVED arithmetic]. There is no margin: the harmonic
sum costs precisely one power of $L$, so bracket remainder
$O(\log\log Y/L^3)$ $\leftrightarrow$ accumulated
$O(Y\log\log Y/L^2)$, and in general bracket
$O((\log\log Y)^A/L^3)$ accumulates to $O(Y(\log\log Y)^A/L^2)$.
But the hypothesis is **FALSE**: for primorial
$b'=\prod_{2<\ell\le w}\ell$, $w\sim L/2$, the true remainder is
$R\asymp(\log\log Y)^2/L^3$ (cubic exclusion term
$g_3\sim-(\log\log Y)^3/36$ times $D_0\asymp1/\log\log Y$), and the
unsmoothed $D_2$ has a second obstruction in the window
$|u-2|\lesssim1/L$ [FALSE, Directive 07 §4, PROVED modulo the structured
expansion]. Case A is therefore a sufficiency computation for a
hypothesis nobody may invoke. If one nevertheless used only the true
worst-case pointwise scale $|R|=O((\log\log Y)^2/L^3)$ for every $b'$,
accumulation gives $O(Y(\log\log Y)^2/L^2)$: still $o(Y/L)$, hence
enough for the AVG-MAIN limit, but short of $(\ast)$ and of the
$O(\log\log X/\log X)$ AVG rate by exactly a factor $\log\log Y$
[PROVED arithmetic]. The primorial $b'$ are rare and have small $D_0$;
absolute summation at worst-case pointwise scale wastes both facts.
That waste is what Case B recovers.

**Case B: relative US2$'$ remainder.** US2$'$ (Directive 07 §4,
DERIVABLE by $\Lambda_Q$ adaptation, **not executed**) states

$$
|R(b')|\ll_\Phi D_0\,\frac{(1+S_1(Q))^3}{L^3},
\qquad u\in[3/2,3],\ (b',2d)=1,\ b'\le B_0,\ d\le L^B.
$$

Then with $f(b')=b'^{-1}\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$
($b'$ squarefree, $(b',2d)=1$), $D_0\le c_E\rho(3/2)\prod\ell/(\ell+1)$,
$S_1(Q)=S_1(b')+S_1(E)$, $S_1(E)=O_B(\log\log\log Y)$ for $d\le L^B$
[PROVED: worst case $d$ primorial, primes $\le\asymp B\log L$],

$$
|\Delta C_d|\ll_\Phi \frac{Y}{L^3}\,(1+S_1(E))^3
\sum_{b'\le B_0} f(b')\bigl(1+S_1(b')\bigr)^3
\ll_B \frac{Y(\log\log\log Y)^3}{L^2},
$$

using the moment bound $\sum_{b'\le B_0}f(b')(1+S_1(b'))^3\ll L$
[DERIVABLE: marking $e^{tS_1(b')}$ gives a multiplicative function with
Dirichlet series $\zeta(1+s)H_t(s)$, $H_t(1)=O_t(1)$ uniformly in
$d,z$ — excluded primes contribute a factor $(1-1/\ell)\le1$ — so the
sum is $H_t(1)\log B_0+O_t(1)$ by standard mean-value/Selberg–Delange,
and three $t$-derivatives at $t=0$ give the moment; typical $S_1(b')$
under the $f$-measure is $O(1)$ since $\ell\mid b'$ with weight
$\asymp1/\ell$ and $\sum(\log\ell)/\ell^2$ converges]. Conclusion:
US2$'$ remainder accumulates to $o(Y\log\log Y/L^2)$, i.e. $(\ast)$
holds with error $O_{\Phi,B}(Y(\log\log\log Y)^3/L^2)$, **stronger**
than stated, conditional on US2$'$ [CONDITIONAL]. The gain over Case A
at true pointwise scale is the factor
$\log\log Y/(\log\log\log Y)^3$ in the final error, bought entirely by
keeping $D_0$ (small exactly where $S_1$ is large) inside the sum
instead of bounding it by $O(1)$.

**Precise losses under weaker remainders** [PROVED arithmetic from the
two displays above]:

| remainder hypothesis | accumulated $|\Delta C_d|$ | vs main $\Theta(Y/L)$ |
|---|---|---|
| HT relative $O(1/L)$, unstructured ($R=O(D_0/L)$) | $O(Y)$ | loss $\asymp L$; useless |
| after $D_0$ only, $R=O(D_0(1+S_1)/L)$ unstructured | $O(Y)$ | loss $\asymp L$; $D_1$ structure essential |
| after $D_0+D_1$, $R=O(D_0(1+S_1)^3/L^2)$ | $O(Y(\log\log\log Y)^3/L)$ | exceeds main by $(\log\log\log Y)^3$; no limit |
| US2$'$ $R=O(D_0(1+S_1)^3/L^3)$ | $O(Y(\log\log\log Y)^3/L^2)$ | sufficient with margin |
| pointwise $R=O(\log\log Y/L^3)$ absolute | $O(Y\log\log Y/L^2)$ | sufficient, but hypothesis FALSE |
| pointwise $R=O((\log\log Y)^2/L^3)$ absolute | $O(Y(\log\log Y)^2/L^2)$ | limit yes; stated rate short by $\log\log Y$ |

Each missing power of $L$ in the bracket remainder costs exactly one
power of $L$ after accumulation; there is no slack to absorb it,
because the harmonic/$f$ sum is $\Theta(L)$, not $o(L)$.

## 4. Coefficient, local-factor and $\Phi$ errors: what cancels

Suppose $D_j$ is replaced by $D_j+E_j$. Two regimes, with opposite
conclusions.

**Structured errors** $E_j=c_E\prod_{\ell\mid b'}\frac{\ell}{\ell+1}
P_j(b')G_j(\alpha_b)$, $P_j$ additive-polynomial, $G_j$ BV/$C^{0,1}$:
by §2 the contribution is
$Ym_0L^{-j}c_E\bigl[-H_{P_j}(1)G_j'(0)/L+O((\log\log\log Y)^{A}/L^2)\bigr]$
[PROVED sketch]. Hence:

- $j=1,2$: any structured error, including a wrong coefficient of
  $S_1$ in $D_1$, wrong $c_{\rm sq}$, $\gamma$, $m_1/m_0$, $h_1,h_2$,
  $\mu_1,\mu_2$, or a wrong $\rho'(u)/\rho(u)$ profile inside $D_1$,
  costs only $O(Y/L^2)$ resp. $O(Y/L^3)$. It cannot touch the main
  term. The pole gain absorbs it.
- $j=0$, $G_0$ constant: cancels to $O(Y/L^2)$ (indeed
  $O(Ye^{-c\sqrt L})$ at leading order). An $\alpha$-independent
  additive perturbation of the bracket is invisible at main order —
  this is the pole cancellation, and it is the only free lunch.
- $j=0$, $G_0'(0)\ne0$: main-order, contribution
  $-Ym_0c_EH_{P_0}(1)G_0'(0)/L$. In particular a multiplicative error
  $D_0\to(1+\varepsilon)D_0$ scales the main term by $1+\varepsilon$;
  an error $\delta$ in $F'(0)=1-\ln2$ (equivalently in $\rho'(3)$ or
  $\rho(2)$) scales it by $1+\delta/(1-\ln2)$; approximating $F$ by the
  constant $F(0)$ gives main term $0$, wholly wrong despite $F$ varying
  only by $O(1)$ over $\alpha\in[0,1/2]$. **$\rho'(3)$ does not
  cancel; it is the main term.** Only $\rho(3)=F(0)$ cancels.

**Local-factor errors** are $j=0$ structured errors and propagate
multiplicatively through $c_EA_1$ [PROVED arithmetic]:

- Omitting $\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$ from $D_0$
  (i.e. $a(b')=\mu(b')$): $A_1$ becomes $\prod_{\ell\mid2d}\ell/(\ell-1)$,
  main coefficient $c_EA_1=\frac6{\pi^2}\prod_{\ell\mid2d}
  \frac{\ell^2}{(\ell+1)(\ell-1)}$, equal to $8/\pi^2\approx0.811$ at
  $d=1$ instead of $1$. No cancellation; $19\%$ error in the constant.
- Omitting $c_E$'s squarefree $6/\pi^2$ or $E$-exclusion
  $\prod_{\ell\mid2d}\ell/(\ell+1)$: scales main term by the reciprocal
  factor. Using $c_E$ at $d=1$ with the true $a(b';d)$ multiplies the
  main term by $\prod_{\ell\mid d}(\ell+1)/\ell$ ($\asymp\log\log\log Y$
  for primorial $d\le L^B$); then the AVG-MAIN $d$-sum
  $\sum_d\mu(d)\phi(d)^{-2}\prod_{\ell\mid d}(\ell+1)/\ell
  =\prod_{\ell>2}\bigl(1-\frac{\ell+1}{\ell(\ell-1)^2}\bigr)\ne C_2$,
  so the error does not wash out in the $d$-average either.
- Omitting the odd restriction $(b'n,2)=1$: doubles the coefficient
  [PROVED factor check, Directive 06 §2]. Extending
  $\prod\ell/(\ell+1)$ or $S_1$ to the at most one prime $\ell>z$
  dividing $b'$: relative error $O(1/z)$, negligible. Finite-$z$
  correction to $A_1$: $O(1/(z\log z))$, negligible.
- Cancellation $c_EA_1=1$ holds only when both sides are derived from
  the **same** local factors. Approximating the inner density constant
  and the $b'$-series independently leaves their ratio as a
  multiplicative error in the main term; the identity is a consistency
  check, not an error-correction mechanism.

**$\Phi$ normalisation errors.** Main term is exactly proportional to
$m_0=\int\Phi$: $\Phi\to\Phi+\delta\Phi$ shifts $C_d$ by
$-(1-\ln2)(Y/L)\int\delta\Phi+O(Y/L^2)$ [PROVED sketch]. In the
application $m_0=1/2$; $m_0=1/2+\varepsilon$ moves the AVG-MAIN limit
to $-C_2(1-\ln2)(1+2\varepsilon)$, so $\varepsilon=o(1)$ is needed for
the limit and $\varepsilon=O(\log\log Y/L)$ for the stated rate. By
contrast $\Phi$-shape errors at fixed $m_0$ (wrong $m_1/m_0$, $\mu_2$)
enter only $D_1,D_2$ and cost $O(Y/L^2)$: shape cancels at main order,
mass does not.

**Unstructured errors** $|E_j|\le\varepsilon_jD_0(1+S_1)^k$ or
$|E_j|\le\varepsilon_j$ pointwise, with no additive/$\alpha$ structure:
absolute accumulation gives $|\Delta C_d|=O(Y\varepsilon_jL^{1-j})$
(up to $\log\log\log$ factors) [PROVED arithmetic, §3 sums]. To meet
$(\ast)$ one needs $\varepsilon_0=O(\log\log Y/L^3)$,
$\varepsilon_1=O(\log\log Y/L^2)$, $\varepsilon_2=O(\log\log Y/L)$;
an $O(1)$ unstructured error in $D_1$ — i.e. knowing $D_1$ only by
size — accumulates to $O(Y)$, swamping the main term by a factor $L$.
This is sharp as a statement about pointwise hypotheses alone:
$E_0(b')=\varepsilon D_0\mu(b')$ satisfies the pointwise bound and
aligns $\mu(b')E_0(b')/b'\ge0$, accumulating to $\asymp\varepsilon YL$
[PROVED counterexample]. Such an $E_0$ cannot arise from the smooth
density (it depends on the parity of $\omega(b')$), which is exactly
the point: **structure of $D_1,D_2$ is a hypothesis with content, not
bookkeeping**, and any proof that bounds them pointwise instead of
expanding them loses a factor $\asymp L$ and fails.

## 5. Sharp versus smooth $\Phi$; sharp $b'$ cutoff

Accumulation is indifferent to sharpness; proving the expansion is not.

- Smooth $\Phi$: Mellin $\widehat\Phi$ rapid decay at rate set by
  derivative scale; $D_2^{\rm sm}$ smooths the $u=2$ kink over
  $|u-2|\lesssim1/L$. Approximating a sharp cutoff by smooth $\Phi$
  with transition width $\delta$ gives $m_0$ error $O(\delta)$
  (main-term relative error $O(\delta)$, §4) but US2$'$ constant
  $K_\Phi$ deteriorates as $\delta\to0$ through
  $\Phi^{(r)}\ll\delta^{-r}$; the limits $\delta\to0$ and $Y\to\infty$
  may not be interchanged for free [audit].
- Sharp $\Phi=\mathbf1_{[1/2,1]}$: $m_0=1/2$,
  $m_1=\frac{\ln2-1}2$, $m_1/m_0=\ln2-1$, $\mu_1=\ln2$ [PROVED
  arithmetic]. Mellin decay is only $O(1/|t|)$, so the smooth proof
  does not cover it; Directive 07 §4 records sharp US2$'$ via
  $\Psi_Q(x)-\Psi_Q(x/2)$ and a sharp $\Lambda_Q$ expansion as
  DERIVABLE, not executed. **If** sharp US2$'$ holds with the same
  relative remainder, §§2–3 apply verbatim — $F''$ jump at
  $\alpha=1/3$ is BV and its coefficient-class contribution is
  controlled (§2) — and $(\ast)$ follows with the same error
  [CONDITIONAL on sharp US2$'$]. The obstruction is purely in proving
  the pointwise expansion at the endpoints $n=x/2,x$ and the kink.
- Sharp $b'\le B_0$ cutoff: no $1/L$ boundary term (§2); smoothing it
  with a weight equal to $1$ near $\alpha=0$ and transitioning near
  $\alpha=1/2$ leaves $G'(0)$, hence the main term, unchanged, the
  difference being structured at $\alpha\approx1/2$ and pole-suppressed
  [PROVED sketch]. Dyadic fuzz $c_B\in(1/2,1]$ likewise affects $C_d$
  only at $O(Ye^{-c\sqrt L})$ in the principal lemma; its $O(W)$
  effect on $P,E$ separately (Directive 05 §2) is a fixed-$N$
  phenomenon, not an averaged one.
- In the AVG-MAIN application $\Phi$ also absorbs block freezing of
  $z,B_0$ and the $m\in[N/2,N-2]$ interval; those transfer errors are
  separate from $(\ast)$ and are booked in Directive 08 §6
  (CONDITIONAL sketches), not discharged by anything here.

## 6. Separation of statements; exact conditional sufficiency

- **Expansion (US2$'$)**: pointwise in $b'$, uniform in $d\le L^B$,
  $u\in[3/2,3]$. Status: DERIVABLE by adapting de Bruijn–Saias
  $\Lambda$ / de la Bretèche–Tenenbaum friable Selberg–Delange to the
  $Q$-dependent $F_Q$; not in the literature as stated, not executed
  (Directive 07 §2). US2 as originally stated is FALSE.
- **Principal lemma $(\ast)$**: CONDITIONAL on US2$'$ + coefficient-class
  lemma + $f$-moment (the latter two PROVED sketch / DERIVABLE above).
  Accumulation itself is PROVED arithmetic and loses nothing beyond
  the forced harmonic factor $L$, which US2$'$'s $L^{-3}$ relative
  remainder is designed to pay. Effective (no Siegel–Walfisz) at this
  stage. Converse false: $(\ast)$ does not imply the pointwise
  expansion.
- **AVG-MAIN**
  $\frac2X\sum_{X\le N\le2X,\,N\,{\rm even}}S_{\rm main}(N)/W(N)
  \to-C_2(1-\ln2)$: CONDITIONAL on $(\ast)$ + Siegel–Walfisz
  (nonprincipal characters, $d\le L^B$, ineffective threshold) +
  large-modulus bound ($B\ge14$) + block freezing/transfer
  (Directive 06 §7, Directive 08 §1). Error propagation from $(\ast)$:
  uniform $C_d$ error $E_C$ contributes $O(LE_C/Y)$ to the averaged
  ratio [PROVED arithmetic: block factor
  $\frac2Y\cdot\frac{L^2}Y\cdot\frac{H}{L}$ summed over $Y/H$ blocks,
  $\sum_d|\mu(d)|/\phi(d)^2=O(1)$], so
  $E_C=O(Y\log\log Y/L^2)\Rightarrow$ AVG error $O(\log\log X/\log X)$;
  $E_C=o(Y/L)\Rightarrow o(1)$; $E_C=O(Y(\log\log Y)^2/L^2)$ (Case A at
  true pointwise scale) $\Rightarrow O((\log\log X)^2/\log X)$, limit
  intact, rate degraded by $\log\log X$. Principal factor check:
  $\sum_{d\,{\rm odd}}\mu(d)/\phi(d)^2=C_2$ [PROVED], prime density
  $H/L$, $m_0=1/2$, giving block contribution $-C_2(1-\ln2)H/Y$.
  AVG-MAIN permits an exceptional set containing any specified $N$;
  citing it toward uniform BIL-MAIN/MIN needs sup-deviation transfer
  of EQUIVALENT-TO-MIN strength [PROVED logic, prior DYAS].
- **PROP / DENS-1 / MAJ-C$^*$**: strictly stronger. US2$'$ is a
  principal-character, $\beta=0$, exclusion-set statement; DENS-1
  (variance $o(1)$, density-one sign) needs MAJ-C$^*$: uniform
  $S_\chi(\beta)=o(X/\log X)$ for all nonprincipal $\chi\bmod q$,
  $q\le(\log X)^{B'}$, additive twist $\beta$ with Mellin decay, and
  non-unit/prime-power class deviations, in weighted-$L^2$ form
  (Directive 08 §7) [OPEN]. Nothing in the accumulation above —
  which is a one-character, zero-frequency computation — supplies any
  of that uniformity. AVG-MAIN plus unsigned bound
  $|S_{\rm main}/W|=O(\log^2X)$ yields only proportion
  $\gg(\log X)^{-2}$ below $-c_0/2$ [PROVED consequence, Directive 08
  §1], not PROP, not DENS-1.

**Sufficiency, precisely.** Conditional on US2$'$ as stated in §3
(relative remainder, structured $D_1,D_2^{\rm sm}$, uniformity
$d\le L^B$, $u\in[3/2,3]$), the principal lemma $(\ast)$ follows with
error $O_{\Phi,B}(Y(\log\log\log Y)^3/L^2)$ and no further analytic
input beyond the coefficient-class lemma and $f$-moment. Conditional
additionally on Siegel–Walfisz and the Directive 06 §7 / Directive 08
§6 transfer bookkeeping, AVG-MAIN follows with error
$O(\log\log X/\log X)$, ineffective threshold. If US2$'$ is weakened
by one power of $L$ in the remainder, or $D_1$ is left unexpanded, or
$D_1,D_2$ are bounded pointwise rather than structured, accumulation
fails by a factor $\asymp L$ (resp. $(\log\log\log Y)^3$ against the
main term) and even the AVG-MAIN limit is not reached by this route.
If instead one assumes the false pointwise US2, accumulation succeeds
on paper with no margin — which is why the primorial counterexample
matters: it forces the relative form, and the relative form is exactly
what the $f$-moment can pay for.

## 7. Ledger

| claim | label |
|---|---|
| $C_d,\Phi$ reconstruction; odd restriction forced | RECONSTRUCTION / PROVED audit |
| substitution $C_d=Ym_0\sum\mu(b')R/b'+\cdots$, $x=Y/b'$, $u\in[3/2,3]$ | PROVED |
| $c_EA_1=1$; $F'(0)=1-\ln2$; $\rho'(3)=-(1-\ln2)/3$ | PROVED |
| pole gain: structured $D_1,D_2$ and $\alpha$-constant $D_0$ perturbations cancel at main order | PROVED sketch |
| multiplicative $D_0$ / local-factor / $m_0$ / $F'(0)$ errors scale main term; examples $8/\pi^2$, doubling | PROVED arithmetic |
| unstructured $D_j$ errors lose $\asymp L$; pointwise-only hypothesis insufficient | PROVED (+ counterexample) |
| absolute remainder $O(\log\log Y/L^3)$ $\Rightarrow$ $(\ast)$ error | PROVED arithmetic; hypothesis FALSE |
| US2$'$ relative remainder $\Rightarrow$ error $O(Y(\log\log\log Y)^3/L^2)$ via $f$-moment $\ll L$ | CONDITIONAL on US2$'$; moment DERIVABLE |
| US2$'$ itself | DERIVABLE, not executed; US2 FALSE |
| principal lemma $(\ast)$ | CONDITIONAL on US2$'$ |
| AVG-MAIN, rate $O(\log\log X/\log X)$ | CONDITIONAL on US2$'$ + Siegel–Walfisz (ineffective) + transfer |
| PROP / DENS-1 | OPEN; CONDITIONAL on MAJ-C$^*$ ($O(1)$ / $o(1)$ form) |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, unproved |

**Stop point.** Accumulation closes with margin in relative form and
fails by exactly one power of $L$ under any of: unexpanded $D_1$,
unstructured $D_j$ bounds, or an $L^{-2}$ relative remainder. The
remaining work is executing US2$'$ uniformly in $Q$ (or the
de la Bretèche–Tenenbaum class-membership + boundary/$\Phi$ transfer),
an averaged-theorem input only. No density-one, uniform, or MIN claim
is asserted.
