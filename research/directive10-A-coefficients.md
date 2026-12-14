# DYAS Directive 10 — Workstream A: coefficients of $I(b';d)$

Date: 14 December 2026. Sources: `directive07-us2.md`,
`directive06-missionA.md`, `directive05-pos.md` §6,
`directive08-bivariate-B.md` §§2–5. Independent re-derivation;
no AVG-MAIN, BIL-MAIN, MIN or Goldbach assumed.

Labels: PROVED (algebra/elementary, here) / DERIVABLE (standard
method, adaptation not executed here or in sources) / HEURISTIC
(model identification) / OPEN.

## Verdict

**The proposed singular series is wrong, and US2-Uniform as
stated is false/gapped in four independent places** [details §7]:
(i) $S(b'd)=\prod_{p\mid b'd}(1+1/p)^{-1}$ misses $6/\pi^2$ and
the $p=2$ factor $2/3$ (overstates the leading constant by
$\pi^2/4\approx2.467$) and spuriously includes $p\mid b'$, $p>z$;
(ii) the remainder $O(\log\log Y/L^3)$ absolute in $I/(xm_0)$ is
killed by primorial $b'$ (true next term
$\asymp(\log\log Y)^2/L^3$) [conditional on the third-order
structured expansion, DERIVABLE]; (iii) $D_2$ contains
$S_2=\sum_{Q}(\log p)^2p/(p+1)^2$, which is not in the stated
coefficient class $\sum O((\log\ell)^k/\ell^k)$; (iv) at $u=2$,
$\rho''$ jumps $1/4\to3/4$ and the $1/\ell^2$ coefficient is a
boundary-layer function depending on the whole Mellin factor
$M(i\tau)$, $\tau=O(1)$, not the $\Phi$-average of $\rho''$
asserted in Directive 07 §3. The coefficients $D_0,D_1$ and
$D_2$ away from $u=2$ in Directive 07 §3 are nevertheless
**correct** [PROVED algebra, §4 below], once $D_0$ is read as
$G_Q(1)\rho(u)$. The expansion itself, uniform in $Q$, remains
DERIVABLE, not proved: coefficient identification is formal
Mellin/Stieltjes [HEURISTIC identification + PROVED algebra];
error control uniform in $Q$ is the unexecuted
$\Lambda_Q$/de la Bretèche–Tenenbaum adaptation.

## 1. Frozen objects; audit of hypotheses

