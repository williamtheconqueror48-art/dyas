# DYAS Directive 08 — Workstream B: bivariate audit of the averaged theorem

Date: 14 December 2026. Sources: `directive06-missionC.md`,
`directive06.md`, `directive05-pos.md` §6, `directive07-us2.md`,
`fourth-moment.md`, `fourth-moment-exhausted.md`, `parity-duality.md`.
Labels: PROVED / PROVED lit. / CONDITIONAL (modulo a named lemma) /
HEURISTIC / OPEN / CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND.
Prior files' DERIVABLE is retained below only as CONDITIONAL on the
named unexecuted lemma; no DERIVABLE label is promoted to PROVED.

## Verdict: OPEN (conditional template only)

**Averaged DENS-1 for $S_{\rm main}$ is OPEN as stated.** It is
CONDITIONAL on MAJ-C$^*$ (§7: uniform character/$\beta$/gcd control
of the frozen coefficient $c_*$ to polylog modulus, in the exact
weighted-$L^2$ form the variance consumes) plus block transfer (§6);
the minor-arc half is PROVED lit. AVG-MAIN is separately CONDITIONAL
on US2$'$ + Siegel–Walfisz (`directive07-us2.md`), and US2$'$ alone
does **not** imply DENS-1: it is a principal-character, $\beta=0$,
exclusion-set statement, whereas DENS-1 needs all characters
$\chi\bmod q$, $q\le(\log X)^{B'}$, additive twist $\beta$, and
non-unit residue classes. PROP is CONDITIONAL on the strictly weaker
$O(1)$-relative-error form of MAJ-C$^*$ plus AVG-MAIN. No new
Hardy–Littlewood-strength problem is identified; the exact
obstruction is the unexecuted uniformity in MAJ-C$^*$, not prime
pairs and not parity. MIN, BIL-MAIN, separation, Goldbach unproved;
exceptional set may contain any specified $N$ even if DENS-1 held.

## 1. Three statements, kept apart

$N$ even in $[X,2X]$, $M\sim X/2$ values, $Y_N=S_{\rm main}(N)/W(N)$,
$c_0=C_2(1-\ln2)=0.2025725\ldots$, $g=-(1-\ln2)$,
$W(N)=N\log^{-2}N\prod_{{\rm odd}\,\ell\mid N}(\ell-1)/(\ell-2)$.

- **AVG-MAIN:** $\mathbb E_XY_N\to-c_0$. [CONDITIONAL on US2$'$ +
  Siegel–Walfisz, ineffective; error $O(\log\log X/\log X)$ in the
  template. Not proved.]
- **PROP:** $\exists\eta\in(0,c_0),\delta>0$:
  $\#\{Y_N\le-\eta\}\ge\delta M$. [OPEN; CONDITIONAL on AVG-MAIN +
  bounded variance $\mathbb E_X(Y_N-\mathbb E_XY_N)^2=O(1)$, i.e.
  MAJ-C$^*$ at $O(1)$ relative error. AVG-MAIN + unsigned bound
  $|Y_N|=O(\log^2X)$ [CONDITIONAL on Brun–Titchmarsh, PROVED lit.]
  gives only proportion $\gg(\log X)^{-2}$ at $\eta=c_0/2$
  [PROVED consequence, Mission C §2] — vanishing, not PROP.]
- **DENS-1:** $\#\{Y_N\le-\eta\}=(1-o(1))M$ for fixed
  $\eta\in(0,c_0)$. [OPEN; CONDITIONAL on VAR-MAIN
  $\mathbb E_X|Y_N+c_0|^2=o(1)$, i.e. MAJ-C$^*$ at $o(1)$ relative
  error + transfer. VAR-MAIN $\Rightarrow$ AVG-MAIN and DENS-1
  [PROVED, Cauchy/Chebyshev]; neither converse holds [PROVED by
  models, Mission C §1].]

Centring warning [PROVED arithmetic on HEURISTIC drift]: $Y_N$ drifts
by $d(N)/\log N$, $d(N)=O(1)$ varying with prime divisors, so
$\mathbb E_X(Y_N+c_0)^2$ is heuristically $\Theta(1/\log^2X)$;
$\ll(\log X)^{-A}$, $A>2$, about the constant $-c_0$ is heuristically
false. Refined exceptional bounds need centre $m(N)$ (major-arc main
term $/W(N)$), as phase centring is needed in `fourth-moment.md` §1.
Variance of the *unnormalised* $S_{\rm main}(N)/(X/\log^2X)$ about a
constant does not vanish: $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$ varies
by $O(1)$ [PROVED]. Residuals below are always about $-c_0W(N)$.

## 2. Frozen coefficient and exact objects

