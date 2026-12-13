# DYAS parity-duality commission, part 2: TRANSFORMATIONS

DYAS internal, 13 Dec 2026. Inputs read first:
`objective-spectral.md`, `liouville-limit-transformations.md`.
**Goldbach is NOT proved. MIN is NOT proved. Separation is NOT
proved. No transformation below closes MIN.** Labels:
PROVED / DERIVABLE (follows by the displayed algebra from cited
inputs) / CONDITIONAL / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN (required estimate is of MIN strength; not a
claimed logical equivalence unless stated). "Schematic" groupings
are HEURISTIC scaling, not theorems about individual pieces.
Truncated Möbius coefficients are never identified with Hecke
eigenvalues; $\mu$ is not Hecke [PROVED identification].

## 0. Target, dual form, exact remaining error

$N$ even, $z=N^{1/3}$, $P_z=\prod_{\ell\le z}\ell$,
$\rho_N(m)=\mathbf 1_{(m,P_z)=1}$, $\lambda(m)=(-1)^{\Omega(m)}$,
$b_N(m)=\rho_N(m)\lambda(m)$,

$$\mathscr L(N)=\sum_{p\le N/2}b_N(N-p)=S(N)-G(N),\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad C_2=0.6601618\ldots$$

[PROVED definitions/identities, prior DYAS]. Heuristic
[HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.2025725$,
$G/W\to C_2$, $S/W\to C_2\ln2=0.4575893$, $R/W\to1.1177511$ where
$R=G+S$. Provable [PROVED, prior DYAS]: $|\mathscr L|\le R\le
2.6406W$ (limsup form), sign unknown.

**(MIN)** $\mathscr L(N)\le-cW(N)$, some $c>0$, all large even $N$.
With $\mathscr L=-0.2025725\,W+E(N)$ [PROVED algebra],

$$\text{(MIN)}\iff\limsup_{N\ \text{even}}E(N)/W(N)\le0.2025725-c
\quad\text{for some }c>0\qquad\text{[EQUIVALENT-TO-MIN].}$$

Benchmarks [PROVED arithmetic from prior bounds]:

| input | provable $\limsup E/W\le$ | factor over needed $0.2025725$ | sign seen? |
|---|---:|---:|---|
| trivial $\lvert\mathscr L\rvert\le2.6406W$ | $2.8432$ | $14.04$ | no |
| EH-level sieve [CONDITIONAL] | $1.5229$ | $7.52$ | no |
| parity twist $1+\lambda$ [MODEL ceiling, prior DYAS] | $1.1178$ (i.e. $\mathscr L/W=+0.9152$) | $5.52$ | wrong sign |
| needed for MIN | $0.2025725-c$ | $<1$ | yes, one-sided |

**Dual form** [PROVED identities]. Two exact expansions:
$\rho_N(m)=\sum_{d\mid\gcd(m,P_z)}\mu(d)$ and
$\lambda(m)=\sum_{a^2b=m}\mu(b)$ (Dirichlet series
$\zeta(2s)/\zeta(s)=(1/\zeta(s))\cdot\zeta(2s)$, i.e.
$\lambda=\mu*\mathbf 1_{\rm square}$). Hence, with $m=N-p$,

$$\boxed{\;\mathscr L(N)=
\sum_{\substack{a,b,d:\ N/2\le a^2b<N\\ d\mid a^2b,\ d\mid P_z}}
\mu(b)\mu(d)\,\mathbf 1_{\rm prime}(N-a^2b)\;}\qquad\text{[PROVED]}$$

($p\le N/2\iff a^2b\ge N/2$; $p\ge2\iff a^2b\le N-2$.)
Here $a\le N^{1/2}$, $b\le N$, $d$ squarefree $z$-smooth,
$d\mid a^2b$. The signs $\mu(b)\mu(d)$ are *created* by this
exact expansion; nothing is approximated. But the absolute mass
is far larger than $\mathscr L$: crudely
$\sum_{a,b,d}1\le\sum_{m\le N}\tau(m)^2=O(N\log^3N)$ [PROVED,
divisor bound], heuristically $\Theta(N\log N)$ [HEURISTIC],
against $W=N/\log^2N$ up to the singular factor. So the dual
form needs cancellation of $\asymp\log^3N$ (heuristic) among the
$\mu(b)\mu(d)$ terms before it even reaches main-term scale.
Grouping the sum back by $m=a^2b$ returns $b_N(m)$ exactly
[PROVED]: the dual form is a reindexing, not progress, until a
grouping is found in which one variable is smooth/divisor-like
while $\mu(b)\mu(d)$ stays intact. That is the whole question
of Stages 2–4.

## Stage 2. Prime detection via $\Lambda$; Heath–Brown at fixed $N$

### 2.1 Smoothed $\Lambda$-observable, prime powers exact

Fix $\phi\in C_c^\infty((0,\tfrac12))$, $\phi\ge0$, $\phi\not\equiv0$,
independent of $N$, and set

$$\mathcal C_\phi^\Lambda(N)=\sum_{n+m=N}\Lambda(n)\,b_N(m)\,
\phi(n/N),\qquad \mathcal O_\phi(N)=\mathcal C_\phi^\Lambda(N)/\log N.$$

Prime-power correction, exact [PROVED]: writing
$\Lambda_{\ge2}(n)=\log q$ if $n=q^k$, $k\ge2$, else $0$,

$$\mathcal C_\phi^\Lambda(N)=\sum_{p}\log p\,\phi(p/N)b_N(N-p)
+E_{\rm pp}(N),\qquad
E_{\rm pp}(N)=\sum_{n}\Lambda_{\ge2}(n)\phi(n/N)b_N(N-n),$$

with $|E_{\rm pp}|\le\sum_{q\le N^{1/2}}\log N=O(N^{1/2}\log N)$
[PROVED, trivial: $\sum_{k\ge2}\log q\le\log N$ per $q$].
On $\operatorname{supp}\phi$, $\log p=\log N+O_\phi(1)$, so with
$R\le2.6406W$ [PROVED, prior DYAS],

$$\mathcal O_\phi(N)=\sum_p\phi(p/N)b_N(N-p)+O_\phi(W/\log N)
\qquad\text{[DERIVABLE].}$$

Heuristic main term [HEURISTIC constant; PROVED normalisation]:
$\mathcal O_\phi\approx2C_2(\ln2-1)W\int\phi
=-0.405145\,W\int\phi$, i.e.
$\mathcal C_\phi^\Lambda\approx(\ln2-1)\mathfrak S(N)(N/\log N)
\int\phi$ with $\mathfrak S(N)=2C_2\prod_{\ell\mid N,\ell\
\text{odd}}(\ell-1)/(\ell-2)$. **Needed error is one-sided
$E_\phi^\Lambda\le(1-\delta)|\text{main}|$, i.e. $o(N/\log N)$
scale for an asymptotic — not $o(N)$** [PROVED normalisation].
A one-sided bound $\mathcal O_\phi\le-cW$ for one fixed $\phi$
implies $G(N)\ge c'W$ [DERIVABLE: $C_\phi=S_\phi-G_\phi$,
$S_\phi\ge0$, $G\ge G_\phi/\max\phi$], so smoothing does not
weaken the target; but it is not literally MIN, and unsmoothing
$\phi\to\mathbf1_{(0,1/2)}$ re-imports endpoint strips whose
provable bound is $O(\delta\log N\cdot W)$ against heuristic
$O(\delta W)$ [PROVED bound scale, prior DYAS; needed estimate
OPEN].

