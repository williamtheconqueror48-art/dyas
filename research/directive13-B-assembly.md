# DYAS Directive 13, Workstream B — AVG-MAIN assembly: exact conditional chain

Date: 14 December 2026. Sources: `directive05-pos.md` §6,
`directive06.md`, `directive06-missionA.md`,
`directive06-missionB.md`, `directive06-missionC.md`,
`directive07-us2.md`, `directive08-bivariate-audit.md`,
`directive08-bivariate-A.md`, `directive08-bivariate-B.md`,
`directive08-bivariate-C.md`, `directive10.md`,
`directive10-A-coefficients.md`, `directive10-B-remainder.md`,
`directive10-C-accumulation.md`.
Labels: PROVED / PROVED sketch (standard method, steps named) /
CONDITIONAL (modulo a named hypothesis) / DERIVABLE (adaptation
not executed) / OPEN / FALSE. No DERIVABLE or CONDITIONAL claim
is promoted. MIN, BIL-MAIN, BIL-TAIL, separation and Goldbach
remain unproved and are not implied by anything below.

## Verdict

**The conditional implication
(US2$''$ + LAYER) + standard theorems $\Rightarrow$ AVG-MAIN
is complete as an assembly, with error
$O(\log\log X/\log X)$ and ineffective threshold.**
Every accumulation, singular-series, character, large-modulus
and transfer step is either proved below, proved sketch by a
named standard method, or isolated in one of two named
hypotheses: US2$''$ (uniform-in-$Q$ smooth-squarefree expansion
with $\mathcal B_2$ layer term and relative remainder, for sharp
as well as smooth $\Phi$) and LAYER (localisation, or
$\tau$-integral coefficient structure, for
$\mathcal B_2-c_2\rho''(u)$). Neither hypothesis is proved in
the record or located in the literature as stated; both are
DERIVABLE by the $\Lambda_Q$ adaptation and unexecuted.
AVG-MAIN itself therefore remains CONDITIONAL, not proved.
The principal lemma, conditional on the same two hypotheses,
holds with the stronger error
$O_{\Phi,B}(Y(\log\log\log Y)^3/L^2)$, $L=\log Y$, beating the
Directive 05 target $O(Y\log\log Y/L^2)$ by
$\log\log Y/(\log\log\log Y)^3$. The AVG-MAIN rate is then set
not by the principal lemma but by the crude prime-density
factor $H/\log q=H/L\,(1+O(\log\log Y/L))$; refining it to
$O(1/L)$ needs a $\log(Y-m)$-weighted principal lemma not in
US2$''$ and is not claimed.

Two normalisation corrections to prior sketches are load-bearing
and recorded in §2: the block factor in the total average is
$2/X$, not $2/Y$ (the latter sums to a spurious $\ln2$), and
$m_0=\int\Phi=1/2$ exactly, with $c_EA_1=1$; any multiplicative
error in $D_0$'s local factors, $F'(0)=1-\ln2$, or $m_0$ scales
the limit proportionally and does not cancel.

## 1. Exact AVG-MAIN statement

$N$ even, $z_N=\lfloor N^{1/3}\rfloor$,
$B_0(N)=2^J\le\sqrt N<2^{J+1}$,
$\alpha_N(d_1)=1$ iff $d_1$ is $z_N$-smooth squarefree,
$$
S_{\rm main}(N)=\sum_{b'\le B_0(N)}\mu(b')\,
\#\{d_1:\alpha_N(d_1)=1,\ (d_1,b')=1,\
N/2\le b'd_1\le N-2,\ N-b'd_1\ {\rm prime}\},
$$
$$
W(N)=\frac{N}{\log^2N}\prod_{\substack{\ell\mid N\\\ell\ {\rm odd}}}
\frac{\ell-1}{\ell-2}.
$$

**AVG-MAIN [CONDITIONAL, §7].** As $X\to\infty$,
$$
\boxed{\;
\frac2X\sum_{\substack{X\le N\le2X\\N\ {\rm even}}}
\frac{S_{\rm main}(N)}{W(N)}
=-C_2(1-\ln2)+O\!\left(\frac{\log\log X}{\log X}\right)
\;}
$$
$C_2=\prod_{\ell>2}(1-(\ell-1)^{-2})\approx0.660162$,
$C_2(1-\ln2)\approx0.2025725$. The factor $2/X$ is
$1/\#\{N\in[X,2X]:N\ {\rm even}\}$ up to $O(1/X)$; it is not
$2/Y$ on a block at height $Y$ (§6). The implied constant and
the threshold $X_0$ are **ineffective**, solely through
Siegel–Walfisz for nonprincipal characters mod $d\le L^B$
(possible Siegel zero); every other input below is effective.
The statement permits an exceptional set containing any
specified $N$; with the unsigned bound
$|S_{\rm main}(N)/W(N)|=O(\log^2N)$ [DERIVABLE,
Brun–Titchmarsh, Directive 06 Mission C §2] it yields only
proportion $\gg(\log X)^{-2}$ of even $N$ with
$S_{\rm main}(N)\le-\tfrac{c_0}2W(N)$, $c_0=C_2(1-\ln2)$
[PROVED consequence]. It does not yield PROP, DENS-1, or any
fixed-$N$ sign; those need MAJ-C$^*$ / BIL-MAIN respectively
(Directive 08), strictly stronger inputs that US2$''$+LAYER do
not supply.

## 2. Frozen objects and exact normalisations