On a block $I_j$ of length $H=X/(\log X)^K$ centred at $Y_j\sim X$,
freeze $z_*=\lfloor Y_j^{1/3}\rfloor$, $B_*=c_B\sqrt{Y_j}$,
$c_B\in(1/2,1]$. For squarefree $m=st$ ($s$ $z_*$-smooth, $t$
$z_*$-rough), $c_*(m)=\mu(t)M_s(B_*/t)$,
$M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$; $c_*(m)=0$ if $m$ non-squarefree
or $t$ rough composite or $t>B_*$ [PROVED $t$-split, Directive 05 §1].
Equivalently, exactly,
$$
\sum_m c_*(m)\Psi(m/Y_j)
=\sum_{b'\le B_*}\mu(b')\!\!\sum_{\substack{d_1\ z_*\text{-smooth sqfree}\\
(d_1,b')=1}}\Psi(b'd_1/Y_j),
$$
$\Psi$ smooth, supported $[1/2,1]$, $\int\Psi=1/2$ exactly
(normalisation fixing $-c_0$ in §8), derivative scale
$\Psi^{(r)}\ll(\log X)^{K'r}$ if the transition width is
$Y_j/(\log X)^{K'}$ (§6). $A_{*,j}(N)=\sum_m c_*(m)\Psi(m/Y_j)
\mathbf 1_{N-m\ {\rm prime}}$. Exact $S_{\rm main}(N)$ differs by
$z,B_0$ freezing, $m\in[N/2,N-2]$ vs $\Psi(m/Y_j)$, and $q\le N/2$ vs
$q=N-m$ unrestricted: §6. The $q=2$ term ($m$ even) is one term
$O(\tau(N))$ [PROVED bound]; for odd prime $q$, $N$ even forces $m$
odd, so $(b'd_1,2)=1$ on all but that term. Diagonal $q\mid N$,
$q\le N/2$: $O(\omega(N))$ terms, $|c_{\rm main}|\le\tau$,
$o(W)$ uniformly [PROVED bound]; it is a gcd exception, not part of
the singular series.

## 3. Double Mellin inversion, prime complement included

Honest variable count first [PROVED audit]: the coefficient alone
needs two Mellin variables — $s$ for the scale $m=b'd_1\sim Y_j$,
$w$ for the sharp truncation $b'\le B_*$ — and the prime complement
either a third Perron variable or, in the averaged convolution, the
*same* $s$ on the diagonal $m+q=N$. Calling the whole thing
"double Mellin" is legitimate only in the diagonal form below;
suppressing the prime variable entirely is not.

Coefficient series. With $\widehat\Psi(s)=\int\Psi(t)t^{s-1}dt$ and
$\mathbf 1_{b'\le B_*}=\frac1{2\pi i}\int_{(c)}(B_*/b')^w\,dw/w$
($c>0$; value $1/2$ at $b'=B_*$),
$$
\sum_m c_*(m)\Psi(m/Y)=\frac1{(2\pi i)^2}\!\!\iint
\widehat\Psi(s)Y^s B_*^w w^{-1}\mathcal C(s,w)\,ds\,dw,
$$
$$
\mathcal C(s,w)=\prod_{\ell\le z_*}\bigl(1+\ell^{-s}-\ell^{-s-w}\bigr)
\prod_{\ell>z_*}\bigl(1-\ell^{-s-w}\bigr)
=\zeta(s+w)^{-1}\prod_{\ell\le z_*}
\frac{1+\ell^{-s}-\ell^{-s-w}}{1-\ell^{-s-w}},
$$
absolute convergence for $\Re(s+w)>1$ ($d_1$-sum is a finite product,
entire in $s$; $b'$-sum needs $\Re(s+w)>1$) [PROVED identity].
Local factor reading: $\ell\le z_*$ in neither $b'$ nor $d_1$: $1$;
in $d_1$: $+\ell^{-s}$; in $b'$: $-\ell^{-s-w}$; both impossible by
$(d_1,b')=1$. $\ell>z_*$: only $b'$, factor $1-\ell^{-s-w}$.
With exclusion $(b'd_1,2d)=1$ (AVG-MAIN principal lemma,
$C_d(\Phi)$ of Directive 07 §1) the $\ell\mid2d$ factor is $1$ and
$\mathcal C_d(s,w)=\zeta(s+w)^{-1}\prod_{\ell\mid2d}
(1-\ell^{-s-w})^{-1}\prod_{\ell\le z_*,\ell\nmid2d}
(1+\ell^{-s}-\ell^{-s-w})/(1-\ell^{-s-w})$ [PROVED identity].

Prime complement, diagonal form. Averaging $A_{*,j}(N)$ against a
smooth $N$-weight of scale $Y$ and detecting $q=N-m$ prime in a
residue class mod $d$ (from $1/W(N)=\frac{\log^2N}{N}\sum_{d\mid N}
\mu(d)/\phi(d)$, odd squarefree $d$ [PROVED]) by characters
$\chi\bmod d$ gives, schematically with all normalisations in §8,
$$
\iint \widehat\Phi(s)Y^sB_*^w w^{-1}\,
\mathcal C_\chi(s,w)\,\Bigl(-\frac{L'}L(s,\bar\chi)\Bigr)\,ds\,dw
\quad\text{(up to Gauss-sum and }1/\phi(d)\text{ factors),}
$$
where $\mathcal C_\chi(s,w)=\prod_{\ell\le z_*}
(1+\chi(\ell)\ell^{-s}-\chi(\ell)\ell^{-s-w})
\prod_{\ell>z_*}(1-\chi(\ell)\ell^{-s-w})
=L(s+w,\chi)^{-1}\prod_{\ell\le z_*}
\frac{1+\chi(\ell)\ell^{-s}-\chi(\ell)\ell^{-s-w}}
{1-\chi(\ell)\ell^{-s-w}}$ [PROVED identity; $\chi(\ell)=0$ for
$\ell\mid d$ makes those factors $1$]. Using $\Lambda(q)$ in place
of $\mathbf 1_{q\ {\rm prime}}$ is what makes $-L'/L$ appear;
transfer $\Lambda(q)/\log Y\to\mathbf 1_{q\ {\rm prime}}$ costs §6.

## 4. Poles and zeros crossed; why order of shifts is the theorem

| singularity | location | nature |
|---|---|---|
| truncation kernel | $w=0$ | simple pole, residue $\mathcal C(s,0)=\prod_{\ell>z_*}(1-\ell^{-s})$ |
| prime factor $-L'/L(s,\bar\chi)$ | $s=1$, $\chi$ principal | simple pole, residue $1$; no pole for $\chi$ nonprincipal |
| prime factor | $s=\rho_\chi$, $L(\rho_\chi,\chi)=0$ | poles of $-L'/L$; Siegel zero $\beta$ near $1$ is the dangerous one |
| coefficient factor $L(s+w,\chi)^{-1}$ | $s+w=\rho_\chi$ | poles of the inverse; $\zeta$-zeros for $\chi$ principal |
| coefficient factor | $s+w=1$, $\chi$ principal | **zero**, not pole: $\zeta(s+w)^{-1}\sim s+w-1$ |
| apparent factors $(1-\ell^{-s-w})^{-1}$ | $\ell^{-s-w}=1$ | removable: cancels against $\zeta(s+w)^{-1}$ Euler factor; must not be counted [PROVED] |
| $\widehat\Psi(s)$ | none if $\Psi$ smooth vanishing at endpoints | entire, rapid decay at rate set by derivative scale (§6); sharp $\Psi=\mathbf1_{[1/2,1]}$: $\widehat\Psi(s)=(1-2^{-s})/s$, removable at $0$, decay only $O(1/|t|)$ |

Three audit consequences.

(i) **No isolated principal pole.** At $(s,w)=(1,0)$ the prime pole
$1/(s-1)$, the truncation pole $1/w$, and the coefficient zero
$(s+w-1)$ meet, multiplied by the Mertens factor
$\prod_{\ell\le z_*}(1-1/\ell)^{-1}\sim e^\gamma\log z_*=e^\gamma L/3$,
$L=\log Y$. In the scaling $s=1+\alpha/L$, $w=\beta/L$:
$\mathcal C\sim \frac{e^\gamma}{3}(\alpha+\beta)e^{\beta/3}$,
$Y^sB_*^w=Y e^{\alpha+\beta/2}$, $ds\,dw/w=L^{-1}d\alpha\,d\beta/\beta$,
giving the $Y/L$ scale of $C_d(\Phi)$ [HEURISTIC scaling derivation;
the coefficient $-(1-\ln2)$ itself is $\rho'(3)$,
Directive 07 §6, PROVED]. The main term is a joint scaling-limit
residue, not a residue at a point. Shifting $w$ across $0$ first and
keeping only $\mathcal C(s,0)$ discards a remainder that must cancel
the $O(Y)$-looking $t=O(1)$ part of the $s$-integral down to $Y/L$;
quoting the $w=0$ residue as the main term is false [PROVED by the
scaling count].

(ii) **Contours may not cross zeros.** Shifting $s$ or $s+w$ left of
the zero-free region $\Re\ge1-c/\log(q(|t|+2))$ crosses poles at
$s=\rho_\chi$ and $s+w=\rho_\chi$ whose residues involve
$1/L'(\rho_\chi)$, uncontrolled unconditionally. The template stays
in the zero-free region and buys $e^{-c\sqrt L}$-type errors from
smoothing decay, exactly as in Perron for $\sum_{b'\le B_*}\mu(b')$.
Any bivariate argument shifting to $\Re s=1/2$ is CONDITIONAL on
zero-density/GRH-strength input it has not named [audit].

(iii) **Trivial finite-product bounds blow up left of $s=1$.**
$\prod_{\ell\le z_*}|1+\ell^{-s}-\ell^{-s-w}|\le
\exp(2\sum_{\ell\le z_*}\ell^{-\sigma})$; at $\sigma=1-\delta$,
$\sum_{\ell\le z_*}\ell^{-1+\delta}\asymp z_*^\delta/(\delta\log z_*)$,
useless for $\delta\gg1/L$. Sharp bounds need oscillation
(Mertens-with-twist / Dickman saddle), which is precisely US2$'$
content for $\chi$ principal, $\beta=0$, and MAJ-C$^*$ content in
general. The bivariate rewriting does not circumvent US2$'$; it
relocates it into uniform bounds for $\mathcal C_\chi(s,w)$ near
$(1,0)$ [audit conclusion].

Uniform imaginary bounds the template actually consumes, all
CONDITIONAL on execution in the stated uniformity:
$1/\zeta(\sigma+it)\ll\log(|t|+2)$,
$L(\sigma+it,\chi)^{-1}\ll\log(q(|t|+2))$,
$-L'/L(\sigma+it,\chi)\ll\log(q(|t|+2))$ in the zero-free region
[PROVED lit., standard]; sharp ratio bound
$\prod_{\ell\le z_*}(1+\chi(\ell)\ell^{-s}-\chi(\ell)\ell^{-s-w})/
(1-\chi(\ell)\ell^{-s-w})=O(1)$ for $\chi$ nonprincipal or
$\Im s=\theta$ with $|\theta|\log z_*\gg1$, interpolating to
$\asymp\log z_*$ at $\chi$ principal, $\theta=0$ via
$\prod_{\ell\le z_*}(1-\ell^{-1-i\theta})^{-1}\asymp
e^\gamma\log z_*/(1+i\theta\log z_*)$-type transition [HEURISTIC
form; uniform proof = Mertens theorem for $L(s,\chi)$ uniformly in
$q\le(\log X)^{B'}$, $|\theta|\le(\log X)^{B'}$, $w$ on contour —
not executed in prior files]. Trivial absolute bound gives only
$O(\log^2z_*)$ for the ratio, losing $\log^2X$ against the needed
$X/\log X$ scale: insufficient [PROVED arithmetic].

## 5. Principal residue: rough-prime local factors

Two different "principal" objects must not be conflated [audit].

- **AVG-MAIN principal $d$:** $\sum_{d\ {\rm odd}}\mu(d)/\phi(d)^2
  =\prod_{\ell>2}(1-(\ell-1)^{-2})=C_2$ [PROVED], times
  $C_d(\Phi)\sim-(1-\ln2)(Y/L)\int\Phi$ [CONDITIONAL on US2$'$],
  times prime density $H/\log Y$ on the block, gives $-c_0$.
  Coprimality factors cancel exactly, $c_EA_1=1$ [PROVED,
  Directive 07 §5]; omitting $(b'd_1,2d)=1$ doubles the coefficient.
- **Circle-method $q=1$ arc:** contributes only
  $gX/(2\log^2X)$, i.e. ratio $g/(2\prod_{\ell\mid N}(\ell-1)/(\ell-2))$
  to $W(N)$, not $-c_0$. The full $-c_0W(N)$ needs the singular
  series $\sum_q\mu(q)^2\phi(q)^{-2}c_q(N)
  =2C_2\prod_{{\rm odd}\,\ell\mid N}(\ell-1)/(\ell-2)$ (even $N$;
  $0$ for odd $N$) [PROVED arithmetic] times profile
  $\int\Psi=g$-weighted $1/2$: $2C_2\cdot\frac g2\cdot
  X\prod(\ell-1)/(\ell-2)/\log^2X=-c_0W(N)(1+O(H/X))$ on the block.

Rough-prime mechanism: at $\ell\le z_*$ the coefficient local factor
$1+\ell^{-s}-\ell^{-s-w}$ equals $1$ at $(s,w)=(1,0)$ — exact
truncation cancellation, $\ell\mid m$ carries $o(1)$ of the mean —
while the prime factor at $\ell\mid N$ contributes
$(\ell-1)/(\ell-2)$. The sign is $g=-(1-\ln2)<0$, i.e.
$\rho(2)=1-\ln2$, $\rho'(3)=-(1-\ln2)/3$ [PROVED]; $\ln2<1$ is the
entire source of the negative sign, cf. `parity-duality.md` §4.
A proof assuming a negative major-arc main term without computing
$g$ and the $\ell\mid m$ cancellation is CIRCULAR (Mission C §6).

Nonprincipal and gcd exceptions, complete list for the template:
$\chi$ nonprincipal (no prime pole; Siegel zero only for real
$\chi$, ineffective Siegel–Walfisz threshold inherited);
$q$ non-squarefree ($\mu(q)=0$: main term vanishes, error does not);
$(m,q)>1$ classes (§7); $(q_{\rm prime},d)>1$ diagonal $q\mid d$
($O(\omega(d))$ primes, negligible averaged, must be removed before
character detection); $q_{\rm prime}=2$; $\ell\mid2d$ exclusion in
$\mathcal C_d$; $\ell\mid b'$ vs $\ell\mid d_1$ exclusivity;
$b'=B_*$ boundary value $1/2$ in Perron (one $b'$, negligible);
$N$ odd (singular series $0$, $A_{*,j}(N)$ fluctuation only,
controlled by restricting the Parseval sum to even $N$ in block).

## 6. Smoothing, weights, short-block boundaries

Each smoothing is a transfer error that must be paid in $L^2$ over
the block, using $\sup_N|Y_N|=O(\log^2X)$ [CONDITIONAL on
Brun–Titchmarsh] via $\mathbb E|{\rm diff}|^2\le\sup|{\rm diff}|\,
\mathbb E|{\rm diff}|$ [PROVED inequality]. Target: total transfer
$\mathbb E|{\rm diff}|^2=o(1)$ for DENS-1, $O(1)$ for PROP.

| smoothing / freezing | mean-abs ratio error (template) | audit |
|---|---|---|
| $B_0$ jump inside $[X,2X]$ (at most one; $B_0=2^J\le\sqrt N$) | bad block proportion $(\log X)^{-K}$, cost $(\log X)^{4-K}$ in $\mathbb E|{\rm diff}|^2$ | choose $K>4$ [PROVED arithmetic given sup bound] |
| $z$ frozen on block ($z$ jumps $\asymp X^{1/3}$ times globally; within block $\Delta z/z\asymp(\log X)^{-K}$) | $(\log X)^{2-K}$ via divisor-sum swapping + Brun–Titchmarsh prime count in length-$H$ intervals | CONDITIONAL sketch, Mission C §5; not executed |
| $m\in[N/2,N-2]$ vs $\Psi(m/Y_j)$, transition width $Y_j/(\log X)^{K'}$ | $(\log X)^{2-K'}$-type strip cost; $\Psi$ derivative scale $(\log X)^{K'}$ weakens Mellin/Fourier decay to $|\theta|\gg(\log X)^{K'}$ | tradeoff must be booked: $K'$ large helps transfer, hurts §4 imaginary bounds |
| sharp $b'\le B_*$ vs smooth $V(b'/B_*)$, transition $\delta B_*$ | ungrouped unsigned strip bound ratio $O(\delta\log^2X)$ via $\sum_{b'\in{\rm strip}}\tau(b')/b'\ll\delta\log X$ + Brun–Titchmarsh | $\delta=(\log X)^{-K}$, $K>2$ [template]; grouped unsigned $O(W\log\log N)$ would give $\delta\log\log X$ but is OPEN (Directive 05 §4 gaps) — must not be quoted |
| $\Lambda(q)/\log Y$ vs $\mathbf1_{q\ {\rm prime}}$ | prime powers $O(X^{1/2}\log X)$ total [PROVED bound]; $\log q/\log Y=1+O(\log\log X/\log X)$ for $q>Y/(\log X)^K$; small-$q$ strip $q\le H$ cost $(\log X)^{2-K}$ averaged | CONDITIONAL assembly |
| smooth $N$-weight vs sharp $[X,2X]$ | weight $\ge c>0$ on $[X,2X]$, supported $[X/2,5X/2]$: smoothed variance controls sharp subinterval up to constant; centre $-c_0W(N)$ varies, ratio form essential | [PROVED reduction]; weight vanishing at endpoints would leave boundary exceptions uncontrolled |

Short blocks are not free in Parseval either: bounding block-$j$
residual energy by total energy of $A_{*,j}$ loses $X/H=(\log X)^K$,
recovered only by taking minor-arc saving $B$ large depending on
$K$ (§8), which enlarges the major-arc cutoff $Q_0=(\log X)^{B'}$
that MAJ-C$^*$ must cover. $K,B,B'$ dependencies must be chosen in
that order and stated; prior sketches suppress this loop [audit].

## 7. MAJ-C: exact local factors and the exact needed form

For $q\le Q_0=(\log X)^{B'}$, $(a,q)=1$,
$|\beta|\le Q_0/(qX)$, $C_*(\alpha)=\sum_m c_*(m)\Psi(m/Y)e(\alpha m)$,
$I_C(\beta)=\frac{g}{\log Y}\int\Psi(t/Y)e(\beta t)dt$:
$$
C_*\!\left(\tfrac aq+\beta\right)
=\frac{\mu(q)}{\phi(q)}I_C(\beta)+E_C(a,q,\beta)
\qquad\text{[MAJ-C; OPEN].}
$$
Exact local factors [PROVED arithmetic from the class means]:
mean of $c_*$ over $m\equiv r\bmod\ell$ ($\ell\le Q_0\ll z_*$),
within-class density: $o(g/\log Y)$ if $r\equiv0$ (truncation
cancellation $1+\ell^{-s}-\ell^{-s-w}=1$ at $(1,0)$; correction
$O(\log\ell/\log Y)$ relative, VERIFIED-TO-BOUND at $10^7$,
Mission C §5), and $\frac{\ell}{\ell-1}\cdot\frac{g}{\log Y}$ if
$r\not\equiv0$. Hence class sums $S_r=\sum_{m\equiv r(q)}c_*\Psi
\approx I_C(0)/\phi(q)$ if $(r,q)=1$, $\approx0$ if $(r,q)>1$, for
$q$ squarefree and prime powers alike [HEURISTIC main term;
execution OPEN]; Fourier coefficient at $a/\ell$:
$\frac1\ell\cdot\frac{\ell}{\ell-1}\frac{g}{\log Y}
\sum_{r\ne0}e(ar/\ell)=-\frac1{\ell-1}\frac{g}{\log Y}
=\frac{\mu(\ell)}{\phi(\ell)}\frac{g}{\log Y}$; CRT gives
$\mu(q)/\phi(q)$ for squarefree $q$; $q=\ell^k$, $k\ge2$:
$\sum_{(r,q)=1}e(ar/q)=\mu(q)=0$, main term $0=\mu(q)/\phi(q)$,
but deviation of unit classes among themselves mod $\ell^k$ and of
$\ell\mid r$, $\ell^k\nmid r$ classes is pure error and is **not**
controlled by the mod-$\ell$ mean [audit gap in prior statement].

Character form: for $(m,q)=1$,
$e(am/q)=\phi(q)^{-1}\sum_\chi\bar\chi(a)\tau(\chi)\chi(m)$;
principal $\chi_0$ has $\tau(\chi_0)=\mu(q)$ and
$S_{\chi_0}(\beta)=\sum_{(m,q)=1}c_*\Psi e(\beta m)\approx I_C(\beta)$,
giving $\mu(q)I_C(\beta)/\phi(q)$ [PROVED identity + HEURISTIC main].
Nonprincipal $S_\chi(\beta)=\sum_m c_*(m)\chi(m)\Psi(m/Y)e(\beta m)$
must cancel: equal unit-class means give
$\sum_{(r,q)=1}\chi(r)=0$ at main-term level [PROVED arithmetic].

**MAJ-C$^*$ (exact form consumed by §8).** There exists
$\varepsilon_X=o(1)$ (DENS-1) resp. $O(1)$ (PROP) such that
uniformly for $q\le Q_0$,
$$
\sum_{a\bmod q}\int_{|\beta|\le Q_0/(qX)}
|E_C(a,q,\beta)|^2\,|I_P(\beta)|^2\,d\beta
\;\le\;\varepsilon_X^2\,\frac{X^3}{\phi(q)^3\log^4X},
\qquad
I_P(\beta)=\frac1{\log Y}\int_0^Y e(\beta t)dt,
$$
[OPEN]. Sufficient character condition [PROVED reduction via
Parseval over $a$, $|\tau(\chi)|\le\sqrt q$]: 
$\sum_\chi|S_\chi(\beta)|^2$ averaged against $|I_P(\beta)|^2$ with
$\varepsilon_X$ independent of $q,\chi$; in particular uniform
$S_\chi(\beta)=o(X/\log X)$ for $\chi$ nonprincipal, $\beta$ in the
effective range $|\beta|\lesssim1/X$ with Mellin decay beyond,
plus non-unit class sums $\sum_{(r,q)>1}|S_r(\beta)|^2$ at the same
scale, suffices because large-$q$ arcs are suppressed by
$\phi(q)^{-2}$ in total energy — per-$q$ relative error
$\varepsilon_X\sqrt{\phi(q)}$ is tolerable [PROVED arithmetic;
prior phrasing "error small in $L^2$ over $a$ at relative scale
$o(1)$" is stronger than needed for large $q$ and, without the
$|I_P(\beta)|^2$ weight and $\beta$-decay, not the consumed form].
$\beta$-twist is Mellin shift $\theta=2\pi\beta Y$ up to
$(\log X)^{B'}$: MAJ-C$^*$ is uniform in $\theta$ in that range,
with $I_C(\beta)$ decay, not pointwise relative error where
$I_C(\beta)$ vanishes. US2$'$ implies none of: $\chi$ nonprincipal,
$\theta\ne0$, $(r,q)>1$ classes, $q=\ell^k$ unit-class deviation.
That gap is the exact obstruction to DENS-1.

Parity audit [PROVED logic + HEURISTIC twist value]: minor arcs are
sign-blind; sign enters only through $g<0$ and $\mu(q)/\phi(q)$ on
major arcs. Coherent twist $c_*(1+\lambda)$ changes unit-class means
and $g$ (twist $\mathscr L'/W=+0.9152$, `parity-duality.md` §5), so a
proof computing MAJ-C local factors visibly breaks on the twist, as
required; AVG/PROP/DENS-1 are not twist-blocked as statements,
UNIF is. VAR-MAIN residual about $-c_0$ in the twist would be
$(0.9152+c_0)^2\approx1.25\ne o(1)$ [PROVED arithmetic].

## 8. Parseval variance identity: powers of $X$, major/minor separately

$P_*(\alpha)=\sum_{q\le Y,\ q\ {\rm prime}}e(\alpha q)$,
$C_*(\alpha)$ as in §7, $\mathcal M_{*,j}$ defined by the major-arc
integral of main terms $\frac{\mu(q)}{\phi(q)}I_C(\beta)\cdot
\frac{\mu(q)}{\phi(q)}I_P(\beta)$ over
$|\beta|\le Q_0/(qX)$, $q\le Q_0$ (arcs disjoint, $Q_0^2\ll X$
[PROVED]). Exact identity [PROVED, Parseval + disjoint supports]:
$$
\sum_{N\in\mathbb Z}|A_{*,j}(N)-\mathcal M_{*,j}(N)|^2
=\int_{\rm minor}|C_*P_*|^2d\alpha
+\sum_{q\le Q_0}\sum_{(a,q)=1}\int_{|\beta|\le Q_0/(qX)}
\bigl|C_*P_*-\tfrac{\mu(q)^2}{\phi(q)^2}I_CI_P\bigr|^2d\beta .
$$
Normalisations: $A_{*,j}(N),\mathcal M_{*,j}(N)\asymp X/\log^2X$ on
block; $\sum_{{\rm even}\,N\in I_j}|\mathcal M_{*,j}(N)+c_0W(N)|^2
=O(HX^2/\log^6X)$ from drift $O(W/\log X)$ + singular tail
$q>Q_0$ (divisor expansion, $\sum_{q>Q_0}\phi(q)^{-3}$-type
[CONDITIONAL scaling, Mission C §5]); VAR-MAIN target
$\sum_{{\rm even}\,N\in[X,2X]}|{\rm resid}|^2=o(X^3/\log^4X)$,
since $\mathbb E_X|Y_N+c_0|^2\asymp(\log^4X/X^3)
\sum|{\rm resid}|^2$ [PROVED arithmetic]. Frozen-model identity
$\sum_NA_*(N)^2=\sum_hR_2^*(h)C_c^*(h)$ [PROVED identity, Mission C
§4]: diagonal $h=0$ contributes $\ll X^2\log^2X$ [PROVED crude],
odd $h$ negligible [CONDITIONAL crude Parseval], even $h\ne0$
carries $\Theta(X^3/\log^4X)$; termwise $R_2^*(h)$ is
Hardy–Littlewood [OPEN], assuming it is CIRCULAR strategy;
averaged form is exactly VAR-MAIN, proved only via major/minor
below, not assumed.

**Minor arcs [PROVED lit. + PROVED arithmetic].**
$\int_{\rm minor}|C_*P_*|^2\le\sup_{\rm minor}|P_*|^2
\sum_m|c_*\Psi|^2$; Vinogradov–Vaughan
$\sup_{\rm minor}|P_*|\ll X/(\log X)^B$ for $Q_0=(\log X)^{B'}$,
$B'$ large depending on $B$; $\sum_mc_*^2\ll X\log^3X$ via
$|c_*|\le\tau$ [PROVED standard]. Per block total
$\ll X^3/(\log X)^{2B-3}$; summed over $(\log X)^K$ blocks and
normalised by $\log^4X/X^3$: $\ll(\log X)^{K+7-2B}$. Choose
$B>(K+7)/2$. Sign-blind fluctuation control only: it bounds
deviation from $\mathcal M_{*,j}$, whatever sign major arcs give.

**Major arcs [CONDITIONAL on MAJ-C$^*$].**
$P_*(a/q+\beta)=\frac{\mu(q)}{\phi(q)}I_P(\beta)+E_P$,
$E_P\ll X e^{-c\sqrt{\log X}}$ uniformly $q\le Q_0$
[Siegel–Walfisz, PROVED lit., ineffective]. Cross terms:
main$_C\cdot E_P$: $\int_{\rm major}|{\rm main}_C|^2
\asymp X\log\log X/\log^2X$ times $\sup|E_P|^2$ gives
$o(X^3/\log^4X)$ [PROVED arithmetic given SW];
$E_C\cdot$main$_P$: exactly MAJ-C$^*$ summed over $q$,
$\varepsilon_X^2X^3\log^{-4}X\sum_q\phi(q)^{-3}
=o(X^3/\log^4X)$ iff $\varepsilon_X=o(1)$;
$E_CE_P$: negligible given either bound [PROVED arithmetic].
$O(1)$ $\varepsilon_X$ gives bounded variance (PROP template),
not DENS-1. Major arcs alone give $\mathcal M_{*,j}\approx-c_0W$
with no fluctuation control; minor arcs alone give fluctuation
control around an unevaluated $\mathcal M_{*,j}$. Neither alone
yields any sign density [PROVED logic].

**Exceptional set, only after both.** If minor $+$ major $+$
transfer (§6) give $\mathbb E_X|Y_N+c_0|^2=\varepsilon_X^2=o(1)$,
then $\#\{{\rm even}\,N\in[X,2X]:Y_N>-\eta\}
\le M\varepsilon_X^2/(c_0-\eta)^2=o(X)$ [PROVED, Chebyshev].
This is DENS-1 and nothing more: exceptional set may contain any
specified $N$, may have size e.g. $X/\log X$, and second moment
cannot exclude all exceptions even at heuristic truth (residual
variance $\asymp\log^2X\log\log X/X$ leaves $\gg\log^2X$ allowed
exceptions; uniform needs one-sided fourth moment $o(1/X)$,
OPEN at quasi-RH scaling, `fourth-moment.md` §§3,5–6;
`fourth-moment-exhausted.md` verdict). VAR-MAIN is $\mu_2$-type
log-saving technology; it does not touch UNIF/BIL-MAIN.

## 9. Classification and stop point

| statement | status |
|---|---|
| AVG-MAIN | OPEN; CONDITIONAL on US2$'$ + Siegel–Walfisz (ineffective) |
| proportion $\gg(\log X)^{-2}$ below $-c_0/2$ | CONDITIONAL on AVG-MAIN; PROVED consequence thereof |
| PROP | OPEN; CONDITIONAL on AVG-MAIN + MAJ-C$^*$ at $O(1)$ |
| VAR-MAIN / DENS-1 | OPEN; CONDITIONAL on MAJ-C$^*$ at $o(1)$ + transfer; minor arcs PROVED lit. |
| MAJ-C local factor $\mu(q)/\phi(q)$, $g=-(1-\ln2)$ | HEURISTIC main term, VERIFIED-TO-BOUND at $10^7$; execution OPEN |
| US2$'$ $\Rightarrow$ DENS-1 | FALSE as implication of stated forms (no $\chi,\beta$,gcd uniformity) |
| termwise prime pairs $R_2(h)$ | OPEN; assuming = CIRCULAR strategy; not needed |
| UNIF (BIL-MAIN) | OPEN, EQUIVALENT-TO-MIN mod BIL-TAIL, Type-I twist-blocked |

**Exact obstruction:** MAJ-C$^*$ uniformity — $S_\chi(\beta)=o(X/\log X)$
uniformly in nonprincipal $\chi\bmod q$, $q\le(\log X)^{B'}$,
$\theta=2\pi\beta Y$ to polylog range with Mellin decay, plus
non-unit and prime-power class deviations, equivalently uniform
bounds/asymptotics for $\mathcal C_\chi(s,w)$ near $(s,w)=(1,0)$ in
the zero-free region with sharp Mertens-with-twist ratio bounds.
Bivariate Mellin reformulates this obstruction exactly (§§3–4); it
does not remove it. Stop: no density-one claim asserted, no
manufactured constant, MIN/BIL-MAIN/separation/Goldbach unproved.
