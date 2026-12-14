# DYAS Directive 12A — Gaussian/Eisenstein norm geometry scouting

Workstream 1 of Directive 12 (geometry). Internal DYAS research fragment,
14 Dec 2026. **No Goldbach claim. MIN and BIL-MAIN remain unproved.**
Question: does the extra geometry of $\mathbb Z[i]$ (norm + angle, Hecke
characters, sectors) distinguish the true prime joint object from the
parity twist, beyond the local (Type-I) densities the twist already
matches? Labels: PROVED / COMPUTED / HEURISTIC / CONJECTURE. Script and
data: `directive12_gaussian.py`, `directive12_gaussian-data.json`
(deterministic, exact enumeration; rerun reproduces every number below).

## 0. Falsification criteria (stated before results)

Geometry would count as parity-breaking for DYAS purposes only if at
least one of the following held:

- **F1 (angular separation).** Prime elements and semiprimes have
  angular Fourier/Hecke means separated by a constant (not both
  $o(1)$), so angle alone statistically separates $\Omega=1$ from
  $\Omega=2$ at main-term scale.
- **F2 (joint angular main term the twist cannot match).** A joint
  angular correlation $L_{i,k}(\nu)$ (defined §1) has a main term of
  order $R_i(\nu)$ for the true object while the parity-twisted object,
  which matches all local densities, has $o(R_i)$ or a provably
  different phase — i.e. the angular statistic is not merely a common
  geometric coherence factor times the unweighted correlation.
- **F3 (local-density mismatch).** The twist $1+\lambda_i$ fails to
  match local densities in $\mathbb Z[i]$ at some fixed divisor/ideal,
  or matches them only by violating an angular constraint that is
  itself provable by Hecke/automorphic means independent of the joint
  additive correlation.

If instead prime and semiprime angles both equidistribute, the twist
matches local densities, and every angular joint main term is a
coherence factor shared by prime, semiprime and twist (differing at
most in coefficient), then geometry is a coefficient change, not a
parity break, and the mechanism should be killed for MIN transfer.
That is what the computation and the literature show.

## 1. The Gaussian DYAS analogue (definitions)

$\alpha=a+bi\in\mathbb Z[i]$, norm $N(\alpha)=a^2+b^2$, units
$\{\pm1,\pm i\}$. Rational primes classify [PROVED, classical]:
$2$ ramifies ($(1+i)$, ideal norm $2$); $p\equiv1\pmod4$ splits
($\pi,\bar\pi$, ideal norm $p$); $p\equiv3\pmod4$ is inert ($p$ itself
prime, ideal norm $p^2$). Prime elements are exactly: associates of
$1+i$, of $\pi$ with $N(\pi)=p\equiv1\pmod4$, and of inert $p\equiv3
\pmod4$.

$\Omega_i(\alpha)$ = number of prime-element factors with multiplicity;
semiprime means $\Omega_i=2$; Gaussian Liouville
$\lambda_i(\alpha)=(-1)^{\Omega_i(\alpha)}$. Factorisation from the
rational factorisation of the norm [PROVED from the classification]:
$$\Omega_i(\alpha)=v_2(N\alpha)+\sum_{p\equiv1(4)}v_p(N\alpha)
+\tfrac12\sum_{p\equiv3(4)}v_p(N\alpha),$$
$$\text{least prime-ideal norm dividing }\alpha
=\min_{p\mid N\alpha}\bigl(p\ \text{if }p=2\text{ or }p\equiv1(4),\
p^2\ \text{if }p\equiv3(4)\bigr).$$
**Structural point [PROVED]: $\Omega_i$, $\lambda_i$ and roughness
depend only on $N(\alpha)$, not on $\arg\alpha$.** Parity in
$\mathbb Z[i]$ is norm-arithmetic; angle is an independent coordinate
that carries no parity information by itself. Any angular separation
must therefore come from correlation between angle and norm/additive
structure, not from the classification.

