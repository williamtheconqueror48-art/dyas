# DYAS — Bilinear Möbius estimate after the gcd collapse

Commissioned by Vansh, 13 Dec 2026. Inputs read first:
`parity-duality.md`, `parity-duality-dualisation.md`,
`parity-duality-transformations.md`, `parity-duality-audit.md`,
`minimum-theorem.md`, `objective-attempt.md`.
**Goldbach is NOT proved. MIN is NOT proved. Separation is NOT
proved.** No Goldbach, MIN, pointwise Chowla, GRH, or
Elliott–Halberstam is assumed anywhere below; conditional inputs
are labelled CONDITIONAL, recent unrefereed claims REPORTED.
Labels: PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / OPEN /
CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND (finite
computation only).

Notation: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S(N)-G(N)$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.6601618\ldots$ Target (MIN): $\mathscr L(N)\le-cW(N)$,
some $c>0$, all large even $N$ [OPEN]. Heuristic
$\mathscr L/W\to C_2(\ln2-1)=-0.2025725$ [HEURISTIC]; provable
$|\mathscr L|\le2.6406W$, sign unknown [PROVED, prior DYAS].

## Verdict

1. **The absolute bound as posed, for every dyadic $B$, is the
   wrong target** [HEURISTICALLY FALSE at useful constants;
   PROVED insufficient as stated]. Dyadic blocks with
   $B\le N^{1/2}$ carry the main term itself: per dyadic block
   $\asymp W/\log N$ with a negative density for
   $N^{\alpha}$, $\alpha\in(0,1/2)$, and blocks with $B=O(1)$
   are heuristically $\asymp N/\log N=W\log N$ before
   cancellation across blocks. An absolute bound
   $|S(B)|\le\varepsilon W/\log N$ for all $B$ with small
   $\varepsilon$ contradicts the heuristic main term; with
   large $\varepsilon$ it bounds $|\mathscr L|$ and cannot give
   the sign. The bound must either subtract an explicit main
   term $M_B$, or be restricted to the tail $B>N^{1/2}$ and
   paired with a one-sided main-range bound (§2).
2. **Exact weakest sufficient pair** [PROVED implication;
   both inputs OPEN]: with $S(B)$ the $a=1$ dyadic block of §1,
   $$S_{\le\sqrt N}\le-\eta W,\qquad
     |S(B)|\le\delta\,W/\log N\ \ \forall\ \text{dyadic }
     \sqrt N<B\le N,\qquad \eta>\frac{\delta}{2\ln2},$$
   implies MIN with $c=\eta-\delta/(2\ln2)-o(1)$. E.g.
   $\eta=0.10$, $\delta=0.05$ gives $c\approx0.064$ for large
   $N$. Heuristically $\eta$ can approach $0.2025725$ and
   $\delta$ can be arbitrarily small [HEURISTIC], because the
   signed density vanishes for $\alpha>1/2$ (§3, numeric §1.3).
3. **No known bilinear Möbius estimate supplies either input
   at fixed $N$.** Vaughan/Heath–Brown, dispersion, large
   sieve, Bombieri–Vinogradov, spectral/Kuznetsov,
   Friedlander–Iwaniec (B), Harman Type-II, Möbius in APs,
   Green–Tao nilsequences, Matomäki–Radziwiłł,
   Matomäki–Radziwiłł–Tao / Tao logarithmically averaged
   Chowla, and Lichtman averaged shifted primes each fail on
   quantifier, residue, weights, range, or sign — quantified
   in §§4–6. The missing estimate is a fixed-$N$,
   reflection-form, smooth-cofactor Hardy–Littlewood–Chowla
   correlation; it is parity-sensitive and passes the twist
   test only through the main-range/main-term clause (§7).

## 1. Exact $\alpha$, the $a=1$ reduction, dyadic blocks

### 1.1 Exact coefficient [PROVED, prior DYAS dualisation]