Dual $\Lambda$-form [PROVED identity, expanding $b_N$ as in §0]:

$$\mathcal O_\phi(N)=\frac1{\log N}
\sum_{\substack{a,b,d:\ d\mid a^2b,\ d\mid P_z}}
\mu(b)\mu(d)\,\Lambda(N-a^2b)\,
\phi\!\left(\frac{N-a^2b}{N}\right),$$

with prime-power part
$E_{\rm pp}^{\rm dual}=(\log N)^{-1}\sum_{a,b,d}\mu(b)\mu(d)
\Lambda_{\ge2}(N-a^2b)\phi(\cdot)$ satisfying
$|E_{\rm pp}^{\rm dual}|=O(N^{1/2+o(1)})$ [DERIVABLE: $O(N^{1/2})$
prime powers $q^k$, each $m=N-q^k$ has $N^{o(1)}$ pairs
$(a,d)$, $\Lambda_{\ge2}\le\log N$] — negligible against $W$,
*provided the terms are grouped by $m$ before absolute values*.
Bounding the dual sum termwise first would destroy this
[PROVED identification: absolute mass §0].

### 2.2 Heath–Brown / Vaughan decomposition: original form

For $z_0=N^{1/k}$, $n\le N$ [PROVED identity, convolution
algebra; Vaughan's identity is the classical $k$-free variant
with Type-I pieces $\mu_{\le U}*\log$, $\mu_{\le U}*\Lambda_{\le
V}*\mathbf1$ and one Type-II piece, PROVED lit.]:

$$\Lambda=\sum_{j=1}^{k}(-1)^{j-1}\binom{k}{j}\,
\mu_{\le z_0}^{*j}*\log*\mathbf1^{*(j-1)}.$$

Take $k=3$, $z_0=z=N^{1/3}$. Freezing the $\mu$-product
$D=d_1\cdots d_j$ (coefficient $\mu_{\le z_0}^{*j}(D)$), the
remaining variable is a generalised divisor function
($\log*\mathbf1^{*(j-1)}$, derivative of $\zeta(s)^j$) of length
$\asymp N/D$, which has a Voronoi formula [PROVED machinery].
Classification **at fixed $N$** — note every piece is still
correlated against $b_N(N-n)$, so "Type" describes only the
$\Lambda$-side factorisation:

| piece | coeff. | $D$ range | divisor length | type at fixed $N$ | status |
|---|---|---|---|---|---|
| $j=1$ | $+3$ | $D\le N^{1/3}$ | $\ge N^{2/3}$ | Type I ($\mu$-short $\times$ smooth) | polar main evaluable; off-diagonal scaling passes (§3) [HEURISTIC scaling] |
| $j=2$ | $-3$ | $D\le N^{2/3}$ | $\ge N^{1/3}$ | Type II (bilinear $\mu$-product vs divisor), trilinear with $b_N$ | overshoots by $N^{1/6}\log N$ [HEURISTIC scaling] |
| $j=3$ | $+1$ | $D\le N$ | $O(1)$ | Type III / degenerate: $\mu_{\le z_0}^{*3}$ at scale $N$ vs $b_N(N-n)$, no smooth variable left | overshoots by $N^{1/2}\log N$ [HEURISTIC scaling] |

