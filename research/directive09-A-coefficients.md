# DYAS Directive 09, Workstream A — exact coefficient dictionary for $D=R-T_1=-S_{\rm main}$

Inputs read: `bilinear-main-structure.md`, `bilinear-closure.md`,
`mobius-bilinear.md`, `directive05-pos.md`, `directive06-missionB.md`,
`directive08-bivariate-C.md`, and Lean modules
`DyasResearch/PosTheorem.lean`, `BilinearClosure.lean`,
`MobiusBilinear.lean`, `ParityDuality.lean`.

**Frozen status.** $\mathscr L=S-G$ (rough semiprime complements minus
prime complements, §1.1). **MIN is OPEN. BIL-MAIN is OPEN for the
literal sequence and FALSE in the abstract Type-I parity-twist
countermodel** ($\mathscr L'/W=+0.9152$, $G'=0$; §9). **Arbitrary
weights are FALSE** in the no-main-term, mean-only-main-term, and
endpoint/$N$-encoding forms (§9); the balanced full-local-main-term
form is open, unformulated in closed form, and stronger than needed.
Goldbach and separation are NOT proved. Nothing in this dictionary
is an estimate for $D$ unless it is explicitly tagged as one.

Classification tags used throughout, and only these:
**[exact identity]**, **[proved estimate]**, **[numerical]**
(exact finite computation at stated $N$, no asymptotic content),
**[heuristic]**, **[conjecture]** (open statement believed true, or
open statement whose truth is at issue; the tag is always glossed).
"Proved estimate" includes standard literature theorems quoted at
their stated hypotheses, marked "lit."; no literature theorem is
upgraded past its hypotheses.

## 0. Conventions fixed once, and notation collisions

$N$ is even and large unless a finite example says otherwise.

$$
z=\lfloor N^{1/3}\rfloor,\qquad
B_0=2^J\le\sqrt N<2^{J+1},\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad C_2=\prod_{\ell\ {\rm odd}}\Bigl(1-\frac1{(\ell-1)^2}\Bigr)
=0.6601618\ldots
$$

- **[exact identity — convention]** The $B_0$ above is the
  Directive 04/05/06 convention, and it is the convention in which
  $D=R-T_1=-S_{\rm main}$ is defined in this file:
  $S_{\rm main}$ is the $a=1$ dual sum over $1\le b'\le B_0$.
  Directive 08 instead fixes $J$ minimal with $2^J>\sqrt N$ and puts
  the whole dyadic block crossing $\sqrt N$ in the main range; that
  main range is $b'\le 2B_0$ (unless $\sqrt N$ is itself a power of
  $2$, in which case Directive 08's main range is $b'\le2\sqrt N$
  while $B_0=\sqrt N$). The two main ranges differ by the boundary
  block $B_0<b'\le2B_0$, whose signed size is heuristically
  $\asymp W/\log N$ **[heuristic]** — negligible against $W$ but
  exactly the scale of a per-block tail allowance $\delta W/\log N$,
  so the convention must be named in every hypothesis. In Lean,
  `BilinearClosure.mainDyadic N z J` is $b'\le2^J$ for *every* $J$
  (proved partition, §8); it equals this file's $S_{\rm main}$ iff
  $2^J=B_0$, i.e. iff $J$ is maximal with $2^J\le\sqrt N$.
