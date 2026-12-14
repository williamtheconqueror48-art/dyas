# DYAS Directive 11, Parts A/B/C — exact kernel, arcs, weakest sufficient exponential-sum target

Inputs read: `directive09.md`, `directive09-A-coefficients.md`,
`bilinear-closure.md`. This fragment audits a circle-method proposal
of the shape: define a kernel $c_N(m)$, prove
$\sum_m c_N(m)e(\alpha m)\ll N/\log^A N$, and extract $S_{\rm main}$
or $\mathscr L$ by pairing against the prime exponential sum.
$e(x)=e^{2\pi ix}$ throughout.

**Frozen status preserved.** MIN and BIL-MAIN are OPEN. The parity
twist is valid: Type-I data at any level are compatible with
$\mathscr L'/W=+0.9152$, $G'=0$, so BIL-MAIN is FALSE in the abstract
twist countermodel and any proof needs a parity-sensitive input false
there. US2 as originally stated is falsified; US2$''$ is conditional
and unexecuted; AVG/PROP/DENS are unproved and in any case have the
wrong quantifier for uniform even $N$. Goldbach is NOT proved.
Labels: PROVED / DERIVABLE (standard method, adaptation not executed
here) / CONDITIONAL / HEURISTIC / OPEN / FALSE / EQUIVALENT-TO-MIN.
Nothing below upgrades a heuristic or a standard-method expectation
to PROVED.

**Verdict in advance.**