Three structural facts [PROVED identifications, prior DYAS]:
(i) The pieces cancel jointly — each polar main term is
$\gg N/\log N$ and only the alternating sum gives $\Lambda$'s
main term; bounding pieces separately by absolute values loses
the parity information at full main-term scale. (ii) For every
$k$, piece $j=k$ has $D\le N$: shrinking each $\mu$-variable by
taking $k$ large does not shrink the worst product. This
invariance is the spectral form of the parity wall.
(iii) Type-I on the $\Lambda$ side alone evaluates nothing,
because $b_N$ is still present; evaluation requires also
divisorising $b_N$ (§2.4), which reintroduces $\mu(d)$.

### 2.3 Heath–Brown applied to the dual form

Insert the HB expansion of $\Lambda(N-a^2b)$ into the dual form:
$n=N-a^2b=Dxy_1\cdots y_{j-1}$ (schematically), i.e.

$$D\,x\,y_1\cdots y_{j-1}+a^2b=N,\qquad d\mid a^2b,\ d\mid P_z,$$

coefficients $\mu(b)\mu(d)\cdot(-1)^{j-1}\binom{k}{j}
\mu_{\le z_0}^{*j}(D)\log x$ [DERIVABLE reindexing]. Now there
are *three* Möbius sign sources. Groupings:

- **Freeze $(a,b,d)$:** HB in $n$ as in §2.2; $\mu(b)\mu(d)$ ride
  along as coefficients. No new smooth variable.
- **Freeze $(D,x,y_i)$:** the $(a,b,d)$-sum at fixed
  $m=a^2b=N-Dxy\cdots$ collapses to $b_N(m)$ [PROVED, §0]:
  circular — this grouping is the original form.
- **Dyadic $(a,b)$ ranges**, $a^2b\asymp N$, $a\sim A$,
  $b\sim N/A^2$: $A\ll N^{1/6}\Rightarrow b\gg N^{2/3}$
  ($\mu(b)$ long, $a$ short); $A\sim N^{1/4}\Rightarrow
  b\sim N^{1/2}$ (balanced, but the equation is quadratic in
  $a$); $A\gg N^{1/3}\Rightarrow b\ll N^{1/3}$ ($\mu(b)$ short,
  prime values of the quadratic polynomial $N-ba^2$ in $a$).
  No range makes $\mu(b)$ short *and* the prime variable
  linear/smooth simultaneously, because $a^2b\asymp N$
  [PROVED arithmetic]. This is the dual-form face of the
  parity wall: the square in $\lambda=\mu*\mathbf1_{\rm square}$
  forces a quadratic prime-detection problem exactly where
  $\mu(b)$ becomes tractable.
- **$d$ ranges:** $d\le D_{\rm sieve}$ is Type-I sieve data
  (congruence condition $d\mid a^2b$); $d$ large requires
  cancellation in $\mu(d)$ itself. Truncating at
  $D_{\rm sieve}\ll N^{1/2}$ (what the §3 Cauchy scaling
  tolerates) is sieve level $s=\log D_{\rm sieve}/\log z<1.5$,
  where the lower-bound function $f(s)=0$: the remainder is
  main-term scale [PROVED sieve ceiling, prior DYAS].

### 2.4 Divisorising $b_N$: the $\tau-3$ form

On $z$-rough $m\le N$, $\Omega(m)\le2$ [PROVED, $z^3=N$], and
$\tau(m)=2,4,3$ for $m$ prime, product of two distinct primes,
$p^2$. Hence [PROVED, elementary]

$$b_N(m)=\rho_N(m)\bigl(\tau(m)-3\bigr)+\mathbf1_{m=p^2,\,p>z},$$

square term $O(N^{1/2}\log N)$ in $\mathcal C_\phi^\Lambda$
[PROVED, trivial]. $\tau$ is Eisenstein Hecke coefficients and
has a Voronoi formula; $\rho_N$ does not — expanding it is
exactly the $\mu(d)$ of the dual form [PROVED identification].
Dropping $\rho_N$ gives $\sum_{n+m=N}\Lambda(n)\tau(m)\phi$,
a prime–divisor correlation accessible in principle to
Motohashi-type machinery, but $\tau(m)$ over all $m$ does not
distinguish $\Omega=1$ from $\Omega=2$ (higher-$\Omega$ mass
dominates): roughness is what truncates $\Omega\le2$, and
roughness is the parity-blind sieve factor [DERIVABLE
assessment]. The observable that distinguishes is inseparable
from the factor that has no Voronoi formula.

## Stage 3. Parity-preserving chain: where the signs live and die

Chain: smoothing $\to$ $\Lambda$ $\to$ HB $\to$ $\delta$-method
$\to$ Poisson/Voronoi $\to$ Kloosterman $\to$ Kuznetsov $\to$
(reciprocity / dispersion / estimation). Track
$\mu(b)\mu(d)$ (dual) resp. $\mu_{\le z_0}^{*j}(D)\mu(d)$
(original after §2.4) through each step.

