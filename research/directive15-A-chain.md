# DYAS Directive 15, fragment A — the spectral chain, exactly

DYAS internal, 14 Dec 2026. Fragment A only: definitions,
normalisations, the Heath–Brown + $\delta$ + Voronoi +
Kuznetsov/Motohashi-shaped chain, what is exact and what is
schematic/heuristic, where the sign is lost, and the three core
sub-problems any continuation must solve. **Goldbach is NOT proved.
MIN is NOT proved. Separation is NOT proved. (MISS-SPEC) is NOT
proved. No new claim is made here unless labelled PROVED; scaling
statements are arithmetic from explicitly stated scaling
assumptions, not bounds on the actual pieces.**

Inputs read in full for the relevant sections:
`objective-spectral.md` (esp. §0–§3, (MISS-SPEC) ll.296–301,
verdict ll.509–534, shortfall ll.385–460),
`liouville-limit-obstruction-spectral.md` (esp. §3–§4, verdict
ll.687–704), `alternatives.md`, `liouville-dispersion.md`,
`routes/07-hybrids.md`, `minimum-theorem.md` §3,
`parity-duality-audit.md` ll.332–392 (gap table and
non-circularity gate).

Notation repair, applied throughout [PROVED identification of an
ambiguity in the sources]: the sources use $j$ both for a
Heath–Brown piece and for a spectral form $\psi_j$, and
$\mathcal A_j$ both ways at once (`objective-spectral.md` §3 boxed
display vs. the definition $\mathcal A_j\approx\sum_{D\le N^{j/k}}
\cdots$ below it). Here:

- $r\in\{1,\dots,k\}$ = Heath–Brown piece index;
- $f$ = spectral form (Maass $\psi_f$, holomorphic, or Eisenstein
  parameter), $t_f$ its spectral parameter, $\lambda_f(n)$ its
  normalised Hecke eigenvalues;
- $\lambda(m)=(-1)^{\Omega(m)}$ = Liouville, never a Hecke
  eigenvalue. $\Lambda$ = von Mangoldt.

With this repair the source's $\mathcal A_j,\mathcal B_j$ become
$\mathcal A_{f,r}$ (depends on form *and* piece) and
$\mathcal B_f$ (form only, at the schematic level; see §4.3 for
why even that is grouping-dependent). The obstruction note's
$\mathcal M_j(z_0)$ is a different grouping of the same residue
(one $\mu$-variable of length $z_0$, not the frozen product of
$r$ variables of length $z_0^r$); the two must not be identified
without the grouping computation, which does not exist in the
sources [OPEN].

## 1. Exact definitions: $\mathscr L(N)$, $W(N)$, $C_\phi(N)$,
$E_{\rm spec}(N)$, MIN, and the factor 14.04

$N$ even, $z=N^{1/3}$, $P_z=\prod_{\ell\le z}\ell$,
$\rho_N(m)=\mathbf 1_{(m,P_z)=1}$ ($z$-rough indicator),
$b_N(m)=\rho_N(m)\lambda(m)$,

$$\mathscr L(N)=\sum_{p\le N/2}b_N(N-p)=S(N)-G(N),\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad C_2=0.6601618\ldots$$

[PROVED definitions/identities, prior DYAS: $R=G+S$,
$\mathscr L=S-G$, $2G=R-\mathscr L$, since $z$-rough $m\le N$ has
$\Omega(m)\le2$.] Heuristic [HEURISTIC]:
$\mathscr L/W\to C_2(\ln2-1)=-0.2025725$, $G/W\to C_2$,
$S/W\to C_2\ln2=0.4575893$, $R/W\to C_2(1+\ln2)=1.1177511$.
Provable [PROVED, prior DYAS]: $|\mathscr L|\le R\le2.6406W$
(limsup form), sign unknown.

**(MIN)** $\mathscr L(N)\le-cW(N)$ for some $c>0$, all large even
$N$. Writing $\mathscr L=-0.2025725\,W+E(N)$ [PROVED algebra],

$$\text{(MIN)}\iff\limsup_{N\ \text{even}}E(N)/W(N)\le0.2025725-c
\quad\text{for some }c>0\qquad\text{[EQUIVALENT].}$$

**The factor 14.04, exactly** [PROVED arithmetic]: the trivial
bound gives $\limsup E/W\le2.6406+0.2025725=2.8432$, and
$2.8432/0.2025725=14.04$. EH-level sieve would give
$1.3203+0.2025725=1.5229$, factor $7.52$ [CONDITIONAL arithmetic].
**14.04 is the distance from the trivial bound to the needed
one-sided error room. It is not a measure of spectral closeness:**
the spectral piece scalings of §5 overshoot by powers of $N$,
i.e. taken piecewise they are worse than trivial, and the spectral
engine currently produces no bound on $\mathscr L(N)$ beyond
$|\mathscr L|\le2.6406W$ [PROVED status, obstruction verdict
ll.701–703]. "Strongest bet, factor 14, not close" must be read
with that distinction or it overstates the position.

### 1.1 The smoothed correlation actually fed to the spectrum

Fix $\phi\in C_c^\infty(0,1)$, $\int\phi=1$ (e.g. supported in
$[1/3,2/3]$, symmetric), and set

$$\mathcal C_\phi(N)=\sum_{n+m=N}\Lambda(n)\,b_N(m)\,\phi(n/N).$$

With singular series
$\mathfrak S(N)=2C_2\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
so $\mathfrak S(N)N/\log N=2C_2W(N)\log N$ [PROVED arithmetic],

$$\mathcal C_\phi(N)\ \text{heuristically}\
=(\ln2-1)\,\mathfrak S(N)\,\frac{N}{\log N}\int\phi
\;+\;E_\phi(N)
\qquad\text{[HEURISTIC main term]},$$

i.e. with $\int\phi=1$, $\mathcal C_\phi/(2\log N)$ is comparable
to the unordered $\mathscr L$: main term $-0.2025725\,W$.
**The error scale needed is $o(N/\log N)$ for an asymptotic, or
one-sided $E_\phi\le(1-\delta)|\text{main}|$ for MIN-strength —
not $o(N)$** [PROVED normalisation, `objective-spectral.md` §1].
Prime powers $n=p^k$, $k\ge2$, contribute $O(N^{1/2}\log N)$
[PROVED, trivial], negligible against $N/\log N$.

Normalisation discrepancies in the sources, flagged not merged:

- `liouville-limit-obstruction-spectral.md` §3.6/§4.2 and
  `liouville-dispersion.md` §E write the $\Lambda$-weighted main
  term as $(\ln2-1)\mathfrak S(N)N$ (resp. $c_w$) and the needed
  error as $o(N)$. That is the $\Lambda\Lambda$ normalisation
  (main $\mathfrak S(N)N$, cf. `alternatives.md` BL2) transplanted
  to $\Lambda\cdot b_N$, where it is too large by $\log N$:
  $o(N)$ error would swamp an $N/\log N$ main term and is **not
  sufficient** [PROVED arithmetic from §1.1]. `minimum-theorem.md`
  §3 and `objective-spectral.md` §1 already record this
  correction. This fragment adopts the corrected normalisation
  everywhere; the obstruction note's (MISS-SPEC) "$o(N)$"
  (ll.532–538) and verdict "$o(N)$ uniformly" (ll.695–696) are
  superseded as stated and must be rescaled before quotation.
