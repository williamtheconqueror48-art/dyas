# Parity duality, part 1 — exact dualisation of 𝓛(N)

DYAS internal, 13 Dec 2026. Commissioned by Vansh. Inputs:
`minimum-theorem.md`, `rough-complement.md`. **Goldbach is NOT proved.
MIN is NOT proved. Separation is NOT proved.** This note derives exact
dual formulae for 𝓛 and analyses where the sign lives after dualising;
it proves no estimate. Every claim labelled
PROVED / DERIVABLE / HEURISTIC / OPEN / FALSE / VERIFIED-TO-BOUND.

Notation: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$\rho_N(m)=1$ iff no prime $\ell\le z$ divides $m$,
$\lambda(m)=(-1)^{\Omega(m)}$,
$$\mathscr L(N)=\sum_{\substack{p\le N/2\\ p\ \mathrm{prime}}}
\rho_N(N-p)\,\lambda(N-p)=S(N)-G(N)\quad\text{[PROVED, prior DYAS]},$$
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$.
Heuristic [HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.20257$.
Provable today [PROVED, prior DYAS]: $|\mathscr L|\le2.6406\,W$, sign unknown.
MIN is $\mathscr L\le -cW$ uniformly, some $c>0$ [OPEN].

**Headline.** Dualising both factors exactly gives a triple sum over
$(a,b,d)$ (§1). The gcd split $d_1=\gcd(d,b)$, $d=d_1d_2$, $b=d_1b'$
collapses the sign $\mu(b)\mu(d)$ to $\mu(b')\mu(d_2)$ — the common
smooth part $d_1$ becomes **unsigned** — and summing $d_2$ exactly
concentrates the entire parity sign in the single factor $\mu(b')$,
at the price of a coverage condition on $a$ (§3):
$$\mathscr L=\sum_{a,d_1,b'}\mu(b')\,
\mathbf 1[\text{$d_1$ $z$-smooth sqfree},\ (d_1,b')=1,\
a^2d_1b'\in[N/2,N-2],\ N-a^2d_1b'\ \text{prime},\
P_z(a)\subseteq P(d_1b')].$$
This is an exact rearrangement, not progress by itself: grouping by
the product $d_1b'$ recovers $\rho\lambda$ identically (§4). Its value
is variable separation — unsigned smooth $d_1$ (Type-I-friendly),
$\mu(b')$ (the parity sign, isolated), $a^2$ (quadratic) — for
bilinear/dispersion/circle-method attacks (§5). The triple sum has
$\Theta(N)$ terms heuristically against a signed total
$\Theta(W)=\Theta(N/\log^2N)$: cancellation ratio $\Theta(\log^2N)$
[HEURISTIC], so no triangle-inequality argument on the dual side can
work; the estimate needed is exactly as hard as MIN (§5.3).

## 1. Exact triple dual formula [PROVED]

Put $m=N-p$. Then $p$ prime, $p\le N/2$ iff $m\in[N/2,N-2]$ and
$N-m$ is prime (the endpoint $p=N/2$, $m=N/2$, is included when $N/2$
is prime; $m=N-1$ would give $p=1$, excluded). Hence, with no
approximation,
$$\mathscr L(N)=\sum_{\substack{N/2\le m\le N-2\\ N-m\ \mathrm{prime}}}
\rho_N(m)\lambda(m).$$
Insert the two expansions of §2,
$\rho_N(m)=\sum_{d\mid m,\,P^+(d)\le z}\mu(d)$ and
$\lambda(m)=\sum_{a^2b=m}\mu(b)$, and interchange finite sums:

$$\boxed{\ \mathscr L(N)=
\sum_{a\ge1}\sum_{b\ge1}\sum_{d\ge1}
\mu(b)\mu(d)\;
\mathbf 1\bigl[d\mid a^2b,\ P^+(d)\le z,\
N-a^2b\ \text{prime},\ N/2\le a^2b\le N-2\bigr]\ }$$

Exact bounds [PROVED]: $a^2b=m\le N-2$ gives $a\le\sqrt{N-2}$,
$b\le N-2$; $d\mid m$ gives $d\le N-2$; $\mu(b)\mu(d)\ne0$ forces
$b,d$ squarefree; $P^+(d)\le z$ means $d$ is $z$-smooth ($d=1$
included vacuously). No separate condition $p\le N/2$ is needed: it
is $a^2b\ge N/2$. The dualisation is $z$-agnostic — the identity
holds for any $z\ge1$; the parity content (rough $m$ is prime or
semiprime, $\mathscr L=S-G$) enters only through $z=\lfloor
N^{1/3}\rfloor$ [PROVED]. For $N\ge8$, $z\ge2$, so even $m$
(the $p=2$ term and all $m$ with $N-m$ odd) has $\rho_N(m)=0$; in
the triple sum those $m$ are present and cancel through the
$d$-sum (the $d$ containing the factor $2$). Verified numerically
for all even $8\le N\le300$ against $S-G$, triple and summed forms
[VERIFIED-TO-BOUND]; Lean finite checks §6.

## 2. The two expansions, and alternative $\lambda$-duals

**Rho expansion** [PROVED]. Let $Q$ be the product of the distinct
primes $\ell\le z$ dividing $m$ ($Q=1$ iff $m$ is rough). A divisor
$d\mid m$ with $\mu(d)\ne0$ and $P^+(d)\le z$ is exactly a divisor
of $Q$, so $\sum_{d\mid m,P^+(d)\le z}\mu(d)=\sum_{d\mid Q}\mu(d)
=\prod_{\ell\mid Q}(1-1)$, which is $1$ if $Q=1$ and $0$ otherwise.

**Lambda expansion** [PROVED]. $\lambda(m)=\sum_{a^2b=m}\mu(b)$.
Indeed $\mu(b)\ne0$ forces $b$ squarefree, and then $a^2b=m$ forces
$b=\prod_{e_\ell\ \mathrm{odd}}\ell$ (the squarefree kernel of $m$)
and $a=\prod\ell^{\lfloor e_\ell/2\rfloor}$ where
$m=\prod\ell^{e_\ell}$: the decomposition is **unique** where it
contributes, and $\mu(b)=(-1)^{\#\{e_\ell\ \mathrm{odd}\}}
=(-1)^{\sum e_\ell}=\lambda(m)$. Dirichlet-series form:
$\sum\lambda(n)n^{-s}=\zeta(2s)/\zeta(s)
=\zeta(2s)\cdot\zeta(s)^{-1}$, i.e. $\lambda=\mathbf1_{\square}*\mu$.
Consequence [PROVED]: $a,b$ are not free variables — given $m$,
$a=\sqrt{m/b}$ is determined. All the freedom in the triple sum is
in $d$ and in how one regroups. Main-term anatomy: rough $m$ prime
gives $(a,b)=(1,m)$, $\mu(b)=-1$; rough $m=rs$, $r<s$, gives
$(1,rs)$, $\mu(b)=+1$; rough $m=r^2$ gives $(r,1)$, $\mu(b)=+1$.
So heuristically $a=1$ carries the main term and $a\ge2$ is
cancellation [HEURISTIC; truncation §5.2].

**Alternative duals** [PROVED identities; verdicts DERIVABLE]:

| identity | Dirichlet series | verdict |
|---|---|---|
| $\lambda=\mathbf1_{\square}*\mu$ (used) | $\zeta(2s)/\zeta(s)$ | optimal: bounded coefficients, unique decomposition |
| $\mathbf1*\lambda=\mathbf1_{\square}$, i.e. $\sum_{d\mid m}\lambda(d)=[m\text{ square}]$ | $\zeta(s)\cdot\zeta(2s)/\zeta(s)=\zeta(2s)$ | Möbius inversion of this *is* the $a^2b$ form; no new variable separation |
| $\mu=\lambda\cdot\mu^2$ pointwise (not convolution) | — | $\lambda=\mu$ on squarefree $m$; detecting squarefreeness via $\mu^2(m)=\sum_{d^2\mid m}\mu(d)$ adds a variable, strictly worse |
| $\lambda=\mu^2*h$, $h(\ell^k)=(-1)^k(k+1)$ | $\zeta(2s)^2/\zeta(s)^2$ | coefficients grow; worse |
| $\lambda=\mathbf1*(\mu*\lambda)$, $(\mu*\lambda)(\ell^k)=2(-1)^k$, $k\ge1$ | $\zeta(2s)/\zeta(s)^2$ for $\mu*\lambda$ | coefficients $2^{\omega}$-sized; worse |
| $\lambda=\mathbf1*\mu^2$ | $\zeta(s)^2/\zeta(2s)\ne\zeta(2s)/\zeta(s)$ | FALSE |
| Vaughan / Heath–Brown for the $\mu(b')$ sum | — | standard [DERIVABLE]: splits $\mu(b')$ into Type-I/II pieces; the prime condition $N-a^2d_1b'$ prime at fixed $N$ remains the obstruction (§5) |

## 3. Gcd decomposition: the sign collapses to $\mu(b')$ [PROVED]

### 3.1 The split $d_1=\gcd(d,b)$

In the triple sum take a term with $\mu(b)\mu(d)\ne0$, so $b,d$
squarefree, $d\mid a^2b$, $P^+(d)\le z$. Set
$$d_1=\gcd(d,b),\qquad d=d_1d_2,\qquad b=d_1b'.$$
Then [PROVED, prime-by-prime]:
- $d_1,d_2,b'$ are **pairwise coprime** and squarefree
  ($d_1\mid d$, $d_2\mid d$, $b'\mid b$; a prime dividing $d_2$ and
  $b'$ would divide $\gcd(d,b)=d_1$, contradicting $d$ squarefree);
- $d_2\mid a$: each prime $\ell\mid d_2$ divides $a^2b$ but not $b$
  (else $\ell\mid d_1$), so $\ell\mid a$; distinct primes give
  $d_2\mid a$. Also $P^+(d_1),P^+(d_2)\le z$ since $d_1d_2=d$;
- $d_1$ may still share primes with $a$ (the overlap
  $P(a)\cap P(b)$ sits inside $d_1$); $d_2$'s primes divide $a$ but
  not $b$, $d_1$, or $b'$.

**Sign collapse** [PROVED]: since $b=d_1b'$, $d=d_1d_2$ with coprime
factors and $\mu(d_1)^2=1$,
$$\mu(b)\mu(d)=\mu(d_1)\mu(b')\cdot\mu(d_1)\mu(d_2)=\mu(b')\mu(d_2).$$
The sign of the common smooth part $d_1$ **disappears entirely**.
Conversely any $(a,b',d_1,d_2)$ with $d_1,d_2$ $z$-smooth squarefree,
$b'$ squarefree, $d_1,d_2,b'$ pairwise coprime, $d_2\mid a$,
$a^2d_1b'\in[N/2,N-2]$, $N-a^2d_1b'$ prime, maps back via
$b=d_1b'$, $d=d_1d_2$ (then $d\mid a^2b$ since $d_1\mid b$,
$d_2\mid a$, coprime; and $\gcd(d,b)=d_1$ by pairwise coprimality),
so the correspondence is a bijection [PROVED]:
$$\mathscr L=\sum_{\substack{a,\,d_1,\,d_2\mid a,\,b'\\
d_1,d_2\ z\text{-smooth sqfree},\ b'\ \text{sqfree}\\
d_1,d_2,b'\ \text{pairwise coprime}\\
a^2d_1b'\in[N/2,N-2],\ N-a^2d_1b'\ \text{prime}}}
\mu(b')\mu(d_2).$$
Note $d_1$ squarefree is essential: dropping it admits spurious
$d_1=4,9,\dots$ terms (this exact slip changes the value at
$N=100$; caught by the Lean `#eval` cross-check, §6) [PROVED by
counterexample]. The symmetric split by $a$ first
($e_1=\gcd(d,a)$, $e_2=d/e_1\mid b$) gives sign
$\mu(e_1)\mu(b/e_2)$ with $e_2$ unsigned but $e_1$ still signed and
carrying the $a\cap b$ overlap — strictly less clean [DERIVABLE].

### 3.2 Summing $d_2$ exactly: coverage condition

In the quadruple sum, $d_2$ appears **only** in $\mu(d_2)$ and its
side conditions ($d_2\mid a$, $z$-smooth, coprime to $d_1b'$); the
prime condition and interval involve $a^2d_1b'$ alone. For fixed
$(a,d_1,b')$ the admissible $d_2$ are the squarefree products of
primes $\ell\mid a$, $\ell\le z$, $\ell\nmid d_1b'$, so
$$\sum_{d_2}\mu(d_2)=\prod_{\substack{\ell\mid a,\ \ell\le z\\
\ell\nmid d_1b'}}(1-1)=
\begin{cases}1,&\text{every prime }\ell\le z\text{ dividing }a
\text{ divides }d_1b',\\0,&\text{otherwise,}\end{cases}$$
[PROVED]. Hence the headline form of §0: sign $\mu(b')$ only,
$d_1$ unsigned $z$-smooth squarefree, $(d_1,b')=1$, coverage
$P_z(a)\subseteq P(d_1b')$ where $P_z(a)=\{\ell\le z:\ell\mid a\}$.
If $a$ is $z$-rough (in particular $a=1$, the heuristic main term)
coverage is vacuous. If $a$ is small (all prime factors $\le z$,
e.g. $a\le\log^3N$ after §5.2 truncation), coverage says
$\mathrm{rad}(a)\mid d_1b'$, each prime of $a$ assigned to $d_1$ or
$b'$; re-expanding coverage by inclusion–exclusion is exactly
reintroducing $d_2$ [PROVED]. Sanity: main terms $m$ prime
($a=d_1=1$, $b'=m$, $\mu=-1$), $m=rs$ ($a=d_1=1$, $b'=rs$,
$\mu=+1$), $m=r^2$ ($a=r>z$, $d_1=b'=1$, $\mu=+1$, coverage vacuous)
all appear with the right sign [PROVED].

## 4. Where signs survive and where they vanish [PROVED]

The dual sum is an exact rearrangement; every grouping that
reassembles $m$ collapses it back, and the useful groupings are
precisely those that do not:

- **Group by $m=a^2b$** (sum $d$ first): $\sum_d\mu(d)=\rho_N(m)$;
  back to the definition. Group by $t=d_1b'$ at fixed $a$: local
  factor at $\ell\le z$ is $1+x-x=1$ ($x$ marking $\ell\mid t$:
  $+1$ from $\ell\mid d_1$, $-1$ from $\ell\mid b'$), at $\ell>z$
  is $1-x$; so the coefficient of $t$ is $\mu(t)$ if $t$ is
  $z$-rough squarefree and $0$ otherwise — i.e. $\rho(t)\lambda(t)$
  up to the coverage condition. Exact cancellation between
  factorisations of a fixed product; no analytic content.
- **Group by $(a,d_1,b')$** (sum $d_2$): §3.2, sign $\mu(b')$ only.
- **Group by $(a,d_1)$**, sum $b'$: $\sum_{b'}\mu(b')\,
  [N-a^2d_1b'\ \text{prime}]$, $(b',d_1)=1$, $b'\asymp N/(a^2d_1)$.
  Möbius against a shifted prime at fixed $N$ — a binary
  Goldbach–Chowla correlation, parity-hard pointwise [OPEN].
- **Group by $(a,b')$**, sum $d_1$: unsigned count of $z$-smooth
  squarefree $d_1$ coprime to $b'$ with $N-a^2b'd_1$ prime.
  Smooth values in a shifted-prime sequence; main term is a
  Dickman/singular-series computation, but pointwise-in-$N$ error
  control is the same wall in smooth clothing [OPEN].
- **Group by $(d_1,b')$**, sum $a$: unsigned (modulo coverage)
  count of $a$ with $N-a^2d_1b'$ prime — prime values of a
  quadratic polynomial, Bunyakovsky-hard pointwise [OPEN].
- **Group by $d$** in the original triple sum:
  $\sum_d\mu(d)\sum_{p\equiv N\ (\mathrm{mod}\ d)}\lambda(N-p)$,
  $d$ $z$-smooth: Type-I modulus, but $\lambda$ still inside —
  this is the parity twist's home ground (Type-I data cannot see
  the sign; ceiling $\mathscr L/W\le+0.9152$ for the method class
  [PROVED, prior DYAS]).

## 5. Ranges, sizes, bilinear forms

### 5.1 Term count and cancellation ratio

Ranges [PROVED]: $a\le\sqrt{N}$, $d_1\le N/a^2$,
$b'\le N/(a^2d_1)$, with $a^2d_1b'\in[N/2,N-2]$ pinning each
variable given the other two. The number of triple-sum terms is
$\sum_{p\le N/2}2^{\omega_z(N-p)}$ (for each prime complement $m$,
one $(a,b)$ and $2^{\omega_z(m)}$ choices of $d$). Heuristically
$\pi(N/2)\sim N/(2\log N)$ and
$\mathbb E\,2^{\omega_z(N-p)}\sim \frac{e^\gamma\log z}
{2\prod_{\text{odd }\ell\mid N}\ell/(\ell-1)}$
(the factor $\ell/(\ell-1)=1+\frac1{\ell-1}$ per odd
$\ell\le z$, $\ell\nmid N$; $\ell=2$ never divides odd $m$), so
terms $\sim \frac{e^\gamma}{12\prod_{\ell\mid N}\ell/(\ell-1)}\,N
=\Theta(N)$ [HEURISTIC], against $|\mathscr L|=\Theta(W)$:
cancellation ratio $\Theta(\log^2N)$. Exact counts
[VERIFIED-TO-BOUND, direct enumeration of
$\sum_{p\le N/2}2^{\omega_z(N-p)}$]:

| $N$ | $z$ | $\pi(N/2)$ | triple terms | terms$/W_0$, $W_0=N/\log^2N$ | $\mathscr L$ |
|---|---|---|---|---|---|
| $10^3$ | 10 | 95 | 165 | 7.9 | $-15$ |
| $10^4$ | 21 | 669 | 1,543 | 13.1 | $-49$ |
| $10^5$ | 46 | 5,133 | 14,420 | 19.1 | $-312$ |
| $10^6$ | 100 | 41,538 | 137,930 | 26.3 | $-1,980$ |

Crude provable bound: terms $\le\sum_{d\ z\text{-smooth sqfree}}
(N/2d+1)=O(N\log N)$ [DERIVABLE: $\sum_d1/d\le\prod_{\ell\le
z}(1+1/\ell)=O(\log z)$, and $\#\{d\le N\}=O(N)$]. Triangle
inequality on the dual side therefore loses at least $\log^2N$
against $W$ even at heuristic term count [PROVED arithmetic from
the heuristic count; DERIVABLE from the crude bound].

### 5.2 Truncating $a$

In the $m$-grouping, $|\rho_N(m)\lambda(m)|\le1$ and the number of
$m\le N$ with square-part $a>A$ is $\le\sum_{a>A}N/a^2=O(N/A)$
[PROVED, elementary]. So truncating to $a\le A$ **before**
dualising costs $O(N/A)$; $A=\log^3N$ makes this $o(W)$, and then
$a^2$ is a polylog coefficient and coverage is
$\mathrm{rad}(a)\mid d_1b'$ [DERIVABLE]. Truncating after dualising
by triangle inequality is worse by the $d$-multiplicity. The
retained dual sum still has $\Theta(N)$ terms [HEURISTIC], now
essentially all at small $a$, dominated by $a=1$.

### 5.3 Bilinear shape and what estimate would suffice

At $a=1$ (after truncation, up to polylog coefficients and coverage
side-conditions), dyadically $d_1\sim N^\alpha$,
$b'\sim N^{1-\alpha}$:
$$\sum_{d_1\sim N^\alpha}\ \sum_{b'\sim N^{1-\alpha}}
\mu(b')\,\mathbf1[d_1\ z\text{-smooth sqfree},\ (d_1,b')=1,\
N-d_1b'\ \text{prime},\ d_1b'\in[N/2,N-2]].$$
- $\alpha<1/3$: smoothness of $d_1$ is automatic (all prime factors
  $\le d_1\le z$); short unsigned variable, long $\mu(b')$ sum —
  Möbius-in-shifted-prime shape.
- $\alpha>2/3$: $b'$ short, $d_1$ long and genuinely smooth —
  smooth-shifted-prime shape.
- $\alpha\in[1/3,2/3]$: both variables $\ge N^{1/3}$, balanced
  bilinear form — dispersion/BFI territory, where known results
  average over moduli or over $N$; here the residue is $N$ itself,
  one fixed $N$, prime detection retained [OPEN pointwise, cf.
  `minimum-theorem.md` §4].

Circle-method reading [DERIVABLE sketch]: detecting
$N-a^2d_1b'$ prime by $\Lambda$-weights and Fourier expansion turns
the dual sum into exponential sums
$\sum_{a,d_1,b'}\mu(b')e(\theta a^2d_1b')$; the $a^2$ gives Gauss
sums, $d_1$ smooth gives a short Dirichlet polynomial, $\mu(b')$
needs Vaughan-type decomposition on minor arcs. This is a
reformulation of the minor-arc problem, not a solution.

Sufficient estimate, exact form [PROVED implication, Lean §6]: any
decomposition $\mathscr L=\mathrm{Main}+E$ with
$\mathrm{Main}\le-KW$ and the **one-sided** bound
$E\le(K-c)W$ gives MIN with constant $c$, hence $G\ge cW>0$.
Heuristically $K$ can be at most $0.20257$ [HEURISTIC], so the dual
error must be controlled one-sidedly to within a constant factor
of $W$ — against $\Theta(N)$ unsigned terms. No known estimate
does this at a single $N$ [OPEN]; this is the same missing lemma
as `minimum-theorem.md` §10, now with the sign isolated in
$\mu(b')$ and every other variable unsigned.

## 6. Lean formalisation [PROVED, kernel-checked]

`lean/ParityDuality.lean`, core Lean 4.36, no Mathlib, compiles
exit 0 in ~54 s, no sorry/admit/native_decide. No $\mu$ existed in
`RoughComplement.lean`; $\mu,\lambda$ are defined computably from a
trial-division factor list, `isPrimeB`/`roughB` copied in the same
form as there. Contents:

- **Finite checks by `decide`** (kernel computation; finite ranges
  only, not general proofs of the expansions):
  $\lambda(m)=\sum_{a^2b=m}\mu(b)$ for $m\le36$;
  $\rho_z(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$ for $z\le6$,
  $1\le m\le36$; $\sum_{d\mid m}\lambda(d)=[m\text{ square}]$,
  $1\le m\le36$; $\mu=\lambda\mu^2$ pointwise, $m\le36$; coprime
  multiplicativity of $\mu$, $x,y\le24$; full dual identity
  triple form and $d_2$-summed form at $N=30,z=3$
  (`dual_triple_30`, `dual_summed_30`), plus `#eval` agreement of
  original/triple/summed at $N=30,50,100$ (values $-2,-4,-4$).
- **General finite-sum manipulation** [PROVED]:
  `scriptLM_eq_dualTriple_of_expansions` — assuming the two
  pointwise expansions for $m\le N$ as hypotheses `Hrho`/`Hlam`
  (standard identities, §2, finite-checked above), the $m$-sum form
  of $\mathscr L$ equals the triple dual sum, via distributivity
  (`sum_prod`), Fubini swaps (`sum_swap`, `sum_mul_sum_swap`) and
  collapsing $\sum_m[m=a^2b]$ (`sum_range_ite_eq`). The
  $p$-sum/$m$-sum bijection is checked concretely at $N=30$, not
  proved in general.
- **Gcd decomposition and sign collapse** [PROVED]:
  `gcd_decomp` ($d_1=\gcd(d,b)$, $d=d_1d_2$, $b=d_1b'$,
  $\gcd(d_2,b')=1$, via core `Nat.coprime_div_gcd_div_gcd`);
  `sign_collapse` ($\mu'(d_1b')\mu'(d_1d_2)=\mu'(b')\mu'(d_2)$ from
  coprime multiplicativity of $\mu'$ plus $\mu'(d_1)^2=1$, stated
  for an abstract $\mu'$). The $d_2$-sum/coverage step (§3.2) is
  proved in the text and finite-checked via `dual_summed_30`, not
  formalised in general.
- **Algebraic core** [PROVED]: `dual_error_implies_min`,
  `min_implies_G_pos`, `dual_error_implies_G_pos` (§5.3; analytic
  estimate is a hypothesis).
- **Axiom audit**: all printed theorems depend only on
  `propext`, `Classical.choice`, `Quot.sound` (several on `propext`
  alone; the $\lambda$-expansion check on no axioms).

## 7. Ledger

| claim | label |
|---|---|
| Triple dual formula with exact bounds (§1) | PROVED |
| $\rho$ Möbius expansion; $\lambda=\sum_{a^2b=m}\mu(b)$, unique decomposition (§2) | PROVED |
| $\mathbf1*\lambda=\mathbf1_{\square}$; $\mu=\lambda\mu^2$ pointwise (§2) | PROVED |
| $\lambda=\mathbf1*\mu^2$ | FALSE |
| Gcd split, pairwise coprimality, $d_2\mid a$, sign collapse $\mu(b)\mu(d)=\mu(b')\mu(d_2)$ (§3.1) | PROVED |
| $d_1$ squarefree essential in summed form (§3.1) | PROVED (counterexample at $N=100$ if dropped) |
| $d_2$-sum = coverage indicator; sign concentrated in $\mu(b')$ (§3.2) | PROVED |
| Grouping by $m$ or $d_1b'$ recovers $\rho\lambda$; local factors (§4) | PROVED |
| Triple term count $\Theta(N)$, cancellation $\Theta(\log^2N)$ (§5.1) | HEURISTIC (counts VERIFIED-TO-BOUND to $10^6$) |
| Crude term bound $O(N\log N)$; $a$-truncation $O(N/A)$ pre-dualisation (§5) | DERIVABLE / PROVED |
| Balanced bilinear range $\alpha\in[1/3,2/3]$ pointwise in $N$ (§5.3) | OPEN |
| One-sided dual error $E\le(K-c)W$ $\Rightarrow$ MIN $\Rightarrow$ $G\ge cW>0$ (§5.3) | PROVED implication; estimate OPEN |
| Lean: finite checks, conditional dual identity, gcd/sign lemmas, algebraic core (§6) | PROVED, kernel-checked |

**Verdict.** Dualisation is exact and the sign genuinely
concentrates: after the gcd split and the $d_2$-sum, $\mathscr L$
is a $\mu(b')$-weighted count with every other variable unsigned
and $d_1$ $z$-smooth. But the cancellation that must be proved —
$\Theta(N)$ terms down to $-cW$, one-sided, at fixed $N$ — is
unchanged in strength: it is MIN itself, with the parity sign now
isolated in one variable where bilinear/dispersion/circle-method
machinery can at least be pointed at it. Nothing here estimates
anything; part 2 must supply (or refute) an estimate for the
$\mu(b')$ bilinear form of §5.3. **MIN, separation and Goldbach
remain unproved.**

## Sources

Internal: `minimum-theorem.md`, `rough-complement.md`,
`lean/RoughComplement.lean`, `lean/MinimumTheorem.lean`,
`lean/ParityDuality.lean` (new). External identities used are
standard Dirichlet-series facts derived in §2
($\sum\lambda(n)n^{-s}=\zeta(2s)/\zeta(s)$); parity-ceiling and
dispersion status as cited in `minimum-theorem.md`.