Rough complement and joint correlation, mirroring DYAS
($z=N^{1/3}$, $\mathscr L=S-G$): fix scale $X$, $Y=X^{1/3}$,
$\rho_Y(\beta)=1$ iff $\beta$ is not a unit, $N(\beta)\le X$, and no
prime-ideal factor of $\beta$ has norm $\le Y$. Then
$\Omega_i(\beta)\le2$ exactly [PROVED: three factors would give
$N(\beta)>Y^3=X$]. For an even target $\nu$ ($(1+i)\mid\nu$, i.e.
$a+b$ even), $\pi$ ranging over Gaussian prime elements with
$N(\pi)\le X$, $\beta=\nu-\pi$:
$$G_i(\nu)=\#\{\pi:\rho_Y(\beta)=1,\Omega_i(\beta)=1\},\quad
S_i(\nu)=\#\{\pi:\rho_Y(\beta)=1,\Omega_i(\beta)=2\},$$
$$R_i=G_i+S_i,\qquad L_i(\nu)=S_i-G_i
=\sum_{\pi\ \mathrm{prime}}\rho_Y(\nu-\pi)\lambda_i(\nu-\pi)
\quad\text{[PROVED identity].}$$
This is the exact analogue of $\mathscr L(N)=S(N)-G(N)$; constants are
geometry-dependent (disc convolution, $\beta$-norm not pinned near
$X$), so $L_i/R_i$ is not expected to equal the rational
$(\ln2-1)/(\ln2+1)$ [HEURISTIC; COMPUTED §3].

Angular Hecke characters: $\Xi_k(\alpha)=(\alpha/|\alpha|)^{4k}
=e^{4ik\arg\alpha}=(\alpha/\bar\alpha)^{2k}$, $k\in\mathbb Z$,
unit-invariant and multiplicative [PROVED]. Joint angular correlation
$L_{i,k}(\nu)=\sum_\pi\rho_Y(\beta)\lambda_i(\beta)\Xi_k(\beta)$, with
$R_{i,k},G_{i,k},S_{i,k}$ defined by dropping $\lambda_i$ / restricting
$\Omega_i(\beta)=1,2$. Sector variant: $\pi,\beta$ both in the open
first quadrant (Holben–Jordan/Knill quadrant formulation, §5).

Parity twist: replace complement weight $\rho_Y(\beta)$ by
$\rho_Y(\beta)(1+\lambda_i(\beta))$. On the rough support this is
$2\cdot\mathbf1[\Omega_i(\beta)=2]$: it kills prime complements,
doubles semiprime complements, and sends
$$L_i\ \longmapsto\ R_i+L_i=2S_i>0,\qquad
L_{i,k}\ \longmapsto\ R_{i,k}+L_{i,k}=2S_{i,k}
\quad\text{[PROVED algebra].}$$
Local densities: for a Gaussian divisor $d$, the twist-to-true density
ratio on $d\mid\beta$ is $1+\sum_{d\mid\beta}\lambda_i(\beta)/
\#\{d\mid\beta\}$. Since $\sum_{N(\gamma)\le t}\lambda_i(\gamma)=o(t)$
[PNT for $\mathbb Z[i]$; Dirichlet series
$\zeta_{\mathbb Q(i)}(2s)/\zeta_{\mathbb Q(i)}(s)$, PROVED standard],
the twist matches every fixed local density [PROVED]. More generally
$$\sum_{\mathfrak a}\lambda_i(\mathfrak a)\Xi_k(\mathfrak a)
N\mathfrak a^{-s}=\frac{L(2s,\Xi_k^2)}{L(s,\Xi_k)}\quad\text{[PROVED,
Euler factor }1/(1+\Xi_k(\mathfrak p)N\mathfrak p^{-s})\text{]},$$
and for $k\ne0$, $L(s,\Xi_k)$ is entire (Hecke), so angular
$\lambda_i$-sums have cancellation of exactly PNT-for-Hecke-$L$
strength and no main term. Angle does not manufacture a signed main
term; it twists the same $L$-function family.

