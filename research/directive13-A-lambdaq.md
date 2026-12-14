# DYAS Directive 13 — Workstream A: $\Lambda_Q$ adaptation uniform in $Q$

Date: 14 December 2026. Sources: `directive05-pos.md` §6,
`directive06.md`, `directive06-missionA.md`, `directive07-us2.md`,
`directive08-bivariate-audit.md`, `directive10.md`,
`directive10-A-coefficients.md`, `directive10-B-remainder.md`.
No AVG-MAIN, BIL-MAIN, MIN, separation or Goldbach assumed or claimed.
Labels: PROVED (here, elementary/algebra) / STANDARD-QUOTED (exact
hypotheses stated, not reproved) / DERIVABLE (standard method,
adaptation not executed) / CONDITIONAL (on a named gap) / FALSE / OPEN.
DERIVABLE is never promoted to PROVED.

## Verdict: precise obstruction; convolution reduction executed, $B_2$ class not closed

The $\Lambda_Q$ adaptation can be reduced **exactly** to the plain
de Bruijn–Saias $\Lambda$ by multiplicative convolution (§3), and
then
$$
I(b';d)=xG_Q(1)\Bigl[m_0\rho(u)
+\frac{(m_1+m_0(\gamma+g_1))\rho'(u)}{\ell}
+\frac{\mathcal B_2^{\rm conv}(u,\ell;\Phi,Q)}{\ell^2}\Bigr]
+E_{\rm conv},
$$
with $E_{\rm conv}$ superpolynomially small CONDITIONAL on the
quoted Saias $\Psi-\Lambda$ theorem in its stated range, and
$\mathcal B_2^{\rm conv}$ an **explicit signed convolution sum**
(§5), not an error-absorbing definition. This gives the desired
remainder shape $O(xG_Q(1)(1+S_1)^3/\ell^3)$ for $E_{\rm conv}$
with enormous margin. What is **not** proved, and is the precise
obstruction, is the coefficient-class control of
$\mathcal B_2^{\rm conv}$ at the strength US2$''$ needs:

1. **G1 (plain layer).** Uniform bound
   $\mathcal B_2^{\rm pl}(v,\ell;\Phi)=O_\Phi(1)$ for
   $v\in[1/2,3]$ and identification
   $\mathcal B_2^{\rm pl}(v)=c_2^{\rm pl}\rho''(v)+o(1)$ uniformly
   for $|v-2|\ge(\log\ell)^4/\ell$, for the $\Phi$-weighted plain
   $\Lambda$. The away-from-integers $\lambda_y$ expansion quoted
   in Directive 07 does not by itself give the uniform layer bound.
2. **G2 (extremal moments).** $R_Q:=A_Q/G_Q(1)\ll(1+S_1(Q))^2$ and
   $M_k^{\rm abs}\ll_k G_Q(1)(1+S_1)^{k+2}$ (§4). Sizes are sharp
   on primorial $Q$ [PROVED]; the uniform bound is DERIVABLE by
   initial-segment extremality, not executed in full.
3. **G3 (signed $B_2$).** $\mathcal B_2^{\rm conv}=O((1+S_1)^2)$
   pointwise in the layer $|u-2|\lesssim(\log\ell)^4/\ell$, or a
   $\tau$-integral/Fourier representation of
   $\mathcal B_2^{\rm conv}$ consumable by the coefficient-class
   lemma, or (alternative route) a local $f$-moment window bound
   for accumulation over the layer (§§5–6). Absolute estimation
   gives only $O((1+S_1)^4)$: exactly the factor $R_Q\asymp S_1^2$
   on primorial $Q$ is lost. This loss is quantified, not hidden.

Outside the layer, CONDITIONAL on G1+G2,
$\mathcal B_2^{\rm conv}=c_2\rho''(u)+o((1+S_1)^2)$ with $c_2$ the
structured Directive 10 coefficient (§5), so $D_0,D_1,D_2$ are
exactly as in Directive 10 §4. Uniformity over **arbitrary**
$Q\subseteq\{p\le z\}$ is FALSE (§2): the log-budget
$\sum_{p\in Q}\log p\le L/2+B\log L$ inherited from $b'\le\sqrt Y$,
$d\le L^B$ is essential. Primorial $Q$ is extremal and sharp;
highly composite $b'$ is tame; the $u=2$ layer is a genuine
boundary layer in $\theta=\ell(u-2)$, not a smooth $\kappa_2$.

Strongest honest statement: **CONDITIONAL expansion with explicit
$\mathcal B_2^{\rm conv}$ and negligible $E_{\rm conv}$; US2$''$
pointwise $B_2=O((1+S_1)^2)$ OPEN modulo G1–G3.** No fixed-$N$
consequence.

## 1. Exact definitions

$Y$ large, $L=\log Y$, $z=Y^{1/3}$, $\ell=\log z=L/3$ (floors change
nothing below at the stated precision; $\ell=L/3+O(Y^{-1/3})$),
$d$ odd, $d\le L^B$, $B$ fixed, $(b',2d)=1$, $b'\le\sqrt Y$,
$x=Y/b'$, $u=\log x/\ell\in[3/2,3]$,
$$
I(b';d)=\sum_{\substack{n\le x,\ P^+(n)\le z\\
\mu^2(n)=1,\ (n,2db')=1}}\Phi(n/x),\qquad
Q=\{p:p\mid 2db'\}\ \text{(distinct primes)},
$$
$\Phi$ **fixed**, smooth, $\operatorname{supp}\Phi\subseteq[1/2,1]$,
flat at endpoints (sharp $\mathbf 1_{[1/2,1]}$ treated in §7),
$m_k=\int\Phi(t)(\log t)^kdt$, $m_0\ne0$ in the application
($m_0=1/2$). Only $\operatorname{rad}(b'd)$ enters $Q$ [PROVED];
squarefreeness of $b',d$ is irrelevant for $I$ itself.
$$
F_Q(s)=\prod_{\substack{p\le z\\p\notin Q}}(1+p^{-s})
=\zeta_z(s)G_Q(s),\qquad
\zeta_z(s)=\prod_{p\le z}(1-p^{-s})^{-1},
$$
$$
G_Q(s)=\prod_{p\le z}(1-p^{-2s})
\prod_{\substack{p\in Q\\p\le z}}(1+p^{-s})^{-1}
=\prod_{\substack{p\in Q\\p\le z}}(1-p^{-s})
\prod_{\substack{p\le z\\p\notin Q}}(1-p^{-2s})
$$
[PROVED algebra; the second form is the useful one, §3].
Primes $p\mid b'$, $p>z$ are exactly irrelevant [PROVED,
Directive 10-A §2]. Henceforth $Q$ means $Q\cap\{p\le z\}$ in all
products/sums; $2\in Q$ always.
$$
G_Q(1)=\prod_{p\le z}(1-p^{-2})\prod_{\substack{p\in Q\\p\le z}}
\frac{p}{p+1}
=\frac4{\pi^2}\prod_{\substack{p\mid b'd\\p\le z}}\frac{p}{p+1}
\Bigl(1+O\!\bigl(\tfrac1{z\log z}\bigr)\Bigr)
$$
[PROVED]. Exclusion sums (Directive 10-A §4, PROVED differentiation)
$$
S_1=\sum_{\substack{p\in Q\\p\le z}}\frac{\log p}{p+1},\quad
S_2=\sum_{\substack{p\in Q\\p\le z}}\frac{(\log p)^2p}{(p+1)^2},\quad
S_3=\sum_{\substack{p\in Q\\p\le z}}\frac{(\log p)^3p(p-1)}{(p+1)^3},
$$
$$
c_{\rm sq}=\sum_{p\le z}\frac{2\log p}{p^2-1}\to1.139920\ldots,\quad
c_{\rm sq}'=-\sum_{p\le z}\frac{4(\log p)^2p^2}{(p^2-1)^2}
\to-3.537868\ldots,
$$
$$
g_1:=(\log G_Q)'(1)=c_{\rm sq}+S_1,\qquad
g_2:=\tfrac12\bigl[g_1^2+c_{\rm sq}'-S_2\bigr],
$$
where $G_Q(1+\delta)/G_Q(1)=1+g_1\delta+g_2\delta^2+\cdots$.
Coefficients (Directive 10 §4; algebra PROVED conditional on the
model expansion, re-derived via convolution in §5):
$$
\boxed{\;
\begin{aligned}
\kappa_0&=G_Q(1)m_0\rho(u),\\
\kappa_1&=G_Q(1)\rho'(u)\bigl[m_1+m_0(\gamma+g_1)\bigr],\\
\kappa_2&=G_Q(1)\rho''(u)c_2\quad(u\ne2),\\
c_2&=\tfrac{m_2}2+m_1(\gamma+g_1)
+m_0(-\gamma_1+\gamma g_1+g_2),
\end{aligned}\;}
\qquad \frac{I}{x}=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{\kappa_2}{\ell^2}+R,
$$
$\gamma_1\approx-0.0728158$ in the convention
$\delta\zeta(1+\delta)=1+\gamma\delta-\gamma_1\delta^2+\cdots$.
$L$-normalisation: $I=xm_0[D_0+D_1/L+D_2/L^2+R]$,
$D_0=G_Q(1)\rho(u)$, $D_1=3\kappa_1/m_0$, $D_2=9\kappa_2/m_0$
[PROVED algebra]. Target remainder (US2$''$, Directive 10 §7):
$$
|R|\ll_\Phi \frac{G_Q(1)(1+S_1(Q))^3}{\ell^3},
\qquad\text{i.e.}\qquad
E=O_\Phi\!\Bigl(\frac{xG_Q(1)(1+S_1)^3}{\ell^3}\Bigr),
$$
with $\kappa_2/\ell^2$ replaced in the layer by
$G_Q(1)\mathcal B_2(u,\ell;\Phi,Q)/\ell^2$,
$\mathcal B_2=O((1+S_1)^2)$, $\mathcal B_2=c_2\rho''(u)+o((1+S_1)^2)$
away from $u=2$. Note $S_2$ is **not** in the Directive 06 class
$\sum O((\log p)^k/p^k)$; the class must be marking weights
$O((\log p)^k/p)$ [PROVED, Directive 10-A §7].

**Log-budget [PROVED].** $\sum_{p\in Q}\log p\le\log2+\log b'+\log d
\le L/2+B\log L+O(1)$. Consequently $S_1=O(\log\log Y)$ (extremal
primorial, §2), $|Q|\ll L/\log L$ (minimise $\sum\log p$ given
$|Q|=m$ by the first $m$ primes, $\theta(p_m)\sim p_m\sim m\log m$,
PNT STANDARD-QUOTED), and $G_Q(1)\gg1/\log\log Y$.

## 2. Uniformity scope: arbitrary $Q$ is FALSE; extremal cases

**Counterexample [PROVED].** $Q=\{p\le z\}$: the only admissible
$n$ is $n=1$, so $I=\Phi(1/x)=0$ for $x>2$, while
$xG_Q(1)\rho(u)\asymp x\rho(u)e^{-\gamma}/\ell\to\infty$
(Mertens STANDARD-QUOTED). No expansion of US2$''$ shape is uniform
over all $Q\subseteq\{p\le z\}$. Similarly $Q=\{p\le z^{1/2}\}$ has
$S_1\sim\ell/2$, so $S_1/\ell=O(1)$ and the $1/\ell$ hierarchy
collapses. The log-budget in §1 is a hypothesis, not a convenience.

**Primorial $b'$ [PROVED sizes, Mertens/PNT STANDARD-QUOTED].**
$d=1$, $b'=\prod_{2<p\le w}p$, $\theta(w)\le L/2$, $w\sim L/2$,
$u\to3/2$:
$$
S_1=\log\log Y+O(1)=:\Lambda+O(1),\quad
S_2=\Lambda^2/2+O(\Lambda),\quad
S_3=\Lambda^3/3+O(\Lambda^2),\quad
G_Q(1)\sim e^{-\gamma}/\Lambda.
$$
Hence $\kappa_1/\kappa_0\asymp\Lambda/\ell$,
$\kappa_2/\kappa_0\asymp\Lambda^2/\ell^2$, first omitted term
$\asymp x\Lambda^2/L^3$ in $I/(xm_0)$ normalisation
(CONDITIONAL on third-order structured expansion, Directive 10-A
§5): the absolute remainder $O(x\log\log Y/L^3)$ is FALSE, the
relative remainder $O(xG_Q(1+S_1)^3/\ell^3)\asymp x\Lambda^2/\ell^3$
is sharp. $u\to3/2$ is interior-analytic for $\rho$
($\rho(3/2)=1-\log\frac32$, $\rho'''(3/2)=-16/27$ [PROVED]):
clean extremal site, no kink confound.

**Highly composite $b'$ [PROVED].** $b'=3^k$, $d=1$: $Q=\{2,3\}$,
$S_1=O(1)$, $G_Q(1)\asymp1$, $u\to3/2$. Repeated primes waste
log-budget; only $\operatorname{rad}$ matters. Tame in every bound
below. Primorial is extremal for $S_1$ given log-budget by
fractional-knapsack exchange ($(\log p/(p+1))/\log p$ decreasing
in $p$) [PROVED sketch, Directive 10-B §5].

**Single large prime [PROVED sizes].** $b'=p\approx z$, $d=1$:
$u\approx2$, $S_1\approx\ell/z=o(1)$, $G_Q(1)\approx4/\pi^2$.
This pins $\kappa_0,\kappa_1$ to $\rho,\rho'$ and exhibits the
$u=2$ layer with $\theta=\ell(u-2)=-\log(p/z)+o(1)$: no
$Y$-independent smooth $\kappa_2$ works, since
$\rho''(2^-)=1/4$, $\rho''(2^+)=3/4$ [PROVED, Dickman delay
equation]. $b'=p$, $z<p\le\sqrt Y$: $p$ exactly irrelevant,
$u\in[3/2,2)$, $Q=\{2\}$ effectively.
$d$ primorial $\le L^B$, $b'=1$: $S_1\sim\log\log\log Y$,
$u=3$, $\rho''$ continuous, $\rho'''$ jumps: layer error absorbed
by relative remainder [DERIVABLE]. $b'=d=1$, $u=3$: $S_1=\log2/3$,
all bounds $O(1)$.

## 3. Exact convolution reduction to plain $\Lambda$ [PROVED + STANDARD-QUOTED]

Let $h_Q$ be the coefficients of $G_Q(s)$:
$$
G_Q(s)=\sum_{n\ge1}h_Q(n)n^{-s},\qquad
h_Q(n)=\begin{cases}
\mu(d)\mu(a),&n=da^2,\ d\mid P_{Q,z},\ a\ \text{squarefree},\
P^+(a)\le z,\ (a,Q)=1,\\ 0,&\text{otherwise},
\end{cases}
$$
$P_{Q,z}=\prod_{p\in Q,p\le z}p$ [PROVED from the second form of
$G_Q$ in §1: local factor $1-p^{-s}$ for $p\in Q$, $1-p^{-2s}$ for
$p\le z$, $p\notin Q$, $1$ for $p>z$]. In particular
$|h_Q(n)|\le1$ and $\#\{n\le T:h_Q(n)\ne0\}\le2^{|Q|}\sqrt T$
($d$ has $\le2^{|Q|}$ choices, $a\le\sqrt T$) [PROVED].

Plain objects: $\Psi(X,z)=\#\{m\le X:P^+(m)\le z\}$,
$I_{\rm pl}(X)=\sum_{P^+(m)\le z}\Phi(m/X)$,
$\Lambda(X,z)=X\lambda_z(\log X/\ell)$ de Bruijn's approximation,
$$
\Lambda_\Phi(X)=\int\Phi(t)\,d_t\Lambda(tX,z)
=-\int\Lambda(tX,z)\Phi'(t)\,dt
$$
(flat endpoints; sharp $\Phi$: $\Lambda(x,z)-\Lambda(x/2,z)$).
Since $F_Q=\zeta_zG_Q$ as Dirichlet series with $\zeta_z$ the
series of $\mathbf1_{P^+(m)\le z}$,
$$
\boxed{\;I(b';d)=\sum_{n\ge1}h_Q(n)\,I_{\rm pl}(x/n)\;}
\qquad\text{[PROVED, finite sum: }I_{\rm pl}(X)=0\text{ for }X<1\text{].}
$$
Define the convolution model
$\Lambda_Q^{\rm conv}(x):=\sum_nh_Q(n)\Lambda_\Phi(x/n)$.

**Standard theorem quoted (Saias; Gorodetsky arXiv:2212.01949
eq. (1.3) and discussion).** If $\pi(t)=\mathrm{Li}(t)(1+O(R(t)))$
with $R$ of Vinogradov–Korobov shape (parameter $a=3/5$
unconditionally), then
$\Psi(X,z)=\Lambda(X,z)\bigl(1+O_\varepsilon(
\exp(-(\log z)^{a-\varepsilon}))\bigr)$
for $\log z\ge(\log\log X)^{1/a+\varepsilon}$, $X\ge z$.
Here $\log z=\ell=L/3$, $X\le x\le Y$: hypothesis holds for large
$Y$, uniformly in $X\in[z,Y]$ at the quoted shape
[STANDARD-QUOTED; uniformity in $X$ at exactly this error shape is
part of what must be checked against Saias's statement before
promotion — see G5 in §8].
For $X\le z$: $\Psi(X,z)=\lfloor X\rfloor=\Lambda(X,z)$ exactly
(de Bruijn formula $\Lambda(X,z)=X-\{X\}
-X\int_0^v\rho'(v-w)\{z^w\}z^{-w}dw$, $\rho'=0$ on $[0,1]$
[PROVED from quoted formula]), hence
$I_{\rm pl}(X)=\Lambda_\Phi(X)$ exactly for $X\le z$, and both
vanish for $X<1$.

**Consequence [CONDITIONAL on quoted Saias].**
$$
I(b';d)-\Lambda_Q^{\rm conv}(x)
=\sum_{n<x/z}h_Q(n)\bigl[I_{\rm pl}(x/n)-\Lambda_\Phi(x/n)\bigr],
$$
$$
\bigl|I-\Lambda_Q^{\rm conv}\bigr|
\ll xA_Q\exp(-\ell^{3/5-\varepsilon})
\ll \frac{xG_Q(1)(1+S_1)^3}{\ell^3},
$$
where $A_Q=\sum_n|h_Q(n)|/n$ (§4), $\Lambda(X,z)\le2X$ for
$X\in[z,Y]$ from the quoted de Bruijn formula
($\int_0^3|\rho'|\le1$) [PROVED from quote], and the second
inequality uses $A_Q\ll(\log\log Y)^{O(1)}$ under log-budget
(extremal initial segment, same DERIVABLE bookkeeping as G2 in
§4; $G_Q(1)\gg1/\log\log Y$ is §1), since
$\exp(-\ell^{3/5-\varepsilon})$ beats every power of
$\log\log Y$. **The $\Lambda_Q$
approximation itself is therefore not the obstruction; expanding
$\Lambda_Q^{\rm conv}$ is.**

Remark. This bypasses the de la Bretèche–Tenenbaum class-membership
problem for $f_Q(n)=\mu^2(n)\mathbf1_{(n,Q)=1}$ (Directive 10-B §6:
$a_2(f_Q)\asymp\log\log Y$ primorial, $\mathcal B_Q$ large left of
$s=1$, fixed parameters impossible) by putting all $Q$-dependence
into the explicit signed measure $h_Q(n)/n$. The price is exactly
G3: signed cancellation in that measure must be recovered, absolute
estimation loses $R_Q$.

## 4. Signed vs absolute moments of $h_Q$

Signed moments [PROVED, differentiation of $G_Q$ at $s=1$]:
$$
\sum_n\frac{h_Q(n)}n=G_Q(1),\qquad
\sum_n\frac{h_Q(n)\log n}n=-G_Q'(1)=-G_Q(1)g_1,
$$
$$
\sum_n\frac{h_Q(n)(\log n)^2}n=G_Q''(1)
=G_Q(1)\bigl[g_1^2+c_{\rm sq}'-S_2\bigr].
$$
Absolute moments: $A_Q(s):=\sum_n|h_Q(n)|n^{-s}
=\prod_{p\in Q,p\le z}(1+p^{-s})\prod_{p\le z,p\notin Q}(1+p^{-2s})$
[PROVED], $A_Q:=A_Q(1)$,
$M_k^{\rm abs}:=\sum_n|h_Q(n)|(\log n)^k/n=(-1)^kA_Q^{(k)}(1)$.
Ratio [PROVED algebra]:
$$
R_Q:=\frac{A_Q}{G_Q(1)}
=\prod_{\substack{p\in Q\\p\le z}}\frac{p+1}{p-1}
\prod_{\substack{p\le z\\p\notin Q}}\frac{p^2+1}{p^2-1},
\qquad\prod_{p}\frac{p^2+1}{p^2-1}=O(1).
$$
Primorial $Q$ ($p\le w\sim L/2$): $R_Q\asymp(\log w)^2\asymp S_1^2$,
$A_Q\asymp\log\log Y$, $M_k^{\rm abs}\asymp G_Q(1)S_1^{k+2}$
[PROVED, Mertens]. $Q=\{2\}$: $R_Q=O(1)$. $Q=\{2,p\}$, $p\approx z$:
$R_Q=1+O(1/z)$.

**Gap G2 [DERIVABLE, not executed].** Uniformly under log-budget,
$$
R_Q\ll(1+S_1)^2,\qquad
M_k^{\rm abs}\ll_k G_Q(1)(1+S_1)^{k+2}\quad(k\ \text{fixed}).
$$
Route: $M_k^{\rm abs}/A_Q$ is a Bell polynomial in cumulants
$\sum_{p\in Q}(\log p)^j/(p+1)+O(1)$, $j\le k$ [PROVED
differentiation]; suffices
$\sum_{p\in Q}(\log p)^j/(p+1)\ll_j1+S_1^j$ and
$\sum_{p\in Q}1/(p-1)\le\log(1+S_1)+O(1)$, both by
initial-segment extremality (for fixed $\sum_{p\in Q}w_p$ with
$w_p$ decreasing ratio against $\log p/(p+1)$, smallest primes
minimise $S_1$; then Mertens). The exchange argument is sketched
in Directive 10-B §5 for $S_1$ itself; carrying it through for
all $j\le k$ and the $R_Q$ product is mechanical but **not done
here**, so G2 is not promoted. Tail bound [PROVED sketch]:
$\sum_{n>e^{T_0}}|h_Q(n)|(\log n)^k/n
\le M_{k+K}^{\rm abs}/T_0^K$ for any fixed $K$; with G2 and
$T_0=(\log\ell)^3$, $S_1=O(\log\ell)$, tail
$\ll G_Q(1)(1+S_1)^2\ell^{-1}$ for $K$ large fixed. Support-count
tail $\sum_{n>x^{1/2}}|h_Q(n)|/n\ll x^{-1/4+o(1)}$ also holds
($2^{|Q|}=x^{o(1)}$ by §1) [PROVED sketch, partial summation].

## 5. Expansion of $\Lambda_Q^{\rm conv}$; $D_0,D_1$ and $\mathcal B_2^{\rm conv}$

Plain layer function, exact definition:
$$
\mathcal B_2^{\rm pl}(v,\ell;\Phi)
:=\ell^2\Bigl[\frac{\Lambda_\Phi(e^{\ell v})}{e^{\ell v}}
-m_0\rho(v)-\frac{c_1^{\rm pl}\rho'(v)}{\ell}\Bigr],
\qquad c_1^{\rm pl}=m_1+m_0\gamma,
$$
$$
c_2^{\rm pl}=\tfrac{m_2}2+m_1\gamma-m_0\gamma_1
\qquad\text{(Directive 10-A §4 with }g_1=g_2=0\text{).}
$$
**Gap G1 [OPEN as stated].** (i)
$\mathcal B_2^{\rm pl}(v,\ell;\Phi)=O_\Phi(1)$ uniformly
$v\in[1/2,3]$; (ii)
$\mathcal B_2^{\rm pl}(v)=c_2^{\rm pl}\rho''(v)+o(1)$ uniformly
$|v-2|\ge(\log\ell)^4/\ell$, $v\in[1/2,3]$.
What is STANDARD-QUOTED (Directive 07 §2 audit): de Bruijn–Saias
$\lambda_y(v)=\sum_{j\le k}a_j\rho^{(j)}(v)/\ell^j
+O(\ell^{-k-1})$, $a_0=1$, $a_1=\gamma-1$, for bounded $v$ **away
from integers $\le k$**, plain $\Psi$ only. Transfer to
$\Lambda_\Phi$ away from $v=2$ via Stieltjes is algebra
[PROVED, Directive 10-A §3, including the density-derivative term
$K'/\ell$ and sharp-$\Phi$ check]. Uniform boundedness through
$v=2$ is exactly the jump-term content of de la
Bretèche–Tenenbaum Thm 1.2 for $f\equiv1$ (Directive 07 §2,
item 4: outside $\mathcal V_{J}(y)$ an extra term $xU_J$ appears);
the exact form/bound of $U_2$ at bounded $v$ and its
$\Phi$-transfer are **not verified in the sources**, hence G1.
Note $\mathcal B_2^{\rm pl}$ in the layer depends on the whole
$\Phi$ and on $\theta=\ell(v-2)$, not only on $m_0,m_1,m_2$ and
not on a $\Phi$-average of $\rho''$ (Directive 10-A §6: the
$e^{-2w}$ Mellin term samples $M(i\tau)$, $\tau=O(1)$; the
$\Phi$-average kernel of Directive 07 §3 is unjustified).

Now expand the convolution. Write $t=\log n$, $v=u-t/\ell$.
Taylor with integral remainder ($\rho\in C^1$, $\rho''$ bounded,
jump at $2$ and at $1$; $\rho\equiv1$, $\rho'=\rho''=0$ for
$v<1$) [PROVED]:
$$
\rho(v)=\rho(u)-\frac{t\rho'(u)}{\ell}
+\frac{t^2}{\ell^2}\int_0^1(1-s)\rho''(u-st/\ell)\,ds,
$$
$$
\rho'(v)=\rho'(u)-\frac{t}{\ell}\int_0^1\rho''(u-st/\ell)\,ds.
$$
Insert $\Lambda_\Phi(x/n)=(x/n)[m_0\rho(v)
+c_1^{\rm pl}\rho'(v)/\ell+\mathcal B_2^{\rm pl}(v)/\ell^2]$
(exact by definition of $\mathcal B_2^{\rm pl}$), sum against
$h_Q(n)$, use signed moments §4. The $D_0,D_1$ terms emerge
exactly: $-m_0\rho'(u)/\ell\sum h_Q(n)t/n
=+G_Q(1)m_0g_1\rho'(u)/\ell$, giving $\kappa_1$ of §1
[PROVED algebra]. Define, exactly,
$$
\boxed{\;
\mathcal B_2^{\rm conv}(u,\ell;\Phi,Q)
:=\frac1{G_Q(1)}\sum_{n\le x}\frac{h_Q(n)}n
H_{u,\ell}(\log n)\;}
$$
$$
H_{u,\ell}(t)=m_0t^2\!\int_0^1\!(1-s)\rho''(u-st/\ell)ds
-c_1^{\rm pl}t\!\int_0^1\!\rho''(u-st/\ell)ds
+\mathcal B_2^{\rm pl}(u-t/\ell,\ell;\Phi).
$$
Then [PROVED identity, given §3]
$$
I(b';d)=xG_Q(1)\Bigl[m_0\rho(u)
+\frac{(m_1+m_0(\gamma+g_1))\rho'(u)}{\ell}
+\frac{\mathcal B_2^{\rm conv}}{\ell^2}\Bigr]+E_{\rm conv},
$$
$E_{\rm conv}$ as in §3. This is not absorption: $H_{u,\ell}$ is
explicit, and $\mathcal B_2^{\rm conv}$ is a named signed sum
whose required properties are now isolated:

- **Absolute bound [CONDITIONAL G1+G2].** Split $t\le\ell$
  ($v\ge u-1\ge1/2$: $H=O_\Phi(t^2+t+1)$ by G1(i)) and $t>\ell$
  ($H=O(\ell^2)$ crudely since $\Lambda_\Phi(X)=O(X)$,
  tail negligible by §4). Then
  $|\mathcal B_2^{\rm conv}|\ll_\Phi(1+S_1)^4$.
  Loss vs target $(1+S_1)^2$ is exactly $R_Q$ (§4): absolute
  moments $M_2^{\rm abs}\asymp G_QS_1^4$ primorial vs signed
  moment $G_QO(S_1^2)$.
- **Outside layer [CONDITIONAL G1+G2].** If
  $|u-2|\ge(\log\ell)^4/\ell$ (also $u\in[3/2,3]$, so distance to
  kink at $1$ is $\ge1/2$): split $t\le T_0=(\log\ell)^3$
  ($\rho''(u-st/\ell)=\rho''(u)+O(t/\ell)$ since $\rho'''$
  bounded away from $2$ [PROVED]; $\mathcal B_2^{\rm pl}(v)
  =c_2^{\rm pl}\rho''(u)+o(1)+O(t/\ell)$ by G1(ii)) and $t>T_0$
  (tail $\ll G_Q(1+S_1)^2/\ell$ by §4, $K$ large). Signed moments
  give
  $$
  \mathcal B_2^{\rm conv}
  =\rho''(u)\Bigl[\tfrac{m_0}2\bigl(g_1^2+c_{\rm sq}'-S_2\bigr)
  +c_1^{\rm pl}g_1+c_2^{\rm pl}\Bigr]+o((1+S_1)^2)
  =c_2\rho''(u)+o((1+S_1)^2)
  $$
  [PROVED algebra: bracket $=c_2$ of §1, check in Directive 10-A
  §4]. Hence $D_2=9\kappa_2/m_0$ structured, coefficient class
  polynomial in $S_1,S_2$ with marking weights $O((\log p)^k/p)$.
  At $u=3/2$ and $u=3$ same conclusion with one-sided $\rho''$
  ($\rho''$ continuous at both [PROVED]); $\rho'''$ jump at $3$
  enters only the $o(\cdot)$/remainder scale.
- **In layer [OPEN, G3].** $|u-2|<(\log\ell)^4/\ell$:
  $H_{u,\ell}(t)$ depends on $\theta=\ell(u-2)$, on $\Phi$
  through $\mathcal B_2^{\rm pl}$, and on $Q$ through the signed
  distribution of $\log n$ under $h_Q(n)/n$ — not only through
  $S_1,S_2$. No bound $O((1+S_1)^2)$, no polynomial structure,
  and no $\tau$-integral representation is proved here. Formal
  Mellin (Directive 10-A §6) predicts dependence through
  $G_Q(1+i\tau)/G_Q(1)$, $\tau=O(1)$, with
  $|G_Q(1+i\tau)|/G_Q(1)\le R_Q\ll(1+S_1)^2$ [PROVED local-factor
  bound: $|1-p^{-1-i\tau}|\le1+1/p$ etc., ratio $\le R_Q$];
  turning this into a representation of $\mathcal B_2^{\rm conv}$
  with integrable kernel is the unexecuted step. A Fourier route
  exists in outline: subtract the quadratic polynomial in $t$
  (signed moments exact), represent the remainder
  $R(t)=H_{u,\ell}(t)-at^2-bt$, $t\le T_0$, via $R''$ bounded with
  jump at $t=\theta$, and bound
  $\sum h_Q(n)n^{-1}R(\log n)$ by
  $\int|\widehat{R''}(\tau)|\,|G_Q(1-i\tau)-G_Q(1)
  +i\tau G_Q'(1)|\tau^{-2}d\tau$; this needs
  $(\log G_Q)''(1+i\tau)=O((1+S_1)^2)$ uniformly $\tau=O(1)$
  [DERIVABLE from §4 sums] and $L^1$ control of
  $\widehat{R''}$ including the $\mathcal B_2^{\rm pl}$ part,
  whose $v$-regularity is part of G1. Not executed; do not quote
  $\mathcal B_2^{\rm conv}=O((1+S_1)^2)$ as proved.

## 6. Accumulation relevance (what G3 must deliver)

For $C_d(\Phi)=\sum_{b'\le B_0,(b',2d)=1}\mu(b')I(b';d)$,
$B_0=c_B\sqrt Y$, the structured $D_0,D_1,D_2$ terms accumulate
via Möbius pole cancellation $c_EA_1=1$ [PROVED, Directive 07 §5]
**provided** the $D_2$ coefficient is in the marking-weight class
— true outside the layer by §5. In the layer,
$b'\asymp Y^{1/3}$ with $\log b'$ in a window of width
$O((\log\ell)^4)$: absolute summation of the
$\mathcal B_2^{\rm conv}$ term costs
$\frac{Y}{\ell^2}\sum_{\rm window}f(b')(1+S_1(b'))^4$,
$f(b')=b'^{-1}\prod_{p\mid b',p\le z}p/(p+1)$, using the
$O((1+S_1)^4)$ bound. This is acceptable
($O(Y(\log\log\log Y)^{O(1)}/L^2)$) **iff** a local window moment
bound
$$
\sum_{|\log b'-L/3|\le(\log\ell)^4}f(b')(1+S_1(b'))^4
\ll(\log\ell)^4(\log\log\log Y)^{O(1)}
\qquad\text{[Gap G3$'$, DERIVABLE, not executed]}
$$
holds (Dirichlet series $\sum f(b')b'^{-w}=\zeta(1+w)H(w)$,
$H$ analytic/bounded in zero-free region, marking derivatives
for $S_1^k$; Perron/Selberg–Delange local form). The global moment
$\sum_{b'\le B_0}f(b')(1+S_1)^4\ll L(\log\log\log Y)^{O(1)}$
[DERIVABLE, Directive 07 §5] is too weak by $\asymp L$ for the
window. Alternative: G3 $\tau$-representation + coefficient-class
extension (Directive 10-C). Either route is unexecuted; principal
lemma therefore remains CONDITIONAL, exactly as in Directive 10
§6, with the gap now localised to G1+G2+G3/G3$'$ instead of a
monolithic $\Lambda_Q$ adaptation. No AVG-MAIN claim is made here;
Siegel–Walfisz (ineffective) would still be needed downstream.

## 7. Boundary and $\Phi$ cases

- **Sharp $\Phi=\mathbf1_{[1/2,1]}$** ($m_0=1/2$,
  $m_1=-\frac12+\frac12\log2$): convolution §3 unchanged with
  $\Lambda_\Phi(X)=\Lambda(X,z)-\Lambda(X/2,z)$; coefficients
  $\kappa_0,\kappa_1,c_2$ identical [PROVED algebra, Directive
  10-A §3]; G1 becomes uniform layer bound for
  $\ell^2[\lambda_z(v)-\lambda_z(v-\log2/\ell)
  -m_0\rho(v)-c_1^{\rm pl}\rho'(v)/\ell]$, same status OPEN.
  Mellin decay $O(1/|\tau|)$ is irrelevant on the convolution
  route — a genuine advantage over direct Mellin.
- **$u=3/2$** ($b'\approx\sqrt Y$): $\rho$ analytic, §5 outside-layer
  identification applies, primorial sharpness lives here.
- **$u=3$** ($b'=1$): $\rho''(3)\approx0.200761$ [PROVED values
  Directive 10-A §4], identification applies; remainder
  $O(xG_Q(1+S_1)^3/\ell^3)$ CONDITIONAL G1+G2 (the $o((1+S_1)^2)$
  in $\mathcal B_2^{\rm conv}$ is $O((1+S_1)^2/\ell^{1/2})$-type
  from §5 splits, absorbed).
- **$u=2$ exactly** ($b'\approx Y^{1/3}$): $\mathcal B_2^{\rm conv}$
  is the layer value; one-sided $\rho''$ values $1/4,3/4$ do
  **not** determine it [DERIVABLE/formal Mellin, Directive 10-A
  §6; numeric illustration there is VERIFIED-TO-BOUND only].
- **$d$ even**: $I$ unchanged ($2\in Q$ already); formulas use
  $Q$ as defined, no $S(b'd)$ normalisation anywhere [PROVED].
  The Directive 10 falsifications of $\mathfrak S(b'd)$,
  $\mathcal E_2\ll\sum(\log p)/p$, smooth $\kappa_j$, and absolute
  remainder stand unchanged; nothing here rescues them.

## 8. Ledger

| Claim | Label |
|---|---|
| Definitions, log-budget, $p>z$ irrelevance, $G_Q(1)$ | PROVED |
| Arbitrary-$Q$ uniformity | FALSE (counterexample §2) |
| Primorial/highly-composite/single-prime sizes | PROVED (Mertens/PNT quoted) |
| $h_Q$ support, convolution $I=\sum h_Q(n)I_{\rm pl}(x/n)$ | PROVED |
| $\Psi=\Lambda$ exact for $X\le z$ | PROVED from quoted de Bruijn formula |
| Saias $\Psi-\Lambda$ superpolynomial error, $X\in[z,Y]$, $y=z$ | STANDARD-QUOTED; exact uniformity = G5 check |
| $E_{\rm conv}\ll xG_Q(1)(1+S_1)^3/\ell^3$ | CONDITIONAL on Saias quote |
| Signed moments of $h_Q$; $R_Q$ formula; primorial sharpness | PROVED |
| G2: $R_Q\ll(1+S_1)^2$, $M_k^{\rm abs}\ll G_Q(1+S_1)^{k+2}$ | DERIVABLE, not executed |
| G1: plain $\mathcal B_2^{\rm pl}=O(1)$ uniform + away identification | OPEN (jump term unverified) |
| $D_0,D_1$ exact; $\mathcal B_2^{\rm conv}$ explicit signed sum | PROVED identity given §3 |
| $\mathcal B_2^{\rm conv}=O((1+S_1)^4)$ | CONDITIONAL G1+G2 |
| $\mathcal B_2^{\rm conv}=c_2\rho''(u)+o((1+S_1)^2)$ outside layer | CONDITIONAL G1+G2 |
| G3: $\mathcal B_2^{\rm conv}=O((1+S_1)^2)$ in layer / $\tau$-representation | OPEN |
| G3$'$: local $f$-moment window bound | DERIVABLE, not executed |
| US2$''$ pointwise as stated in Directive 10 §7 | CONDITIONAL G1+G2+G3, not proved |
| Principal lemma / AVG-MAIN | CONDITIONAL additionally G3 or G3$'$, then Siegel–Walfisz |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, untouched |

**Final verdict: OBSTRUCTED at G1+G3 (with G2/G3$'$ derivable
bookkeeping and G5 a citation check).** The convolution
$\Lambda_Q^{\rm conv}$ is the correct $\Lambda_Q$ object:
$I-\Lambda_Q^{\rm conv}$ is negligible at far better than the
target relative remainder, $D_0,D_1$ are exact, $D_2$ is the
structured $c_2\rho''(u)$ outside a polylog-width layer, and the
entire remaining content of US2$''$ is signed control of the
explicit sum $\mathcal B_2^{\rm conv}$ in that layer — absolute
estimation loses exactly $R_Q\asymp S_1^2$ on primorial $Q$, and
no source located proves the signed bound or the plain jump-term
bound G1 in the form needed. Next execution, in order: verify G5
against Saias's statement; prove G2 extremal moments; extract G1
from de la Bretèche–Tenenbaum $U_2$ for $f\equiv1$ plus
$\Phi$-transfer; then G3 Fourier/$\tau$ representation or G3$'$
window moment. Until then US2$''$ must be quoted as CONDITIONAL,
never proved. No fixed-$N$ claim.
