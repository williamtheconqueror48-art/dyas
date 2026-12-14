# DYAS Directive 06 — Mission B: $P-E$ direct representation, $t=1/t=r$ pairing, residue isolation

Inputs: `bilinear-main-structure.md`, `directive05-pos.md` only.
**Goldbach is NOT proved. MIN is NOT proved. BIL-MAIN is NOT
proved.** Labels: PROVED / HEURISTIC / OPEN. Exact finite
computations are labelled PROVED at the stated $N$ only; they
prove no asymptotic.

Notation exact: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$B_0=2^J\le\sqrt N<2^{J+1}$, $c_B=B_0/\sqrt N\in(1/2,1]$,
$W(N)=N\log^{-2}N\prod_{\rm odd\ \ell\mid N}(\ell-1)/(\ell-2)$,
$\alpha(d_1)=1$ iff $d_1$ is $z$-smooth squarefree,

$$
S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'},\quad
A_{b'}=\#\{d_1:\alpha(d_1)=1,(d_1,b')=1,
N/2\le b'd_1\le N-2,\ N-b'd_1\ {\rm prime}\},
$$

$M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$, and $P,E$ as in
Directive 05: $S_{\rm main}=-P+E$ exactly, $P\ge0$ the
$t=r$, $s_T=1$ count, $E$ sign-indefinite. Heuristically
$P/W,E/W=a\log\log N+O(1)$,
$a=2C_2e^{-\gamma}\rho(3/2)\approx0.4407$, cancelling to
$(P-E)/W\to C_2(1-\ln2)=0.2025725$ [HEURISTIC, Directive 05].
Mission B question: is there a representation of $P-E$ in
which that cancellation is visible before estimating, a
pairing of the $t=1$ and $t=r$ parts, a generating identity
for $M_s(B_0/r)$, a canonical cutoff parametrisation, and an
isolation of $0.2025725$ as residue/pole/local factor with
the prime singular series preserved?

## Verdict

1. **Yes as algebra, no as estimate.** The cancellation-
   preserving object is not $P$ versus $E$. It is
   $D:=P-E=-S_{\rm main}=R-T_1$, where $R$ is the full
   $t=r$ part with coefficient $M_s(B_0/r)$ retained and
   $T_1$ is the full $t=1$ part with coefficient
   $M_m(B_0)$ retained (§1) [PROVED]. $P/E$ is obtained
   from $R/T_1$ by transferring $E_r=P-R$ across the
   minus sign; that transfer is exactly what manufactures
   two separately growing positive-looking masses.
   Equivalently $R$ is minus the rough-$b'$ part of the
   original bilinear sum and $T_1$ is the smooth-$b'$
   part (§2) [PROVED]. No termwise $t=1\leftrightarrow
   t=r$ pairing exists preserving $m$ (hence $q=N-m$):
   the supports are disjoint [PROVED]. The pairing is
   scale-wise, in $\alpha=\log b'/\log N$: for
   $\alpha<1/3$ only the smooth/$t=1$ side exists; for
   $\alpha\in[1/3,1/2]$ both sides are present and
   cancel bin-by-bin at tested $N$ (§2, §7)
   [PROVED at stated $N$; asymptotic form HEURISTIC].
2. **Generating identity is exact and shows where the
   content sits.** For odd smooth squarefree cofactor
   $s$, $\sum_s M_s(T)s^{-s}=F_T(s)=A_z^{\rm odd}(s)U_T(s)$
   with $A_z^{\rm odd}(s)=\prod_{2<\ell\le z}(1+\ell^{-s})$
   and $U_T$ a truncated Möbius sum over $u\le T$ (§3)
   [PROVED algebra]. Untruncated, $F_\infty(s)\equiv1$:
   all content is the truncation $u\le T$. There is no
   literal pole: at fixed $z,B_0$ the coefficient
   Dirichlet series is a finite Dirichlet polynomial.
   The "residue" $0.2025725$ is a scaling-limit residue
   in variables $w=(s-1)\log N$, $\kappa=\log T/\log z$,
   $\alpha=\log b'/\log N$ (§§3–5) [HEURISTIC scaling;
   uniform pointwise form OPEN].