## 2. Computation: method and feasible exact ranges [COMPUTED]

`directive12_gaussian.py`: linear sieve to $10^6$ giving
$2\Omega_i$ and least prime-ideal norm as functions of the norm;
validated against brute-force Gaussian trial division for all
1,576 $\alpha$ with $1<N(\alpha)\le500$ (exact agreement). Global
angular sums: exact enumeration of annuli $X/2<N(\alpha)\le X$,
$X=10^4,10^5,10^6$ (1,570,744 lattice points at $X=10^6$). Joint
correlations: exact 2-D FFT convolution, targets $\nu$ even,
$a,b>0$, $X/2<N(\nu)\le X$, $X=10^4,4\cdot10^4,1.6\cdot10^5$
(31,360 targets at the top scale; mean $R_i\approx9{,}623$);
identity $L_i=S_i-G_i$ asserted on every target and spot-checked by
direct enumeration. Local densities: all $d$ with $N(d)\le50$,
$X=4\cdot10^4,1.6\cdot10^5$. Eisenstein: §4. No sampling anywhere;
"random scale" $1/\sqrt{\text{count}}$ is shown only as a yardstick.

## 3. Results

### 3.1 Global angular/Hecke sums: F1 fails [COMPUTED]

Mean of $\Xi_1$ over the annulus, by $\Omega_i$:

| $X$ | prime $n$ | $\lvert\overline{\Xi_1}\rvert$ prime | semiprime $n$ | $\lvert\overline{\Xi_1}\rvert$ semi | $\Omega=3$ | rough | axis-prime frac. |
|---|---|---|---|---|---|---|---|
| $10^4$ | 2,252 | 0.00514 | 4,612 | 0.00353 | 0.00375 | 0.00076 | 0.00533 |
| $10^5$ | 17,904 | 0.00448 | 41,492 | 0.00170 | 0.00089 | 0.00125 | 0.00179 |
| $10^6$ | 147,640 | 0.00028 | 378,404 | 0.00034 | 0.00060 | 0.00023 | 0.00060 |

$\Xi_2$ means at $X=10^6$: prime 0.00129, semiprime 0.00188, both at
or below the $1/\sqrt n$ yardstick (0.00260, 0.00163). Prime and
semiprime angles equidistribute at the same rate; there is no
constant separation. The only angularly special primes are the inert
axis primes ($p\equiv3\pmod4$, $\Xi_k\equiv1$), and their fraction
decays like $(\log X)/\sqrt X$ [COMPUTED; PROVED count
$\sim\sqrt X/\log X$ vs $X/\log X$]. This matches the literature:
Hecke equidistribution of Gaussian prime angles, Kubilius short arcs,
Rudnick–Waxman fine-scale variance [PROVED lit., §5]. Semiprime
equidistribution is the convolution of the same statement:
$\sum_{\Omega_i=2}\Xi_k(\alpha)N\alpha^{-s}
=\tfrac12[(\sum_{\mathfrak p}\Xi_k(\mathfrak p)N\mathfrak p^{-s})^2
+\sum_{\mathfrak p}\Xi_k(\mathfrak p)^2N\mathfrak p^{-2s}]$ has no pole
at $s=1$ for $k\ne0$ [PROVED standard Hecke theory]. **F1 is falsified:
angle does not separate prime from semiprime at main-term scale.**
(Fine-scale statistics do differ — prime-angle variance saturates,
Rudnick–Waxman [CONJECTURE/PROVED-under-GRH lit.] — but that is an
averaged marginal statistic over all primes $\le X$, not a fixed-$\nu$
joint correlation; see §6.)

### 3.2 Joint correlation and twist control [COMPUTED]

Per-target means over even $\nu$ in the annulus, first quadrant:

