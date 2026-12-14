# DYAS Directive 07 — US2: uniform smooth-squarefree expansion

Date: 13 December 2026. Sources: `directive05-pos.md` §6,
`bilinear-main-structure.md`, `directive06-missionA.md` §§2–6,
`directive06.md`. No AVG-MAIN, BIL-MAIN, MIN or Goldbach assumed.

## Verdict: OPEN

**US2 as stated is false** for structured $D_1,D_2$ [PROVED modulo
the derivable structured expansion §4]: primorial $b'$ forces
remainder $\asymp(\log\log Y)^2/L^3$, exceeding
$O(\log\log Y/L^3)$; the $u=2$ Dickman kink is a second
obstruction. The correct replacement US2$'$ (§4),
$R=O(D_0(1+S_1(Q))^3/L^3)$ with smoothed $D_2$ at $u=2$, is
DERIVABLE by adapting de Bruijn–Saias $\Lambda$-expansion /
de la Bretèche–Tenenbaum friable Selberg–Delange to the
$Q$-dependent function, but that adaptation is **not executed**
here or in the literature as stated. US2$'$ suffices for the
principal lemma with margin. AVG-MAIN remains DERIVABLE modulo
US2$'$ + Siegel–Walfisz (ineffective); no MIN consequence.
MIN/BIL-MAIN/separation/Goldbach OPEN.

## 1. Exact definition; source audit