Partition $[X,2X]$ into blocks $[Y,Y+H]$, $H=Y/L^K$,
$L=\log Y$, $K$ a fixed large exponent chosen in §6
($K=10$ suffices for every bound below). On a block freeze
$z=Y^{1/3}$, $\ell=\log z=L/3$, $B_0=c_B\sqrt Y$,
$c_B\in(1/2,1]$ the dyadic value of $B_0(N)$ on the block
(bad blocks in §6). $\Phi$ is fixed, supported in $[1/2,1]$;
the application uses the sharp $\Phi=\mathbf1_{[1/2,1]}$,
$m_0:=\int\Phi=1/2$, $m_k=\int\Phi(t)(\log t)^kdt$
($m_1/m_0=\ln2-1$ sharp). Smooth $\Phi$ with $m_0=1/2$ gives
the same principal lemma but does **not** by itself give
AVG-MAIN: transferring a fixed smooth $\Phi$ to the sharp
interval $[N/2,N-2]$ in mean is exactly a principal lemma for
$\Phi-\mathbf1_{[1/2,1]}$. Hence US2$''$ is hypothesised below
for sharp $\Phi$ as well; if it is only available for smooth
$\Phi$, that transfer is an additional named gap
(SMOOTH-TRANS, §8), not a free step. Approximating the sharp
cutoff by $\Phi$ of transition width $\delta=L^{-K'}$ makes
$\Phi$ $Y$-dependent and the US2$''$ constant $K_\Phi$
deteriorate through $\Phi^{(r)}\ll\delta^{-r}$ at an unrecorded
rate; the limits may not be interchanged for free
(Directive 10-C §5).

For odd $d\le L^B$ ($B$ fixed, $B=10$ suffices in §6;
Directive 06's $B\ge14$ came from a cruder large-modulus
bound), the principal object is the Directive 06 §2 /
Directive 07 §1 reconstruction — the sources do not define
$C_d,\Phi,Y,B$, and the odd restriction is forced by the
factor check: omitting $(b'd_1,2)=1$ doubles the coefficient
[PROVED audit]:
$$
C_d(\Phi)=\sum_{\substack{b'\le B_0\\(b',2d)=1}}\mu(b')\,I(b';d),
\qquad
I(b';d)=\sum_{\substack{n\ z\text{-smooth sqfree}\\(n,2db')=1}}
\Phi\!\left(\frac{b'n}{Y}\right).
$$
Fix $b'$, $x=Y/b'$, $\alpha=\alpha_b=\log b'/L\in[0,1/2]$,
$u=\log x/\ell=3(1-\alpha)\in[3/2,3]$,
$Q=\{p:p\mid2db'\}$,
$S_1(Q)=\sum_{p\in Q,p\le z}\frac{\log p}{p+1}$,
$S_2,S_3$ as in Directive 10 §4,
$c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\frac{\ell}{\ell+1}$,
$F(\alpha)=\rho(3-3\alpha)$, $\rho$ Dickman.
Exact local factor [PROVED algebra, Directive 10 §2]:
$$
G_Q(1)=\prod_{p\le z}(1-p^{-2})\prod_{\substack{p\in Q\\p\le z}}
\frac p{p+1}
=\frac4{\pi^2}\prod_{\substack{p\mid b'd\\p\le z}}\frac p{p+1}
\Bigl(1+O\!\bigl(\tfrac1{z\log z}\bigr)\Bigr)
=c_E\!\!\prod_{\substack{\ell\mid b'\\\ell\le z}}
\frac{\ell}{\ell+1}\,(1+o(1)).
$$
The $4/\pi^2$ is $6/\pi^2$ (squarefree) $\times\,2/3$
($p=2$ forced); primes $p\mid b'$, $p>z$ are exactly irrelevant
to $I$ (at most one such $p$, since $b'\le\sqrt Y<z^2$).
Directive 10's proposed $\mathfrak S(b'd)=\prod_{p\mid b'd}
(1+1/p)^{-1}$ misses both constants and overstates the leading
term by $\pi^2/4$ [FALSE as a density]; using it downstream
breaks $c_EA_1=1$ and scales the AVG-MAIN limit by $\pi^2/4$.
Coefficients [PROVED algebra conditional on the model
expansion, Directive 10 §4], with
$g_1=c_{\rm sq}+S_1(Q)$,
$g_2=\tfrac12[g_1^2+c_{\rm sq}'-S_2(Q)]$,
$c_{\rm sq}=\sum_p\frac{2\log p}{p^2-1}$:
$$
\kappa_0=G_Q(1)m_0\rho(u),\qquad
\kappa_1=G_Q(1)\rho'(u)\bigl[m_1+m_0(\gamma+g_1)\bigr],
$$
$$
\kappa_2=G_Q(1)\rho''(u)\,c_2,\qquad
c_2=\tfrac{m_2}2+m_1(\gamma+g_1)+m_0(-\gamma_1+\gamma g_1+g_2),
\quad u\ne2,
$$
$I/x=\kappa_0+\kappa_1/\ell+\kappa_2/\ell^2+\cdots$.
$\ell$- versus $L$-normalisation: $I=xm_0[D_0+D_1/L+D_2/L^2+R]$
with $D_0=G_Q(1)\rho(u)$, $D_1=3\kappa_1/m_0$,
$D_2=9\kappa_2/m_0$; the $3,9$ are purely $\ell=L/3$ and
dropping them corrupts $D_1,D_2$ (though, §4, structured
$D_1,D_2$ errors cost only $O(Y/L^2)$ in $C_d$; $D_0$ errors
are fatal). Density is $\rho(u)$, not $-\rho'(u)$;
$-\rho'(3)=(1-\ln2)/3$ appears only after the $\mu(b')$ sum
differentiates $F$ at $\alpha=0$ (§4). Omitting the
Stieltjes density-derivative term loses $m_0\rho'(u)/\ell$
($\gamma-1$ for $\gamma$); double-counting $m_1\rho'(u)/\ell$
is the symmetric trap [PROVED algebra, Directive 10 §3].

## 3. The two hypotheses, stated in consumed form

**US2$''$ [DERIVABLE, not proved; Directive 10 §7].**
Uniformly for odd $d\le L^B$, $(b',2d)=1$, $b'\le\sqrt Y$,
$u\in[3/2,3]$, and $\Phi$ fixed smooth supported in $[1/2,1]$
**or** $\Phi=\mathbf1_{[1/2,1]}$:
$$
\frac{I(b';d)}x=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{G_Q(1)\,\mathcal B_2(u,\ell;\Phi,Q)}{\ell^2}
+O_\Phi\!\Bigl(\frac{G_Q(1)(1+S_1(Q))^3}{\ell^3}\Bigr),
$$
$\kappa_0,\kappa_1$ as §2; $\mathcal B_2=c_2\rho''(u)+
o((1+S_1)^2)$ for $|u-2|\ge\delta>0$ fixed,
$\mathcal B_2=O((1+S_1)^2)$ in the layer $|u-2|\lesssim1/\ell$,
one-sided limits $c_2/4$, $3c_2/4$ as $\ell(u-2)\to\mp\infty$
($\rho''(2^-)=1/4$, $\rho''(2^+)=3/4$ [PROVED]).
Equivalently $I=xm_0[D_0+D_1/L+D_2^{\mathcal B}/L^2+R]$,
$|R|\ll_\Phi D_0(1+S_1(Q))^3/L^3$,
$D_2^{\mathcal B}=9c_E\prod_{\ell\mid b',\ell\le z}
\frac{\ell}{\ell+1}\,\mathcal B_2/m_0$.
Directive 07's $\rho''_{\rm sm}$ ($\Phi$-average of $\rho''$)
is **not** $\mathcal B_2$: in the layer $\mathcal B_2$ depends
on the whole Mellin factor
$\widehat\Phi(1+i\tau)$, $G_Q(1+i\tau)/G_Q(1)$,
$\delta\zeta(1+i\tau)$, $\tau=O(1)$, beyond Taylor data
[formal Mellin, Directive 10-A §6]; US2$'$ as literally stated
in Directive 07 §4 is therefore not established in the layer,
and US2 with absolute remainder $O(\log\log Y/L^3)$ is FALSE
(primorial $b'$ forces $\asymp(\log\log Y)^2/L^3$;
Directive 07 §4, Directive 10 §5, conditional on the
third-order structured expansion). Execution of US2$''$
requires the uniform-in-$Q$ $\Lambda_Q$ adaptation of
de Bruijn–Saias, or de la Bretèche–Tenenbaum friable
Selberg–Delange class membership for
$f_Q(n)=\mu^2(n)\mathbf1_{(n,Q)=1}$ with $Q$-independent
parameters plus boundary/$\Phi$ transfer; the audit evidence
is against fixed class parameters
($a_2(f_Q)\asymp\log\log Y$ primorial) and no located theorem
proves US2$''$ as stated (Directive 07 §2, Directive 10 §5).

**LAYER [OPEN/DERIVABLE, not executed].** One of the following
holds uniformly in $d\le L^B$, $b'\le B_0$, $(b',2d)=1$:
(a) *localisation*:
$|\mathcal B_2(u,\ell;\Phi,Q)-c_2\rho''(u)|
\ll(1+S_1(Q))^2(1+\ell|u-2|)^{-A}$ for some fixed $A>1$
($\rho''(2)$ either one-sided value); or
(b) *$\tau$-integral coefficient structure*:
$\mathcal B_2$ is an integral over $\tau$ of marking-weight
multiplicative functions of $b'$ (weights
$(1+1/p)/(1+p^{-1-i\tau})=1+O(1/p)$) against a kernel
integrable uniformly in $Y,d$, so the coefficient-class lemma
of §4 applies to the $D_2^{\mathcal B}$ term directly.
US2$''$ alone, which controls $\mathcal B_2$ only at fixed
distance from $u=2$ and by size in the layer, does not imply
either: a priori
$\mathcal B_2-c_2\rho''$ could be $\Theta((1+S_1)^2)$ on an
$\alpha$-interval of fixed width, whose absolute accumulation
is $\Theta(Y/L)$, main-term size. LAYER is exactly the
missing uniformity; §4 shows (a) suffices by a restricted
$f$-moment and (b) suffices by pole gain, both with margin.

What does **not** need hypothesizing: the coefficient-class
lemma and $f$-moment (§4, PROVED sketch / elementary), the
singular series (§5, PROVED), Siegel–Walfisz and
Brun–Titchmarsh [PROVED lit.], and the transfer bounds (§6,
PROVED sketch from unsigned divisor bounds + BT). Their
sketches are assembled below at the precision consumed; full
formalisation is routine but lengthy and is not claimed as
already written in the record.

## 4. Accumulation through the Möbius-weighted $b'$ sum

Exact regrouping [PROVED]: with
$a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\frac{\ell}{\ell+1}$
for $(b',2d)=1$, else $0$, and $x=Y/b'$,
$$
C_d(\Phi)=Ym_0c_E\sum_{b'\le B_0}\frac{a(b')}{b'}
\Bigl[F(\alpha)-\frac{F'(\alpha)[S_1(Q)+c_{\rm sq}
+\gamma+m_1/m_0]}L
+\frac{9\,\mathcal B_2/m_0}{L^2}\Bigr]
+Ym_0\sum_{b'\le B_0}\frac{\mu(b')R(b')}{b'},
$$
using $3\rho'(u)=-F'(\alpha)$, $9\rho''(u)=F''(\alpha)$
($\alpha\ne1/3$). Main term $\Theta(Y/L)$; target error
$O(Y\log\log Y/L^2)$; $o(Y/L^2)$ is not required and is
generically false (genuine $\Theta(Y/L^2)$ second term).

**Möbius pole gain [PROVED sketch].**
$A(w)=\sum a(b')b'^{-w}=\zeta(w)^{-1}H_z(w)$,
$H_z,H_z'=O(\log\log\log Y)$ in the de la Vallée Poussin
zero-free region uniformly in odd $d\le L^B$ (worst case $d$
primorial), $A(1)=0$,
$A_1:=A'(1)=\frac{\pi^2}6\prod_{\ell\mid2d}\frac{\ell+1}{\ell}
(1+O(1/(z\log z)))$, and
$$
\boxed{c_EA_1=1}\qquad\text{[PROVED arithmetic].}
$$
Coefficient-class lemma, widened marking form: for $P$ a
polynomial in additive sums $\sum_{p\mid b'}w_p$,
$w_p=O((\log p)^k/p)$ (this widening is essential: $D_2$
contains $S_2\asymp(\log\log Y)^2/2$ primorial, outside
Directive 06's stated class $\sum O((\log\ell)^k/\ell^k)$;
Directive 10-A §7), and $G$ of bounded variation on
$[0,1/2]$,
$$
\sum_{b'\le B_0}\frac{a(b')}{b'}P(b')G(\alpha_b)
=O\!\Bigl(\frac{(\log\log\log Y)^{A_P}}L\Bigr),
$$
and if $G$ is $C^1$ near $0$ the sum is
$-H_P(1)G'(0)/L+O((\log\log\log Y)^{A_P}/L^2)$,
$H_P(1)=A_1\cdot O((\log\log\log Y)^{\deg P})$ from the
$d$-part of $P$. Proof sketch: marking derivatives give
Dirichlet series $\zeta(w)^{-1}H_P(w)$,
$H_P,H_P'=O((\log\log\log Y)^{A_P})$ in the zero-free region
(local ratio $1+O(w_p/p)$ summable); Perron gives
$S_{0,P}(x):=\sum_{b'\le x}a(b')P(b')/b'
\ll(\log\log\log Y)^{A_P}e^{-c\sqrt{\log x}}$ and
$S_{1,P}(x)+H_P(1)$ likewise; partial summation against $G$
costs $\int_0^{1/L}|dG|=O(1/L)$ near $\alpha=0$ (small $b'$,
where $S_{0,P}$ is not small) and
$\int_{1/L}^{1/2}e^{-c\sqrt{tL}}|dG|=O(1/L)$ beyond; a jump of
$G$ at $\alpha=1/3$ contributes
$S_{0,P}(Y^{1/3})\cdot{\rm jump}=O(e^{-c\sqrt L})$.
In particular the sharp cutoff $b'\le B_0=c_B\sqrt Y$
contributes **no** $1/L$ boundary term
($F(1/2)S_0(B_0)=O(e^{-c\sqrt L})$; dyadic fuzz $c_B$ is
invisible in $C_d$), and the shorthand
$-(\log X)^{-1}\int f'$ in `bilinear-main-structure.md` §6 is
wrong: the coefficient is $-f'(0)/L$ (test $f\equiv1$:
$o(1/L)$; $f(\alpha)=\alpha$: $-A_1/L$) [PROVED].

**$D_0$ term = main term.** $F(0)=\rho(3)$ cancels by the
pole; $F'(0)=-3\rho'(3)=1-\ln2$ since $\rho(2)=1-\ln2$ and
$3\rho'(3)=-\rho(2)$ [PROVED]. Hence
$$
Ym_0c_E\sum\frac{a(b')}{b'}F(\alpha_b)
=-(1-\ln2)m_0\frac YL+O\!\Bigl(\frac{Y\log\log\log Y}{L^2}\Bigr).
$$
The main term is a derivative phenomenon: $\rho(3)$ cancels,
$\rho'(3)$ *is* the main term. Multiplicative errors do not
cancel [PROVED arithmetic, Directive 10-C §4]: omitting
$\prod_{\ell\mid b'}\ell/(\ell+1)$ gives $c_EA_1=8/\pi^2$ at
$d=1$; omitting the odd restriction doubles; $m_0=1/2+\varepsilon$
scales the AVG-MAIN limit by $1+2\varepsilon$; $\Phi$-shape
errors at fixed $m_0$ enter only $D_1,D_2$ and cost
$O(Y/L^2)$.

**$D_1,D_2$ structured terms.** $D_1/L$: prefactor $1/L$
times pole gain $1/L$, $P$ linear in $S_1$:
$O(Y\log\log\log Y/L^2)$. $D_2^{\mathcal B}/L^2$ outside the
layer: $\mathcal B_2=c_2\rho''(u)$, $c_2$ quadratic marking
polynomial, $G=F''$ BV with jump at $\alpha=1/3$:
$O(Y(\log\log\log Y)^2/L^3)$. Wrong structured coefficients
in $D_1,D_2$ (wrong $c_{\rm sq},\gamma,h_1,h_2$, wrong
$\rho'/\rho$ profile) cost the same; unstructured pointwise
bounds on $D_j$ do not cancel and lose $\asymp L$
(counterexample $E_0=\varepsilon D_0\mu(b')$ aligns signs and
accumulates to $\asymp\varepsilon YL$ [PROVED]; structure of
$D_1,D_2$ is a hypothesis with content, supplied by US2$''$).

**Layer term under LAYER(a): restricted $f$-moment
[elementary].** Write
$f(b')=b'^{-1}\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)\le1/b'$.
For any fixed $j$ and any log-width interval
$\log b'\in[t-1,t+1]$,
$\sum f(b')(1+S_1(b'))^j=O_j(1)$: expand
$(1+S_1)^j$ into tuples $p_1,\dots,p_j\mid b'$ with weights
$w_p=\log p/(p+1)$; $\sum_{b'\in{\rm interval},\,m\mid b'}1/b'
\le C/m$ (harmonic sum over a multiplicative interval of
bounded ratio), $m={\rm lcm}(p_i)$; and
$\sum_{p_1,\dots,p_j}w_{p_1}\cdots w_{p_j}/{\rm lcm}(p_i)$
converges (diagonal and mixed cases factor through
$\sum_p w_p^r/p<\infty$, $r\ge1$, since $w_p\sim\log p/p$).
Under LAYER(a) the layer difference is
$\ll(1+S_1(Q))^2(1+\ell|u-2|)^{-A}$, i.e. log-width
$|{\log b'}-L/3|\lesssim1$ up to the decaying tail; summing the
restricted moment against $(1+|t|)^{-A}$, $A>1$, gives
$\sum_{b'}f(b')|\mathcal B_2-c_2\rho''|=O((\log\log\log Y)^2)$
(the $d$-part of $S_1(Q)$), hence layer contribution
$O(Y(\log\log\log Y)^2/L^2)$ — inside the principal error
below, with no $\mu$-cancellation needed. This sharpens
Directive 10's "absolute summation too weak by $\asymp L$",
which used the global moment; the restricted moment is
$O(1)$, not $O(L)$. Under LAYER(b) instead, pole gain gives
$O(Y(\log\log\log Y)^2/L^3)$. Either route closes.

**Remainder: $f$-moment [elementary].** Globally
$\sum_{b'\le B_0}f(b')(1+S_1(b'))^3\ll L$: same tuple expansion,
$\sum_{b'\le B_0,m\mid b'}1/b'\le(\log B_0+O(1))/m$, tuple sum
convergent as above; $(b',2d)=1$ only reduces the sum, and
$S_1(Q)=S_1(b')+S_1(E)$, $S_1(E)=O_B(\log\log\log Y)$ for
$d\le L^B$ [PROVED, primorial $d$]. (Directive 07/10-C derive
the same bound by marking/Selberg–Delange; the tuple argument
is elementary and uniform in $d,z$.) Hence US2$''$ remainder
accumulates, discarding $\mu$ legitimately, to
$$
\Bigl|Ym_0\sum\frac{\mu(b')R(b')}{b'}\Bigr|
\ll_\Phi\frac{Y}{L^3}(1+S_1(E))^3
\sum f(b')(1+S_1(b'))^3
\ll_B\frac{Y(\log\log\log Y)^3}{L^2}.
$$
Contrast [PROVED arithmetic]: absolute remainder
$O(\log\log Y/L^3)$ would accumulate via
$\sum_{b'\le B_0}1/b'=L/2+O(1)$ to exactly
$O(Y\log\log Y/L^2)$, zero margin, but the hypothesis is
FALSE; true worst pointwise scale $O((\log\log Y)^2/L^3)$
accumulates absolutely to $O(Y(\log\log Y)^2/L^2)$ (limit
yes, rate short by $\log\log Y$); HT relative $O(1/L)$
unstructured accumulates to $O(Y)$, useless. Each missing
power of $L$ in the bracket remainder costs exactly one power
after accumulation; the harmonic/$f$ sum is $\Theta(L)$.

**Principal lemma [CONDITIONAL on US2$''$+LAYER].**
Uniformly for odd $d\le L^B$,
$$
\boxed{\;
C_d(\Phi)=-(1-\ln2)\,m_0\,\frac YL
+O_{\Phi,B}\!\Bigl(\frac{Y(\log\log\log Y)^3}{L^2}\Bigr)
\;}
$$
effective (no Siegel–Walfisz at this stage). With
$m_0=1/2$: $C_d=-(1-\ln2)Y/(2L)+$ error. Converse false:
$C_d$ does not imply the pointwise expansion.

## 5. Singular series $C_2$ [PROVED]

Exact identity, no approximation:
$\prod_{\ell\mid N,\ell\ {\rm odd}}\frac{\ell-2}{\ell-1}
=\prod_{\ell\mid N,\ell\ {\rm odd}}(1-\frac1{\ell-1})
=\sum_{d\mid N,\,d\ {\rm odd\ sqfree}}\frac{\mu(d)}{\phi(d)}$,
so
$$
\frac1{W(N)}=\frac{\log^2N}{N}
\sum_{\substack{d\mid N\\d\ {\rm odd\ sqfree}}}\frac{\mu(d)}{\phi(d)}.
$$
Character detection of $d\mid m+q$ ($(m,d)=1$) contributes a
further $1/\phi(d)$ (§6), giving weight $\mu(d)/\phi(d)^2$,
and
$$
\sum_{d\ {\rm odd}}\frac{\mu(d)}{\phi(d)^2}
=\prod_{\ell>2}\Bigl(1-\frac1{(\ell-1)^2}\Bigr)=C_2,
\qquad
\sum_{d>L^B}\frac{|\mu(d)|}{\phi(d)^2}
\ll\frac{(\log\log\log Y)^2}{L^B}
$$
[PROVED: Euler product; $\phi(d)\gg d/\log\log d$].
This $C_2$ is the AVG-MAIN principal-$d$ singular series. It
must not be conflated with the circle-method singular series
$\sum_q\mu(q)^2\phi(q)^{-2}c_q(N)
=2C_2\prod_{\ell\mid N,\ell\ {\rm odd}}\frac{\ell-1}{\ell-2}$
(even $N$), where the $q=1$ arc alone gives only
$gX/(2\log^2X)$, $g=-(1-\ln2)$ (Directive 08-B §5); the two
routes agree on $-c_0W(N)$ only after the full series and the
profile factor $1/2$ are both included. Rough-prime reading:
at $\ell\le z$ the coefficient local factor
$1+\ell^{-s}-\ell^{-s-w}$ equals $1$ at $(s,w)=(1,0)$ (exact
truncation cancellation, $\ell\mid m$ carries $o(1)$ of the
mean); the sign is $\ln2<1$ via $\rho(2)=1-\ln2$.

## 6. Block assembly: principal, nonprincipal, large modulus, transfer

Fix $K=B=10$ (any fixed $K\ge5$, $B\ge6$ works; constants
depend on them). On each block replace $S_{\rm main}(N)$ by
the frozen model
$A_*(N)=\sum_m c_*(m)\mathbf1_{[1/2,1]}(m/Y)
\mathbf1_{N-m\ {\rm prime}}$,
$c_*(m)=\mu(t)M_s(B_0/t)$ for squarefree $m=st$ ($s$
$z$-smooth, $t$ $z$-rough), $0$ otherwise [PROVED $t$-split,
Directive 05 §1; $|c_*(m)|\le\tau(m)$], equivalently the
$b',d_1$ sum defining $C_d$ without the $(m,2d)=1$ restriction.
Transfer errors, all in mean over the block and summed over
blocks, using $\sum_{m\le Y}\tau(m)\ll YL$,
$\sum_{m\in{\rm interval\ length\ }H}\tau(m)\ll HL+\sqrt Y$
(pair $d\mid m$ with $d\le\sqrt Y$), prime counts in length-$H$
intervals $\ll H/L$ [Brun–Titchmarsh, PROVED lit.], and
$\sup_N|S_{\rm main}(N)/W(N)|=O(L^2)$ [DERIVABLE, BT applied
per $b'$ residue class, Directive 06 Mission C §2]:

- *$B_0$ jump:* $B_0(N)$ dyadic jumps at most once in
  $[X,2X]$; bad-block proportion $L^{-K}$, cost
  $O(L^{2-K})$ in the average.
- *$z$ freezing:* $c_N(m)-c_*(m)\ne0$ only if $m$ has a prime
  factor in $(z,z_N]$, $|c_N-c_*|\le\tau(m)$;
  $\sum_{p\in(z,z_N]}1/p\ll L^{-K-1}$ since
  $z_N/z=1+O(L^{-K})$; $\sum_m|c_N-c_*|\ll YL^{-K}$; swapping
  $(m,q)$ pairs, mean cost $O(L^{1-K})$.
- *Interval endpoints:* $[N/2,N-2]$ vs $[Y/2,Y]$ differ on
  $m$-strips of width $O(H)$; $\sum_{\rm strip}\tau(m)\ll HL$,
  $q$-count per $m$ $\ll H/L$; total cost $O(L^{1-K})$.
  $q=2$ ($m$ even) is one term $O(\tau(N))$ per $N$,
  negligible; for odd prime $q$ and even $N$, $m$ is odd,
  forcing $(m,2)=1$ as in $C_d$.
- *$1/W$ freezing:* $\log^2N/N=(L^2/Y)(1+O(L^{-K}))$ on the
  block; against $\sup|S_{\rm main}/W|=O(L^2)$, cost
  $O(L^{2-K})$.

Total transfer $O(L^{2-K})=O(L^{-8})$. These are PROVED
sketches from the named unsigned bounds; Directive 08-B §6's
$L^2$-transfer table (for PROP/DENS-1) is stronger than needed
here — AVG-MAIN consumes mean transfer only, and the
$K,B,B'$ parameter loop there does not arise.

Now expand $1/W(N)$ exactly (§5), swap $(d,m,q)$,
$N=m+q\in[Y,Y+H]$, $q$ prime, $m$ odd,
$\Phi=\mathbf1_{[1/2,1]}(m/Y)$. Separate first the small-$q$
strip $m>Y-Y/L^6$ (so $q<Y/L^6+H$):
$\sum_{\rm strip}|c_*(m)|\ll Y/L^5$, $q$-count $\ll H/L$,
weight after detection $\sum_{d\le L^B}|\mu(d)|/\phi(d)
\ll\log\log Y$ (summing over all $\chi\bmod d$);
total contribution $O(L^{-4}\log\log Y)$. Henceforth
$q\in[Y/L^6,\,Y/2+H]$, $\log q=L+O(\log\log Y)$.
Diagonal $(m,d)>1$ with $d\mid m+q$ forces a prime
$\ell\mid d$, $\ell\mid q$, i.e. $q=\ell\le L^B$ for
$d\le L^B$, excluded by $q\ge Y/L^6$; diagonal is thereby
removed before character detection, not absorbed into the
singular series [PROVED]. For $d\le L^B$, $(m,d)=1$:
$\mathbf1_{d\mid m+q}
=\frac1{\phi(d)}\sum_{\chi\bmod d}\chi(q)\bar\chi(-m)$.

**Principal $\chi=\chi_0$.** Weight $\mu(d)/\phi(d)^2$;
$m$-sum is exactly $C_d(\Phi)$; $q$-sum per $m$ is
$\pi(Y+H-m)-\pi(Y-m)$ (excluding $q\mid d$, vacuous here)
$=H/\log(Y-m)\,(1+O(1/L+L^{6-K}))
=H/L\,(1+O(\log\log Y/L))$ uniformly in the retained range,
by classical PNT $\psi(x+H)-\psi(x)=H+O(xe^{-c\sqrt{\log x}})$
[effective; $H=Y/L^K$, $x\ge Y/L^6$] and partial summation
$\theta\to\pi$. Contribution to the total average
$\frac2X\sum_{\rm blocks}\sum_{N\in{\rm block,even}}$:
$$
\sum_{\rm blocks}\frac2X\cdot\frac{L^2}{Y}
\Bigl(\sum_{d\le L^B}\frac{\mu(d)}{\phi(d)^2}\Bigr)
\Bigl(-(1-\ln2)\frac{Y}{2L}
+O\!\Bigl(\frac{Y(\log\log\log Y)^3}{L^2}\Bigr)\Bigr)
\frac HL\Bigl(1+O\!\Bigl(\frac{\log\log Y}{L}\Bigr)\Bigr).
$$
**Normalisation audit [PROVED arithmetic].** The prefactor
is $2/X$ (global even-count), not $2/Y$: per block the main
term is $-c_0H/X$, and $\sum_{\rm blocks}H=X$ gives $-c_0$.
Directive 06 Mission A §7 and Directive 10-C §6 write $2/Y$
and $-c_0H/Y$; summed over blocks $\sum H/Y\to\ln2$, a
spurious factor that must be corrected wherever quoted (error
orders there are unaffected). With $2/X$: principal
contribution $=-C_2(1-\ln2)+O(\log\log X/\log X)
+O((\log\log\log X)^3/\log X)$, the first error from
$H/\log q$ vs $H/L$, the second from the principal lemma
(error propagation: uniform $C_d$ error $E_C$ contributes
$O(LE_C/Y)$ to the average [PROVED arithmetic]).
$m_0=1/2$ is already in $-(1-\ln2)Y/(2L)$; dropping it
doubles the limit.

**Nonprincipal $\chi\ne\chi_0$, $d\le L^B$
[Siegel–Walfisz, ineffective].** Bound by
$\sum_m|c_*(m)|\Phi\ll YL$ times
$\max_m|\sum_{q\in[Y-m,Y+H-m],\,q\ {\rm prime}}\chi(q)|$.
Siegel–Walfisz: $\psi(x,\chi)\ll_B xe^{-c_B\sqrt{\log x}}$
for conductor $\le d\le L^B=(\log Y)^B$, $c_B$ and threshold
ineffective (Siegel zero, real $\chi$ only); interval
difference at $x\ge Y/L^6$ is $\ll Ye^{-c\sqrt L}$,
$\theta\to\pi$ partial summation divides by $\log x\asymp L$,
prime powers $O(\sqrt Y\log Y)$ absorbed. Total over
$d,\chi$ (weight $\sum_{d\le L^B}\phi(d)|\mu(d)|/\phi(d)^2
=\sum_d|\mu(d)|/\phi(d)\ll\log\log Y$, as in
Directive 06 §7), blocks ($L^K$ of them) and prefactors:
$\ll L^{K+3}(\log\log Y)e^{-c\sqrt L}$, negligible. This is the **sole**
ineffectivity in AVG-MAIN: $X_0$ and the implied constant
depend ineffectively on $B$ through a possible exceptional
zero $\beta$ of a real $L(s,\chi)$, $d\le L^B$. No
Siegel–Walfisz input enters $C_d$, US2$''$, or LAYER.

**Large modulus $d>L^B$ [elementary].** No character
expansion. For fixed $N$,
$\sum_{d\mid N,d>L^B}|\mu(d)|/\phi(d)
\le L^{-B}\bigl(\max_{d\mid N}d/\phi(d)\bigr)
\sum_{d\mid N}1/d
\ll L^{-B}(\log\log Y)^2$
($d/\phi(d)=\prod_{\ell\mid d}\ell/(\ell-1)$,
$\sum_{d\mid N}1/d=\prod_{\ell\mid N}(1+1/\ell)$, both
$O(\log\log Y)$ worst case primorial $N$ [PROVED, Mertens]).
And $\sum_{X\le N\le2X}|S_{\rm main}(N)|
\le\sum_m\tau(m)\,\pi(2X)\ll X^2$ by swapping $(m,q)$ pairs
($|c_N(m)|\le\tau(m)$ uniformly in the freezing). Hence
large-modulus contribution
$\ll\frac2X\cdot\frac{L^2}{X}\cdot X^2L^{-B}(\log\log Y)^2
=L^{2-B}(\log\log Y)^2=O(L^{-8}(\log\log Y)^2)$ at $B=10$.
This replaces Directive 05/06's Parseval/large-sieve and
Cauchy bounds ($B\ge14$, $O(L^{-9})$) with an elementary
argument at the precision consumed; no large-sieve input is
needed for AVG-MAIN (it is needed for VAR-MAIN/DENS-1,
Directive 08-B §8, a different statement).

**Error budget** (contribution to
$\frac2X\sum S_{\rm main}/W$):

| source | size | status |
|---|---|---|
| principal main term | $-C_2(1-\ln2)$ | CONDITIONAL US2$''$+LAYER |
| prime density $H/\log q$ vs $H/L$ | $O(\log\log X/\log X)$ | PROVED (PNT) |
| principal lemma error | $O((\log\log\log X)^3/\log X)$ | CONDITIONAL |
| singular tail $d>L^B$ | $O((\log\log\log X)^2/L^B)$ | PROVED |
| nonprincipal $d\le L^B$ | $L^{K+3}e^{-c\sqrt L}$ | SW, ineffective |
| large modulus $d>L^B$ | $L^{2-B}(\log\log Y)^2$ | PROVED elementary |
| small-$q$ strip, diagonal, $q=2$ | $O(L^{-4}\log\log Y)$ | PROVED |
| transfer: freezing, endpoints, $1/W$ | $O(L^{2-K})$ | PROVED sketch (BT) |

Total $O(\log\log X/\log X)$, ineffective threshold. The
rate is order-optimal for this assembly: the
$\log\log Y/L$ prime-density loss is genuine at crude
uniformity, and the refined drift is $\Theta(1/\log N)$
(Directive 05 §6, Directive 08-B §1 centring warning), so
$o(1/\log X)$ about the constant $-c_0$ is heuristically
false without a refined centre $m(N)$.

## 7. Exact conditional chain

$$
\text{US2}''\ (\text{sharp}+\text{smooth }\Phi,\ \mathcal B_2,\
\text{relative remainder})
\ +\ \text{LAYER}
\ \xrightarrow[\text{§4}]{\text{pole gain }+\ f\text{-moment}}\
\text{principal lemma}
$$
$$
\xrightarrow[\text{§§5--6}]{C_2\ +\ \text{SW (ineffective)}\
+\ \text{BT/PNT}\ +\ \text{transfer}}\
\text{AVG-MAIN},\quad
\text{error }O(\log\log X/\log X).
$$
If US2$''$+LAYER hold, AVG-MAIN follows with no further
analytic input beyond the named standard theorems and the
sketched lemmas of §§4, 6. Nothing else follows: not PROP or
DENS-1 (need MAJ-C$^*$: uniform $S_\chi(\beta)$ for
nonprincipal $\chi\bmod q\le(\log X)^{B'}$, additive twist
$\beta$, non-unit and prime-power classes, weighted-$L^2$
form; US2$''$ is principal-character, $\beta=0$,
exclusion-set only [OPEN, Directive 08-B §7]); not
BIL-MAIN/MIN (need a parity-sensitive fixed-$N$ input false
in the Type-I twist countermodel
$\mathscr L'/W=+0.9152$ [OPEN]); not an effective threshold
(Siegel–Walfisz). Averaging supplies exactly the cancellation
fixed $N$ lacks, and the exceptional set may contain any
specified $N$; citing AVG-MAIN toward uniformity needs
sup-deviation transfer of EQUIVALENT-TO-MIN strength
[PROVED logic, prior DYAS].

## 8. What remains unexecuted — precise named gaps

1. **US2$''$ execution.** Uniform-in-$Q$ $\Lambda_Q$
   adaptation (de Bruijn–Saias with squarefree weight,
   exclusion set $Q(b',d)$, $\Phi$ weight incl. sharp
   endpoints, second order, relative remainder
   $O(G_Q(1)(1+S_1)^3/\ell^3)$), or de la Bretèche–Tenenbaum
   class membership for $f_Q$ with $Q$-independent parameters
   (evidence against, §3) plus $u=2,3$ boundary and $\Phi$
   transfer. Literature as stated gives plain $\Psi$,
   relative $O(1/\ell)$, no squarefree/$Q$/$\Phi$/second
   order — short by $\asymp L^2/\log\log Y$ after absolute
   summation [PROVED arithmetic]. This is the main gap.
2. **LAYER.** Localisation of
   $\mathcal B_2-c_2\rho''(u)$ at scale $\ell|u-2|$, or its
   $\tau$-integral coefficient structure with uniform kernel
   integrability. Formal Mellin identifies the kernel;
   execution OPEN. (Given LAYER(a), accumulation is
   elementary restricted-moment, §4.)
3. **SMOOTH-TRANS (only if US2$''$ is smooth-$\Phi$ only).**
   Mean transfer from fixed smooth $\Phi$, $m_0=1/2$, to the
   sharp interval; equivalent to a principal lemma for
   $\Phi-\mathbf1_{[1/2,1]}$. Avoided by hypothesising
   US2$''$ for sharp $\Phi$; sharp endpoint expansion
   ($\Psi_Q(x)-\Psi_Q(x/2)$) is part of gap 1.
4. **Sketch formalisation.** Coefficient-class lemma
   (marking Perron, widened weights), $\sup|S_{\rm main}/W|
   =O(L^2)$ via BT, transfer bounds §6: PROVED sketches by
   named standard methods, assembled at consumed precision,
   not written out in full in the record. No new idea is
   needed; length is the cost.
5. **Ineffectivity.** Siegel–Walfisz threshold/constant for
   nonprincipal $\chi$, $d\le L^B$. Irremovable by this route;
   AVG-MAIN as stated is ineffective. (Principal prime
   density and $C_d$ are effective.)
6. **Rate refinement (not claimed).** $O(1/\log X)$ error or
   refined centre $m(N)$ needs a $\log(Y-m)$-weighted
   principal lemma (singular weight at $m=Y$) beyond US2$''$.

No other gap was found in the assembly: accumulation loses
exactly the forced harmonic factor $L$, paid by US2$''$'s
$L^{-3}$ relative remainder with margin
$\log\log Y/(\log\log\log Y)^3$ at principal-lemma level;
singular series, nonprincipal and large-modulus terms are
negligible or exact; transfer is $O(L^{2-K})$.

## 9. Ledger

| claim | label |
|---|---|
| AVG-MAIN statement §1, error $O(\log\log X/\log X)$ | CONDITIONAL on US2$''$+LAYER+SW |
| $C_d,\Phi$ reconstruction; odd restriction forced; $m_0=1/2$ | RECONSTRUCTION / PROVED audit |
| $G_Q(1)=\frac4{\pi^2}\prod_{p\mid b'd,p\le z}\frac p{p+1}(1+o(1))$; $\mathfrak S(b'd)$ density | PROVED algebra / FALSE ($\pi^2/4$) |
| $\kappa_0,\kappa_1,\kappa_2$ ($u\ne2$); $\ell$ vs $L$ factors $3,9$ | PROVED algebra cond. on expansion |
| US2 absolute remainder $O(\log\log Y/L^3)$ | FALSE (primorial, $u=2$) |
| US2$''$ uniform expansion, $\mathcal B_2$ layer term | DERIVABLE, not executed |
| LAYER localisation / $\tau$-structure | OPEN/DERIVABLE, not executed |
| $c_EA_1=1$; $F'(0)=1-\ln2$; $\rho'(3)=-(1-\ln2)/3$ | PROVED |
| pole gain, coefficient-class (widened marking) | PROVED sketch |
| $f$-moment $\sum f(1+S_1)^3\ll L$; restricted moment $O(1)$ | PROVED elementary (§4) |
| principal lemma, error $O(Y(\log\log\log Y)^3/L^2)$ | CONDITIONAL US2$''$+LAYER, effective |
| $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2=C_2$; $1/W$ expansion exact | PROVED |
| block factor $2/X$ (not $2/Y$; $\ln2$ correction) | PROVED arithmetic |
| principal assembly, prime density $H/L(1+O(\log\log Y/L))$ | CONDITIONAL + PNT effective |
| nonprincipal $d\le L^B$ negligible | Siegel–Walfisz, ineffective |
| large modulus $d>L^B$ negligible, $B\ge6$ | PROVED elementary |
| transfer freezing/endpoints $O(L^{2-K})$ | PROVED sketch (BT) |
| PROP / DENS-1 | OPEN, CONDITIONAL on MAJ-C$^*$ |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, unproved |

**Stop point.** The assembly is closed conditional on
US2$''$+LAYER; the remaining work is executing the
uniform-in-$Q$ expansion and the $\mathcal B_2$ layer —
an averaged-theorem input only. No density-one, uniform,
effective-threshold, or MIN claim is asserted, and no
DERIVABLE label above is promoted to PROVED.