$Y$ large, $L=\log Y$, $z=Y^{1/3}$ (or $\lfloor Y^{1/3}\rfloor$;
$\ell:=\log z=L/3+O(Y^{-1/3})$), $x=Y/b'$, $u=\log x/\ell$,
$b'\le\sqrt Y$ so $u\in[3/2,3]$ [PROVED arithmetic],
$(b',2d)=1$, $d$ odd, $d\le L^B$, $B$ fixed,
$$
I(b';d)=\sum_{\substack{n\le x,\ P^+(n)\le z\\ \mu^2(n)=1,\ (n,2db')=1}}
\Phi(n/x),\qquad Q=\{p:p\mid 2db'\}\ \text{(distinct primes).}
$$

- **$\Phi$.** Three readings, different proof routes, same
  coefficients [PROVED algebra §3–4]: (a) $\Phi\in
  C_c^\infty((1/2,1))$: Mellin $\widehat\Phi$ rapid decay,
  cleanest. (b) $\Phi\in C^\infty(\mathbb R)$,
  $\operatorname{supp}\Phi\subseteq[1/2,1]$: then $\Phi$ is flat
  at $1/2,1$ automatically. (c) $\Phi$ smooth only on $[1/2,1]$,
  $\Phi(1/2),\Phi(1)$ possibly $\ne0$ (incl. sharp
  $\mathbf 1_{[1/2,1]}$): Mellin decay only $O(1/|\tau|)$, but
  Stieltjes route still gives the same $m_k$ coefficients;
  boundary terms are already inside $m_1,m_2$ (§3 check).
  In all cases $\Phi$ must be **fixed** (independent of $Y$);
  a $Y$-dependent transition width changes the boundary layer
  (§6) and blows up implied constants. Normalisation
  $I=xm_0[D_0+D_1/L+\cdots]$ requires $m_0=\int\Phi$ bounded
  away from $0$ (application: $m_0=1/2$); if $m_0=0$ the
  $D_j$ form is meaningless and the unnormalised $\kappa_j$
  form (§4) must be used [PROVED].
  $m_k=\int\Phi(t)(\log t)^k\,dt$; for $\Phi\ge0$,
  $m_1/m_0\in[-\log2,0]$.
- **$d$ squarefree?** Irrelevant for $I$: only $\operatorname{rad}(d)$
  enters $(n,2db')=1$ [PROVED]. $d\le L^B\ll z$, so every
  $p\mid d$ satisfies $p\le z$. In the application $\mu(d)$
  forces squarefree anyway. $d$ even would change nothing
  ($2\in Q$ already).
- **$b'$ squarefree?** Irrelevant for $I$: only distinct prime
  divisors enter $Q$ [PROVED]. Any product formula must be over
  distinct $p\mid b'd$, not with multiplicity. If
  $(b',2d)\ne1$, $I$ is still defined by the same formula with
  $Q$ the union, but the term is absent from $C_d(\Phi)$.
- **$b'\le\sqrt Y$ is essential** for uniformity: it bounds
  $S_1(Q)=O(\log\log Y)$ (§5). Without it (e.g. $Q$ = all
  primes $\le z$) $S_1\asymp\ell$ and the $1/\ell$ expansion
  collapses [PROVED sizes §5].

## 2. Local factors from first principles [PROVED algebra]

Dirichlet series of the summand (finite product, entire):
$$
F_Q(s)=\prod_{\substack{p\le z\\ p\notin Q}}(1+p^{-s})
=\zeta_z(s)\,G_Q(s),\quad
\zeta_z(s)=\prod_{p\le z}(1-p^{-s})^{-1},
$$
$$
G_Q(s)=\prod_{p\le z}(1-p^{-2s})\prod_{\substack{p\in Q\\ p\le z}}(1+p^{-s})^{-1}.
$$
Case distinction, exact:

| prime | in $F_Q$ | effect |
|---|---|---|
| $p\le z$, $p\notin Q$ | $1+p^{-s}$ | squarefree-smooth, unrestricted |
| $p\le z$, $p\in Q$ (incl. $p=2$ always; $p\mid d$; $p\mid b'$, $p\le z$) | absent | exclusion factor $(1+p^{-s})^{-1}$ in $G_Q$ relative to $\zeta_z$ |
| $p>z$, $p\mid b'$ | absent, but automatically absent | **exactly irrelevant**: $p\mid n$, $n>1$ forces $P^+(n)\ge p>z$; $n=1$ is coprime to $p$ |
| $p>z$, $p\nmid b'$ | absent | smoothness truncation, carried by $\zeta_z$/$\rho$ |

Hence, with $G_Q(1)$ the exact leading local factor,
$$
\boxed{\;G_Q(1)=\prod_{p\le z}(1-p^{-2})
\prod_{\substack{p\in Q\\ p\le z}}\frac{p}{p+1}
=\frac6{\pi^2}\cdot\frac23\prod_{\substack{p\mid b'd,\ p\le z}}\frac{p}{p+1}
\Bigl(1+O\!\bigl(\tfrac1{z\log z}\bigr)\Bigr)
=\frac4{\pi^2}\prod_{\substack{p\mid b'd\\ p\le z}}\frac{p}{p+1}
\bigl(1+o(1)\bigr).\;}
$$
($\prod_{p\le z}(1-p^{-2})=\frac6{\pi^2}\prod_{p>z}(1-p^{-2})^{-1}$,
tail $1+O(1/(z\log z))$.) Sanity: $b'=d=1$, $z\ge x$:
$G_Q(1)\to4/\pi^2$, the density of odd squarefree integers
$\frac12\prod_{p>2}(1-p^{-2})=4/\pi^2$ [PROVED].

**Audit of proposed $S(b'd)=\prod_{p\mid b'd}(1+1/p)^{-1}$.**
It is missing (a) the squarefree factor $6/\pi^2$, (b) the
$p=2$ exclusion $2/3$ (since $d,b'$ odd, $2\nmid b'd$), and
(c) it includes spurious factors $p/(p+1)$ for $p\mid b'$,
$p>z$, which are exactly absent above (numerically
$1-O(1/z)$ each, but wrong as an exact coefficient).
Correct/proposed $=\frac4{\pi^2}(1+O(1/z))\approx0.405$;
the proposal overstates the leading term by
$\pi^2/4\approx2.467$ [PROVED, modulo the leading asymptotic
itself, DERIVABLE §3]. Directive 07's
$D_0=c_E\rho(u)\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$,
$c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\ell/(\ell+1)$, equals
$G_Q(1)\rho(u)$ up to the $O(1/(z\log z))$ tail: correct.
Directive 07 §3's identity
$F_Q=\zeta B_Q$, $B_Q=\prod_{p\in Q}(1-p^{-s})
\prod_{p\notin Q}(1-p^{-2s})$, is **false as written**
[PROVED]: $\zeta B_Q$ is the *untruncated* squarefree-coprime
series $\prod_{p\notin Q}(1+p^{-s})$ over all $p$; the correct
$B_Q=F_Q/\zeta$ has factors $(1-p^{-s})$ for $p>z$, $p\notin Q$,
and $B_Q(1)$ does not exist as a convergent product. The
Selberg–Delange $a_j$ paragraph built on it is not a valid
derivation, although its $a_0,a_1$ values coincide with the
correct friable coefficients below because $G_Q$ has the same
Taylor data at $s=1$ as the formal $B_Q$ and $\zeta$ has the
same Laurent data. Its $a_2$ claim
"$\sum_Q(\log p)^2/(p+1)$" is also inexact: the correct sum is
$S_2=\sum_Q(\log p)^2p/(p+1)^2$ (difference
$\sum_Q(\log p)^2/(p+1)^2=O(1)$, which matters at exact-$D_2$
level).

## 3. Leading term via Stieltjes / model density

Let $A_Q(X)=\#\{n\le X:P^+(n)\le z,\mu^2(n)=1,(n,Q)=1\}$.
Model [HEURISTIC identification; DERIVABLE by
$\Lambda_Q$ adaptation, Directive 07 §2 audit]:
$$
A_Q(X)=X\,G_Q(1)\Bigl[\rho(v)+\frac{h_1\rho'(v)}{\ell}
+\frac{h_2\rho''(v)}{\ell^2}+\cdots\Bigr],\quad
v=\frac{\log X}{\ell},
$$
$h_1,h_2$ in §4. Stieltjes with $t=n/x$, $u_t=\log(tx)/\ell
=u+\log t/\ell$:
$$
\frac{I}{x}=\int\Phi(t)\,d_t\!\left[\frac{A_Q(tx)}{x}\right]
=\int\Phi(t)\Bigl[K(u_t)+\frac{K'(u_t)}{\ell}\Bigr]dt,
\quad K(v):=A_Q(e^{\ell v})/e^{\ell v},
$$
since $\frac{d}{dt}[tK(u_t)]=K(u_t)+K'(u_t)/\ell$ [PROVED
calculus]. Equivalently the model density at scale $X$ is
$\frac{d}{dX}[XK(\log X/\ell)]=K+K'/\ell$: the $K'/\ell$ term
is the derivative-of-count wrt log scale and must not be
dropped. Expanding $K(u_t)=G_Q(1)[\rho(u)+\rho'(u)\log t/\ell
+\cdots]$:
$$
\frac{I}{x}=G_Q(1)m_0\rho(u)
+\frac{G_Q(1)\rho'(u)}{\ell}\bigl[m_1+m_0(h_1+1)\bigr]
+O(\ell^{-2}).
$$
**Test of "$\kappa_0\propto\rho(u)\int\Phi$": true**, with
proportionality constant exactly $G_Q(1)$ (§2), not $S(b'd)$
[DERIVABLE]. Two traps, both fatal at $D_1$ level [PROVED
algebra]: (i) using density $G_Q(1)\rho(u_t)$ and expanding
$\rho(u_t)$ but omitting the $K'/\ell$ density-derivative term
loses $m_0\rho'(u)/\ell$, i.e. gives $\gamma-1$ where $\gamma$
belongs (§4); (ii) writing $\kappa_0=G_Q(1)\int\Phi(t)
\rho(u_t)dt$ and then adding the full $\kappa_1$ double-counts
$m_1\rho'(u)/\ell$. The density is $\rho$, not $-\rho'$;
$-\rho'(3)=(1-\ln2)/3$ appears only after the $\mu(b')$
summation differentiates $\rho(3-3\alpha)$ in $\alpha$
(Directive 07 §6, PROVED there).
Sharp-$\Phi$ check [PROVED algebra]: $\Phi=\mathbf1_{[1/2,1]}$,
$m_0=1/2$, $m_1=-\tfrac12+\tfrac12\log2$;
$I=A_Q(x)-A_Q(x/2)$ expanded gives
$\kappa_1=G_Q(1)\rho'(u)[\tfrac12\log2+\tfrac12h_1]$, matching
$m_1+m_0(h_1+1)$ since $h_1=\gamma+g_1-1$ (§4). So endpoint
discontinuity does not change coefficients; it changes only
the proof route and the §6 kernel.

## 4. Coefficients $D_0,D_1,D_2$ [PROVED algebra, conditional on the model expansion]

Mellin: $I=\frac1{2\pi i}\int F_Q(s)x^s\widehat\Phi(s)ds$,
$\widehat\Phi(s)=\int\Phi(t)t^{s-1}dt$,
$\widehat\Phi(1+\delta)=m_0+m_1\delta+m_2\delta^2/2+\cdots$.
Put $s=1+w/\ell$. Model factors [HEURISTIC identification,
standard]: $\zeta_z(1+w/\ell)=\frac{\ell}{w}e^{-E_1(w)}
\bigl[\delta\zeta(1+\delta)\bigr]_{\delta=w/\ell}(1+o(1))$
with $E_1(w)=\int_1^\infty e^{-wt}dt/t$, and
$\phi(w):=e^{-E_1(w)}/w=\int_0^\infty e^{-wu}\rho(u)du$
(Dickman Laplace transform [PROVED identity via
$\mathrm{Ein}(w)=\gamma+\log w+E_1(w)$]).
$\delta\zeta(1+\delta)=1+\gamma\delta-\gamma_1\delta^2
+\frac{\gamma_2}{2}\delta^3+\cdots$, Stieltjes constants
$\gamma_1\approx-0.0728158$ (**sign convention**: coefficient
of $\delta^2$ in $\delta\zeta(1+\delta)$ is $-\gamma_1
\approx+0.0728158$; texts defining $\gamma_1>0$ flip this).
$G_Q(1+\delta)/G_Q(1)=1+g_1\delta+g_2\delta^2+g_3\delta^3
+\cdots$ with [PROVED differentiation of §2 product]
$$
g_1=c_{\mathrm{sq}}(z)+S_1,\qquad
g_2=\tfrac12\bigl[g_1^2+c_{\mathrm{sq}}'(z)-S_2\bigr],\qquad
g_3=\tfrac16\bigl[c_{\mathrm{sq}}''+S_3+3g_1(c_{\mathrm{sq}}'-S_2)+g_1^3\bigr],
$$
$$
\begin{aligned}
c_{\mathrm{sq}}(z)&=\sum_{p\le z}\frac{2\log p}{p^2-1}
\to1.139920\ldots,\quad
c_{\mathrm{sq}}'(z)=-\sum_{p\le z}\frac{4(\log p)^2p^2}{(p^2-1)^2}
\to-3.537868\ldots,\\
c_{\mathrm{sq}}''(z)&=\sum_{p\le z}\frac{8(\log p)^3p^2(p^2+1)}{(p^2-1)^3}
\to15.599323\ldots
\quad\text{(tails }O(1/z)\text{)},\\
S_1&=\sum_{\substack{p\in Q\\p\le z}}\frac{\log p}{p+1},\qquad
S_2=\sum_{\substack{p\in Q\\p\le z}}\frac{(\log p)^2p}{(p+1)^2},\qquad
S_3=\sum_{\substack{p\in Q\\p\le z}}\frac{(\log p)^3p(p-1)}{(p+1)^3}.
\end{aligned}
$$
($c_{\mathrm{sq}}'$ is $d/ds$ at $s=1$, hence negative;
$(\log G_Q)'(1)=g_1$, $(\log G_Q)''(1)=c_{\mathrm{sq}}'-S_2$,
$(\log G_Q)'''(1)=c_{\mathrm{sq}}''+S_3$ [PROVED]. $p=2$
contributes $\log2/3\approx0.231049$ to $S_1$,
$2(\log2)^2/9\approx0.106767$ to $S_2$; omitting the odd
restriction multiplies $G_Q(1)$ by $3/2$ and removes these.)
Since $\frac1{2\pi i}\int e^{uw}\phi(w)w^kdw=\rho^{(k)}(u)$
($u$ not a jump point), with
$M(\delta)=\delta\zeta(1+\delta)\cdot
\frac{G_Q(1+\delta)}{G_Q(1)}\cdot\widehat\Phi(1+\delta)
=\kappa_0^*+\kappa_1^*\delta+\kappa_2^*\delta^2+\cdots$
($\kappa_j^*=\kappa_j/(G_Q(1)\rho^{(j)}(u))$):
$$
\boxed{\;\frac{I}{x}=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{\kappa_2}{\ell^2}+R,\qquad
\begin{aligned}
\kappa_0&=G_Q(1)\,m_0\,\rho(u),\\
\kappa_1&=G_Q(1)\,\rho'(u)\,\bigl[m_1+m_0(\gamma+g_1)\bigr],\\
\kappa_2&=G_Q(1)\,\rho''(u)\,\bigl[\tfrac{m_2}{2}
+m_1(\gamma+g_1)+m_0(-\gamma_1+\gamma g_1+g_2)\bigr]
\quad(u\ne2;\ \S6).
\end{aligned}\;}
$$
Reconciliation with $A_Q$: $A_Q$ has the extra $1/s$ Mellin
factor, so $h_1=\gamma+g_1-1$,
$h_2=1-\gamma-\gamma_1+(\gamma-1)g_1+g_2$ [PROVED algebra];
Stieltjes (§3) then gives $\kappa_1$ via $h_1+1=\gamma+g_1$
and $\kappa_2$ via $h_2+h_1=-\gamma_1+\gamma g_1+g_2$ and
$m_2/2+m_1(h_1+1)$: identical [PROVED]. Directive 07's
$D_1=3D_0\frac{\rho'}{\rho}[S_1+c_{\mathrm{sq}}+\gamma+m_1/m_0]$
and $D_2^{\mathrm{sm}}=9D_0\frac{\rho''_{\mathrm{sm}}}{\rho}
[\mu_2/2+h_1\mu_1+h_2]$ ($\mu_1=1+m_1/m_0$,
$\mu_2=m_2/m_0+2m_1/m_0$) are algebraically identical to the
above away from $u=2$ [PROVED expansion], in the
normalisation $I=xm_0[D_0+D_1/L+D_2/L^2+R]$, $L=3\ell$:
$$
D_0=G_Q(1)\rho(u),\quad D_1=3\kappa_1/m_0,\quad
D_2=9\kappa_2/m_0.
$$
Factors $3,9$ are purely $L$ vs $\ell$; a statement in
$1/\log z$ must use $\kappa_j$, in $1/L$ must use $D_j$ —
mixing them is a factor-$3$/$9$ error. Next coefficient
(for §5): $\kappa_3=G_Q(1)\rho'''(u)c_3$,
$c_3=\frac{m_3}{6}+\frac{m_2}{2}(\gamma+g_1)
+m_1(-\gamma_1+\gamma g_1+g_2)
+m_0(\frac{\gamma_2}{2}-\gamma_1g_1+\gamma g_2+g_3)$
[PROVED algebra]. Reference values [PROVED]:
$\rho(3/2)=1-\log\frac32\approx0.594535$, $\rho'(3/2)=-2/3$,
$\rho''(3/2)=4/9$, $\rho'''(3/2)=-16/27$;
$\rho(2)=1-\ln2\approx0.306853$, $\rho'(2)=-1/2$;
$\rho(3)\approx0.048608$, $\rho'(3)=-(1-\ln2)/3\approx-0.102284$,
$\rho''(3)\approx0.200761$. For $Q=\{2\}$:
$g_1\approx1.370969$, $g_2\approx-0.882540$,
$\gamma+g_1\approx1.948185$, so $\kappa_1<0$ (as $\rho'<0$).

## 5. Sizes; primorial falsification of the stated remainder

$S_1$ worst case [PROVED, Mertens]: $b'$ primorial, odd
primes $\le w$, $\theta(w)\le L/2$, $w\sim L/2$:
$S_1=\log\log Y+O(1)=:\Lambda+O(1)$,
$S_2=\Lambda^2/2+O(\Lambda)$, $S_3=\Lambda^3/3+O(\Lambda^2)$;
$d$-part $O(\log\log\log Y)$ powers. In general under
$b'\le\sqrt Y$, $d\le L^B$: $S_2\ll1+S_1^2$, $S_3\ll1+S_1^3$
[DERIVABLE rearrangement: sums maximised by smallest primes
given $\sum_{p\in Q}\log p\le L/2+B\log L$].
$\rho'/\rho$, $\rho''/\rho$ bounded on $[3/2,3]$ (away from
$u=2$ jump), so
$\kappa_1/\kappa_0=O((1+S_1)/\ell)$,
$\kappa_2/\kappa_0=O((1+S_1)^2/\ell^2)$, worst case
$\Lambda/\ell$, $\Lambda^2/\ell^2$ [PROVED from formulas].
Primorial: $G_Q(1)\sim e^{-\gamma}/\log w\sim
e^{-\gamma}/\Lambda$ ($d=1$ [PROVED Mertens:
$\prod_{p\le w}p/(p+1)\sim\pi^2e^{-\gamma}/(6\log w)$]),
$g_3\sim-\Lambda^3/36$ (from
$\frac13-\frac32+1=-\frac16$, divided by $6$ [PROVED]),
$c_3\sim-m_0\Lambda^3/36$, $u\to3/2$, $\rho'''(3/2)=-16/27$.
Hence the first omitted term, in $I/(xm_0)$ normalisation,
$$
R=\frac{D_3}{L^3}+o\!\left(\frac{\Lambda^2}{L^3}\right),\qquad
D_3=27\kappa_3/m_0\sim\frac{4e^{-\gamma}}9\Lambda^2
\approx0.249\,\Lambda^2,
$$
i.e. $R\asymp(\log\log Y)^2/L^3\gg\log\log Y/L^3$
[conditional on the third-order structured expansion with
$o(\Lambda^2/L^3)$ error for this sequence: DERIVABLE, same
$\Lambda_Q$ adaptation; not proved here]. So US2's absolute
remainder is false as stated; absorbing $D_3/L$ into $D_2$
would require an $L$-dependent coefficient
$\asymp\Lambda^3/L$ in $D_2/D_0$, destroying the structured
class and making the statement vacuous [PROVED logic].
Correct shape: $R=O\bigl(D_0(1+S_1)^3/L^3\bigr)$ — $D_0$-weighted,
cubic in $S_1$ (Directive 07 US2$'$), still DERIVABLE not
proved, and subject to §6.

## 6. Boundary $u=2$ (and $u=3$): $\rho$ regularity, boundary layer

$\rho\in C^1$, $\rho''$ jumps at $u=2$ [PROVED]:
$\rho''(2^-)=1/4$ (from $1/u^2$ on $[1,2]$),
$\rho''(2^+)=3/4$ (from $\rho'+u\rho''=-\rho'(u-1)$,
$\rho'(1^+)=-1$); jump $+1/2$. $\rho'''$ jumps at $u=2$
($-1/4\to-5/4$) and at $u=3$ (jump $-1/6$); $\rho''$ is
continuous at $u=3$ [PROVED]. Consequences:

- $\kappa_0,\kappa_1$ are fine uniformly through $u=2$
  ($\rho,\rho'$ continuous; smoothing of $\rho'$ over
  $\Delta u\asymp1/\ell$ perturbs $\kappa_1/\ell$ by
  $O((1+S_1)/\ell^2)$, absorbed in $\kappa_2$ layer).
- $\kappa_2$ (write $\kappa_2=G_Q(1)c_2\rho''(u)$,
  $c_2=\frac{m_2}{2}+m_1(\gamma+g_1)
  +m_0(-\gamma_1+\gamma g_1+g_2)$) with fixed $\rho''(u)$ is
  **not** uniform in
  $|u-2|\lesssim1/\ell$ ($=3/L$; Directive 07's "$1/L$" is the
  right order, wrong constant). The true coefficient is a
  boundary-layer function
  $\mathcal B_2(u,\ell;\Phi,Q):=
  \ell^2\bigl[I/(xG_Q(1))-m_0\rho(u)
  -(m_1+m_0(\gamma+g_1))\rho'(u)/\ell\bigr]$,
  with $\mathcal B_2=c_2\rho''(u)+o((1+S_1)^2)$ for
  $|u-2|\ge\delta>0$ fixed, $\mathcal B_2=O((1+S_1)^2)$ in the
  layer, limits $c_2/4$, $3c_2/4$ as $\ell(u-2)\to\mp\infty$
  [DERIVABLE]. Formal Mellin (§4) shows $\mathcal B_2$ in the
  layer depends on the whole factor $M(i\tau)$,
  $\tau=O(1)$ — i.e. on $\widehat\Phi(1+i\tau)$,
  $G_Q(1+i\tau)/G_Q(1)$, $\delta\zeta(1+i\tau)$ beyond their
  Taylor data $m_k,g_1,g_2$ — because
  $\phi(w)=\frac1w-\frac{e^{-w}}{w^2}+\frac{e^{-w}}{w^3}
  +\frac12\frac{e^{-2w}}{w^3}+\cdots$ and the $e^{-2w}$ term
  samples $M(w/\ell)$ at $|w|\asymp\ell$ [HEURISTIC/formal
  identification]. Therefore Directive 07's definition
  $\rho''_{\mathrm{sm}}$ = "$\Phi$-average of
  $\rho''(u+\log t/\ell)$" is **unjustified and in general
  wrong**: it captures only the one-sided $\Phi$ smoothing
  ($\log t\in[-\log2,0]$), not the intrinsic $\Lambda_Q$
  smoothing, and it is insensitive to $G_Q(1+i\tau)$ variation
  at fixed $S_1,S_2$. Using it, the pointwise error in the
  layer is $\Theta(|c_2|/\ell^2)$ in general — same order as
  the $D_2$ term itself — so US2$'$ as literally stated in
  Directive 07 §4 (with that $\rho''_{\mathrm{sm}}$) is not
  established in the layer. Its further claim of
  $\Theta(D_0(1+S_1)^2/L^2)$ error for fixed $\rho''(u)$ also
  needs $|c_2|\gtrsim(1+S_1)^2$; $c_2$ can be small/vanish for
  particular $\Phi,Q$ [PROVED from formula].
- At $u=3$ ($b'=1$): only $\rho'''$ jumps, so the layer error
  is $O((1+S_1)^3/\ell^3)$, absorbed by the corrected
  remainder [DERIVABLE]. No $\mathcal B_3$ needed at this order.
- For the $C_d$ application, $\mathcal B_2$'s dependence on
  $Q$ through $G_Q(1+i\tau)$ is not in the polynomial
  coefficient class; Directive 07 §5's $D_2$ contribution
  bound is therefore incomplete in the layer
  ($b'\asymp Y^{1/3}$, $\alpha_b\approx1/3$, width
  $\Delta\alpha\asymp1/L$). Absolute summation there is too
  weak by $\asymp L$; $\mu(b')$ cancellation must be recovered
  via a $\tau$-integral coefficient-class extension
  (marking weights from
  $(1+1/p)/(1+p^{-1-i\tau})=1+O(1/p)$) [OPEN/DERIVABLE, not
  executed]. BV in $\alpha_b$ for fixed $Q$ is fine
  (variation $O((1+S_1)^2)$), but $Q$ varies with $b'$.

## 7. Errors in the stated US2-Uniform / Directive 06 §6 / Directive 07 §3–4

1. **Singular series** $S(b'd)$: missing $6/\pi^2$, missing
   $2/3$, spurious $p>z$ factors (§2). Factor $\pi^2/4$ error
   in $\kappa_0$. [PROVED modulo leading asymptotic]
2. **Remainder** $O(\log\log Y/L^3)$ absolute: false,
   primorial term $\asymp(\log\log Y)^2/L^3$ (§5).
   [Conditional on DERIVABLE third-order expansion]
3. **Coefficient class** "$D_j/D_0$ polynomial in additive
   sums $\sum O((\log\ell)^k/\ell^k)$": literal mismatch —
   $D_2$ contains $S_2=\sum(\log p)^2p/(p+1)^2\asymp\Lambda^2/2$
   primorial, while $\sum(\log\ell)^2/\ell^2=O(1)$. The class
   must be widened to marking weights $w_p=O((\log p)^k/p)$
   (any fixed $k$); the $\mu$-mean lemma then still works
   since $w_p/p$ is summable [DERIVABLE], but as stated US2
   does not contain its own $D_2$. Same for $S_3$ at next order.
4. **$u=2$ smoothing**: $\Phi$-average $\rho''_{\mathrm{sm}}$
   unjustified/wrong kernel; correct object $\mathcal B_2$
   (§6). US2$'$ pointwise in the layer not established as
   stated. [Formal Mellin; execution OPEN]
5. **$B_Q$ identity / Selberg–Delange paragraph** (Directive 07
   §3): false identity, inexact $a_2$ sum (§2). Final
   $D_1,D_2$ formulas survive via $\zeta_zG_Q$ (§4).
6. **Unspecified hypotheses**: $\Phi$ regularity/fixedness,
   $m_0\ne0$, $d$/$b'$ squarefree (irrelevant but must be
   said), distinct-prime products, $L$ vs $\ell$ factors
   $3,9$, Stieltjes sign convention (§§1,4). Sharp $\Phi$ is
   not covered by Mellin decay but coefficients still hold
   via Stieltjes (§3) — Directive 06's exclusion is
   conservative, not an error.
7. **Saddle-point shortcut**: expanding the
   Hildebrand–Tenenbaum prefactor at $\sigma_Q$ gives wrong
   $1/\ell$ coefficients (exclusion $-\xi(u)S_1$ vs correct
   $(\rho'/\rho)S_1$ type terms); Directive 07's warning is
   correct and must be retained [PROVED warning there].
   Standard HT/Dickman citations give only relative
   $O(1/\ell)$, swamping $\kappa_1$ (Directive 06 §5,
   PROVED arithmetic).

## 8. Corrected statement (strongest honest form)

**US2$''$ [DERIVABLE, not proved here or in sources].**
Uniformly for odd $d\le L^B$, $(b',2d)=1$, $b'\le\sqrt Y$,
$u\in[3/2,3]$, fixed $\Phi$ as in §1(a)–(c):
$$
\frac{I(b';d)}{x}
=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{G_Q(1)\,\mathcal B_2(u,\ell;\Phi,Q)}{\ell^2}
+O_\Phi\!\left(\frac{G_Q(1)(1+S_1)^3}{\ell^3}\right),
$$
$\kappa_0,\kappa_1$ as §4, $\mathcal B_2$ as §6
($=c_2\rho''(u)$ for $|u-2|\ge\delta$, $O((1+S_1)^2)$ in the
layer). Equivalently in $L$-normalisation ($m_0\ne0$):
$I=xm_0[D_0+D_1/L+D_2^{\mathcal B}/L^2+R]$,
$|R|\ll_\Phi D_0(1+S_1)^3/L^3$.
Execution requires the uniform-in-$Q$ $\Lambda_Q$ adaptation
(or de la Bretèche–Tenenbaum class membership for $f_Q$ plus
boundary/$\Phi$ transfer), including the $\mathcal B_2$
kernel and, for $C_d$, the $\tau$-integral coefficient-class
extension in the layer. None of this is in the literature as
stated (Directive 07 §2 audit stands).

Numeric sanity [VERIFIED-TO-BOUND, illustration only]:
$z=1000$ ($\ell\approx6.91$), $u=2$, $Q=\{2\}$, normalised
$C_c^\infty$ bump $\Phi$ on $(1/2,1)$ ($m_0=1$,
$m_1\approx-0.289$): exact enumeration $I/x\approx0.075910$;
$\kappa_0\approx0.124379$, $\kappa_0+\kappa_1/\ell\approx
0.075762$, adding midpoint-$\rho''$ $\kappa_2/\ell^2$ gives
$\approx0.073528$. $\kappa_1$ sign/magnitude confirmed;
$\ell$ is far too small to test $\kappa_2$ or the §6 kernel.

## 9. Ledger

| Claim | Label |
|---|---|
| Local factors, $G_Q(1)=\frac4{\pi^2}\prod_{p\mid b'd,p\le z}\frac p{p+1}(1+o(1))$; $p>z$ exclusion exactly irrelevant | PROVED |
| Proposed $S(b'd)$ missing $6/\pi^2$, $2/3$; overstates by $\pi^2/4$ | PROVED modulo leading asymptotic |
| $\kappa_0=G_Q(1)m_0\rho(u)$; density-derivative trap; sharp-$\Phi$ coefficients | DERIVABLE / PROVED algebra |
| $\kappa_1,\kappa_2$ formulas §4; Directive 07 $D_1,D_2$ (away $u=2$) correct; $h_1,h_2$ reconciliation | PROVED algebra conditional on model expansion |
| $B_Q$ identity false; $a_2$ sum inexact | PROVED |
| Primorial sizes; $R\asymp(\log\log Y)^2/L^3$; US2 remainder false | PROVED sizes; falsification conditional on DERIVABLE 3rd-order expansion |
| $\rho''$ jump $1/4\to3/4$ at $u=2$; $\rho'''$ jumps at $2,3$ | PROVED |
| $\mathcal B_2$ boundary layer; $\Phi$-average kernel unjustified | DERIVABLE / formal Mellin; execution OPEN |
| Coefficient class must widen to $w_p=O((\log p)^k/p)$; layer $\tau$-extension for $C_d$ | DERIVABLE / OPEN |
| US2$''$ uniform expansion | DERIVABLE, not proved |
| MIN / BIL-MAIN / separation / Goldbach | OPEN |

**Stop point:** coefficients are now pinned exactly
($\kappa_0,\kappa_1$, $\kappa_2$ away from $u=2$, $\mathcal B_2$
in the layer); what remains is execution of the uniform-in-$Q$
expansion and the layer coefficient-class extension. No
manufactured constant; the $\pi^2/4$ singular-series error and
the $(\log\log Y)^2/L^3$ remainder obstruction must be
corrected wherever US2-Uniform is quoted.