| step | exact? | where $\mu(b)\mu(d)$ go | sign status | exact loss point |
|---|---|---|---|---|
| smoothing $\phi\ge0$ | definition | multiplied by $\phi\ge0$ | intact | none |
| $\Lambda$ conversion | exact + $E_{\rm pp}$ | positive $\log p$ weights | intact | none (error $O(W/\log N)$, §2.1) |
| dual expansion $\rho,\lambda$ | identity | signs *created*: $\mu(b)\mu(d)$ | intact | triangle inequality over $(a,b,d)$: absolute mass $\gg W$ (§0) |
| HB identity | identity | extra sign $(-1)^{j-1}\mu_{\le z_0}^{*j}(D)$ | intact jointly | triangle inequality over $j$; dropping $\le z_0$ truncation [FALSE as approximation] |
| $\delta$-method (DFI/Heath–Brown), $Q=N^{1/2}$ | identity (full symbol) | coefficients untouched; phase $e(a(n+m-N)/q)$, $q\lesssim Q$ | intact | truncating $q$-sum / replacing weight $h$ by $1$ without error control |
| Poisson in smooth variable | identity | $\mu$ coefficients outside; dual frequencies | intact | Poisson *in $b$*: $\sum_b\mu(b)e(ab/q)F(b/B)$ has no closed form — intact as exponential sum, lost when bounded absolutely |
| Voronoi in divisor variable ($\log,\mathbf1,\tau$) | identity | $\mu$ coefficients ride along; dual length $u\ll D$ (resp. $v\ll d$), phase $e(-\bar au/q)$ | intact | **no Voronoi for $\mu(b)$, $\mu(d)$, $\rho_N\lambda$** [PROVED identification]; claiming one is a Hecke identification [FALSE] |
| Kloosterman formation | algebra | $a$-sum $=S(-N,w;c)$, $c\lesssim N^{1/2}$, $w$ from dual frequencies; $\mu$ signs in coefficient of $S$ | intact | Weil bound $\lvert S\rvert\le\tau(c)(N,w,c)^{1/2}c^{1/2}$ termwise: first absolute-value loss, $\asymp c^{1/2}$ per modulus |
| Kuznetsov | identity (full spectrum) | signs encoded in $\mathcal A_j=\sum_D\mu_{\le z_0}^{*j}(D)\lambda_j(D)D^{-1/2}(\log\text{-factors})$, $\mathcal B_j\approx L(\tfrac12,\psi_j)\times(\mu(d)\text{ sieve factor})$, and $\lambda_j(N)$ | intact | see below |
| estimation of spectral sum | inequality | — | **lost here** | triangle over $j$; Cauchy–Schwarz separating $\lambda_j(N)$ from $\mathcal A_j\mathcal B_j$; spectral large sieve $L^2$ |
| reciprocity (Blomer–Khan) | identity for moments | hypotheses fail (below) | n/a | formal application = [CIRCULAR]/[FALSE] identification |
| dispersion | identity then Cauchy | signed $\mu(d)$ weights intact before squaring | lost at Cauchy | $(\sum_q\lambda_q\Delta_q)^2\le(\sum\lvert\lambda_q\rvert^2/\varphi(q))(\sum\varphi(q)\lvert\Delta_q\rvert^2)$; off-diagonal then bounded absolutely |

The Kuznetsov output, schematically [HEURISTIC grouping from
prior DYAS; Motohashi $\tau\tau$ analogue PROVED lit.]:

$$\boxed{\;E_{\rm spec}(N)\approx
N^{1/2}\sum_j\widetilde\Phi(t_j)\,
\frac{\lambda_j(N)\,\mathcal A_j\,\mathcal B_j}
{L(1,\psi_j,\mathrm{Ad})}+\text{(holomorphic)}+\text{(Eisenstein)}\;}$$

with spectral window $|t_j|\lesssim T_j=\sqrt D\le N^{j/(2k)}$
[HEURISTIC scaling]. Formally $\sum_D\mu(D)\lambda_j(D)D^{-s}
=1/L(s,\psi_j)$, so $\mathcal A_j$ is a *truncated inverse*
$L$-value (mollifier of length $N^{j/k}$), $\mathcal B_j$ is
$\approx L(\tfrac12,\psi_j)$ times a short Euler product over
$\ell\le z$, and $\mathcal A_j\mathcal B_j\approx1$
heuristically. $\mathcal A_j$ is a short Dirichlet polynomial,
**not** a Hecke eigenvalue, with no pointwise control and no
functional equation; replacing it by $L(\tfrac12,\psi_j)^{-1}$
pointwise is [FALSE as approximation, OPEN as estimate]. This
destroys the positivity $L(\tfrac12,\psi_j)^2\ge0$ that
Motohashi's formula has for $\tau\tau$ [PROVED identification]:
here the formal analogue is a *negative* moment
$\sum_j\lambda_j(N)L(\tfrac12,\psi_j)^{a-1}\widetilde\Phi(t_j)/
L(1,\mathrm{Ad})$ with mollifier length $N^{j/k}$ against family
size $T_j^2=N^{j/k}$ — ratio $1$, where moment theory needs a
small power (Blomer–Humphries–Khan–Milinovich: Dirichlet
polynomial length $q^{1/4}$ against family $\asymp q$)
[PROVED identification from cited ranges].