| $X$ | targets | mean $G_i$ | mean $S_i$ | mean $L_i/R_i$ | mean $S_i/G_i$ | twist $2S_i/R_i$ | mean $\lvert L_{i,1}\rvert/R_i$ | mean $\lvert\text{twist}_{k=1}\rvert/R_i$ | frac. $L_i<0$ | min $G_i$ |
|---|---|---|---|---|---|---|---|---|---|---|
| $10^4$ | 1,950 | 759.5 | 265.5 | $-0.480$ | 0.351 | $+0.520$ | 0.0237 | 0.0316 | 1.000 | 493 |
| $4\cdot10^4$ | 7,827 | 2,206.7 | 1,035.2 | $-0.360$ | 0.471 | $+0.640$ | 0.0159 | 0.0362 | 1.000 | 1,462 |
| $1.6\cdot10^5$ | 31,360 | 6,724.7 | 2,898.1 | $-0.397$ | 0.432 | $+0.603$ | 0.0147 | 0.0364 | 1.000 | 4,433 |

The Gaussian analogue behaves like DYAS: $L_i<0$ on every target
computed, twist flips it to $+0.60\,R_i$ at top scale — the same
sign-flip the rational twist performs at $\mathscr L/W=+0.9152$
[MODEL, prior DYAS]. Full-disc angular correlation is small:
$\lvert L_{i,1}\rvert/R_i\approx0.015$ vs $\lvert L_i\rvert/R_i
\approx0.40$, and the twist's angular correlation is the same order
(0.036), not $o(\cdot)$ relative to the true one. Phase-normalised by
$\Xi_1(\nu)$ (removing target-direction coherence), at $X=1.6\cdot10^5$:
$\overline{L_{i,1}/(\Xi_1(\nu)R_i)}=+0.0107$,
$\overline{R_{i,1}/(\Xi_1(\nu)R_i)}=-0.0459$,
$\overline{G_{i,1}/(\Xi_1(\nu)G_i)}=-0.0408$,
$\overline{S_{i,1}/(\Xi_1(\nu)S_i)}=-0.0577$,
twist $-0.0352$ [COMPUTED]. Prime and semiprime complements share a
small common coherence factor $c\approx-0.04$ to $-0.06$ (disc-geometry
bias of $\beta$ direction given $\nu$); $L_{i,1}\approx c\,L_i$ up to
the $c_G\ne c_S$ coefficient difference. No new sign information.

### 3.3 Sector (quadrant) variant: coherence is large, shared, and coefficient-only [COMPUTED]

Restricting $\pi,\beta$ to the open first quadrant forces
$\arg\beta$ to cohere with $\arg\nu$, so angular sums become
main-term sized — for true object and twist alike. At
$X=1.6\cdot10^5$ (31,360 targets): mean $G_i=1{,}198.8$,
$S_i=425.7$, $L_i/R_i=-0.491$, $L_i<0$ on 99.6% of targets (min
$G_i=0$: quadrant targets near the axes are Landau-type hard, §5);
phase-normalised coherence factors
$c_G=\overline{G_{i,1}/(\Xi_1(\nu)G_i)}=+0.461$,
$c_S=+0.598$, $c_R=+0.496$;
$\overline{L_{i,1}/(\Xi_1(\nu)R_i)}=-0.197$,
twist $\overline{2S_{i,1}/(\Xi_1(\nu)R_i)}=+0.299$ [COMPUTED].
So $L_{i,1}\approx\Xi_1(\nu)(c_SS_i-c_GG_i)$: the sector angular
statistic is the unweighted correlation with changed coefficients
($c_S/c_G\approx1.30$, a radial-distribution effect — rough
semiprime $\beta$ sits at smaller typical norm, hence tighter angle
concentration [HEURISTIC explanation]). It distinguishes $G_i$ from
$S_i$ only in the sense that any smooth archimedean weight
$w(\beta/\nu)$ does — exactly the DYAS smoothing audit conclusion in
rational form (weight changes coefficients, target unchanged in
strength). The twist matches it with the opposite sign. **F2 is
falsified**: no angular main term exists that the twist cannot match
by the same coherence mechanism.

