# DYAS Directive 13 — Workstream C: literature audit for US2$''$ + Lean status

Date: 14 December 2026. Sources: `directive07-us2.md`,
`directive10.md` (+ A/B/C), `lean/DyasResearch/Us2Interface.lean`
and the rest of `lean/`. Labels: PROVED / DERIVABLE (standard
method, adaptation not executed here or in sources) /
CONDITIONAL / FALSE / OPEN. No fixed-$N$ claim anywhere below;
US2$''$ is an averaged/principal-lemma input only.

## Verdict

**No located theorem proves US2$''$, and the closest one
provably does not apply uniformly in $Q$.** De la
Bretèche–Tenenbaum 2024, Thm 1.2 has exactly the right shape
(second-order friable Selberg–Delange expansion, jump term at
integers) but its uniformity is over a fixed-parameter class
$\mathcal H(\vartheta,\kappa;\beta,\mathfrak c,\delta)$, and
$f_Q(n)=\mu^2(n)\mathbf 1_{(n,Q)=1}$ leaves every such class
on primorial $Q$: $a_2(f_Q)\asymp\log\log Y$ whereas fixed
class parameters bound $a_2$ by Cauchy, and directly
$\mathcal B_Q(s)$ blows up like $\exp(c\,w^r/\log w)$ at
$s=1-r+i\pi/\log w$ inside the class domain [PROVED sketch
§3]. Every other candidate fails earlier: plain $\Psi$ only
(no squarefree, no $Q$), first order only (relative
$O(1/\ell)$ swamps $\kappa_1/\ell$), or wrong range
(excluded-prime/AP results). US2$''$ remains DERIVABLE via a
uniform-in-$Q$ $\Lambda_Q$ adaptation that nobody has
executed; it is not a citation.

**Lean:** `lake build` clean today (44 jobs, Lean 4.36.0,
core only, no Mathlib; headline axioms only
propext/Classical.choice/Quot.sound; no sorry/admit/
native_decide/axiom in code). But the existing
`Us2Interface.lean` encodes the **old, false** US2 remainder
$|R|\le K\log\log Y/L^3$ as its hypothesis definition, so
`principalLemma_of_us2` is a true implication from a
hypothesis that (modulo the DERIVABLE structured expansion)
no concrete $I$ satisfies. The US2$''$ interface update —
relative remainder, $f$-moment accumulation, $\mathcal B_2$
layer as named hypothesis, coefficient algebra — is pure
finite algebra over $\mathbb Q$ placeholders and can be
formalised now without axiomatising any analytic input (§6).
Nothing analytic (Dickman $\rho$, Mellin, $\zeta$, Mertens,
Siegel–Walfisz) is encodable in core Lean as-is; it must
stay in explicit hypotheses.

## 1. Frozen target and condition checklist