**Exact point of sign loss in estimation** [PROVED
identifications]. The spectral large sieve
$\sum_{|t_j|\le T}|\sum_m a_m\lambda_j(m)|^2\ll
M^\varepsilon(T^2+M)\sum_m|a_m|^2$ applied to $\mathcal A_j$
replaces $\mu(D)$ by $|\mu(D)|^2$: the parity-flipped
coefficient sequence has identical $L^2$ norm, exactly as
Type-I data cannot distinguish the twists of Stage 4. At the
balance point $M=N^{j/k}=T_j^2$ the bound is the diagonal bound
$2M^{1+\varepsilon}\|a\|^2$ — RMS $\mathcal A_j\asymp(\log
N)^{O(1)}$, no cancellation in $\mu(D)\lambda_j(D)$ extracted,
and the $T^2$ term is sharp in general (Eisenstein
contribution) [PROVED lit.]. Cauchy–Schwarz scaling from known
inputs [HEURISTIC scaling from PROVED inputs, prior DYAS]:

$$|E_j|\lesssim N^{1/2}T_j^{\,2}(\log N)^{O(1)}
=N^{1/2+j/k}(\log N)^{O(1)}\quad\text{vs needed }N/\log N.$$

$k=3$: $j=1$ gives $N^{5/6}$ (passes by $N^{1/6}$), $j=2$ gives
$N^{7/6}$ (overshoots by $N^{1/6}\log N$), $j=3$ gives $N^{3/2}$
(overshoots by $N^{1/2}\log N$); for every $k$, pieces
$j/k>1/2$ overshoot, worst $j=k$ by $N^{1/2}$ [DERIVABLE
arithmetic]. Joint cancellation *between* pieces is exactly
the parity content; no known theorem bounds the joint sum
below the sum of piece bounds [OPEN]. Available savings are
all too small [PROVED lit. / DERIVABLE arithmetic]: Weyl
subconvexity saves $C^{-1/12}$, here at best $N^{-1/12}$ against
$N^{-1/2}$ needed (even Lindelöf, $C^{-1/4}$, leaves $N^{1/4}$
overshoot and no sign [CONDITIONAL arithmetic]); bilinear
Kloosterman-fraction saving $N^{1/48}$ (DFI) improved to
$N^{1/20}$ (Bettin–Chandee) [PROVED lit.] against $N^{1/6}$
needed already at $j=2$ — short by $N^{7/60}$, and applicability
at fixed shift $N$ with $\mu_{\le z_0}$ coefficients is itself
[OPEN]; Kim–Sarnak $\theta=7/64$ is not the bottleneck.
Blomer–Khan reciprocity [PROVED lit.] trades level $q$ for
twist $\ell$ in twisted fourth moments
$\sum_{f\text{ level }q}L(\tfrac12,f)^4\lambda_f(\ell)
\rightsquigarrow\sum_{f\text{ level }\ell}L(\tfrac12,f)^4
\lambda_f(q)$, $q,\ell$ distinct odd primes: our sum is not
such a moment ($\mathcal A_j$ is not $\lambda_f(\ell)$,
$\mathcal B_j$ is not $L(\tfrac12)^2$, $N$ is a composite
growing shift, not a prime level/twist), so reciprocity has no
smaller family to move the deficit to [PROVED identification].
Dispersion [PROVED lit.: BFI level $4/7$, Maynard $3/5$, for
*fixed* residue $a$ and well-factorable weights] is
inapplicable as stated: here the residue is $a=N$, growing,
and the weights $\mu(d)\mathbf1_{d\mid P_z}$ are not
well-factorable [PROVED assessment, prior DYAS]; substituting
an averaged-over-moduli estimate for the pointwise fixed-$N$
estimate is the averaged-for-pointwise substitution, and the
sign dies at the Cauchy step in the table above regardless.

The exact missing estimate is unchanged [OPEN]:

> **(MISS-SPEC)** $E_{\rm spec}(N)$ above (all spectral parts,
> all HB pieces, $\mu$-truncations retained, no absolute values
> inside $\mathcal A_j$) satisfies
> $\limsup E_{\rm spec}(N)/(2W\log N)\le0.2025725-c$ in the
> §2.1 normalisation, uniformly in even $N$.
> [OPEN; EQUIVALENT-TO-MIN at known strength.]

## Stage 4. Observables distinguishing $\Omega=1$ from $\Omega=2$