- The obstruction note's Step-5 spectral sum (ll.510–515) has no
  $N^{1/2}$ prefactor and an unspecified transform
  $\widetilde w(t_j)$; its size cannot be compared with
  $E_{\rm spec}$ below until the grouping fixes the prefactor
  [OPEN]. It is a shape, not a normalisation.

### 1.2 $E_{\rm spec}$ and (MISS-SPEC), weakest form

$E_{\rm spec}(N)$ is defined only relative to a grouping:
$\mathcal C_\phi(N)=\text{main}+E_{\rm spec}(N)$ where main is
the §1.1 heuristic main term (equivalently, the assembled polar /
zero-frequency terms of §3, *if* that assembly is completed —
currently [HEURISTIC identification], §3 Step 2) and
$E_{\rm spec}$ is everything else: all Heath–Brown pieces after
polar subtraction, all three parts of the spectrum, sieve
truncation remainder, dual tails, endpoint/unsmoothing error.
Any statement about $E_{\rm spec}$ that omits one of those
components is a statement about a different quantity.

> **(MISS-SPEC), weakest (MIN-strength) form**
> (`objective-spectral.md` ll.296–301, notation repaired):
> $E_{\rm spec}(N)$ as above — all three parts of the spectrum,
> all Heath–Brown pieces jointly, $\mu$-truncations retained, no
> absolute values inside $\mathcal A_{f,r}$ — satisfies
> $\limsup E_{\rm spec}(N)/(2W\log N)\le0.2025725-c$ for some
> $c>0$, uniformly in even $N$. [OPEN; EQUIVALENT at known
> strength to the minor-arc bound / BL1(ii), prior DYAS.]

This is formally much weaker than an asymptotic
($E_{\rm spec}=o(N/\log N)$): the error may be up to
$(1-\delta)|\text{main}|$, $\delta=c/0.2025725$
[`minimum-theorem.md` §3, PROVED implication]. It does not help
today, because every known spectral bound is absolute-value /
family-$L^2$ and overshoots by a logarithm or a power (§5–§6).

Transfer back is not free [PROVED identification; OPEN estimate]:
one fixed $\phi$ with
$\mathcal C_\phi\le-c_\phi\mathfrak S(N)N/\log N$ gives a smoothed
statement, **not MIN**. Letting $\phi\to\mathbf1_{(0,1/2)}$
re-imports endpoint strips whose provable bound is
$O(\delta\log N\cdot W)$ (Brun–Titchmarsh scale) against heuristic
$O(\delta W)$. "Smoothed MIN $\iff$ MIN modulo unsmoothing" is
FALSE as stated for a single $\phi$; the unsmoothing is itself
unproved at $o(W)$. What is EQUIVALENT is: smoothed asymptotic
for this $\phi$ $\iff$ minor-arc integral for this $\phi$ is
$o(N/\log N)$ uniformly in $N$, given major-arc evaluation
[EQUIVALENT, standard circle-method identification].
Parseval sizing [PROVED arithmetic]:
$\|S(\alpha)\|_2^2=\sum\Lambda(n)^2\asymp N\log N$,
$\|A(\alpha)\|_2^2=\sum b_N(m)^2=R(N)\asymp W\asymp N/\log^2N$
(upper bound $2.6406W$ PROVED), so Cauchy–Schwarz on the minor
arcs gives $|E_\phi|\ll N/\sqrt{\log N}$, overshooting the main
term $N/\log N$ by $\asymp\sqrt{\log N}$, with no sign. Every
spectral bound below is an attempt to recover this
$\sqrt{\log N}$ — and then a constant factor more, one-sidedly —
at a single $N$.

## 2. Exact algebraic preliminaries: exposing divisor structure

Two exact identities drive the chain. Both are exact; the parity
content lives in what they leave behind.

**(a) The $b_N$ side is a divisor function in disguise.**
On $z$-rough $m\le N$, $\Omega(m)\le2$ [PROVED, $z^3=N$], and
$\tau(m)=2,4,3$ for $m$ prime, product of two distinct primes,
$p^2$ respectively. Hence [PROVED, elementary]

$$b_N(m)=\rho_N(m)\bigl(\tau(m)-3\bigr)+\mathbf 1_{m=p^2,\,p>z}.$$

The square term contributes $O(N^{1/2}\log N)$ to
$\mathcal C_\phi$ [PROVED, trivial], negligible. The main term
must come from $\rho_N(\tau-3)$: $\tau$ has a Voronoi formula,
but $\rho_N(m)=\sum_{d\mid\gcd(m,P_z)}\mu(d)$ [PROVED identity]
does not — it is a sieve coefficient. Expanding,
$b_N(m)=\sum_{d\mid P_z}\mu(d)\mathbf1_{d\mid m}(\tau(m)-3)
+\text{sq}$, with $d$ ranging over squarefree $z$-smooth
integers, in principle up to $N$. Truncating at
$d\le D_{\rm sieve}$ is a sieve-weight approximation whose
remainder is parity-scale unless $D_{\rm sieve}$ is large (§5).
This is the first place parity re-enters: $\tau$ is automorphic
(Eisenstein coefficients), $\rho_N$ is not [PROVED
identification].

**(b) The $\Lambda$ side via Heath–Brown.** For $z_0=N^{1/k}$,
$n\le N$ [PROVED identity, convolution algebra;
`routes/07-hybrids.md` §5],

$$\Lambda=\sum_{r=1}^{k}(-1)^{r-1}\binom{k}{r}\,
\mu_{\le z_0}^{*r}*\log*\mathbf 1^{*(r-1)}.$$

Take $k=3$, so $z_0=N^{1/3}=z$ aligns with $\rho_N$:

| piece $r$ | coeff. | $\mu$-variables | divisor-like variables | frozen $\mu$-product $D$ |
|---|---|---|---|---|
| 1 | $+3$ | $\mu_{\le z_0}$ | $\log$ | $D\le N^{1/3}$ |
| 2 | $-3$ | $\mu_{\le z_0}^{*2}$ | $\log*\mathbf 1$ | $D\le N^{2/3}$ |
| 3 | $+1$ | $\mu_{\le z_0}^{*3}$ | $\log*\mathbf 1^{*2}$ | $D\le N$ |

Freezing the $\mu$-variables at product $D$ (coefficient
$\mu_{\le z_0}^{*r}(D)$: a convolution of $r$ truncated $\mu$'s,
each factor $\le z_0$ and squarefree — so $D\le z_0^r$ and the
coefficient is a signed integer counting signed factorisations,
*not* $\mu(D)$ [PROVED from the definition]), the remaining
variable has length $\asymp N/D$ and is a generalised divisor
function ($\log*\mathbf1^{*(r-1)}$, Dirichlet series a derivative
of $\zeta(s)^r$), which has a Voronoi formula with polar main
terms [PROVED machinery]. **The pieces cancel jointly**: each
piece's polar main term is of size $\gg N/\log N$ (logarithmic
factors from the divisor variables), and only the alternating
sum gives $\Lambda$'s main term; bounding pieces separately
before subtracting their polar mains is FALSE as a route [PROVED
identification, prior DYAS]. Below, $E_r$ always means piece $r$
*after* its polar main $M_r$ is subtracted, and
$\sum_r(\text{coeff})\,M_r+\text{($b$-side polar)}=\text{§1.1 main}$
[HEURISTIC identification of the polar bookkeeping; the joint
evaluation is standard major-arc technology, not re-derived in
the sources — OPEN as written].

