# DYAS Directive 10 — Workstream B: uniform remainder falsification

Date: 14 December 2026. Sources: `directive07-us2.md`,
`directive06-missionA.md`, `directive08-bivariate-B.md`.
Labels: PROVED / DERIVABLE / CONDITIONAL / FALSE / OPEN.
No fixed-modulus, character, or fixed-$N$ inference is made;
$I$ below is an exclusion-set (principal-type) count only
(cf. `directive08-bivariate-B.md` §7: US2$'$ implies none of
MAJ-C$^*$).

## Verdict: FALSE as a structured expansion

Frozen objects: $L=\log Y$, $\ell=\log z=L/3$, $z=Y^{1/3}$,
$x=Y/b'$, $u=\log x/\log z\in[3/2,3]$, $b'\le\sqrt Y$,
$(b',2d)=1$, $d\le L^B$,
$$
I(b';d)=\sum_{\substack{n\le x,\ P^+(n)\le z\\ \mu^2(n)=1,\ (n,2db')=1}}
\Phi(n/x),
$$
$\Phi$ smooth, supported in $[1/2,1]$ (inherited convention,
Directive 06 §2; $n\le x$ is then redundant),
$m_k=\int\Phi(t)(\log t)^k\,dt$. Proposed:
$$
I=xS(b'd)\Bigl[\kappa_0+\frac{\kappa_1+E_1}{\ell}
+\frac{\kappa_2+E_2}{\ell^2}\Bigr]
+O_B\!\Bigl(\frac{x\log\log Y}{L^3}\Bigr),\quad
S(b'd)=\prod_{p\mid b'd}\Bigl(1+\frac1p\Bigr)^{-1},
$$
$E_j\ll\sum_{p\mid b'd}\frac{\log p}{p}=:\Sigma$, $\kappa_j$ smooth.

**This is FALSE in every reading that carries content**
[CONDITIONAL on the DERIVABLE structured expansion of
Directive 07 §§3–4, whose status is inherited throughout;
no literature theorem proves that expansion as stated, §6]:

1. **$E_2$ bound is the wrong power.** Factoring out $S$ does
   not linearise the exclusion dependence: $E_1$ is genuinely
   $\Theta(S_1)$ but $E_2$ is genuinely
   $\Theta(S_1^2)$ on primorial $b'$ (§3), while
   $\Sigma\asymp S_1\asymp\log\log Y$. Ratio $\asymp\log\log Y\to\infty$.
2. **Remainder is too small by $\log\log Y$ on primorial $b'$.**
   The cubic term is $\Theta(x(\log\log Y)^2/L^3)$, not
   $O(x\log\log Y/L^3)$ (§3). This is exactly the US2
   falsification of Directive 07 §4, unrescued by the
   $S$-factorisation: $S\asymp1/\log\log Y$ there, so the
   proposed remainder is $\log\log Y$ times smaller than the
   true next term, while for $b'=d=1$ it is $\log\log Y$ times
   *larger* than needed. An absolute-in-$x$ remainder cannot
   be right at both ends; the correct scale is relative to
   $xS(1+S_1)^3$ (§7).
3. **$\kappa_j$ are not smooth.** $\kappa_0\propto\rho(u)$ is
   $C^1$ with $\rho''$ jumping $1/4\to3/4$ at $u=2$;
   $\kappa_1\propto\rho'(u)$ is continuous with derivative
   jump at $u=2$; pointwise $\kappa_2\propto\rho''(u)$ is
   discontinuous at $u=2$ (§4). $\Phi$-smoothing mollifies
   the kink over width $\asymp1/\ell$ for each fixed $Y$ but
   with derivative $\asymp\ell$: no $Y$-independent smooth
   $\kappa_2$ works, and using either one-sided value costs
   $\Theta(x/\ell^2)$ in the window $|u-2|\lesssim1/\ell$,
   swamping the proposed remainder.
4. **Factor 2 / specification gaps** (§2): if $d$ even is
   allowed, $d=1$ vs $d=2$ is an exact counterexample to the
   $S(b'd)$ normalisation; $S$ must be truncated at $p\le z$
   or the prime $p>z$ in $b'$ is spurious (harmless only
   because the error is $O(x/z)$).

The only rescue is vacuous: if $E_j$ are merely existential
quantities subject to the bound, higher-order terms can be
absorbed into $E_1$ (cost $\Theta((\log\log Y)^2/\ell)=o(1)$
on primorial $b'$), making the statement absorption-true
modulo US2$'$ once smoothness is relaxed to piecewise-smooth
— and useless, since $E_1$ then depends on $Y,\ell,u$ in
non-additive form and the coefficient-class lemma
(Directive 07 §5) no longer applies (§5). With literal
smoothness it stays false even existentially, because
prime $b'$ pins $\kappa_0,\kappa_1$ to $\rho,\rho'$ exactly.

Strongest correct form: §7 (= US2$'$ mapped into this
normalisation). Status DERIVABLE, not proved; MIN/BIL-MAIN/
separation/Goldbach OPEN, untouched.

## 1. Mapping to Directive 07 coefficients [DERIVABLE]

Assume $d$ odd (see §2 for $d$ even). Put
$Q=\{2\}\cup\{p\mid b'd:p\le z\}$,
$S_z=\prod_{p\mid b'd,p\le z}\frac{p}{p+1}$,
$S_1(Q)=\sum_{\ell\in Q}\frac{\log\ell}{\ell+1}$,
$S_2(Q)=\sum_{\ell\in Q}\frac{(\log\ell)^2\ell}{(\ell+1)^2}$,
$c_{\rm sq}=\sum_\ell\frac{2\log\ell}{\ell^2-1}=O(1)$,
$C_\Phi=4m_0/\pi^2$. Directive 07 §3 gives, with
$D_0=c_E\rho(u)\prod_{\ell\mid b',\ell\le z}\frac{\ell}{\ell+1}$,
$c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\frac{\ell}{\ell+1}$:
$m_0D_0=C_\Phi\rho(u)S_z$ (the $2/3$ from $\ell=2$ is inside
$C_\Phi$; $S(b'd)$ as proposed omits it, so $\kappa_0$ must
absorb it). Since $3/L=1/\ell$, $9/L^2=1/\ell^2$:
$$
\kappa_0=C_\Phi\rho(u),\qquad
\kappa_1+E_1=C_\Phi\rho'(u)\Bigl[S_1(Q)+c_{\rm sq}+\gamma
+\frac{m_1}{m_0}\Bigr],
$$
$$
\kappa_2+E_2=C_\Phi\rho''_{\rm sm}(u,\ell)\,
\Bigl[\frac{\mu_2}2+h_1\mu_1+h_2\Bigr],
$$
$\mu_1=1+m_1/m_0$, $\mu_2=m_2/m_0+2m_1/m_0$,
$h_1=\gamma-1+c_{\rm sq}+S_1(Q)$,
$h_2=(1-\gamma-\gamma_1)+(\gamma-1)(c_{\rm sq}+S_1(Q))
+\frac12[(c_{\rm sq}+S_1(Q))^2+c_{\rm sq}'-S_2(Q)]$,
$\rho''_{\rm sm}$ the $\Phi$-average of
$\rho''(u+\log t/\ell)$ (Directive 07 §3). Splitting off the
$\ell=2$ parts $s_{20}=\frac{\log2}3$,
$S_1'=\sum_{p\mid b'd,p\le z}\frac{\log p}{p+1}$,
$S_2'=\sum_{p\mid b'd,p\le z}\frac{(\log p)^2p}{(p+1)^2}$:
$$
E_1=C_\Phi\rho'(u)S_1',\qquad
\kappa_1=C_\Phi\rho'(u)\Bigl[s_{20}+c_{\rm sq}+\gamma
+\frac{m_1}{m_0}\Bigr],
$$
$$
E_2=C_\Phi\rho''_{\rm sm}\Bigl[(\mu_1+h_{10}+s_{20})S_1'
+\tfrac12\bigl(S_1'^2-S_2'\bigr)\Bigr],\qquad
h_{10}=\gamma-1+c_{\rm sq},
$$
$\kappa_2=C_\Phi\rho''_{\rm sm}B_{20}$ with $B_{20}$ the
$S_1'=S_2'=0$ value of the bracket. This is the *only*
structured reading: $E_j$ polynomial in the additive
exclusion sums $S_1',S_2'$, as the coefficient-class lemma
requires. Note $E_1$'s bound is correct and sharp:
$|E_1|\ll S_1'\le\Sigma$. $E_2$'s is not: it contains
$\frac12(S_1'^2-S_2')$, and $S_2'$ alone can exceed
$\Sigma$ by a factor $\log p$ (§5, single large prime).

## 2. Specification flaws: factor 2, primes $>z$, $\Phi$ [PROVED]

- **$d$ even.** $(b',2d)=1$ forces $b'$ odd but says nothing
  about $d$. If $d$ even is allowed: $b'=1$, $d=1$ vs $d=2$
  give *identical* $I$ (both impose $(n,2)=1$; $(n,4)=1$ is
  the same condition) but $S(1)=1$, $S(2)=2/3$, same $u=3$,
  $E_j=O(1)$. Subtracting the two proposed formulas forces
  $\kappa_0(3)=O(1/\ell)$, contradicting
  $\kappa_0(3)=C_\Phi\rho(3)>0$ [DERIVABLE, §1]. So either
  $d$ odd is a tacit hypothesis (as in Directive 06/07,
  where it is forced by the architecture) or $S$ must be
  $\prod_{p\mid2b'd}(1+1/p)^{-1}$. As stated, FALSE.
- **Prime $p\mid b'$, $p>z$.** Exclusion of $p$ is vacuous
  ($P^+(n)\le z<p$), so $I$ does not see the factor
  $p/(p+1)$ in $S(b'd)$; Directive 07's $D_0$ correctly
  truncates at $\ell\le z$. Harmless numerically: at most
  one such prime divides $b'\le\sqrt Y$ (two would exceed
  $z^2=Y^{2/3}$), none divides $d\le L^B$, and the spurious
  relative factor $1-O(1/p)=1-O(1/z)$ costs $O(x/z)\ll$
  proposed remainder. But $S_z$ is the correct object, and
  $E_1$ must not include $p$ (its structured value excludes
  it; including it errs by $O(\frac{\log p}{p\ell})$ in the
  bracket, also negligible). [PROVED]
- **$\Phi$ unspecified** in the proposal: support away from
  $0$, endpoint vanishing, and $m_0\ne0$ are all used.
  Sharp $\Phi=\mathbf1_{[1/2,1]}$ is a different proof
  (Directive 07 §4, via $\Psi_Q(T)-\Psi_Q(T/2)$), not Mellin
  decay. [audit]

## 3. Primorial counterexample [CONDITIONAL FALSE]

$d=1$, $b'=\prod_{2<p\le w}p$, $w=L/2-O(\log L)$, so
$b'\le\sqrt Y$, $u\to3/2$ (endpoint, $\rho$ analytic there:
$\rho''(3/2)=4/9$, $\rho'''(3/2)=-16/27\ne0$; no kink
confound). Mertens [PROVED]:
$$
S(b')\sim\frac{\pi^2e^{-\gamma}/4}{\log w}\asymp\frac1{\log\log Y},
\qquad
\Sigma\sim S_1'\sim\log\log Y,\qquad
S_2'\sim\tfrac12(\log\log Y)^2,\qquad
S_3'\sim\tfrac13(\log\log Y)^3 .
$$
Hence from §1:
$$
E_1\sim-\tfrac23C_\Phi\log\log Y=\Theta(\Sigma)\ \text{(bound sharp)},\qquad
E_2\sim C_\Phi\cdot\tfrac49\cdot\tfrac14(\log\log Y)^2
=\Theta\bigl((\log\log Y)^2\bigr)\gg\Sigma .
$$
The proposed $E_2\ll\Sigma$ fails by a factor
$\asymp\log\log Y$. This is not a constants issue: the
quadratic term $\frac12(S_1'^2-S_2')\sim\frac14(\log\log Y)^2$
is the second Taylor coefficient of the exclusion factor
$\prod_{p\in Q}(1+p^{-s})^{-1}$ at $s=1$; any structured
$E_2$ must contain it.

Even with $E_2$'s bound corrected to $\Theta((\log\log Y)^2)$,
the **remainder** fails: the cubic bracket coefficient is
$C_\Phi\rho'''(3/2)B_3$ with
$B_3=\frac16[S_1^3-3S_1S_2+S_3]+O((\log\log Y)^2)
\sim-\frac1{36}(\log\log Y)^3$ (Directive 07 §4:
$1-\frac32+\frac13=-\frac16$), so the next term of $I$ is
$$
xS\cdot\Theta\!\Bigl(\frac{(\log\log Y)^3}{\ell^3}\Bigr)
=\Theta\!\Bigl(\frac{x(\log\log Y)^2}{L^3}\Bigr)
\ \gg\ O_B\!\Bigl(\frac{x\log\log Y}{L^3}\Bigr).
$$
Scale check, as tasked: main term $xS\asymp x/\log\log Y$;
$E_1$-term $xS\Sigma/\ell\asymp x/L$; $E_2$-term
$xS(\log\log Y)^2/\ell^2\asymp x\log\log Y/L^2$; cubic
$x(\log\log Y)^2/L^3$. Each successive term is smaller by
$\asymp(\log\log Y)/L$, so the expansion is a genuine
asymptotic expansion — but its natural remainder after
$\ell^{-2}$ is $\Theta(x(\log\log Y)^2/L^3)$ here, and the
proposed $O(x\log\log Y/L^3)$ sits *between* the $\ell^{-2}$
term and the cubic term, i.e. it is not a remainder scale
the expansion possesses. Relative to $x$ the proposal asks
for bracket accuracy $O(\log\log Y/(SL^3))
=O((\log\log Y)^2/L^3)$ on primorial $b'$, while the cubic
bracket term is $\Theta((\log\log Y)^3/L^3)$. [CONDITIONAL
on Directive 07 §§3–4 structured expansion, exactly as
US2's falsification there.]

## 4. The $u=2$ kink and $\Phi$-smoothing [PROVED $\rho$ facts; CONDITIONAL cost]

$\rho(u)=1-\log u$ on $[1,2]$, $u\rho'(u)=-\rho(u-1)$:
$\rho'(2)=-1/2$, $\rho''(2^-)=1/4$,
$\rho''(2^+)=3/4$ (from $\rho'+u\rho''=-\rho'(u-1)$,
$\rho'(1^+)=-1$). So $\kappa_0=C_\Phi\rho$ is $C^1$, not
$C^2$, at $u=2$; $\kappa_1\propto\rho'$ is $C^0$ with
derivative jump $C_\Phi A_1/2$,
$A_1=s_{20}+c_{\rm sq}+\gamma+m_1/m_0>0.85$ for every
$\Phi$ supported in $[1/2,1]$ ($c_{\rm sq}>0.73$ from
$p=2,3$ alone, $m_1/m_0\ge-\log2$) [PROVED]; pointwise
$\kappa_2\propto\rho''(u)$ jumps by $\frac12C_\Phi B_{20}$.

$\Phi$-smoothing replaces $\rho''(u)$ by
$\rho''_{\rm sm}(u,\ell)$, the $\Phi$-average of
$\rho''(u+\log t/\ell)$, $t\in[1/2,1]$: continuous (indeed
smooth) in $u$ for fixed $\ell$, transition width
$\asymp1/\ell$ above $u=2$ (shifts $\log t/\ell\le0$ are
one-sided: at $u=2$ exactly, $\rho''_{\rm sm}\to1/4$, the
left value; at $u=2+\frac{\log2}\ell$, $\rho''_{\rm sm}\to
3/4$), $\sup_u|\partial_u\rho''_{\rm sm}|\asymp\ell$, total
variation $O(1)$. So smoothing restores continuity per-$Y$
but **not** a $Y$-independent smooth $\kappa_2$ with bounded
derivatives — which is what "kappa smooth" must mean to be
usable (coefficient-class lemma needs BV/$C^{0,1}$ in
$\alpha_b=\log b'/L$; BV survives, $C^{0,1}$ with
$Y$-independent constant does not, since
$d\alpha_b\asymp du$). Cost of ignoring it: sequences
$b'=p$ prime $\approx z$ ($u\to2$) and $b'=p$ prime
$\approx z/2$ ($u=2+\frac{\log2}\ell+o(1/\ell)$), $d=1$,
have $S=1-o(1)$, $\Sigma=o(1)$ (so $E_j=o(1)$ under the
proposed bound, no absorption possible), but their
$\ell^{-2}$ bracket coefficients differ by
$\frac12C_\Phi B_{20}+o(1)$; a fixed continuous $\kappa_2$
cannot track both, and the discrepancy in $I$ is
$\Theta(x/\ell^2)$ whenever $B_{20}\ne0$ (generic $\Phi$;
$B_{20}$ can vanish for special $\Phi$ by continuity in
the moments, in which case this specific obstruction
moves to the $E_2$ part, where primorial $b'$ at $u\approx2$,
$w\sim L/3$, has bracket $\Theta((\log\log Y)^2)$ times the
same jump — but $E_2$'s bound is already dead there).
$\Theta(x/\ell^2)\gg O(x\log\log Y/L^3)$: remainder false
in the kink window independently of §3. [CONDITIONAL on
structured expansion for the coefficient values.]

Endpoints: $u=3/2$ is interior-analytic for $\rho$ — the
clean counterexample site. $u=3$ ($b'=1$ only): $\rho''$
continuous, $\rho'''$ jumps, but one-sided shifts
($t\le1$) give left derivatives, so the expansion itself
is fine; only literal smoothness fails ($\kappa_0\notin
C^3$, $\kappa_2\notin C^1$ at $u=3$). For bounded $b'>1$,
$|u-3|\asymp1/\ell$ and $\rho'''$-smoothing affects only
the $\ell^{-3}$ coefficient at $O(x/\ell^3)$, inside any
$O(x\log\log Y/L^3)$ allowance. [PROVED $\rho$ facts]

## 5. Case tests

| case | $S$ | $\Sigma$ | structured $E_2$ | verdict |
|---|---|---|---|---|
| primorial $b'$, $u\to3/2$, $d=1$ | $\asymp1/\log\log Y$ | $\sim\log\log Y$ | $\Theta((\log\log Y)^2)$ | $E_2$ bound + remainder FALSE (§3) |
| primorial $b'$, $u\approx2$ ($w\sim L/3$) | $\asymp1/\log\log Y$ | $\sim\log\log Y$ | $\Theta((\log\log Y)^2)$, $\rho''_{\rm sm}$ factor | same + kink (§4) |
| $d$ primorial, $d\le L^B$, $b'=1$, $u=3$ | $\asymp1/\log\log\log Y$ | $\sim\log\log\log Y$ | $\Theta((\log\log\log Y)^2)$ | $E_2$ bound FALSE; remainder scale OK if $E_2$ fixed (cubic $x(\log\log\log Y)^2/L^3\ll x\log\log Y/L^3$) |
| $d=p\sim L^B$ single prime, $b'=1$ | $1-o(1)$ | $\frac{B\log\log Y}{L^B}$ | $\asymp\frac{(\log p)^2}{p}=B(\log\log Y)\Sigma$ | $E_2\ll\Sigma$ FALSE as form (ratio $\to\infty$), term itself negligible vs remainder |
| $b'=p$ prime, $z<p\le\sqrt Y$ | spurious $p/(p+1)$ | $\frac{\log p}{p}$ tiny | $0$ structured ($p>z$ excluded) | fine after $S_z$ truncation; error $O(x/p)$ |
| $b'=p$ prime $\approx z$ or $z/2$ | $1-o(1)$ | $o(1)$ | $O(1)$ via $B_{20}\rho''_{\rm sm}$ | kink obstruction (§4) |
| highly composite, $b'=3^k$, $u\to3/2$ | $3/4$ | $O(1)$ | $O(1)$ | fine; repeated primes waste log-budget |
| $b'=d=1$, $u=3$ | $1$ | $0$ | $0$ | fine; remainder generous by $\log\log Y$ |
| $d$ even | — | — | — | FALSE as stated (§2) |

Extremality [PROVED sketch]: $\sum_{p\mid b'}\log p\le\log b'
\le L/2$ and $(\log p/p)/\log p=1/p$ decreasing, so by the
fractional-knapsack exchange $\Sigma$ is maximised (up to
$O(1)$) by the initial prime segment: primorial $b'$ is
the worst case, highly composite $b'$ with repeated primes
is strictly tamer since $I,S,\Sigma$ see only the radical
of $b'd$ (and $x=Y/b'$). Many small primes break $E_2$
through $S_1'^2$; one large prime breaks it through $S_2'$;
the bound $E_2\ll\Sigma$ is wrong in both regimes, for
different reasons. $d$ large polylog is intermediate:
$S_1(d)\sim\log\log\log Y$ at most, so $d$ alone kills the
$E_2$ bound but not the remainder.

**Existential-reading caveat** [DERIVABLE sketch]: if $E_j$
are not prescribed structured quantities but existentials
with $|E_j|\ll\Sigma$, one may absorb the $\ell^{-2}$
quadratic term and the cubic term into $E_1$:
$\delta E_1=E_2^{\rm struct}/\ell+O((1+S_1)^3/\ell^2)$,
which is $o(1)\ll\Sigma$ on primorial $b'$, $O(\Sigma)$
for single-large-prime $b'd$ (since
$\frac{(\log p)^2/p}{\ell}/\frac{\log p}{p}=\frac{\log p}\ell
\le1$ for $p\le z$), and unnecessary where
$S(1+S_1)^3\lesssim\log\log Y$ (remainder allowance already
covers the cubic). So with smoothness relaxed to
piecewise-smooth the existential statement is
absorption-true modulo US2$'$ — and vacuous: $E_1$ then
contains $S_1'^2/\ell$, $S_2'/\ell$, $\rho''_{\rm sm}$
dependence, i.e. is not an additive coefficient, and the
$\mu$-cancellation machinery (Directive 07 §5,
Directive 06 §4) cannot consume it. With literal
smoothness it is false even existentially: prime
$b'\approx Y^{1-u_0/3}$, $d=1$ gives $\Sigma=o(1)$,
$E_j=o(1)$, pinning $\kappa_0(u_0)=C_\Phi\rho(u_0)$,
$\kappa_1(u_0)=C_\Phi\rho'(u_0)A_1$ for every
$u_0\in[3/2,3]$ [CONDITIONAL on structured expansion],
and $\rho,\rho'$ are not smooth at $u=2$ with $A_1>0.85$
[PROVED]. Allowing $\kappa_j$ to depend on $Y$ with
unbounded derivatives is the same vacuity in other dress.

## 6. Literature: exact gaps [audit]

No located theorem proves the proposal or its §7 repair.

- **Hildebrand–Tenenbaum saddle (1986):**
  $\Psi(x,y)=x^\alpha\zeta(\alpha,y)/(\alpha\sqrt{2\pi\sigma_2})
  (1+O(1/u+\log y/y))$; at bounded $u$ the error is $O(1)$ —
  no asymptotic, plain $\Psi$ only.
  https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf
- **Hildebrand Dickman range:**
  $\Psi(x,y)=x\rho(u)(1+O_\varepsilon(\log(u+1)/\log y))$,
  relative $O(1/\ell)$ here, swamping both the $\ell^{-1}$
  coefficient and everything below. Plain $\Psi$.
  https://arxiv.org/pdf/2211.08973v3
- **de Bruijn–Saias $\Lambda(x,y)$:** arbitrary-order
  expansion $x\sum_j a_j\rho^{(j)}(u)/\ell^j$ for plain
  $\Psi$, $u$ away from integers $\le$ order; $f\equiv1$,
  no squarefree, no exclusion set $Q$, no $\Phi$.
  https://arxiv.org/pdf/2212.01949
- **de la Bretèche–Tenenbaum (2024), Thm 1.2 — closest:**
  for $f\in\mathcal H(z,\kappa;\beta,\mathfrak c,\delta)$,
  $\beta+\delta<3/5$, $(x,y)\in\mathcal G_\beta$,
  $u\in\mathcal V_{J_z}(y)$ (distance
  $>(\log\log y)^{1/\beta}/\log y$ above integers
  $\le\min(u,J+1)$):
  $\Psi(x,y;f)=x(\log y)^{z-1}\sum_{j\le J}a_j(f)
  \psi_z^{(j)}(u)/(\log y)^j
  +O(xR_z(u)(\log2u)^{J+1}/(\log y)^{J+2-z})$,
  uniform over the class; outside $\mathcal V$, extra jump
  term $xU_J$. https://arxiv.org/pdf/2305.06486
  With exponent $1$, $J=2$: the right shape for sharp
  cutoff, *provided* $f_Q(n)=\mu^2(n)\mathbf1_{(n,Q)=1}$
  lies in a fixed-parameter class uniformly in $Q$.
  It does not, or at minimum this is unverified and the
  evidence is against: fixed class parameters bound the
  Taylor coefficients $a_j(f)$ (Cauchy, from
  $\mathcal B(s)\ll(1+|\tau|)^{1-\delta}$ in the domain),
  but $a_2(f_Q)\asymp\log\log Y$ on primorial $Q$
  (Directive 07 §3) — equivalently
  $\mathcal B_Q(s)=\prod_{p\in Q}(1-p^{-s})
  \prod_{p\notin Q}(1-p^{-2s})$ is huge at points
  $s=1-r+i\tau$, $\tau\approx\pi/\log w$, where phases
  $p^{-i\tau}\approx-1$ align for $p\in(w/2,w]\subset Q$
  and $|\mathcal B_Q|\approx\exp(\sum_{p\sim w}p^{r-1})$.
  With $Q$-dependent parameters the error constant blows
  up with $Q$ and uniformity — the entire point — is lost.
  Remaining gaps even then: $\Phi$-smoothing transfer
  interacting with the $u=2$ jump term $U_J$, and $a_j(f_Q)$
  themselves encoding the $E_j$ growth of §1.
- Excluded-prime results (Soundararajan/Harper
  $\Psi_q(x,y)$) are first-order, $q\le y^{4\sqrt e-\delta}$,
  $\log x/\log q\to\infty$; here the exclusion modulus is
  up to $\asymp z^{3/2}$ with $\log x/\log q_Q\in[1,2]$.
  https://arxiv.org/pdf/0707.0299

## 7. Strongest reformulation [DERIVABLE, = US2$'$ mapped]

$d$ odd, $S_z,S_1',S_2',C_\Phi$ as §1, $\Phi$ fixed smooth
supported in $[1/2,1]$, uniformly in $b'\le\sqrt Y$,
$(b',2d)=1$, $d\le L^B$, $u\in[3/2,3]$:
$$
I=xS_z\Bigl[\kappa_0(u)+\frac{\kappa_1(u)+E_1}{\ell}
+\frac{\kappa_2^{\rm sm}(u,\ell)+E_2^{\rm sm}}{\ell^2}
+R\Bigr],\qquad
|R|\ll_\Phi\frac{(1+S_1(Q))^3}{\ell^3},
$$
with $\kappa_0,\kappa_1,E_1,\kappa_2^{\rm sm},E_2^{\rm sm}$
the explicit structured quantities of §1. Equivalently
absolute error $O_\Phi(xS_z(1+S_1(Q))^3/L^3)$:
$\Theta(x(\log\log Y)^2/L^3)$ primorial (sharp, §3),
$O(x/L^3)$ generic, $O(x(\log\log\log Y)^2/L^3)$ for
$d$ primorial polylog. Bounds:
$|E_1|\ll\Sigma_z:=\sum_{p\mid b'd,p\le z}\frac{\log p}{p}$;
$|E_2^{\rm sm}|\ll1+S_1'^2+S_2'\ll(1+S_1(Q))^2$, both sharp
in their regimes (§5). Regularity: $\kappa_0\in C^1$,
$\kappa_1\in C^0$, piecewise smooth with jumps in
$\kappa_0'',\kappa_1'$ at $u=2$; $\kappa_2^{\rm sm},
E_2^{\rm sm}$ smooth in $u$ for fixed $\ell$ via
$\rho''_{\rm sm}$, transition width $\asymp1/\ell$ at
$u=2$, derivative $O(\ell)$, BV $O(1)$ — BV being what the
coefficient-class lemma consumes. Away from the window,
$\rho''_{\rm sm}=\rho''(u)+O(1/\ell)$ at fixed distance.
Including the structured cubic term
$C_\Phi\rho'''_{\rm sm}B_3/\ell^3$ improves $R$ to
$O((1+S_1)^4/\ell^4)$ by the same method [DERIVABLE,
Directive 07 §4]. This is exactly US2$'$; it suffices for
the principal lemma with margin (Directive 07 §5:
$\sum_{b'}x|R|\ll Y(\log\log\log Y)^3/L^2$ after
$\mu$-summation) and implies nothing about characters,
$\beta$-twists, or fixed $N$ (Directive 08 §7).

## 8. Ledger

| Claim | Label |
|---|---|
| Coefficient mapping §1 ($E_1$ linear, $E_2$ quadratic in $S_1'$) | DERIVABLE (Directive 07 §3) |
| $E_2\ll\Sigma$ structured | FALSE primorial + single large prime |
| Remainder $O_B(x\log\log Y/L^3)$ structured | FALSE primorial (cubic $\Theta(x(\log\log Y)^2/L^3)$) + kink window $\Theta(x/\ell^2)$ |
| $\kappa_j$ smooth ($Y$-independent, bounded derivatives) | FALSE: $\rho''$ jump $1/4\to3/4$ at $u=2$ [PROVED $\rho$]; $\Phi$-smoothing width $1/\ell$, derivative $\asymp\ell$ |
| $S(b'd)$ normalisation, $d$ even allowed | FALSE exact ($d=1$ vs $2$); $d$ odd or $S(2b'd)$ required |
| $p>z$ in $S$ | spurious but $O(x/z)$, harmless; use $S_z$ [PROVED] |
| Existential $E_j$ + piecewise $\kappa$ | absorption-true modulo US2$'$, vacuous for coefficient-class use |
| Literature proves proposal | FALSE audit §6; BT24 closest, uniform class membership fails/unverified |
| §7 reformulation | DERIVABLE strongest form (= US2$'$), not proved |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, untouched |

**Final verdict: FALSE.** Allowing $E_j$ to depend on $b'd$
does not rescue the proposal: $E_1$'s dependence is linear
and correctly bounded, but $E_2$'s is quadratic
($\Theta((\log\log Y)^2)$ primorial, $\Theta((\log p)^2/p)$
single large prime) and the cubic term exceeds the
proposed remainder by $\log\log Y$ exactly where $S$ is
smallest. The repair is not a better constant but the
$S_z(1+S_1)^3$-relative remainder and $\rho''_{\rm sm}$
kink treatment of §7 — i.e. US2$'$, still DERIVABLE rather
than proved, with the $\Lambda_Q$ adaptation (or BT24
uniform class verification, which §6 argues cannot hold
with fixed parameters) as the outstanding execution.
