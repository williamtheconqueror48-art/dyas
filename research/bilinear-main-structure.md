# DYAS Directive 04 — BIL-MAIN structure attack

Inputs: `mobius-bilinear.md`, `bilinear-closure.md`,
`parity-duality.md`, `parity-duality-dualisation.md`,
`parity-duality-transformations.md`, `parity-duality-audit.md`.
**Goldbach is NOT proved. MIN is NOT proved. BIL-MAIN is NOT
proved.** Labels: PROVED / DERIVABLE / HEURISTIC / OPEN /
CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND.

Notation, exact: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$B_0=2^J\le\sqrt N<2^{J+1}$,
$W(N)=N\log^{-2}N\prod_{\rm odd\ \ell\mid N}(\ell-1)/(\ell-2)$,
$\alpha(d_1)=1$ iff $d_1$ is $z$-smooth squarefree, and

$$
S_{\rm main}(N)=\sum_{b'\le B_0}\mu(b')A_{b'},\qquad
A_{b'}=\#\{d_1:\alpha(d_1)=1,(d_1,b')=1,\ 
N/2\le b'd_1\le N-2,\ N-b'd_1\ {\rm prime}\}.
$$

Target BIL-MAIN: $S_{\rm main}\le-\eta W$ uniformly for large
even $N$, some fixed $\eta>0$ [OPEN]. Heuristically
$S_{\rm main}/W\to C_2(\ln2-1)=-0.2025725$, since the tail
$b'>B_0$ has vanishing signed density [HEURISTIC, prior DYAS].
Modulo BIL-TAIL this is EQUIVALENT-TO-MIN at
$\eta$ just above the tail allowance [PROVED implication,
prior DYAS]. No candidate below manufactures a proof.

## Verdict

1. **Exact obstruction unchanged, now in sharper coordinates.**
   Grouping by $m=b'd_1=N-q$ gives a proved $t$-split
   (§1): $S_{\rm main}$ is a prime-complement correlation
   $\sum_{q\le N/2}c_{\rm main}(N-q)$ where $c_{\rm main}(m)$
   is supported on squarefree $m$ with at most one prime
   factor $>z$, that factor $\le B_0$, and coefficient a
   truncated divisor-Möbius sum $M_s(B_0/t)$. The dominant
   negative part is a nonnegative count $P(N)$ minus a
   smaller positive error $E(N)$ (§2) [PROVED decomposition;
   sizes HEURISTIC/VERIFIED-TO-BOUND]. This positivity form
   is the best uniform intermediate found, but proving
   $P\ge p_0W$, $E\le e_0W$ with $p_0>e_0$ is a Chen/Harman
   sieve lower bound plus a sieve upper bound at constant
   ratio $\approx3$; linear sieve at BV level has lower
   constant $0$ for the prime detection, so the gap is
   exactly the parity gap, not a constant-factor slack
   that known sieve constants close.
2. **No algebraic reciprocity analogue.** Friedlander–Iwaniec
   (B) is provable for $a^2+b^4$ because the sequence is a
   norm form over $\mathbf Z[i]$: bilinear sums become
   Jacobi-symbol sums over Gaussian integers, quadratic
   reciprocity swaps the variables, and a large sieve for
   quadratic characters bounds them. Here the prime
   constraint is the linear equation $q+b'd_1=N$; there is
   no norm form, no Jacobi symbol, and the only quadratic
   structure, the $a^2$ in $\lambda(m)=\sum_{a^2b=m}\mu(b)$,
   is artefactual in the main range: $a>1$ mass cancels
   across main/tail and its Gauss-sum character
   $(m/q)$ appears only after summing $a$ over a complete
   residue system that the exact sum does not contain (§3).
