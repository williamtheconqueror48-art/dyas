# DYAS — Directive 11: Fixed-N Fourier Frontier

Commissioned 14 Dec 2026. Companion fragments:
`directive11-A-kernel-arcs.md`, `directive11-B-falsify-machinery.md`,
`directive11-C-implication-lean.md`, compute
`directive11_compute.py` / `directive11-data.txt`, Lean
`lean/DyasResearch/Directive11.lean` (status §G).

**Frozen status preserved.** MIN unproved. BIL-MAIN unproved.
Parity-twist countermodel valid against previously tested structural
information. US2-Uniform falsified (Directive 10). US2-double-prime
conditional, unexecuted. AVG-MAIN, PROP, DENS-1 unproved. Strong
Goldbach unproved. No Fourier estimate is promoted into a Goldbach
result without a complete implication; §F shows the proposed estimate
does **not** supply one. Labels: PROVED / DERIVABLE / CONDITIONAL /
HEURISTIC / NUMERICAL / OPEN / FALSE / CIRCULAR / EQUIVALENT-TO-MIN.

## H (stated first). Final verdict

**OPEN: no decisive proof or counterexample has been obtained** for
the minor-arc exponential-sum estimate itself at the stated
logarithmic strength for the exact main-range kernel; and, decisively,
**the proposed estimate, even if proved for every $A$, is
insufficient to imply MIN** [PROVED, §F scaling + §D twist
invariance]. It is therefore not REDUCED in parity content: the
Fourier frontier at strength $N/\log^A N$ contains no fixed-$N$
parity-sensitive information beyond what the twist already preserves.
The strength that *would* close the circle-method argument by
absolute values, $\sup_{\mathfrak m}|\widehat c|\ll
\sqrt N/\log^{3/2}N$ (up to the prime $L^1$ norm), is at/below the
Parseval floor for this kernel [§F.3], so the sup-norm circle route
is not merely unproved but structurally blocked; what remains is
cancellation in the minor-arc *integral* against the prime phase,
which is the original joint correlation, i.e. BIL-MAIN/MIN content
[OPEN, EQUIVALENT-TO-MIN modulo major/tail]. MIN, BIL-MAIN,
separation, Goldbach unproved. Stop; no manufactured constant.

Central question answered: **No.** Additive Fourier cancellation of
the kernel alone, at any logarithmic strength, does not survive the
parity-twist countermodel as parity information, because the twist
preserves $c_{\rm main}$ literally (Directive 09 §2.2) and changes
only its joint correlation with the prime-complement sequence. A
bound on $\widehat{c_{\rm main}}$ is a statement about the preserved
object.

## A. Exact kernel reconstruction

Notation (Directive 09 convention): $N$ even large,
$z=\lfloor N^{1/3}\rfloor$, $B_0=2^J\le\sqrt N<2^{J+1}$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$m\in[N/2,N-2]$, $q=N-m\in[2,N/2]$.

### A.1 The five versions [all PROVED identities, prior DYAS]

1. **Complete kernel** $a_N(m)=\rho_N(m)\lambda(m)$,
   $\rho_N(m)=\mathbf 1[P^-(m)>z]=\sum_{d\mid m,P^+(d)\le z}\mu(d)$,
   $\lambda(m)=\sum_{a^2b=m}\mu(b)$. Then
   $\mathscr L(N)=\sum_{q\le N/2,\,q\ {\rm prime}}a_N(N-q)=S-G$
   exactly. Support: $z$-rough $m$; values in $\{-1,0,1\}$;
   sign $=\lambda(m)=(-1)^{\Omega(m)}$ on support. This is the only
   kernel whose prime-complement correlation *is* $\mathscr L$.