After $\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$,
$\lambda(m)=\sum_{a^2b=m}\mu(b)$, $d_1=\gcd(d,b)$,
$d=d_1d_2$, $b=d_1b'$, sign collapse
$\mu(b)\mu(d)=\mu(b')\mu(d_2)$, and summing $d_2$ exactly:

$$\mathscr L(N)=\sum_{a,d_1,b'}\mu(b')\,
\alpha_{a,d_1}^{(b')}\,
\mathbf 1_{\mathrm{prime}}(N-a^2d_1b'),$$

where the exact arithmetic coefficient is

$$\alpha_{a,d_1}^{(b')}=
\mathbf 1\bigl[a\ge1,\ d_1\ge1,\ b'\ge1,\
d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\
P_z(a)\subseteq P(d_1b'),\
N/2\le a^2d_1b'\le N-2\bigr],$$

$P_z(a)=\{\ell\le z:\ell\mid a\}$, $P(\cdot)$ the set of prime
divisors. Three points are load-bearing and are routinely lost
in a generic "bilinear form" transcription:

- $\alpha$ **depends on $b'$**, through $(d_1,b')=1$ and the
  coverage condition $P_z(a)\subseteq P(d_1b')$. It is not a
  coefficient $\alpha_{a,d_1}$ independent of $b'$ unless the
  coprimality/coverage is split by assigning each prime of
  $P_z(a)$ to $d_1$ or to $b'$ (a finite set of sub-sums, each
  with a divisibility condition on $b'$). Any estimate quoted
  for arbitrary bounded $\alpha_{a,d_1}$ independent of $b'$
  is a different, generally stronger, statement.
- $d_1$ squarefree is essential [PROVED by counterexample at
  $N=100$ if dropped, dualisation §3.1]; $d_1$ is **unsigned**
  (the gcd collapse removed $\mu(d_1)$), $z$-smooth, and
  **Correction (bilinear-closure.md §1):** $(d_1b',N)=1$ does
  NOT hold automatically on prime-complement terms. A common
  prime factor of $a^2d_1b'$ and $N$ divides the prime
  complement $q=N-a^2d_1b'$, hence equals $q$ itself: diagonal
  terms with $\gcd(a^2d_1b',N)=q$, $q\mid N$ prime,
  $a^2d_1b'=N-q$ occur (e.g. $N=2p$, $a=d_1=1$, $b'=p$).
  Grouped by $m=N-q$ their total contribution is
  $O(\omega(N))=o(W)$; see bilinear-closure.md §1 for the exact
  gcd partition and dependent-argument audit.
- Ranges [PROVED]: $a\le\sqrt{N-2}$, $d_1b'\le N-2$,
  $a^2d_1b'\in[N/2,N-2]$ pins each variable given the other
  two. Grouping by $t=d_1b'$ at fixed $a$ recovers
  $\rho\lambda$ identically (local factor $1+x-x=1$ at
  $\ell\le z$) [PROVED]: rearrangement creates no
  cancellation; cancellation across dyadic $B$ for fixed $t$
  is exact and must not be destroyed by per-block triangle
  inequalities.

### 1.2 The $a$ variable: drop $a>1$ before dyadic decomposition [PROVED]

Grouping by $m=a^2d_1b'$ first, the $a>1$ part of the dual sum
equals $\sum_{m:\ \mathrm{sqpart}(m)>1}\rho_N(m)\lambda(m)$.
If $\rho_N(m)\ne0$ then $m$ is $z$-rough, $\Omega(m)\le2$
($z^3\approx N$), and $a>1$ forces $m=r^2$ with $r>z$ prime
($a$ prime $>z$, squarefree kernel $1$; kernel $>z$ would give
$m>z^2\cdot z=N$). Hence

$$\mathscr L(N)=S_{\mathrm{all}}^{(a=1)}(N)+O(\sqrt N),
\qquad O(\sqrt N)=o(W)\ \text{[PROVED]},$$

where $S^{(a=1)}$ is the dual sum restricted to $a=1$
(coverage vacuous). **Per dyadic block this reduction is
false**: $a>1$ terms cancel across blocks, not inside one
block, and retaining $a$ up to $N^{1/4}$–$N^{1/2}$ inside a
block manufactures a quadratic prime-value problem
($N-a^2d_1b'$ prime in $a$, Bunyakovsky-hard pointwise
[OPEN lit.]) that the total sum does not contain. The
archive-ready object is therefore the $a=1$ block

$$\boxed{\ S(B):=\sum_{B<b'\le2B}\mu(b')
\sum_{d_1}\alpha_{1,d_1}^{(b')}\,
\mathbf 1_{\mathrm{prime}}(N-d_1b')\ }$$

$\alpha_{1,d_1}^{(b')}=\mathbf1[d_1\ z$-smooth sqfree,
$(d_1,b')=1$, $d_1b'\in[N/2,N-2]]$, dyadic $B=2^j$, and
$\mathscr L=S_{b'=1}+\sum_{j\ge0}S(2^j)+O(\sqrt N)$ [PROVED],
the $b'=1$ term belonging to the main range below. If $a$ is
retained at all, truncate $a\le\log^3N$ **before** dualising
(cost $O(N/\log^3N)=o(W)$ [DERIVABLE, dualisation §5.2]) and
carry the $a>1$ main-term density explicitly; do not bound
$a$-summed blocks absolutely.

### 1.3 Scales: unsigned mass, signed density, numeric profile

Write $B=N^\alpha$, $D\asymp N/B=N^{1-\alpha}$ for the $d_1$
scale. Unsigned block mass (triangle inequality) is
$\Theta(W\log N)$ per dyadic block for $\alpha$ bounded away
from $0,1$ [HEURISTIC; total unsigned $\Theta(N)=\Theta(W\log^2N)$,
dualisation §5.1], while the signed block is heuristically

$$S(N^\alpha)=f(\alpha)\,W\,\frac{\ln2}{\log N}
+o\!\left(\frac{W}{\log N}\right),\qquad
\int_0^1f(\alpha)\,d\alpha=C_2(\ln2-1)=-0.2025725
\ \text{[HEURISTIC]},$$

with $f(\alpha)<0$ substantial on $(0,1/2)$ and
$f(\alpha)\approx0$ on $(1/2,1]$ [HEURISTIC]. The threshold
$\alpha=1/2$ is the modulus threshold: $b'\le\sqrt N$ is
Type-I/BV modulus range and carries the main term;
$b'>\sqrt N$ is Type-II range with vanishing main-term
density. Cancellation required per block, main term
subtracted or tail: unsigned $\asymp c(\alpha)W\log N$ down
to error $\varepsilon W/\log N$, a factor
$\asymp(c(\alpha)/\varepsilon)\log^2N$.

Finite check [VERIFIED-TO-BOUND; exact enumeration, $a=1$
blocks, $N=10^8$, $z=464$, $W=392941$,
$S_{\mathrm{all}}^{(a=1)}/W=-0.2574$; finite-$N$ drift
$-0.709/\log N$ accounts for most of the excess over
$-0.2025725$]:

| $\alpha$ bin | signed$/W$ | $f\approx$ signed$/W/0.05$ | cumulative$/W$ | unsigned$/W$ |
|---|---:|---:|---:|---:|
| 0.00–0.05 | $+0.1273$ | $+2.55$ | $+0.1273$ | 0.13 |
| 0.05–0.10 | $-0.0643$ | $-1.29$ | $+0.0630$ | 0.06 |
| 0.10–0.15 | $-0.0845$ | $-1.69$ | $-0.0215$ | 0.08 |
| 0.15–0.20 | $-0.0544$ | $-1.09$ | $-0.0759$ | 0.14 |
| 0.20–0.25 | $-0.0607$ | $-1.22$ | $-0.1366$ | 0.17 |
| 0.25–0.30 | $-0.0455$ | $-0.91$ | $-0.1821$ | 0.23 |
| 0.30–0.35 | $-0.0316$ | $-0.63$ | $-0.2138$ | 0.30 |
| 0.35–0.40 | $-0.0246$ | $-0.49$ | $-0.2384$ | 0.43 |
| 0.40–0.45 | $-0.0067$ | $-0.13$ | $-0.2452$ | 0.56 |
| 0.45–0.50 | $-0.0112$ | $-0.22$ | $-0.2563$ | 0.72 |
| 0.50–0.55 | $+0.0012$ | $+0.02$ | $-0.2552$ | 0.88 |
| 0.55–0.65 | $-0.0019$ | $-0.02$ | $-0.2571$ | 2.22 |
| 0.65–0.85 | $-0.0039$ | $-0.02$ | $-0.2610$ | 7.91 |
| 0.85–1.00 | $+0.0036$ | $+0.02$ | $-0.2574$ | 9.83 |

Reading [HEURISTIC + VERIFIED-TO-BOUND]: essentially all
signed mass is at $\alpha\le1/2$; the tail $\alpha>1/2$ is
$\approx0$ signed against unsigned mass $\approx20W$ in
$0.05$-bins ($\approx0.9W$ per dyadic block at $\alpha\approx0.6$,
i.e. $c(\alpha)\approx0.05$ in $cW\log N$). The
$\alpha\to0$ spike is the $b'=1$ smooth-complement count,
$\asymp N/\log N$ heuristically, cancelled by small-$b'$
blocks; per-dyadic main-term formulae are only meaningful
for $\alpha$ bounded away from $0$, with small $\alpha$
handled cumulatively. No closed form for $f$ is derived
here; $f$ is the local-factor/Dickman-model density
calibrated by $\int f=-0.2025725$, and any use of $f$ as a
main term must fix it by that model, not existentially
(§7, circularity).

## 2. Corrected sufficient estimates [PROVED implications]

**Weakest pair (primary missing estimate).** Let
$S_{\le\sqrt N}=S_{b'=1}+\sum_{B\le\sqrt N}S(B)$ over dyadic $B=2^j$, $j\ge0$.
Assume, uniformly for large even $N$:

- (BIL-MAIN) $S_{\le\sqrt N}\le-\eta W(N)$ for some fixed
  $\eta>0$ [OPEN];
- (BIL-TAIL) $|S(B)|\le\delta W(N)/\log N$ for every dyadic
  $\sqrt N<B\le N$ [OPEN],

with $\eta>\delta/(2\ln2)$. Tail blocks number
$\le\frac{\log N}{2\ln2}+1$, so
$|\sum_{B>\sqrt N}S(B)|\le\delta W/(2\ln2)+o(W)$, and with
§1.2, $\mathscr L\le-(\eta-\delta/(2\ln2)-o(1))W$: MIN, hence
$G\ge cW>0$ [PROVED implication]. Numerics:
$\eta=0.10,\delta=0.05\Rightarrow c\approx0.064$;
heuristic limits $\eta\to0.2025725$, $\delta\to0$
[HEURISTIC]. Splitting at $N^{\alpha_0}$, $\alpha_0<1/2$,
does **not** work with an absolute tail: tail blocks at
$\alpha\in(\alpha_0,1/2)$ have main term
$|f(\alpha)|\ln2\cdot W/\log N$ with $|f|\approx0.2$–$0.6$,
forcing $\delta\gtrsim0.4$ and tail allowance
$\gtrsim0.4(1-\alpha_0)W/\ln2$, exceeding the main-range
$\eta\approx0.18$ [HEURISTIC arithmetic]. The split at
$1/2$ is forced by the density profile.

**Structured asymptotic version (stronger).** For fixed
$\alpha_0\in(0,1/2)$, $F(\alpha_0)=\int_0^{\alpha_0}f$:

- $|S_{\le N^{\alpha_0}}-F(\alpha_0)W|\le\varepsilon W$,
- $|S(B)-f(\log B/\log N)W\ln2/\log N|
  \le\varepsilon W/\log N$ for dyadic
  $N^{\alpha_0}<B\le N$,

implies $\mathscr L=-0.2025725W+O(\varepsilon W)+o(W)$,
hence MIN for $\varepsilon$ small [PROVED implication;
estimate OPEN, strictly stronger than MIN]. This is the
honest form of "bilinear bound with explicit error": the
error is $\varepsilon W/\log N$ **after main-term
subtraction**, $\varepsilon W$ cumulatively at small
$\alpha$. Without $M_B:=f(\cdot)W\ln2/\log N$ the same bound
is heuristically false on $\alpha\in(0,1/2)$ and at $B=O(1)$.

**Strength comparison.** (BIL-TAIL) alone does not imply MIN
(main range uncontrolled; §7 twist). (BIL-MAIN) at
$\eta$ close to $0.2025725$ is stronger than MIN at small
$c$; at $\eta$ just above $\delta/(2\ln2)$ the pair is
equivalent in strength to MIN modulo the tail bound
[EQUIVALENT-TO-MIN modulo BIL-TAIL]. Neither input is known
for any $\eta,\delta$ with $\eta>\delta/(2\ln2)$ [OPEN].

## 3. Ranges: which dyadic blocks matter

| $\alpha=\log B/\log N$ | $d_1$ scale / smoothness | signed density | status |
|---|---|---|---|
| $\alpha\approx0$, $B=O(1)$–polylog | $D\approx N$, $u=\log D/\log z\approx3$, Dickman $\rho(3)\approx0.049$ | block $\asymp N/\log N$ heuristically, cancelling across small $B$ | cumulative only; per-block absolute bound FALSE-scale [HEURISTIC] |
| $0<\alpha<1/3$ | $D>N^{2/3}$, $u\in(2,3)$, genuinely smooth | $f\approx-1$ to $-0.6$, main mass | OPEN; modulus $b'\le z$ Type-I-sized but smooth-cofactor prime count is parity-hard |
| $1/3\le\alpha\le1/2$ | $D\in[N^{1/2},N^{2/3}]$, $u\in[1.5,2]$ | $f\approx-0.5\to0$, main mass tail | OPEN; BV modulus borderline $B\le\sqrt N$, dispersion level $3/5$ covers modulus exponent only (§4.4) |
| $1/2<\alpha\le2/3$ | $D\in[N^{1/3},N^{1/2}]$, $u\in[1,1.5]$ | $f\approx0$ | (BIL-TAIL) core: genuine Type-II bilinear, unsigned $cW\log N$ vs needed $\delta W/\log N$ [OPEN] |
| $2/3<\alpha\le1$ | $D<z$, smoothness automatic, $d_1$ sqfree only | $f\approx0$; contains $-G+S$ at $d_1=1$ cancelling against non-rough $m$ | (BIL-TAIL); $\mu(b')$ vs shifted prime, step $d_1\le z$, cancellation across $d_1$ also required [OPEN] |

Two range warnings [PROVED arithmetic]: (i) bounding
$\sum_{d_1}|{\sum_{b'}\mu(b')\mathbf1_{\rm prime}}|$ or
$\sum_{b'}|{\sum_{d_1}\alpha\mathbf1_{\rm prime}}|$ is
fatal — individual inner sums fluctuate at scale
$\gg W/\log N$ summed over the outer variable; cancellation
is joint in $(b',d_1)$. (ii) $a^2$ with $a$ large moves the
effective modulus to $a^2d_1$ and the prime argument to a
quadratic polynomial; §1.2 removes this artefact globally,
not per block.

## 4. Method-by-method investigation

### 4.1 Vaughan / Heath–Brown on the prime indicator

Replace $\mathbf1_{\rm prime}(n)$ by $\Lambda(n)/\log N$
(prime powers $O(N^{1/2}\log N)$ in $\Lambda$-normalisation
[PROVED, transformations §2.1]; needed error scale
$N/\log N$ in $\Lambda$-normalisation, i.e. $W\log N$, not
$o(N)$). Heath–Brown $k=3$, $z_0=N^{1/3}$:
$\Lambda=\sum_{j=1}^3(-1)^{j-1}\binom3j
\mu_{\le z_0}^{*j}*\log*\mathbf1^{*(j-1)}$ [PROVED identity].
Freezing the $\mu$-product $D\le N^{j/3}$, the equation is
$Dx y_1\cdots+d_1b'=N$ with coefficients
$\mu(b')\alpha_{d_1}\mu_{\le z_0}^{*j}(D)$: three sign
sources, pieces cancelling jointly, each polar main term
$\gg N/\log N$ [PROVED identifications, prior DYAS].

- $j=1$: $D\le N^{1/3}$, modulus small; congruence
  $d_1b'\equiv N\pmod D$ with $\mu(b')$ in APs and smooth
  $d_1$ in APs. Scaling passes ($N^{5/6}$ spectral piece vs
  $N/\log N$ needed [HEURISTIC scaling from PROVED inputs]).
  This piece alone evaluates nothing: $j=2,3$ must cancel
  against it at main-term scale.
- $j=2$: $D\le N^{2/3}$, bilinear modulus vs $b'd_1$;
  spectral/Cauchy scaling $N^{7/6}$, overshoot
  $N^{1/6}\log N$ [HEURISTIC scaling]. This is the first
  genuinely missing bilinear estimate.
- $j=3$: $D\le N$, no smooth variable left; scaling
  $N^{3/2}$, overshoot $N^{1/2}\log N$; for every $k$ the
  $j=k$ piece has $D\le N$ [PROVED arithmetic] — shrinking
  each $\mu$-variable does not shrink the worst product.

Vaughan's identity (two cutoffs $U,V$) is the same
dichotomy: Type-I pieces supported $\le UV$, Type-II piece
$\mu_{>U}*\Lambda_{>V}*\mathbf1$ with both factors long
[PROVED lit.]. With BV Type-I level $1/2$, best cutoffs
$U=V=N^{1/4}$ leave hard Type-II band for the prime factor
in $[1/4,1/2]$ in exponent [DERIVABLE]; here that band is
further correlated against $\mu(b')\alpha_{d_1}$, so the
Type-II piece is trilinear, not the classical bilinear
exponential sum. Bounding pieces separately by absolute
values loses parity at full main-term scale [PROVED
identification]; assuming a piece's cancellation is
CIRCULAR if unlabelled.

### 4.2 Vaughan on $\mu(b')$; bilinear form vs modulus

Vaughan for $\mu$: $\mu=\mu_{\le U}+\mu_{\le V}
-\mu_{\le U}*\mu_{\le V}*\mathbf1
+\mu_{>U}*\mu_{>V}*\mathbf1$ as convolutions
($\mu*\mu*\mathbf1=\mu$) [PROVED identity]. Inserted in
$S(B)$ with $F(b')=\sum_{d_1}\alpha_{d_1}
\mathbf1_{\rm prime}(N-d_1b')$:

- Type-I pieces: $b'=xy$, $x\le U$ short, $y$ smooth
  variable; equation $N-d_1xy$ prime, modulus $q=d_1x$,
  prime in AP $p\equiv N\pmod q$ averaged over
  $q\asymp DU$. BV/dispersion applies only if
  $DU\le N^{1/2}$ (BV) i.e. $U\le B/N^{1/2}$: possible only
  in the tail $\alpha>1/2$, and then the main term it
  produces must cancel to $o(W/\log N)$ per block — that
  cancellation is (BIL-TAIL) restated, not a consequence of
  BV, because BV controls prime AP discrepancy averaged
  over $q$ with **fixed residue** and arbitrary weights
  only through $\max_{(a,q)=1}$, while here residue $a=N$
  grows, weight $\alpha_{d_1}\mu(x)$ is attached to the
  modulus factorisation $q=d_1x$ with $d_1$ smooth, and the
  quotient variable $y$ still carries the interval/smooth
  constraints from $d_1b'\in[N/2,N-2]$, $(d_1,b')=1$.
- Type-II piece: $x>U$, $y>V$, $b'=xyz$; modulus
  $q=d_1x$ or $d_1xy$ exceeds $N^{1/2}$ in the balanced
  range; this is dispersion/Kloosterman territory (§4.4)
  with weights $\mu(x)\mu(y)\alpha_{d_1}$ that are not
  well-factorable in $q$ (grouping by $q=d_1b'$ gives
  coefficient $\rho(q)\mu(q)$, the parity coefficient
  itself [PROVED, §1.1]).

Möbius in APs at BV level,
$\sum_{q\le Q}\max_{(a,q)=1}|\sum_{n\le x,n\equiv a(q)}\mu(n)|
\ll x\log^{-A}x$, $Q\le x^{1/2}\log^{-B}x$ [PROVED lit.
shape; derivation via Vaughan + large sieve], controls
$\mu(b')$ in residue classes modulo $q\le B^{1/2}$. Here the
relevant modulus is $D$ (Heath–Brown) or $d_1$ up to
$N^{2/3}$, and the weight $F(b')$ is prime detection, not a
residue class: Fourier-expanding $F$ introduces frequencies
$a/q$, $q$ up to $\sqrt N$, and Davenport's bound
$\sum_{b'\sim B}\mu(b')e(\theta b')\ll B\log^{-A}B$
uniformly in $\theta$ [PROVED lit.] gives only logarithmic
saving per frequency against $\asymp Q^2$ frequencies.
Scale check: logarithmic saving on unsigned
$cW\log N$ gives $W\log^{1-A}N$, sufficient scale for
$A>2$ **if** $F(b')$ were a bounded-complexity phase; it is
not (§5, nilsequences).

### 4.3 Large sieve

Character large sieve:
$\sum_{q\le Q}\sum_{\chi\bmod q}^*
|\sum_{b'\sim B}\mu(b')\chi(b')|^2
\ll(B+Q^2)\sum|\mu(b')|^2\asymp(B+Q^2)B$ [PROVED lit.].
Useful cancellation needs $Q^2\lesssim B$. In the
Heath–Brown $j=2$ piece $Q=D\asymp N^{2/3}$ against
$B\asymp N^{1/2}$ at the main/tail boundary:
$Q^2/B\asymp N^{5/6}$ loss [DERIVABLE arithmetic]. Spectral
large sieve $\sum_{|t_j|\le T}|\sum_m a_m\lambda_j(m)|^2
\ll M^\varepsilon(T^2+M)\sum|a_m|^2$ applied to the
truncated-$\mu$ coefficient $\mathcal A_j$ replaces
$\mu(D)$ by $|\mu(D)|^2$: the parity-flipped coefficient
sequence has identical $L^2$ norm, exactly the twist
indistinguishability [PROVED identification, prior DYAS].
At balance $M=T^2$ the bound is diagonal; no cancellation
in $\mu(D)\lambda_j(D)$ is extracted. Large sieve therefore
supplies BV-level Type-I information and RMS family bounds,
never the fixed-$N$ sign.

### 4.4 Dispersion

Dispersion estimates variance over moduli,
$\sum_{q\sim Q}|\psi(N;q,a)-\mathrm{main}_q|^2$, via Cauchy
then Kloosterman sums. Known levels [PROVED lit.]:
Bombieri–Friedlander–Iwaniec $4/7$ with well-factorable
weights, fixed residue $a$; Maynard $3/5$ with triply
well-factorable weights, fixed residue; smooth numbers in
APs to moduli $x^{66/107-o(1)}$ (Pascadi, Compositio 2025)
for the smooth sequence itself, fixed residue. Three
mismatches here [PROVED assessment, prior DYAS + §1.1]:
(i) residue $a=N$ grows with the prime range — dispersion
proofs use $a$ fixed in Kloosterman-sum bounds
$S(a,0;c)$ and in $(a,q)=1$ main terms; (ii) weights
$\mu(b')\alpha_{d_1}$ as a function of modulus
$q=d_1b'$ or $q=d_1x$ are not well-factorable — grouped by
$q$ they are $\rho(q)\mu(q)$; (iii) prime detection
$\mathbf1_{\rm prime}(N-d_1b')$ is retained at one fixed
$N$, while dispersion averages over moduli and loses the
sign at the Cauchy step
$(\sum_q\lambda_q\Delta_q)^2\le
(\sum|\lambda_q|^2/\varphi(q))(\sum\varphi(q)|\Delta_q|^2)$
[PROVED identification]. Modulus-exponent arithmetic:
dispersion level $3/5$ formally covers $D=N^{1-\alpha}$ for
$\alpha\ge2/5$, BFI $4/7$ for $\alpha\ge3/7$; for
$\alpha<2/5$ even the exponent fails, and for
$\alpha\ge2/5$ the residue/weight/sign mismatches remain.
Substituting an averaged-over-moduli estimate for the
pointwise fixed-$N$ estimate is the averaged-for-pointwise
substitution, CIRCULAR if unlabelled.

### 4.5 Bombieri–Vinogradov, shifted primes, quadratic $a^2$

BV [PROVED lit.]: primes equidistributed in APs on average
over moduli $q\le x^{1/2}\log^{-B}x$, level $1/2$. In
$S(B)$, fixing $a,d_1$ gives
$\sum_{b'}\mu(b')\mathbf1_{\rm prime}(N-a^2d_1b')$: primes
$p\equiv N\pmod{a^2d_1}$ weighted by $\mu$ of the quotient
$(N-p)/(a^2d_1)$. BV counts the primes; it does not weight
the quotient by $\mu$. Averaging over modulus
$q=a^2d_1\le\sqrt N$ (i.e. $a=1$, $\alpha\ge1/2$) still
leaves $\sum_q|\sum_{p\equiv N(q)}\mu((N-p)/q)|$ to bound,
each inner sum heuristically $o(N/(q\log N))$, total
needed $\le\varepsilon W=\varepsilon N/\log^2N$ against
trivial $\sum_q N/(q\log N)\asymp N/3$: cancellation factor
$\log^2N$ jointly in $q$ and quotient [DERIVABLE scale].
This is a Hardy–Littlewood–Chowla correlation
$\sum_{b'}\mu(b')\Lambda(N-qb')$ with $q$ growing and
reflection $N-qb'$, not a BV consequence. With $a$ retained:
$a\le\log^3N$ multiplies modulus by polylog (BV level
essentially unchanged, coverage/coprimality extra); $a$
large is prime values of quadratic polynomials
$N-a^2d_1b'$ in $a$ [OPEN, Bunyakovsky], an artefact
removed by §1.2. Gauss-sum saving from
$\sum_a e(\theta a^2d_1b')$ is unavailable at $a=1$
dominance [PROVED identification].

### 4.6 Spectral / Kuznetsov / $\delta$-method

Chain: smoothing $+\Lambda+$ Heath–Brown $+$
$\delta$-method ($Q=N^{1/2}$) $+$ Voronoi in divisor
variables $+$ Kuznetsov, signs intact through every exact
identity, lost at estimation [DERIVABLE chain, prior DYAS
transformations]. Output schematic
$E_{\rm spec}\approx N^{1/2}\sum_j\widetilde\Phi(t_j)
\lambda_j(N)\mathcal A_j\mathcal B_j/L(1,\psi_j,\mathrm{Ad})$,
$\mathcal A_j$ a truncated inverse $L$-value
$\sum_D\mu_{\le z_0}^{*j}(D)\lambda_j(D)D^{-1/2}$, **not** a
Hecke eigenvalue; no Motohashi identity for $\lambda$
($\zeta(2s)/\zeta(s)$ is not GL(2)) [PROVED
identification]; formal analogue is a negative moment with
mollifier/family ratio $1$ vs $1/4$ needed. Piece scalings
$N^{5/6},N^{7/6},N^{3/2}$ vs needed $N/\log N$
($\Lambda$-normalisation): overshoot $N^{1/6}\log N$ at
$j=2$, $N^{1/2}\log N$ at $j=3$ [HEURISTIC scaling from
PROVED inputs]. Bilinear Kloosterman-fraction savings:
Duke–Friedlander–Iwaniec $N^{1/48}$, Bettin–Chandee
$N^{1/20}$ [PROVED lit.]; 2026 preprints report $N^{1/16}$
(Dong–Robles–Zeindler) and $N^{1/12}$ (Pascadi) in balanced
ranges [REPORTED, unrefereed at time of writing] — even
$1/12$ is short of the $1/6$ needed at $j=2$ by exponent
$1/12$, and applicability at fixed shift $N$ with
$\mu_{\le z_0}$ coefficients and smooth $d_1$ weights is
itself [OPEN]. Weyl subconvexity saves $N^{-1/12}$ vs
$N^{-1/2}$ needed at worst piece; Lindelöf would still
leave $N^{1/4}$ and no sign [CONDITIONAL arithmetic].
Amplifier: no known-large $\lambda_j(N)$ singles out $N$;
length-$L$ amplifier costs $L$, gains $\le L^{1/2}$
[PROVED obstruction, prior DYAS].

## 5. Known bilinear Möbius estimates: prior-art audit

| estimate | what it controls | why it does not supply (BIL-MAIN)/(BIL-TAIL) |
|---|---|---|
| Friedlander–Iwaniec axiom (B) [PROVED lit. as hypothesis; proved for thin polynomial sequences e.g. $a^2+b^4$] | $\sum_m|\sum_{n\sim N_0}\gamma(n)\mu(mn)a_{mn}|\ll A(x)\log^{-2}x$, $\gamma$ truncated-$\mu$ convolution, $N_0$ near $\sqrt x$ | Correct parity-breaking shape and exactly the needed scale $A(x)\log^{-2}x\asymp W/\log N$ per dyadic block. But sequence here $a_m=\mathbf1_{N-m\ {\rm prime}}$, weights $\mu(b')\alpha_{d_1}$ not $\gamma$; (B) for this sequence at fixed $N$ is [OPEN, EQUIVALENT-TO-MIN strength]; assuming it unlabelled is CIRCULAR. Selberg extremal $(1+\lambda)/2$ satisfies Type-I (R), fails (B) [PROVED lit.] — the twist test in literature form. |
| Harman Type-II [PROVED lit. framework] | $\sum_{u\sim U,v\sim V}\alpha_u\beta_v a_{uv}$ with main term, $U$ in Type-II range | $S(B)$ is exactly this with $u=b'$, $v=d_1$, $\alpha_u=\mu(u)$, $\beta_v=\alpha_{d_1}$, $a_{uv}=\mathbf1_{N-uv\ {\rm prime}}$. Needed: main-term evaluation on $\alpha\le1/2$, error $\varepsilon W/\log N$ on $\alpha>1/2$, for these specific weights at fixed $N$. Known Type-II for prime-complement $a_m$ is dispersion/BV with fixed residue and well-factorable weights (§4.4); for arbitrary $\beta$ it is false under parity twist ($\beta_v=\lambda(v)$). [OPEN here] |
| $\mu$ in APs / Möbius BV [PROVED lit. shape] | $\mu$ equidistributed in APs, moduli $\le x^{1/2}$ averaged | Weight $F(b')$ is prime detection with smooth cofactor, not a residue class; modulus $D$ up to $N^{2/3}$ exceeds level; §4.2. |
| Davenport / Green–Tao nilsequences [PROVED lit.] | $\sum_{n\le N}\mu(n)F(g(n)\Gamma)\ll N\log^{-A}N$, $F$ Lipschitz nilsequence, bounded complexity | $F(b')=\sum_{d_1}\alpha_{d_1}\mathbf1_{\rm prime}(N-d_1b')$ is not a nilsequence of bounded complexity: prime indicator of linear forms, Fourier frequencies $q$ up to $\sqrt N$, complexity grows with $N$; implied constant depends on complexity and swamps $\log^{-A}$. Fixed shift in $b'$ is not the issue; the sequence correlated against $\mu$ is. Inapplicable [PROVED identification]. |
| Matomäki–Radziwiłł short intervals [PROVED lit.] | bounded multiplicative functions in almost all short intervals, length $H\to\infty$ | $F(b')$ varies at scale $1$ (primality of $N-d_1b'$); almost-all intervals is wrong quantifier for fixed $N$; no slowly-varying weight to factor out. |
| MRT averaged Chowla; Tao logarithmically averaged Chowla [PROVED lit.] | $\lambda$ correlations averaged over shifts, resp. logarithmically over $n$ | Averaging over shift/$N$; MIN is every even $N$, reflection $m=N-p$, growing shift, nonzero main term on $\alpha\le1/2$ — four mismatches [PROVED identification]. Log-averaged saving does not bound a specified $N$; exceptional set can contain the target. |
| Lichtman / Lichtman–Teräväinen averaged shifted primes [PROVED lit.] | $\sum_{h\le H}|\sum_{p\le x}\mu(p+h)|=o(H\pi(x))$, $\log H/\log\log x\to\infty$; HL–Chowla on average over $h_1$ | Average over shift $h$; here $\mu$ argument is quotient $(N-p)/d_1$ / complement $N-p$, reflection form, smooth cofactor $d_1$, fixed $N$. No shift average available: $N$ is the target. |
| Lü–Wang–Wu, $\sum_{p\le x}\mu(p+2)=o(\pi(x))$ [REPORTED preprint, 19 Nov 2026, unrefereed in sources checked] | fixed shift $+2$, $\mu(p+2)$ over primes $p$ | Even if correct, inapplicable: shift fixed vs reflection $N-p$ with $p\le N/2$; $\mu$ of $p+2\asymp p$ vs $\mu(b')$ with $d_1b'\approx N$, $d_1$ smooth; no smooth-cofactor factorisation; $o(\pi(x))$ scale vs $W/\log N$ per dyadic block with main term on $\alpha\le1/2$. Authors note shift $h_1\asymp x$ would need Quasi-RH-type input [REPORTED]. Do not cite as proved. |
| BFI / Maynard dispersion; Pascadi smooth APs [PROVED lit.] | prime/smooth equidistribution, moduli $4/7$, $3/5$, $66/107$, fixed residue, well-factorable weights | §4.4: residue $N$ growing, weights $\rho(q)\mu(q)$ not well-factorable, sign lost at Cauchy. |
| Bettin–Chandee et al. Kloosterman fractions [PROVED lit. $1/20$; REPORTED $1/16$, $1/12$] | bilinear $\sum\alpha_m\beta_n e(a\bar m/n)$ power saving | Saving exponent short of $1/6$ needed at HB $j=2$; coefficients/shift applicability open; §4.6. |

## 6. Quantitative gap

- **Constants:** provable $\mathscr L/W\le+2.6406$ vs needed
  $\le-c$; error room $E/W\le2.8432$ vs needed
  $\le0.2025725-c$, factor $14.04$ [PROVED arithmetic, prior
  DYAS]. EH would give $1.5229$, factor $7.52$
  [CONDITIONAL], and EH + switching cannot close MIN even
  in principle (frontier $B=A/2$ at heuristic truth)
  [PROVED accounting + HEURISTIC bound].
- **Per dyadic tail block:** unsigned $\asymp c(\alpha)
  W\log N$, $c(0.6)\approx0.05$ [VERIFIED-TO-BOUND +
  HEURISTIC], vs needed $\delta W/\log N$,
  $\delta=0.05$: cancellation factor $\approx\log^2N$
  ($\approx340$ at $N=10^8$: unsigned $\approx0.9W$ vs
  needed $\approx0.0027W$ per block). Trivial bound is the
  unsigned mass; no signed bound better than unsigned is
  known in $\alpha\in(1/2,2/3]$ for this weight at fixed
  $N$ [OPEN].
- **Powers:** spectral overshoot $N^{1/6}\log N$ ($j=2$) to
  $N^{1/2}\log N$ ($j=k$, every $k$); Kloosterman saving
  available $1/20$ proved / $1/12$ reported vs $1/6$ needed;
  large-sieve loss $Q^2/B\asymp N^{5/6}$ at $j=2$ balance;
  dispersion modulus exponent covers $\alpha\ge2/5$ only,
  with residue/weight/sign mismatches throughout.
- **Quantifier:** every proved Möbius-randomness input with
  sufficient scale (nilsequence $\log^{-A}$, averaged
  Chowla, Lichtman) averages over shift, interval, family,
  or moduli, or correlates against bounded-complexity
  sequences. The gap is not a constant: it is
  every-$N$ + reflection + smooth cofactor + main term,
  simultaneously.

## 7. Non-circularity: parity twist test

Countermodel [PROVED abstract; HEURISTIC literal]: Type-I
data at any level $\theta\le1$ are compatible with
$\mathscr L'/W=+0.9152$ ($G'=0$, $S'=0.9152W$), violating
MIN for every $c>0$ (audit §3.3). Any proof of
(BIL-MAIN)/(BIL-TAIL) using only inputs satisfied by the
countermodel proves MIN inside it, contradiction; a valid
proof must name an input false in the countermodel.

- (BIL-TAIL) alone: heuristic density $f(\alpha)\approx0$
  for $\alpha>1/2$ in both the true and twisted models
  (main mass sits at $\alpha\le1/2$ either way)
  [HEURISTIC]; tail bound does not break the twist and
  does not imply MIN. It is a genuine Type-II estimate,
  non-circular, insufficient alone.
- (BIL-MAIN) / structured main-term subtraction: false in
  the countermodel (main-range mass is $+0.9152W$ there,
  not $\le-\eta W$) [HEURISTIC literal; PROVED abstract
  incompatibility]. This clause carries the parity
  content. FI axiom (B) for $a_m=\mathbf1_{N-m\ {\rm prime}}$
  is the literature form of the same clause: Selberg
  extremal satisfies (R), fails (B) [PROVED lit.].
- CIRCULAR if unlabelled: FI(B)/Harman Type-II for this
  sequence quoted as known; $\mathcal A_j\approx
  L(1/2,\psi_j)^{-1}$ pointwise; minor-arc/MISS-SPEC bound
  quoted as known; $M_B$ chosen existentially depending on
  $N$ or on $S(B)$ itself (then $|S(B)-M_B|\le\varepsilon
  W/\log N$ with $\sum M_B\le-KW$ is MIN restated
  [EQUIVALENT-TO-MIN]); averaged Chowla/Lichtman/nilsequence
  bounds applied at fixed $N$ without transfer; dispersion
  with residue $a=N$ and weights $\rho(q)\mu(q)$ quoted
  under fixed-residue well-factorable theorems.
- Legitimate conditional forms: label FI(B), HL asymptotic,
  GRH/EH as hypotheses with strength compared to MIN
  (FI(B)/HL stronger; GRH/EH insufficient by ceiling
  [PROVED for Type-I class]).

## 8. Exact missing estimate (boxed)

> **(BIL)** Uniformly for all large even $N$, with $S(B)$
> the $a=1$ dyadic block of §1.2 ($d_1$ $z$-smooth
> squarefree unsigned, $(d_1,b')=1$,
> $d_1b'\in[N/2,N-2]$, sign $\mu(b')$ only):
> $S_{\le\sqrt N}\le-\eta W(N)$ and
> $|S(B)|\le\delta W(N)/\log N$ for all dyadic
> $\sqrt N<B\le N$, for some fixed
> $\eta>\delta/(2\ln2)>0$ (e.g. $\eta=0.10$,
> $\delta=0.05$). [OPEN; implication to MIN and
> $G\ge cW$, $c=\eta-\delta/(2\ln2)-o(1)$, PROVED.]
> Stronger structured form: per-block main-term
> subtraction $|S(B)-M_B|\le\varepsilon W/\log N$,
> $M_B=f(\log B/\log N)W\ln2/\log N$ with $f$ fixed by the
> local-factor model, $\int_0^1f=-0.2025725$,
> $f\approx0$ on $(1/2,1]$, plus cumulative small-$\alpha$
> evaluation. [OPEN; $f$ closed form not derived here.]

No proof of (BIL) is claimed. **MIN, separation, and
Goldbach remain unproved.**

## 9. Lean-ready statements for the archive team

Compatible with `lean/DyasResearch/ParityDuality.lean`
(`mu`, `isPrimeB`, `smoothB`, `primeFactors`, `scriptL`,
`dualSummed`) and `Statements.lean` (`MinStatement`,
`QuantitativeGoldbach`, `Identities`, `absRat`,
`min_implies_quantitative`), core Lean 4.36, no Mathlib,
rationals for $W,\log N$ as abstract positive sequences.
The existing generic `MobiusBilinear.lean` interface
(`bilinearSum`, `MobiusBilinearEstimate` as one-sided
`ErrorEstimate`) does **not** encode $\alpha_{a,d_1}^{(b')}$,
the $a=1$ reduction, or dyadic blocks; replace/extend it
with the following. Code below is statement-ready; the
archive team should compile it in-tree (not compiled in
this report) and prove the finite-sum lemmas marked
`archive lemma`.

```lean
import DyasResearch.ParityDuality
import DyasResearch.Statements

namespace DyasMobiusBilinearExact
open DyasParityDuality DyasStatements

/-- Exact arithmetic coefficient α_{a,d₁}^{(b')} (§1.1):
d₁ z-smooth squarefree unsigned, (d₁,b')=1, coverage
P_z(a) ⊆ P(d₁b'), interval. Prime condition kept separate. -/
def alphaCoeff (N z a d1 bp : Nat) : Int :=
  if 1 ≤ a ∧ 1 ≤ d1 ∧ 1 ≤ bp ∧ smoothB z d1 = true ∧
      (primeFactors d1).Nodup ∧ Nat.gcd d1 bp = 1 ∧
      (primeFactors a).all
        (fun l => decide (z < l ∨ l ∣ d1 * bp)) = true ∧
      N / 2 ≤ a * a * (d1 * bp) ∧ a * a * (d1 * bp) ≤ N - 2
  then 1 else 0

/-- Dyadic block S(B), a = 1 (§1.2). B < b' ≤ 2B.
Summation ranges generous finite bounds, as in dualSummed. -/
def bilinearBlock (N z B : Nat) : Int :=
  ((List.range (N + 1)).map (fun bp =>
    if B < bp ∧ bp ≤ 2 * B then
      mu bp * ((List.range (N + 1)).map (fun d1 =>
        alphaCoeff N z 1 d1 bp *
          ind (isPrimeB (N - d1 * bp)))).sum
    else 0)).sum

/-- Full a-retained block, for comparison only (§1.2 warning:
do not bound this absolutely per block). -/
def bilinearBlockA (N z B : Nat) : Int :=
  ((List.range (N + 1)).map (fun bp =>
    if B < bp ∧ bp ≤ 2 * B then
      mu bp * ((List.range (N + 1)).map (fun a =>
        ((List.range (N + 1)).map (fun d1 =>
          alphaCoeff N z a d1 bp *
            ind (isPrimeB (N - a * a * (d1 * bp))))).sum)).sum
    else 0)).sum

/-- Archive lemma (finite, exact): sum of dyadic blocks
B = 2^j, j ≤ J, plus b' = 1 term, equals the a = 1 dual sum;
and a = 1 dual sum = scriptL N z - primeSquareCorrection,
|correction| ≤ sqrt N. General proof: §1.2 grouping by m;
finite checks at N = 30, 50, 100 as in ParityDuality.lean.
Statement shape only here; proof is archive work. -/
def BlockDecomposition
    (L main tail errSq W : Nat → Rat) : Prop :=
  ∀ N : Nat, L N = main N + tail N + errSq N

/-- (BIL-MAIN) OPEN hypothesis: main range one-sided bound.
main N := S_{≤√N} cast to Rat, supplied by caller via
BlockDecomposition; never asserted in the library. -/
def BilinearMainBound (main W : Nat → Rat) (eta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    main N ≤ -eta * W N

/-- (BIL-TAIL) OPEN hypothesis, per dyadic block form.
block N j := bilinearBlock N (cubeRoot N) (2^j) cast to Rat;
logN abstract positive rational sequence (core Lean: no
reals). Condition B > √N written B * B > N. -/
def BilinearTailEstimate
    (block : Nat → Nat → Rat) (W logN : Nat → Rat)
    (delta : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    ∀ j : Nat, N < (2 ^ j) * (2 ^ j) → 2 ^ j ≤ N →
      absRat (block N j) ≤ delta * W N / logN N

/-- Tail-sum form actually consumed by the implication.
Deriving this from BilinearTailEstimate needs the block
count ≤ logN/(2 ln 2) + 1 as an analytic input hypothesis
(hcount) plus finite triangle inequality (archive lemma);
do not hide hcount inside the estimate. -/
def BilinearTailBound (tail W : Nat → Rat) (tau : Rat) : Prop :=
  ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
    absRat (tail N) ≤ tau * W N

/-- Conditional implication: decomposition + main bound +
tail bound + prime-square error bound => MIN.
Constants: eta > tau + eps. E.g. eta = 10/100,
tau = 5/100 (from delta = 5/100 per block, §2),
eps = 1/100 eventually since errSq = O(√N) = o(W):
that last fact is an analytic input (herr), not proved
by the finite algebra. -/
theorem min_of_bilinear_main_tail
    {L main tail errSq W : Nat → Rat} {eta tau eps : Rat}
    (hdecomp : BlockDecomposition L main tail errSq W)
    (hmain : BilinearMainBound main W eta)
    (htail : BilinearTailBound tail W tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (hW : ∀ N : Nat, 0 < W N)
    (hconst : tau + eps < eta) :
    MinStatement L W := by
  obtain ⟨N1, h1⟩ := hmain
  obtain ⟨N2, h2⟩ := htail
  obtain ⟨N3, h3⟩ := herr
  refine ⟨eta - tau - eps, by grind, max (max N1 N2) N3,
    fun N hN hev => ?_⟩
  have ha := h1 N (Nat.le_trans (by omega) hN) hev
  have hb := h2 N (Nat.le_trans (by omega) hN) hev
  have hc := h3 N (Nat.le_trans (by omega) hN) hev
  have hb' : tail N ≤ tau * W N := by
    unfold absRat at hb; split at hb <;> grind
  have hc' : errSq N ≤ eps * W N := by
    unfold absRat at hc; split at hc <;> grind
  rw [hdecomp N]
  grind

/-- Full chain to quantitative Goldbach, via existing
Statements.min_implies_quantitative. G ≥ cW, c > 0. -/
theorem quantitative_of_bilinear
    {L R G S main tail errSq W : Nat → Rat}
    {eta tau eps : Rat}
    (hId : Identities L R G S W)
    (hdecomp : BlockDecomposition L main tail errSq W)
    (hmain : BilinearMainBound main W eta)
    (htail : BilinearTailBound tail W tau)
    (herr : ∃ N0 : Nat, ∀ N : Nat, N0 ≤ N → N % 2 = 0 →
      absRat (errSq N) ≤ eps * W N)
    (hW : ∀ N : Nat, 0 < W N)
    (hconst : tau + eps < eta) :
    QuantitativeGoldbach G W :=
  min_implies_quantitative hId
    (min_of_bilinear_main_tail hdecomp hmain htail herr hW hconst)

end DyasMobiusBilinearExact
```

Archive obligations, explicitly: (1) prove
`bilinearBlock` dyadic sum $+$ $b'=1$ term $=$ $a=1$ dual
sum (finite reindexing); (2) prove $a=1$ dual sum
$=\mathscr L-$ prime-square correction with
$|\mathrm{correction}|\le\sqrt N$ (grouping by $m$, §1.2;
general expansions are text-proved, finite-checked in
`ParityDuality.lean` — do not upgrade finite checks to
general theorems silently); (3) derive `BilinearTailBound`
from `BilinearTailEstimate` only with an explicit
block-count hypothesis; (4) $W(N)>0$, $\log N>0$,
$O(\sqrt N)=o(W)$ are analytic inputs about the concrete
$W$, supplied as hypotheses in core Lean. The missing
estimate itself — `BilinearMainBound` +
`BilinearTailEstimate` at constants
$\eta>\delta/(2\ln2)$ — remains an explicit hypothesis,
never asserted.

## Sources

Internal: `parity-duality.md`,
`parity-duality-dualisation.md`,
`parity-duality-transformations.md`, `parity-duality-audit.md`,
`minimum-theorem.md`, `objective-attempt.md`,
`lean/DyasResearch/ParityDuality.lean`,
`lean/DyasResearch/Statements.lean`,
`lean/DyasResearch/MobiusBilinear.lean` (generic interface,
superseded in exactness by §9). Numeric profile §1.3: exact
enumeration script logic stated there ($a=1$ blocks,
$N=10^6,10^7,10^8$; table at $10^8$).

External (web search, 13 Dec 2026; URLs verbatim):

- Friedlander–Iwaniec, asymptotic sieve, axioms (R)/(B),
  Selberg extremal: https://arxiv.org/pdf/math/9811186
- Harman sieve Type-I/II framework (Merikoski):
  https://arxiv.org/pdf/1907.02246
- Bombieri–Vinogradov statement/level:
  https://en.wikipedia.org/wiki/Bombieri%E2%80%93Vinogradov_theorem
- BFI dispersion level $4/7$, well-factorable, fixed
  residue (Fiorilli survey):
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/6F019883E34D9946AFD27A30A4061440/S0008414X00009342a.pdf/on_a_theorem_of_bombieri_friedlander_and_iwaniec.pdf
- Maynard, moduli $x^{3/5-\epsilon}$, triply well-factorable:
  http://arXIV.org/abs/2006.07088
- Pascadi, smooth numbers in APs, moduli $x^{66/107-o(1)}$:
  https://www.cambridge.org/core/journals/compositio-mathematica/article/smooth-numbers-in-arithmetic-progressions-to-large-moduli/D8E4EE07BDAA6D41CCD8C5455D81CD7A
- Green–Tao, Möbius orthogonal to nilsequences:
  http://oadoi.org/10.4007%2Fannals.2012.175.2.3
- Matomäki–Radziwiłł, multiplicative functions in short
  intervals: https://maksym-radziwill.github.io/icm.pdf
- Tao, logarithmically averaged Chowla (two-point):
  https://ar5iv.labs.arxiv.org/html/1509.05422
- Lichtman–Teräväinen, HL–Chowla on average:
  https://arxiv.org/html/2111.08912v3
- Lü–Wang–Wu, $\sum_p\mu(p+2)=o(\pi(x))$ [REPORTED
  preprint, 19 Nov 2026]:
  https://arxiv.org/html/2610.20242
- Kloosterman-fraction savings $1/48\to1/20\to$ reported
  $1/16$, $1/12$: https://arxiv.org/abs/2601.00292v3 ;
  https://arxiv.org/abs/2611.34917
- Bunyakovsky / quadratic prime values open:
  https://en.wikipedia.org/wiki/Bunyakovsky_conjecture
- Vaughan/Heath–Brown identities, Type-I/II ranges:
  https://arxiv.org/pdf/2505.07803
