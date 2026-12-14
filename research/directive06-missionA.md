# DYAS Directive 06 — Mission A: AVG-MAIN principal lemma

**Verdict: the lemma is DERIVABLE modulo one precise uniform
saddle-expansion lemma (US2 below), which is not in the sources and
is not supplied by citing Dickman/Hildebrand–Tenenbaum as usually
stated. The local-factor cancellation, the $\rho'(3)$ computation,
the $\mu$-mean-value pole cancellation, the sharp-$b'$-cutoff
correction, and the principal/nonprincipal/large-modulus bookkeeping
all check out [PROVED sketch]. The exact error
$O(Y\log\log Y/\log^2Y)$ follows if US2 holds with the remainder
stated in §6; with only the standard smooth-number estimate the
argument is short by a factor $\asymp L^2/\log\log Y$ after absolute
summation over $b'$. No MIN claim. MIN, BIL-MAIN, separation and
Goldbach remain unproved.**

Labels: PROVED / DERIVABLE / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN. $L=\log Y$ throughout.

## 1. Source audit: the definitions are not in the sources [PROVED audit]

Read: `directive05-pos.md` §6, `bilinear-main-structure.md`,
`liouville-limit-heuristic-averaged.md`.

- `directive05-pos.md` §6 states the lemma in one line,
  $C_d(\Phi)=-(1-\ln2)(Y/\log Y)\int\Phi+O(Y\log\log Y/\log^2Y)$
  uniform for odd $d\le(\log Y)^B$, "via smooth-squarefree density
  (Dickman, Hildebrand–Tenenbaum), coprimality local factors,
  $\mu$-mean-value pole cancellation ($\rho'(3)=-(1-\ln2)/3$;
  §6 shorthand $-(\log X)^{-1}\int f'$ incorrect for sharp cutoff).
  Uniformity $b\le B^*$ needs saddle-point $\Psi_{\rm sq,odd}$ or
  double-Mellin: standard, lengthy, not executed."
  It does **not** define $C_d$, $\Phi$, $Y$, or $B$; it does not state
  $\Phi$'s support or regularity, whether $m=b'd_1$ is restricted
  odd, what coprimality to $d$ is imposed, or how the frozen
  $z,B_0$ relate to $Y$. The phrase "uniformity $b\le B^*$" is itself
  undefined notation in the sources.
- `bilinear-main-structure.md` §6 gives the AVG-MAIN route and the
  shorthand $\sum_{b'\le B_0}\mu(b')b'^{-1}f(\log b'/\log X)
  \sim-(\log X)^{-1}\int f'$, but no $C_d(\Phi)$.
- `liouville-limit-heuristic-averaged.md` contains no $C_d$, $\Phi$,
  or principal lemma at all; it supplies the averaged context and
  the constant $C_2(\ln2-1)$ only.

So exact recovery is impossible; §2 is a **reconstruction**, labelled
as such, minimal and consistent with the §6 architecture
(blocks $H=X/(\log X)^K$, $1/W(N)=\frac{\log^2N}{N}\sum_{d\mid N}a(d)$,
$a(d)=\mu(d)/\phi(d)$ odd squarefree, characters mod $d$, principal
$\sum_d\mu(d)/\phi(d)^2=C_2$, prime density $H/\log Y$,
$\int_{1/2}^1\Phi=1/2$).

## 2. Reconstruction [RECONSTRUCTION, not source text]

$Y$ is a block scale, $X\le Y\le2X$; $z=Y^{1/3}$ and
$B_0=c_B\sqrt Y$, $c_B\in(1/2,1]$, are frozen on the block
($z(N),B_0(N)$ freezing errors are separate, §7). $B$ is a fixed
exponent, chosen large in the application (§7); implied constants
may depend on $B$ and $\Phi$, ineffectively through Siegel–Walfisz
in the application but not in $C_d$ itself. $\Phi$ is smooth,
supported in $[1/2,1]$, vanishing to sufficient order at the
endpoints (in the application $\int\Phi=1/2$; the lemma is stated
for general such $\Phi$). For odd $d\le L^B$,

