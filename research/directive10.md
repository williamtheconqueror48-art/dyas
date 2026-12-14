# DYAS Directive 10 — US2-Uniform: formulation audit, coefficients, feasibility

Date: 14 December 2026. Workstreams:
[A coefficients](directive10-A-coefficients.md),
[B remainder](directive10-B-remainder.md),
[C accumulation](directive10-C-accumulation.md).
Sources: `directive05-pos.md` §6, `directive06-missionA.md`,
`directive07-us2.md`, `directive08-bivariate-B.md`.
No AVG-MAIN, BIL-MAIN, MIN or Goldbach assumed.
Labels: PROVED / DERIVABLE (standard method, adaptation not executed
here or in sources) / CONDITIONAL / FALSE / OPEN. DERIVABLE is never
promoted to PROVED.

## Verdict: FALSIFIED as stated; reformulated form CONDITIONAL

The proposed Theorem US2-Uniform,

$$
I(b';d)=x\,\mathfrak S(b'd)\Bigl[\kappa_0(u)+
\frac{\kappa_1(u)+\mathcal E_1}{\log z}+
\frac{\kappa_2(u)+\mathcal E_2}{\log^2z}\Bigr]
+O_B\!\Bigl(\frac{x\log\log Y}{\log^3Y}\Bigr),
$$