US2$''$ (Directive 10 §7). $L=\log Y$, $z=Y^{1/3}$,
$\ell=\log z=L/3$, $x=Y/b'$, $u=\log x/\ell\in[3/2,3]$,
$d$ odd $\le L^B$, $(b',2d)=1$, $b'\le\sqrt Y$, $\Phi$ fixed
smooth supported $[1/2,1]$, $Q=\{p:p\mid 2db'\}$,

$$
I(b';d)=\sum_{\substack{n\le x,\ P^+(n)\le z\\
\mu^2(n)=1,\ (n,2db')=1}}\Phi(n/x),\qquad
\frac{I}{x}=\kappa_0+\frac{\kappa_1}{\ell}
+\frac{G_Q(1)\,\mathcal B_2(u,\ell;\Phi,Q)}{\ell^2}
+O_\Phi\!\Bigl(\frac{G_Q(1)(1+S_1(Q))^3}{\ell^3}\Bigr),
$$

$\kappa_0=G_Q(1)m_0\rho(u)$,
$\kappa_1=G_Q(1)\rho'(u)[m_1+m_0(\gamma+g_1)]$,
$G_Q(1)=\frac4{\pi^2}\prod_{p\mid b'd,p\le z}\frac p{p+1}
(1+O(1/(z\log z)))$,
$g_1=c_{\rm sq}+S_1$, $S_1=\sum_{Q,p\le z}\frac{\log p}{p+1}$,
$\mathcal B_2=c_2\rho''(u)$ at fixed distance from $u=2$,
$O((1+S_1)^2)$ in the layer $|u-2|\lesssim1/\ell$
(Directive 10 §§4–5, 7).

A literature theorem proves this only if it simultaneously
handles:

- **C1 squarefree:** weight $\mu^2(n)$, local factor
  $1+p^{-s}$ ($p\notin Q$), density $6/\pi^2\times2/3$ —
  not plain $\Psi(x,z)$, not $\varphi(q)/q$.
- **C2 exclusion $Q$:** $(n,2db')=1$ with $Q$ varying with
  $b'$, $|Q|$ up to $\pi(L/2)$ (primorial $b'$), primes
  $p>z$ in $Q$ exactly irrelevant, $p=2$ always excluded.
- **C3 weighted $\Phi$:** smooth $\Phi(n/x)$ on $[1/2,1]$
  (sharp $\mathbf1_{[1/2,1]}$ acceptable only if the
  $\Phi$-transfer, incl. moments $m_0,m_1,m_2$ and the
  density-derivative term, is carried out).
- **C4 bounded $u$:** $u\in[3/2,3]$, i.e. $z=x^{1/u}$ huge
  relative to $x$; expansions must be in powers of $1/\ell$
  at *bounded* $u$, remainder $O(\ell^{-3})$ relative scale
  $G_Q(1)(1+S_1)^3$ — first-order relative $O(1/\ell)$ is
  useless (Directive 07 §5: accumulates to $O(Y)$).
- **C5 $u=2$ layer:** $\rho''$ jumps $1/4\to3/4$ at $u=2$
  (and $\rho'''$ at $u=3$); uniformity through
  $|u-2|\lesssim1/\ell$ needs a boundary-layer/jump term,
  not a fixed $\rho''(u)$ coefficient (Directive 10 §5).
- **C6 primorial uniformity:** implied constants independent
  of $Q$ as $S_1(Q)\sim\log\log Y$,
  $G_Q(1)\asymp1/\log\log Y$, $a_2(f_Q)\asymp\log\log Y$.
  This is the condition every candidate fails or never
  addresses; fixed-$Q$/fixed-$f$ theorems are insufficient
  by exactly the $\log\log Y$ that killed US2.

## 2. Theorem-by-theorem audit

| Candidate | Exact statement (shape) | C1 | C2 | C3 | C4 | C5 | C6 | Verdict |
|---|---|---|---|---|---|---|---|---|
| Hildebrand–Tenenbaum saddle 1986 | $\Psi(x,y)=\frac{x^\alpha\zeta(\alpha,y)}{\alpha\sqrt{2\pi\sigma_2}}(1+O(1/u+\log y/y))$, all $x\ge y\ge2$ | ✗ plain | ✗ | ✗ sharp | ✗ error $O(1)$ at bounded $u$ | ✗ | ✗ | No asymptotic at all here |
| Hildebrand/de Bruijn Dickman range | $\Psi=x\rho(u)(1+O_\varepsilon(\log(u+1)/\log y))$, $u\le e^{(\log y)^{3/5-\varepsilon}}$ | ✗ | ✗ | ✗ | △ range ok, order ✗ | ✗ | ✗ | Relative $O(1/\ell)$ swamps $\kappa_1$ |
| de Bruijn–Saias $\Lambda(x,y)$ | $\Psi=\Lambda(1+O_\varepsilon(e^{-(\log y)^{3/5-\varepsilon}}))$; $\Lambda=x\sum_j a_j\rho^{(j)}(u)/\ell^j+\cdots$ | ✗ $f\equiv1$ | ✗ | ✗ | ✓ arbitrary order, bounded $u$ | △ $\Lambda$ itself encodes kink; series needs $u$ away from integers | ✗ no $Q$ | Right *method*, wrong function |
| Gorodetsky $\Lambda$ under RH | $\Psi=\Lambda G(\beta,y)(1+o(1))$, $y\ge(\log x)^{3/2+\varepsilon}$ | ✗ | ✗ | ✗ | △ | △ | ✗ | Conditional, plain, first-order shape |
| **de la Bretèche–Tenenbaum 2024 Thm 1.1/1.2** | §3 below | ✓ via $f$ | △ via $f_Q$ **iff** class membership uniform | △ sharp; transfer DERIVABLE | ✓ $J=2$, error $O(x/\ell^3)$ shape | ✓ jump term $xU_J$ outside $\mathcal V$ | **✗ FALSE for primorial $Q$** | Closest; does not apply |
| Tenenbaum $\Psi_q$ 1993 | $\Psi_q(x,y)=\frac{\varphi(q)}q\Psi(x,y)(1+O(\frac{\log(1+u)\log(1+\omega(q))}{\log y}))$, $P^+(q)\le y$, $\omega(q)\le y^{1/\log(1+u)}$ | ✗ $\varphi(q)/q$, no $\mu^2$ | ✓ exclusion | ✗ | ✗ relative error $\asymp\log\log Y/\ell$ primorial | ✗ | ✗ error grows with $\omega(q)$ | First order, wrong density |
| Soundararajan/Harper AP | $\Psi(x,y;q,a)\sim\Psi_q/\varphi(q)$, $q\le y^{4\sqrt e-\delta}$, $\log x/\log q\to\infty$ | ✗ | △ AP modulus | △ smoothed versions exist | ✗ first order; here $\log x/\log q_Q\in[1,2]$ | ✗ | ✗ | Wrong problem/range |
| Classical Selberg–Delange (Tenenbaum II.5; BT 2021 remarks) | $M(x;f)=x\sum_j a_j(f)/(\log x)^j+\cdots$, $F=\zeta^\vartheta\mathcal B$ | ✓ via $f_Q$ | △ fixed $Q$ | ✗ non-friable ($u=1$) | ✗ powers of $1/\log x$, no $\rho$ | n/a | ✗ $\mathcal B_Q$ growth/derivatives $\sim(\log\log Y)^k$ | Supplies $a_j(f_Q)$ only |
| Squarefree-smooth counting expansion | none located (Booker–Pomerance etc. are residue-class results) | — | — | — | — | — | — | No citation exists |

Notes on the non-BT rows (all [audit], statements as in
Directive 07 §2 / Directive 10-B §6, rechecked against
sources below):

- **HT saddle.** Uniform for all $x\ge y\ge2$ is its virtue
  and its limit: at $u\in[3/2,3]$ the factor
  $1+O(1/u+\log y/y)$ is $1+O(1)$. Generalising the saddle
  to $F_Q(s)=\prod_{p\le z,p\notin Q}(1+p^{-s})$ is
  possible as a *method* but the prefactor expansion at
  bounded $u$ gives wrong $O(1/\ell)$ coefficients if done
  naively (tilted law is Dickman, not Gaussian; Directive
  07 §3 warning, PROVED). No second-order $Q$-uniform
  saddle theorem is in the literature.
- **Dickman range.** Range hypotheses are satisfied
  ($z$ is enormous), precision is not: we need the
  $\ell^{-1}$ and $\ell^{-2}$ coefficients *structured in
  $Q$* plus $\ell^{-3}$ remainder; relative $O(1/\ell)$
  unstructured accumulates to $O(Y)$ against main term
  $\Theta(Y/L)$ [PROVED arithmetic, Directive 07 §5].
- **de Bruijn–Saias.** Saias: if
  $\pi(x)=\mathrm{Li}(x)(1+O(e^{-(\log x)^a}))$ then
  $\Psi(x,y)=\Lambda(x,y)(1+O_\varepsilon
  (e^{-(\log y)^{a-\varepsilon}}))$ for
  $\log y\ge(\log\log x)^{1/a+\varepsilon}$, $a=3/5$
  (Vinogradov–Korobov). Our $\log z=L/3$ is deep inside the
  range, and $\Lambda$'s own series
  $x\sum a_j\rho^{(j)}(u)/\ell^j$ ($a_0=1$, $a_1=\gamma-1$)
  is the template for $\kappa_j$. But it is $f\equiv1$:
  no $\mu^2$, no $Q$, no $\Phi$, and the series form needs
  $u$ away from integers $\le$ order. Defining
  $\Lambda_Q$ (Buchstab recursion with weight
  $\mathbf1_{\rm sqfree,(n,Q)=1}$, or Mellin
  $F_Q=\zeta_zG_Q$) and proving
  $\Psi_Q^{\rm sqfree}=\Lambda_Q(1+\text{tiny})$ uniformly
  in $Q$ *is* the unexecuted adaptation — Saias's proof
  does not contain it.
- **$\Psi_q$/AP.** Exclusion alone is classical but only
  first-order with error deteriorating in $\omega(q)$;
  primorial $q_Q$ has $\omega(q_Q)\sim L/(2\log L)$, so
  even the *relative* error $\log(1+\omega(q))/\ell\asymp
  \log\log Y/\ell$ exceeds the whole $\kappa_1/\ell$ term.
  Density $\varphi(q)/q=\prod_{p\mid q}(1-1/p)$ is also the
  wrong local factor for C1 (needs $\prod p/(p+1)$ times
  $4/\pi^2$; Directive 10 §2).

## 3. BT 2024 in detail: hypotheses vs $f_Q$

Reference: R. de la Bretèche & G. Tenenbaum, *Friable
averages of complex arithmetic functions*, Funct. Approx.
Comment. Math. 71.1 (2024), 87–119; arXiv:2305.06486v6.
(Their exponent is called $z$; here $\vartheta$ to avoid
clashing with smoothness $z=Y^{1/3}$. Ours: $\vartheta=1$.)

**Class.** $f\in\mathcal H(\vartheta,\kappa;\beta,
\mathfrak c,\delta)$, $\beta+\delta<3/5$, means
$\mathcal F(s)=\zeta(s)^\vartheta\mathcal B(s)$ ($\sigma>1$)
with $\mathcal B$ holomorphic in
$\mathcal D=\{\sigma>1-\mathfrak c/(1+\log^+|\tau|)^
{(1-\delta-\beta)/(\beta+\delta)}\}$,
$\mathcal B(s)\ll(1+|\tau|)^{1-\delta}$ on $\mathcal D$
(1.3), truncation
$\mathcal B(s,y)=\mathcal B(s)+O(1/L_{\beta+\delta}(y))$
for $\sigma>1-\mathfrak c/(\log y)^{\beta+\delta}$,
$|\tau|\le L_{\beta+\delta}(y)$ (1.4), and a majorant
$\mathcal F^\dagger\in\mathcal E_\kappa(\beta,\mathfrak c,
\delta)$. Uniformity in both theorems is over this class
with **fixed** parameters; implied constants depend on
them.

**Thm 1.1.** Uniformly $f$ in class, $(x,y)\in\mathcal
G_\beta=\{x\ge3,\ e^{(\log x)^{1-\beta}}\le y\le x\}$:
$\Psi(x,y;f)=\Lambda_f(x,y)+O(xR_\vartheta(u)/
L_{\beta+\delta/2}(y))$, $L_c(y)=e^{(\log y)^c}$.

**Thm 1.2.** $J\ge m_\vartheta:=\lceil\Re\vartheta\rceil$,
$J_\vartheta=J+1-m_\vartheta$,
$\mathcal V_{J_\vartheta}(y)=\{u\ge1:\min_{1\le j\le
\min(u,J_\vartheta+1)}(u-j)\ge e_y\}$,
$e_y=(\log\log y)^{1/\beta}/\log y$: uniformly $f$ in
class, $(x,y)\in\mathcal G_\beta$, $u\in\mathcal V$,
$$
\Psi(x,y;f)=x(\log y)^{\vartheta-1}\sum_{j\le J}
\frac{a_j(f)\psi_\vartheta^{(j)}(u)}{(\log y)^j}
+O\!\Bigl(\frac{xR_\vartheta(u)(\log2u)^{J+1}}
{(\log y)^{J+2-\vartheta}}\Bigr),
$$
$a_j(f)$ from $s^\vartheta\mathcal F(s+1)/(s+1)=
\sum a_j(f)s^j$ ($|s|<\mathfrak c$); for
$u\notin\mathcal V$, $\vartheta\in\mathbb Z$, add jump term
$xU_J(x,y;f)$ built from $\delta_{\vartheta,\ell,j}=
\varrho_\vartheta^{(j)}(\ell)-\varrho_\vartheta^{(j)}
(\ell-0)$ and tail integrals $W_j$ of $d\nu_{y,f}$.

**Specialisation that would be needed.** $\vartheta=1$,
$J=2$ (so $m_\vartheta=1$, $J_\vartheta=2$,
$\psi_1=\varrho_1=\rho$), $y=z$, $x=Y/b'$:
$\Psi(x,z;f_Q)=x[a_0\rho(u)+a_1\rho'(u)/\ell+
a_2\rho''(u)/\ell^2]+O(xR_1(u)/\ell^3)$ for
$u\in\mathcal V_2(z)$, plus $xU_2$ in the layers
$u\approx2,3$. Check against C1–C6:

- C4 range: $(x,z)\in\mathcal G_\beta$ ✓ ($z=Y^{1/3}$,
  $x\ge\sqrt Y$). Error size $O(x/\ell^3)$ ($R_1(u)\asymp
  \rho(u)$ bounded on $[3/2,3]$) is *sufficient*:
  US2$''$ allows $xG_Q(1)(1+S_1)^3/\ell^3$, which is
  $\asymp x(\log\log Y)^2/\ell^3$ primorial and
  $\asymp x/\ell^3$ generic. So the *conclusion* shape is
  strong enough; only the hypotheses fail.
- C5 layer: $\mathcal V_2(z)$ excludes
  $u-2<e_z$ and $u-3<e_z$,
  $e_z=(\log\ell)^{1/\beta}/\ell\gg1/\ell$; outside
  $\mathcal V$ the jump term $xU_2$ is exactly a
  $\mathcal B_2$-type object. Shape ✓, but $U_2$ depends
  on $f_Q$ through $W_j(\cdot,z;f_Q)$, i.e. through the
  whole Mellin factor — consistent with Directive 10 §5
  ($\mathcal B_2$ is not a $\Phi$-average of $\rho''$),
  and its coefficient-class behaviour in $b'$ would still
  need the $\tau$-integral extension [OPEN/DERIVABLE].
- C3 $\Phi$: BT is sharp-cutoff. Transfer via Stieltjes,
  $I=-\int\Psi(t,z;f_Q)\Phi'(t/x)\,dt/x$ over
  $t\in[x/2,x]$ ($u_t=u+\log(t/x)/\ell$), is DERIVABLE
  *given* the sharp expansion uniformly in $t$ including
  jump term; it produces the $m_1,m_2$ moment structure
  and $\mathcal B_2$ as integrated jump. Not in BT.
- C1/C2 form: $f_Q$ is multiplicative,
  $\mathcal F_Q(s)=\prod_{p\notin Q}(1+p^{-s})
  =\zeta(s)\mathcal B_Q(s)$,
  $\mathcal B_Q(s)=\prod_{p\in Q}(1-p^{-s})
  \prod_{p\notin Q}(1-p^{-2s})$, holomorphic for
  $\sigma>1/2$ [PROVED algebra]. Majorant: $f_Q\le1$,
  $\mathcal F^\dagger=\zeta$ ($\kappa=1$) is in class ✓.
  Truncation (1.4) at $y=z$ is plausibly fine (tail
  factors $1+O(1/(z\log z))$ near $\sigma=1$; the narrow
  $\sigma$-window in (1.4) excludes the blowup below)
  [DERIVABLE, not checked line-by-line].
- **C6 class membership: FALSE uniformly in $Q$**
  [PROVED sketch]. Two routes.
  (i) *Coefficients.* Fixed $(\beta,\mathfrak c,\delta)$
  plus (1.3) bound $\mathcal B$ on a fixed disc
  $|s-1|\le\mathfrak c/2\subset\mathcal D$, hence by
  Cauchy $a_j(f)=O_{\mathfrak c,\delta}(1)$ for each fixed
  $j$. But $a_0(f_Q)=\mathcal B_Q(1)\asymp1/\log\log Y$,
  $a_1(f_Q)=O(1)$, $a_2(f_Q)\asymp\log\log Y$ on primorial
  $Q$ (Directive 07 §3, Directive 10 §4: $g_1\sim S_1$,
  $g_2\sim S_1^2/2$, $a_2\sim G_Q(1)g_2$). Contradiction
  for large $Y$: no fixed-parameter class contains all
  $f_Q$.
  (ii) *Direct blowup.* Primorial $b'=\prod_{2<p\le w}p$,
  $w\sim L/2$, $d=1$. At $s=1-r+i\tau$,
  $\tau=\pi/\log w$, $0<r<\min(\mathfrak c/2,1/2)$ fixed
  (so $s\in\mathcal D$, $(1+|\tau|)^{1-\delta}=O(1)$):
  $\log|\mathcal B_Q(s)|=-\Re\sum_{p\le w}p^{-s}
  +O(\sum_p p^{-2+2r})+O(1)$, and
  $\sum_{p\le w}p^{-1+r-i\tau}$ has real part
  $\sim -\,r\,w^r/((r^2+\tau^2)\log w)$ by partial
  summation (PNT; endpoint $t=\log w$ dominates,
  $e^{-i\tau\log w}=-1$). Hence
  $|\mathcal B_Q(s)|\ge\exp(c_r w^r/\log w)$, violating
  (1.3) with any $Q$-independent constant. This is the
  analytic face of $S_1\to\infty$: exclusion of all small
  primes makes $\mathcal B_Q$ tiny at $s=1$ and huge
  just left of $1$ at the aligning frequency.
  Letting $\mathfrak c=\mathfrak c_Q\to0$ does not rescue
  a citation: BT uniformity/constants depend on
  $\mathfrak c$, and (ii) forces
  $\mathfrak c_Q\ll1/\log L$ before the blowup is even
  excluded from $\mathcal D$; tracking that dependence
  through Thm 1.2 is new work, i.e. the $\Lambda_Q$
  adaptation under another name.

**Conclusion §3:** BT 2024 proves US2$''$ for each *fixed*
$Q$ (fixed $b',d$, $Y\to\infty$, modulo $\Phi$-transfer)
and gives the correct template incl. jump term, but the
uniform-in-$Q$ statement — the entire content at primorial
$b'$ — is outside its hypotheses, provably. Citing it for
US2$''$ would conceal exactly the $\log\log Y$ uniformity
that falsified US2/US2-Uniform.

## 4. What an actual proof must execute (not in literature)

Either route is DERIVABLE-shaped, neither executed:

1. **$\Lambda_Q$ adaptation.** Define $\Lambda_Q$ via
   Buchstab recursion/Mellin $F_Q=\zeta_zG_Q$; prove
   $\Psi_Q^{\rm sqfree}(x)=\Lambda_Q(x)(1+O(e^{-c\ell^{3/5}}))$
   or directly the $\Phi$-weighted version, uniformly in
   $Q$ with $S_1(Q)=O(\log\log Y)$; evaluate $\Lambda_Q$
   to second order with $\mathcal B_2$ layer; then
   $\tau$-integral coefficient-class extension for
   accumulation (Directive 10 §6). Key estimates to prove:
   $G_Q(1+i\tau)/G_Q(1)$ bounds for $\tau=O(1)$ uniform
   in $Q$ (polynomial in $1+S_1$, *not* bounded — this is
   where BT's class is too rigid), tail decay from
   $\widehat\Phi$, PNT input at Saias strength.
2. **BT with $Q$-dependent parameters tracked.** Re-run
   Thm 1.1/1.2 proof with $\mathcal B_Q$ bounds
   $\ll(1+S_1)^A(1+|\tau|)^{1-\delta}$ on a $Q$-dependent
   domain and verify the error still lands at
   $O(xG_Q(1)(1+S_1)^3/\ell^3)$. Equivalent work to (1);
   no shortcut via the printed theorem.

Until one is executed: US2$''$ DERIVABLE, principal lemma
CONDITIONAL on US2$''$ + layer extension, AVG-MAIN
CONDITIONAL additionally on Siegel–Walfisz (ineffective).
Nothing here touches fixed-$N$ BIL-MAIN/MIN.

## 5. Lean: existing state

Library `~/workspace/dyas/research/lean/`, Lean 4.36.0
(`lean-toolchain`), core only, no Mathlib
(`lakefile.toml`: single lib `DyasResearch`, 20 modules,
~9,700 lines). Root `DyasResearch.lean` imports all
modules incl. `Us2Interface`, `BivariateAudit`,
`Directive09`, `Directive11`.

**Build check (today, this workstream):**
`lake build` in `research/lean/` — **clean, 44 jobs**,
exit 0 (modules replayed from cache; `#print axioms`
output shown). Headline axioms throughout: only
`propext`, `Classical.choice`, `Quot.sound` (subsets).
Grep: no `sorry`/`admit`/`native_decide`/`axiom` in code
(words occur only in comments asserting their absence).

**`Us2Interface.lean`** (431 lines, namespace `DyasUs2`,
imports `Statements`): finite sums over $\mathbb Q$
(`finSum`, `absRat` from `Statements`), triangle/error
accumulation (`absRat_finSum_map_le_of_forall`,
`error_budget_four`), hypothesis definitions `Admissible`,
`Us2Expansion`, term decomposition
(`weighted_sum_decomp_of_us2`), remainder accumulation
(`remTerm_abs_le`, `absRat_remSum_le`: per-term
$K Y\log\log Y/L^3\cdot\mathrm{invB}\,b'$ + harmonic
hypothesis $\sum\mathrm{invB}\le L$ $\Rightarrow$
$KY\log\log Y/L^2$), and conditional principal lemma
(`principalLemma_of_us2`,
`principalLemma_of_us2_remainder_budget`) from explicit
hypotheses hD0/hD1/hD2/hRem/budget. Analytic inputs
(saddle, $D_j$ structure, $\mu$-mean, Siegel–Walfisz)
are *not* encoded; $Y,L,\log\log Y,\int\Phi,T$, main term
are abstract $\mathbb Q$ placeholders. This discipline is
correct and must be kept.

**Staleness / hazards.**

- `Us2Expansion` encodes the **false** US2 remainder
  $|R\,d\,b|\le K\log\log Y/L^3$ (Directive 07 §4:
  primorial forces $\asymp(\log\log Y)^2/L^3$). The
  implication `principalLemma_of_us2` is kernel-true but
  its hypothesis is unsatisfiable for the concrete $I$
  (modulo DERIVABLE third-order expansion); quoting it as
  "principal lemma formalised" without the hypothesis
  label would be a false claim. Header comment still
  presents US2 as the target expansion.
- `INDEX.md`/`README.md` predate `Us2Interface`,
  `BivariateAudit`, `Directive09`, `Directive11`,
  `PosTheorem` rows (README module table and dependency
  graph incomplete; INDEX stops at bilinear-closure/
  directive05). Root imports are correct; docs are not.
- No module encodes: $G_Q(1)$, $S_1/S_2/S_3$, $\kappa_j$
  formulas, $\mathcal B_2$, $f$-moment, coefficient-class
  lemma, $c_EA_1=1$, $\rho$ values/jumps. All currently
  live only in the .md reports.

## 6. Lean: what can be formalised now (no new axioms)

All of the following is finite algebra/inequalities over
$\mathbb Q$ placeholders in the existing style; analytic
content enters only as named hypotheses, never asserted.
Estimated one module `Us2ppInterface.lean` (~400–600 lines)
plus INDEX/README rows.

1. **US2$''$ hypothesis definition** (replaces
   `Us2Expansion` as the live interface; keep old one
   labelled superseded/false-form):
   `Us2ppExpansion` with placeholders
   $G,S_1,\mathcal B_2,\kappa_0,\kappa_1$ as functions of
   $(d,b)$, identity
   $I=x(\kappa_0+\kappa_1/\ell+G\mathcal B_2/\ell^2+R)$,
   bound $|R|\le K\,G(1+S_1)^3/\ell^3$, side hypotheses
   $0\le G$, $0\le S_1$ supplied by caller. Decomposition
   into four weighted sums: reuse `finSum_map_add` pattern
   verbatim [algebra PROVED by same proof].
2. **Relative-remainder accumulation via $f$-moment.**
   Per-term: $|w\,x\,R|\le K Y\ell^{-3} f(b)$ where
   $f(b):=\mathrm{invB}\,b\cdot G_b(1+S_{1,b})^3$ is a
   caller-supplied majorant (hypotheses: $|w|\le1$,
   $|x|\le Y\cdot\mathrm{invB}$, $G$–$f$ relation);
   aggregate hypothesis $\sum_{b\in bs} f(b)\le K_f L$
   (the $f$-moment, DERIVABLE in report, hypothesis in
   Lean) $\Rightarrow$ total
   $O(Y(\log\log\log Y)^3/L^2)$-shaped bound with
   placeholders. Same proof skeleton as
   `absRat_remSum_le` with $\mathrm{invB}$ replaced by $f$
   [algebra PROVED].
3. **Coefficient algebra.** $\kappa_0,\kappa_1,\kappa_2$
   formulas (Directive 10 §4) as $\mathbb Q$ identities in
   placeholders $\rho,\rho',\rho'',G,g_1,g_2,m_0,m_1,m_2,
   \gamma,\gamma_1$: e.g. $D_1=3\kappa_1/m_0$,
   $D_2=9\kappa_2/m_0$ ($L$ vs $\ell$ factors),
   $g_2=\tfrac12(g_1^2+c_{\rm sq}'-S_2)$,
   $h_1,h_2$ expansions, sharp-$\Phi$ specialisation
   $m_0=1/2$ arithmetic. Pure `grind`/`ring`-style
   identities [PROVED once written]. Likewise local-factor
   algebra over a finite prime list: $\prod p/(p+1)$,
   $S_1,S_2,S_3$ as `finSum`s, $S_2\le(1+S_1)^2$-type
   bounds *given* per-prime placeholder inequalities
   (the Mertens sizes themselves stay hypotheses).
4. **$\mathcal B_2$ layer as named hypothesis.**
   Two caller hypotheses: away-from-2
   $\mathcal B_2=c_2\rho''$ (placeholder equality) and
   layer bound $|\mathcal B_2|\le K(1+S_1)^2$; five-line
   error budget (D0 assembly, $\kappa_1$, $\mathcal B_2$
   away, $\mathcal B_2$ layer, remainder) via
   `error_budget_four` generalisation to $n$ lines
   (`absRat_sub_le_of_finSum` already does this)
   $\Rightarrow$ conditional principal lemma, US2$''$
   version [conditional implication PROVED].
5. **Falsification arithmetic.** Abstract form of the
   primorial kill: hypotheses
   $|R|\ge c\Lambda^2/L^3$ (cubic lower bound, placeholder)
   and $|R|\le K\Lambda/L^3$ with $\Lambda>K/c$
   $\Rightarrow$ False, as a $\mathbb Q$ inequality lemma;
   similarly $\mathcal E_2$ quadratic-vs-linear bound
   contradiction. Records *why* old `Us2Expansion` cannot
   be instantiated, without encoding Mertens/Dickman
   [algebra PROVED; inputs hypotheses].
6. **Coefficient-class / $\tau$-integral interface
   (abstract).** Finite-sum version: if structured term
   $=\sum_b a(b)P(b)F_b$ with caller bounds on partial
   sums of $aP$ (summation-by-parts identity over lists is
   formalisable [algebra]) then bound in terms of
   variation placeholder. The analytic inputs
   ($A(w)=\zeta(w)^{-1}H_z(w)$, $c_EA_1=1$, BV of
   $\mathcal B_2$ in $\alpha$) remain hypotheses; Lean
   proves only the Abel-summation bookkeeping.

**Not formalisable now** (core Lean, no Mathlib): $\rho$
and its jumps, $\log/\exp$, $\Phi$ integrals/Mellin,
$\zeta$, Mertens/PNT, Siegel–Walfisz, BT class membership
or its failure (§3(ii) needs complex analysis + PNT),
$f$-moment proof, $\mu$-mean cancellation. Adding Mathlib
would be a separate decision (build size, real/complex
analysis available) and still would not contain
friable/Selberg–Delange theory; not recommended for this
interface. Placeholder discipline is the honest ceiling.

**Priority:** (1)+(2)+(4) first — they make the conditional
principal lemma quote US2$''$ instead of false US2;
then (5) to lock the falsification in; (3),(6) as needed.
Update `INDEX.md`/`README.md` rows in the same change.

## 7. Ledger

| Claim | Label |
|---|---|
| HT saddle / Dickman range prove US2$''$ | FALSE audit (plain, $O(1)$/$O(1/\ell)$) |
| de Bruijn–Saias $\Lambda$ proves US2$''$ | FALSE audit ($f\equiv1$); method template |
| BT 2024 Thm 1.2 shape/error/jump term sufficient | PROVED audit of statement |
| $f_Q$ in fixed BT class uniformly in $Q$ | **FALSE** primorial ($a_2$ growth; $\mathcal B_Q$ blowup) [PROVED sketch] |
| BT 2024 proves US2$''$ | FALSE (fixed-$Q$ only, modulo $\Phi$-transfer) |
| $\Psi_q$/AP/classical SD prove US2$''$ | FALSE audit (order/density/range) |
| US2$''$ | DERIVABLE ($\Lambda_Q$ adaptation unexecuted), not proved |
| Principal lemma / AVG-MAIN | CONDITIONAL on US2$''$ (+layer ext.; +SW ineffective) |
| Lean build clean, standard axioms | PROVED (44 jobs, today) |
| Existing Lean principal lemma | CONDITIONAL on false-form US2 hypothesis; update required |
| US2$''$ Lean interface §6.1–6.6 | Formalisable now, algebra only, no axioms |
| MIN/BIL-MAIN/separation/Goldbach | OPEN, untouched |

**Final verdict:** literature does not prove US2$''$; the
one theorem of the right shape (BT 2024) provably excludes
primorial $Q$ from its uniformity class, which is exactly
where US2$''$ has content. Execution of the $\Lambda_Q$
adaptation remains the outstanding analytic step. Lean is
clean but interfaces the superseded false remainder; the
US2$''$ conditional interface is formalisable now as pure
algebra with analytic inputs as explicit hypotheses.

## Sources

- Directive 07 (`directive07-us2.md`) §§2–5, 8;
  Directive 10 (`directive10.md`) §§4–7;
  Directive 10-B §6, Directive 10-C §§1–3.
- de la Bretèche–Tenenbaum, arXiv:2305.06486v6 (2024),
  Thm 1.1/1.2, class (1.1)–(1.4), jump term (1.30):
  https://arxiv.org/pdf/2305.06486
- Gorodetsky, *Smooth integers and de Bruijn's
  approximation $\Lambda$*, arXiv:2212.01949 (Saias
  $\Psi=\Lambda(1+O(e^{-(\log y)^{a-\varepsilon}}))$,
  $\Lambda$ series, RH range):
  http://arxiv.org/pdf/2212.01949
- Hildebrand–Tenenbaum saddle (survey Thm 1.6, via
  Directive 07 §2); Lichtman–Pomerance explicit HT:
  https://arxiv.org/pdf/1705.02442
- Tenenbaum $\Psi_q$ estimate (1993), as quoted in
  Pollack, arXiv:1508.05035 Prop. 2.2:
  https://arxiv.org/pdf/1508.05035
- Soundararajan, arXiv:0707.0299; Harper note
  arXiv:1103.2106 (AP range $q\le y^{4\sqrt e-\delta}$).
- Lean: `lean/DyasResearch/Us2Interface.lean`,
  `lean/DyasResearch.lean`, `lean/INDEX.md`,
  `lean/README.md`; `lake build` run 14 Dec 2026, 44 jobs,
  clean.