For general $k$: piece $r$ has $D\le N^{r/k}$. Larger $k$ shrinks
each $\mu$-variable but the worst piece $r=k$ always has
$D\le N$; $k=1$ is the degenerate exact identity
$\Lambda=\mu*\log$ with $D\le N$ and no truncation benefit at
all. This invariance is the spectral form of the parity wall
(§6.1) [PROVED arithmetic from the identity].

Also record: $\lambda$ has Dirichlet series $\zeta(2s)/\zeta(s)$
[PROVED, Euler product], i.e. $\lambda=\mu*\mathbf1_{\rm square}$
as convolution — a ratio of $\zeta$-values, not the coefficient
sequence of any GL(2) form. $\Lambda$ has series
$-\zeta'/\zeta$. Neither has an automorphic spectral expansion
[PROVED identification]. Motohashi's formula works for
$\tau*\tau$ precisely because $\tau$ *is* Eisenstein
coefficients; here both sides must first be divisorised by
(a),(b), and the residue is $\mu$-truncations on both sides.

## 3. The transformation chain, step by step

Each step is labelled EXACT (proved identity/formula, phases
intact), SCHEMATIC (shape and sizes as shown, transforms
suppressed, grouping-dependent), or HEURISTIC (scaling or
identification not derived). The chain as a whole has **not**
been carried out in the literature for $\Lambda\cdot b_N$; there
is no published derivation of the final spectral expansion
[OPEN, `objective-spectral.md` ll.292–294]. For $\tau\tau$ it is
Motohashi [PROVED lit.].

**Step 1: $\delta$-method [EXACT machinery, SCHEMATIC
application].** Detect $n+m-N=0$ by the
Duke–Friedlander–Iwaniec / Heath–Brown $\delta$-symbol: for
$Q\ge1$ (take $Q=N^{1/2}$, the balanced choice; $Q=N^\theta$
trades dual lengths, §6.1),

$$\delta_{h=0}=c_QQ^{-2}\sum_{q\ge1}\sideset{}{^*}\sum_{a\bmod q}
e(ah/q)\,h\!\left(\frac qQ,\frac{h}{Q^2}\right),\qquad
c_Q=1+O(Q^{-A}),$$

$h(x,y)\ll x^{-1}$, $h(x,y)=0$ for $x>\max(1,2|y|)$, so
effectively $q\lesssim Q$ when $|h|\lesssim N=Q^2$. Insert
$h=n+m-N$ into $\mathcal C_\phi$ with $\Lambda$ replaced by HB
piece $r$ and $b_N$ by §2(a). Fourier-expanding $h$ in its
second variable introduces an integral over a shift
$t/Q^2\asymp t/N$ in both additive twists. Schematically,

$$\mathcal C_\phi^{(r)}\approx Q^{-2}\sum_{q\lesssim Q}
\sideset{}{^*}\sum_{a\bmod q}e(-aN/q)\int
\mathcal A^{(r)}\!\left(\tfrac aq+\tfrac{t}{Q^2}\right)
\mathcal B\!\left(\tfrac aq+\tfrac{t}{Q^2}\right)\widehat h\,dt,$$

where $\mathcal A^{(r)}(\alpha)=\sum_n\alpha_r(n)e(n\alpha)
\phi(n/N)$, $\alpha_r$ the HB piece, and
$\mathcal B(\alpha)=\sum_m b_N(m)e(m\alpha)\phi((N-m)/N)$
[SCHEMATIC: exact $h$-transforms suppressed]. The $\delta$-symbol
is a smoothed circle method; its off-diagonal *is* the minor
arcs after Voronoi dualisation [EQUIVALENT identification,
`routes/07-hybrids.md` §2]. No cancellation is created by this
rewriting; phases are intact but nothing is gained yet.

**Step 2: Voronoi / Poisson in the divisor variables [EXACT
formula, HEURISTIC scaling].** Freeze $\mu$-product $D$ on the
$\Lambda$ side and sieve divisor $d$ on the $b$ side. The
divisor variable has length $X\asymp N/D$ (resp. $N/d$), modulus
$q\lesssim Q=N^{1/2}$. Voronoi for generalised divisor functions
[PROVED machinery] turns
$\sum_{x\sim X}\tau_r(x)e(ax/q)w(x/X)$ into polar terms (zero
frequency; these assemble into $M_r$ and the §1.1 main term —
assembly HEURISTIC as noted) plus a dual sum over frequencies

$$u\ll\frac{q^2}{X}N^\varepsilon\asymp DN^\varepsilon
\qquad\text{(resp. }v\ll dN^\varepsilon\text{)}$$

with phase $e(-\bar au/q)$ and a Bessel/Hankel transform of $w$
[HEURISTIC scaling from the proved Voronoi formula: dual length
$q^2/X$ is the standard truncation]. Smoothness of $\phi$ makes
the tail $u\gg DN^\varepsilon$ negligible [PROVED machinery,
conditional on the grouping]. Note the asymmetry: $r=1$ has dual
length $\le N^{1/3}$, $r=3$ has dual length up to $N$. The
$\mu$-variables themselves are *not* dualised; they ride along
as coefficients $\mu_{\le z_0}^{*r}(D)$, $\mu(d)$. Voronoi
applies to the divisor-like pieces ($\mathbf1,\log,\tau$) but
not to $\rho_N\lambda$ or $\mu_{\le z_0}$ as a whole
[obstruction §4.4.3, PROVED identification]: whichever side
carries $\lambda/\mu$, that side survives as arbitrary
coefficients.

**Step 3: Kloosterman sums [SCHEMATIC].** The $a$-sum now reads,
schematically,

$$\sideset{}{^*}\sum_{a\bmod q}e(-aN/q)\,e(-\bar a(u+v)/q)
=S(-N,\,u+v;\,q)\qquad\text{[SCHEMATIC, sign conventions
grouping-dependent]},$$

a Kloosterman sum with one argument exactly $-N$ — the target
integer enters here, and only here — and the other argument
$w=u+v$ built from dual frequencies and frozen $\mu$/sieve
variables. (Alternative groupings give $S(u,v;q)$ with an extra
phase $e(-aN/q)$ unabsorbed; the invariant content is: one
Kloosterman argument is $\asymp N$, the other is
$\ll\max(D,d)$, modulus $c=q\lesssim N^{1/2}$.) Termwise Weil
bound $|S(-N,w;c)|\le\tau(c)(N,w,c)^{1/2}c^{1/2}$ [PROVED lit.]
applied before summing over $c$ loses $\asymp c^{1/2}$ per
modulus against the cancellation Kuznetsov extracts; Weil alone
is the $\sqrt{\log N}$-overshoot of §1.2 in Kloosterman
coordinates [PROVED identification]. **This is a sign-loss
point if used; the exact chain does not use it.**

**Step 4: Kuznetsov [EXACT formula, SCHEMATIC input].** Sum over
moduli $c$ of $c^{-1}S(-N,w;c)\,\Phi(4\pi\sqrt{Nw}/c)$, where
$\Phi$ is the combined Bessel transform from Step 2 and the
$\delta$-weight. Kuznetsov's trace formula [PROVED formula]
converts this — with the *full* spectrum: Maass forms,
holomorphic forms, Eisenstein series for $SL_2(\mathbb Z)$,
plus diagonal/degenerate terms — to a spectral sum with Hecke
eigenvalues $\lambda_f(N)\lambda_f(w)$ and transform
$\widetilde\Phi(t_f)$. Truncating the spectrum at any $T$ is an
approximation whose tail must be bounded and included in
$E_{\rm spec}$ [gate criterion 7, §7]; the sources' window
below is where $\widetilde\Phi$ is non-negligible, not a licence
to discard the rest. The Bessel transition
$t_f\asymp\sqrt{Nw}/c$ with $c\asymp N^{1/2}$, $w\ll D$ gives the
effective spectral window