3. **Residue isolation.** $0.2025725\ldots=C_2\rho(2)$,
   $\rho$ Dickman, $\rho(2)=1-\ln2$, equivalently
   $-3\rho'(3)=\rho(2)$ by $u\rho'(u)=-\rho(u-1)$ (§5)
   [PROVED arithmetic]. In the coefficient sum (prime
   condition removed, smooth weight in $m/Y$) the factor
   $\rho(2)$ is isolated by Mellin localisation at
   $\alpha=0$: smooth-squarefree cofactor density
   $(4/\pi^2)\rho(3-3\alpha)$, coprimality Dirichlet
   series $(\pi^2/4)s+o(s)$ at $s\to0$, derivative
   $-3\rho'(3)=\rho(2)$ (§4) [HEURISTIC derivation;
   averaged form is the Directive 05 §6 principal lemma,
   not reproved here]. The prime condition contributes
   the singular series
   $\mathfrak S(N)=2C_2\prod_{\rm odd\ \ell\mid N}
   (\ell-1)/(\ell-2)$, so that heuristically
   $D\sim \tfrac12\mathfrak S(N)\rho(2)N\log^{-2}N
   =C_2\rho(2)W(N)$ (§5) [HEURISTIC pointwise; OPEN
   uniformly]. Replacing the prime condition by an
   independent density $\mathfrak S(N)/\log N$ per
   $(b',d_1)$ pair is **false** at $\ell\le z$: the
   local factors there are entangled with the smooth
   cofactor and the $M_s$ truncation (§5) [PROVED
   obstruction to that model, by the local-factor
   computation]. $C_2$ and $\prod_{\ell\mid N}$ must be
   kept separate from $W$; $W$ already contains the
   second factor and not the first.
4. **Canonical cutoff parametrisation.** Use general
   $B=\sqrt N\,e^{-\tau}$, $\tau\in[0,\ln2)$ for the
   dyadic $B_0$ ($\tau=-\log c_B$), and $\alpha$ for
   $b'$-scale, $\kappa=\log(B/r)/\log z\in[0,1/2]$ for
   the $t=r$ truncation scale (§6). $D(B)$ is
   heuristically $o(W)$-stable in $\tau$ while
   $P(B),E(B),R(B),T_1(B)$ each move by $\Theta(W)$
   [HEURISTIC; PROVED at $N=10^7$ in §7: $D/W$ moves
   $0.240$–$0.259$ over $c\in[1/2,1]$ while $P/W$ moves
   $0.316$–$0.396$ and $E/W$ moves $0.071$–$0.146$].
   Any argument that fixes $c_B$ and estimates $P,E$
   separately is estimating a $\tau$-artefact at the
   same order as the margin. Uniform $o(W)$-stability
   in $\tau$ at fixed $N$ is OPEN — it is a boundary
   $\alpha=1/2$ Möbius-cancellation statement of the
   same parity strength as BIL-MAIN in aggregate.

## 1. Direct representation $D=P-E=-S_{\rm main}=R-T_1$ [PROVED]

Define

$$
\begin{aligned}
R(N)&=\sum_{\substack{q\le N/2\ {\rm prime}\\ m=N-q=rs,\
z<r\le B_0\ {\rm prime}\\ s\ z\text{-smooth sqfree}}}
M_s(B_0/r),\\
T_1(N)&=\sum_{\substack{q\le N/2\ {\rm prime}\\
m=N-q\ z\text{-smooth sqfree}}} M_m(B_0).
\end{aligned}
$$

Grouping $(b',d_1)$ by $m=b'd_1=N-q$ as in Directive 05
§1 gives $S_{\rm main}=\sum_q c_{\rm main}(N-q)$,
$c_{\rm main}(m)=\mu(t)M_s(B_0/t)$ for $m=st$ squarefree
($s$ smooth part, $t$ rough part), $0$ otherwise, with
$t=1$ or $t=r$ prime, $z<r\le B_0$, the only nonzero
cases. Hence exactly

$$
\boxed{\ D(N):=P(N)-E(N)=-S_{\rm main}(N)=R(N)-T_1(N)
      =\sum_{q\le N/2\ {\rm prime}} d(N-q)\ }
$$

where $d(m)=M_s(B_0/r)$ if $m=rs$ as above,
$d(m)=-M_m(B_0)$ if $m$ is $z$-smooth squarefree, and
$d(m)=0$ otherwise (non-squarefree $m$, rough composite
$t$, or $t>B_0$). Also $D=-\sum_{b'\le B_0}\mu(b')A_{b'}$
by definition. The relation to $P,E$ is exact:
$E=E_1+E_r$ with $E_1=T_1$ and
$E_r=\sum_{t=r}(1_{\{s_T=1\}}-M_s(B_0/r))=P-R$, so

$$
P-E=P-T_1-(P-R)=R-T_1.
$$

So $P/E$ is $R/T_1$ with $E_r$ moved from the $R$ side
to the $E$ side. Heuristically $R$ and $T_1$ share the
same $\log\log N$ coefficient $K_1$ (with
$K_1+K_r=a$ in Directive 05 notation, $E_r\sim
K_r(\log\log N)W$) and $R-T_1$ cancels it; $P$ and $E$
share coefficient $a$ only after the transfer
[HEURISTIC sizes, Directive 05 §2; algebra PROVED].
**Estimating $P$ and $E$ separately is therefore never
the cancellation-preserving route, even before the
Directive 05 result that fixed $p_0>e_0$ is
heuristically false.** The objects to keep intact are
$R,T_1$, or equivalently the $\alpha$-bins of
$-\sum_{b'}\mu(b')A_{b'}$ (§2).

Diagonal terms: $q=2$ gives $m=N-2$ even; $m$ even
otherwise forces $q$ even. Even-$m$ contributions to
$D$ are $O(\tau(N))$ in total [PROVED, Directive 05 §1
diagonal bound]. Below, $m,s,b',d_1$ are taken odd in
all main-term models, with the diagonal discarded as
$o(W)$; it is retained in every exact formula and in
the numerics of §7.

## 2. $t=1$ / $t=r$ pairing: smooth versus rough $b'$ [PROVED algebra; HEURISTIC sizes]

Swap the divisor sum inside $M_s$. For $t=r$:
$M_s(B_0/r)=\sum_{u\mid s,u\le B_0/r}\mu(u)$, and
$b'=ur$ runs over squarefree $b'\le B_0$ with a rough
prime factor $r>z$ (necessarily unique, since
$r^2>z^2\approx N^{2/3}>B_0$), $d_1=s/u$ smooth
squarefree coprime to $b'$, $\mu(b')=-\mu(u)$. For
$t=1$: $M_m(B_0)=\sum_{u\mid m,u\le B_0}\mu(u)$, and
$b'=u$ runs over $z$-smooth squarefree $b'\le B_0$,
$d_1=m/u$. Hence exactly

$$
R=-\!\!\sum_{\substack{b'\le B_0\\ b'\ {\rm has\ a\ prime\
factor}>z}}\!\!\mu(b')A_{b'},\qquad
T_1=\!\!\sum_{\substack{b'\le B_0\\ b'\ z\text{-smooth
sqfree}}}\!\!\mu(b')A_{b'}.
$$

So the $t=1/t=r$ split in $m$-coordinates is the
smooth/rough split of $b'$ in bilinear coordinates.
Consequences [PROVED]:

- **No termwise pairing.** $t=1$ terms have $m$ smooth,
  $t=r$ terms have $m$ with a prime factor in
  $(z,B_0]$; supports in $m$ are disjoint, so no
  involution preserving $m$ (hence $q$) pairs them.
  Any pairing moves $m$, i.e. moves the prime $q$, or
  averages. A claimed combinatorial pairing that does
  not say which is false.
- **Scale threshold.** Rough $b'$ satisfies
  $b'\ge r>z$, i.e. $\alpha=\log b'/\log N>1/3$. For
  $\alpha<1/3$ only $T_1$ (smooth $b'$) contributes to
  $D$, with sign $-\mu(b')A_{b'}$. For
  $\alpha\in[1/3,1/2]$ both contribute. The
  $\log\log N$ masses of $R$ and $T_1$ both live in
  $\alpha\in[1/3,1/2]$ heuristically: $R$ by the
  threshold, $T_1$ because its $\alpha<1/3$ part is
  the small-$b'$ Möbius sum whose total is $O(W)$ by
  the localisation in §4 [HEURISTIC].
- **Truncation scales.** $T=B_0/t$ and $s=m/t$ satisfy
  $T/s=B_0/m\in[c_B/\sqrt N,\,2c_B/\sqrt N]$ in both
  cases [PROVED arithmetic]. The universal small
  parameter is $B_0/m\asymp N^{-1/2}$, not $T$ alone.
  In log scale: $\log T/\log z=3(1/2-\beta)+o(1)$ for
  $t=r$, $\beta=\log r/\log N\in[1/3,1/2]$, so
  $\kappa:=\log T/\log z\in[0,1/2]$; for $t=1$,
  $\kappa=3/2+o(1)$.

Numeric $\alpha$-bins at $N=10^7$ (§7): $D/W$ per
$0.05$-bin is $+0.04$ to $+0.05$ for
$\alpha\in[0.05,0.35]$ (after the $b'=1$ bin $-0.092$)
and $+0.01$ to $+0.02$ for $\alpha\in[0.35,0.50]$,
while in the last three bins $R/W$ and $T_1/W$ are
separately $0.05$–$0.14$ and cancel to the bin value
[PROVED at $N=10^7$]. This is the pairing made visible:
bin-wise in $\alpha$, not termwise in $m$. A closed
form for the limiting bin density $f_D(\alpha)$,
$\int_0^{1/2}f_D=C_2\rho(2)$, is OPEN (Directive 04
already records $f$ closed form as not derived); the
bins above are finite-$N$ values, not $f_D$.

## 3. $M_s(T)$ mean / generating identity [PROVED algebra]

Fix $s$ squarefree. $M_s(T)=\sum_{u\mid s}\mu(u)
1_{\{u\le T\}}$, with Mellin form, for $c>0$,
$T$ not a divisor of $s$,

$$
M_s(T)=\frac1{2\pi i}\int_{(c)}\frac{T^w}{w}
\prod_{p\mid s}(1-p^{-w})\,dw
$$

[PROVED, standard Perron]. The factor
$\prod_{p\mid s}(1-p^{-w})$ vanishes to order
$\omega(s)$ at $w=0$; there is no pointwise sign
theorem for $M_s(T)$ (values $-3,\dots,6$ already in
the $t=1$ part at $N=10^7$, Directive 04 §1)
[PROVED at stated $N$].

Mean over the smooth cofactor. Restrict to odd $s$
(main term; even $s$ is diagonal). For any $s$-variable
$\sigma$ (rename to avoid clash: use $\sigma$ for the
Dirichlet variable, $s$ for the cofactor),

$$
F_T(\sigma):=\sum_{\substack{s\ {\rm odd},\ z\text{-smooth
sqfree}}} M_s(T)\,s^{-\sigma}
=A_z^{\rm odd}(\sigma)\,U_T(\sigma),
$$

$$
A_z^{\rm odd}(\sigma)=\prod_{2<\ell\le z}(1+\ell^{-\sigma}),
\qquad
U_T(\sigma)=\sum_{\substack{u\le T\\ u\ {\rm odd},\
z\text{-smooth sqfree}}}\mu(u)\prod_{p\mid u}
(p^{\sigma}+1)^{-1}.
$$

Proof: $M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$; write
$s=uv$, $v$ odd smooth squarefree coprime to $u$;
$\sum_v v^{-\sigma}=\prod_{\ell\le z,\ell\nmid u}
(1+\ell^{-\sigma})
=A_z^{\rm odd}(\sigma)\prod_{p\mid u}(1+p^{-\sigma})^{-1}$;
collect $u^{-\sigma}\prod_{p\mid u}(1+p^{-\sigma})^{-1}
=\prod_{p\mid u}(p^\sigma+1)^{-1}$. [PROVED algebra;
finite sums, since odd smooth squarefree $s$ form a
finite set.] Untruncated,
$U_\infty(\sigma)=\prod_{2<\ell\le z}(1-( \ell^\sigma+1)^{-1})
=1/A_z^{\rm odd}(\sigma)$, so

$$
F_\infty(\sigma)\equiv1,\qquad
F_T(\sigma)-1=-A_z^{\rm odd}(\sigma)
\sum_{\substack{u>T\\ u\ {\rm odd\ smooth\ sqfree}}}
\mu(u)\prod_{p\mid u}(p^\sigma+1)^{-1}.
$$

**All content is the truncation.** In particular the
coefficient Dirichlet polynomial of $D$ (odd $m$,
$B,z$ frozen) is exactly

$$
\mathcal D_{B,z}(\sigma)
=-F_B(\sigma)+\sum_{z<r\le B}r^{-\sigma}F_{B/r}(\sigma)
$$

[PROVED algebra from §1 definitions]. At fixed $B,z$
this is a finite Dirichlet polynomial: **there is no
literal pole whose residue is $0.2025725$.** The
residue language is only correct in the scaling limit
$N\to\infty$ with $z=N^{1/3}$, $B\asymp\sqrt N$,
$\sigma=1+w/\log N$, $\kappa=\log T/\log z$ fixed
[HEURISTIC scaling]. Specialising at $\sigma=1$ alone
is misleading: $F_T(1)$ is $O(1)$–$O(\log z)$ depending
on $\kappa$ (numeric table §7: $F_1(1)=A_z^{\rm odd}(1)
\approx3.92$ at $z=215$, $F_{2048}(1)\approx1.10$),
and $\sum_r r^{-1}F_{B/r}(1)$ has heuristically a
$\log\log$-type divergence at $\kappa\to0$ ($r\to B$)
that the
interval restriction $m\in[N/2,N]$ and the prime local
factors remove in $D$ itself. Anyone quoting
$F_T(1)$ as the size of $R$ or $T_1$ has dropped the
Mellin variable $w$ and the prime condition.

Smooth cofactor convolution, for reference [PROVED
algebra]: every odd squarefree $m$ factors uniquely as
$m=st$, $s$ $z$-smooth, $t$ $z$-rough, so with
$\beta(t)=1_{\{t\ {\rm odd\ rough\ sqfree}\}}$,

$$
\mu^2_{\rm odd}=\alpha_{\rm odd}*\beta,\qquad
\prod_{\ell\ {\rm odd}}(1+\ell^{-\sigma})
=A_z^{\rm odd}(\sigma)\prod_{\ell>z}(1+\ell^{-\sigma}).
$$

$D$ keeps only $t=1$ and $t=r\le B$ from $\beta$, with
$M_s(B/t)$ in place of $1$: it is a truncated,
Möbius-weighted piece of this convolution, not the
convolution itself. The rough mass $-G+S$ (Goldbach
and semiprime $m$) sits in $t$ composite or $t>B$,
i.e. in the tail, cancelled there by non-rough
factorisations (Directive 04 §1) [PROVED support
statement]. Hence $1$ and $\ln2$ in $1-\ln2$ are
**not** visible termwise inside $S_{\rm main}$ as
$G$ versus $S$; they appear only through the scaling
limit of §4–§5.

## 4. Coefficient sum: isolating $\rho(2)$ by Mellin localisation [HEURISTIC derivation]

Remove the prime condition and put a smooth weight
$\Phi(m/Y)$, $\Phi$ supported in $[1/2,1]$, $Y$ the
scale ($Y=N$ in $D$). The coefficient sum is

$$
\mathcal C(\Phi):=\sum_m d(m)\Phi(m/Y)
=-\sum_{b'\le B}\mu(b')\sum_{d_1}\alpha(d_1)
\Phi(b'd_1/Y)+o(Y/\log Y),
$$

odd $b',d_1$, $(d_1,b')=1$, diagonal discarded
[PROVED regrouping as in §1–§2, with $\Phi$ in place
of the prime indicator and interval]. Heuristic
evaluation in three steps, each labelled:

(i) **Smooth cofactor density** [HEURISTIC; standard
Dickman input of the type cited in Directive 05 §6,
not reproved here]. Odd $z$-smooth squarefree $d_1$ at
scale $x=Y^{1-\alpha}$, $z=Y^{1/3}$,
$u=\log x/\log z=3(1-\alpha)\in[3/2,3]$, have density

$$
\delta(u)=\frac{4}{\pi^2}\rho(u),
$$

$4/\pi^2$ the density of odd squarefree integers
($\tfrac12\prod_{\ell\ {\rm odd}}(1-\ell^{-2})
=\tfrac12\cdot(6/\pi^2)/(3/4)=4/\pi^2$ [PROVED
arithmetic]) and $\rho(u)$ the Dickman largest-prime-
factor function. Coprimality $(d_1,b')=1$ multiplies
the density by $\prod_{p\mid b',p\le z}(1+1/p)^{-1}$
to leading local order [HEURISTIC local factor].
Thus $\sum_{d_1}\alpha(d_1)\Phi(b'd_1/Y)
\approx (Y/b')\,(4/\pi^2)\rho(3-3\alpha)
\prod_{p\mid b',p\le z}(1+1/p)^{-1}\int\Phi$,
$\alpha=\log b'/\log Y$.

(ii) **Coprimality Dirichlet series** [PROVED Euler
product; HEURISTIC limit]. With
$g(\alpha)=(4/\pi^2)\rho(3-3\alpha)$,

$$
G(\sigma):=\sum_{b'\ {\rm odd}}\mu(b')b'^{-1-\sigma}
\prod_{\substack{p\mid b'\\ p\le z}}(1+1/p)^{-1}
=\prod_{2<p\le z}\Bigl(1-\frac{p^{-\sigma}}{p+1}\Bigr)
\prod_{\substack{p>z\\ p\ {\rm odd}}}(1-p^{-1-\sigma}).
$$

As $\sigma\to0$ with $z=Y^{1/3}$: $1/\zeta(1+\sigma)
\sim\sigma$; $\prod_{2<p\le z}(1-1/(p+1))
=\prod p/(p+1)\sim\pi^2e^{-\gamma}/(4\log z)$ by
Mertens; $(1-2^{-1})\prod_{2<p\le z}(1-1/p)
\sim e^{-\gamma}/\log z$; ratio gives

$$
G(\sigma)=\frac{\pi^2}{4}\,\sigma+o(\sigma)
\qquad(\sigma=w/\log Y,\ w\ {\rm fixed})
$$

[HEURISTIC limit from Mertens + $1/\zeta$ pole
cancellation; the $o(\sigma)$ uniformity in $w$ is
part of the unexecuted principal lemma of Directive
05 §6]. Note the mechanism: pole of $\zeta$ at
$\sigma=0$ cancelled by $\mu$, leaving a **zero** of
$G$ at $\sigma=0$ with slope $\pi^2/4$. The residue
below is this slope times a derivative, not a pole
residue of $G$ itself.

(iii) **Mellin localisation at $\alpha=0$** [HEURISTIC].
For smooth $g$,
$\sum_{b'}\mu(b')b'^{-1}g(\log b'/\log Y)
\times(\text{coprime factor})
=(2\pi i)^{-1}\int \hat g(w)G(-w/\log Y)\,dw
\sim -(\pi^2/4)g'(0)/\log Y$,
using $G(-w/\log Y)\sim-(\pi^2/4)w/\log Y$ and
$(2\pi i)^{-1}\int w\hat g(w)dw=g'(0)$. The total is
determined by $g'(0)$, i.e. by $b'=Y^{o(1)}$, even
though individual $\alpha$-bins contribute at the
same order after the prime condition is restored
(§2 numerics) — binning and Mellin localisation are
different groupings of the same cancellation, and
neither may be quoted as the other. Now
$g'(0)=(4/\pi^2)(-3)\rho'(3)$ and
$u\rho'(u)=-\rho(u-1)$ gives $-3\rho'(3)=\rho(2)$.
Therefore

$$
\boxed{\ \mathcal C(\Phi)\sim
\rho(2)\,\frac{Y}{\log Y}\int\Phi,\qquad
\rho(2)=1-\ln2\ }
$$

[HEURISTIC]. Sharp cutoff $b'\le B$ in place of smooth
$g$ adds an $\alpha=1/2$ boundary term; that it is
$o(Y/\log Y)$ is the cutoff-stability statement of
§6 [HEURISTIC; OPEN uniformly at fixed $N$ with prime
condition]. Numeric check (§7): coefficient-only
$R_c-T_{1,c}$ over $m\in[N/2,N)$ at $N=10^7$ is
$0.1593\,Y/\log Y$ against $\rho(2)\int_{1/2}^1
=\rho(2)/2=0.1534$ [PROVED at stated $N$].

## 5. Prime condition and singular series: isolating $C_2$ [HEURISTIC pointwise; OPEN uniform]

Restore $q=N-m$ prime. The singular series must be
kept whole:

$$
\mathfrak S(N)=2C_2\prod_{\rm odd\ \ell\mid N}
\frac{\ell-1}{\ell-2}
=2\prod_{\substack{\ell\ {\rm odd}\\ \ell\nmid N}}
\Bigl(1-\frac1{(\ell-1)^2}\Bigr)
\prod_{\substack{\ell\ {\rm odd}\\ \ell\mid N}}
\frac{\ell}{\ell-1},
\qquad
C_2=\prod_{\ell\ {\rm odd}}\Bigl(1-\frac1{(\ell-1)^2}\Bigr)
=0.6601618\ldots
$$

[PROVED algebra: local factor at $\ell\mid N$ is
$(1-(\ell-1)^{-2})(\ell-1)/(\ell-2)=\ell/(\ell-1)$;
at $\ell\nmid N$ it is $1-(\ell-1)^{-2}$; factor $2$
is $\ell=2$, $m$ odd.] Heuristically

$$
D(N)\sim \frac12\,\mathfrak S(N)\,\rho(2)\,
\frac{N}{\log^2N}=C_2\rho(2)W(N),
\qquad C_2\rho(2)=0.2025725\ldots
$$

[HEURISTIC pointwise]. The $\tfrac12$ is
$\int_{1/2}^1d\Phi$ for the interval $m\in[N/2,N]$;
$\rho(2)$ is §4; $\mathfrak S(N)/\log N$ is the prime
density factor **only after** averaging over the
coefficient local structure. Two warnings, both
load-bearing:

- **No per-pair independence.** For fixed $(b',d_1)$
  with $d_1$ $z$-smooth, $q=N-b'd_1$ prime $>z$
  forces $b'd_1\not\equiv N\pmod\ell$ for every
  $\ell\le z$. The local distribution of $b'd_1\bmod
  \ell$ for $\ell\le z$ is not the Goldbach local
  distribution (where $m$ is prime, so $m\not\equiv0
  \pmod\ell$): here $\ell\mid d_1$ or $\ell\mid b'$
  occurs with smooth-cofactor frequencies, and
  $M_s(B_0/r)$ truncation further correlates
  $\ell\le B_0/r$ with $s$. Multiplying the §4
  density $(Y/b')\delta(u)$ by $\mathfrak S(N)/\log N$
  per pair overcounts by a factor tending to infinity
  heuristically [PROVED obstruction to the model: the
  $\ell\le z$ exclusion product
  $\prod_{\ell\le z}(1-1/\ell)\asymp1/\log z$ is
  absent from the per-pair model and present in the
  exact sum; cf. $A_1/W=0.0915$ at $N=10^7$ in §7
  against per-pair model
  $\tfrac12\delta(3)\mathfrak S(N)\log N/(4/3)
  \approx0.21$, a ratio that grows with $\log N$ in
  the model].
  $C_2$ emerges only from the joint local computation
  — in averaged form, from
  $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2=C_2$ in the
  $1/W(N)$ expansion (Directive 05 §6) [PROVED Euler
  product identity; averaged architecture there, not
  reproved here].
- **Uniformity in $N$ is the whole problem.**
  $W(N)$ absorbs $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$,
  but finite corrections depend on small prime
  divisors of $N$ and on $c_B$ (Directive 05 §2:
  sampled $D/W$ at $\sim10^8$ ranges $0.176$–$0.252$
  across $N$). That these corrections cancel in
  $R-T_1$ to $o(W)$ uniformly in even $N$ is exactly
  BIL-MAIN at $\eta\to C_2\rho(2)$ [OPEN;
  EQUIVALENT-TO-MIN modulo tail, Directive 04].
  Averaged over $N\in[X,2X]$ the same computation is
  the AVG-MAIN route [HEURISTIC here; architecture
  Directive 05 §6], with exceptional-set gap $o(X)$
  versus empty. Nothing in §§1–4 closes that gap:
  the generating identity is algebra, the localisation
  is a main-term model, and neither supplies a
  parity-sensitive input false in the Type-I twist
  countermodel (Directive 04 §5).

## 6. Dyadic cutoff: canonical parametrisation [PROVED definitions; HEURISTIC stability; OPEN uniform]

Replace $B_0$ by general $B$ and define $D(B),R(B),
T_1(B),P(B),E(B)$ by the same formulas with $B$ in
place of $B_0$ ($R(B)=0$ if $B\le z$). All identities
of §1–§2 hold for every $B$ [PROVED]. Canonical
parameters:

$$
B=\sqrt N\,e^{-\tau},\quad \tau\in[0,\ln2)\ {\rm for}\
B_0\ (\tau=-\log c_B);\qquad
\alpha=\frac{\log b'}{\log N}\in[0,\tfrac12];\qquad
\kappa=\frac{\log(B/r)}{\log z}\in[0,\tfrac12]\ (t=r).
$$

$\tau$ measures dyadic fuzz, $\alpha$ is the pairing
scale of §2, $\kappa$ is the truncation scale of §3.
Increments: $D(B)-D(B-1)=-\mu(B)A_B$ for integer $B$
[PROVED], a single $\alpha=1/2$ boundary term.
Heuristically $D(B)$ is $o(W)$-stable as $\tau$ varies
in $[0,\ln2)$ — varying $\tau$ moves the $\alpha$
cutoff only by $\tau/\log N$, so even a finite bin
density $f_D(1/2)$ contributes $O(W/\log N)$, and
Möbius cancellation over $b'\asymp\sqrt N$ is the
mechanism behind that bin density — while $P(B),E(B),R(B),T_1(B)$ each move by
$\Theta(W)$ because the threshold $P^-(s)>B/r$ and the
truncation $M_m(B)$ shift by a constant factor in $T$
[HEURISTIC; Directive 05 §2 records $O(W)$ dyadic
effect on $P,E$ separately]. Numeric (§7, $N=10^7$,
$B=c\sqrt N$, $c=1/2,5/8,3/4,7/8,1$): $D/W\in
[0.240,0.259]$, $P/W\in[0.316,0.396]$,
$E/W\in[0.071,0.146]$, $R/W\in[0.316,0.374]$,
$T_1/W\in[0.071,0.124]$ [PROVED at stated $N$].
**Canonical choice:** state every main-range claim
for $D(B)$ with $\tau$ explicit, or averaged over
$\tau$ with a smooth cutoff in $\alpha$ (which is
what §4(iii) needs); never for $P(B_0),E(B_0)$ at the
dyadic point alone. Proving $\sup_\tau|D(\sqrt
Ne^{-\tau})-D(\sqrt N)|=o(W)$ uniformly in $N$ is
OPEN and, in aggregate with the tail, of
BIL-MAIN/MIN strength; it must not be assumed
silently when $c_B$ is frozen.

## 7. Numeric checks [PROVED at stated $N$, exact enumeration]

Exact enumeration by factorisation of squarefree
$m\in[N/2,N)$, $q=N-m$ prime tested by sieve;
$B_0$ dyadic. $N=10^6$: $D/W=0.2199$, $R/W=0.2489$,
$T_1/W=0.0291$, $P/W=0.2489$, $E/W=0.0291$
($E_r=0$). $N=10^7$: $D/W=0.2452$, $R/W=0.3413$,
$T_1/W=0.0961$, $P/W=0.3486$, $E/W=0.1034$,
$E_r/W=0.0073$; check $R-T_1=P-E$ exactly in integers
before rounding. Coefficient-only (no prime
condition) $R_c-T_{1,c}$ over $m\in[N/2,N)$:
$0.1520\,Y/\log Y$ at $Y=10^6$, $0.1593\,Y/\log Y$ at
$Y=10^7$, against $\rho(2)/2=0.1534$ (§4).

$\alpha$-bins, $N=10^7$, bin width $0.05$, contributions
to $D=R-T_1$ grouped by $b'$ (§2): 

| $\alpha$ bin | $D/W$ | $R/W$ | $T_1/W$ | unsigned$/W$ |
|---|---:|---:|---:|---:|
| $[0,.05)$ | $-0.0915$ | $0$ | $+0.0915$ | $0.0915$ |
| $[.05,.10)$ | $+0.0477$ | $0$ | $-0.0477$ | $0.0477$ |
| $[.10,.15)$ | $+0.0508$ | $0$ | $-0.0508$ | $0.0508$ |
| $[.15,.20)$ | $+0.0545$ | $0$ | $-0.0545$ | $0.0853$ |
| $[.20,.25)$ | $+0.0437$ | $0$ | $-0.0437$ | $0.1049$ |
| $[.25,.30)$ | $+0.0409$ | $0$ | $-0.0409$ | $0.1463$ |
| $[.30,.35)$ | $+0.0519$ | $+0.0480$ | $-0.0039$ | $0.2116$ |
| $[.35,.40)$ | $+0.0208$ | $+0.1415$ | $+0.1206$ | $0.2911$ |
| $[.40,.45)$ | $+0.0104$ | $+0.1053$ | $+0.0948$ | $0.4052$ |
| $[.45,.50)$ | $+0.0160$ | $+0.0465$ | $+0.0306$ | $0.2230$ |

Cutoff variation and $F_T(1)$ values are in §6 and
§3 respectively ($z=215$: $A_z^{\rm odd}(1)=3.9223$;
$F_T(1)=3.9223,2.9418,1.7977,1.3541,0.4687,0.3101,
0.9517,1.0995$ at $T=1,4,8,16,64,256,1024,2048$;
non-monotone in $T$, approaching $1$ only as
$\kappa=\log T/\log z$ grows). Constants:
$C_2=0.6601618$ (product over odd primes $<10^5$),
$\rho(2)=0.3068528$, $C_2\rho(2)=0.2025727$,
$a=2C_2e^{-\gamma}\rho(3/2)=0.440734$ [PROVED
arithmetic to stated digits]. Small-$b'$ values
$A_{b'}/W$ at $N=10^7$: $b'=1:0.0915$, $3:0.0477$,
$7:0.0286$, $11:0.0222$, $13:0.0201$, even $b':0$
(diagonal only) — the $b'=1$ term alone is
$-0.0915W$ in $D$, cancelled by $b'\ge3$ smooth terms
before any rough term enters at $\alpha>1/3$.

## 8. Dependency audit

| step | status |
|---|---|
| $D=P-E=-S_{\rm main}=R-T_1$, $d(m)$ form | PROVED §1 |
| $R/T_1$ = rough/smooth $b'$ split; no termwise pairing | PROVED §2 |
| $\alpha$-bin cancellation, cutoff variation, $F_T(1)$ table | PROVED at stated $N$ §7 |
| $F_T=A_z^{\rm odd}U_T$, $F_\infty\equiv1$, $\mathcal D_{B,z}$ polynomial, no literal pole | PROVED §3 |
| $\mu^2_{\rm odd}=\alpha_{\rm odd}*\beta$; rough $-G+S$ in tail | PROVED §3 |
| $\delta(u)=(4/\pi^2)\rho(u)$ smooth-squarefree density | HEURISTIC §4(i) |
| $G(\sigma)=(\pi^2/4)\sigma+o(\sigma)$ | HEURISTIC §4(ii), uniformity unexecuted |
| Mellin localisation $\mathcal C(\Phi)\sim\rho(2)Y\log^{-1}Y\int\Phi$ | HEURISTIC §4(iii) |
| $D\sim C_2\rho(2)W$ pointwise, $\mathfrak S(N)$ preserved | HEURISTIC §5 |
| Per-pair independent prime density | false at $\ell\le z$, PROVED obstruction §5 |
| $f_D(\alpha)$ closed form | OPEN §2 |
| $\sup_\tau$ cutoff stability $o(W)$ uniform in $N$ | OPEN §6 |
| Uniform $D\ge\eta W$ (BIL-MAIN), MIN, Goldbach | OPEN; BIL-MAIN EQUIVALENT-TO-MIN mod tail |

## Verdict restated

The cancellation-preserving representation is
$D=P-E=R-T_1=-\sum_{b'}\mu(b')A_{b'}$ with full
$M_s(B_0/r)$ and $M_m(B_0)$ retained, paired
scale-wise in $\alpha=\log b'/\log N$ (smooth $b'$
alone for $\alpha<1/3$, smooth/rough cancellation for
$\alpha\in[1/3,1/2]$), never $P$ versus $E$ and never
termwise in $m$. The generating identity
$F_T=A_z^{\rm odd}U_T$, $F_\infty\equiv1$, shows the
truncation $u\le T$ is the entire content and that
$0.2025725=C_2\rho(2)$ is a scaling-limit residue:
$\rho(2)=-3\rho'(3)$ from Mellin localisation at
$\alpha=0$ in the coefficient sum, $C_2$ and
$\prod_{\ell\mid N}(\ell-1)/(\ell-2)$ from the prime
singular series $\mathfrak S(N)$ kept whole, with
per-pair prime independence explicitly false at
$\ell\le z$. Canonical parameters are
$(\tau,\alpha,\kappa)$; $D(B)$ is heuristically
$\tau$-stable while $P,E,R,T_1$ move by $\Theta(W)$.
None of this supplies the parity-sensitive uniform
input BIL-MAIN needs. **MIN, BIL-MAIN, separation and
Goldbach remain unproved. Stop; no manufactured
constant.**