Requirement: retain $p+m=N$ with $p$ prime, and separate
$m$ prime ($\Omega=1$, $\lambda=-1$) from $m$ semiprime
($\Omega=2$, $\lambda=+1$) on rough support. **What Type-I
information cannot detect** [PROVED lit. / MODEL]: Type-I data
are congruence sums $\sum_{d\mid m}a_m$, $d\le D$, and smooth
AP analogues. Selberg's extremal $a_m=(1+\lambda(m))/2$ (even
$\Omega$ only, $a_p=0$ for every prime $p$) satisfies the
classical sieve axiom (R) with $D=x^{1-\varepsilon}$ but fails
the bilinear axiom (B) [PROVED lit., Friedlander–Iwaniec].
Hence no argument using only (R)/Type-I data can prove a
positive prime lower bound: the data are identical, within
axiom accuracy, for the untwisted sequence and its
$1+\lambda$ twist. In DYAS normalisation the twist
$\rho_N(m)(1+\lambda(m))$ kills prime complements and doubles
semiprime ones: $\mathscr L^+/W\to+0.9152$, $R^+/W\to0.9152$
[HEURISTIC constants; MODEL ceiling PROVED as method-class
statement, prior DYAS]. The gap $0.9152-(-0.2026)=1.1178$ is
exactly the heuristic $R/W$: Type-I information sees $R$'s
scale and is blind to the split $R=G+S$ vs $\mathscr L=S-G$.
Any distinguishing observable must therefore contain genuinely
bilinear/spectral phase information beyond congruence sums —
Harman's formulation of the parity problem as Type-I vs
Type-II information [PROVED lit.].

Candidate observables, assessed:

1. **Signed bilinear form (Friedlander–Iwaniec axiom (B) /
   Harman Type-II).** Let $a_m^{(N)}=\phi((N-m)/N)
   \mathbf1_{N-m\text{ prime}}$ (complement sequence; $p+m=N$
   retained literally). Then $\sum_m a_m\Lambda(m)$ detects
   $m$ prime, i.e. Goldbach. FI's asymptotic sieve [PROVED
   lit.] proves the asymptotic from (R) plus the bilinear
   hypothesis, schematically
   $\sum_{u\sim M}\bigl|\sum_v\gamma(v)\mu(uv)a_{uv}\bigr|
   \ll A(\log)^{-2}$ for $M$ in a range around $\sqrt{x}$,
   $\gamma$ a truncated-$\mu$ convolution. Note the sign
   structure: $\mu(uv)$ signs are intact *inside* the $v$-sum;
   the absolute value is taken only afterwards, over $u$.
   This is the one template in the literature that provably
   breaks parity (primes $a^2+b^4$ [PROVED lit.]), because
   there the sequence has extra algebraic structure (Gaussian
   integers, quadratic characters) making (B) provable. Here
   $a_m^{(N)}$ is the prime-shifted sequence itself: (R) is
   prime distribution in APs $p\equiv N\pmod d$ (BV level
   $1/2$ on average over $d$, not the signed pointwise sum),
   and (B) at fixed $N$ is [OPEN; EQUIVALENT-TO-MIN at
   required strength]. Harman-sieve discarding is sign-blind
   for $\mathscr L$ (discarded Buchstab band $(1/4,1/3]$
   carries $-0.17048W$ of the $-0.20257W$ signed mass
   [HEURISTIC constants, prior DYAS]); Chen switching bounds
   $S$ above losing factor $\ge2/(1-\alpha)$ at any
   distribution level [PROVED arithmetic, prior DYAS]. Verdict:
   correct parity-breaking *shape*, no provable input at
   fixed $N$; assuming (B) here is [CIRCULAR] as a proof
   strategy, though not as a reformulation.

2. **Trace identity (Kuznetsov / Motohashi-shaped).** Exact
   identity, non-circular (spectrum of $SL_2(\mathbb Z)$
   defined independently of Goldbach), signs intact until
   estimation (Stage 3 table). Distinguishes $\Omega=1$ vs
   $2$ in principle because it *equals* $\mathscr L$
   (smoothed). But $\mu$ is not Hecke: there is no
   Motohashi identity with $\lambda$ in place of $\tau$,
   since $\zeta(2s)/\zeta(s)$ is not a GL(2) $L$-function
   [PROVED identification]; the output is the negative-moment
   form with mollifier/family ratio $1$ vs $1/4$ needed.
   Verdict: best *transformation* (exact, external data,
   $j=1$ piece passes scaling), estimate [OPEN] =
   (MISS-SPEC), overshoot $N^{1/6}$–$N^{1/2}$ on $j\ge2$
   pieces with known inputs [HEURISTIC scaling].

3. **Dispersion inequality.** Variance over moduli
   $\sum_{q\sim Q}|\psi_\phi(N;q,N)-\text{main}_q|^2$ measures
   distribution of $p$ in the residue class $N\bmod q$, i.e.
   $q\mid m$: squared Type-I data. By the twist extremal
   above, dispersion alone cannot distinguish $\Omega=1$
   from $\Omega=2$ [DERIVABLE assessment]: the twisted
   sequence has the same congruence data within (R) accuracy.
   BFI/Maynard levels $4/7$, $3/5$ [PROVED lit.] require fixed
   residue and well-factorable weights; here residue $a=N$
   grows and weights are $\mu(d)\mathbf1_{d\mid P_z}$.
   Verdict: wrong quantifier and parity-blind unless fed
   signed bilinear weights, at which point it becomes
   candidate 1 with the sign lost at Cauchy (Stage 3).