1. There are four different exact kernels — complete, $a=1$, main
   ($b'\le B_0$), tail — with four different prime pairings. A proposal
   that does not use $B_0$ has not defined the main kernel; inserting
   or deleting the cutoff $b'\le B_0$ afterwards changes the pairing
   by $S_{\rm tail}$, whose one-sided aggregate bound is OPEN.
   Equivalence must be proved before any substitute kernel is used.
2. Major arcs defined by $|\alpha-a/q|\le q^{-2}$ are not a
   dissection: they cover the whole torus, overlap, and have width
   $\gg 1/N$. A rigorous dissection needs a denominator cap and
   radius $O(P/(qN))$ (or Farey radii), reduced rationals, and
   uniformity over even $N$ including the $N$-dependence of local
   factors.
3. The target $\sup_{\alpha\in\mathfrak m}|\hat c_N(\alpha)|
   \ll N/\log^A N$ is **neither necessary nor sufficient** for the
   circle application, for every fixed $A$. Absolute-value pairing
   loses a factor $\asymp\sqrt N\log^{3/2-A}$ against $W(N)$.
   Mean-square, a.e., and averaged-$N$ variants are distinct
   quantifiers, each either insufficient at natural scale or
   heuristically false at the strength that would suffice.
4. The weakest sufficient target inside this route, granting a major
   arc evaluation and a one-sided tail bound, is a one-sided bound
   on the minor-arc integral itself. Modulo those grants it is also
   necessary, hence EQUIVALENT-TO-MIN in aggregate. The circle
   formulation repackages the parity content; it does not reduce it.

## A. Exact kernels

### A.1 Conventions

$N$ is even and large,
$$
z=\lfloor N^{1/3}\rfloor,\qquad
B_0=2^J\le\sqrt N<2^{J+1},\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
$$
$C_2=0.6601618\ldots$, $\rho_N(m)=\mathbf 1[P^-(m)>z]$,
$\lambda(m)=(-1)^{\Omega(m)}$, $\mu$ Möbius. The interval is
$I_N=[N/2,N-2]$; $m\in I_N$ iff $q:=N-m$ satisfies $2\le q\le N/2$.
$m=N-1,N$ are excluded; $m=N/2$ ($q=N/2$) and $m=N-2$ ($q=2$) are
included. A prime factor exactly equal to $z$ (possible only if $z$
is prime) belongs to the $z$-smooth part, never to the rough part.
$B_0$ is the Directive 04/05/06 dyadic convention; Directive 08's
crossing-block convention differs by the block $B_0<b'\le2B_0$ and
must not be mixed with it silently [PROVED — convention audit,
Directive 09-A §0].

For squarefree $m$ write uniquely $m=st$ with $s$ the $z$-smooth part
and $t$ the $z$-rough part ($t=1$ if none), and
$M_s(T)=\sum_{u\mid s,\,u\le T}\mu(u)$.

### A.2 The four kernels and their pairings

Each kernel $c$ below is a function of $m$ alone, supported on $I_N$,
and its prime pairing is $\sum_m c(m)\mathbf 1[N-m\text{ prime}]$.

**(i) Complete kernel** [PROVED identity].
$$
k_N^{\rm comp}(m)=\mathbf 1_{I_N}(m)\,\rho_N(m)\lambda(m),\qquad
\sum_m k_N^{\rm comp}(m)\mathbf 1[N-m\text{ prime}]=\mathscr L(N)=S(N)-G(N).
$$
Support: $m$ $z$-rough, hence $\Omega(m)\le2$ on $I_N$; coefficient
$-1$ if $m$ is prime, $+1$ if $\Omega(m)=2$ (including $m=r^2$,
$r>z$ prime), $0$ otherwise. No $B_0$ occurs. This kernel *is* the
Goldbach/semiprime signed count; nothing has been dualised.

**(ii) $a=1$ kernel** [PROVED identity]. Grouping the $a=1$ dual sum
$\sum_{b',d_1}\mu(b')\alpha(d_1)\mathbf 1[(d_1,b')=1]
\mathbf 1_{I_N}(b'd_1)\mathbf 1[N-b'd_1\text{ prime}]$ by $m=b'd_1$,
where $\alpha(d_1)=\mathbf 1[d_1\ z\text{-smooth squarefree}]$:
nonzero terms force $m$ squarefree, and for squarefree $m=st$ the
factorisations are $b'=ut$, $d_1=s/u$, $u\mid s$, each exactly once,
giving coefficient $\mu(t)\sum_{u\mid s}\mu(u)$. Hence
$$
c_N^{a=1}(m)=\mathbf 1_{I_N}(m)\,\mathbf 1[s=1]\,\mu(m)
\quad(m\text{ squarefree}),\qquad c_N^{a=1}(m)=0\ (m\text{ non-squarefree}),
$$
i.e. $c_N^{a=1}=k_N^{\rm comp}-\mathbf 1[m=r^2,\ r>z\text{ prime}]$ on
$I_N$, and
$$
\sum_m c_N^{a=1}(m)\mathbf 1[N-m\text{ prime}]
=\mathscr L(N)-E_{\rm square}(N),\qquad
0\le E_{\rm square}(N)\le\sqrt N+1=o(W).
$$
The $a>1$ removal is global only: per dyadic block it is FALSE
($a>1$ terms cancel across blocks; Directive 09-A §2.3). No $B_0$
occurs. Equivalence of this pairing to MIN modulo $o(W)$ is PROVED;
equivalence to $S_{\rm main}$ is FALSE as stated — the difference is
$S_{\rm tail}$, see (iv).

**(iii) Main kernel** [PROVED identity]. Restricting the $a=1$ sum to
$b'\le B_0$ before grouping, the factorisations of squarefree $m=st$
that survive are $u\mid s$ with $u\le B_0/t$, each once, so
$$
\boxed{\ c_N^{\rm main}(m)=\mathbf 1_{I_N}(m)\,\mu(t)\,M_s(B_0/t)\ }
\qquad(m=st\text{ squarefree}),\qquad c_N^{\rm main}(m)=0
\ \text{otherwise,}
$$
$$
S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'}
=\sum_m c_N^{\rm main}(m)\mathbf 1[N-m\text{ prime}],\qquad
A_{b'}=\#\{d_1:\alpha(d_1)=1,(d_1,b')=1,b'd_1\in I_N,
N-b'd_1\text{ prime}\}\ge0.
$$
Support [PROVED]: nonzero terms have $t\le b'\le B_0\le\sqrt N$; rough
composite $t$ gives $t>N^{2/3}>B_0$, so exactly two cases survive:

| case | $m$ | $c_N^{\rm main}(m)$ | $d(m):=-c_N^{\rm main}(m)$ |
|---|---|---|---|
| $t=1$ | $m=s$ $z$-smooth squarefree | $+M_m(B_0)$ | $-M_m(B_0)$ |
| $t=r$ prime, $z<r\le B_0$ | $m=rs$, $s$ $z$-smooth sqfree, $r\nmid s$ | $-M_s(B_0/r)$ | $+M_s(B_0/r)$ |
| else | non-squarefree, rough composite $t$, or $t>B_0$ | $0$ | $0$ |

Consequences [PROVED unless tagged]. Rough $m$ ($s=1$, $t=m\ge N/2>B_0$)
contributes $0$: the Goldbach/semiprime mass $-G+S$ sits entirely in
the tail, and $\Omega(m)\ge3$ on main support for large $N$, disjoint
from Chen-type $\Omega(m)\le2$ counts. In bilinear coordinates the
sign is $\mu(b')$ alone and $d_1$ is unsigned; after grouping the
sign is $\mu(t)$ times the signed multiplicity $M_s(B_0/t)$, which
takes both signs, satisfies $|M_s(T)|\le\tau(s)$, and obeys no
pointwise sign theorem ($M_{15}(5)=-1$, $M_{105}(35)=1$ with
$s_T\ne1$, so $M_s(T)=1\not\iff s_T=1$). Multiplicity is one per
admissible $u\mid s$; $M_s$ is a signed count of factorisations, not
an indicator. Boundaries: $u=B_0/t$ exactly is included ($b'=B_0$ is
main); $r=B_0$ is vacuous for $B_0>2$; if $r>B_0/2$ then $B_0/r<2$ and
$M_s(B_0/r)=1$; the involution $u\leftrightarrow s/u$ pairs main with
tail except in the overlap band $mt\le B_0^2$, where it pairs main
with main at sign ratio $\mu(s)$ — any blanket "main $\leftrightarrow$
tail" claim is FALSE. Gcd structure: on prime-complement terms
$\gcd(m,N)\in\{1,q\}$; $(d_1b',N)=1$ is FALSE ($N=2p$, $b'=p$, $d_1=1$
diagonal); diagonal terms total $O(\omega(N)\tau(N))=o(W)$ in the
main pairing, even $m$ occurs only at $q=2$, and small-$q$
($q\le z$) non-diagonal terms exist but total $o(W)$ by counting
(Directive 09-A §5). Heuristically $S_{\rm main}/W\to-C_2(1-\ln2)
=-0.2025725$ [HEURISTIC]; $S_{\rm main}\le-\eta W$ uniformly is
BIL-MAIN [OPEN, FALSE in the twist].

**(iv) Tail kernel** [PROVED identity].
$c_N^{\rm tail}:=c_N^{a=1}-c_N^{\rm main}$, i.e. for squarefree $m=st$,
$$
c_N^{\rm tail}(m)=\mathbf 1_{I_N}(m)\,\mu(t)
\sum_{\substack{u\mid s\\ u>B_0/t}}\mu(u),\qquad
S_{\rm tail}=\sum_m c_N^{\rm tail}(m)\mathbf 1[N-m\text{ prime}],
$$
and $\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}$ exactly.
Tail support includes all rough $m$ ($c_N^{\rm tail}(m)=\mu(m)$ there)
and the complementary factorisations of non-rough $m$. The needed
input is one-sided and aggregate, $S_{\rm tail}\le\tau W$ with
$\tau$ below the main constant (R09 tail clause); per-block
$|S(B)|\le\delta W/\log N$ (BIL-TAIL) is strictly stronger. Both are
OPEN; heuristically $S_{\rm tail}=o(W)$ [HEURISTIC]. No bound on
$S_{\rm main}$ alone implies MIN without this clause [PROVED logic].

**$D=P-E=R-T_1$** [PROVED identities]. With $d=-c_N^{\rm main}$,
$D=\sum_m d(m)\mathbf 1[N-m\text{ prime}]=-S_{\rm main}$;
$R$ is the $t=r$ part $\sum M_s(B_0/r)$, $T_1$ the $t=1$ part
$\sum M_m(B_0)$, so $D=R-T_1$ with $R,T_1$ sign-indefinite (not
counts). $P$ counts $t=r$ terms with $s_T=1$ ($T=B_0/r$, i.e.
$P^-(s)>B_0/r$), $P\ge0$, and $E:=P-D=P+S_{\rm main}$, so $D=P-E$.
$P/E$ is $R/T_1$ with the $E_r=P-R$ piece transferred across the
minus sign; heuristically $P/W,E/W\sim0.4407\log\log N$ cancelling to
$0.2025725$, so fixed-constant separation $P\ge p_0W$, $E\le e_0W$,
$p_0>e_0$, is heuristically FALSE and estimating $P,E$ separately is
never the cancellation-preserving route [HEURISTIC, Directive 05/09].
A kernel that drops the multiplicity $M_s$ (setting it to $1$ on
support) has pairing of $P$-type, not $D$; that substitution is
FALSE.

### A.3 The unused-$B_0$ audit

A proposal in which $B_0$ never appears is incomplete in one of two
ways, and the distinction is load-bearing:

- If the kernel is $k_N^{\rm comp}$ or $c_N^{a=1}$, the pairing is
  $\mathscr L$ or $\mathscr L-E_{\rm square}$ [PROVED], so the target
  is MIN directly — but then there is no main/tail decomposition, no
  bilinear structure, and the kernel's support contains the primes
  $m\in I_N$ themselves with coefficient $-1$. Its exponential sum
  contains a prime exponential sum as a constituent; a minor-arc
  bound for it is at least as hard as the corresponding prime bound
  plus a semiprime bound, and the pairing is a prime–prime
  correlation. This is binary Goldbach restated, not a reduction.
- If the kernel is intended to be $c_N^{\rm main}$, then $B_0$ must
  appear in the definition, in the exact form $M_s(B_0/t)$ with the
  dyadic convention fixed. Inserting the cutoff into a $B_0$-free
  kernel, or deleting it from $c_N^{\rm main}$, changes the pairing
  by $S_{\rm tail}$ [PROVED identity], whose required one-sided bound
  is OPEN. There is no silent cutoff: equivalence of the substitute
  pairing to $S_{\rm main}$ up to $o(W)$, uniformly over even $N$,
  must be proved first, and that equivalence is itself
  tail-strength. Likewise changing $B_0$ to another cutoff
  $B\asymp\sqrt N$ changes $S_{\rm main}$ by a boundary block;
  uniform $o(W)$-stability in the cutoff is OPEN (BIL-MAIN strength
  in aggregate, Directive 09-A §6.2), however plausible heuristically.
  The same applies to smoothing: replacing $\mathbf 1_{I_N}$ by a
  taper $\Phi(m/N)$, or the sharp $b'\le B_0$ by a smooth cutoff in
  $\vartheta=\log b'/\log N$, defines a different kernel whose
  pairing differs by a weighted main sum; equivalence is a theorem
  to prove, not a convention. ($\Phi\equiv1$ on $[1/2,1]$ is exact
  and harmless; any genuine taper is not.)

### A.4 Candidate meanings of "$c_N$" and which make sense

| candidate | pairing | verdict |
|---|---|---|
| $c_N^{\rm main}$ (or $d=-c_N^{\rm main}$) | $S_{\rm main}$ (or $D$) | The only candidate addressing BIL-MAIN. Exponential-sum study is a legitimate reformulation; §C shows the minor-arc integral is EQUIVALENT-TO-MIN modulo major arcs + tail. |
| $k_N^{\rm comp}$ | $\mathscr L=S-G$ | Exact but tautological; contains prime sum; no structure gained. |
| $c_N^{a=1}$ | $\mathscr L-E_{\rm square}$ | Exact, $B_0$-free, equivalent to MIN modulo $o(W)$ [PROVED]; kernel is rough-squarefree $\mu(m)$, prime+semiprime support; no bilinear gain. Claiming it *is* $S_{\rm main}$ is FALSE. |
| $c_N^{\rm tail}$ | $S_{\rm tail}$ | Legitimate separate target; needed bound is one-sided aggregate; absolute $o(W)$ is stronger than R09 requires. |
| $\mu(m)\mathbf 1_{I_N}$, $\lambda(m)\mathbf 1_{I_N}$ | Möbius/Liouville–prime correlations | Different correlations (Chowla-type); equivalence to MIN FALSE/unproved; parity twist distinguishes them. |
| $\rho_N(m)\mathbf 1_{I_N}$ | $G+S$ | Positive count $\sim(1+\ln2)C_2W$ heuristically; carries no sign. FALSE as substitute. |
| $\gamma_B(m)=\sum_{d\mid m,\,d\le B}\mu(d)$ | truncated-divisor correlation | Support mismatch: $\gamma_B(m)=1$ for prime $m>B$ in $I_N$ where $c_N^{\rm main}(m)=0$; smoothness and coprimality of the cofactor dropped. Equivalence FALSE. |
| bilinear $\kappa_N(b',d_1)=\mu(b')\alpha(d_1)\mathbf 1[(d_1,b')=1]\mathbf 1_{I_N}(b'd_1)$ | $S_{\rm main}$ after grouping | Not a function of $m$; an exponential sum in $m$ exists only after grouping to $c_N^{\rm main}$ with multiplicity $M_s(B_0/t)$ retained. Dropping $M_s$ gives $P$-type pairing, FALSE substitute. |
| smoothed/tapered variants | weighted main sum | Different kernel; equivalence OPEN until proved, uniformly in even $N$. |

Two further substitutions are not automatic. Replacing
$\mathbf 1[N-m\text{ prime}]$ by $\Lambda(N-m)$ rescales the pairing
by $\approx\log N$ only heuristically: $\log q$ varies over
$q\in[2,N/2]$, and equivalence at $o(W\log N)$ uniformly in even $N$
requires distribution input for the correlation itself [OPEN as a
substitution; the $\Lambda$-pairing is a different, if parallel,
target]. Replacing the prime indicator by a Vaughan/Heath–Brown
decomposition reintroduces pieces overshooting by $N^{1/6}\log N$ to
$N^{1/2}\log N$ in $\Lambda$-normalisation [HEURISTIC scaling from
proved inputs, Directive 09-A §6.3].

## B. Major and minor arcs, rigorously

### B.1 Circle identity

With $\hat c(\alpha)=\sum_m c(m)e(\alpha m)$ for any kernel above and
$\hat P(\alpha)=\sum_{2\le q\le N/2}\mathbf 1[q\text{ prime}]e(\alpha q)$,
$$
\sum_m c(m)\mathbf 1[N-m\text{ prime}]
=\int_0^1\hat c(\alpha)\hat P(\alpha)e(-N\alpha)\,d\alpha
\qquad\textbf{[PROVED — orthogonality].}
$$
Parseval: $\int_0^1|\hat c|^2=\sum_m|c(m)|^2$ and
$\int_0^1|\hat P|^2=\pi(N/2)\sim N/(2\log N)$ [PROVED, PNT]. The
target size is $W(N)\asymp N/\log^2N$ up to the singular factor
$\prod_{\ell\mid N}(\ell-1)/(\ell-2)\ge1$, which can be
$\asymp\log\log N$ for primorial $N$; uniformity over even $N$ means
constants independent of $N$, $\omega(N)$, and the prime divisors of
$N$, with errors $o(W(N))$, not $o(N/\log^2N)$ with $N$-dependent
constants. (An error $O(N/\log^{2+A}N)$ is $o(W)$ uniformly since
$W\ge N/\log^2N$ [PROVED]; a main term must track the singular factor
exactly.)

### B.2 A rigorous dissection

Fix $B\ge1$ (to be chosen, possibly depending on a target exponent
$A$; see §C.2 for quantifier order) and put $P=(\log N)^B$. For
$q\le P$, $(a,q)=1$, define on the torus $\mathbb R/\mathbb Z$
$$
\mathfrak M(a/q)=\{\alpha:\|\alpha-a/q\|\le P/(qN)\},\qquad
\mathfrak M=\bigcup_{q\le P}\bigcup_{\substack{a\bmod q\\(a,q)=1}}
\mathfrak M(a/q),\qquad \mathfrak m=[0,1)\setminus\mathfrak M,
$$
$\|\cdot\|$ denoting torus distance (arcs wrap at $0\sim1$; $a=0,q=1$
is the central arc). Then [PROVED]: distinct reduced centres satisfy
$\|a/q-a'/q'\|\ge1/(qq')\ge P^{-2}$, while the sum of two radii is at
most $2P/N$; since $2P^3<N$ for large $N$, the arcs
$\mathfrak M(a/q)$ are pairwise disjoint. Their total measure is at
most $\sum_{q\le P}\varphi(q)\cdot2P/(qN)\le2P^2/N$. Reduced
rationals are essential: non-reduced $a/q$ duplicate centres already
present at smaller denominator, destroy disjointness, and corrupt
any singular-series bookkeeping. The denominator cap and the radius
scale are both essential and play different roles: $q\le P$ is where
Siegel–Walfisz-type prime major-arc formulae are available
(ineffectively), and radius $P/(qN)$ is the scale on which
$\beta=\alpha-a/q$ satisfies $|\beta|N\le P/q$, so the continuous
transform $\int_{I_N}e(\beta x)dx$ has not yet oscillated away.

Alternatives trade one difficulty for another and none evades §C:
Farey arcs with $q\le N^\theta$ and radii $\asymp1/(qN^{1-\theta})$
shrink the minor arcs but require major-arc evaluation at
denominators where Siegel–Walfisz fails, local factors involve prime
divisors of $q$ above $z$, and uniformity in $N\bmod q$ becomes a
Bombieri–Vinogradov-average question rather than a pointwise one
[DERIVABLE obstruction identification]. The choice must be stated;
"major arcs" without $(P,\text{radius})$ is not a definition.

### B.3 Why $|\alpha-a/q|\le q^{-2}$ is not a dissection [FALSE]

Three independent failures. (i) *Coverage*: with $q$ unbounded, the
arc at $a/q=0/1$ has radius $1$ and covers the torus; with $q\le Q$,
Dirichlet approximation gives every $\alpha$ a reduced $a/q$,
$q\le Q$, with $|\alpha-a/q|\le1/(qQ)\le q^{-2}$, so every $\alpha$
is "major" and the minor arcs are empty. (ii) *Overlap*: even with
$q\le P$, radii $q^{-2}$ give total measure
$\sum_{q\le P}\varphi(q)2q^{-2}\asymp\log P>1$, so overlaps are
unavoidable and centres are non-unique; a major-arc sum over such
arcs double-counts. (iii) *Width*: radius $q^{-2}$ at small $q$ is
$\gg1/N$, so $\beta N\gg1$ on most of the arc and neither
$\hat P(a/q+\beta)$ nor $\hat c(a/q+\beta)$ is approximated by its
central value times a continuous transform; the "arc" contains many
full oscillations of the length-$N$ sums. Any argument that defines
major arcs by $|\alpha-a/q|\le q^{-2}$ and then estimates a minor-arc
supremum has an empty or ill-defined minor set. The correct radius
is $O(P/(qN))$ as in §B.2 (or Farey radii), differing from $q^{-2}$
by a factor $\asymp qP/N\ll1$.

### B.4 What a major-arc evaluation must actually prove

Granting the dissection of §B.2, the major contribution is
$I_{\mathfrak M}=\int_{\mathfrak M}\hat c\,\hat P\,e(-N\alpha)d\alpha$
with $c=c_N^{\rm main}$. A usable evaluation has the form
$I_{\mathfrak M}=-\kappa W(N)+o(W(N))$ uniformly over even $N$, with
$\kappa=C_2(1-\ln2)$ the heuristic constant [HEURISTIC value; the
evaluation itself is not established in the cited files and must not
be assumed]. Proving it requires all of the following, none of which
is a formality:

- *Local factors of $c$.* For each reduced $a/q$, $q\le P$, an
  asymptotic $\hat c(a/q+\beta)=\mathfrak C_N(a/q)V_N(\beta)+$ error,
  where $V_N$ is a continuous transform of the coefficient density
  (mean of $c_N^{\rm main}$ on $I_N$ heuristically
  $-(1-\ln2)/\log N$ per integer [HEURISTIC, Directive 09-A §6.1])
  and $\mathfrak C_N(a/q)$ is the local density of the kernel modulo
  $q$. $\mathfrak C_N(a/q)$ is not automatically $\mu(q)/\varphi(q)$:
  the kernel has $z$-smooth cofactor, coprimality $(d_1,b')=1$,
  truncation $M_s(B_0/t)$, and interval $I_N$, all of which bias
  residue classes mod $q$. Summed over $a\bmod q$ against
  $\hat P$'s factor $\mu(q)/\varphi(q)$ and the phase $e(-Na/q)$, the
  local factors must reproduce the singular series, including the
  factor $2$ at $\ell=2$ and $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$;
  the $q=1$ arc alone gives only about half the heuristic main term,
  the rest coming from $q>1$ arcs collectively [HEURISTIC
  identification]. Truncation at $q\le P$ needs tail decay of the
  summed local coefficients, uniformly in $N$.
- *$N$-dependence.* $\mathfrak C_N(a/q)$ depends on $N\bmod q$, on
  which primes divide $N$ (the $\ell\mid N$ local factor), and
  through $z,B_0,I_N$ on $N$ itself. For even $q$, $(a,q)=1$ forces
  $a$ odd and $e(-Na/q)$ depends on $N/2\bmod q$; the $q=2$ arc is
  genuinely different for even $N$ (odd support of $c$ and of primes
  $q>2$ makes $\hat c(1/2)\approx-\hat c(0)$,
  $\hat P(1/2)\approx-\hat P(0)$ heuristically). Replacing
  $\mathfrak C_N$ by an $N$-independent coefficient without an error
  bound is FALSE as a step. Diagonal terms ($q\mid N$ in the pairing,
  §A.2) are $o(W)$ and negligible, but the $\ell\mid N$ congruence
  bias of *all* $m$ is exactly the singular factor in $W$ and is not
  negligible; confusing the two is an error.
- *Width versus derivative.* Trivial continuity,
  $|d\hat c/d\alpha|\le2\pi\sum_m m|c(m)|\le2\pi N\sum_m|c(m)|$,
  does not control $\hat c$ across radius $P/(qN)$ at the required
  accuracy, because the unsigned mass $\sum_m|c_N^{\rm main}(m)|$ is
  much larger than the signed mass $|\sum_m c_N^{\rm main}(m)|
  \asymp N/\log N$ heuristically. The major formula must come from
  the arithmetic structure (smooth cofactor sums in arithmetic
  progressions), i.e. Type-I input. That is consistent with the
  twist: major arcs are Type-I data and are preserved in the twist
  countermodel, so a major evaluation, even if proved, cannot by
  itself yield the sign [PROVED abstract logic, Directive 09 §D].

## C. Weakest sufficient exponential-sum target

Write $I_{\mathfrak m}=\int_{\mathfrak m}\hat c\,\hat P\,e(-N\alpha)
d\alpha$, $c=c_N^{\rm main}$, so $S_{\rm main}=I_{\mathfrak M}+
I_{\mathfrak m}$ [PROVED, §B.1–B.2].

### C.1 The sup bound $N/\log^A N$ is not sufficient, for any fixed $A$

Suppose $\sup_{\alpha\in\mathfrak m}|\hat c(\alpha)|
\ll_A N/\log^A N$. The only conclusions available from this bound
plus standard prime-sum estimates are absolute-value pairings, and
they miss $W$ by a power of $N$:
$$
|I_{\mathfrak m}|\le\sup_{\mathfrak m}|\hat c|
\int_{\mathfrak m}|\hat P|
\le\sup_{\mathfrak m}|\hat c|\,\|\hat P\|_2
\ll_A\frac{N}{\log^A N}\Bigl(\frac{N}{2\log N}\Bigr)^{1/2},
\qquad
\frac{N^{3/2}\log^{-A-1/2}N}{W(N)}\asymp
\sqrt N\log^{3/2-A}N\to\infty
$$
for every fixed $A$ [PROVED algebra from Parseval + PNT]. No choice
of fixed $A$ closes the gap; the loss is $\sqrt N$, not logarithmic.
This is the binary-circle obstruction: main term $N/\log^2N$ against
$L^2$ masses $\asymp N/\log N$ on each side.

That the sup bound *as a standalone hypothesis* cannot imply
$I_{\mathfrak m}=o(W)$ is shown by an abstract countermodel
[PROVED, modulo standard prime inputs labelled DERIVABLE]. Let
$F(\alpha)=\overline{\hat P(\alpha)}e(N\alpha)\mathbf 1_{\mathfrak m}
(\alpha)$. Then $\sup_{\mathfrak m}|F|=\sup_{\mathfrak m}|\hat P|
\ll N/\log^{A'}N$ for any prescribed $A'$ provided $B$ in §B.2 is
chosen large enough (Vinogradov minor-arc bound, standard
[DERIVABLE/lit.]); $\int|F|^2=\int_{\mathfrak m}|\hat P|^2
\sim N/(2\log N)$ (total Parseval mass minus major-arc mass
$o(N/\log N)$ by the standard prime major-arc formula
[DERIVABLE/lit.]); yet the pairing is
$\int F\hat P e(-N\alpha)=\int_{\mathfrak m}|\hat P|^2
\sim N/(2\log N)\gg W$. So sup bound + natural-scale $L^2$ bound +
standard prime estimates are jointly compatible with a minor pairing
larger than $W$ by a factor $\asymp\log N$. $F$ is not claimed to be
the transform of the literal kernel; the point is logical: any proof
that $I_{\mathfrak m}$ is small must use phase structure of
$\hat c_N^{\rm main}$ beyond its supremum and $L^2$ norm — and that
phase structure, paired against $\hat P$, is the original
correlation. A pointwise bound that *would* suffice via $L^1$
pairing is $\sup_{\mathfrak m}|\hat c|
=o(\sqrt N\log^{-3/2}N)$ [PROVED algebra as above], near
square-root cancellation; §C.2 shows it is heuristically FALSE just
outside the major arcs.

### C.2 The sup bound is also mis-stated at $\alpha=0$ and at arc boundaries

$\sup_{\alpha\in[0,1)}|\hat c(\alpha)|\ll N/\log^A N$ with $A>1$ is
heuristically FALSE: $\hat c(0)=\sum_{m\in I_N}c_N^{\rm main}(m)
\sim-\tfrac12(1-\ln2)N/\log N$ [HEURISTIC, coefficient-sum
localisation, Directive 09-A §6.1; DERIVABLE in principle from
smooth-number counts, not proved in the cited files]. The bound must
exclude major arcs and/or subtract a major-arc main term; as a
statement about all $\alpha$ it contradicts the proposal's own main
term. Quantifier order matters at the boundary: just outside the
central arc, at $\beta=(k+\tfrac12)/N$ with $k\asymp P=(\log N)^B$,
the continuous transform has magnitude $\asymp N/\log^{B+1}N$
[CONDITIONAL on the §B.4 major formula], so
$\sup_{\mathfrak m}|\hat c|\ll N/\log^A N$ with $A>B+1$ is
heuristically FALSE for fixed $B$. The correct quantifier shape is
$\forall A\ \exists B(A)$ (major arcs widen with $A$), with constants
independent of $N$, $a$, $q$, $\alpha$, and $\omega(N)$; a proposal
fixing $B$ first and claiming all $A$ has the quantifiers backwards.
Whether $\sup_{\mathfrak m}|\hat c_N^{\rm main}|\ll_A N/\log^A N$
holds for the literal kernel, with $B=B(A)$, is OPEN in the cited
files (it is a Type-I-flavoured statement about smooth-cofactor
exponential sums, plausibly DERIVABLE with work, but no proof is in
hand) — and by §C.1 proving it would not advance MIN.

### C.3 Mean-square, a.e., and averaged-$N$ variants are different statements

- *Mean-square.* $\int_{\mathfrak m}|\hat c|^2$ at natural scale is
  $\sum_m|c(m)|^2$ minus major mass. Cauchy–Schwarz pairing gives
  $|I_{\mathfrak m}|\le(\int_{\mathfrak m}|\hat c|^2)^{1/2}
  (N/(2\log N))^{1/2}(1+o(1))$, so absolute-value sufficiency needs
  $\int_{\mathfrak m}|\hat c|^2=o(N/\log^3N)$ [PROVED algebra]. But
  $\sum_m|c_N^{\rm main}(m)|^2$ is heuristically $\gg N\log\log N/
  \log N$ (already the $|c|=1$ support with $P^-(s)>B_0/r$, counted
  without the prime condition) and major arcs capture only
  $O(N/\log^2N)$ of $L^2$ mass under the §B.4 formula, so
  $\int_{\mathfrak m}|\hat c|^2\ll N/\log^A N$ is heuristically FALSE
  for $A\ge1$ [HEURISTIC/CONDITIONAL]. At the natural scale
  $\int_{\mathfrak m}|\hat c|^2\ll N/\log N$ it is insufficient by the
  §C.1 countermodel, which has exactly that $L^2$ size and pairing
  $\sim N/(2\log N)$ [PROVED abstract]. Mean-square control is
  phase-blind and cannot yield the sign.
- *Almost-everywhere.* $|\hat c(\alpha)|\ll N/\log^A N$ for a.e.
  $\alpha$ is near-trivial and insufficient: by Chebyshev and
  $\sum_m|c(m)|^2\le\sum_{m\le N}\tau(m)^2\ll N\log^3N$ [DERIVABLE,
  standard divisor moment], the exceptional set has measure
  $\ll\log^{2A+3}N/N$, yet the major arcs (measure $\le2P^2/N$) lie
  inside such an exceptional set and carry pairing $\asymp W$.
  An a.e. bound says nothing about where the pairing mass sits.
- *Averaged $N$.* Bounds on $X^{-1}\sum_{X\le N\le2X,\,N\text{ even}}
  I_{\mathfrak m}(N)$, or on the proportion of even $N$ with
  $S_{\rm main}(N)\le-\eta W(N)$, are AVG/PROP/DENS-type statements:
  unproved in the frozen context (US2$''$ is conditional and aimed
  at AVG only), and logically weaker than the uniform statement —
  an exceptional set of density zero, or a single bad $N$ in
  $[X,2X]$, is compatible with any averaged bound [PROVED logic].
  Moreover $c_N$ depends on $N$ through $z$, $B_0$, and $I_N$, so an
  averaged exponential sum $X^{-1}\sum_N\hat c_N(\alpha)$ is not the
  transform of a fixed sequence, and $\alpha$ fixed versus
  $\alpha$ at distance $\asymp1/N$ from $a/q$ are different regimes
  as $N$ varies. Averaged cancellation does not imply fixed-$N$
  cancellation; positive density does not imply uniform.

Pointwise-in-$\alpha$, mean-square-in-$\alpha$, a.e.-in-$\alpha$,
and averaged-in-$N$ are four distinct quantifier patterns. None
implies another at the strengths relevant here, and none, at natural
scale, implies $I_{\mathfrak m}=o(W)$.

### C.4 Weakest sufficient target, and necessity

Grant two inputs, both currently unproved in the required uniform
form: (MAJ) $I_{\mathfrak M}=-\kappa W+o(W)$ uniformly over even $N$
(§B.4), and (TAIL) $S_{\rm tail}\le\tau W$ with fixed $\tau<\kappa$
(R09 tail clause, OPEN). Then [PROVED algebra]:
$$
I_{\mathfrak m}\le\delta W\ \text{for some fixed }\delta<\kappa-\tau
\ \Longrightarrow\
S_{\rm main}\le-(\kappa-\delta)W+o(W)
\ \Longrightarrow\
\mathscr L\le-(\kappa-\delta-\tau)W+o(W),
$$
i.e. MIN with any $c<\kappa-\delta-\tau$. Conversely, if
$S_{\rm main}\le-\eta W$ and (MAJ) holds, then
$I_{\mathfrak m}\le(\kappa-\eta)W+o(W)$. Hence, modulo (MAJ) and
(TAIL), the one-sided minor-integral bound
$\limsup I_{\mathfrak m}/W<\kappa-\tau$ is **necessary and
sufficient** for this route: it is the weakest sufficient target the
circle formulation admits, and absolute $I_{\mathfrak m}=o(W)$ is
strictly stronger than necessary. In particular the sup bound of
§C.1 is not necessary: $I_{\mathfrak m}$ is one scalar per $N$, and
in function space a spike of height $N$ on an interval of width
$N^{-2}$ inside $\mathfrak m$ violates every sup bound while
contributing $o(1)$ to the pairing [PROVED abstract]; for the
literal kernel, truth of the sup bound is a separate OPEN question
whose answer does not decide MIN either way.

The minor-integral bound is parity-sensitive: in the twist
countermodel the Type-I major data are preserved while the total
changes from $\mathscr L/W\to-0.2025725$ heuristically to
$\mathscr L'/W=+0.9152$, so the minor pairing must change by
$\asymp W$ [PROVED abstract logic from Directive 09 §D, conditional
on (MAJ) being Type-I]. Any proof of $I_{\mathfrak m}\le\delta W$
using only Type-I input, sup bounds, $L^2$ bounds, or other
phase-blind estimates would apply in the twist and contradict it.
The missing input is unchanged from Directive 09: a fixed-$N$,
parity-sensitive bilinear estimate (FI(B)/Harman Type-II/dispersion
with the actual signed weights) for $\mu(b')$ against the unsigned
smooth-squarefree cofactor with prime complement — OPEN, and
EQUIVALENT-TO-MIN in aggregate modulo tail.

### C.5 Summary of labels

| statement | status |
|---|---|
| Four kernels, pairings, $D=P-E=R-T_1$, support/sign/multiplicity | PROVED identities |
| $B_0$-free kernel $=$ main kernel; silent cutoff insertion/deletion | FALSE (difference $S_{\rm tail}$, bound OPEN) |
| Substitute kernels ($\mu,\lambda,\rho_N,\gamma_B$, $M_s\mapsto1$, tapers) equivalent to $c_N^{\rm main}$ | FALSE or OPEN as tabled; none proved |
| Major arcs via $|\alpha-a/q|\le q^{-2}$ | FALSE as dissection (covers torus, overlaps, width $\gg1/N$) |
| Dissection §B.2 disjointness and measure | PROVED |
| Major evaluation $I_{\mathfrak M}=-\kappa W+o(W)$ uniform even $N$ | OPEN in cited files (Type-I in nature; $\kappa$ HEURISTIC) |
| $\sup_{\text{all }\alpha}|\hat c|\ll N/\log^A N$, $A>1$ | HEURISTICALLY FALSE ($\alpha=0$ main term) |
| $\sup_{\mathfrak m}|\hat c|\ll_A N/\log^A N$ for literal kernel | OPEN; quantifiers require $B=B(A)$ |
| Sup bound sufficient for $I_{\mathfrak m}=o(W)$ | FALSE for every fixed $A$ (abstract countermodel + scale) |
| Sup bound necessary for $I_{\mathfrak m}=o(W)$ | FALSE in function space; separate OPEN question for literal kernel |
| Mean-square $\int_{\mathfrak m}|\hat c|^2\ll N/\log^A N$, $A\ge1$ | HEURISTICALLY FALSE; natural-scale version insufficient |
| A.e. bound $\Rightarrow$ pairing bound | FALSE (exceptional set carries major arcs) |
| Averaged-$N$/proportion/density $\Rightarrow$ uniform even $N$ | FALSE logic; AVG/PROP/DENS themselves unproved |
| One-sided $I_{\mathfrak m}\le\delta W$, $\delta<\kappa-\tau$, modulo (MAJ)+(TAIL) | Necessary and sufficient for route [PROVED algebra]; itself OPEN, EQUIVALENT-TO-MIN modulo grants |
| MIN / BIL-MAIN / Goldbach | OPEN / OPEN / NOT proved |

**Conclusion.** The circle-method proposal, once the kernel is pinned
to $c_N^{\rm main}$ with $B_0$ explicit and the arcs are defined
rigorously, is an exact reformulation whose entire parity content
sits in a one-sided minor-arc integral bound equivalent in aggregate
to MIN modulo major arcs and tail. The exponential-sum target
$\sum_m c_N(m)e(\alpha m)\ll N/\log^A N$ is the wrong target: false
as stated over all $\alpha$, insufficient on minor arcs for every
fixed $A$, and unnecessary for the conclusion. No part of this
fragment proves MIN, BIL-MAIN, or Goldbach.