[RECONSTRUCTION — proved audit that original is undefined.]
`directive05-pos.md` §6 states
$C_d(\Phi)=-(1-\ln2)(Y/\log Y)\int\Phi+O(Y\log\log Y/\log^2Y)$,
odd $d\le(\log Y)^B$, without defining $C_d,\Phi,Y,B$, regularity,
coprimality, or $z,B_0$ relation to $Y$; "uniformity $b\le B^*$"
is undefined notation. `bilinear-main-structure.md` has no
$C_d(\Phi)$. Hence no exact recovery exists; below is Directive 06
Mission A §2 reconstruction, verified consistent with architecture
(blocks $H=X/(\log X)^K$, $1/W(N)=\frac{\log^2N}{N}\sum_{d\mid N}
\mu(d)/\phi(d)$, principal $\sum\mu(d)/\phi(d)^2=C_2$,
$\int_{1/2}^1\Phi=1/2$), not a convenient substitute: odd
restriction $(b'd_1,2d)=1$ is forced (omitting doubles coefficient).

$L=\log Y$, $X\le Y\le2X$, $z=Y^{1/3}$, $B_0=c_B\sqrt Y$,
$c_B\in(1/2,1]$ frozen on block, $B$ fixed exponent ($\ge14$ in
application), $\Phi$ smooth supported $[1/2,1]$ vanishing to
sufficient order at endpoints, $m_0=\int\Phi$,
$m_k=\int\Phi(t)(\log t)^kdt$. For odd $d\le L^B$,
$$
C_d(\Phi)=\sum_{b'\le B_0}\mu(b')
\sum_{\substack{d_1\ z\text{-smooth sqfree}\\(d_1,b')=1,\ (b'd_1,2d)=1}}
\Phi(b'd_1/Y).
$$
Fix $b'$, $(b',2d)=1$, $T=Y/b'$, $u=\log T/\log z\in[3/2,3]$,
$E=\{\ell:\ell\mid2d\}$, $Q=E\cup\{\ell:\ell\mid b'\}$ (exclusion
set; primes in $Q$ above $z$ do not affect inner sum but enter
$B_Q$ below and are handled explicitly),
$$
I(b')=\sum_{\substack{d_1\ z\text{-smooth sqfree}\\(d_1,Q)=1}}
\Phi(d_1/T),\qquad
F_Q(s)=\prod_{\ell\le z,\ell\notin Q}(1+\ell^{-s}).
$$
**US2 (as stated, Directive 06 §6):** uniformly odd $d\le L^B$,
$(b',2d)=1$, $b'\le B_0$, $u\in[3/2,3]$,
$I(b')=Tm_0[D_0+D_1/L+D_2/L^2+R]$,
$|R|\ll_{\Phi,B}\log\log Y/L^3$, $D_0$ as §3,
$D_j/D_0$ polynomial in $u$, $\Phi$-moments, additive sums
$\sum_{\ell\mid b'}O((\log\ell)^k/\ell^k)$,
$\sum_{\ell\mid2d}O((\log\ell)^k/\ell^k)$, bounded $u$-derivatives.
Normalisation ambiguity in original: $R$ absolute in $I/(Tm_0)$,
not relative to $D_0$ (worst case $D_0\asymp1/\log\log Y$, §4);
this distinction is exactly where US2 fails.

## 2. Literature audit

No located theorem proves US2 as stated.

1. **Hildebrand–Tenenbaum saddle (1986).**
$\Psi(x,y)=x^\alpha\zeta(\alpha,y)/(\alpha\sqrt{2\pi\sigma_2})
(1+O(1/u+\log y/y))$, $\alpha$ saddle. At $u\in[3/2,3]$ error
$O(1)$: no asymptotic. Plain $\Psi$ only; no squarefree, exclusion,
$\Phi$, second order. Survey Thm 1.6,
https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf
2. **Hildebrand Dickman range.**
$\Psi(x,y)=x\rho(u)(1+O_\varepsilon(\log(u+1)/\log y))$,
$1\le u\le\exp((\log y)^{3/5-\varepsilon})$. First order; relative
$O(1/L)$ swamps $D_1/L$. Plain $\Psi$. https://arxiv.org/pdf/2211.08973v3
3. **de Bruijn–Saias $\Lambda(x,y)$.** $\Psi=\Lambda(1+
O_\varepsilon(e^{-(\log y)^{3/5-\varepsilon}}))$,
$\Lambda=x\sum_{j\le k}a_j\rho^{(j)}(u)/(\log y)^j+
O(x/(\log y)^{k+1})$, $a_0=1,a_1=\gamma-1$, $u$ away from integers
$\le k$. Arbitrary order plain $\Psi$ bounded $u$ away integers;
$f\equiv1$, no squarefree/$Q$. https://arxiv.org/pdf/2212.01949
4. **de la Bretèche–Tenenbaum friable averages (2024) Thm 1.2 —
closest.** $f\in\mathcal H(z,\kappa;\beta,\mathfrak c,\delta)$
(Dirichlet series $\zeta(s)^z\mathcal B(s)$, domain/truncation/
majorant conditions), $\beta+\delta<3/5$, $(x,y)\in\mathcal G_\beta$,
$u\in\mathcal V_{J_z}(y)$ (distance
$>(\log\log y)^{1/\beta}/\log y$ from integers $\le\min(u,J+1)$):
$\Psi(x,y;f)=x(\log y)^{z-1}\sum_{j\le J}a_j(f)\psi_z^{(j)}(u)/
(\log y)^j+O(xR_z(u)(\log_2u)^{J+1}/(\log y)^{J+2-z})$ uniform over
class; outside $\mathcal V$, extra jump term $xU_J$.
https://arxiv.org/pdf/2305.06486
With exponent $1$, $J=2$, $x=T$, $y=z$: US2 shape sharp cutoff
**provided** $f_Q$ in class parameters independent of $Q,b',d,Y$
and $u$ away $2,3$. Gaps: (i) uniform class membership $f_Q$
unverified in literature, $a_2\asymp\log\log Y$ primorial (§3);
(ii) boundary layer $u=2$ ($\rho''$ jumps $1/4\to3/4$), $u=3$
($\rho'''$ jump); (iii) sharp to smooth $\Phi$ transfer interacting
with (ii). Plausible corollary modulo gaps, not a citation.
5. **Soundararajan/Harper excluded primes.** $\Psi_q(x,y)$,
equidistribution $q\le y^{4\sqrt e-\delta}$,
$\log x/\log q\to\infty$; here $q_Q$ up to $\asymp z^{3/2}$,
$\log T/\log q_Q\in[1,2]$, no squarefree, first order only.
https://arxiv.org/pdf/0707.0299
6. Squarefree-smooth counting expansion: none located
(Booker–Pomerance residue classes, not counts).

Standard $O(1/\log Y)$ relative error does not imply second-order
expansion [PROVED arithmetic §5].

## 3. $D_0,D_1,D_2$ derivation [DERIVABLE via $\Lambda_Q$ adaptation]

Mellin: $I(b')=\frac1{2\pi i}\int F_Q(s)T^s\widehat\Phi(s)ds$,
$\widehat\Phi(s)=\int\Phi(t)t^{s-1}dt$,
$F_Q=\zeta_zG_Q$,
$G_Q(s)=\prod_{\ell\le z}(1-\ell^{-2s})
\prod_{\ell\in Q,\ell\le z}(1+\ell^{-s})^{-1}$.
Also $F_Q(s)=\zeta(s)B_Q(s)$,
$B_Q=\prod_{p\in Q}(1-p^{-s})\prod_{p\notin Q}(1-p^{-2s})$
(Selberg–Delange exponent 1; $p\in Q,p>z$ harmless
$1+O(1/p)$ in $a_0$).
Saddle $\sigma_Q$: $\sum_{\ell\le z,\ell\notin Q}
\log\ell/(\ell^{\sigma_Q}+1)=\log T$,
$\sigma_Q=1-\xi(u)/\log z+O(\log\log Y/L^2)$,
$e^\xi=1+u\xi$, $\xi(3)\approx1.904$, $\xi(3/2)\approx0.763$
[PROVED sketch PNT]. Cumulants $\kappa_k\asymp(\log z)^k$:
tilted law Dickman not Gaussian; expanding HT prefactor gives
wrong $O(1/\log z)$ coefficients (exclusion $-\xi S_1$ vs correct
$(\rho'/\rho)S_1$; recursion check $B(x)=A(x)+A(x/2)$) [PROVED
warning]. Correct route $\Lambda_Q$/partial summation, Buchstab
recursion weight $\mathbf1_{\rm sqfree,(d_1,Q)=1}$; lengthy,
uniformity in $Q$ whole point, not executed sources.
Tail $|F_Q(\sigma_Q+it)|\le F_Q(\sigma_Q)$ factorwise, phase
$\sum(\log\ell)\ell^{-\sigma-it}=O(1/|t|)$, $\widehat\Phi$ rapid
decay smooth $\Phi$; Taylor $\widehat\Phi,G_Q$ at $s=1$ not uniform
$t=O(1)$.

Exclusion sums
$S_1=\sum_{Q,\ell\le z}\log\ell/(\ell+1)$,
$S_2=\sum(\log\ell)^2\ell/(\ell+1)^2$,
$S_3=\sum(\log\ell)^3\ell(\ell-1)/(\ell+1)^3$;
$(\log G_Q)'(1)=c_{\rm sq}+S_1$,
$(\log G_Q)''(1)=c_{\rm sq}'-S_2$,
$(\log G_Q)'''(1)=c_{\rm sq}''+S_3$, $c_{\rm sq}=
\sum2\log\ell/(\ell^2-1)=O(1)$ [PROVED].
Primorial $b'\le\sqrt Y$, primes $\le w\sim L/2$:
$S_1=\log\log Y+O(1)$, $S_2=(\log\log Y)^2/2+O(\log\log Y)$,
$S_3=(\log\log Y)^3/3+O((\log\log Y)^2)$ [PROVED Mertens];
$d$-part $O(\log\log\log Y)$ powers; $S_2\ll1+S_1^2$,
$S_3\ll1+S_1^3$. Hence $D_1/D_0=O(\log\log Y)$,
$D_2/D_0=O((\log\log Y)^2)$ worst case, structured dependence
essential. Selberg–Delange coefficients:
$a_0=\frac6{\pi^2}\prod_{p\in Q}p/(p+1)$,
$a_1/a_0=\gamma-1+\sum_p2\log p/(p^2-1)+\sum_{p\in Q}\log p/(p+1)$,
$a_2/a_0$ involves $\sum_Q(\log p)^2/(p+1)$ and square;
primorial $a_0\asymp1/\log\log Y$, $a_1=O(1)$,
$a_2\asymp\log\log Y$.

$h_j$ Taylor $A(s)G_Q(s)/G_Q(1)$, $A(s)=(s-1)\zeta(s)/s$,
$\mu_1=1+m_1/m_0$, $\mu_2=m_2/m_0+2m_1/m_0$, $1/\log z=3/L$:
$$
D_0=c_E\rho(u)\prod_{\ell\mid b',\ell\le z}\frac{\ell}{\ell+1},
\quad c_E=\frac6{\pi^2}\prod_{\ell\mid2d}\frac{\ell}{\ell+1},
$$
$$
D_1=3D_0\frac{\rho'(u)}{\rho(u)}
\Bigl[S_1(Q)+c_{\rm sq}+\gamma+\frac{m_1}{m_0}\Bigr],
$$
$$
D_2^{\rm sm}=9D_0\frac{\rho''_{\rm sm}(u,L)}{\rho(u)}
\Bigl[\frac{\mu_2}2+h_1\mu_1+h_2\Bigr],
$$
$h_1=\gamma-1+c_{\rm sq}+S_1$,
$h_2=(1-\gamma-\gamma_1)+(\gamma-1)(c_{\rm sq}+S_1)
+\frac12[(c_{\rm sq}+S_1)^2+c_{\rm sq}'-S_2]$.
$\rho''_{\rm sm}$ $\Phi$-average $\rho''(u+\log t/\log z)$,
transition $|u-2|\lesssim1/L$, BV in $\alpha_b=\log b'/L$;
fixed $\rho''(u)$ error $\Theta(D_0(1+S_1)^2/L^2)$ window.
Away $u=2$, $\rho''_{\rm sm}=\rho''(u)+O(1/L)$.

## 4. Uniform error: US2 false; US2$'$ strongest form

**US2$'$ [DERIVABLE, not proved here]** uniform odd $d\le L^B$,
$(b',2d)=1$, $b'\le B_0$, $u\in[3/2,3]$:
$$
I(b')=Tm_0\Bigl[D_0+\frac{D_1}{L}+\frac{D_2^{\rm sm}}{L^2}+R\Bigr],
\qquad |R|\ll_\Phi D_0\frac{(1+S_1(Q))^3}{L^3}.
$$
Same method $D_3/L^3$ structured +
$O(D_0(1+S_1)^4/L^4)$. Sharp $\Phi=\mathbf1_{[1/2,1]}$ also via
$\Psi_Q(T)-\Psi_Q(T/2)$ sharp $\Lambda_Q$
($m_0=1/2,\mu_1=\log2$), not Mellin decay [DERIVABLE].

**US2 false [PROVED modulo US2$'$ structured expansion].**
$d=1$, $b'=\prod_{2<\ell\le w}\ell$, $w=L/2-O(\log L)$,
$b'\le B_0$, $u\to3/2$, $S_1\sim\log\log Y$,
$D_0\asymp1/\log\log Y$ (Mertens
$\prod_{\ell\le w}\ell/(\ell+1)\sim(\pi^2e^{-\gamma}/6)/\log w$).
Cubic $g_3=\frac16[g_1^3+3g_1(c_{\rm sq}'-S_2)+(c_{\rm sq}''+S_3)]
\sim-(\log\log Y)^3/36$ ($1-\frac32+\frac13=-\frac16$),
$\rho'''(3/2)=-16/27\ne0$, so
$R=D_3/L^3+o((\log\log Y)^2/L^3)$,
$D_3\asymp(\log\log Y)^2$, i.e.
$R\asymp(\log\log Y)^2/L^3\gg\log\log Y/L^3$.
Cubic exclusion terms cannot absorb into structured $D_1,D_2$;
arbitrary $L$-dependent $D_2$ makes US2 vacuous, destroys
coefficient-class structure. Second obstruction $u=2$ window §3.

## 5. Accumulated error; principal lemma

$a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$,
$A(w)=\sum a(b')b'^{-w}=\zeta(w)^{-1}H_z(w)$,
$H_z,H_z'=O(\log\log\log Y)$ zero-free region, $A(1)=0$,
$A_1=A'(1)=\frac{\pi^2}6\prod_{\ell\mid2d}(\ell+1)/\ell
(1+O(1/(z\log z)))$, $\boxed{c_EA_1=1}$ [PROVED].
Coefficient-class lemma [PROVED sketch Mission A §4]:
$P$ polynomial additive $S_1,S_2$, $F$ BV/$C^{0,1}$ in
$\alpha=\log b'/L$:
$\sum_{b'\le B_0}a(b')P(b')F(\alpha_b)/b'
=-H_P(1)F'(0^+)/L+O(\log\log\log Y/L^2)$ type,
$H_P(1)=A_1O(1)$ marking derivatives summable; jump
$\alpha=1/3$ contributes $O(e^{-c\sqrt L})$.

| term | $C_d(\Phi)$ contribution |
|---|---|
| $D_0$ | $-(1-\ln2)m_0Y/L+O(Y\log\log\log Y/L^2)$ |
| $D_1/L$ | $O(Y\log\log\log Y/L^2)$ coefficient-class gains $1/L$ |
| $D_2^{\rm sm}/L^2$ | $O(Y(\log\log\log Y)^2/L^3)$ |
| $R$ US2$'$ | $O(Y(\log\log\log Y)^3/L^2)$ absolute |

Remainder: $\sum T|R|\ll YL^{-3}\sum f(b')(1+S_1(Q))^3$,
$f(b')=b'^{-1}\prod\ell/(\ell+1)$,
$\sum_{b'\le B_0}f(b')(1+S_1(b'))^3\ll L$ [DERIVABLE mean value
$\zeta(1+s)H(s)$ marking]. Primorial rare, $D_0$ small there.
Thus principal lemma
$C_d(\Phi)=-(1-\ln2)(Y/L)m_0+
O_{\Phi,B}(Y(\log\log\log Y)^3/L^2)$ DERIVABLE modulo US2$'$,
stronger than required $O(Y\log\log Y/L^2)$. Needs exactly
US2$'$+coefficient-class+$f$-moment; not pointwise US2, not
Siegel–Walfisz (effective). HT leading relative $O(1/L)$
unstructured absolute-sums $O(Y)$, short $L^2/\log\log Y$
[PROVED arithmetic]. If US2$'$ remainder weakened
$(\log\log Y)^A$, conclusion weakens accordingly; do not weaken
and claim stated error.

## 6. Independent checks

- $\rho'(3)$ [PROVED]: $\rho=1-\log u$ $[1,2]$,
$\rho(2)=1-\ln2$, $u\rho'(u)=-\rho(u-1)$,
$\rho'(3)=-(1-\ln2)/3\approx-0.102284$;
$F(\alpha)=\rho(3-3\alpha)$, $F'(0)=1-\ln2$. ✓
- $c_EA_1=1$ [PROVED §5]; dropping $\prod\ell/(\ell+1)$ breaks. ✓
- Sharp $b'\le B_0$ cutoff [PROVED]: no $1/L$ boundary,
$F(1/2)S_0(B_0)=O(e^{-c\sqrt L})$; shorthand
$-(\log X)^{-1}\int f'$ wrong, correct $-f'(0)/L$
($f\equiv1:o(1/L)$; $f=\alpha:-A_1/L$). Sharp $\Phi$ covered
US2$'$ via sharp $\Lambda_Q$, not Mellin. ✓
- $C_2$ [PROVED]: $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2=
\prod_{\ell>2}(1-(\ell-1)^{-2})=C_2\approx0.660162$,
$C_2(1-\ln2)\approx0.2025725$. ✓
- Siegel–Walfisz [DERIVABLE assembly, ineffective]: only
AVG-MAIN character sums modulus $d\le L^B$, interval $H=Y/L^K$,
error $Ye^{-c_B\sqrt L}\ll H/L$, large modulus $B\ge14$.
Not in $I(b')/C_d$. ✓

## 7. Principal lemma / AVG-MAIN status

Principal lemma DERIVABLE modulo US2$'$ (stronger error §5).
AVG-MAIN DERIVABLE modulo US2$'$+Siegel–Walfisz, error
$O(\log\log X/\log X)$, ineffective threshold, exceptional set
may contain any specified $N$; no MIN consequence, sup-deviation
transfer EQUIVALENT-TO-MIN strength. Replace US2 by US2$'$ in
Directive 06 §6/§8. Obstruction was over-strong pointwise
remainder killed by primorial $b'$ and $u=2$ kink; structured
$D_0$-weighted remainder + $\mu$-cancellation closes with margin,
once $\Lambda_Q$ adaptation executed.

## 8. Lean interfaces

[Us2Interface.lean](sandbox://workspace/dyas/research/lean/DyasResearch/Us2Interface.lean)
431 lines namespace `DyasUs2`, root import added.
Formalises finite-sum triangle/error accumulation, definitions
`Admissible`, `Us2Expansion` (hypothesis definition only, never
asserted/axiomatised), weighted decomposition, remainder sum
$\le KY\log\log Y/L^2$ given harmonic bound, principal lemma
implication given hD0/hD1/hD2/hRem/budget. Abstract $\mathbb Q$
placeholders, saddle/$D_j$ structure/$\mu$-mean/Siegel–Walfisz
not encoded, enter hD0–hD2. Build `lake build` clean 38 jobs,
no sorry/admit/native_decide/axiom, headline axioms only
propext/Classical.choice/Quot.sound. Note Lean hypothesis uses
US2 remainder form; US2$'$ interface update is algebraic
relabel/majorant change, analytic estimate remains hypothesis.

## 9. Ledger / verdict

| Claim | Label |
|---|---|
| Definitions undefined original; reconstruction forced odd | PROVED audit / RECONSTRUCTION |
| Saddle, exclusion sums, primorial sizes | PROVED sketch |
| $D_0,D_1,D_2^{\rm sm}$ structure | DERIVABLE $\Lambda_Q$ adaptation not executed |
| US2 remainder $O(\log\log Y/L^3)$ uniform $Q$ | FALSE primorial + $u=2$ |
| US2$'$ $R=O(D_0(1+S_1)^3/L^3)$ | DERIVABLE strongest needed |
| Literature proves US2 | FALSE audit; BT24 closest gaps §2 |
| $c_EA_1=1,\rho'(3)$, sharp cutoff, $C_2$ | PROVED |
| Principal lemma | DERIVABLE modulo US2$'$ |
| AVG-MAIN | DERIVABLE modulo US2$'$+SW ineffective |
| MIN/BIL-MAIN/separation/Goldbach | OPEN |

**Final verdict: OPEN.** US2 disproved as stated; US2$'$ derivable
not proved; principal/AVG derivable modulo US2$'$. Next step
execute $\Lambda_Q$ adaptation uniform $Q$ (or BT24 class
membership + boundary/$\Phi$ transfer) — averaged theorem only,
different problem from fixed-$N$ BIL-MAIN.