4. **Dual convolution ($\tau-3$, $\mu*\mathbf1_{\rm square}$).**
   $\tau(m)-3$ literally equals $-1$ on $\Omega=1$, $+1$ on
   $\Omega=2$ (distinct primes) on rough support [PROVED],
   and $\tau$ has Voronoi/Motohashi access. But the factor
   $\rho_N$ enforcing roughness has no Voronoi formula;
   expanding it returns $\mu(d)$, and dropping it destroys
   the $\Omega\le2$ truncation (§2.4) [DERIVABLE]. The
   $\mu(b)$ dual form has the symmetric defect: quadratic
   prime detection where $\mu(b)$ is short (§2.3). Verdict:
   exact reformulation, distinguishing power inseparable
   from the non-automorphic factor.

5. **Spectral sum with controllable coefficients
   (amplifier/mollifier design).** Choose coefficients to
   force positivity or single out $N$: impossible with known
   mechanisms [PROVED obstructions, prior DYAS]. Amplifying
   over forms singles out a form, not the integer $N$ — no
   known-large $\lambda_j(N)$ exists to gain on, and choosing
   $j$ depending on $N$ is [CIRCULAR]; amplifying over shifts
   $N'$ loses $\sqrt H$ extracting one $N$ from a window of
   size $H$ [PROVED arithmetic]; squaring the observable to
   force positivity ($L(\tfrac12)^2$-type) loses the sign of
   $\mathscr L$ and permits exceptional $N$. Net amplifier
   accounting: length-$L$ amplifier multiplies the Stage-3
   bound by $L$, gain at a distinguished target at most
   $L^{1/2}$, net loss $L^{1/2}$ when nothing is known-large
   at $N$ [HEURISTIC scaling]. Verdict: coefficients are
   controllable only at the cost of the sign or the
   quantifier.

Ranking [DERIVABLE assessment]: trace identity (2) is the best
transformation — exact, non-circular, sign-preserving until a
single identified estimation step; signed bilinear (1) is the
best parity-breaking template but its required input at fixed
$N$ is the missing estimate itself; (3)–(5) each lose the sign,
the quantifier, or the $\Omega$-truncation at an identified
step. Keeping the pre-Kuznetsov form as a *signed bilinear
Kloosterman form* $\sum_{c\lesssim N^{1/2}}\sum_w\alpha_w
S(-N,w;c)\Phi/c$ with $\alpha_w$ containing
$\mu(b)\mu(d)\mu_{\le z_0}^{*j}(D)$ grouped by dual frequency
$w$ [HEURISTIC grouping] is the same observable as (2) before
the trace formula; its estimation without Cauchy/large-sieve
$L^2$ is exactly (MISS-SPEC).

## Verdict

**Best transformation:** smoothing $+$ $\Lambda$ (prime powers
exact, $E_{\rm pp}=O(N^{1/2}\log N)$) $+$ Heath–Brown $+$
$\delta$-method $+$ Voronoi in divisor variables $+$ Kuznetsov,
keeping $\mu(b)\mu(d)$ (resp. $\mu_{\le z_0}^{*j}(D)\mu(d)$)
intact as coefficients through every exact identity, landing
on $E_{\rm spec}(N)$ of Stage 3. It is non-circular and the
sign information survives until estimation; it dies at
triangle/Cauchy–Schwarz/spectral-large-sieve $L^2$, where
$\mu$ signs are squared away and the parity twist becomes
indistinguishable [PROVED identifications].

**Exact remaining error:** $E(N)=\mathscr L(N)+0.2025725\,W(N)$;
MIN needs $\limsup E/W\le0.2025725-c$, one-sided, uniform in
even $N$ [EQUIVALENT-TO-MIN]. Spectrally: (MISS-SPEC) [OPEN].

**Strongest bound:** $\limsup E/W\le2.8432$ [PROVED, from
$|\mathscr L|\le2.6406W$], sign unknown; EH would give $1.5229$
[CONDITIONAL]; Type-I ceiling $1.1178$ with wrong sign [MODEL].
The spectral chain with known inputs does not improve the
constant: piece scalings $N^{5/6},N^{7/6},N^{3/2}$ against
needed $N/\log N$ [HEURISTIC scaling from PROVED inputs].

**Gap:** factor $14.04$ in $E/W$ ($2.8432$ vs $0.2025725$);
power gap $N^{1/6}$ (HB $j=2$) to $N^{1/2}$ (worst piece, every
$k$) times $\log N$ in the spectral estimation; mollifier/
family ratio $1$ vs $1/4$ the moment method needs; bilinear
Kloosterman saving $N^{1/20}$ available vs $N^{1/6}$/$N^{1/2}$
needed. **MIN, separation, and Goldbach remain unproved.**

## Claim ledger