$$|t_f|\lesssim T_r:=\sqrt D\le N^{r/(2k)}\qquad
\text{[HEURISTIC scaling]},$$

so for $k=3$: $T_1\le N^{1/6}$, $T_2\le N^{1/3}$,
$T_3\le N^{1/2}$. Family size in the window is $\asymp T_r^2$
(Weyl law [PROVED lit.]).

**Step 5: Motohashi-shaped assembly [HEURISTIC schematic].**
Reassembling the frozen variables into Dirichlet polynomials in
$\lambda_f(\cdot)$ (Hecke multiplicativity, schematic), the
off-diagonal takes the form

$$\boxed{\;
E_{\rm spec}(N)\;\approx\;
N^{1/2}\sum_{r=1}^{k}(-1)^{r-1}\binom{k}{r}
\sum_{f}\widetilde\Phi_r(t_f)\,
\frac{\lambda_f(N)\,\mathcal A_{f,r}\,\mathcal B_f}
{L(1,\psi_f,\mathrm{Ad})}
\;+\;\text{(hol)}+\text{(Eis)}+\text{(tails/remainders)}\;}
\qquad\text{[HEURISTIC schematic]}$$

modelled on Motohashi's proved $\tau\tau$ decomposition
$\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}+\sum_f
b^{1/2}\lambda_f(b)L(1/2,\psi_f)^2\widetilde V(t_f)/
L(1,\psi_f,\mathrm{Ad})+\cdots$ [PROVED lit.]. Here $b=N$ gives
the $N^{1/2}\lambda_f(N)$ factor, and the two $L(1/2,\psi_f)$
factors are replaced by $\mathcal A_{f,r}\mathcal B_f$ (§4). The
alternating HB coefficients are written explicitly because
§6.2 turns on them; the sources' boxed display absorbs them
into "$E_{\rm spec}\approx N^{1/2}\sum_j\cdots$", which hides
the joint-cancellation structure. Every symbol in the box
except $N^{1/2}\lambda_f(N)/L(1,\mathrm{Ad})$ is
grouping-dependent: $\widetilde\Phi_r$, the split
$\mathcal A_{f,r}\mathcal B_f$, the exponent of
$L(1/2,\psi_f)$ inside $\mathcal B_f$, and the contents of
"(tails/remainders)" are **not derived** [OPEN].

## 4. $\mathcal A_{f,r}$ and $\mathcal B_f$: truncated Möbius is
not Hecke

### 4.1 $\mathcal A_{f,r}$ — a truncated inverse $L$-value

$$\mathcal A_{f,r}\approx\sum_{D\le N^{r/k}}
\frac{\mu_{\le z_0}^{*r}(D)\,\lambda_f(D)}{D^{1/2}}
\times(\log\text{-derivative factors})
\qquad\text{[HEURISTIC identification]}.$$

Formally $\sum_D\mu(D)\lambda_f(D)D^{-s}=1/L(s,\psi_f)$
[PROVED Euler-product identity for $\Re s$ large], so
$\mathcal A_{f,r}$ is a *truncated inverse* $L$-value — a
mollifier of length $M_r:=N^{r/k}$ — approximating
$L(1/2,\psi_f)^{-1}$ in shape only. Precisely what it is not
[PROVED identifications]:

- **Not a Hecke eigenvalue.** $\lambda_f(D)$ is a Hecke
  eigenvalue sequence in $D$; the $\mu_{\le z_0}^{*r}$-weighted
  Dirichlet polynomial in those eigenvalues is not
  $\lambda_f(\text{anything})$, has no multiplicativity in $f$,
  no functional equation, and no pointwise control. The
  truncation at $z_0$ per variable is far too short for the
  Euler product for $1/L(1/2,\psi_f)$ to have converged;
  $\mathcal M_f(z_0)\approx L(1/2,\psi_f)^{-1}$ and
  $\mu_{\le z_0}\approx\mu$ are both FALSE as usable
  approximations at $s=1/2$ [gate criterion 7].
- **Not sign-definite.** In Motohashi, $L(1/2,\psi_f)^2\ge0$
  as a real square in the $SL_2(\mathbb Z)$ normalisation
  [PROVED lit. usage]. $\mathcal A_{f,r}$ is a short signed Dirichlet
  polynomial; multiplying by it destroys the positivity that
  moment bounds exploit. Positivity tricks therefore fail
  [PROVED identification, prior DYAS].
- **Not removable.** Dropping the truncation (replacing
  $\mu_{\le z_0}$ by $\mu$) or bounding pieces separately
  destroys the cancellation between HB pieces — the parity
  information — exactly as bounding operator components
  separately lost $(\log N)^2$ in the operator route
  [`routes/07-hybrids.md` §5, PROVED identification].

### 4.2 The obstruction note's $\mathcal M_f(z_0)$

$$\mathcal M_f(z_0)=\sum_{d\le z_0}\frac{\mu(d)\lambda_f(d)}
{d^{1/2}}\times(\text{smooth/log factors})\qquad\text{[SKETCH]}$$

(obstruction ll.521–528, $j\to f$). This is the $r=1$,
single-variable version: length $z_0=N^{1/3}$, family window
$T_1^2=N^{1/3}$. For $r\ge2$ the frozen-product grouping gives
length $N^{r/k}$ against window $T_r^2=N^{r/k}$; a grouping that
dualises some $\mu$-variables instead would move length between
$\mathcal A$ and the dual frequency $w$, changing both
$\mathcal A_{f,r}$ and $T_r$. No grouping in the sources
achieves length $\ll$ window (§6.1); whether one exists is part
of the open problem, not a bookkeeping choice.

### 4.3 $\mathcal B_f$ — the $b$-side factor

$$\mathcal B_f\approx L(1/2,\psi_f)\times
(\text{sieve factor from }\rho_N)
\qquad\text{[HEURISTIC identification]}.$$

The $L(1/2,\psi_f)$ shape comes from $\tau$ being Eisenstein
coefficients (Voronoi dual of $\tau$ reassembles to central
values, as in Motohashi). The "sieve factor" is **not computed**
in the sources: expanding $\rho_N$ via §2(a) introduces a second
truncated-$\mu$ polynomial $\sum_{d\mid P_z}\mu(d)\lambda_f(d)
d^{-1/2}$-type factor with $d$ in principle up to $N$ and dual
frequency $v\ll d$; truncating at $D_{\rm sieve}$ leaves a
remainder that is main-term scale at every
$D_{\rm sieve}\ll N^{1/2}$ the Cauchy scaling tolerates
($s=\log D_{\rm sieve}/\log z=1.5<2$, $f(s)=0$ [PROVED sieve
ceiling, prior DYAS]). So $\mathcal B_f$ as written is the
optimistic branch of an unmade choice: either $\mathcal B_f$
contains a long second mollifier-like factor, or $E_{\rm spec}$
contains a parity-scale sieve remainder. Heuristically
$\mathcal A_{f,r}\mathcal B_f\approx1$ (inverse times value);
the exponent of $L(1/2,\psi_f)$ in any exact version is
grouping-dependent and **not claimed** [OPEN]. In the
obstruction note's grouping the same ambiguity appears as
$L(1/2,\psi_f)^a\mathcal M_f(z_0)$, $a\in\{1,2\}$ not derived
(ll.517–520): formally net exponent $a-1\in\{0,1\}$ after
$\mathcal M_f\approx L^{-1}$. The two groupings agree that the
net object is a *negative-moment-shaped* sum (§6.3) and on
nothing more precise.