### 3.4 Local densities: F3 fails [COMPUTED + PROVED]

Twist-to-true local density ratio $1+\sum_{d\mid\beta}\lambda_i(\beta)/
\#\{d\mid\beta\}$, $N(\beta)\le X$, all $d$ with $N(d)\le50$:
max deviation from 1 is $0.050$ at $X=4\cdot10^4$, $0.028$ at
$X=1.6\cdot10^5$, shrinking with $X$; e.g. $d=1+i$: $1.0087\to1.0049$;
$d=2+i$ ($N=5$): $1.0121\to1.0055$; $d=3$ ($N=9$, inert):
$1.0278\to1.0034$ [COMPUTED]. Hecke means on the same sublattices:
max $\lvert\overline{\Xi_1}\rvert$ over $d\mid\beta$ is $0.0063\to
0.0017$ [COMPUTED]. As proved in §1, the ratio tends to 1 for every
fixed $d$ by $\lambda_i$-cancellation in $\mathbb Z[i]$, and
$\Xi_k$-weighted local densities are likewise matched. **F3 is
falsified**: geometry imposes no local constraint the twist violates.

## 4. Eisenstein integers (brief) [COMPUTED]

$\mathbb Z[\omega]$, $\omega=e^{2\pi i/3}$, norm $a^2-ab+b^2$, six
units; $3$ ramifies, $p\equiv1\pmod3$ splits, $p\equiv2\pmod3$ inert;
$\Omega_E$ and $\lambda_E$ again depend only on the norm [PROVED,
same formula with coefficient $\tfrac12$ on inert primes];
unit-invariant angular character $\Xi^E(\alpha)=(\alpha/|\alpha|)^6$.
Annulus means: $X=10^4$: prime $n=3{,}390$,
$\lvert\overline{\Xi^E}\rvert=0.00456$, semiprime $n=6{,}354$, $0.00358$;
$X=10^5$: prime $n=26{,}796$, $0.00513$, semiprime $n=58{,}536$,
$0.00742$; axis-prime fraction $0.0053\to0.0022$ [COMPUTED]. Same
verdict as Gaussian, with $6$-fold instead of $4$-fold symmetry.
Cubic-reciprocity characters mod a prime ideal are finite-order Hecke
characters: prime values equidistribute, semiprime values are products
of two such, also equidistributed [PROVED standard]; they are local
density data of exactly the type the twist matches. Eisenstein
Goldbach is, if anything, softer (no evenness condition needed
conjecturally [CONJECTURE lit.]) but binary pointwise is equally open
and equally parity-blocked. No extra mechanism.

## 5. Literature [PROVED lit. unless labelled]

- **Gaussian Goldbach formulations.** Holben–Jordan (1968): every even
  Gaussian integer is a sum of two Gaussian primes, with angle
  variants $\le\pi/4$, $\le\pi/6$; Mitsui: number-field version; Knill:
  quadrant version ($a,b>1$, primes in open first quadrant), which
  implies Landau's $n^2+1$ problem via targets $2n+2i$, hence is at
  least as hard as a known open problem [CONJECTURE]. Binary pointwise:
  open in every formulation.
  https://arxiv.org/pdf/1606.05958
- **Chen in $\mathbb Z[i]$.** Banerjee–Rahaman: every even Gaussian
  integer of large norm is a Gaussian prime plus an integer with at
  most two Gaussian prime factors, $r(\nu)\gg\mathfrak S_1(\nu)
  N(\nu)/\log^2N(\nu)$ by linear sieve — the parity wall reproduced
  verbatim in $\mathbb Z[i]$, geometry notwithstanding.
  https://arxiv.org/pdf/2406.16311