$$
C_d(\Phi)=\sum_{b'\le B_0}\mu(b')
\sum_{\substack{d_1:\ \alpha(d_1)=1\\(d_1,b')=1,\ (b'd_1,2d)=1}}
\Phi\!\left(\frac{b'd_1}{Y}\right),
$$

$\alpha(d_1)=1$ iff $d_1$ is $z$-smooth squarefree. Grouping by
$m=b'd_1$ [PROVED, as in `bilinear-main-structure.md` §1],
$C_d(\Phi)=\sum_m c_{\rm main}^{\rm fr}(m)\mathbf 1_{(m,2d)=1}
\Phi(m/Y)$ with frozen $z,B_0$. The odd restriction is forced by
the architecture: $N$ even, $q$ odd prime, $m=N-q$ odd; omitting it
doubles the coefficient and breaks the factor check in §7. If the
intended $\Phi$ was the sharp indicator $\mathbf1_{[1/2,1]}$, the
lemma as stated is **not** covered by what follows (§6, sharp
$\Phi$); the sources do not say.

Target, uniform odd $d\le L^B$:

$$
C_d(\Phi)=-(1-\ln2)\,\frac{Y}{L}\int\Phi
+O_{\Phi,B}\!\left(\frac{Y\log\log Y}{L^2}\right).
\tag{$\ast$}
$$

## 3. Inner smooth-squarefree density and coprimality [DERIVABLE; expansion = US2]

Fix $b'$, $(b',2d)=1$, $T=Y/b'$, $u=\log T/\log z=3(1-\alpha_b)+o(1)$,
$\alpha_b=\log b'/L\in[0,1/2]$, so $u\in[3/2,3]$. Let
$E=\{\ell:\ell\mid2d\}$, $Q=E\cup\{\ell:\ell\mid b'\}$. The inner sum is

$$
I(b')=\sum_{\substack{d_1\ z\text{-smooth sqfree}\\(d_1,Q)=1}}
\Phi(d_1/T),\qquad
\sum_{d_1}d_1^{-s}=\prod_{\ell\le z,\ \ell\notin Q}(1+\ell^{-s})
=:F_Q(s).
$$

Saddle $\sigma_Q$ defined by
$\sum_{\ell\le z,\ell\notin Q}\frac{\log\ell}{\ell^{\sigma_Q}+1}=\log T$.
Since $\sum_{\ell\le z}(\log\ell)\ell^{-\sigma}
=\log z\cdot\frac{e^{\xi}-1}{\xi}+O(1)$ at
$\sigma=1-\xi/\log z$ (PNT partial summation; $\xi=\xi(u)$ solves
$e^{\xi}=1+u\xi$, $\xi(3)\approx1.904$, $\xi(3/2)\approx0.763$), and
the exclusion sum $\sum_{\ell\in Q}\frac{\log\ell}{\ell^{\sigma}+1}
\le\sum_{\ell\mid2db'}\frac{\log\ell}{\ell}=O(\log\log Y)$
(worst case $b'$ primorial, primes $\le\asymp L$; $d\le L^B$
contributes $O(\log\log\log Y)$), we get
$\sigma_Q=1-\xi(u)/\log z+O(\log\log Y/L^2)$ [PROVED sketch].
This is the Hildebrand–Tenenbaum saddle
$\alpha(x,y)=1-\xi(u)/\log y+\cdots$; see HT survey and
Soundararajan's smooth-in-AP exposition (Sources). **Applicability
audit:** HT as cited gives $\Psi(x,y)=x\rho(u)(1+O(\log(u+1)/\log y))$
for plain smooth counts — no squarefree restriction, no exclusion
set $Q$ depending on $b'$, no $\Phi$ weight, no second-order
expansion. It does not apply verbatim here.

Formally, $F_Q(s)=\zeta_z(s)\prod_{\ell\le z}(1-\ell^{-2s})
\prod_{\ell\in Q,\ell\le z}(1+\ell^{-s})^{-1}$ with
$\zeta_z(s)=\prod_{\ell\le z}(1-\ell^{-s})^{-1}$. At
$\sigma_Q\to1$: $\prod_{\ell\le z}(1-\ell^{-2\sigma_Q})\to6/\pi^2$
(squarefree factor), exclusion factors
$\prod_{\ell\in E}(1+1/\ell)^{-1}=\prod_{\ell\mid2d}\ell/(\ell+1)$
and $\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$, and the
$\zeta_z$ saddle gives $\rho(u)$. Hence the leading density

$$
I(b')=T\!\int\!\Phi\cdot
\underbrace{\frac6{\pi^2}\prod_{\ell\mid2d}\frac{\ell}{\ell+1}}_{c_E}
\rho(u)\prod_{\substack{\ell\mid b'\\\ell\le z}}\frac{\ell}{\ell+1}
+\text{(structured }1/L,1/L^2\text{ terms)}+\text{remainder},
\tag{1}
$$

where $\Phi(d_1/T)$ with $d_1/T\in[1/2,1]$ shifts
$u$ by $\log t/\log z=O(1/L)$, absorbed in the $1/L$ term.
Equation (1) with the precision needed is exactly US2 (§6);
the leading term alone is DERIVABLE from HT-type saddle analysis
adapted to $F_Q$, not a citation.

## 4. $\mu$-mean value: pole cancellation and $\rho'(3)$ [PROVED sketch]

Insert (1) leading term: with
$a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$ for
$(b',2d)=1$, else $0$, and $F(\alpha)=\rho(3-3\alpha)$,

$$
C_d(\Phi)=Y\!\int\!\Phi\cdot c_E
\sum_{b'\le B_0}\frac{a(b')}{b'}F(\alpha_b)+\cdots
$$

**$\rho'(3)$ audit [PROVED].** Dickman $\rho$: $\rho=1$ on $[0,1]$,
$u\rho'(u)=-\rho(u-1)$ for $u>1$; $\rho(u)=1-\log u$ on $[1,2]$, so
$\rho(2)=1-\ln2$ and
$\rho'(3)=-\rho(2)/3=-(1-\ln2)/3\approx-0.102284$.
Hence $F'(0)=-3\rho'(3)=1-\ln2\approx0.306853$. (The $3$ is
$\log Y/\log z$; the $1-\ln2$ is $\rho(2)$, not an interval
integral.) $F\in C^{1,1}[0,1/2]$: $F''$ has a jump at
$\alpha=1/3$ ($u=2$, since $\rho'(1)$ jumps), bounded a.e. —
enough for Taylor with integral remainder.

**Dirichlet series [PROVED].**
$A(w)=\sum a(b')b'^{-w}
=\prod_{\ell\notin E,\ell\le z}\bigl(1-\frac{\ell^{-w}}{1+1/\ell}\bigr)
\prod_{\ell>z}(1-\ell^{-w})
=\zeta(w)^{-1}H_z(w)$,
$$
H_z(w)=\prod_{\ell\in E}(1-\ell^{-w})^{-1}
\prod_{\ell\le z,\ell\notin E}
\frac{1-\ell^{-w}/(1+1/\ell)}{1-\ell^{-w}} .
$$
Local ratio $=1+O(\ell^{-1-\Re w})$ (the $O(\ell^{-w})$ terms
cancel: $1-\frac1{\ell+1}$ vs $1$), so for $\Re w\ge1-\delta$,
$H_z(w),H_z'(w)=O(\log\log\log Y)$ uniformly in $z=Y^{1/3}$ and
odd $d\le L^B$ (worst case $d$ primorial:
$\prod_{\ell\mid2d}\ell/(\ell-1)\asymp\log\log\log Y$).
$A(1)=0$ (zero of $1/\zeta$), and
$$
A_1:=A'(1)=H_z(1)=\frac{\pi^2}6\prod_{\ell\mid2d}\frac{\ell+1}{\ell}
+o(1),\qquad c_EA_1=1\ \text{exactly in the limit}
$$
[PROVED arithmetic: $(\frac6{\pi^2}\prod\frac{\ell}{\ell+1})
(\frac{\pi^2}6\prod\frac{\ell+1}{\ell})=1$]. This is the
coprimality cancellation: squarefree $6/\pi^2$, $E$-exclusion, and
$b'$-exclusion factors cancel against the $\mu$ Dirichlet series.
No Mertens citation is needed beyond PNT zero-free region below;
Mertens' product alone would give the wrong constant if the
$b'$-exclusion factor $\prod\ell/(\ell+1)$ were dropped.

**Partial sums [PROVED sketch, standard Perron + de la Vallée
Poussin].** $S_0(x)=\sum_{b'\le x}a(b')/b'$,
$S_1(x)=\sum_{b'\le x}a(b')\log b'/b'$. Perron:
$S_0(x)=\frac1{2\pi i}\int A(1+u)x^u\,du/u$ (pole at $u=0$
cancelled by $A(1)=0$), $S_1$ similarly with $-A'(1+u)$, residue
$-A_1$. Shifting to the zero-free boundary
$\Re u=-c/\log(|t|+2)$, using $1/\zeta\ll\log(|t|+2)$ there and
$H_z,H_z'=O(\log\log\log Y)$, truncation
$T=\exp(\sqrt{\log x})$:
$$
S_0(x),\ S_1(x)+A_1\ \ll\ (\log\log\log Y)\,
e^{-c\sqrt{\log x}},\qquad 2\le x\le B_0,
$$
uniformly in $d,z$ as above. (Coefficients $|a|\le1$; Perron
truncation error absorbed.)

**Assembly [PROVED given (1) leading term].** Taylor:
$F(\alpha)=F(0)+F'(0)\alpha+\int_0^\alpha(\alpha-t)F''(t)dt$.
Then $\sum a(b')b'^{-1}F(\alpha_b)
=F(0)S_0(B_0)+\frac{F'(0)}L S_1(B_0)
+\int_0^{1/2}F''(t)R(t)dt$,
$R(t)=\sum_{\alpha_b>t}\frac{a(b')}{b'}(\alpha_b-t)
=\frac{S_1(B_0)-S_1(Y^t)}L-t\,(S_0(B_0)-S_0(Y^t))$.
Bounds above give $R(t)\ll(\log\log\log Y)
\bigl(e^{-c\sqrt{tL}}/L+t e^{-c\sqrt{tL}}\bigr)$ for $tL\ge1$ and
$O(\log\log\log Y/L)$ for $tL<1$; integrating,
$\int_0^{1/2}|R|=O(\log\log\log Y/L^2)$. Hence
$$
\sum_{b'\le B_0}\frac{a(b')}{b'}F(\alpha_b)
=-\frac{A_1(1-\ln2)}L+O\!\left(\frac{\log\log\log Y}{L^2}\right),
$$
and $c_EA_1=1$ gives the main term of $(\ast)$.

**Sharp cutoff correction [PROVED].** The $b'\le B_0=c_B\sqrt Y$
cutoff contributes **no** boundary term at order $1/L$:
$F(1/2)S_0(B_0)$ is $e^{-c\sqrt L}$-small, and $c_B$ (dyadic fuzz)
affects $C_d$ only at $O(Ye^{-c\sqrt L})$. The
`bilinear-main-structure.md` shorthand $-(\log X)^{-1}\int f'$ is
wrong two ways: the correct coefficient is $-f'(0)/\log Y$ (times
$A_1$ here), not $-\int_0^{1/2}f'$; and including the sharp-cutoff
delta in $\int f'$ would give $+f(0)/\log Y$, also wrong. Test:
$f\equiv1$ gives $S_0(B_0)=o(1/L)$, not $1/L$; $f(\alpha)=\alpha$
gives $-A_1/L$. Same lemma holds for coefficient classes
$a^*(b')=a(b')P(\text{additive weights }O((\log\ell)^k/\ell^k),
\ell\mid b')$ with Dirichlet series $\zeta(w)^{-1}H^*(w)$,
$H^*=O((\log\log Y)^A)$ in the zero-free region: sum
$=-H^*(1)F'(0)/L+O((\log\log Y)^A/L^2)$ [PROVED sketch, same proof;
local ratio $1+O((\log\ell)^A/\ell^2)$]. This handles the
structured $1/L,1/L^2$ terms in (1), whose pointwise size for
primorial $b'$ can be $(\log\log Y)^A$ but whose $\mu$-mean is
controlled by $H^*(1)=O(\log\log\log Y)$.

## 5. Why naive Dickman/HT citation fails [PROVED arithmetic]

HT leading term with relative error $O(1/\log z)=O(1/L)$ gives
inner error $O(T/L)$ per $b'$. Absolute summation:
$\sum_{b'\le B_0}Y/(b'L)\asymp Y$ (since $\sum_{b'\le\sqrt Y}1/b'
\asymp L$), versus allowed error $Y\log\log Y/L^2$: short by
$\asymp L^2/\log\log Y$. The $1/L$ inner correction must be
expanded explicitly and shown structured so §4 cancellation gains
another $1/L$; the unstructured remainder must be
$O(\log\log Y/L^3)$ relative, or structured at $1/L^2$ plus
$O(\log\log Y/L^3)$ remainder. Double-Mellin (exact identity
$F_Q$-product $\times$ untruncated $b'$-series
$=\prod_{\ell>z}(1-\ell^{-s})$, then Perron in $b'\le B_0$ and
Mellin in $\Phi$) is equivalent and hits the same uniformity:
saddle $\sigma_Q$ depends on $Q=Q(b',d)$, tail bounds for
$|F_Q(\sigma_Q+it)|$ uniform in $Q$ are needed. No shortcut.

## 6. Precise obstruction: US2 [OPEN as literature; DERIVABLE by HT method]

**US2 (uniform saddle expansion).** Uniformly for odd
$d\le L^B$, $(b',2d)=1$, $b'\le B_0$, $u\in[3/2,3]$:
$$
I(b')=T\!\int\!\Phi\left[D_0+\frac{D_1}L+\frac{D_2}{L^2}+R\right],
\quad |R|\ll_{\Phi,B}\frac{\log\log Y}{L^3},
$$
$D_0$ as in (1); $D_j/D_0$ a polynomial in $u$, $\Phi$-moments,
and additive sums $\sum_{\ell\mid b'}O((\log\ell)^k/\ell^k)$,
$\sum_{\ell\mid2d}O((\log\ell)^k/\ell^k)$, with bounded
$u$-derivatives, so §4's coefficient-class lemma applies.

Given US2, $(\ast)$ follows with explicit error budget [PROVED
assembly]: $D_0$ term $=$ main $+O(Y\log\log\log Y/L^2)$;
$D_1/L,D_2/L^2$ terms $=O(Y\log\log\log Y/L^2)$ by §4;
remainder $\sum_{b'}T|R|\ll Y(\log\log Y/L^3)\sum1/b'
=O(Y\log\log Y/L^2)$; sharp $b'$ cutoff $O(Ye^{-c\sqrt L})$.
If US2 remainder is only $O((\log\log Y)^A/L^3)$, $A>1$, the
conclusion weakens to $O(Y(\log\log Y)^A/L^2)$ — the stated error
exponent is exactly as strong as US2's remainder. US2 is plausible
by adapting HT saddle analysis to $F_Q$ (Gaussian width
$t\asymp1/L$, variance $\asymp L^2$; tail
$|F_Q(\sigma_Q+it)|\le F_Q(\sigma_Q)$ pointwise in each factor,
phase cancellation from $\sum_{\ell\notin Q}$ losing only
$O((\log\log Y)^2)$ of variance; $\Phi$ smooth gives Mellin decay),
but it is lengthy, uniformity in $Q$ is the whole point, and it is
**not executed in the sources or in HT as cited**. Sharp
$\Phi=\mathbf1_{[1/2,1]}$ additionally needs endpoint boundary
expansions (Mellin decay only $1/|t|$); not covered.

## 7. Principal / nonprincipal / large modulus audit [DERIVABLE]

How $(\ast)$ is used, factor check. Block $N\in[Y,Y+H]$,
$H=Y/L^K$, $K$ large fixed; $1/W(N)=\frac{L^2}{Y}\sum_{d\mid N}a(d)
(1+o(1))$, $a(d)=\mu(d)/\phi(d)$ odd squarefree [PROVED identity].
Swap $(q,m)$, $N=q+m$, $q$ prime, $m$ weighted $c_{\rm main}^{\rm fr}$,
$\Phi(m/Y)$; $d\mid q+m$ via characters mod $d$ (diagonal
$(m,d)>1$ or $q\mid d$ forces $q\mid d$, $q\le L^B$: negligible
[PROVED]).

- **Principal, $d\le L^B$:** factor $a(d)/\phi(d)=\mu(d)/\phi(d)^2$;
  $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2
  =\prod_{\ell>2}(1-(\ell-1)^{-2})=C_2$ [PROVED], tail
  $d>L^B$ is $O((\log\log Y)^2/L^B)$. Prime count in interval
  length $H$ in the required residue class:
  $H/(\phi(d)L)(1+O(\log\log Y/L))$ uniformly for
  $m\le Y-Y/L^3$ by Siegel–Walfisz (modulus $\le L^B$, ineffective
  constants; Sources) applied to $\psi(x+H)-\psi(x)$,
  error $Y e^{-c\sqrt L}$ beaten by $H=Y/L^K$; strip
  $m>Y-Y/L^3$ unsigned $\sum|c(m)|\ll Y/L^2$ negligible; there
  $\log q=L+O(\log\log Y)$. With $(\ast)$ and $\int\Phi=1/2$:
  block contribution to $\frac2X\sum S_{\rm main}/W$ is
  $\frac2Y\cdot\frac{L^2}Y\cdot C_2\cdot
  \bigl(-(1-\ln2)\frac{Y}{2L}\bigr)\cdot\frac{H}{L}
  =-C_2(1-\ln2)H/Y$ [PROVED arithmetic]; summing blocks gives
  $-C_2(1-\ln2)\approx-0.2025725$. Error from $(\ast)$:
  $O(\log\log Y/L)$ relative to main, i.e. AVG error
  $O(\log\log X/\log X)$ as claimed in Directive 05 §6.
- **Nonprincipal, $d\le L^B$:** Siegel–Walfisz
  $\sum_{q}\chi(q)\ll Y e^{-c_B\sqrt L}$ (interval form as above)
  against trivial $\sum_m|c(m)|\Phi\ll YL$; summed over
  $d,\chi$ with weight $|a(d)|/\phi(d)$ costing
  $\sum_d|\mu(d)|/\phi(d)\asymp\log\log Y$: total
  $e^{-c\sqrt L}$ times polylog versus principal — negligible
  [DERIVABLE, ineffective threshold].
- **Large modulus, $d>L^B$:** no character expansion. Per pair
  $(m,q)$, $\sum_{d\mid N,d>L^B}|a(d)|
  \le(\log\log Y/L^B)2^{\omega(N)}$; Cauchy with
  $\sum_m|c(m)|^2\le\sum_m\tau(m)^2\ll YL^3$ and mean
  $4^{\omega(N)}\asymp L^3$ over the block, $q$-count per $m$
  $\ll H/L$ (Brun–Titchmarsh): normalised error
  $O(L^4\log\log Y/L^B)$ after summing blocks; $B\ge14$ gives
  $O(L^{-9})$ [DERIVABLE sketch, matching Directive 05 §6].
  Hence $B$ in $(\ast)$ is any fixed exponent for the lemma,
  chosen $\ge14$ (say $20$) in application; $C_d$ uniformity must
  hold at that $B$, constants depending on $B$.
- **Freezing $z,B_0$:** $B_0$ jump in $O(1)$ blocks per dyadic
  scale, unsigned mass $O(L^3)$ for $S_{\rm main}/W$, block
  fraction $L^{-K}$; $z(N)/z(Y)=1+O(L^{-K})$, primes in between
  contribute $\sum_p1/p=O(1/(L^{K+1}))$ of unsigned mass.
  $K$ large makes both $O(L^{-9})$ [DERIVABLE sketch as in
  Directive 05 §6; not part of Mission A lemma].

AVG-MAIN therefore remains DERIVABLE modulo US2 + standard
theorems, with error $O(\log\log X/\log X)$, ineffective
threshold. It permits an exceptional set containing any specified
$N$; citing it toward uniform BIL-MAIN/MIN would need
sup-deviation transfer of EQUIVALENT-TO-MIN strength [PROVED
logic, prior DYAS]. **No MIN claim.**

## 8. Ledger

| Claim | Label |
|---|---|
| $C_d,\Phi,Y,B$ undefined in the three sources | PROVED audit |
| Reconstruction §2; odd restriction forced by factor check | RECONSTRUCTION |
| $\rho'(3)=-(1-\ln2)/3$, $F'(0)=1-\ln2$ | PROVED |
| $c_EA_1=1$ local cancellation | PROVED arithmetic |
| $\mu$-mean lemma, sharp-$b'$ correction $-f'(0)/L$ | PROVED sketch (PNT zero-free + Perron) |
| HT/Dickman citation alone insufficient, short $L^2/\log\log Y$ | PROVED arithmetic |
| US2 uniform saddle expansion, remainder $O(\log\log Y/L^3)$ | OPEN in literature as stated; DERIVABLE by HT method, not executed |
| $(\ast)$ with stated error | DERIVABLE modulo US2 |
| Principal/nonprincipal/large-modulus assembly, $B\ge14$ | DERIVABLE (Siegel–Walfisz ineffective) |
| AVG-MAIN | DERIVABLE modulo US2; no MIN consequence |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, unproved |

## Sources

Internal: `directive05-pos.md` §6, `bilinear-main-structure.md` §6,
`liouville-limit-heuristic-averaged.md`.

External (web search 13 Dec 2026; only statements actually used
above, with uniformity as audited):
- Dickman $\rho$, $u\rho'(u)=-\rho(u-1)$, $\rho=1-\log u$ on $[1,2]$:
  https://arxiv.org/pdf/1212.1581
- Hildebrand–Tenenbaum, *Integers without large prime factors*
  (saddle $\alpha(x,y)$, $\Psi(x,y)$ estimates):
  https://tenenb.perso.math.cnrs.fr/PPP/Survey_friables.pdf
- Soundararajan, smooth numbers in AP (HT saddle form,
  $\alpha=1-\xi(u)/\log y+\cdots$, $e^{\xi}=1+\xi u$):
  https://arxiv.org/pdf/0707.0299
- Siegel–Walfisz, modulus $\le(\log x)^B$, ineffective:
  https://arxiv.org/pdf/math/0602116v1
- Standard texts for Perron + de la Vallée Poussin zero-free
  region, $1/\zeta$ bounds, Brun–Titchmarsh, $\sum\tau(n)^2$:
  Davenport, *Multiplicative Number Theory*; Tenenbaum,
  *Introduction to Analytic and Probabilistic Number Theory*
  (cited as literature, no uniformity beyond standard statements
  used).