## 5. What known inputs give, piece by piece [HEURISTIC scaling
from PROVED inputs]

Available inputs [all PROVED lit., URLs in
`objective-spectral.md` Sources]: spectral large sieve
(Deshouillers–Iwaniec)
$\sum_{|t_f|\le T}|\sum_m a_m\lambda_f(m)|^2\ll
M^\varepsilon(T^2+M)\sum_m|a_m|^2$ (harmonic weights;
holomorphic/Eisenstein analogues; local form
$\ll(K\Delta+M)\|a\|^2$); Weyl law $\#\{|t_f|\le T\}\asymp T^2$;
Kim–Sarnak $|\lambda_f(n)|\le\tau(n)n^{7/64}$ (Deligne
$\theta=0$ holomorphically);
$(\log(2+|t_f|))^{-1}\ll L(1,\psi_f,\mathrm{Ad})\ll\log(2+|t_f|)$
(Hoffstein–Lockhart) so $1/L(1,\mathrm{Ad})$ costs only
logarithms; cubic moment
$\sum_{T\le t_f\le T+1}L(1/2,\psi_f)^3\ll T^{1+\varepsilon}$
(Ivić; Conrey–Iwaniec), hence
$L(1/2,\psi_f)\ll(1+|t_f|)^{1/6+\varepsilon}$; BHKM Motohashi
for Dirichlet $L$-functions with Dirichlet-polynomial twists of
length $q^{1/4}$ against family $\asymp q$; Blomer–Khan spectral
reciprocity (level $\ell\leftrightarrow$ twist $q$ family
moments); bilinear Kloosterman saving $N^{1/48}$ (DFI) /
$N^{1/20}$ (Bettin–Chandee) balanced [PROVED lit. as surveyed;
2026 claims of $N^{1/16}$–$N^{1/12}$ unrefereed, not relied on].

Cauchy–Schwarz scaling, *if* the §3 grouping is completed, with
$\mathcal A_{f,r},\mathcal B_f$ of RMS size $(\log N)^{O(1)}$
over $|t_f|\le T_r$ (large sieve for $\mathcal A$;
cubic/second moments for $\mathcal B$) and
$\sum_{|t_f|\le T}|\lambda_f(N)|^2/L(1,\mathrm{Ad})\asymp T^2$
assumed:

$$|E_r|\ \lesssim\ N^{1/2}\cdot T_r\cdot T_r(\log N)^{O(1)}
=N^{1/2}T_r^{\,2}(\log N)^{O(1)}=N^{1/2+r/k}(\log N)^{O(1)}
\qquad\text{[HEURISTIC scaling]}.$$

| piece | $T_r$ window | scaling bound | vs needed $N/\log N$ | label |
|---|---|---|---|---|
| square $m=p^2$; prime powers $n=p^k$ | — | $O(N^{1/2}\log N)$ | negligible | PROVED |
| polar / zero-frequency (main) | — | main $+$ $O(\text{main}/\log N)$ via $\sum_{d\le z_0}\mu(d)/d=O(1/\log N)$ (PNT) | acceptable *if* joint polar assembly completed | PROVED machinery; assembly OPEN |
| HB $r=1$ ($k=3$), Maass+hol+Eis | $N^{1/6}$ | $N^{5/6}(\log N)^{O(1)}$ | passes by $N^{1/6}$ | HEURISTIC scaling |
| HB $r=2$ | $N^{1/3}$ | $N^{7/6}(\log N)^{O(1)}$ | overshoots $N^{1/6}\log N$ | HEURISTIC scaling; bound OPEN |
| HB $r=3$ (worst, any $k$: $r=k$) | $N^{1/2}$ | $N^{3/2}(\log N)^{O(1)}$ | overshoots $N^{1/2}\log N$ | HEURISTIC scaling; bound OPEN |
| holomorphic | weight $\le T_r$ | same scaling, $\theta=0$ | same as Maass rows | HEURISTIC scaling |
| Eisenstein / continuous | $|t|\le T_r$ | same, $\int_{|t|\le T}|\zeta(1/2+it)|^4\ll T\log^4T$ [PROVED lit.] | same, extra logs | HEURISTIC scaling |
| exceptional Maass ($t_f\in i(0,7/64]$) | — | if level raised, $\ll N^{1/2+7/64}(\log N)^{O(1)}$ (Kim–Sarnak) | not the bottleneck | PROVED lit. bound |
| sieve truncation $d\le D_{\rm sieve}$ | $\sqrt{D_{\rm sieve}}$ | needs $D_{\rm sieve}\ll N^{1/2}$; there $s=1.5$, $f(s)=0$: remainder main-term scale | constant-factor overshoot, wrong sign possible | PROVED sieve ceiling |
| dual tail $u\gg DN^\varepsilon$ | — | negligible by smoothness of $\phi$ | passes | PROVED machinery, cond. on grouping |
| endpoint/unsmoothing $\phi\to\mathbf1$ | — | $O(\delta\log N\cdot W)$ provable vs $O(\delta W)$ needed | overshoots by $\log N$ | PROVED bound scale; needed OPEN |

Caveat [PROVED identification]: the scaling assumes
$\widetilde\Phi_r(t_f)=O(1)$ on its window and $\lambda_f(N)$
RMS $O(1)$ over the family. The large sieve alone, with a
single coefficient at $m=N$, gives only
$\sum_{|t_f|\le T}|\lambda_f(N)|^2/L(1,\mathrm{Ad})\ll T^2+N$,
which for $T^2\ll N$ is worse than the $T^2$ used above by the
factor $N/T^2$; recovering $T^2$ requires transform decay and
the correlation between $\lambda_f(N)$ and $\mathcal A_{f,r}$
to be exploited jointly — part of (MISS-SPEC), not a known
input. The table is therefore an *optimistic* scaling for what
known inputs could give after a completed grouping, not a
proved bound on any piece [OPEN]. There is no slack here to
spend: the one-coefficient-at-$N$ term is a deficit, not a
reserve (§6.1).

Needed saving over this scaling: $N^{1/6}$ for $r=2$ ($k=3$),
$N^{1/2}$ for $r=k$ (any $k$), each times $\log N$, then
one-sided with constant $<1$ relative to main [PROVED
arithmetic from the scaling]. On the market [PROVED lit.]:
Weyl subconvexity saves $C^{-1/12}$ in conductor
$C\asymp T^2\le N$, at best $N^{-1/12}$ once, against
$N^{-1/2}$ needed; even full Lindelöf ($C^{-1/4}$) on one
$L$-factor leaves $N^{1/4}$ overshoot and no sign [Lindelöf
OPEN/CONDITIONAL]. Bilinear Kloosterman $N^{1/20}$ vs
$N^{1/6}$ needed already at $r=2$: short by $N^{7/60}$; vs
$N^{1/2}$ at $r=k$: short by $N^{9/20}$ [PROVED arithmetic];
applicability to these sums (coefficients containing
$\mu_{\le z_0}$, shift fixed at $N$, moduli to $N^{1/2}$) is
itself OPEN. GRH/EH: $\theta$-only inputs do not cross the
twist at $\mathscr L/W=+0.9152$ [PROVED ceiling for Type-I];
EH leaves $E/W\le1.5229$, factor $7.52$, sign unseen.