- **Density/ternary sector Goldbach.** Giannitsi–Krause–Lacey–Mousavi–
  Rahimi: ternary Gaussian Goldbach in arbitrary sectors (away from
  boundary), density version of binary (exceptional set
  $\ll N/\log^BN$), via Fourier high/low decomposition of prime
  averages. Averaged/density quantifiers only — the same quantifier
  gap as rational almost-all Goldbach; no fixed-$\nu$ binary result.
  https://arxiv.org/html/2309.14249
- **Angles/Hecke.** Hecke (1919) equidistribution of Gaussian prime
  angles; Kubilius short arcs; Harman–Lewis narrow sectors by sieve +
  Hecke $L$ zero-free regions; Huang–Liu–Rudnick almost-all narrow
  sectors unconditionally; Rudnick–Waxman variance/fine-scale
  statistics, GRH-conditional bounds and random-matrix conjecture.
  All are marginal distribution results for prime ideals, proved via
  $L(s,\Xi_k)$ — Type-I-flavoured information in DYAS terms, preserved
  by the twist (§§1, 3.4).
  http://www.math.tau.ac.il/~rudnick/papers/Rudnick-Waxman2019_Article_AnglesOfGaussianPrimes.pdf
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4541183C02D39FD651979931A1B3B302/S0025579300014388a.pdf/gaussian_primes_in_narrow_sectors.pdf
  http://www.math.tau.ac.il/~rudnick/papers/aa190331-23-7.pdf
- **Friedlander–Iwaniec parity breaking (the real analogy).** Primes
  $a^2+b^4$: asymptotic formula, parity-sensitive sieve. The mechanism
  is *not* angle equidistribution. It is algebraic factorisation in
  $\mathbb Z[i]$, $a^2+b^4=(a+ib^2)(a-ib^2)$, giving the thin sequence
  a divisor/bilinear structure, plus bilinear forms in Jacobi symbols
  / automorphic estimates that supply genuine Type-II information
  about the sequence whose primality is tested. Geometry helps there
  because the *values* factor in a larger ring.
  https://archive.org/download/arxiv-math9811185/math9811185.pdf
  https://pmc.ncbi.nlm.nih.gov/articles/PMC19742/

## 6. Ranking, transfer, obstruction

Ranked mechanisms, by parity content for a fixed-target joint
correlation:

1. **FI-type algebraic factorisation of the tested values**
   [PROVED lit. in its setting]. Genuine parity breaking, because
   bilinear/Type-II estimates exist for the factorable sequence.
   Transfer to DYAS: **none known**. The rational complement $N-p$
   (and Gaussian complement $\nu-\pi$) has no parametrisation
   $a^2+b^4$-style relative to the fixed target; restricting the
   complement to norm-form values changes the problem to a
   Waring–Goldbach/thin-summand statement that does not imply
   $G>S$ or MIN. This is the only mechanism in the area that has ever
   broken parity, and it breaks it for a different quantifier
   (prime values of a polynomial sequence, averaged over the
   sequence), not for a fixed additive complement.
2. **Sector/angular coherence weighting** [COMPUTED §3.3]. Main-term
   sized, coefficient-changing ($c_S/c_G\approx1.30$), twist-matched
   with opposite sign. Equivalent in strength to smooth archimedean
   weighting of the complement; DYAS smoothing audit already showed
   such weights do not weaken MIN. No transfer.
3. **Hecke angular equidistribution / fine-scale angle statistics**
   [PROVED lit.; COMPUTED §3.1]. Marginal, averaged, twist-preserved.
   Prime vs semiprime separation exists only at fine-scale variance
   level, averaged over all prime ideals $\le X$; converting a
   marginal statistic into a fixed-$\nu$ sign for $L_i(\nu)$ is the
   same averaged-to-pointwise gap that blocks every DYAS averaged
   result, with the exceptional set free to contain $\nu$. No
   transfer.
4. **Eisenstein / cubic characters** [COMPUTED §4]. Same structure,
   $6$-fold symmetry, finite-order characters are local data. No
   transfer.