2. **$a=1$ dual kernel.** Dualisation ($d=d_1d_2$, $b=d_1b'$,
   $\mu(b)\mu(d)=\mu(b')\mu(d_2)$, exact $d_2$-summation) gives
   $\mathscr L=\sum_{b'\ge1}\mu(b')A_{b'}+E_{\rm square}$,
   $A_{b'}=\#\{d_1:\alpha_{1,d_1}^{(b')}=1,\ N-b'd_1\ {\rm prime}\}$,
   $\alpha_{1,d_1}^{(b')}=\mathbf 1[d_1\ z\text{-smooth squarefree},
   (d_1,b')=1, N/2\le b'd_1\le N-2]$, $E_{\rm square}=O(\sqrt N)=o(W)$
   globally (per-block removal false). Sign sits only in $\mu(b')$;
   $\alpha$ unsigned, non-separable in $(b',d_1)$.
3. **Main-range kernel** $c_N(m):=c_{\rm main}(m)$, $b'\le B_0$:
   grouping by $m=b'd_1=st$ ($s$ $z$-smooth part, $t$ $z$-rough
   part), bijection $u\mid s$, $u\le B_0/t$ [PROVED]:
   $$c_{\rm main}(m)=\mu(t)M_s(B_0/t)\ \text{($m$ squarefree)},\qquad
   M_s(T)=\sum_{u\mid s,\,u\le T}\mu(u),$$
   $0$ otherwise. Support exactly: $t=1$, $m=s$ $z$-smooth squarefree,
   $c=+M_m(B_0)$; or $t=r$ prime, $z<r\le B_0$, $m=rs$, $s$
   $z$-smooth squarefree, $r\nmid s$, $c=-M_s(B_0/r)$; else $0$
   (rough composite $t$ forces $t>N^{2/3}>B_0$; $t>B_0$ empty).
   $S_{\rm main}=\sum_{q\ {\rm prime}}c_{\rm main}(N-q)$.
   $|c_{\rm main}(m)|\le\tau(m)$; $M_s$ takes both signs, no pointwise
   sign theorem; $M_s(T)=1$ if $s_T=1$, $0$ if $s_T$ prime, arbitrary
   small integer otherwise; $M=1\not\iff s_T=1$.
4. **Tail kernel** $c_{\rm tail}(m)$: same grouping with $b'>B_0$;
   $S_{\rm tail}=\sum_q c_{\rm tail}(N-q)$, dyadic blocks
   $S(B)$, $\sqrt N<B\le N$, BIL-TAIL
   $|S(B)|\le\delta W/\log N$ [OPEN]. Support includes the
   Goldbach/semiprime mass ($t$ rough composite, $t$ prime $>B_0$)
   absent from $c_{\rm main}$. Unsigned tail mass $\sim20W$.
5. **Cancellation-preserving coefficient**
   $d(m)=-c_{\rm main}(m)$, $D=P-E=R-T_1=-S_{\rm main}$ [PROVED]:
   $d(m)=+M_s(B_0/r)$ ($t=r$), $-M_m(B_0)$ ($t=1$), else $0$.
   $P$ = $M_s=1$, $t=r$ count; $E$ remainder; $P/W,E/W\sim
   0.4407\log\log N$ cancelling to $0.2025725$ [HEURISTIC,
   Directive 05]; $D/W\in[0,0.3716]$ for even $8\le N\le20000$
   [VERIFIED-TO-BOUND, Directive 09].

$\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}$ exactly
[PROVED given text identity $h_{\rm dual}$ in Lean]. Diagonal
$\gcd(m,N)\in\{1,q\}$, $q\mid N$ prime, grouped contribution
$O(\omega(N))=o(W)$ [PROVED]; $(d_1b',N)=1$ is FALSE in general
($N=10$, $b'=5$).

### A.2 The incomplete proposal, and which kernel $c_N$ must be

The proposed definition introduces $B_0$ without using it: as
written it does not determine a kernel. No cutoff is silently
inserted here. The three readings are genuinely different objects
and no equivalence between their exponential sums is available
without proof:

- If $c_N=a_N=\rho_N\lambda$ (complete), $\widehat{c_N}$ is a
  Liouville-type exponential sum over rough $m$; Davenport-type
  logarithmic saving is the classical shape [§E], but then there is
  no main/tail split and the circle identity must produce all of
  $\mathscr L$, including its major-arc main term, from
  $\widehat{a_N}$ — the major arcs then encode MIN-strength
  information [§F.4].
- If $c_N=c_{\rm main}$ (main range, $B_0$ used), support is thin
  ($B_0$-smooth squarefree $m$ with at most one prime factor in
  $(z,B_0]$; numerically $\approx2\%$ of $[N/2,N]$ at
  $N=4\times10^5$ [NUMERICAL, §D.5]), $\sum_m|c_{\rm main}|\approx
  0.025N$, $\sum_m c_{\rm main}\approx-0.17\,N/\log N$,
  $\|c_{\rm main}\|_2\approx0.18\sqrt N$ [NUMERICAL]. This is the
  kernel analysed below; $D=-c_{\rm main}$ differs only by sign.
- If $c_N=c_{\rm tail}$, the estimate is a tail statement,
  twist-compatible and insufficient alone (BIL-TAIL status).

Equivalences proved: $D=-c_{\rm main}$ pointwise [PROVED];
$S_{\rm main}$ = prime correlation of $c_{\rm main}$ [PROVED];
$\mathscr L$ = main + tail + square [PROVED]. No equivalence
$\widehat{c_{\rm main}}\asymp\widehat{a_N}$ or
$\widehat{c_{\rm tail}}$ is claimed; substituting one for another
would be an error.

## B. Rigorous major/minor arc definitions

Fix $A>0$ (the saving exponent sought) and choose
$B=B(A)$ large, $Q=(\log N)^B$. Major arcs
$$\mathfrak M=\bigcup_{q\le Q}\ \bigcup_{\substack{1\le a\le q\\(a,q)=1}}
\{\alpha\in\mathbb T:|\alpha-a/q|\le Q/N\},\qquad
\mathfrak m=\mathbb T\setminus\mathfrak M,$$
$\mathbb T=\mathbb R/\mathbb Z$. Properties [PROVED, standard]:
arcs are disjoint for large $N$ (distinct reduced $a/q,a'/q'$,
$q,q'\le Q$, differ by $\ge1/Q^2\gg Q/(qN)$ when $2Q^3<N$); measure
$|\mathfrak M|\le 2Q^2/N$ up to constants; every $\alpha\in\mathfrak m$ has a reduced
approximant with $Q<q\le\sqrt N$ and $|\alpha-a/q|\le1/(q\sqrt N)$
(Dirichlet), in particular $q$ is large **or** the approximation is
poor — both alternatives matter. Uniformity: $Q$, width depend only
on $N,A$, not on the parity/factorisation of the even $N$; implied
constants may depend on $A$ (and be ineffective if Siegel–Walfisz
input is used on $\mathfrak M$).

Difference from $|\alpha-a/q|\le q^{-2}$: that condition holds for
*every* $\alpha$ with some $q\le\sqrt N$ (Dirichlet) and therefore
defines no minor arcs at all; it is an approximation property, not
an arc decomposition. Calling $\{\alpha:q>Q\text{ for the best
approximant}\}$ the minor arcs without the width $Q/(qN)$ and the
disjointness/measure control conflates three distinct regimes —
small $q$ far from $a/q$ (genuinely minor, e.g.
$\alpha=a/q+1/(2q^2)$, $q$ small), large $q$ extremely close to
$a/q$ (major-arc-like behaviour at prime-power denominators, §D.3),
and generic $\alpha$. The estimate in §C is quantified over
$\mathfrak m$ as defined above; changing $B$ changes the statement.

## C. Fully quantified exponential-sum conjecture

**Conjecture F11($A$)** [OPEN]. For every $A>0$ there exist
$B=B(A)$, $N_0(A)$, $C(A)$ such that for every even $N\ge N_0$,
with $z,B_0,c_{\rm main}$ as in §A and $\mathfrak m$ as in §B,
$$\sup_{\alpha\in\mathfrak m}\Bigl|
\sum_{N/2\le m\le N-2}c_{\rm main}(m)e(\alpha m)\Bigr|
\le C(A)\,\frac{N}{(\log N)^A}.$$

Remarks, each load-bearing:

1. **Strength.** Full arbitrary-log saving is *not* necessary for
   the estimate to be interesting, but §F shows even full
   arbitrary-log saving is *insufficient* for MIN via absolute
   values; the weakest estimate that would close the absolute-value
   circle argument is $\sup_{\mathfrak m}|\widehat c|\ll
   W/\|P\|_1$ with $P$ the prime exponential sum, i.e. roughly
   $\sqrt N/\log^{3/2}N$ [§F.2], which is false at Parseval scale
   [§F.3]. Hence there is no "weaker sufficient" sup-estimate: the
   sufficient sup-estimate is stronger than F11($A$) for every $A$
   and is blocked. A genuinely weaker-but-sufficient statement must
   keep the prime phase inside the integral [§F.5], at which point
   it is no longer a kernel-only Fourier estimate.
2. **Four distinct notions, not interchangeable.**
   (i) Pointwise uniform on $\mathfrak m$ (F11): strongest.
   (ii) Mean-square in $\alpha$:
   $\int_{\mathfrak m}|\widehat c|^2=\|c\|_2^2-\int_{\mathfrak M}
   |\widehat c|^2$ [PROVED Parseval]; numerically
   $\|c\|_2^2\approx0.03N$ [NUMERICAL], so mean-square cancellation
   beyond Parseval is impossible — the $L^2$ mass is what it is.
   (iii) Almost-everywhere $\alpha$: follows from (ii) by Chebyshev
   only at scale $\gg\|c\|_2\asymp\sqrt N$ up to log factors;
   exceptional $\alpha$-set may contain every frequency the prime
   phase concentrates on.
   (iv) Averaged over $N$: AVG-MAIN territory, conditional on
   US2$''$+Siegel–Walfisz [OPEN]; an $N$-average cannot be
   specialised to the given even $N$ (exceptional set may contain
   it, Directive 06/08).
3. **Parameters.** $C(A)$ ineffective if proved via zero-free
   region/Siegel–Walfisz; $B(A)$ must grow with $A$; uniformity is
   over even $N$ only through $z,B_0,W$ and the support of
   $c_{\rm main}$, which depends on $N$ itself — $c_{\rm main}$ is
   not a fixed sequence sampled at scale $N$, unlike $\mu$ or
   $\lambda$. This $N$-dependence (truncation $B_0/t$, smoothness
   $z=N^{1/3}$, interval $[N/2,N-2]$) is exactly where classical
   Davenport machinery does not directly apply [§E].

## D. Counterexample and parity-twist audit

### D.1 Rational frequencies [PROVED obstruction to wider arcs]

At $\alpha=0$: $\widehat c(0)=\sum_m c_{\rm main}(m)$, numerically
$\approx-0.13$ to $-0.17\,N/\log N$ for $N=2\times10^4$–$4\times10^5$
and growing in ratio [NUMERICAL]; heuristically $\widehat c(0)\sim-\tfrac12(1-\ln2)N/\log N\approx-0.153N/\log N$
[HEURISTIC, fragment A §C; consistent with numerics §D.5]. Hence any bound
$O(N/\log^A N)$ with $A>1$ is **FALSE** at $\alpha=0$ and, by
continuity on scale $1/N$, in $|\alpha|\ll1/N$; similarly at
$a/q$, $q$ small, local factors give main terms of order
$N/\log N$ times a $q$-dependent factor (vanishing for some $q$,
nonzero in general) [DERIVABLE from AP densities of $c_{\rm main}$,
which are Type-I data]. Conclusion: major arcs of width $\gg1/N$ at small $q$
around small-$q$ rationals are *necessary*, F11 is false as a
statement over all $\alpha$, and its truth on $\mathfrak m$ is a
statement about equidistribution of $c_{\rm main}$ in residue
classes plus phase cancellation — Type-I-flavoured information.

### D.2 Growing denominators, arc boundaries, prime powers

For $q$ growing (e.g. $q\asymp(\log N)^{B+1}$, just outside
$\mathfrak M$, or $q=p^k$ prime power), $\widehat c(a/q)$ is
controlled by AP sums of $c_{\rm main}$ mod $q$; no counterexample
is known, but no proof either: AP equidistribution of the
truncated-Möbius smooth kernel at polylog moduli with arbitrary-log
saving is precisely a Siegel–Walfisz-strength input for this
$N$-dependent kernel, not in the literature at stated hypotheses
[OPEN, §E]. Boundary frequencies $|\alpha-a/q|\asymp Q/N$ interpolate
between major main term and minor bound; any proof must lose/gain
exactly the $Q$ factor there, standard but unexecuted here.
Frequencies aligning with smooth/rough structure (e.g.
$\alpha$ with denominator composed of primes $\le z$, primorial-like
$q$) maximise local-factor effects; numerically no violation of
$N/\log^2N$ scale on the FFT grid at $N\le4\times10^5$ outside
major arcs (minor max $\approx0.19$–$0.25\,N/\log^2N$,
$\approx0.6$–$0.74\sqrt N$) [NUMERICAL, §D.5] — consistent with
F11, and equally consistent with the twist, see §D.4.

### D.3 What is falsified, what is not

F11($A$) on $\mathfrak m$ as defined: **not falsified**; no
counterexample found; plausible by analogy with Davenport
$\sum_{n\le N}\mu(n)e(\alpha n)\ll_CN\log^{-C}N$ uniformly in
$\alpha$ [PROVED lit., ineffective] and Vinogradov–Vaughan for
$\Lambda$ [PROVED lit.]. F11 over all $\alpha$: FALSE (§D.1).
F11 with $c_N$ replaced by arbitrary divisor-bounded weights:
FALSE (weights can align with $e(-\alpha m)$ on support; Directive
08/09 arbitrary-weight counterexamples). The implication
F11 $\Rightarrow$ MIN: FALSE as a deduction from F11 + standard
major/tail inputs [§F].

### D.4 Parity twist: preserved, hence non-distinguishing [PROVED logic]

The parity-twist countermodel (Directive 09 §2) preserves
$c_{\rm main}$ **literally** — same $M_s(B_0/t)$ values, truncation,
support, Type-I densities at any level $\theta\le1$, gcd diagonal,
scale grouping — and changes only the joint correlation
$\langle c_{\rm main},a\rangle$ with the prime-complement sequence,
giving $\mathscr L'/W=+0.9152$, $G'=0$ in the abstract model.
Therefore $\widehat{c_{\rm main}}(\alpha)$ is *identical* in the
twist for every $\alpha$; F11($A$) holds in the twist iff it holds
literally. The arithmetic information responsible is: none — there
is no information in $\widehat{c_{\rm main}}$ alone about the sign
of $\langle c_{\rm main},a\rangle$, because the twist is defined by
varying $a$ at fixed $c_{\rm main}$. Any proof of MIN from F11 plus
inputs satisfied by the twist (Type-I/BV/EH remainders, prime
major-arc asymptotics as AP data, tail smallness) proves MIN in the
twist, where it is false [PROVED deduction statement, Directive 09
§2.1 status split: abstract countermodel proved; literal twist
matching remainders is itself Chowla-open, so this bars the
*deduction route*, not material implication under GRH/EH].


Version split [fragment B verdict table]: bare $c_{\rm main}$ F11
OPEN, plausible, proof template below; bare complete $\rho_N\lambda$
and bare $a=1$ dual (differ by $O(\sqrt N)$ transform, $m=r^2$ terms)
DERIVABLE template via prime + rough-semiprime exponential sums
(Vinogradov–Vaughan + dyadic $\Lambda*\Lambda$ bilinear; naive
per-$p$ Vaughan fails at Dirichlet boundary), not executed;
prime-weighted versions $\Theta(W)$ at $\alpha=0$, OPEN fixed-$N$
correlation. Bare $\sum_m c_{\rm main}(m)\ne S_{\rm main}$: off by
full $\log N$ and singular series if confused [PROVED identification].
Fixed $Q$ independent of $A$ is FALSE for $A>1$ bare / $A>2$
prime-weighted at $a/q$, $q$ just above $Q$; $B=B(A)$ necessary.

### D.5 Numerical check [NUMERICAL only]

`directive11_compute.py`, exact $c_{\rm main}$ by factorisation,
FFT grid $\alpha=k/N$, major arcs $q\le(\log N)^2$ width
$(\log N)^2/N$:
$N=20000$: supp$/N=0.018$, $\sum c/(N/\log N)=-0.131$,
$\|c\|_2/\sqrt N=0.152$, minor max $=0.114\,N/\log^2N$;
$N=100000$: $0.020$, $-0.142$, $0.164$, $0.253\,N/\log^2N$;
$N=400000$: $0.022$, $-0.170$, $0.180$, $0.194\,N/\log^2N$,
minor max $=0.737\sqrt N$. No finite check is used as proof;
ratios are consistent with §D.1–D.2 and with Parseval floor §F.3.

## E. Literature and analytic-method audit

- **Davenport / Vaughan / Heath–Brown.** $\mu$ and $\Lambda$
  exponential sums with arbitrary-log saving on minor arcs:
  PROVED lit. (ineffective), via Vaughan identity + Type-I/II
  bilinear estimates + zero-free region. Gap: those are fixed
  sequences with Dirichlet series $1/\zeta$, $-\zeta'/\zeta$;
  $c_{\rm main}$ is $N$-dependent, thin smooth support, truncated
  $M_s(B_0/t)$, no Euler product for the literal kernel
  (Directive 08: $c(5,1)=c(7,1)=-1$, $c(35,1)=0$ at $N=10$).
  Vaughan decomposition of $c_{\rm main}$ reintroduces
  $b'$-bilinear forms against smooth cofactor — the Directive 09
  restricted Type-II problem, OPEN. No theorem quoted here has
  $c_{\rm main}$ in its hypotheses.
- **Bilinear exponential sums / dispersion.** Require
  well-factorable weights and fixed residue; DYAS weights are
  $\rho\mu$-type at growing residue $N$ (Directive 08/09).
  Dispersion sign loss at Cauchy is fatal at $W$ scale.
- **Large sieve.** Bounds mean-square over moduli/frequencies;
  squares $\mu$ signs; gives §C(ii) scale, not pointwise F11, and
  not parity.
- **Additive divisor / Möbius exponential sums.** Closest in shape;
  exact gap is uniformity in the truncation $B_0/t$ and smoothness
  $z=N^{1/3}$ simultaneously with interval $[N/2,N-2]$ and
  coprimality $(d_1,b')=1$ — US2$''$-adjacent uniformity, conditional
  and unexecuted (Directive 10).
- **Type-I/II adapted to DYAS weights.** Type-I: twist-blind
  [PROVED]. Type-II: BIL-MAIN, OPEN, false in twist. An FI-style
  axiom (B) for this sequence is equivalent in strength to the
  missing input; assuming it is CIRCULAR (Directive 09 §8).

- **Bare $c_{\rm main}$ proof template** [DERIVABLE outline, OPEN]:
  $\widehat c(\alpha)=\sum_{b'\le B_0}\mu(b')\sum_{d_1}
  \alpha(d_1)e(\alpha b'd_1)$ dyadic in $b'\sim B$. Small/medium
  $B$: inner smooth-squarefree exponential sum, $u\in[3/2,3]$,
  Buchstab expansion $e=1,p,pq$ only, reducing to squarefree, prime,
  rough-semiprime sums; exact uniformity gaps are coprimality
  $(d_1,b')=1$ local factors, phase $\beta=\alpha b'$, interval
  coupling, frozen $z=N^{1/3}$ — MAJ-C$^*$/US2$''$-adjacent, OPEN.
  Balanced $B\asymp\sqrt N$: bilinear Type-II exponential sum gains
  from denominator $>Q$; only polylog $B$ needs smooth inner sum.
  Exceptions $b'$ sharing factor with denominator counted via
  divisors. Bookkeeping standard in shape, unexecuted; Siegel
  ineffectivity via character twists. Fragment B §E.2.
- **Arbitrary divisor-bounded weights.** FALSE in stated forms
  (alignment counterexamples); no method above is claimed for that
  class.

## F. Complete implication from Fourier estimate to MIN

### F.1 Exact circle identity [PROVED]

With $P(\alpha)=\sum_{q\le N/2,\,q\ {\rm prime}}e(\alpha q)$,
orthogonality $\int_{\mathbb T}e(\alpha(m+q-N))\,d\alpha
=\mathbf 1[m+q=N]$ gives exactly
$$S_{\rm main}=\sum_{q\ {\rm prime}}c_{\rm main}(N-q)
=\int_{\mathbb T}\widehat{c_{\rm main}}(\alpha)\,
P(\alpha)\,e(-\alpha N)\,d\alpha,$$
$\widehat c(\alpha)=\sum_{N/2\le m\le N-2}c_{\rm main}(m)e(\alpha m)$.
Similarly $\mathscr L$ with $a_N$ in place of $c_{\rm main}$, and
$S_{\rm tail}$ with $c_{\rm tail}$. No approximation has occurred.

### F.2 Scaling: F11 is insufficient by $\approx\sqrt N$ [PROVED arithmetic]

Split $\int=\int_{\mathfrak M}+\int_{\mathfrak m}$. Absolute-value
minor bound, either way:
$$\Bigl|\int_{\mathfrak m}\Bigr|
\le\sup_{\mathfrak m}|\widehat c|\cdot\|P\|_1,
\qquad
\|P\|_1\le\|P\|_2=\pi(N/2)^{1/2}\asymp\sqrt{N/\log N};$$
$$\Bigl|\int_{\mathfrak m}\Bigr|
\le\sup_{\mathfrak m}|P|\cdot\|\widehat c\|_1,
\qquad \|\widehat c\|_1\le\|c\|_2,\ \
\sup_{\mathfrak m}|P|\ll_A N/\log^A N\ \text{[Vinogradov–Vaughan]}.$$
F11($A$) in the first gives $\ll N^{3/2}/\log^{A+1/2}N$; the second
gives $\ll N^{3/2}/\log^A N$ at $\|c\|_2\asymp\sqrt N$ scale. Target
is $o(W)=o(N/\log^2N)$. Shortfall $\asymp\sqrt N$ up to logs, for
every fixed $A$. Increasing $A$ never closes a $\sqrt N$ gap.
$L^2$–$L^2$ split: $\|\widehat c\|_2\|P\mathbf 1_{\mathfrak m}\|_2
\asymp\sqrt N\cdot\sqrt{N/\log N}$, same obstruction; prime $L^2$
mass on $\mathfrak m$ is not small.

### F.3 Parseval floor: sufficient sup-estimate is blocked [PROVED modulo major $L^2$]

Closing §F.2 by sup alone needs
$\sup_{\mathfrak m}|\widehat c|\ll W/\|P\|_1\asymp
\sqrt N/\log^{3/2}N$ (using $\|P\|_1$ at its Cauchy scale; any
smaller true $\|P\|_1$ relaxes this only by log factors).
But $\int_{\mathfrak m}|\widehat c|^2
=\|c\|_2^2-\int_{\mathfrak M}|\widehat c|^2$ and
$|\mathfrak m|=1-o(1)$, so
$\sup_{\mathfrak m}|\widehat c|^2\ge(1-o(1))
(\|c\|_2^2-\int_{\mathfrak M}|\widehat c|^2)$.
Numerically $\|c\|_2^2\approx0.03N$ with major-arc $L^2$ mass
concentrated at height $N/\log N$, width $1/N$ near small-$q$
rationals, i.e. $O(N/\log^2N)$ scale [NUMERICAL/HEURISTIC]; hence
$\sup_{\mathfrak m}|\widehat c|\gtrsim\sqrt{N/\log N}$ at least, and
$\asymp\sqrt N$ up to logs in the data (minor max
$0.74\sqrt N$ at $N=4\times10^5$). The sufficient sup bound is
therefore false at the required scale [DERIVABLE: provable lower bound
$\|c\|_2\gg\sqrt N/\log^{3/2}N$ (fragment C §2) plus major $L^2$
control; Type-I/Parseval statements, not parity]. Sup-norm circle method
cannot prove MIN for this kernel, unconditionally or otherwise.

### F.4 Major arcs, singular series, tail, diagonal

Major contribution $\int_{\mathfrak M}$ must equal
$-0.2025725\,W(1+o(1))$ heuristically [HEURISTIC] with singular
factor $\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$ inside $W$
and $C_2$ constants as in Directive 05/06 ($0.2025725=C_2(1-\ln2)$,
$\rho'(3)=-(1-\ln2)/3$). Evaluating it rigorously is the
principal-term lemma: conditional on US2$''$ + Siegel–Walfisz
(ineffective) in averaged form; at fixed $N$ it is BIL-MAIN content
[OPEN]. Tail: BIL-TAIL [OPEN], twist-compatible, insufficient.
Diagonal/gcd: $O(\omega(N))=o(W)$ grouped [PROVED], must be removed
before quoting coprime-residue theorems. Uniformity in even $N$:
required for every large even $N$; averaged/major-arc inputs with
exceptional sets do not supply it.

### F.5 Conclusion of implication audit

F11($A$) for all $A$ + standard major-arc prime asymptotics +
BIL-TAIL does **not** imply $\mathscr L\le-cW$: (i) scaling §F.2,
(ii) twist invariance §D.4. The estimate is merely suggestive of
equidistribution of $c_{\rm main}$, which is Type-I information.
A Fourier statement that *would* imply MIN must retain the prime
phase: e.g.
$\int_{\mathfrak m}\widehat c(\alpha)P(\alpha)e(-\alpha N)d\alpha
=o(W)$ together with major evaluation $- \eta W$ and tail bound —
but that integral *is* $S_{\rm main}$ minus its major part, so the
hypothesis is EQUIVALENT-TO-MIN modulo major/tail, not an
independent Fourier input [PROVED identification]. No promotion.

## G. Lean status

New module `lean/DyasResearch/Directive11.lean` (529 lines, core
Lean 4.36, no Mathlib), imported in library root, existing
interfaces preserved. Contents: Gaussian rationals `GQ=Rat×Rat`
(core Lean has no $\mathbb C$; algebraic stand-in, flagged);
`dft_convolution` exact grid identity with aliasing
$m+q\equiv N\pmod M$, `dft_convolution_no_alias` under no-alias
support; `orth_i_four` orthogonality hypothesis satisfiable, not
vacuous (general $M$ orthogonality standard in $\mathbb C$,
explicit hypothesis); `min_of_major_minor_tail`,
`quantitative_of_major_minor_tail` conditional chain
$c=\kappa-\tau-\tau'-\varepsilon$; `bilMain_of_major_minor`,
`minor_error_of_bilMain_major` equivalence directions;
`size_bound_cannot_certify`, `cauchy_bound_cannot_certify` §F.2
arithmetic core. Analytic inputs explicit hypotheses, never
asserted; $c_{\rm main}$ itself not formalised (abstract rational
sequences, flagged as in Directive 09). Build: `lake build` clean,
44 jobs. Axiom audit: headline theorems depend only on
`[propext, Classical.choice, Quot.sound]`; no
`sorry`/`admit`/`native_decide`/new axioms. Lean proof of
conditional implication is not proof of F11, major evaluation,
minor-integral bound, BIL-MAIN, or MIN. Detail:
`directive11-C-implication-lean.md` §7.

## H. Final verdict (restated)

**OPEN** for F11($A$) itself; **insufficiency of F11 for MIN
PROVED** (§D.4, §F.2–F.3). Not PROVED, not REDUCED in parity
content, not CONDITIONAL on a parity input that Fourier supplies,
not FALSIFIED on $\mathfrak m$. The exact DYAS kernel may well have
Davenport-strength additive cancellation — that cancellation is
already contained in the Type-I information the parity twist
preserves, and therefore cannot force the fixed-$N$ Liouville sign.
Missing information, precisely: joint cancellation of
$c_{\rm main}$ against the prime-complement phase at fixed $N$,
false in the twist — BIL-MAIN / FI(B) / restricted Type-II, OPEN.
MIN, BIL-MAIN, separation, Goldbach unproved.