## 6. The three core sub-problems

Any continuation of this engine must solve all three. They are
stated as sub-problems with their exact quantitative content;
none is solved, and no partial progress on one substitutes for
another.

### 6.1 Sub-problem 1: beat the large sieve at its balance point
— mollifier/family ratio $1$ vs. the $1/4$ moment theory needs

For piece $r$, mollifier length $M_r=N^{r/k}$ and family size
$T_r^2=N^{r/k}$ coincide [HEURISTIC scaling, §3–§5], so the
spectral large sieve bound $(T^2+M)\|a\|^2$ is $\asymp2M\|a\|^2$:
the diagonal bound. RMS $\mathcal A_{f,r}\asymp(\log N)^{O(1)}$,
and **no cancellation in $\mu(D)\lambda_f(D)$ is extracted** —
the signs of $\mu$, i.e. the parity information, are discarded
when $|a_D|^2$ is taken [PROVED identification,
`objective-spectral.md` ll.385–392]. Improving the constant $2$
would not help; the $T^2$ term is sharp in general (Eisenstein
contribution) [PROVED lit. for the inequality; sharpness
standard]. A power is needed, from an input that sees the
$\mu$-signs jointly with $\lambda_f(N)$.

In exponent-ratio form: $\log M_r/\log(\text{family})=1$ here,
whereas BHKM-type moment theory handles Dirichlet polynomials
of length $q^{1/4}$ against family $\asymp q$ — ratio $1/4$
[PROVED identification from cited ranges,
`objective-spectral.md` ll.426–438]. Closing the ratio gap
requires one of: (i) a mollifier of length
$\approx(\text{family})^{1/4}=N^{r/(4k)}$ that still represents
the HB residue — but truncating $\mu$ that short breaks the HB
identity and the remainder is parity-scale (§2, §4.1); (ii) a
family $\gg M_r$ at no cost — but enlarging $T$ enlarges the
Cauchy bound $N^{1/2}T^2$ (§5) and the local large sieve
$(K\Delta+M)$ only helps by *narrowing* $\Delta$, i.e.
averaging over fewer forms, the opposite of pointwise $N$; or
(iii) a genuinely new estimate for
$\sum_f\widetilde\Phi_r(t_f)\lambda_f(N)\mathcal A_{f,r}
\mathcal B_f/L(1,\mathrm{Ad})$ that beats large-sieve-plus-
Cauchy at $M=T^2$ with phases intact. (iii) is the honest form
of the sub-problem [OPEN].

Parameter choices do not decouple the balance [HEURISTIC
scaling arithmetic from §3]:

- **Order $k$.** $M_r=T_r^2=N^{r/k}$ for every $r,k$; the worst
  piece $r=k$ always has $M_k=N$, $T_k=N^{1/2}$. Larger $k$
  adds pieces and binomial coefficients $\binom{k}{r}$ to the
  joint sum (§6.2) without moving any ratio.
- **$\delta$-method $Q=N^\theta$.** Dual length
  $u\ll q^2/X\asymp DN^{2\theta-1}$ and Bessel transition
  $t_f\asymp\sqrt{Nw}/c$ with $w\asymp u$, $c\asymp N^\theta$
  give $T\asymp\sqrt D$ independently of $\theta$: $\theta$
  trades dual length against modulus range and leaves
  $M=T^2$ invariant. $\theta\ne1/2$ also unbalances the
  $\delta$-symbol error terms, which must be re-bounded in any
  exact version [OPEN as written].
- **Smoothing $\phi$.** Smoothness buys rapid decay of
  $\widetilde\Phi_r$ outside the window and negligible dual
  tails [PROVED machinery, conditional on grouping]; it moves
  constants and logarithms, not the window centre
  $T_r=\sqrt D$ set by the Bessel transition, and narrowing
  $\phi$'s support shrinks the main term it can see while the
  unsmoothing cost (§1.2) grows. Weight optimisation at fixed
  two-variable structure is FALSE as a gap-closer
  [`routes/07-hybrids.md` §4].
- **One coefficient at $N$.** The assumed
  $\sum_{|t_f|\le T}|\lambda_f(N)|^2/L(1,\mathrm{Ad})\asymp T^2$
  is not available from the large sieve, which gives $T^2+N$
  (§5 caveat). For $r<k$ this is an additional deficit factor
  $N/T_r^2=N^{1-r/k}$ in the $L^2$ input, recoverable only by
  exploiting $\lambda_f(N)$–$\mathcal A_{f,r}$ correlation
  jointly — i.e. by solving the sub-problem, not by citing it.

### 6.2 Sub-problem 2: joint alternating-sum cancellation, not
piecewise bounds

The target is the joint sum

$$\sum_{r=1}^{k}(-1)^{r-1}\binom{k}{r}E_r
\ \le\ (1-\delta)\,|\text{main}|
\qquad\text{one-sided, uniform in even }N,$$

with $E_r$ piece $r$ after polar subtraction, all signs
retained: HB alternating signs, $\mu$-signs inside
$\mathcal A_{f,r}$, $\lambda_f(N)$, $\mathcal B_f$ — **not**
$\sum_r|E_r|$, and not any single $|E_r|$ [PROVED
identification of the target from §2(b); estimate OPEN].
Pieces with $r/k>1/2$ overshoot in scaling for every $k$
(needed $1/2+r/k<1$), worst $r=k$ by $N^{1/2}\log N$;
joint cancellation *between* pieces is exactly the parity
content, and no known theorem bounds the joint sum below the
sum of the piece bounds [OPEN, `objective-spectral.md`
ll.393–398]. In scaling terms the joint sum must cancel to
$o(\text{main})$ / $\le(1-\delta)|\text{main}|$ from pieces
whose absolute scalings exceed main by up to $N^{1/2}\log N$ —
a cancellation factor of that size, one-sided, at every large
even $N$. The polar mains cancel jointly too (§2), so the
cancellation cannot be relocated into the main-term assembly.
Any argument that bounds pieces separately — however good the
piece bound — has already lost the sign at this step and
cannot reach MIN without a further joint input. This is the
same failure mode as dropping the $\mu$-truncation and as
bounding operator components separately [PROVED
identifications, prior DYAS].

### 6.3 Sub-problem 3: no Motohashi identity for $\lambda$ — an
honest $\lambda$-weighted / negative-moment reciprocity is open