| Claim | Label |
|---|---|
| Dual form $\mathscr L=\sum\mu(b)\mu(d)\mathbf1_{\rm prime}(N-a^2b)$, $d\mid a^2b$, $d\mid P_z$ | PROVED |
| Absolute dual mass $O(N\log^3N)$ crude, $\Theta(N\log N)$ heuristic, vs $W$ | PROVED bound; HEURISTIC size |
| $\Lambda$ prime-power correction exact, $E_{\rm pp}=O(N^{1/2}\log N)$, dual $O(N^{1/2+o(1)})$ | PROVED / DERIVABLE |
| $\mathcal O_\phi$ main $-0.405145W\int\phi$; needed error one-sided, $N/\log N$ scale | HEURISTIC constant; PROVED normalisation |
| One fixed $\phi$ one-sided bound $\Rightarrow G\ge c'W$; unsmoothing free | DERIVABLE; FALSE as stated |
| HB identity; pieces cancel jointly; worst piece $D\le N$ for every $k$ | PROVED |
| Type I/II/III classification at fixed $N$, original and dual | DERIVABLE |
| Dual dyadic ranges: no range with $\mu(b)$ short and prime variable linear | PROVED arithmetic |
| $b_N=\rho_N(\tau-3)+\mathbf1_{p^2}$; $\rho_N$ no Voronoi; dropping $\rho_N$ destroys $\Omega\le2$ | PROVED; DERIVABLE |
| $\delta$, Poisson, Voronoi (divisor), Kuznetsov identities; signs intact through them | PROVED machinery |
| Voronoi/Motohashi for $\mu_{\le z_0}$, $\rho_N\lambda$, $\lambda$ as Hecke | FALSE |
| $\mathcal A_j\approx L(\tfrac12,\psi_j)^{-1}$ pointwise; $\mathcal A_j$ Hecke eigenvalue | FALSE as approximation; OPEN as estimate |
| Spectral form $E_{\rm spec}$, window $T_j$, piece scalings $N^{1/2+j/k}$ | HEURISTIC schematic/scaling |
| Sign loss at Weil termwise / triangle / Cauchy / large-sieve $L^2$ | PROVED identification |
| Large sieve $(T^2+M)$ balance $M=T^2$; mollifier/family ratio $1$ vs $1/4$ | PROVED lit.; DERIVABLE |
| Blomer–Khan reciprocity applies to $E_{\rm spec}$ | FALSE (hypotheses fail); formal use CIRCULAR |
| Dispersion BFI $4/7$, Maynard $3/5$ apply at residue $a=N$, $\mu(d)$ weights | FALSE as stated |
| Bilinear Kloosterman saving $1/48$ DFI, $1/20$ Bettin–Chandee; applicability here | PROVED lit.; OPEN |
| Type-I data cannot distinguish $\Omega=1$ vs $2$; Selberg twist satisfies (R), fails (B) | PROVED lit. / MODEL |
| Twist extremal $\mathscr L^+/W\to+0.9152$; Type-I ceiling $E/W\le1.1178$ wrong sign | HEURISTIC constants; MODEL ceiling |
| FI axiom (B) / Harman Type-II at fixed $N$ for $a_m^{(N)}$ | OPEN; EQUIVALENT-TO-MIN strength; assuming it CIRCULAR |
| Amplifier singles out $N$; positivity by squaring retains sign | FALSE / PROVED obstruction |
| (MISS-SPEC) one-sided uniform spectral bound | OPEN; EQUIVALENT-TO-MIN |
| Strongest bound $\limsup E/W\le2.8432$, factor $14.04$; EH $1.5229$ | PROVED; CONDITIONAL |

## Sources

Internal (DYAS, 13 Dec 2026): `objective-spectral.md`
(constants, spectral scaling table, (MISS-SPEC), amplifier
accounting), `liouville-limit-transformations.md` (weighted
correlation, exactness ledger, dispersion/Harman assessments).

External (web search, 13 Dec 2026; URLs verbatim from search):

- Motohashi formula / binary additive divisor spectral
  decomposition $\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}+
  \sum_j b^{1/2}\lambda_j(b)L(\tfrac12,\psi_j)^2\widetilde
  V(t_j)/L(1,\psi_j,\mathrm{Ad})$:
  https://link.springer.com/article/10.1007/s00039-025-00714-0 ;
  https://arxiv.org/pdf/1612.01143
- Blomer–Khan, spectral reciprocity, twisted fourth moments
  level $q\leftrightarrow\ell$: https://arxiv.org/pdf/1706.01245
- Friedlander–Iwaniec, asymptotic sieve, axioms (R) and (B),
  Selberg $(1+\lambda)/2$ extremal:
  https://arxiv.org/pdf/math/9811186 ;
  primes $a^2+b^4$: https://pmc.ncbi.nlm.nih.gov/articles/PMC19742/
- Bombieri–Friedlander–Iwaniec dispersion, level $4/7$
  well-factorable, fixed residue (via Fiorilli survey):
  https://arxiv.org/pdf/1108.0439
- Harman sieve, Type-I/II decomposition, parity as Type-I vs
  Type-II information: https://arxiv.org/pdf/1907.02246 ;
  https://en.wikipedia.org/wiki/Parity_problem_(sieve_theory)
- Vaughan identity, Type-I/II pieces, Heath–Brown variant:
  https://encyclopediaofmath.org/wiki/Vaughan_identity
- $\delta$-symbol (DFI origin, Heath–Brown refinement):
  https://www.maths.dur.ac.uk/users/pankaj.vishe/2dDelta.pdf
- Kuznetsov formula and spectral large sieve
  (Deshouillers–Iwaniec) statements:
  https://arxiv.org/pdf/2509.05968 ;
  https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/large-sieve-inequalities-for-exceptional-maass-forms-and-the-greatest-prime-factor-of-n21/DC9B30CB4824955671C7B018C473863A