3. **Strongest partial provable direction is averaged, not
   uniform.** An averaged BIL-MAIN over even $N\in[X,2X]$
   (§6) is DERIVABLE by standard large-sieve +
   Siegel–Walfisz + pair-counting machinery, with the main
   term a Dirichlet-series computation; it is strictly
   weaker than MIN, with measurable gap: exceptional set
   $o(X)$ at best (variance form), possibly containing any
   specified $N$. Every uniform route audited either is
   Type-I/twist-blind, loses the sign at Cauchy/large-sieve
   $L^2$ with quantified overshoot $\asymp\log N$ in the
   correlation form, or assumes FI(B)/dispersion for this
   sequence, which is EQUIVALENT-TO-MIN strength [OPEN].

## 1. Exact reparameterisation: the $t$-split [PROVED]

Write $m=N-q$, $q$ prime $\le N/2$, so $N/2\le m\le N-2$.
In $S_{\rm main}$, $m=b'd_1$ with $b'$ squarefree
($\mu(b')\ne0$), $d_1$ $z$-smooth squarefree,
$(b',d_1)=1$; hence $m$ is squarefree. Factor
$m=st$ with $s$ the $z$-smooth part, $t$ the $z$-rough part.
Write $b'=ut$ where $u$ is the smooth part of $b'$; then
$d_1=s/u$, $u\mid s$, $\mu(b')=\mu(u)\mu(t)$, and
$b'\le B_0\iff u\le B_0/t$. Therefore, exactly,

$$
\boxed{\ S_{\rm main}(N)=\sum_{q\le N/2\ {\rm prime}}
c_{\rm main}(N-q),\qquad
c_{\rm main}(m)=\mu(t)\,M_s(B_0/t)\ }
$$

for $m=st$ squarefree, $c_{\rm main}(m)=0$ otherwise, where
$M_s(T)=\sum_{u\mid s,\,u\le T}\mu(u)$ is the truncated
divisor-Möbius sum. Consequences [PROVED]:

- $t=1$, or $t=r$ prime with $z<r\le B_0$: if $t$ is rough
  composite then $t>z^2\approx N^{2/3}>B_0$ and the sum is
  empty; if $t=r>B_0$ it is empty. Rough $m$ ($s=1$,
  $t=m>B_0$) contributes $0$ to $S_{\rm main}$: the
  Goldbach/semiprime mass $-G+S$ sits entirely in the tail,
  cancelled there by non-rough factorisations. $S_{\rm main}$
  is not a sub-sum over $m$; it is a partial factorisation
  sum over non-rough $m$ only.
- $s/T=m/B_0\in[\sqrt N/2\cdot(1+o1),\,2\sqrt N]$ in both
  cases; for $t=r$, $T=B_0/r<N^{1/6}$; for $t=1$,
  $T=B_0\approx\sqrt m$.
- $M_s(T)$ depends only on $s_T=\prod_{p\mid s,p\le T}p$:
  $M_s(T)=1$ if $s_T=1$; $=0$ if $s_T$ is prime; arbitrary
  small integer if $s_T$ is composite (e.g. $s$ divisible
  by $3,5$, $T=5$: $M=-1$). No pointwise sign theorem:
  $M_s(T)$ takes values $-3,\dots,6$ already at $N=10^7$
  in the $t=1$ part [VERIFIED-TO-BOUND, §2].

Numeric check [VERIFIED-TO-BOUND, exact enumeration;
$B_0$ dyadic as above]:

| $N$ | $S_{\rm main}/W$ | tail$/W$ | $\mathscr L/W$ | $t=r$ part$/W$ | $t=1$ part$/W$ | $\mu^+$ unsigned$/W$ | $\mu^-$ unsigned$/W$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| $10^6$ | $-0.2199$ | $-0.0636$ | $-0.2834$ | $-0.2489$ | $+0.0291$ | $0.3566$ | $0.5765$ |
| $10^7$ | $-0.2452$ | $-0.0206$ | $-0.2658$ | $-0.3413$ | $+0.0961$ | $0.7060$ | $0.9512$ |

$M_s(B_0/r)$ distribution in the $t=r$ part at $N=10^7$:
$M=1$: 17,891 terms; $M=0$: 5,294; $M=-1$: 376
[VERIFIED-TO-BOUND]. Cumulative $b'$-range at $N=10^7$:
$b'\le N^{1/3}$ gives $-0.1740W$ of the $-0.2452W$;
$b'\in(N^{1/3},B_0]$ gives $-0.0712W$; unsigned mass in
$b'\le N^{1/3}$ is $0.6564W$ [VERIFIED-TO-BOUND]. The
majority of signed mass is at $\alpha=\log b'/\log N<1/3$,
outside any balanced Type-II window; unsigned main mass
grows with $N$ ($0.93W$ at $10^6$, $1.66W$ at $10^7$,
$\approx2.8W$ at $10^8$ from the prior dyadic table),
consistent with $\asymp W\sqrt{\log N}$ heuristic growth
from the $\alpha\to1/2$ blocks where $\alpha(d_1)$ density
is $\asymp(\log N)^{-1/2}$. Cancellation factor required
therefore grows, slowly, with $N$; it is not a fixed
constant-factor problem.

## 2. Positivity decomposition $S_{\rm main}=-P+E$ [PROVED form]

Define, from §1,

$$
P(N)=\#\{q\ {\rm prime}\le N/2:\ m=N-q=rs,\ z<r\le B_0\ {\rm prime},\
s\ z\text{-smooth sqfree},\ P^-(s)>B_0/r\},
$$

i.e. $r=P^+(m)$ is the largest prime factor, in
$(z,B_0]$, and $s$ has no prime factor $\le B_0/r$
(so $M_s(B_0/r)=1$). Define $E(N)=S_{\rm main}(N)+P(N)$,
the $t=1$ part plus the $t=r$, $s_T$ composite part.
Then $S_{\rm main}=-P+E$ exactly [PROVED], $P\ge0$, and

$$
\text{BIL-MAIN}\ \Longleftarrow\
P(N)\ge p_0W(N),\quad E(N)\le e_0W(N),\quad p_0>e_0,
\tag{POS}
$$

uniformly in even $N$. Finite values: $P/W=0.349$,
$E/W=0.103$ at $N=10^7$; ratio $\approx3.4$
[VERIFIED-TO-BOUND]; heuristic limits $p_\infty,e_\infty$
with $p_\infty-e_\infty=0.2025725$ [HEURISTIC; separate
constants not derived here — deriving them from the
local-factor model is a stated dependency, §7].

Adversarial assessment of (POS): it does not reduce
strength by itself. $P$ is a prime-complement count with
$m$ in a restricted factorisation class — a Chen-type
lower bound at fixed $N$. Sifting $q=N-m$ over the
sequence $m\in\mathcal F_P$ with level of distribution
$D=N^\theta$ gives linear-sieve lower constant
$f(2\theta)$ for prime detection ($z_{\rm sieve}=\sqrt N$),
which is $0$ at BV level $\theta=1/2$ and remains $0$
until $\theta>1$ in the linear sieve; a positive lower
constant requires Harman Type-II input for the sequence
$a_m=1_{N-m\ {\rm prime}}$ in the band
$r\in(N^{1/3},N^{1/2}]$, i.e. bilinear sums
$\sum_{u\sim U,v\sim V}\alpha_u\beta_v a_{uv}$,
$U\in[N^{1/3},N^{1/2}]$, at fixed $N$ [OPEN;
EQUIVALENT-TO-MIN strength in aggregate, since (POS)
with $p_0>e_0$ plus BIL-TAIL implies MIN]. $E$ upper
bound by sieve upper bounds loses the linear-sieve
factor $F(1)=2e^\gamma\approx3.56$ at BV level against
heuristic $E/W\approx0.10$, i.e. an upper bound
$\approx0.37W$ even before the $t=1$ weight $|M_m(B_0)|$
is bounded, already exceeding heuristic $P/W\approx0.35$.
Measurable gap: known sieve constants give
${\rm LB}(P)-{\rm UB}(E)\le0$; closing (POS) needs
constant-factor improvements on both sides simultaneously
from Type-II input that is not currently available for
this sequence. Discarding sign-definite pieces (Harman
style) is sign-blind here in the same way as prior DYAS:
dropping $\mu(b')=-1$ pieces for an upper bound leaves
$\mu^+$ unsigned mass $0.706W$ at $10^7$ and growing,
against margin $0.20W$.

## 3. $a^2b$ gcd collapse: parametrisation, reciprocity, character, symmetry

Exact form [PROVED, prior DYAS]: after
$\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$,
$\lambda(m)=\sum_{a^2b=m}\mu(b)$, $d_1=\gcd(d,b)$,
sign collapse $\mu(b)\mu(d)=\mu(b')\mu(d_2)$, summing
$d_2\mid a$ exactly gives coverage
$P_z(a)\subseteq P(d_1b')$ and sign isolated in $\mu(b')$.
Audit of structure beyond that:

- **Parametrisation.** The factorisation lattice of the
  smooth part $s$ is a Boolean cube; $S_{\rm main}$ is the
  sub-cube sum $ut\le B_0$ (§1). Involution $u\leftrightarrow
  s/u$ maps main to tail ($b'=ut\leftrightarrow m/u$);
  there is no sign symmetry: $f(\alpha)\approx0$ for
  $\alpha>1/2$, $f(\alpha)<0$ for $\alpha\in(0,1/2)$
  [HEURISTIC]. Symmetry $b'\leftrightarrow d_1$ is broken
  three ways: sign $\mu(b')$ vs unsigned $\alpha(d_1)$;
  cutoff $b'\le B_0$ vs smoothness $P^+(d_1)\le z$;
  coprimality. Transferring sign via
  $\mu(b')=\mu(m)\mu(d_1)$ ($m$ squarefree) gives
  $S_{\rm main}=\sum_m\mu(m)\sum_{d_1\mid s,\,d_1\ge m/B_0}
  \mu(d_1)1_{N-m\ {\rm prime}}$: the $\mu(m)$ factor is
  exactly the parity observable; removing it defines a
  different, unsigned-type sum. No symmetrisation removes
  $\mu$ from both sides.
- **$a>1$ / quadratic character.** Globally $a>1$ contributes
  $O(\sqrt N)$ after grouping by $m$ [PROVED, prior DYAS],
  but per main range it does not vanish: $a>1$, $b'\le B_0$
  signed contribution $-0.0180W$ at $10^6$, $-0.0074W$ at
  $10^7$ [VERIFIED-TO-BOUND], cancelling against $a>1$
  tail. Retaining $a$ gives prime values of
  $N-a^2d_1b'$ in $a$ (Bunyakovsky-hard pointwise [OPEN
  lit.]) with coverage restricting $P_z(a)$. Theta/Gauss
  reciprocity $\sum_a e(\alpha a^2m)$ produces Legendre
  symbol $(m/q)$ only for $a$ summed over a complete
  residue system mod $q$ with weight independent of $a$;
  here $a$ ranges over a short interval
  $[\sqrt{N/2m},\sqrt{N/m}]$ with coverage and primality
  weights. The quadratic character is therefore
  artefactual, not an FI-style Jacobi symbol in the exact
  sum. Character expansion of $\alpha$:
  $\sum_{d_1}\alpha(d_1)\chi(d_1)d_1^{-s}
  =\prod_{\ell\le z}(1+\chi(\ell)\ell^{-s})$; for quadratic
  $\chi\bmod D$, reciprocity rewrites $\chi(\ell)=
  (\ell/D)$ up to sign, useful only for $D$ small, whereas
  dispersion moduli reach $B_0\approx\sqrt N$. For
  nonprincipal $\chi$ the product is $O(1)$ at $s=1$
  against $\asymp\log z$ principal [DERIVABLE, Mertens for
  characters], which is Type-I equidistribution of
  $c_{\rm main}$, twist-blind (§5).
- **Reciprocity.** Kloosterman/Kuznetsov reciprocity trades
  modulus $c\lesssim\sqrt N$ for spectral parameter, landing
  on truncated inverse $L$-values
  $\mathcal A_j=\sum_D\mu_{\le z_0}^{*j}(D)\lambda_j(D)
  D^{-1/2}$, a negative moment with mollifier/family
  ratio $1$ vs $1/4$ needed [PROVED identification, prior
  DYAS]. Blomer–Khan reciprocity hypotheses fail: $N$ is a
  composite growing shift, not a prime level/twist;
  $\mathcal A_j$ is not a Hecke eigenvalue. No smaller
  family receives the deficit.

## 4. Prime-constraint structure lost in generic bilinear form

Treating $S(B)=\sum_{b'\sim B}\mu(b')\sum_{d_1}\alpha_{d_1}
a_{b'd_1}$ with $a_m=1_{N-m\ {\rm prime}}$ as a generic
bilinear form in arbitrary bounded $\alpha_{d_1}$ loses,
provably or by definition:

1. **Local conditions.** $q=N-m$ prime $>z$ (all but
   $O(\omega(N))$ diagonal terms, grouped $O(\omega(N))$
   [PROVED, bilinear-closure]) forces $m$ odd,
   $m\not\equiv N\pmod\ell$ for every $\ell\le z$, and
   $\ell\nmid m$ for $\ell\mid N$, $\ell\le z$. The singular
   factor $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$ in $W$ and
   the $\ln2$ from $m\in[N/2,N]$ are local/interval data
   invisible to a dyadic generic form. Generic Type-II for
   arbitrary $\beta_v$ is false under the twist
   $\beta_v=\lambda(v)$ [PROVED identification, prior DYAS].
2. **Vaughan structure of $\Lambda(q)$.** $a_m$ itself
   decomposes into Type-I/II convolutions in $q=N-m$;
   generic $a_m$ has no such structure, and using it
   reintroduces Heath–Brown pieces overshooting by
   $N^{1/6}\log N$ ($j=2$) to $N^{1/2}\log N$ ($j=k$,
   every $k$) in $\Lambda$-normalisation [HEURISTIC
   scaling from PROVED inputs, prior DYAS].
3. **Thin multiplicative structure of $\alpha(d_1)$.**
   $\alpha$ is $z$-smooth squarefree, Dirichlet series
   $\prod_{\ell\le z}(1+\ell^{-s})$, density
   $\asymp(\log N)^{-k(\alpha)}$ at $d_1\asymp N^{1-\alpha}$
   with $k$ varying; it is not a bounded arbitrary
   coefficient, nor typical smooth numbers (powers
   allowed, density $\rho(u)$). Expansions
   $\alpha=1*g$, $g$ with series
   $\prod_{\ell\le z}(1+\ell^{-s})/\zeta(s)$, or
   $\alpha=1_{\rm smooth}*h$, $h(e^2)=\mu(e)$ absolutely
   convergent, move the difficulty to rough-divisor
   inclusion $\sum_{f\mid d_1,P^-(f)>z}\mu(f)$: smoothness
   at $z=N^{1/3}$ is a long-range condition, equivalent
   in strength to the original $\rho_N$ sieve. Truncating
   any of these expansions at $E$ leaves remainder of
   unsigned size $\gg W$ [DERIVABLE scaling].
4. **Joint cancellation.** Cancellation is joint in
   $(b',d_1)$; bounding either inner sum absolutely is
   fatal [PROVED identification, prior DYAS]. Per dyadic
   block unsigned $\asymp c(\alpha)W\log N$ (tail) and
   growing unsigned main mass (§1) against signed
   $O(W/\log N)$ per block.

## 5. Dispersion / large sieve / Kloosterman for BIL-MAIN specifically

Main range moduli $b'\le B_0$ are inside BV range; the
obstruction is the quotient weight $\alpha((N-p)/b')$,
not the modulus exponent. Dispersion over $b'$:
$|\sum_{b'}\mu(b')(A_{b'}-{\rm main}_{b'})|^2$ expanded
gives off-diagonal prime-pair correlations
$p\equiv N(b')$, $p\equiv N(b'')$ with coefficients
$\mu(b')\mu(b'')$ and Kloosterman sums
$S(N,N;[b',b''])$ after Poisson; bounding off-diagonal
absolutely (Weil, large sieve) squares the $\mu$ signs
away. Quantified sign-loss points [PROVED identifications
+ DERIVABLE arithmetic]:

- **Correlation/Cauchy form.** $S_{\rm main}=\langle
  c_{\rm main},a\rangle$, $\|a\|^2=\pi(N/2)$,
  $\|c_{\rm main}\|^2=\sum_m c_{\rm main}(m)^2
  =0.62\,N/\log N$ at $N=10^7$ [VERIFIED-TO-BOUND], so
  Cauchy gives $|S_{\rm main}|\le7.13W$ at $10^7$,
  overshoot factor $\approx35$ against margin $0.20W$,
  growing $\asymp\log N$ heuristically. Major-arc model
  $a^0$ for $a$ explains only proportion
  $\asymp\log Q/\log N$ of $\|a\|^2$ at modulus cutoff
  $Q$; residual Cauchy term still overshoots by
  $\asymp\sqrt{1-\theta}\log N$ at $Q=N^\theta$
  [HEURISTIC scaling].
- **Large sieve.** Character sums of $c_{\rm main}$:
  $\sum_{q\le Q}\sum_\chi^*|\sum_m c_{\rm main}(m)\chi(m)|^2
  \ll (N+Q^2)\sum_m|c_{\rm main}(m)|^2$; the twisted
  coefficient sequence $c_{\rm main}(m)(1+\lambda(m))$
  has comparable $L^2$ norm and identical Type-I data
  within axiom accuracy, while its prime correlation is
  $+0.9152W$ in the countermodel [PROVED abstract;
  HEURISTIC literal]. Large sieve therefore supplies
  averaged equidistribution, never the fixed-$N$ sign.
- **Dispersion levels.** BFI $4/7$, Maynard $3/5$,
  Pascadi smooth-AP $66/107$ require fixed residue and
  well-factorable weights [PROVED lit., prior DYAS];
  here residue is $N\bmod b'$, growing, and weights
  grouped by modulus $k=b'd_1$ are $\rho(k)\mu(k)$-type,
  not well-factorable. Substituting averaged-moduli
  estimates for fixed $N$ is the averaged-for-pointwise
  substitution [CIRCULAR if unlabelled].
- **Kloosterman savings.** Bilinear Kloosterman-fraction
  saving $N^{1/20}$ proved, $N^{1/12}$ reported
  unrefereed, against $N^{1/6}$ needed already at
  Heath–Brown $j=2$ [PROVED lit. / REPORTED, prior DYAS];
  applicability with $\mu_{\le z_0}$ coefficients,
  $\alpha(d_1)$ weights and fixed shift $N$ is itself
  [OPEN].

**Twist test.** Any proof of BIL-MAIN using only inputs
satisfied by the Type-I countermodel
($\mathscr L'/W=+0.9152$, $G'=0$) proves BIL-MAIN there,
contradiction [PROVED logic, prior DYAS]. Hence a valid
proof must name a parity-sensitive input false in the
countermodel. Candidates audited: FI(B) for
$a_m=1_{N-m\ {\rm prime}}$ [OPEN, EQUIVALENT-TO-MIN
strength]; Harman Type-II in band $\alpha\in[1/3,1/2]$
for this sequence [OPEN]; dispersion with $\alpha$
quotient [OPEN trilinear]; spectral negative moment
[MISS-SPEC, OPEN]; averaged Chowla/Lichtman/nilsequence
bounds [wrong quantifier: shift/family average];
GRH/EH [insufficient by Type-I ceiling $0.9152$,
PROVED for the abstract class]. No other parity-sensitive
input was found in the $a^2b$ coordinates.

## 6. Weaker intermediate theorem: averaged BIL-MAIN [candidate, DERIVABLE route]

Strictly weaker than MIN, not equivalent, with measurable
quantifier gap:

> **(AVG-MAIN)** As $X\to\infty$,
> $\displaystyle \frac{2}{X}\sum_{\substack{X\le N\le2X\\ N\ {\rm even}}}
> \frac{S_{\rm main}(N)}{W(N)}\longrightarrow
> -C_2(1-\ln2)=-0.2025725\ldots$
> Consequently $S_{\rm main}(N)\le-\eta W(N)$ for a
> positive proportion (at least $c/\sqrt{\log X}$ with
> only unsigned-mass control; $1-o(1)$ proportion if the
> variance form below holds) of even $N\in[X,2X]$, for
> some fixed $\eta>0$.

Status: **candidate theorem, proof route DERIVABLE, not
proved in this report.** Route: expand
$1/W(N)$ via $\prod_{{\rm odd}\ \ell\mid N}(\ell-2)/(\ell-1)
=\sum_{d\mid N}a(d)$, $a(d)=\mu(d)/\phi(d)$ ($d$ odd
squarefree); swap sums over pairs $(q,m)$, $N=q+m$,
$q$ prime, $m$ weighted by $c_{\rm main}$ at scale $X$
(dyadic/smooth cutoffs in $b',d_1,q,m$ to freeze
$B_0(N),z(N)$); congruence $q\equiv-m\pmod d$ expanded in
characters mod $d$. Principal character gives the main
term, a Dirichlet-series computation in which
$\sum_{b'\le B_0}\mu(b')b'^{-1}f(\log b'/\log X)
\sim-(\log X)^{-1}\int f'$ (pole cancellation
$1/\zeta(1+w)\sim w$) balances
$\prod_{\ell\le z}(1+1/\ell)\asymp\log z$. Nonprincipal
characters: $d\le(\log X)^B$ by Siegel–Walfisz prime
character sums against trivial
$\sum_m|c_{\rm main}(m)|\le\sum_m\tau(m)\ll X\log X$;
$d>(\log X)^B$ by large sieve on both character sums
with weights $1/d^2$ from $a(d)/\phi(d)$, using
$\sum_m|c_{\rm main}(m)|^2\le\sum_m\tau(m)^2\ll X\log^3X$
and $\sum_q1=\pi(X)$, giving error ratio
$\ll\log^3X/(\log X)^{2B}$ after normalisation by
$XW(X)\asymp X^2/\log^2X$ [DERIVABLE scaling; details:
smooth interval weights, boundary strips, diagonal
$\gcd(m,N)=q$ terms $O(\omega(N))$ per $N$, prime powers
if $\Lambda$ used]. Variance form
$\frac2X\sum_N|S_{\rm main}(N)/W(N)+0.2025725|^2=o(1)$
would give almost-all BIL-MAIN; it requires prime-pair
autocorrelation $\sum_m c_{\rm main}(m)c_{\rm main}(m+h)$
averaged over $h$ (Bombieri–Davenport/Montgomery–Hooley
input) and is **not** claimed here [OPEN as stated;
consistent with known almost-all Goldbach].

Gap quantification: (AVG-MAIN) permits an exceptional set
of size $o(X)$ (variance form) or $\Theta(X)$ (mean form
alone) containing any specified $N$; MIN requires empty
exceptional set for $N\ge N_0$. Averaging over $N$ is
exactly the quantifier loss in every proved
Möbius-randomness input of sufficient scale (nilsequences,
averaged Chowla, Lichtman) [PROVED identification, prior
DYAS]. (AVG-MAIN) must not be cited as progress toward
uniform BIL-MAIN without a sup-deviation transfer, which
is itself EQUIVALENT-TO-MIN strength.

Other weaker uniform candidates audited and rejected as
provable partials: subrange $\alpha\in[1/3,1/2]$
asymptotic (heuristic $-0.05W$; remaining
$\alpha<1/3$ upper bound needed $<0.05W$ against
$\mu^+$ unsigned $\approx0.5W$ heuristic — gap factor
$\approx10$, and subrange itself is OPEN Type-II);
one-sided $S_{\rm main}\le+CW$ with $C<0.9152$ (no known
input beats twist ceiling uniformly; provable bound
remains via $|\mathscr L|\le2.6406W$ [PROVED, prior DYAS]);
weighted $S_{\rm main}$ with weight vanishing at small
$\alpha$ (changes the observable; relation to $G,S$
weights rough $m$ by a parity-dependent factor if the
weight is to help, CIRCULAR).

## 7. Dependency and circularity audit

| input / step | status | dependency |
|---|---|---|
| $t$-split, $c_{\rm main}=\mu(t)M_s(B_0/t)$ | PROVED here | exact regrouping; diagonal $\gcd(m,N)=q$ inside $c_{\rm main}$, grouped $O(\omega(N))$ |
| $S_{\rm main}=-P+E$, (POS) sufficiency | PROVED here | $P,E$ heuristic constants $p_\infty,e_\infty$ not derived; finite ratio $3.4$ VERIFIED-TO-BOUND only |
| $S_{\rm main}/W\to-0.2025725$ | HEURISTIC | local-factor model; $f(\alpha)$ closed form not derived (prior DYAS) |
| BIL-MAIN uniform | OPEN, EQUIVALENT-TO-MIN mod tail | requires parity-sensitive input false in twist countermodel |
| FI(B)/Harman Type-II for $a_m=1_{N-m\ {\rm prime}}$ | OPEN | assuming it unlabelled = CIRCULAR |
| Dispersion BFI/Maynard/Pascadi as stated | inapplicable | fixed residue + well-factorable weights vs residue $N$, weights $\rho\mu$ |
| Large sieve / Cauchy correlation | PROVED bounds, insufficient | overshoot $\asymp\log N$; twist-identical $L^2$ |
| Kloosterman saving $1/20$ / reported $1/12$ | PROVED lit. / REPORTED | needed $1/6$ at HB $j=2$; applicability OPEN |
| (AVG-MAIN) | candidate, DERIVABLE route | main-term Dirichlet computation + cutoff freezing not executed; variance form OPEN |
| $a>1$ main $=o(W)$ | OPEN per main range | global $O(\sqrt N)$ only after main+tail grouping; numeric $-0.0074W$ at $10^7$ |
| Constants $B_0$ dyadic fuzz, $z$, $W$ singular factor | PROVED bookkeeping | block $\alpha\in(0.473,0.5]$ at $10^7$ contributes $\approx-0.005W$; uniformity in $N$ with small $\omega_{\rm odd}(N)$ is the adversarial case |

## Verdict restated

Exact obstruction: uniform BIL-MAIN is parity content
itself. In the sharpest coordinates found,
$S_{\rm main}=-P+E$ with $P$ a Chen-type prime-complement
count and $E$ a smaller sieve upper-bound target at
heuristic ratio $\approx3.4$; known sieve constants
(lower $0$ at BV level, upper $2e^\gamma$) do not close
that ratio, and every mechanism that could — FI(B),
Harman Type-II in $\alpha\in[1/3,1/2]$, dispersion with
$\alpha$ quotient, spectral negative moment — is OPEN
at fixed $N$ and EQUIVALENT-TO-MIN in aggregate. The
$a^2b$ gcd collapse exposes no norm form, Jacobi symbol,
or reciprocity analogue; its quadratic character is
artefactual. Strongest partial direction: averaged
BIL-MAIN (AVG-MAIN), DERIVABLE by large sieve +
Siegel–Walfisz + pair counting, strictly weaker with
exceptional-set gap $o(X)$ vs empty. **MIN, BIL-MAIN,
separation and Goldbach remain unproved.**