There is no Motohashi-type identity with Liouville $\lambda$
in place of $\tau$, because $\zeta(2s)/\zeta(s)$ is not a
GL(2) $L$-function and $\Lambda$ ($-\zeta'/\zeta$) is not a
Hecke eigenvalue sequence [PROVED identification,
`objective-spectral.md` ll.426–430]. The $\tau\tau$ formula
cannot be transplanted: its proof uses that both factors are
Eisenstein coefficients, so Voronoi duals reassemble into
$L(1/2,\psi_f)^2\ge0$ with the shift entering cleanly as
$\lambda_f(b)$. Here the formal analogue is a *negative
moment*

$$\sum_f\frac{\lambda_f(N)\,L(1/2,\psi_f)^{a-1}\,
\widetilde\Phi(t_f)}{L(1,\psi_f,\mathrm{Ad})},
\qquad a\in\{1,2\}\ \text{grouping-dependent, not claimed},$$

with the $L^{-1}$ realised only as the truncated mollifier
$\mathcal A_{f,r}$ of length $N^{r/k}$ against family size
$T_r^2=N^{r/k}$ [HEURISTIC formal analogue; identity OPEN].
Blomer–Khan reciprocity and BHKM are proved for family moments
(level $\ell\leftrightarrow$ twist $q$; Dirichlet-polynomial
twists of length $q^{1/4}$); here the dual family would have
size $\asymp w\le N$ with twist $N$ — no smaller family exists
to move to [PROVED identification]. The honest sub-problem is
therefore: *derive* (not assert) a reciprocity / spectral
identity for the $\lambda$-weighted correlation in which
$\lambda_f(N)$ and the short Dirichlet polynomial
$\mathcal A_{f,r}$ appear explicitly, with all transforms,
tails, and the $\mathcal B_f$ sieve factor computed, and then
bound it one-sidedly and uniformly in $N$ — or prove the
bound directly. Asserting the identity with coefficients
defined to encode the error is CIRCULAR (the Hypothesis-S
failure mode [`routes/07-hybrids.md` §7]); asserting the bound
is (MISS-SPEC) restated. Naming the target a "negative-moment
reciprocity" does not advance it [OPEN].

This is nevertheless the strongest bet on the map
[assessment, prior DYAS]: the spectrum of $SL_2(\mathbb Z)$ is
defined independently of Goldbach, so a bound proved there
would be genuinely new cancellation, not a change of
coordinates (`alternatives.md` §3). Strongest bet $\ne$ close:
factor $14.04$ in $E/W$ from the trivial bound (§1), power
overshoots $N^{1/6}$–$N^{1/2}$ in piece scaling (§5), ratio $1$
vs. $1/4$ in mollifier/family (§6.1), sign unseen throughout.

## 7. Sign-loss ledger and the non-circularity gate

### 7.1 Where the sign is lost, in chain order

Exact steps (phases intact): HB identity, $b_N=\rho_N(\tau-3)
+\text{sq}$, $\rho_N$ Möbius expansion, $\delta$-symbol,
Voronoi formulae, Kuznetsov with full spectrum [PROVED
machinery]. Sign is lost — or would be, in every known
completion — at:

1. **Smoothing/unsmoothing**: endpoint strips bounded
   absolutely (Brun–Titchmarsh), $\log N$ overshoot (§1.2).
2. **Polar assembly**: joint cancellation of piece polar mains
   assumed, not carried out; bounding pieces before polar
   subtraction destroys parity (§2).
3. **Sieve truncation** of $\rho_N$ at $D_{\rm sieve}$:
   remainder parity-scale, wrong sign possible (§4.3).
4. **Piecewise estimation** of HB pieces: triangle inequality
   over $r$ discards the alternating signs (§6.2).
5. **Weil bound** termwise on Kloosterman sums before summing
   over moduli: $c^{1/2}$ loss per modulus (§3 Step 3).
6. **Spectrum truncation** at $T_r$ without a one-sided tail
   bound included in $E_{\rm spec}$ (§3 Step 4).
7. **Cauchy–Schwarz separation** of $\lambda_f(N)$ from
   $\mathcal A_{f,r}\mathcal B_f$: phases between the three
   factors discarded (§5).
8. **Spectral large sieve**: $|a_D|^2$ discards $\mu$-signs at
   coefficient level; family $L^2$, absolute (§6.1). This is
   the one-logarithm parity deficit in spectral coordinates,
   matching Parseval (§1.2) and the Type-I twist (§7.2).
9. **Moment bounds** on $\mathcal B_f$/$L(1/2,\psi_f)$:
   absolute values; positivity of $L(1/2)^2$ destroyed by
   $\mathcal A_{f,r}$ (§4.1).
10. **Pointwise Hecke bounds** (Kim–Sarnak) termwise: absolute,
    overshoots by a power unless $T$ tiny, but
    $\widetilde\Phi$ forces $T$ up to $N^{r/(2k)}$
    [obstruction §4.3].
11. **Bilinear Kloosterman bounds**: absolute coefficients,
    averaged ranges, shift-$N$ uniformity not covered (§5).
12. **Amplification / family averaging**: averages over forms,
    shifts, characters, or zeros; no known-large quantity
    singles out $N$; extracting one $N$ from an RMS bound
    loses $\sqrt H$ over a window of size $H$ [PROVED
    obstructions, `objective-spectral.md` §6]. Averaged
    (MISS-SPEC) is the almost-all theorem, already PROVED by
    other means; uniformity in the single growing shift $N$ is
    the content.
13. **Subconvexity / reciprocity inputs**: absolute-value
    savings in family moments; no sign at fixed $N$ (§5, §6.3).

Even a bound $|E_{\rm spec}|\ll N/\log N$ with a large constant
would not give MIN; MIN needs the one-sided constant
$<0.2025725$ in $E/W$ [PROVED identification].

### 7.2 The gate: name the input false in the countermodel

Every idea continuing this fragment must pass the
non-circularity gate (`parity-duality-audit.md` ll.357–392)
before it is entertained, in particular the **twist test**
(criterion 3): *identify the input that is false for the
parity-twist countermodel $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=+0.9152$* (twist $1+\lambda(m)$: kills primes,
doubles semiprimes, matches all Type-I congruence data at any
level $\theta\le1$ [MODEL extremal; ceiling PROVED for the
method class]). If no such input exists, the argument is
Type-I in disguise and cannot work. Applied here [PROVED
identifications]:

- The large sieve, Weyl law, Kim–Sarnak, cubic moments, BHKM,
  Blomer–Khan, bilinear Kloosterman bounds, Weil bound, and
  GRH/EH distribution inputs are general theorems / hypotheses
  that remain true for the twisted coefficients; none is false
  in the countermodel, so none — alone or combined by
  absolute-value steps — can imply MIN. This is why §5's
  scalings cannot be repaired by better constants.
- The only candidate input false in the countermodel is
  (MISS-SPEC) itself (equivalently the joint one-sided bound
  of §6.2 / the negative-moment bound of §6.3): for the
  twisted sequence the corresponding error is
  $+1.1178W$ in $\mathscr L/W$ terms, on the wrong side. That
  input is OPEN and EQUIVALENT at known strength to minor-arc
  control / BL1(ii). Citing it unlabelled is CIRCULAR (gate
  criterion 4); proving it from inputs true in the
  countermodel is impossible without an additional
  parity-sensitive ingredient, which must then be named and
  itself pass the twist test.
- Remaining gate criteria, all binding on any continuation:
  (1) quantifier $\forall$ even $N\ge N_0$, no family/window/
  moduli average at the decisive step without a proved
  transfer; (2) sign retained through the decisive estimate,
  total absolute-value loss $<\delta\cdot0.20257W$;
  (4) every input PROVED independently or labelled CONDITIONAL
  with strength compared to MIN; (5) final error
  $\le(1-\delta)C_2(1-\ln2)W$, explicit $\delta>0$,
  logarithmic losses fatal unless compensated by a proved
  power saving; (6) $N$-dependence ($\mathfrak S(N)$,
  roughness and ordering boundaries, residue $a=N$ growing)
  controlled uniformly, including adversarial $N$ classes;
  (7) dualisation honesty: full spectrum/moduli or truncation
  errors included in $E$ and bounded one-sidedly; no
  $\mathcal M_f\approx L(1/2)^{-1}$, $\mu_{\le z_0}\approx\mu$,
  or positivity claim for non-Hecke coefficients.

**Dead routes do not revive.** Sieve/Type-I at any
$\theta\le1$ (incl. GRH/EH as distribution inputs), dispersion
with fixed residue, $\delta$-method alone, amplification over
forms/shifts/characters/zeros, averaged Chowla /
Hardy–Littlewood–Chowla (wrong quantifier and geometry:
fixed-shift translation vs. reflection at growing $N$),
Motohashi $\tau\tau$ transplant / positivity, smoothing-weight
optimisation, transference at fixed sum, function-field
transfer, probabilistic prediction, and computation are each
PROVED ceilings, wrong-quantifier, or FALSE as implications in
prior DYAS (`alternatives.md`, `liouville-dispersion.md`,
`routes/07-hybrids.md`); re-entering them inside spectral
language does not change their label. A hybrid is non-circular
only if it supplies a distinguishing amplifier, consumable
extra structure, or a one-sided inequality
[`routes/07-hybrids.md` §0] — and passes the twist test above.

**Lean scope.** No formalisation of (MISS-SPEC), of a
Motohashi-type identity for $\lambda$, or of any spectral
estimate is attempted or claimed in this fragment. Finite
algebraic shadows (HB convolution identity, amplifier
inequality) are identified in `routes/07-hybrids.md` §9 as
kernel-checkable in principle; they carry no analytic content
and are not progress toward (MISS-SPEC).

## 8. Verdict for fragment A

The chain HB + $\delta$ + Voronoi + Kuznetsov is exact through
Step 4 as machinery and schematic/heuristic at Step 5 assembly:
normalisations are now pinned ($\mathcal C_\phi$ main
$(\ln2-1)\mathfrak S(N)N/\log N$, $E_{\rm spec}$ measured
against $2W\log N$, (MISS-SPEC) one-sided
$\limsup E_{\rm spec}/(2W\log N)\le0.2025725-c$), notation
collisions ($r$ vs. $f$, $\mathcal A_{f,r}$ vs.
$\mathcal M_f(z_0)$) are repaired, and the sources' $o(N)$
statements are flagged as superseded. What remains is not
bookkeeping: (1) beat the spectral large sieve at its balance
point $M_r=T_r^2$, mollifier/family ratio $1$ against the $1/4$
moment theory needs, with $k$, $Q=N^\theta$, $\phi$, and the
one-coefficient-at-$N$ deficit all shown not to decouple it;
(2) prove joint alternating-sum cancellation across HB pieces,
one-sided and uniform in $N$, instead of piecewise absolute
bounds that overshoot by $N^{1/6}$–$N^{1/2}$; (3) derive an
honest $\lambda$-weighted / negative-moment reciprocity —
$\zeta(2s)/\zeta(s)$ is not GL(2), there is no Motohashi
identity to transplant, and $\mathcal A_{f,r}$ is a truncated
Möbius polynomial, not a Hecke eigenvalue, with positivity
destroyed. Every known input is true in the twist countermodel
$G'=0$, $S'=0.9152W$ and therefore cannot close MIN; the input
that would is (MISS-SPEC), OPEN and EQUIVALENT at known
strength. Spectral $\lambda$ negative moment with short
mollifier remains the strongest bet and is not close: factor
$14.04$ in $E/W$ from the trivial bound, power overshoots in
piece scaling, sign unseen. **MIN, separation, and Goldbach
remain unproved.**

## Claim ledger

| Claim | Label |
|---|---|
| $\mathscr L=S-G$, $W$, $|\mathscr L|\le2.6406W$; heuristic $-0.2025725$ | PROVED / HEURISTIC as marked |
| MIN $\iff\limsup E/W\le0.2025725-c$; factor $14.04$ ($7.52$ EH) | EQUIVALENT; PROVED/CONDITIONAL arithmetic |
| $\mathcal C_\phi$ main $(\ln2-1)\mathfrak S(N)N/\log N$; needed $o(N/\log N)$ / one-sided | HEURISTIC main; PROVED normalisation |
| Sources' $\Lambda b_N$ main $O(N)$, error $o(N)$ sufficient | FALSE as stated (superseded; too weak by $\log N$) |
| Single-$\phi$ smoothed MIN $\Rightarrow$ MIN | FALSE as stated |
| $b_N=\rho_N(\tau-3)+\mathbf1_{p^2}$; $\rho_N$ Möbius expansion; square term negligible | PROVED |
| HB identity; $\delta$-symbol; Voronoi; Kuznetsov (full spectrum) | PROVED machinery |
| Polar assembly $\sum_r M_r+\text{$b$-polar}=\text{main}$ | HEURISTIC identification; OPEN as written |
| Dual lengths $u\ll D$; window $T_r\le N^{r/(2k)}$; $Q$-invariance of $T_r\asymp\sqrt D$ | HEURISTIC scaling |
| Boxed spectral form with $\mathcal A_{f,r},\mathcal B_f$; exponent $a$ | HEURISTIC schematic; $a$ NOT claimed |
| Motohashi $\tau\tau$; BHKM ($q^{1/4}$ vs $q$); Blomer–Khan | PROVED lit. |
| Motohashi identity for Liouville $\lambda$ | FALSE as stated (no GL(2) $L$-function); negative-moment form OPEN |
| $\mathcal A_{f,r}$ truncated inverse $L$-value; not Hecke, not sign-definite, no pointwise control | HEURISTIC identification; PROVED identifications as marked |
| $\mathcal B_f\approx L(1/2,\psi_f)\times$sieve factor | HEURISTIC; sieve factor not computed, OPEN |
| Large sieve $(T^2+M)$; Weyl; Kim–Sarnak $7/64$; cubic moment/Weyl $1/6$ | PROVED lit. |
| Piece scalings $N^{1/2+r/k}(\log N)^{O(1)}$; overshoots $N^{1/6}$, $N^{1/2}$ | HEURISTIC scaling from PROVED inputs |
| $\sum_{|t_f|\le T}|\lambda_f(N)|^2/L(1,\mathrm{Ad})\asymp T^2$ | NOT available (large sieve gives $T^2+N$); part of MISS-SPEC |
| Mollifier/family ratio $1$ here vs $1/4$ BHKM | PROVED identification from cited ranges + HEURISTIC scaling |
| Joint alternating-sum one-sided bound (§6.2) | OPEN; EQUIVALENT-strength target |
| Bilinear Kloosterman $1/48$, $1/20$ | PROVED lit.; applicability here OPEN |
| Amplifier singles out $N$ | FALSE / PROVED obstruction |
| Twist countermodel $G'=0$, $S'=0.9152W$; gate criteria | MODEL; ceiling PROVED for method class; checklist DERIVABLE |
| (MISS-SPEC) one-sided uniform bound | OPEN; EQUIVALENT at known strength to minor arcs / BL1(ii) |
| GRH/EH $\Rightarrow$ MIN by known derivation | OPEN; $\theta$-only route PROVED ceiling |

## Sources

Internal (DYAS, 13–14 Dec 2026): `objective-spectral.md`,
`liouville-limit-obstruction-spectral.md`, `alternatives.md`,
`liouville-dispersion.md`, `routes/07-hybrids.md`,
`minimum-theorem.md`, `parity-duality-audit.md` — constants,
ceilings, (MISS-SPEC) formulation, amplifier obstructions,
gate criteria, dead-route labels. External literature as cited
in `objective-spectral.md` Sources (Motohashi, BHKM,
Blomer–Khan, spectral large sieve, Kuznetsov, $\delta$-symbol,
Voronoi, Kim–Sarnak, cubic moment, Hoffstein–Lockhart,
bilinear Kloosterman, amplifier, Liouville Dirichlet series);
no external source was re-derived or newly relied on in this
fragment.