$\mathfrak S(m)=\prod_{p\mid m}(1+1/p)^{-1}$,
$\mathcal E_j\ll\sum_{p\mid b'd}(\log p)/p$, $\kappa_j$ smooth,
is **false in every reading that carries content**, for four
independent reasons (details §§2–5):

1. **Local factor wrong.** $\mathfrak S(b'd)$ is not the squarefree
   local density: it misses $6/\pi^2$ and the forced $p=2$ factor
   $2/3$, and spuriously includes $p\mid b'$, $p>z$. With
   $\kappa_0\propto m_0\rho(u)$ as intended it overstates the
   leading term by $\pi^2/4\approx2.467$ [PROVED algebra modulo the
   DERIVABLE leading asymptotic]. Absorbing $4/\pi^2$ into
   $\kappa_0$ rescues the number but not the claim that
   $\mathfrak S$ is the density, and breaks the $c_EA_1=1$
   cancellation bookkeeping if used downstream (§6).
2. **$\mathcal E_2$ bound wrong power.** Canonically
   $\mathcal E_1=\Theta(S_1)$ but $\mathcal E_2=\Theta(S_1^2)$ on
   primorial $b'$ ($S_1\sim\log\log Y$), and
   $\Theta((\log p)^2/p)$ for a single large prime $p\mid b'd$;
   $\sum_{p\mid b'd}(\log p)/p$ bounds neither [DERIVABLE
   coefficients §4, PROVED sizes].
3. **Remainder too small by $\log\log Y$.** Primorial $b'$ forces a
   cubic term $\Theta(x(\log\log Y)^2/L^3)$, $L=\log Y$, against the
   proposed $O(x\log\log Y/L^3)$ — Directive 07's US2 falsification,
   unrescued by factoring out $\mathfrak S\asymp1/\log\log Y$ there
   [CONDITIONAL on the DERIVABLE third-order structured expansion].
   An absolute-in-$x$ remainder is simultaneously too generous at
   $b'=d=1$; the correct scale is relative,
   $O(xG_Q(1)(1+S_1)^3/\ell^3)$, $\ell=\log z=L/3$.
4. **$\kappa_j$ are not smooth.** $\kappa_0\propto\rho$ is $C^1$ with
   $\rho''$ jumping $1/4\to3/4$ at $u=2$; $\kappa_1\propto\rho'$
   has a derivative jump there; pointwise $\kappa_2\propto\rho''$
   is discontinuous there [PROVED]. $\Phi$-smoothing mollifies over
   width $\asymp1/\ell$ with derivative $\asymp\ell$; no
   $Y$-independent smooth $\kappa_2$ works, and either one-sided
   value costs $\Theta(x/\ell^2)$ in $|u-2|\lesssim1/\ell$,
   swamping the proposed remainder. The true $1/\ell^2$
   coefficient in the layer is a boundary-layer function
   $\mathcal B_2(u,\ell;\Phi,Q)$ depending on the whole Mellin
   factor, not a $\Phi$-average of $\rho''$ (Directive 07's
   $\rho''_{\rm sm}$ kernel is unjustified, §5).

**Existential-reading caveat** [PROVED logic / DERIVABLE sketch]:
if $\mathcal E_j$ are merely existential quantities subject to the
bound, the primorial quadratic/cubic terms can be absorbed into
$\mathcal E_1$ at cost $o(1)$, making the statement
absorption-true modulo the reformulated expansion once smoothness
is relaxed to piecewise-smooth — and vacuous: $\mathcal E_1$ then
depends on $Y,\ell,u$ non-additively and the coefficient-class
lemma needed for accumulation (§6) no longer applies. With literal
smoothness it is false even existentially: prime
$b'\approx Y^{1-u_0/3}$, $d=1$ gives $\mathcal E_j=o(1)$ and pins
$\kappa_0(u_0)\propto\rho(u_0)$, $\kappa_1(u_0)\propto\rho'(u_0)$
for every $u_0\in[3/2,3]$. This is exactly concealing estimates
inside coefficient definitions, which the directive prohibits.

**Reformulated US2$''$ (§7) is DERIVABLE, not proved**: uniform-in-$Q$
$\Lambda_Q$ adaptation (or de la Bretèche–Tenenbaum class membership
for $f_Q$, which the audit argues cannot hold with fixed parameters,
§5) plus the $\mathcal B_2$ layer and its coefficient-class
extension remain unexecuted. Conditional on US2$''$ + that
extension, the principal lemma follows with margin; conditional
additionally on Siegel–Walfisz (ineffective) + block transfer,
AVG-MAIN follows. DENS-1/PROP remain OPEN, conditional on the
strictly stronger MAJ-C$^*$; US2$''$ implies nothing toward them.
MIN/BIL-MAIN/separation/Goldbach OPEN, untouched.

## 1. Frozen sum and hypotheses

$L=\log Y$, $z=Y^{1/3}$, $\ell=\log z=L/3$, $x=Y/b'$,
$u=\log x/\ell\in[3/2,3]$ for $b'\le\sqrt Y$, $(b',2d)=1$,
$d$ odd, $d\le L^B$, $B$ fixed,

$$
I(b';d)=\sum_{\substack{n\le x,\ P^+(n)\le z\\
\mu^2(n)=1,\ (n,2db')=1}}\Phi(n/x),\qquad
Q=\{p:p\mid 2db'\},\quad m_k=\int\Phi(t)(\log t)^k\,dt .
$$

Audit points [PROVED]: $\Phi$ must be **fixed** (independent of
$Y$); $C_c^\infty((1/2,1))$, $C^\infty$ with support in $[1/2,1]$,
and merely smooth-on-$[1/2,1]$ (incl. sharp
$\mathbf 1_{[1/2,1]}$) give the same coefficients by Stieltjes,
different proof routes and layer kernels; the $D_j$
normalisation $I=xm_0[D_0+D_1/L+\cdots]$ needs $m_0\ne0$
(application $m_0=1/2$). Squarefreeness of $d$ and $b'$ is
irrelevant for $I$ (only $\operatorname{rad}$ enters $Q$; products
are over distinct primes), forced in the application by
$\mu(b'),\mu(d)$. $b'\le\sqrt Y$ is essential: it bounds
$S_1(Q)=O(\log\log Y)$; without it the $1/\ell$ expansion collapses.
No unweighted substitute is used anywhere below.

## 2. Local factors from first principles [PROVED algebra]

$F_Q(s)=\prod_{p\le z,p\notin Q}(1+p^{-s})=\zeta_z(s)G_Q(s)$,
$\zeta_z(s)=\prod_{p\le z}(1-p^{-s})^{-1}$,
$G_Q(s)=\prod_{p\le z}(1-p^{-2s})\prod_{p\in Q,p\le z}(1+p^{-s})^{-1}$.

| prime | effect |
|---|---|
| $p\le z$, $p\notin Q$ | factor $1+p^{-s}$: squarefree-smooth, unrestricted |
| $p\le z$, $p\in Q$ (incl. $p=2$ always, $p\mid d$, $p\mid b'$) | absent; exclusion $(1+p^{-s})^{-1}$ in $G_Q$ |
| $p>z$, $p\mid b'$ | **exactly irrelevant**: $p\mid n>1\Rightarrow P^+(n)\ge p>z$ |
| $p>z$, $p\nmid b'$ | smoothness truncation, carried by $\zeta_z/\rho$ |

Hence the exact leading local factor is

$$
G_Q(1)=\prod_{p\le z}(1-p^{-2})\prod_{\substack{p\in Q\\p\le z}}
\frac{p}{p+1}
=\frac{4}{\pi^2}\prod_{\substack{p\mid b'd\\p\le z}}\frac{p}{p+1}
\Bigl(1+O\!\bigl(\tfrac1{z\log z}\bigr)\Bigr),
$$

$6/\pi^2$ squarefree $\times$ $2/3$ for $p=2$; sanity
$b'=d=1$, $z\ge x$: $4/\pi^2=\tfrac12\prod_{p>2}(1-p^{-2})$, odd
squarefree density. Proposed $\mathfrak S(b'd)$ misses both
constants and includes spurious $p>z$ factors (each $1-O(1/z)$,
harmless numerically, wrong as a coefficient; at most one such
$p$ since $b'\le\sqrt Y<z^2$). If $d$ even were allowed,
$d=1$ vs $d=2$ is an exact counterexample to the
$\mathfrak S(b'd)$ normalisation, since $I$ is unchanged.
Directive 07's $D_0=c_E\rho(u)\prod_{\ell\mid b',\ell\le z}
\ell/(\ell+1)$, $c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\ell/(\ell+1)$,
equals $G_Q(1)\rho(u)$ up to the tail: correct. Its auxiliary
identity $F_Q=\zeta B_Q$ is false as written (that is the
untruncated series); final $D_1,D_2$ survive via $\zeta_zG_Q$
(workstream A §2).

## 3. Leading term: how $\Phi$ enters [DERIVABLE; algebra PROVED]

Model count $A_Q(X)=XG_Q(1)[\rho(v)+h_1\rho'(v)/\ell+
h_2\rho''(v)/\ell^2+\cdots]$, $v=\log X/\ell$ (DERIVABLE by
$\Lambda_Q$ adaptation; not a citation — Hildebrand–Tenenbaum as
stated gives plain $\Psi$, relative $O(1/\ell)$, no squarefree,
no $Q$, no $\Phi$, no second order, §5). Stieltjes,
$u_t=u+\log t/\ell$, $K(v)=A_Q(e^{\ell v})/e^{\ell v}$:

$$
\frac{I}{x}=\int\Phi(t)\Bigl[K(u_t)+\frac{K'(u_t)}{\ell}\Bigr]dt
=G_Q(1)m_0\rho(u)+\frac{G_Q(1)\rho'(u)}{\ell}
\bigl[m_1+m_0(h_1+1)\bigr]+O(\ell^{-2}).
$$

**Test: $\kappa_0\propto\rho(u)\int\Phi$ is true**, constant
exactly $G_Q(1)$, not $\mathfrak S(b'd)$. Two traps, both fatal at
$1/\ell$ level: omitting the density-derivative term $K'/\ell$
loses $m_0\rho'(u)/\ell$ ($\gamma-1$ for $\gamma$); writing
$\kappa_0=G_Q(1)\int\Phi(t)\rho(u_t)dt$ and adding full
$\kappa_1$ double-counts $m_1\rho'(u)/\ell$. Density is $\rho$,
not $-\rho'$; $-\rho'(3)=(1-\ln2)/3$ appears only after the
$\mu(b')$ summation differentiates $\rho(3-3\alpha)$ (§6).
Sharp-$\Phi$ check: $\Phi=\mathbf1_{[1/2,1]}$ gives identical
coefficients via $A_Q(x)-A_Q(x/2)$ [PROVED algebra].

## 4. Second-order coefficients [PROVED algebra, conditional on model]

$g_1=c_{\rm sq}(z)+S_1$, $g_2=\tfrac12[g_1^2+c_{\rm sq}'(z)-S_2]$,
$g_3=\tfrac16[c_{\rm sq}''+S_3+3g_1(c_{\rm sq}'-S_2)+g_1^3]$, where
$S_1=\sum_{Q,p\le z}\frac{\log p}{p+1}$,
$S_2=\sum_{Q,p\le z}\frac{(\log p)^2p}{(p+1)^2}$,
$S_3=\sum_{Q,p\le z}\frac{(\log p)^3p(p-1)}{(p+1)^3}$,
$c_{\rm sq}=\sum_{p\le z}\frac{2\log p}{p^2-1}\to1.139920$,
$c_{\rm sq}'\to-3.537868$, $c_{\rm sq}''\to15.599323$;
$(\log G_Q)'(1)=g_1$, $(\log G_Q)''(1)=c_{\rm sq}'-S_2$,
$(\log G_Q)'''(1)=c_{\rm sq}''+S_3$. Then, $u\ne2$ for $\kappa_2$,

$$
\boxed{\;
\begin{aligned}
\kappa_0&=G_Q(1)\,m_0\,\rho(u),\\
\kappa_1&=G_Q(1)\,\rho'(u)\,\bigl[m_1+m_0(\gamma+g_1)\bigr],\\
\kappa_2&=G_Q(1)\,\rho''(u)\,\bigl[\tfrac{m_2}{2}
+m_1(\gamma+g_1)+m_0(-\gamma_1+\gamma g_1+g_2)\bigr],
\end{aligned}\;}
\qquad \frac{I}{x}=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{\kappa_2}{\ell^2}+R .
$$

$\gamma_1\approx-0.0728158$ in the convention
$\delta\zeta(1+\delta)=1+\gamma\delta-\gamma_1\delta^2+\cdots$.
In $L$-normalisation $D_0=G_Q(1)\rho(u)$, $D_1=3\kappa_1/m_0$,
$D_2=9\kappa_2/m_0$ (factors $3,9$ purely $L$ vs $\ell$);
Directive 07's $D_1,D_2$ away from $u=2$ are algebraically
identical [PROVED]. Note $S_2$ is **not** in Directive 06's stated
coefficient class $\sum O((\log\ell)^k/\ell^k)$ ($S_2\asymp
(\log\log Y)^2/2$ primorial vs $\sum(\log\ell)^2/\ell^2=O(1)$);
the class must widen to marking weights $O((\log p)^k/p)$, under
which the $\mu$-mean lemma still works [DERIVABLE].

Mapping to the proposal: $\mathcal E_1$ is linear in $S_1$
(correctly bounded by $\sum(\log p)/p$ up to constants absorbed in
$\kappa_1$), $\mathcal E_2$ is quadratic:
$\tfrac12(S_1^2-S_2)$-type terms give $\Theta((\log\log Y)^2)$
primorial and $\Theta((\log p)^2/p)$ single-large-prime, against
the claimed $\ll\sum(\log p)/p$ in both regimes [FALSE bound].
Case tests: primorial $u\to3/2$ and $u\approx2$ kill
$\mathcal E_2$ bound + remainder; $d$ primorial $\le L^B$ kills
$\mathcal E_2$ bound only ($S_1\sim\log\log\log Y$); $b'=3^k$
highly composite is tame (only $\operatorname{rad}$ matters;
primorial is extremal by fractional-knapsack exchange [PROVED
sketch]); $b'=d=1$, $u=3$ is fine with remainder generous by
$\log\log Y$ [workstream B §5].

## 5. Uniform remainder, $u=2$, literature

Primorial $b'=\prod_{2<p\le w}p$, $w\sim L/2$, $d=1$, $u\to3/2$:
$S_1=\Lambda+O(1)$, $S_2=\Lambda^2/2+O(\Lambda)$,
$S_3=\Lambda^3/3+O(\Lambda^2)$, $\Lambda=\log\log Y$ [PROVED,
Mertens]; $G_Q(1)\sim e^{-\gamma}/\Lambda$;
$g_3\sim-\Lambda^3/36$; $\rho'''(3/2)=-16/27$. First omitted term
in $I/(xm_0)$: $D_3/L^3$, $D_3\sim\frac{4e^{-\gamma}}9\Lambda^2$,
i.e. $R\asymp\Lambda^2/L^3\gg\Lambda/L^3$ [CONDITIONAL on
DERIVABLE third-order expansion]. Uniformity over
$u\in[3/2,3]$, $b'\le\sqrt Y$, $d\le L^B$ therefore fails for the
proposed absolute remainder; no fixed-modulus expansion implies
it, since $Q$ varies with $b'$ and $S_1(Q)$ is unbounded.

$u=2$: $\rho\in C^1$, $\rho''(2^-)=1/4$, $\rho''(2^+)=3/4$;
$\rho'''$ jumps at $2$ and $3$ [PROVED]. $\kappa_0,\kappa_1$ are
uniform through $u=2$; $\kappa_2$ with fixed $\rho''(u)$ is not
uniform in $|u-2|\lesssim1/\ell$. True coefficient
$\mathcal B_2(u,\ell;\Phi,Q)$ ($=c_2\rho''(u)+o((1+S_1)^2)$ at
fixed distance, $O((1+S_1)^2)$ in the layer, one-sided limits
$c_2/4,3c_2/4$) depends in the layer on the whole Mellin factor
$M(i\tau)$, $\tau=O(1)$ — $\widehat\Phi(1+i\tau)$,
$G_Q(1+i\tau)/G_Q(1)$, $\delta\zeta(1+i\tau)$ beyond Taylor data
[formal Mellin, execution OPEN]. Directive 07's
$\rho''_{\rm sm}$ = $\Phi$-average of $\rho''(u+\log t/\ell)$ is
unjustified and in general the wrong kernel; US2$'$ as literally
stated there is not established in the layer. At $u=3$ only
$\rho'''$ jumps; layer error absorbed by corrected remainder.

Literature [audit, workstream B §6]: no located theorem proves
the proposal or its repair. Hildebrand–Tenenbaum saddle error
$O(1)$ at bounded $u$, plain $\Psi$; Hildebrand Dickman range
relative $O(1/\ell)$ swamping $\kappa_1$; de Bruijn–Saias
arbitrary order plain $\Psi$, $u$ away from integers, $f\equiv1$;
de la Bretèche–Tenenbaum 2024 Thm 1.2 closest shape, but
$f_Q(n)=\mu^2(n)\mathbf1_{(n,Q)=1}$ uniform class membership is
unverified and evidence is against fixed parameters
($a_2(f_Q)\asymp\log\log Y$ primorial; $\mathcal B_Q$ huge at
$s=1-r+i\tau$, $\tau\approx\pi/\log w$), plus $\Phi$/$u=2$ jump
transfer gaps; Soundararajan/Harper excluded primes first-order,
wrong range. Standard $O(1/\log Y)$ relative error does not imply
second order [PROVED arithmetic, Directive 06 §5].

## 6. Accumulation: principal lemma and AVG-MAIN

Exact substitution [PROVED regrouping]: $C_d(\Phi)=
\sum_{b'\le B_0,(b',2d)=1}\mu(b')I(b';d)$, $B_0=c_B\sqrt Y$,
$\alpha=\log b'/L$, $F(\alpha)=\rho(3-3\alpha)$,
$a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$,
$c_EA_1=1$, $F'(0)=1-\ln2$ [PROVED], sharp $b'\le B_0$ cutoff
contributes no $1/L$ boundary term [PROVED sketch]. Main term is
a derivative phenomenon via Möbius pole cancellation:
$C_d(\Phi)=-(1-\ln2)(Y/L)m_0+\text{error}$, target error
$O(Y\log\log Y/L^2)$. Note $o(Y/L^2)$ is **not** required and is
generically false (genuine $\Theta(Y/L^2)$ second term).

| remainder hypothesis | accumulated | status |
|---|---|---|
| pointwise $O(\log\log Y/L^3)$ absolute (proposed) | $O(Y\log\log Y/L^2)$, exactly target, zero margin | hypothesis FALSE §5 |
| pointwise $O((\log\log Y)^2/L^3)$ absolute (true worst scale) | $O(Y(\log\log Y)^2/L^2)$: limit yes, rate short by $\log\log Y$ | CONDITIONAL |
| relative $O(D_0(1+S_1)^3/L^3)$ (US2$''$) | $O(Y(\log\log\log Y)^3/L^2)$ via $f$-moment $\sum f(b')(1+S_1)^3\ll L$ | CONDITIONAL, margin $\log\log Y/(\log\log\log Y)^3$ |
| HT relative $O(1/L)$ unstructured | $O(Y)$, loss $\asymp L$ | useless [PROVED arithmetic] |

Structured $D_1,D_2$ contribute $O(Y\log\log\log Y/L^2)$,
$O(Y(\log\log\log Y)^2/L^3)$ via pole gain [PROVED sketch],
**provided** the $\mathcal B_2$ layer ($b'\asymp Y^{1/3}$,
$\Delta\alpha\asymp1/L$, $Q$-dependence through $G_Q(1+i\tau)$)
is handled by a $\tau$-integral coefficient-class extension
[OPEN/DERIVABLE, not executed] — absolute summation there is too
weak by $\asymp L$. What does not cancel: multiplicative errors
in $D_0$ local factors (e.g. $\mathfrak S$ for $G_Q(1)$ scales
main term by $\pi^2/4$; omitting $\prod\ell/(\ell+1)$ gives
$8/\pi^2$ at $d=1$; omitting odd restriction doubles), in
$F'(0)/\rho'(3)$, in $m_0$ [PROVED arithmetic]. Unstructured
pointwise $D_j$ errors lose $\asymp L$ (counterexample
$E_0=\varepsilon D_0\mu(b')$); bounds on $\mathcal E_j$ alone,
without additive structure, are therefore insufficient for
accumulation even if true. $\Phi$-shape errors at fixed $m_0$
cost only $O(Y/L^2)$; sharp vs smooth $\Phi$ accumulation is
identical conditional on the expansion.

Separation of claims: expansion US2$''$ DERIVABLE unexecuted →
principal lemma CONDITIONAL on US2$''$ + layer extension →
AVG-MAIN CONDITIONAL additionally on Siegel–Walfisz
(ineffective) + block transfer, error $O(\log\log X/\log X)$,
exceptional set may contain any specified $N$ → PROP/DENS-1
OPEN, CONDITIONAL on MAJ-C$^*$ ($O(1)$/$o(1)$ forms,
Directive 08 §7); accumulation success implies nothing toward
them, and nothing toward fixed-$N$ BIL-MAIN/MIN.

## 7. Corrected statement (strongest honest form)

**US2$''$ [DERIVABLE, not proved here or in sources].** Uniformly
for odd $d\le L^B$, $(b',2d)=1$, $b'\le\sqrt Y$, $u\in[3/2,3]$,
fixed $\Phi$ as §1:

$$
\frac{I(b';d)}{x}=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{G_Q(1)\,\mathcal B_2(u,\ell;\Phi,Q)}{\ell^2}
+O_\Phi\!\Bigl(\frac{G_Q(1)(1+S_1(Q))^3}{\ell^3}\Bigr),
$$

$\kappa_0,\kappa_1$ as §4, $\mathcal B_2$ as §5
($=c_2\rho''(u)$ for $|u-2|\ge\delta$ fixed,
$O((1+S_1)^2)$ in the layer). Equivalently
$I=xm_0[D_0+D_1/L+D_2^{\mathcal B}/L^2+R]$,
$|R|\ll_\Phi D_0(1+S_1)^3/L^3$. Execution requires uniform-in-$Q$
$\Lambda_Q$ adaptation including $\mathcal B_2$ kernel and, for
$C_d$, the $\tau$-integral coefficient-class extension. No new
axioms; no estimate concealed in coefficients: $\mathcal B_2$ is
named as the unexecuted object, not defined to absorb error.

Numeric sanity [VERIFIED-TO-BOUND, illustration only]:
$z=1000$, $u=2$, $Q=\{2\}$, normalised bump $m_0=1$:
exact $I/x\approx0.075910$; $\kappa_0\approx0.124379$,
$\kappa_0+\kappa_1/\ell\approx0.075762$; $\ell$ too small to test
$\kappa_2$/layer.

## 8. Ledger

| claim | label |
|---|---|
| Local factors $G_Q(1)=\frac4{\pi^2}\prod_{p\mid b'd,p\le z}\frac p{p+1}(1+o(1))$; $p>z$ exactly irrelevant; factor $2$ forced | PROVED algebra |
| $\mathfrak S(b'd)$ as squarefree density; leading constant | FALSE (missing $6/\pi^2$, $2/3$; overstates $\pi^2/4$) |
| $\kappa_0=G_Q(1)m_0\rho(u)$; $\Phi$ entry; density-derivative trap | DERIVABLE / PROVED algebra |
| $\kappa_1,\kappa_2$ ($u\ne2$) formulas §4; $D_1,D_2$ reconciliation | PROVED algebra conditional on model expansion |
| $\mathcal E_2\ll\sum(\log p)/p$ structured | FALSE primorial + single large prime |
| Remainder $O(x\log\log Y/L^3)$ uniform | FALSE primorial + $u=2$ window [CONDITIONAL on DERIVABLE 3rd order] |
| $\kappa_j$ smooth $Y$-independent | FALSE: $\rho''$ jump $1/4\to3/4$ at $u=2$ [PROVED $\rho$] |
| $\mathcal B_2$ layer; $\Phi$-average $\rho''_{\rm sm}$ kernel | DERIVABLE/formal; kernel unjustified, execution OPEN |
| US2$''$ uniform expansion | DERIVABLE, not proved |
| Principal lemma | CONDITIONAL on US2$''$ + layer coefficient-class extension |
| AVG-MAIN | CONDITIONAL additionally on Siegel–Walfisz (ineffective) + transfer |
| PROP / DENS-1 | OPEN, CONDITIONAL on MAJ-C$^*$ |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, unproved |

**Final verdict: FALSIFIED** as stated (smooth $\kappa_j$,
$\mathcal E_2$ bound, absolute remainder, $\mathfrak S$
normalisation); **reformulated US2$''$ CONDITIONAL/DERIVABLE**
and sufficient, with the layer extension, for the principal lemma
and thence AVG-MAIN modulo Siegel–Walfisz — not DENS-1, not
fixed-$N$. Stop point: coefficients pinned exactly; outstanding
execution is uniform-in-$Q$ expansion + $\mathcal B_2$ layer.