**Obstruction, stated exactly.** In $\mathbb Z[i]$ (and
$\mathbb Z[\omega]$), parity $\lambda_i$ is a function of the norm
alone [PROVED §1]; angle is an independent coordinate whose
distribution, jointly with divisibility by any fixed ideal, is
equidistributed for prime, semiprime, rough and twisted sequences
alike [PROVED lit. + COMPUTED §§3.1, 3.4]. The twist
$\rho_Y(1+\lambda_i)$ therefore matches *all* local densities
including Hecke-weighted ones, flips $L_i$ from $-0.40R_i$ to
$+0.60R_i$ [COMPUTED], and matches every angular joint main term up
to the shared coherence factor [COMPUTED §§3.2–3.3]. Any argument
using only local densities + angular/Hecke equidistribution +
sector geometry proves the same bound in the twist, where the
conclusion is false. The missing information is unchanged: joint
cancellation of $\lambda_i(\nu-\pi)$ against the prime $\pi$ at fixed
$\nu$ — BIL-MAIN content in Gaussian dress. Gaussian Goldbach itself
is open, Chen's theorem in $\mathbb Z[i]$ stops at $P_2$ exactly as
over $\mathbb Z$, and the quadrant formulation is Landau-hard; the
extra dimension buys density and ternary results (2-D Fourier
averages) but not binary pointwise parity.

## 7. Verdict and next experiment

**Verdict: KILL angular/Hecke/sector geometry as a parity-breaking
mechanism for MIN.** F1, F2, F3 all falsified [COMPUTED + PROVED
lit.]. Geometry distinguishes prime from semiprime only through
(i) norm arithmetic, which is the original problem, (ii) coefficient
changes under archimedean weighting, twist-matched, and (iii)
fine-scale marginal angle statistics, averaged and quantifier-wrong.

Next experiment, only if Directive 12 wants a positive control rather
than another kill: a **norm-form complement** test in the FI spirit —
replace the complement condition by $\beta=\gamma\bar\gamma$-type
factorable values (e.g. rational complement $m=a^2+b^4$) and verify
computationally that the resulting joint object *does* separate from
its twist via bilinear structure, quantifying exactly which
quantifier is bought (averaged over the thin sequence) and that it
does not specialise to fixed $N$. That is a calibration of the
obstruction, not a route to MIN; do not fund it as a MIN attack.
MIN, BIL-MAIN, separation and Goldbach remain unproved.

## Sources

Internal: `minimum-theorem.md`, `rough-complement.md`,
`directive11.md` (twist countermodel, smoothing audit),
`directive12_gaussian.py` / `directive12_gaussian-data.json` (new).
External: Knill, Goldbach for Gaussian/Hurwitz/Octavian/Eisenstein
primes, https://arxiv.org/pdf/1606.05958 ; Banerjee–Rahaman, Chen
à la Gaussian, https://arxiv.org/pdf/2406.16311 ;
Giannitsi–Krause–Lacey–Mousavi–Rahimi, averages over Gaussian primes,
https://arxiv.org/html/2309.14249 ; Rudnick–Waxman, angles of
Gaussian primes,
http://www.math.tau.ac.il/~rudnick/papers/Rudnick-Waxman2019_Article_AnglesOfGaussianPrimes.pdf ;
Harman–Lewis, Gaussian primes in narrow sectors,
https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4541183C02D39FD651979931A1B3B302/S0025579300014388a.pdf/gaussian_primes_in_narrow_sectors.pdf ;
Huang–Liu–Rudnick, almost all narrow sectors,
http://www.math.tau.ac.il/~rudnick/papers/aa190331-23-7.pdf ;
Friedlander–Iwaniec, $X^2+Y^4$ captures its primes,
https://archive.org/download/arxiv-math9811185/math9811185.pdf and
https://pmc.ncbi.nlm.nih.gov/articles/PMC19742/ .