- **[exact identity — notation]** Collisions in the source files,
  resolved here: (i) $R$ in $D=R-T_1$ is the $t=r$ part of
  Directive 06, *not* Directive 08's $R=G+S$; this file writes
  $R_{t=r}$ where ambiguity is possible. (ii) $S$ alone is the
  rough-semiprime count in $\mathscr L=S-G$; $S_{\rm main}$,
  $S_{\rm tail}$, $S(B)$ are dual-sum pieces. (iii) $\alpha(d_1)$
  is the smooth-squarefree indicator (§2.3), $\alpha_{a,d_1}^{(b')}$
  is the exact dual coefficient (§2.2), and the scale exponent
  $\log b'/\log N$ is written $\vartheta$ here, never $\alpha$.
  (iv) $T$ is a truncation level in $M_s(T)$; $T_1$ is the $t=1$
  part of $D$; $t$ is the rough part of $m$ (§3). The phrase
  "$t=1/r$" in the commissioning task means $t\in\{1,r\}$; $t$ is a
  positive integer, never the reciprocal $1/r$.
  (v) $d$ is a sieve divisor in §2.1; $d(m)$ is the coefficient of
  $D$ in §3.2; $d_1,d_2$ are its gcd-collapse descendants.
  (vi) $\rho_N(m)$ is the $z$-rough indicator; $\rho(u)$ is the
  Dickman function. Context always disambiguates, and §6.1 writes
  $\rho_{\rm Dick}$ where both could occur.

## 1. The original objects

### 1.1 $\mathscr L$, $G$, $S$, MIN

For $m\ge1$ let $\lambda(m)=(-1)^{\Omega(m)}$ (Liouville),
$\mu$ Möbius, and

$$
\rho_N(m)=\mathbf 1[P^-(m)>z]
$$

the $z$-rough indicator ($P^-(1)=+\infty$ by convention; $m=1$ never
occurs below). The signed sum is

$$
\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\,\lambda(N-p)
=\sum_{\substack{N/2\le m\le N-2\\ N-m\ {\rm prime}}}
\rho_N(m)\lambda(m)
\qquad\textbf{[exact identity, reindexing }m=N-p\textbf{].}
$$

The interval is exact: $p$ prime, $2\le p\le N/2$ iff
$m=N-p$ satisfies $N/2\le m\le N-2$ and $q:=N-m=p$ is prime.
$m=N-1$ ($q=1$) and $m=N$ ($q=0$) are excluded; $m=N/2$
($q=N/2$) and $m=N-2$ ($q=2$) are included when the complement is
prime.

If $\rho_N(m)\ne0$ and $m\le N$ then $\Omega(m)\le2$
**[exact identity — support]**: every prime factor of $m$ exceeds
$z=\lfloor N^{1/3}\rfloor$, hence exceeds $N^{1/3}$ (an integer
$>\lfloor x\rfloor$ is $>x$), so three prime factors with
multiplicity would give $m>N$. Therefore, with

$$
G(N)=\#\{m\in[N/2,N-2]:N-m\ {\rm prime},\ m\ {\rm prime}\},\qquad
S(N)=\#\{m\in[N/2,N-2]:N-m\ {\rm prime},\ \Omega(m)=2,\ P^-(m)>z\},
$$

$$
\boxed{\ \mathscr L(N)=S(N)-G(N)\ }\qquad\textbf{[exact identity],}
$$

since rough prime $m$ contributes $\lambda(m)=-1$ and rough
$\Omega(m)=2$ (including $m=r^2$, $r>z$ prime) contributes
$\lambda(m)=+1$. Note $m$ prime in $[N/2,N-2]$ is automatically
$z$-rough for $N$ large. Heuristically $G/W\to C_2$,
$S/W\to C_2\ln2$, $\mathscr L/W\to C_2(\ln2-1)=-0.2025725$
**[heuristic]**. MIN is the statement $\mathscr L(N)\le-cW(N)$ for
some fixed $c>0$ and all large even $N$ **[conjecture — OPEN]**;
$|\mathscr L|\le2.6406\,W$ with sign unknown is the provable
bound carried from prior DYAS **[proved estimate, prior DYAS]**.

### 1.2 The two pointwise expansions

$$
\rho_N(m)=\sum_{\substack{d\mid m\\ P^+(d)\le z}}\mu(d),
\qquad
\lambda(m)=\sum_{a^2b=m}\mu(b)
\qquad\textbf{[exact identities, every }m\ge1\textbf{].}
$$

Proofs, because the multiplicity structure matters later.
For $\rho_N$: $\mu(d)\ne0$ forces $d$ squarefree, so the sum is
$\prod_{\ell\mid m,\,\ell\le z}(1-1)$, which is $1$ if no prime
$\ell\le z$ divides $m$ and $0$ otherwise. For $\lambda$: in
$a^2b=m$ with $\mu(b)\ne0$, $b$ is squarefree; at each prime with
exponent $e$ in $m$, $b$ contains the prime iff $e$ is odd and
$a$ has exponent $\lfloor e/2\rfloor$. So there is **exactly one**
pair $(a,b)$ with $\mu(b)\ne0$ — $b$ is the squarefree kernel of
$m$ — and $\mu(b)=(-1)^{\#\{p:e\ {\rm odd}\}}=(-1)^{\Omega(m)}$
since $e\bmod2$ summed over $p$ has the parity of $\Omega(m)$.
The $\lambda$ "sum" is a single signed term in disguise; all
cancellation in the dual sum comes from the $\rho_N$ expansion
and from regrouping, none from $\lambda$ alone.

## 2. The dual expansion: $a,b,d$, gcd collapse, $\alpha_{a,d_1}^{(b')}$

### 2.1 Original $a,b,d$ expansion

Substituting §1.2 into §1.1,

$$
\mathscr L(N)=
\sum_{\substack{a\ge1,\ b\ge1,\ d\ge1\\
d\mid a^2b,\ P^+(d)\le z\\
N/2\le a^2b\le N-2,\ N-a^2b\ {\rm prime}}}
\mu(b)\mu(d)
\qquad\textbf{[exact identity].}
$$

Load-bearing details. (i) The divisibility is $d\mid a^2b$
($d\mid m$), **not** $d\mid b$. (ii) $d$ is not declared
squarefree; $\mu(d)=0$ enforces it. Likewise $\mu(b)=0$ enforces
$b$ squarefree. (iii) Multiplicity: for fixed $m=a^2b$ in the
interval with prime complement, $(a,b)$ is unique among terms
with $\mu(b)\ne0$ (§1.2), and the $d$-sum over smooth divisors
reproduces $\rho_N(m)\in\{0,1\}$. Regrouping by $m$ therefore
recovers $\mathscr L$ term by term; the expansion creates no
cancellation, it only exposes factorisations. (iv) Ranges:
$a\le\sqrt{N-2}$, $b\le N-2$, $d\le a^2b\le N-2$; each variable is
pinned to a factor-$\le2$ window by the other two and the
interval. In Lean this is `ParityDuality.dualTriple`, with
generous finite bounds $a,b,d\le N$ (§8).

### 2.2 Gcd collapse: $d=d_1d_2$, $b=d_1b'$, and the exact coefficient

$\alpha_{a,d_1}^{(b')}$ **is defined** in the sources
(`mobius-bilinear.md` §1.1, Directive 08 §2.1) and in Lean as
`DyasMobiusBilinearExact.alphaCoeff N z a d1 bp`; there is no
absence to report. The exact equivalent coefficient, with the
$N,z$ dependence that the superscript notation suppresses made
explicit, is

$$
\boxed{\;
\alpha_{a,d_1}^{(b')}(N,z)=
\mathbf 1\bigl[a\ge1,\ d_1\ge1,\ b'\ge1,\
d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\
P_z(a)\subseteq P(d_1b'),\
N/2\le a^2d_1b'\le N-2\bigr]\;}
$$

where $P_z(a)=\{\ell\le z:\ell\mid a\}$ and $P(\cdot)$ is the set
of prime divisors. The prime condition
$\mathbf 1_{\rm prime}(N-a^2d_1b')$ and the sign $\mu(b')$ are
**outside** $\alpha$; $\alpha\in\{0,1\}$ is unsigned. Derivation
**[exact identity]**:

1. On terms with $\mu(b)\mu(d)\ne0$, $b$ and $d$ are squarefree.
   Put $d_1=\gcd(d,b)$, $d=d_1d_2$, $b=d_1b'$. Then $d_1,d_2,b'$
   are pairwise coprime ($d$ squarefree gives $(d_1,d_2)=1$;
   $b$ squarefree gives $(d_1,b')=1$; $(d_2,b')=1$ by the gcd
   definition), $d_1$ and $d_2$ are $z$-smooth (they divide $d$),
   and $d_1$ is squarefree.
2. Sign collapse:
   $\mu(b)\mu(d)=\mu(d_1)\mu(b')\cdot\mu(d_1)\mu(d_2)
   =\mu(b')\mu(d_2)$, since $\mu(d_1)^2=1$. The sign of the
   common smooth part $d_1$ disappears entirely; $d_1$ is
   **unsigned** from here on. Dropping "$d_1$ squarefree" breaks
   the identity (counterexample at $N=100$, prior DYAS)
   **[exact identity — hypothesis is essential]**.
3. Divisibility: $d\mid a^2b\iff d_1d_2\mid a^2d_1b'
   \iff d_2\mid a^2b'$. Since $(d_2,b')=1$ and $d_2$ is
   squarefree, $d_2\mid a^2b'\iff d_2\mid a$ (each prime of $d_2$
   divides $a^2$, hence $a$; distinct primes dividing $a$ have
   product dividing $a$).
4. Summing $d_2$ exactly at fixed $(a,d_1,b')$: $d_2$ ranges over
   $z$-smooth squarefree divisors of $a$ coprime to $d_1b'$, with
   weight $\mu(d_2)$, giving
   $\prod_{\ell\le z,\,\ell\mid a,\,\ell\nmid d_1b'}(1-1)$,
   which is $1$ iff $P_z(a)\subseteq P(d_1b')$ (coverage) and
   $0$ otherwise.

Hence

$$
\mathscr L(N)=\sum_{a,d_1,b'}\mu(b')\,
\alpha_{a,d_1}^{(b')}(N,z)\,
\mathbf 1_{\rm prime}(N-a^2d_1b')
\qquad\textbf{[exact identity].}
$$

$\alpha$ **depends on $b'$**, through $(d_1,b')=1$ and through
coverage. It is not a separable product $\alpha_{a,d_1}\beta_{b'}$.
Expanding $\mathbf 1_{(d_1,b')=1}=\sum_{e\mid d_1,\,e\mid b'}\mu(e)$
introduces a third variable and shifts both ranges; splitting
coverage by assigning each prime of $P_z(a)$ to $d_1$ or to $b'$
gives finitely many sub-sums with divisibility conditions on
$b'$. Any estimate quoted for separable arbitrary coefficients
must first pay this conversion **[exact identity — structural
warning]**. In Lean, `ParityDuality.dualSummed` is this sum,
`gcd_decomp` and `sign_collapse` are steps 1–2 in abstract form,
and `MobiusBilinear.gcd_sign_collapse` re-exports the latter (§8).

### 2.3 The $a=1$ reduction and $S_{\rm main}$

At $a=1$ coverage is vacuous ($P_z(1)=\varnothing$). Write
$\alpha(d_1)=\mathbf 1[d_1\ z\text{-smooth squarefree}]$ (unsigned
indicator, a different object from $\alpha_{a,d_1}^{(b')}$). Then
$\alpha_{1,d_1}^{(b')}=\alpha(d_1)\mathbf 1[(d_1,b')=1]
\mathbf 1[N/2\le d_1b'\le N-2]$ **[exact identity]**.

Grouping the full dual sum by $m=a^2d_1b'$ first, the $a>1$ part
equals $\sum_{m:\,{\rm sqpart}(m)>1}\rho_N(m)\lambda(m)$; by §1.1
$\rho_N(m)\ne0$ forces $\Omega(m)\le2$, and $a>1$ forces a squared
prime factor, so $m=r^2$ with $r>z$ prime, $a=r$, $b'=d_1=1$ in
the grouped term, $\lambda(r^2)=+1$. Hence, with
$E_{\rm square}(N)=\#\{r>z\ {\rm prime}:N/2\le r^2\le N-2,\
N-r^2\ {\rm prime}\}\ge0$,

$$
\mathscr L(N)=S^{(a=1)}_{\rm all}(N)+E_{\rm square}(N),\qquad
0\le E_{\rm square}(N)\le\sqrt N+1=o(W(N))
$$

**[exact identity + proved estimate]**, where $S^{(a=1)}_{\rm all}$
is the dual sum at $a=1$ over all $b'\ge1$. The removal of $a>1$
is **global only**: per dyadic block it is false, since $a>1$
terms cancel across blocks (signed $a>1$, $b'\le B_0$ contribution
$-0.0180W$ at $N=10^6$, $-0.0074W$ at $N=10^7$) **[numerical]**.
Retaining $a$ inside a block manufactures prime values of
$N-a^2d_1b'$ in $a$, a Bunyakovsky-hard problem the total sum
does not contain **[conjecture — open in the literature, and an
artefact here]**.

Define, for $b'\ge1$,

$$
A_{b'}=\#\{d_1:\alpha(d_1)=1,\ (d_1,b')=1,\
N/2\le b'd_1\le N-2,\ N-b'd_1\ {\rm prime}\}\ \ge0,
$$

so the $a=1$ summand at $b'$ is $\mu(b')A_{b'}$ **[exact
identity]** ($A_{b'}$ can be nonzero when $\mu(b')=0$; the term
is then $0$). The main range, tail, and dyadic blocks are

$$
S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'},\qquad
S(B)=\sum_{B<b'\le2B}\mu(b')A_{b'}\ (B=2^j),\qquad
S_{\rm tail}=\sum_{b'>B_0}\mu(b')A_{b'},
$$

$$
\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}
\qquad\textbf{[exact identity, }B_0\textbf{ convention of §0].}
$$

$b'=1$ is in $S_{\rm main}$ (it is in no dyadic block $S(2^j)$,
$j\ge0$). Terms with $b'>N$ vanish by the interval
**[exact identity; Lean `termA1_eq_zero_of_gt`]**. BIL-MAIN is
$S_{\rm main}\le-\eta W$ and BIL-TAIL is
$|S(B)|\le\delta W/\log N$ for dyadic $\sqrt N<B\le N$, with
$\eta>\delta/(2\ln2)$; together they imply MIN with
$c=\eta-\delta/(2\ln2)-o(1)$ **[proved estimate — implication
only; both inputs conjecture/open]**. Heuristically
$S_{\rm main}/W\to-C_2(1-\ln2)=-0.2025725$ and the tail density
vanishes **[heuristic]**.

## 3. Grouping by $m$: $c_{\rm main}$, $d(m)$, $M_s(T)$, $t\in\{1,r\}$

### 3.1 The $t$-split

Group pairs $(b',d_1)$ in $S_{\rm main}$ by $m=b'd_1=N-q$,
$q$ prime, $2\le q\le N/2$. On nonzero terms $\mu(b')\ne0$, so
$b'$ is squarefree; $d_1$ is squarefree and $(d_1,b')=1$; hence
**$m$ is squarefree** **[exact identity — support]**, and
non-squarefree $m$ receives coefficient $0$ from $S_{\rm main}$
regardless of primality of $N-m$.

For squarefree $m$ write the unique factorisation $m=st$ with
$s$ the $z$-smooth part (prime factors $\le z$) and $t$ the
$z$-rough part (prime factors $>z$; $t=1$ if none). A prime
factor exactly equal to $z$ (possible only if $z$ is prime)
belongs to $s$, never to $t$. Write $b'=ut$ where $u$ is the
smooth part of $b'$; then $d_1=s/u$, $u\mid s$, $(u,t)=1$,
$\mu(b')=\mu(u)\mu(t)$, and $b'\le B_0\iff u\le B_0/t$.
Conversely every $u\mid s$ with $u\le B_0/t$ gives exactly one
pair $(b',d_1)=(ut,s/u)$ satisfying all conditions. The
correspondence is a bijection, each $u$ once, no multiplicity
lost or created **[exact identity]**. Therefore, with the
truncated divisor–Möbius sum

$$
M_s(T)=\sum_{\substack{u\mid s\\ u\le T}}\mu(u)\qquad(T\in\mathbb R),
$$

$$
\boxed{\ S_{\rm main}=\sum_{q\le N/2\ {\rm prime}}c_{\rm main}(N-q),
\qquad c_{\rm main}(m)=\mu(t)\,M_s(B_0/t)\ }
$$

for squarefree $m=st$ in $[N/2,N-2]$, and $c_{\rm main}(m)=0$
otherwise **[exact identity]**. $S_{\rm main}$ is a partial
factorisation sum over non-rough $m$ only (see support below);
it is not a sub-sum of $\mathscr L$ over $m$.

### 3.2 Support: $t=1$ or $t=r$ prime, $z<r\le B_0$

**[exact identity — support]** Nonzero terms have $t\le b'\le
B_0\le\sqrt N$. If $t$ is rough composite, $t$ is a product of
two primes $>N^{1/3}$ (or a prime power, excluded by
squarefreeness), so $t>N^{2/3}>\sqrt N\ge B_0$: empty. If
$t=r$ is prime $>B_0$: empty. Hence exactly two cases survive:

| case | $m$ | $c_{\rm main}(m)$ | $d(m):=-c_{\rm main}(m)$ |
|---|---|---|---|
| $t=1$ | $m=s$ $z$-smooth squarefree | $+M_m(B_0)$ | $-M_m(B_0)$ |
| $t=r$ prime, $z<r\le B_0$ | $m=rs$, $s$ $z$-smooth sqfree, $r\nmid s$ | $-M_s(B_0/r)$ | $+M_s(B_0/r)$ |
| else | non-squarefree, rough composite $t$, or $t>B_0$ | $0$ | $0$ |

Consequences, all **[exact identity]** unless tagged:

- Rough $m$ ($s=1$, $t=m\ge N/2>B_0$ for large $N$) contributes
  $0$ to $S_{\rm main}$ and to $D$. The Goldbach/semiprime mass
  $-G+S$ of $\mathscr L$ sits entirely in $S_{\rm tail}$ (at
  $d_1=1$, $b'=m$), cancelled there by non-rough factorisations.
  The "$1$" and "$\ln2$" in $1-\ln2$ are therefore not visible
  termwise inside $S_{\rm main}$ as $G$ versus $S$.
- $s=1$ is impossible in the $t=r$ case on the interval:
  $m=r\le B_0<N/2$ for large $N$. In fact
  $s=m/r\in[N/(2B_0),(N-2)/r]$, so $s\gtrsim\sqrt N/2$ and
  $\Omega(m)\ge3$ in the $t=r$ case ($r$ plus composite $s>z$).
  Likewise $t=1$ gives $\Omega(m)\ge3$ for large $N$ (two primes
  $\le z$ multiply to $\le N^{2/3}<N/2$). Chen/Wu $D_{1,2}$
  counts ($\Omega(m)\le2$) are disjoint from $D$'s support and
  contribute exactly $0$.
- $r=B_0$ is vacuous for $B_0>2$ ($B_0$ is a power of $2$), so
  $r<B_0$ and $T=B_0/r>1$; if $r>B_0/2$ then $T<2$ and
  $M_s(T)=1$ (only $u=1$). If $r$ is just above $z$ then
  $T=B_0/r\lesssim N^{1/6}$. For $t=1$, $T=B_0\asymp\sqrt m$.
- Universal ratio: $s/T=st/B_0=m/B_0\in[N/(2B_0),(N-2)/B_0]
  \subset[\sqrt N/2,\,2\sqrt N]$ in both cases. The truncation
  is always severe ($T\ll s$); the untruncated value
  $M_s(\infty)=0$ for $s>1$ is never attained on support.
  The small parameter is $B_0/m\asymp N^{-1/2}$, not $T$ alone.
- Boundaries: $q=2$ ($m=N-2$, even) and $q=N/2$ ($m=N/2$) are
  included; $m=N-1,N$ excluded; prime factor $=z$ lies in $s$;
  $u=B_0/t$ exactly is included ($b'=B_0$ is in the main range);
  $u$ with $ut$ just above $B_0$ is a tail factorisation of the
  same $m$.

### 3.3 $D=R-T_1=-S_{\rm main}$, and $P,E$

Define the full $t=r$ and $t=1$ parts with coefficients retained:

$$
R(N)=\sum_{\substack{q\le N/2\ {\rm prime}\\ m=N-q=rs,\ z<r\le B_0\\
s\ z\text{-smooth sqfree}}}M_s(B_0/r),\qquad
T_1(N)=\sum_{\substack{q\le N/2\ {\rm prime}\\
m=N-q\ z\text{-smooth sqfree}}}M_m(B_0).
$$

Then

$$
\boxed{\ D(N):=R(N)-T_1(N)=-S_{\rm main}(N)
=\sum_{q\le N/2\ {\rm prime}}d(N-q)
=-\sum_{b'\le B_0}\mu(b')A_{b'}\ }
\qquad\textbf{[exact identity],}
$$

with $d(m)$ as in the table of §3.2. BIL-MAIN is $D\ge\eta W$;
heuristically $D/W\to C_2(1-\ln2)=0.2025725$ **[heuristic]**;
uniformly $D\ge\eta W$ is **[conjecture — OPEN, false in the
parity-twist countermodel, §9]**. From
$\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}$,
$\mathscr L=-D+S_{\rm tail}+E_{\rm square}$ **[exact identity]**:
$D$ alone is not $\mathscr L$, and no bound on $D$ alone, without
$S_{\rm tail}$, implies MIN.

Relation to Directive 05's $P,E$ **[exact identity]**: $P$ counts
the $t=r$ terms with $s_T=1$ (see §4.1), i.e.
$P=\#\{q\ {\rm prime}\le N/2:m=rs,\ z<r\le B_0,\ s\ z\text{-smooth
sqfree},\ P^-(s)>B_0/r\}\ge0$ (with $P^-(1)=+\infty$, vacuous
here by §3.2), and $E=S_{\rm main}+P$, so $S_{\rm main}=-P+E$ and
$D=P-E$. Writing $E=E_1+E_r$ with $E_1=T_1$ and
$E_r=P-R=\sum_{t=r}(\mathbf 1_{\{s_T=1\}}-M_s(B_0/r))$ gives
$P-E=R-T_1$: **$P/E$ is $R/T_1$ with $E_r$ transferred across
the minus sign**, which manufactures two separately growing
positive-looking masses. Heuristically
$P/W,E/W=a\log\log N+O(1)$ with
$a=2C_2e^{-\gamma}\rho_{\rm Dick}(3/2)\approx0.4407$, cancelling
to $0.2025725$ **[heuristic]**; hence fixed-constant positivity
$P\ge p_0W$, $E\le e_0W$, $p_0>e_0$ is heuristically false, the
quotable unconditional lower constant is $p_0=0$, and estimating
$P,E$ separately is never the cancellation-preserving route.
$R$ and $T_1$ heuristically share the $\log\log N$ coefficient
$K_1$ (with $K_1+K_r=a$, $E_r\sim K_r(\log\log N)W$) and
$R-T_1$ cancels it **[heuristic sizes; algebra exact]**.
Finite values: $D/W=0.2199$, $R/W=0.2489$, $T_1/W=0.0291$ at
$N=10^6$; $D/W=0.2452$, $R/W=0.3413$, $T_1/W=0.0961$,
$P/W=0.3486$, $E/W=0.1034$ at $N=10^7$, with $R-T_1=P-E$ exact in
integers before rounding **[numerical]**.

### 3.4 Signs and multiplicity of $d(m)$

- **[exact identity]** $d(m)$ is an integer, sign-indefinite in
  both cases: $M_s(T)$ takes both signs (§4.1), so neither $R$
  nor $T_1$ is a count; only $P$ is nonnegative. $A_{b'}\ge0$
  always; the sign in bilinear coordinates is $\mu(b')$ alone,
  $d_1$ unsigned.
- **[proved estimate — divisor bound, the baseline this file
  goes beyond]** $|d(m)|\le\#\{u\mid s:u\le B_0/t\}\le\tau(s)
  \le\tau(m)$, and $|M_s(T)|\le2^{\omega(s_T)}$ (§4.1). At
  $N=10^7$ the $t=1$ values of $M_m(B_0)$ range over
  $-3,\ldots,6$ and the $t=r$ distribution of $M_s(B_0/r)$ is
  $M=1$: 17,891 terms, $M=0$: 5,294, $M=-1$: 376 **[numerical]**.
  There is no pointwise sign theorem for $M_s(T)$ **[exact
  identity — counterexamples in §4.1]**.
- **[exact identity]** Multiplicity is one per admissible $u$:
  $d(m)$ is a signed count of factorisations $m=b'd_1$ with
  $b'\le B_0$, $d_1$ smooth squarefree, $(d_1,b')=1$, weighted
  by $-\mu(b')$. The same $m$ also has tail factorisations
  ($b'>B_0$) counted in $S_{\rm tail}$. The full $a=1$
  factorisation sum over all $b'$ at fixed squarefree $m=st$
  is $\mu(t)\sum_{u\mid s}\mu(u)=\mu(m)$ if $s=1$ ($m$ rough)
  and $0$ otherwise, i.e. $\rho_N(m)\lambda(m)$ for squarefree
  $m$; for non-squarefree $m$ it is $0$, the discrepancy from
  $\rho_N(m)\lambda(m)$ being exactly the prime-square terms
  $m=r^2$ collected in $E_{\rm square}$ (§2.3). $D$ keeps only
  the $b'\le B_0$ part of that signed count, negated.

## 4. The truncation $M_s(T)$: exact dictionary

Throughout, $s$ is squarefree (on support it is $z$-smooth
squarefree), $T>0$ real, $M_s(T)=\sum_{u\mid s,\,u\le T}\mu(u)$.
Lean's `truncatedMobiusSum s T` is the same sum for $T$ a natural
number (the $u=0$ term is $\mu(0)=0$); for real $T$ it is
`truncatedMobiusSum s ⌊T⌋` **[exact identity]**.

### 4.1 Dependence on $s_T$, values, recursion

- **[exact identity]** $M_s(T)$ depends only on
  $s_T=\prod_{p\mid s,\,p\le T}p$: a divisor $u\mid s$ with a
  prime factor $p>T$ satisfies $u\ge p>T$ and is excluded, so
  $M_s(T)=M_{s_T}(T)$, a truncated alternating sum over the
  Boolean lattice of prime divisors of $s_T$, truncated by
  *size* $u\le T$, not by rank $\omega(u)$.
- **[exact identity]** $M_s(T)=1$ if $s_T=1$ (only $u=1$);
  $M_s(T)=0$ if $s_T$ is prime ($1-1$); if $s_T$ is composite,
  $M_s(T)$ is an arbitrary small integer with no sign theorem.
  Examples, all finite checks: $s=15$, $T=5$: $M=-1$
  ($1-1-1$ over $u=1,3,5$); $s_T=3\cdot5\cdot7$, $T=35$:
  $M=1$ ($1-3+3$), so **$M=1\not\iff s_T=1$** and $P$ (§3.3) is
  not the set of all $M=1$ terms — $E$ eventually contains extra
  negative $M=1$ terms, absent up to $10^8$ only because
  $T_{\max}=B_0/z\le17.6$ there and odd $s$ needs $T\ge35$ for
  the example **[numerical]**; $s_T=2\cdot3\cdot5\cdot7\cdot11$,
  $T=50$: $M=2$, so $M_s(T)>1$ occurs and $E_r$ is not termwise
  nonnegative **[exact identity — counterexample]**.
- **[exact identity]** Recursion at $p\mid s$:
  $M_s(T)=M_{s/p}(T)-M_{s/p}(T/p)$ (divisors not divisible by
  $p$, minus $p$ times divisors of $s/p$ below $T/p$, with
  $\mu(pu)=-\mu(u)$). As a function of $T$, $M_s$ is a step
  function jumping by $\mu(u)$ at each $T=u\mid s$; $M_s(T)=1$
  for $T< $ least prime factor of $s$ (in particular $T<2$),
  and $M_s(T)=0$ for $T\ge s>1$, $M_1(T)\equiv1$.
- **[exact identity]** Perron/Mellin form, $c>0$, $T$ not a
  divisor of $s$:
  $M_s(T)=\frac1{2\pi i}\int_{(c)}\frac{T^w}{w}
  \prod_{p\mid s}(1-p^{-w})\,dw$.
  The product vanishes to order $\omega(s)$ at $w=0$; the
  truncation is the entire content, since untruncated the sum
  collapses to $\mathbf 1[s=1]$.

### 4.2 Mean over the smooth cofactor: generating identity

For odd $s$ (the main term; even $s$ is diagonal, §5) and
Dirichlet variable $\sigma$,

$$
F_T(\sigma):=\sum_{\substack{s\ {\rm odd},\ z\text{-smooth sqfree}}}
M_s(T)s^{-\sigma}=A_z^{\rm odd}(\sigma)\,U_T(\sigma),
$$

$$
A_z^{\rm odd}(\sigma)=\prod_{2<\ell\le z}(1+\ell^{-\sigma}),\qquad
U_T(\sigma)=\sum_{\substack{u\le T\\ u\ {\rm odd},\ z\text{-smooth sqfree}}}
\mu(u)\prod_{p\mid u}(p^{\sigma}+1)^{-1}
$$

**[exact identity — finite sums]**: write $s=uv$ with
$u\mid s$, $u\le T$, $v$ odd smooth squarefree coprime to $u$;
$\sum_v v^{-\sigma}=A_z^{\rm odd}(\sigma)
\prod_{p\mid u}(1+p^{-\sigma})^{-1}$; collect
$u^{-\sigma}\prod_{p\mid u}(1+p^{-\sigma})^{-1}
=\prod_{p\mid u}(p^\sigma+1)^{-1}$. Untruncated,
$U_\infty(\sigma)=1/A_z^{\rm odd}(\sigma)$, so
$F_\infty(\sigma)\equiv1$ and
$F_T(\sigma)-1=-A_z^{\rm odd}(\sigma)
\sum_{u>T}\mu(u)\prod_{p\mid u}(p^\sigma+1)^{-1}$:
**all content is the truncation $u\le T$** **[exact identity]**.
The same identity holds without the odd restriction, with
$A_z(\sigma)=\prod_{\ell\le z}(1+\ell^{-\sigma})$ and $u$ ranging
over all $z$-smooth squarefree $u\le T$ **[exact identity, same
proof]**.

Consequently the coefficient Dirichlet polynomial of $D$ on odd
$m$, with $B,z$ frozen and $z\ge2$ (so every $r>z$ is odd), is exactly

$$
\mathcal D_{B,z}(\sigma)=-F_B(\sigma)
+\sum_{z<r\le B}r^{-\sigma}F_{B/r}(\sigma)
\qquad\textbf{[exact identity],}
$$

a *finite* Dirichlet polynomial: **there is no literal pole
whose residue is $0.2025725$**. The residue language is correct
only in the scaling limit $z=N^{1/3}$, $B\asymp\sqrt N$,
$\sigma=1+w/\log N$ **[heuristic scaling; uniform pointwise form
conjecture/open]**. Specialising at $\sigma=1$ is misleading:
$F_T(1)$ is non-monotone in $T$ ($3.9223,2.9418,1.7977,1.3541,
0.4687,0.3101,0.9517,1.0995$ at $T=1,4,8,16,64,256,1024,2048$,
$z=215$) **[numerical]**, and quoting $F_T(1)$ as the size of
$R$ or $T_1$ drops both the Mellin variable and the prime
condition.

### 4.3 Smooth/rough convolution form

Every odd squarefree $m$ factors uniquely as $m=st$, $s$
$z$-smooth, $t$ $z$-rough, so with
$\beta(t)=\mathbf 1[t\ {\rm odd\ rough\ sqfree}]$ and
$\alpha_{\rm odd}$ the odd smooth-squarefree indicator,

$$
\mu^2_{\rm odd}=\alpha_{\rm odd}*\beta,\qquad
\prod_{\ell\ {\rm odd}}(1+\ell^{-\sigma})
=A_z^{\rm odd}(\sigma)\prod_{\ell>z}(1+\ell^{-\sigma})
$$

**[exact identity]**. $D$ keeps only $t=1$ and $t=r\le B_0$ from
$\beta$, with $M_s(B_0/t)$ in place of $1$ and a sign: it is a
truncated, Möbius-weighted piece of this convolution, not the
convolution itself. Expansions of the smooth indicator itself:
$\alpha=1*g$ with $g$ having Dirichlet series
$\prod_{\ell\le z}(1+\ell^{-\sigma})/\zeta(\sigma)$, and
$\alpha(d_1)=\sum_{e^2\mid d_1}\mu(e)\mathbf 1[d_1/e^2\
z\text{-smooth}]$ **[exact identities]**; truncating either
expansion leaves a remainder of unsigned size $\gg W$, because
smoothness at $z=N^{1/3}$ is a long-range condition equivalent
in strength to the original $\rho_N$ sieve **[heuristic
scaling]**. Character twist:
$\sum_{d_1}\alpha(d_1)\chi(d_1)d_1^{-\sigma}
=\prod_{\ell\le z}(1+\chi(\ell)\ell^{-\sigma})$ **[exact
identity]**; for nonprincipal $\chi$ this is $O(1)$ at
$\sigma=1$ against $\asymp\log z$ for the principal character
**[proved estimate — Mertens for characters, lit.]**, which is
Type-I equidistribution of $c_{\rm main}$ and is twist-blind
(§9).

## 5. Gcd structure, diagonal, local conditions, boundaries

### 5.1 What is coprime and what is not

**[exact identity]** On every nonzero $a=1$ term:
$(d_1,b')=1$ (by definition of $\alpha$), $d_1b'$ squarefree,
$(s,r)=1$ in the $t=r$ case, $(u,d_1)=1$ where $u=s/d_1$.
But $(d_1b',N)=1$ is **FALSE** in general. If a prime
$\ell\mid m=b'd_1$ and $\ell\mid N$ then $\ell\mid N-m=q$, so
$\ell=q$. Hence on every term with $q$ prime,

$$
\gcd(m,N)\in\{1,q\},\qquad\text{and }\gcd(m,N)=q\implies
q\mid N,\ m=N-q
$$

**[exact identity]**. Diagonal counterexample: $N=2p$,
$a=d_1=1$, $b'=p$, complement $q=p$ prime, $\alpha=1$,
$\gcd(b',N)=p\ne1$; concrete instance $N=10$, $z=2$, $b'=5$
**[exact identity — counterexample; Lean
`gcd_claim_false`, `gcd_diagonal`, `common_prime_eq_complement`,
`a1Sum_gcd_partition`]**. In the diagonal case $q$ divides
exactly one of $b',d_1$ (they are coprime and $m$ is squarefree),
and $\gcd(b',N),\gcd(d_1,N)\in\{1,q\}$ with at most one equal to
$q$. Coprime terms are exactly where a residue class
$N\bmod b'$ (or $\bmod d_1b'$) can be reduced; diagonal terms
must be removed, or assigned main term $0$, before any
fixed-residue theorem is quoted **[proved estimate — §5.3]**.

### 5.2 Diagonal and small-$q$ terms: size

**[proved estimate]** Diagonal terms are grouped by
$m=N-q$, one group per prime divisor $q\le N/2$ of $N$, at most
$\omega(N)$ groups. In the *full* $\mathscr L$ each group
contributes $\rho_N(m)\lambda(m)\in\{-1,0,1\}$, total
$O(\omega(N))=o(W)$. In $D$ (main range only) each group
contributes $d(N-q)$ with $|d|\le\tau(N-q)$, total
$O(\omega(N)\tau(N))=o(W)$; the $O(\omega(N))$ grouping does
**not** apply to $D$ alone. Even $m$ occurs only at $q=2$
($m=N-2$, always diagonal since $2\mid N$), contributing
$O(\tau(N))$ to $D$; all other terms have $m,b',d_1,s$ odd.
Numeric check of the classification: every even
$4\le N\le2000$, 127,464 nonzero $a=1$ terms, 3,802 diagonal,
grouped diagonal in $\{-1,0,1\}$ per group,
$|D_{\rm diag}(N)|\le\omega(N)$ in the full sum **[numerical]**.

**[exact identity — correction]** The claim "$q>z$ except for
diagonal terms" is false for $S_{\rm main}$/$D$ (it is also
false for $\mathscr L$, where small prime complements are
ordinary Goldbach terms). Example: $N=15032$, $m=15015=
3\cdot5\cdot7\cdot11\cdot13$, $q=17\le z=24$, $q\nmid N$,
$M_m(B_0)=M_{15015}(64)=2$, so $d(m)=-2\ne0$ with $q\le z$
non-diagonal. What is true: small-$q$ terms number at most
$\pi(z)$, each $|d(m)|\le\tau(m)$, total
$O(\pi(z)\max_{m\le N}\tau(m))=o(W)$ **[proved estimate]** —
negligible, but by counting, not by absence. Local conditions
must therefore be stated with the $q\le z$ exception:
for every prime $\ell\le z$ with $\ell\ne q$,
$m\not\equiv N\pmod\ell$ (else $\ell\mid q$); if $\ell\mid N$
and $\ell\ne q$ then $\ell\nmid m$; at $\ell=q\le z$,
$m\equiv N\pmod q$ holds trivially **[exact identity]**.
For $q>z$ this is the clean form: $m$ odd,
$m\not\equiv N\pmod\ell$ for all $\ell\le z$, and
$\ell\nmid m$ for $\ell\mid N$, $\ell\le z$. The singular
factor $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$ in $W$ and the
$\ln2$ from $m\in[N/2,N]$ are exactly this local/interval data;
a generic dyadic bilinear form does not see them **[exact
identity — structural]**.

### 5.3 Type-I main term and the $(N,d)=1$ dichotomy

For modulus $d$, $D_d(N)=\#\{p\le N/2:p\equiv N\pmod d\}$ satisfies

$$
D_d(N)=
\begin{cases}
N/(2\varphi(d)\log N)+\text{BV error averaged in }d,&(d,N)=1,\\
O(\omega(N))\ \text{exactly, no main term},&(d,N)>1,
\end{cases}
$$

**[proved estimate — Bombieri–Vinogradov, lit., for the first
line; exact identity for the second]**. The coprimality
condition for the residue $a\equiv N\pmod d$ to be reduced is
exactly $(N,d)=1$. Assigning the coprime main term to
$(N,d)>1$ moduli overcounts by $\Theta(N/\log N)$ already from
even $d$ **[proved estimate]**. BV gives: one coefficient
arbitrary (divisor-bounded), the other the interval indicator,
modulus $d\le N^{1/2}/\log^B N$ **[proved estimate, lit.]**. It
does not weight the quotient $(N-p)/d$ by $\mu$, does not reach
modulus $d>\sqrt N$ (the tail variable $b'$ itself, and the
main-range cofactor $d_1$ up to $N^{2/3}$), and does not produce
a sign. The DYAS sum needs $\mu$ on the quotient against a
smooth cofactor — the reflected correlation
$\sum_{b'}\mu(b')\mathbf 1_{\rm prime}(N-d_1b')$ — which is not
a BV consequence **[exact identity — identification]**.

## 6. Structural properties beyond the divisor bound

The divisor bound $|d(m)|\le\tau(m)$ (§3.4) is the weakest true
statement about the coefficient. The following are the
properties that actually determine $D$'s behaviour. Each is
tagged; heuristic and conjectural items must not be cited as
proved.

### 6.1 Arithmetic: smooth/rough anatomy

- **[exact identity]** Support is thin and structured: $m$
  squarefree, at most one prime factor $>z$, that factor prime
  and $\le B_0$, all other prime factors $\le z$, $m\in[N/2,N-2]$,
  $N-m$ prime. $D$ is a prime-complement correlation
  $\sum_q d(N-q)$, not a bilinear form in independent variables
  until the factorisation $m=b'd_1$ is reintroduced.
- **[exact identity]** In bilinear coordinates the $t=1/t=r$
  split is the smooth/rough split of $b'$: $R$ is minus the
  rough-$b'$ part of $S_{\rm main}$ ($b'$ has a unique prime
  factor $r>z$, since $r^2>N^{2/3}>B_0$; $\mu(b')=-\mu(u)$) and
  $T_1$ is the smooth-$b'$ part:
  $R=-\sum_{b'\le B_0,\,b'\ {\rm rough}}\mu(b')A_{b'}$,
  $T_1=\sum_{b'\le B_0,\,b'\ z\text{-smooth sqfree}}\mu(b')A_{b'}$.
- **[exact identity]** No termwise $t=1\leftrightarrow t=r$
  pairing preserving $m$ (hence $q$) exists: the supports are
  disjoint (smooth $m$ versus $m$ with a prime factor in
  $(z,B_0]$). Any pairing moves $m$, i.e. moves the prime $q$,
  or averages. A claimed combinatorial pairing that does not
  say which is false.
- **[heuristic]** Smooth-cofactor density: odd $z$-smooth
  squarefree $d_1$ at scale $x=N^{1-\vartheta}$,
  $u=\log x/\log z=3(1-\vartheta)\in[3/2,3]$, have density
  $\frac4{\pi^2}\rho_{\rm Dick}(u)$ ($4/\pi^2$ is the density
  of odd squarefree integers **[exact identity — arithmetic]**;
  the Dickman factor is the standard smooth-number input, not
  reproved here), with coprimality $(d_1,b')=1$ multiplying by
  $\prod_{p\mid b',\,p\le z}(1+1/p)^{-1}$ to leading local
  order. $\alpha(d_1)$ is not a bounded arbitrary coefficient
  and not typical smooth numbers (powers allowed, density
  $\rho_{\rm Dick}(u)$ without the squarefree correction).
- **[heuristic]** Coefficient-sum localisation: with the prime
  condition removed and a smooth weight $\Phi(m/Y)$,
  $\sum_m d(m)\Phi(m/Y)\sim\rho_{\rm Dick}(2)\frac{Y}{\log Y}
  \int\Phi$, $\rho_{\rm Dick}(2)=1-\ln2$, via
  $g(\vartheta)=\frac4{\pi^2}\rho_{\rm Dick}(3-3\vartheta)$,
  coprimality series $G(\sigma)=\frac{\pi^2}4\sigma+o(\sigma)$
  (Mertens $+$ pole cancellation $1/\zeta(1+\sigma)\sim\sigma$),
  and Mellin localisation at $\vartheta=0$:
  $-3\rho_{\rm Dick}'(3)=\rho_{\rm Dick}(2)$ by
  $u\rho_{\rm Dick}'(u)=-\rho_{\rm Dick}(u-1)$ **[exact
  identity — Dickman equation]**. The total is determined by
  $g'(0)$, i.e. by $b'=Y^{o(1)}$, in this grouping; $\vartheta$-
  binning (§6.5) is a different grouping of the same
  cancellation and neither may be quoted as the other. Numeric:
  coefficient-only $R_c-T_{1,c}$ over $m\in[N/2,N)$ is
  $0.1593\,Y/\log Y$ at $Y=10^7$ against
  $\rho_{\rm Dick}(2)/2=0.1534$ **[numerical]**.
- **[heuristic]** Restoring the prime condition multiplies by
  the singular series only after joint local averaging:
  $D\sim\frac12\mathfrak S(N)\rho_{\rm Dick}(2)N\log^{-2}N
  =C_2(1-\ln2)W(N)$ with
  $\mathfrak S(N)=2C_2\prod_{\rm odd\,\ell\mid N}(\ell-1)/(\ell-2)$
  kept whole **[exact identity — local-factor algebra:
  $\ell\mid N$ contributes $\ell/(\ell-1)$, $\ell\nmid N$
  contributes $1-(\ell-1)^{-2}$, factor $2$ is $\ell=2$]**.
  Per-pair independence — coefficient density times
  $\mathfrak S(N)/\log N$ for fixed $(b',d_1)$ — is **false**
  at $\ell\le z$: $q$ prime $>z$ forces
  $b'd_1\not\equiv N\pmod\ell$ for all $\ell\le z$, the local
  distribution of $b'd_1\bmod\ell$ is not the Goldbach local
  distribution, and the $M_s$ truncation correlates
  $\ell\le B_0/r$ with $s$ **[exact identity — obstruction to
  that model]**. $C_2$ emerges from the joint computation; in
  averaged form from $\sum_{d\ {\rm odd}}\mu(d)/\varphi(d)^2=C_2$
  in the $1/W(N)$ expansion **[exact identity — Euler product]**.
  $W$ already contains $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$ and
  not $C_2$; the two must be kept separate.

### 6.2 Truncation structure

- **[exact identity]** $F_T=A_z^{\rm odd}U_T$, $F_\infty\equiv1$
  (§4.2): the truncation $u\le T=B_0/t$ is the entire content
  of the coefficient. There is no literal pole; $0.2025725$ is
  a scaling-limit residue in variables
  $w=(\sigma-1)\log N$, $\kappa=\log T/\log z$,
  $\vartheta=\log b'/\log N$.
- **[exact identity]** Truncation scales: for $t=r$,
  $\beta=\log r/\log N\in(1/3,1/2)$,
  $\kappa=\log(B_0/r)/\log z=3(1/2-\beta)+o(1)\in[0,1/2)$;
  for $t=1$, $\kappa=3/2+o(1)$. $M_s(B_0/r)$ sees only prime
  factors of $s$ up to $B_0/r<N^{1/6}$; $M_m(B_0)$ sees all
  prime factors of the smooth $m$ but only divisors
  $u\le B_0\asymp\sqrt m$.
- **[exact identity]** Involution $u\leftrightarrow s/u$ on
  factorisations of fixed $m=st$: $b'=ut\leftrightarrow
  b''=(s/u)t$, with $\mu(b'')/\mu(b')=\mu(s)$ (since
  $\mu(s/u)/\mu(u)=\mu(s)$ for squarefree $s$), and
  $b'\le B_0\iff u\le B_0/t$, $b''\le B_0\iff u\ge m/B_0$.
  So the involution pairs main with tail except in the overlap
  band $m/B_0\le u\le B_0/t$, nonempty only when $mt\le B_0^2$
  (possible for $t=1$, $m$ near $N/2$, $B_0$ near $\sqrt N$),
  where it pairs main with main. There is no sign symmetry:
  the sign ratio is $\mu(s)$, not $-1$. Prior shorthand
  "involution maps main to tail" is exact only outside the
  overlap band.
- **[exact identity]** Sign transfer $\mu(b')=\mu(m)\mu(d_1)$
  on squarefree $m$: moving the sign to the cofactor exhibits
  $\mu(m)$, the parity observable itself. No symmetrisation
  removes $\mu$ from both sides; $b'\leftrightarrow d_1$
  symmetry is broken three ways — sign $\mu(b')$ versus
  unsigned $\alpha(d_1)$, cutoff $b'\le B_0$ versus smoothness
  $P^+(d_1)\le z$, and coprimality.
- **[exact identity]** Cutoff increments: for general cutoff
  $B$, defining $D(B),R(B),T_1(B),P(B),E(B)$ by the same
  formulas, all identities of §3 hold for every $B$, and
  $D(B)-D(B-1)=-\mu(B)A_B$ for integer $B$ (a single
  $\vartheta=1/2$ boundary term). Canonical parameters:
  $B=\sqrt N e^{-\tau}$, $\tau\in[0,\ln2)$ for the dyadic
  $B_0$; $\vartheta\in[0,1/2]$; $\kappa$ as above.
- **[heuristic]** $D(B)$ is $o(W)$-stable in $\tau$ while
  $P(B),E(B),R(B),T_1(B)$ each move by $\Theta(W)$ (threshold
  $P^-(s)>B/r$ and truncation $M_m(B)$ shift by a constant
  factor in $T$). At $N=10^7$, $B=c\sqrt N$,
  $c\in\{1/2,5/8,3/4,7/8,1\}$: $D/W\in[0.240,0.259]$ while
  $P/W\in[0.316,0.396]$, $E/W\in[0.071,0.146]$ **[numerical]**.
  Uniform $\sup_\tau|D(\sqrt Ne^{-\tau})-D(\sqrt N)|=o(W)$ at
  fixed $N$ is **[conjecture — OPEN, BIL-MAIN strength in
  aggregate]**; it must not be assumed when $c_B=B_0/\sqrt N$
  is frozen. State main-range claims for $D(B)$ with $\tau$
  explicit, or averaged over $\tau$ with a smooth cutoff in
  $\vartheta$; never for $P(B_0),E(B_0)$ at the dyadic point
  alone.

### 6.3 Prime-complement reflection

- **[exact identity]** Reflection $q=N-m$ maps the coefficient
  support $m\in[N/2,N-2]$ to primes $q\in[2,N/2]$. It is not a
  symmetry of $D$: the $m$-side carries smooth/rough
  factorisation structure at scale $N$, the $q$-side carries
  primality at scale $\le N/2$, and $d(m)$ has no counterpart
  coefficient at $q$. Vaughan/Heath–Brown structure of
  $\Lambda(q)$ exists on the $q$-side but using it
  reintroduces pieces overshooting by $N^{1/6}\log N$
  ($j=2$) to $N^{1/2}\log N$ ($j=k$, every $k$) in
  $\Lambda$-normalisation **[heuristic scaling from proved
  inputs]**; generic $a_m=\mathbf 1[N-m\ {\rm prime}]$ has no
  such structure, and treating $D$ as a generic bilinear form
  in arbitrary bounded coefficients loses the local conditions
  of §5.2, the singular factor, and the $\ln2$ interval factor.
- **[exact identity]** Local conditions (§5.2) in reflection
  form: $q>z$ prime forces $m$ odd, $m\not\equiv N\pmod\ell$
  ($\ell\le z$), $\ell\nmid m$ ($\ell\mid N$, $\ell\le z$);
  $q=2$ is the unique even-$m$ term; $q\le z$ non-diagonal
  terms exist but total $o(W)$ **[proved estimate]**.
- **[proved estimate]** Correlation form sign loss:
  $S_{\rm main}=\langle c_{\rm main},a\rangle$,
  $a_m=\mathbf 1[N-m\ {\rm prime}]$, $\|a\|^2=\pi(N/2)$;
  Cauchy–Schwarz and the large sieve bound $|\cdot|$ by
  $L^2$ norms that are identical for the parity-twisted
  coefficient sequence, so they supply averaged
  equidistribution, never the fixed-$N$ sign. Quantified:
  $\|c_{\rm main}\|^2=0.62\,N/\log N$ at $N=10^7$, Cauchy gives
  $|S_{\rm main}|\le7.13W$, overshoot factor $\approx35$
  against margin $0.20W$ **[numerical]**, growing
  $\asymp\log N$ **[heuristic]**. Dispersion over $b'$ squares
  the $\mu$ signs away at the Cauchy step and needs residue
  $N\bmod b'$ growing with weights $\rho(q)\mu(q)$-type grouped
  by modulus $q=b'd_1$, not well-factorable; BFI $4/7$,
  Maynard $3/5$, Pascadi $66/107$ levels require fixed residue
  and well-factorable weights and do not apply as stated
  **[proved estimate — lit. hypotheses; inapplicability exact
  identification]**. Kloosterman-fraction saving $N^{1/20}$
  proved, $N^{1/12}$ reported unrefereed, against $N^{1/6}$
  needed already at Heath–Brown $j=2$ **[proved estimate,
  lit. / reported]**.
- **[exact identity]** No algebraic reciprocity analogue: the
  prime constraint is the linear equation $q+b'd_1=N$; there is
  no norm form and no Jacobi symbol. The only quadratic
  structure, $a^2$ in $\lambda(m)=\sum_{a^2b=m}\mu(b)$, is
  artefactual in the main range ($a>1$ mass cancels across
  main/tail, §2.3); the Gauss-sum character $(m/q)$ appears
  only after summing $a$ over a complete residue system that
  the exact sum does not contain. Contrast Friedlander–Iwaniec
  axiom (B) for $a^2+b^4$, proved via $\mathbb Z[i]$ norms and
  quadratic reciprocity; axiom (B) for $a_m=\mathbf 1[N-m\
  {\rm prime}]$ at fixed $N$ is **[conjecture — OPEN,
  equivalent-to-MIN strength in aggregate]**.

### 6.4 Gcd structure beyond $(d_1,b')=1$

- **[exact identity]** $\gcd(m,N)\in\{1,q\}$ with diagonal
  $q\mid N$ (§5.1); $(d_1b',N)=1$ is false; diagonal grouped
  $O(\omega(N))$ in $\mathscr L$, $O(\omega(N)\tau(N))$ in $D$,
  both $o(W)$ **[proved estimate]**.
- **[exact identity]** Coverage $P_z(a)\subseteq P(d_1b')$ is
  the gcd-collapse remnant of $d\mid a^2b$; at $a=1$ it is
  vacuous, which is why $D$'s coefficient has no coverage
  condition. Any $a$-retained variant of $D$ must carry it;
  dropping it changes the sum.
- **[exact identity]** Coprimality local factor: $(d_1,b')=1$
  with $d_1$ smooth contributes
  $\prod_{p\mid b',\,p\le z}(1+1/p)^{-1}$ to the cofactor
  density **[heuristic leading term]** and the Dirichlet
  series $G(\sigma)=\prod_{2<p\le z}(1-p^{-\sigma}/(p+1))
  \prod_{p>z}(1-p^{-1-\sigma})$ **[exact identity — Euler
  product]**, whose zero of order one at $\sigma=0$ with slope
  $\pi^2/4$ is the mechanism behind $\rho_{\rm Dick}(2)$ in
  §6.1. Expanding $(d_1,b')=1$ by Möbius over
  $e\mid\gcd(d_1,b')$ is exact but moves the difficulty to a
  trilinear sum **[exact identity]**.
- **[proved estimate]** BV dichotomy (§5.3): coprime moduli
  carry the main term $N/(2\varphi(d)\log N)$, non-coprime
  moduli carry none; confusing the two overcounts by
  $\Theta(N/\log N)$. This is the only arbitrary-coefficient
  statement available (§9), and it is Type-I.

### 6.5 Scale grouping

- **[exact identity]** Rough $b'$ requires $b'\ge r>z$, i.e.
  $\vartheta=\log b'/\log N>1/3$. For $\vartheta<1/3$ only
  $T_1$ (smooth $b'$) contributes to $D$, with sign
  $-\mu(b')A_{b'}$; for $\vartheta\in[1/3,1/2]$ both $R$ and
  $T_1$ contribute. The pairing is scale-wise in $\vartheta$,
  never termwise in $m$ (§6.1).
- **[numerical]** $\vartheta$-bins at $N=10^7$ (width $0.05$,
  contributions to $D=R-T_1$ grouped by $b'$): $D/W$ per bin
  is $-0.0915$ on $[0,.05)$ (the $b'=1$ bin), $+0.04$ to
  $+0.05$ on $[.05,.35)$, $+0.01$ to $+0.02$ on $[.35,.50)$;
  in the last three bins $R/W$ and $T_1/W$ are separately
  $0.05$–$0.14$ and cancel to the bin value; unsigned mass per
  bin grows from $0.0915W$ to $0.4052W$ at $[.40,.45)$.
  Small-$b'$ values $A_{b'}/W$ at $N=10^7$: $b'=1$: $0.0915$,
  $3$: $0.0477$, $7$: $0.0286$, $11$: $0.0222$, $13$: $0.0201$,
  even $b'$: $0$ up to diagonal. The $b'=1$ term alone is
  $-0.0915W$ in $D$, cancelled by $b'\ge3$ smooth terms before
  any rough term enters.
- **[heuristic]** Signed density: $S(N^\vartheta)
  =f(\vartheta)W\ln2/\log N+o(W/\log N)$ with $f<0$
  substantial on $(0,1/2)$, $f\approx0$ on $(1/2,1]$,
  $\int_0^1f=-0.2025725$; equivalently $D$'s bin density
  $f_D=-f$ on $[0,1/2]$ integrates to $C_2(1-\ln2)$. No closed
  form for $f$ or $f_D$ is derived in the sources; $f$ is the
  local-factor/Dickman-model density calibrated by its
  integral, and using it as a main term requires fixing it by
  that model, not existentially (existential $M_B$ depending
  on $S(B)$ is MIN restated). Per-dyadic formulae are
  meaningful only for $\vartheta$ bounded away from $0$;
  $B=O(1)$ blocks are $\asymp N/\log N=W\log N$ before
  cancellation across blocks, handled cumulatively.
- **[heuristic + numerical]** Unsigned mass: per dyadic block
  $\Theta(W\log N)$ for $\vartheta$ bounded away from $0,1$;
  total unsigned main mass $0.93W$ at $N=10^6$, $1.66W$ at
  $10^7$, $\approx2.8W$ at $10^8$ **[numerical]**, consistent
  with $\asymp W\sqrt{\log N}$ growth from
  $\vartheta\to1/2$ blocks where $\alpha(d_1)$ density is
  $\asymp(\log N)^{-1/2}$ **[heuristic]**. The cancellation
  factor required therefore grows slowly with $N$; $D\ge\eta W$
  is not a fixed constant-factor problem. Majority of signed
  mass is at $\vartheta<1/3$ ($b'\le N^{1/3}$ gives $-0.1740W$
  of $S_{\rm main}/W=-0.2452$ at $N=10^7$) **[numerical]**,
  outside any balanced Type-II window. Bounding either inner
  sum absolutely is fatal: cancellation is joint in
  $(b',d_1)$ **[exact identity — identification]**.
- **[heuristic]** $P,E,R,T_1$ sizes: $P/W,E/W
  =a\log\log N+O(1)$, $a\approx0.4407$; $R/W,T_1/W$ share
  coefficient $K_1<a$; $D/W\to0.2025725$. At $\sim10^8$,
  sampled $\inf P/W\approx0.174<\sup E/W\approx0.314$ across
  $N$: uniform fixed-constant separation fails across sampled
  $N$ at fixed scale already **[numerical]**, before asymptotic
  growth. Finite-$N$ drift of $D/W$ is $\approx0.709/\log N$
  above the limit **[heuristic]**. Linear sieve at BV level
  has lower constant $f(2\theta)=0$ for prime detection
  ($\theta\le1$, even under Elliott–Halberstam) and upper
  constant $F(1)=2e^\gamma\approx3.562$ **[proved estimate,
  lit.]**; known sieve constants give
  ${\rm LB}(P)-{\rm UB}(E)\le0$, and closing the gap needs
  Harman Type-II input for $a_m=\mathbf 1[N-m\ {\rm prime}]$
  in $\vartheta\in[1/3,1/2]$ at fixed $N$ **[conjecture —
  OPEN]**.
- **[conjecture — derivable route, not proved]** Averaged
  BIL-MAIN: $\frac2X\sum_{X\le N\le2X,\,N\ {\rm even}}
  S_{\rm main}(N)/W(N)\to-C_2(1-\ln2)$, by large sieve +
  Siegel–Walfisz + pair counting, modulo one unexecuted
  principal-term lemma (smooth-squarefree density, coprimality
  local factors, $\mu$ pole cancellation uniform in the
  singular-series modulus). It permits an exceptional set
  containing any specified $N$ and must not be cited toward
  uniform BIL-MAIN/MIN without a sup-deviation transfer, which
  is equivalent-to-MIN strength. Variance form ($1-o(1)$
  proportion) is open.

## 7. What $D$ is not: three misreadings excluded by the dictionary

- **[exact identity]** $D\ne G-S$ and $D\ne-\mathscr L$:
  $\mathscr L=-D+S_{\rm tail}+E_{\rm square}$ (§3.3). The rough
  prime/semiprime mass $-G+S$ is in the tail; $D$'s support
  ($\Omega(m)\ge3$, §3.2) is disjoint from it.
- **[exact identity]** $D$ is not a count and $R,T_1$ are not
  counts: $M_s(T)$ is sign-indefinite (§4.1). Only $P\ge0$,
  $A_{b'}\ge0$, $E_{\rm square}\ge0$ are counts. Positivity
  arguments must go through $P$ and pay the $E_r$ transfer
  (§3.3), whose fixed-constant form is heuristically false.
- **[exact identity]** $D$'s coefficient is not separable and
  not arbitrary: $\alpha_{1,d_1}^{(b')}$ couples $d_1,b'$
  through coprimality and the interval (§2.2), $d_1$ is
  unsigned smooth-squarefree, the sign is $\mu(b')$ alone.
  Replacing $\mu(b')$ by $1$ makes the corresponding block
  $\gg N/\log N$ **[proved estimate — BV, §9]**; replacing the
  $d_1$-indicator by $\lambda(d_1)$ or $\mu(b')$ by
  $\lambda(b')$ is a different statement, false in the
  countermodel form of §9.

## 8. Lean dictionary: what is formalised, what is absent

Modules read: `PosTheorem.lean` (85 lines),
`BilinearClosure.lean`, `MobiusBilinear.lean`,
`ParityDuality.lean`. Core Lean 4.36, no Mathlib, rationals for
$W,\log N$ as abstract positive sequences. Headline theorems
depend only on `[propext, Classical.choice, Quot.sound]` or
subsets; no `sorry`/`admit`/`native_decide` **[exact identity —
library state as read]**.

| Text object | Lean | Status |
|---|---|---|
| $\mu,\lambda$, primality, rough/smooth tests | `ParityDuality.mu`, `liouville`, `isPrimeB`, `roughB`, `smoothB`, `primeFactors`, `ind` | definitions **[exact identity]**; `mu n=0` if $n=0$ or factor list not `Nodup`, else `liouville n` |
| $\mathscr L$ | `ParityDuality.scriptL N z` (sum over $p\le N/2$), `scriptLM` ($m$-form) | definitions; `scriptL=scriptLM` checked at $N=30$ only **[numerical]** |
| $a,b,d$ expansion §2.1 | `ParityDuality.dualTriple` | definition; `dualTriple=scriptL` at $N=30$ **[numerical]**; general identity conditional: `scriptLM_eq_dualTriple_of_expansions` assumes the two pointwise expansions as hypotheses |
| gcd collapse §2.2 | `ParityDuality.gcd_decomp`, `sign_collapse`; `MobiusBilinear.gcd_sign_collapse` | **[exact identity — proved generally]** in abstract form (coprime-multiplicative $\mu'$, $\mu'(d_1)^2=1$) |
| $\alpha_{a,d_1}^{(b')}$ | `DyasMobiusBilinearExact.alphaCoeff N z a d1 bp` | definition, exactly §2.2 including coverage `(primeFactors a).all (fun l => z < l ∨ l ∣ d1*bp)` and interval `N/2 ≤ a*a*(d1*bp) ≤ N-2` (natural-number subtraction/division; correct on the stated ranges) |
| $a=1$ dual sum, blocks | `dualSummed`; `MobiusBilinearExact.bilinearBlock` ($B<b'\le2B$), `bilinearBlockA` ($a$-retained, comparison only); `BilinearClosure.termA1`, `block`, `a1Sum`, `mainDyadic`, `tailDyadic` | definitions **[exact identity]**; `dyadic_partition`, `a1Sum_eq_main_add_tail`, `termA1_eq_zero_of_gt` **[exact identity — proved generally]**; `mainDyadic N z J` $=b'\le2^J$ for every $J$ (see §0 convention warning) |
| $E_{\rm square}$ | `BilinearClosure.eSquare` | definition (weight $\rho(r^2)\lambda(r^2)$ kept explicit); `eSquare_natAbs_le`: $\lvert E_{\rm square}\rvert\le\sqrt N+1$ **[proved estimate — kernel-checked]**; $E_{\rm square}\ge0$ and $=o(W)$ are text/analytic, the latter an explicit hypothesis `herr` |
| $\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}$ | `BilinearClosure.scriptL_decomposition` | **[exact identity — proved given hypothesis]** `hdual : scriptL N z = a1Sum N z + eSquare N z`; `hdual` itself is text-proved and finite-checked ($N=30,50,100$ `#eval`; $N\le2000$ numeric suite), **not** proved in general in Lean |
| gcd diagonal §5.1 | `BilinearClosure.gcd_claim_false` ($N=10$), `gcd_diagonal` ($N=2p$), `common_prime_eq_complement`, `a1Sum_gcd_partition` | **[exact identity — proved generally]**; partition is at $b'$-level for the $a=1$ sum |
| $M_s(T)$ | `PosTheorem.truncatedMobiusSum s T` ($T$ natural) | definition; `truncatedMobiusSum_checks`: $M_1(5)=1$, $M_3(5)=0$, $M_{15}(5)=-1$, $M_{15}(3)=0$ **[numerical — finite checks]** |
| $P,E$ bounds; BIL-MAIN/TAIL | `PosTheorem.PosBounds`, `bilmain_of_pos`, `min_of_pos_tail_square`; `BilinearClosure.BilMain`, `BilTail`, `min_of_bil_closure`, `quantitative_of_bil_closure`; `MobiusBilinearExact.BilinearMainBound`, `BilinearTailEstimate`, `BilinearTailBound`, `min_of_bilinear_main_tail`, `quantitative_of_bilinear` | **[proved estimate — conditional implications only]**; all analytic bounds are explicit OPEN hypotheses over abstract sequences, never asserted; constants packaged as $\tau+\varepsilon<\eta$, rational form $\eta>\frac{50}{69}\delta$ via `ln2_rat_bounds` |
| generic bilinear interface | `DyasMobiusBilinear.bilinearSum`, `mobiusBilinear`, `MobiusBilinearEstimate` | superseded: does **not** encode $\alpha_{a,d_1}^{(b')}$, the $a=1$ reduction, or dyadic blocks; must not be cited for $D$ |
| $D,R,T_1,P,E,c_{\rm main},d(m)$, $t$-split | — | **absent from Lean**: no definitions, no theorem $D=R-T_1=-S_{\rm main}$, no $c_{\rm main}(m)=\mu(t)M_s(B_0/t)$ formalisation in the modules read. These are text-proved **[exact identity]** here and in Directives 04–06; formalising them is archive work, and finite checks must not be upgraded silently |

## 9. Frozen obstructions: parity twist and arbitrary weights

- **[exact identity — abstract countermodel]** Type-I data
  (congruence sums $\sum_{d\mid m}a_m$, $d\le N^\theta$, any
  $\theta\le1$, including BV/EH/GEH remainder inputs,
  nonnegativity, split identities) are compatible with
  $G'=0$, $S'=0.9152W$, $\mathscr L'/W=+0.9152=2C_2\ln2$, and
  with the opposite twist $\mathscr L'/W=-1.3203$. In the
  countermodel the main-range mass is positive, so
  **BIL-MAIN ($D\ge\eta W$) is FALSE there**; any proof of
  BIL-MAIN from inputs satisfied by the countermodel proves it
  there, contradiction. A valid proof must name a
  parity-sensitive input false in the countermodel:
  Friedlander–Iwaniec axiom (B) / Harman Type-II / dispersion
  with the actual signed weights / spectral negative moment,
  for $a_m=\mathbf 1[N-m\ {\rm prime}]$ at fixed $N$ — all
  **[conjecture — OPEN, equivalent-to-MIN strength in
  aggregate]**. The literal twist $(1+\lambda(m))a_m$ matching
  actual remainders is itself an open Chowla-type correlation
  **[heuristic]**; the proved statement is about deduction
  from the Type-I axioms. BIL-TAIL alone is twist-compatible
  (tail density $\approx0$ in both models) **[heuristic]**:
  genuine Type-II, non-circular, insufficient alone.
  GRH/EH do not close the gap (Type-I ceiling $0.9152$)
  **[proved estimate — abstract class]**.
- **[proved estimate — counterexamples]** Arbitrary
  divisor-bounded weights are FALSE as usually misstated.
  (T1) No main term: $\alpha_u=\mathbf 1[u\ {\rm prime}]$,
  $\beta_v=1$, $U=N^{1/3}$ gives $T_N\gg N/\log^2N$ by BV,
  exceeding $\delta W/\log N$ by $\gg\log N/\log\log N$.
  Likewise the DYAS block with $\mu(b')$ replaced by $1$ is
  $\gg N/\log N$: the sign is essential.
  (T3) Endpoint/$N$-encoding: $v=1$,
  $\alpha_u=\mathbf 1[N-u\ {\rm prime}]$ gives
  $T_N=\pi(N/2)+O(1)\sim N/(2\log N)$ by PNT.
  (T2) Mean-only main term: $\alpha=\mu$, $\beta=\lambda$
  gives $\mu(u)\lambda(v)=\lambda(uv)$ on support, a
  parity-weighted prime-complement count of heuristic size
  $c(\vartheta)W/\log N$, $c(\vartheta)\ne0$ **[heuristic
  literally; exact identity — false in the abstract
  countermodel]**. The true main term sees local structure of
  the coefficients, not only their means.
  (T4) Balanced ranges with correct full local-factor main
  term: not disproved, **[conjecture — OPEN]**, main term not
  closed-form (requires local densities of
  $w_m=\sum_{u\mid m}\alpha_u\beta_{m/u}$ at every prime),
  strictly stronger than DYAS needs; defining the main term
  existentially makes it circular. **No arbitrary-weights
  claim is made in this file**, except the BV one-sided form
  of §5.3 **[proved estimate, lit., at stated hypotheses]**.
- **[exact identity — circularity list]** Circular if
  unlabelled: FI(B)/Harman Type-II for $a^{(N)}$ quoted as
  known; dispersion at residue $a=N$ with weights
  $\rho(q)\mu(q)$ quoted under fixed-residue well-factorable
  theorems; averaged Chowla/Lichtman/nilsequence bounds
  applied at fixed $N$ without transfer; $M_B$ chosen
  existentially or depending on $S(B)$; $P$ or $E$ asymptotics
  with $o(W)$ error assumed; $\sup_\tau$ cutoff stability
  assumed (§6.2); per-pair prime independence (§6.1).

## 10. Classification ledger

| Statement | Class |
|---|---|
| $\mathscr L=S-G$; interval $m\in[N/2,N-2]$, $q\in[2,N/2]$ | exact identity |
| $\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$; $\lambda(m)=\sum_{a^2b=m}\mu(b)$ (unique nonzero term) | exact identity |
| $a,b,d$ expansion, $d\mid a^2b$ | exact identity |
| gcd collapse $d=d_1d_2$, $b=d_1b'$, sign $\mu(b)\mu(d)=\mu(b')\mu(d_2)$, coverage $P_z(a)\subseteq P(d_1b')$ | exact identity (Lean: abstract form proved; full sum text-proved, finite-checked) |
| $\alpha_{a,d_1}^{(b')}$ defined (§2.2), unsigned, $b'$-dependent, non-separable | exact identity (definition) |
| $a>1$ global removal, $E_{\rm square}\ge0$, $\le\sqrt N+1$ | exact identity + proved estimate |
| $a>1$ per-block removal | false; signed block values numerical |
| $S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'}$, $A_{b'}\ge0$, sign $\mu(b')$ only | exact identity |
| $t$-split $c_{\rm main}(m)=\mu(t)M_s(B_0/t)$, bijection $u\mid s$, $u\le B_0/t$ | exact identity (absent from Lean) |
| Support $t\in\{1,r\}$, $z<r\le B_0$; rough $m$ coefficient $0$; $\Omega(m)\ge3$ on support | exact identity |
| $D=R-T_1=-S_{\rm main}=P-E$, $d(m)$ table, $E_r=P-R$ transfer | exact identity (absent from Lean) |
| $\lvert d(m)\rvert\le\tau(m)$ | proved estimate (divisor bound) |
| $M_s(T)$ depends on $s_T$; $s_T=1\Rightarrow1$, prime $\Rightarrow0$, composite arbitrary; $M=1\not\iff s_T=1$; $M>1$ occurs | exact identity + counterexamples |
| $M_s$ recursion, step function, Perron form | exact identity |
| $F_T=A_z^{\rm odd}U_T$, $F_\infty\equiv1$, $\mathcal D_{B,z}$ finite polynomial, no literal pole | exact identity |
| $\mu^2_{\rm odd}=\alpha_{\rm odd}*\beta$; $\alpha$ expansions; character twist product | exact identity |
| Nonprincipal character product $O(1)$ at $\sigma=1$ | proved estimate (lit.) |
| $\gcd(m,N)\in\{1,q\}$; $(d_1b',N)=1$ false; diagonal $N=2p$, $N=10$ | exact identity + counterexample (Lean proved) |
| Diagonal $O(\omega(N))$ in $\mathscr L$, $O(\omega(N)\tau(N))$ in $D$, $o(W)$ | proved estimate |
| Small-$q$ ($q\le z$) non-diagonal terms exist ($N=15032$ example), total $o(W)$ | exact identity (counterexample) + proved estimate |
| Local conditions $m\not\equiv N\pmod\ell$, $\ell\nmid m$ for $\ell\mid N$ ($\ell\ne q$) | exact identity |
| BV dichotomy $(N,d)=1$ vs $>1$; BV one-sided arbitrary coefficient | proved estimate (lit.) |
| Smooth-cofactor density $\frac4{\pi^2}\rho_{\rm Dick}(u)$, coprimality factor | heuristic |
| Coefficient sum $\sim\rho_{\rm Dick}(2)Y\log^{-1}Y\int\Phi$; Mellin localisation at $\vartheta=0$ | heuristic |
| $D\sim C_2(1-\ln2)W$ pointwise; $\mathfrak S(N)$ kept whole | heuristic |
| Per-pair prime independence at $\ell\le z$ | false (exact obstruction) |
| Involution $u\leftrightarrow s/u$, sign ratio $\mu(s)$, overlap band $mt\le B_0^2$ | exact identity |
| $D(B)$ $\tau$-stability $o(W)$; $P,E,R,T_1$ move $\Theta(W)$ | heuristic; values at $N=10^7$ numerical; uniform form conjecture/open |
| No termwise $t=1\leftrightarrow t=r$ pairing; smooth/rough $b'$ split; $\vartheta<1/3$ only $T_1$ | exact identity |
| $\vartheta$-bin values, $A_{b'}/W$ small $b'$, unsigned main mass $0.93W/1.66W/2.8W$ | numerical |
| Signed density $f(\vartheta)$, $\int f=-0.2025725$, $f\approx0$ on $(1/2,1]$; no closed form | heuristic |
| $P/W,E/W=a\log\log N+O(1)$, $a\approx0.4407$; fixed $p_0>e_0$ false; $p_0=0$ quotable | heuristic; $p_0>0$ conjecture/open |
| Linear sieve $f=0$, $F(1)=2e^\gamma$; LB$(P)-$UB$(E)\le0$ | proved estimate (lit.) |
| Cauchy/large-sieve/dispersion sign loss; overshoot $\approx35$ at $10^7$, $\asymp\log N$ | proved estimate (identification) + numerical + heuristic |
| Kloosterman saving $1/20$ proved, $1/12$ reported, $1/6$ needed | proved estimate (lit.) / reported |
| AVG-MAIN averaged asymptotic | conjecture (derivable route, principal lemma unexecuted); no MIN consequence |
| BIL-MAIN $D\ge\eta W$ uniform; BIL-TAIL per-block | conjecture — OPEN; implication to MIN/QG proved estimate |
| BIL-MAIN in parity-twist countermodel ($\mathscr L'/W=+0.9152$) | false (exact identity — abstract countermodel) |
| Arbitrary weights (T1) no main term, (T3) endpoint/$N$-encoding | false (proved estimate — BV/PNT counterexamples) |
| Arbitrary weights (T2) mean-only main term | false in countermodel; heuristic literally |
| Arbitrary weights (T4) balanced full local main term | conjecture — OPEN, stronger than needed, not closed-form |
| MIN $\mathscr L\le-cW$; separation; Goldbach | conjecture — OPEN, NOT proved |

## Verdict restated

The exact coefficient of $D=R-T_1=-S_{\rm main}$ is
$d(m)=+M_s(B_0/r)$ for $m=rs$, $z<r\le B_0$ prime, $s$
$z$-smooth squarefree; $d(m)=-M_m(B_0)$ for $m$ $z$-smooth
squarefree; $d(m)=0$ otherwise — derived without loss from
$\mathscr L=\sum_{a,b,d}\mu(b)\mu(d)$ ($d\mid a^2b$) by the gcd
collapse $d=d_1d_2$, $b=d_1b'$, sign collapse to $\mu(b')$,
exact $d_2$-summation giving coverage
$P_z(a)\subseteq P(d_1b')$ in the defined coefficient
$\alpha_{a,d_1}^{(b')}$, global $a>1$ removal to
$E_{\rm square}=O(\sqrt N)$, main-range cutoff $b'\le B_0$
(dyadic convention named in §0), and grouping by $m=b'd_1$
giving the bijection $u\mid s$, $u\le B_0/t$ and the truncation
$M_s(B_0/t)$. Beyond the divisor bound, $D$ is determined by:
thin smooth/rough support disjoint from $-G+S$; truncation as
the entire content ($F_\infty\equiv1$, no literal pole);
prime-complement reflection with local conditions, diagonal
$\gcd(m,N)\in\{1,q\}$, and small-$q$ terms totalling $o(W)$;
gcd/coprimality local factors whose zero at $\sigma=0$ produces
$\rho_{\rm Dick}(2)$; and scale grouping in
$\vartheta=\log b'/\log N$ with smooth-only contribution below
$1/3$ and bin-wise $R/T_1$ cancellation above it. None of this
supplies the parity-sensitive uniform input: **MIN is OPEN,
BIL-MAIN is OPEN literally and FALSE in the parity-twist
countermodel, arbitrary weights are FALSE in their stated
forms, and Goldbach/separation remain unproved. Stop; no
manufactured constant.**
