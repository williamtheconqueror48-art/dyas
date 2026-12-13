# Route 7 — Novel combinations / hybrid formulae for binary Goldbach

**Internal research note, DYAS, 13 December 2026. No public claim.**
Question: can combining the Li–Liu operator projection with dispersion,
the $\delta$-method, sieve/smoothing weights, amplification, Heath–Brown
decomposition, or Motohashi spectral theory produce cancellation that
none of the ingredients has alone? Short answer: **the hybrids are real
and powerful for averaged, almost-all, ternary, and almost-prime
conclusions, and one hybrid (Heath–Brown + $\delta$ + spectral
reciprocity) is a genuinely non-circular reformulation with external
content; but every hybrid that would give pointwise binary positivity
either (a) averages over a family in which the target $N$ is not
distinguished, (b) optimises inside a fixed two-variable problem where
only constants can move, or (c) assumes an off-diagonal bound equivalent
to the minor-arc estimate.** Labels: **PROVED / EQUIVALENT / CIRCULAR /
FALSE** (FALSE = false as stated, i.e. the claimed implication does not
hold from the stated inputs).

## 0. Notation and the test every hybrid must pass

As in `operator-approach.md`: $\phi\in C_c^\infty$, $\operatorname{supp}
\phi\subset[1/3,2/3]$, $\phi(u)=\phi(1-u)$,
$\mathcal G_\phi(N)=\frac1N\sum_{n+m=N}\Lambda(n)\Lambda(m)
\phi(n/N)\phi(m/N)$ (coprimality suppressed),
$\mathfrak S(N)$ the singular series, $2C_2\le\mathfrak S(N)\ll\log\log N$.
Odd characters mod $N$ give exactly, unconditionally,
$\mathcal G_\phi(N)=\mathcal D(N)-\mathcal P(N)$ with
$\mathcal P(N)=\frac{2}{\varphi(N)}\sum_{\chi\ \mathrm{odd}}|P_\chi|^2\ge0$,
$P_\chi=N^{-1/2}\sum_n\Lambda(n)\chi(n)\phi(n/N)$, and under GRH(N)
$\mathcal G_\phi(N)=c_\phi\mathfrak S(N)-\langle T_Nv_N,v_N\rangle$ with
known bound $\|T_N\|\ll(\log N)^2$ against the needed $o(1)$; Hypothesis S
is the norm bound restated, hence **CIRCULAR** as an input. Positivity is
the one-sided $\mathcal P(N)<\mathcal D(N)$, where
$\mathcal D(N)\asymp\log N$ and the margin
$\mathcal D-\mathcal P=c_\phi\mathfrak S(N)\asymp1$ is a *relative* saving
of only $\asymp1/\log N$ inside $\mathcal P$. **[PROVED, operator note
§§2–5.]**

A hybrid is non-circular only if it supplies at least one of:
(i) a family average in which $N$ is distinguished by an amplifier whose
cost is provably smaller than its gain; (ii) extra structure one factor
actually has (bilinearity, a smooth divisor, automorphic coefficients)
that the other factor can consume; (iii) a one-sided inequality
(positivity, an upper bound for $\mathcal P$) rather than an asymptotic.
Failing all three, the hybrid is a change of coordinates and the hard
estimate is **EQUIVALENT** to pointwise Hardy–Littlewood / minor arcs.

## 1. Dispersion (Linnik; Bombieri–Friedlander–Iwaniec)

Linnik's dispersion method estimates a *variance over moduli*: for a
sequence in progressions, $\sum_{D\sim D_1}|\sum_{m\equiv l(D)}a_m-
\text{main}|^2$ is shown small by Cauchy–Schwarz, opening the square,
Poisson summation, and Kloosterman-sum bounds; Chebyshev then gives the
formula for almost all $D$, exceptional moduli being absorbed by trivial
bounds. Linnik used it for the Titchmarsh divisor problem
$\sum_{p\le x}\tau(p-1)$ and binary additive divisor problems — the
"binary" there is divisor–divisor, not prime–prime. **[PROVED,
classical; Drappeau's overview traces Linnik 1963 → Bombieri–Fouvry–
Friedlander–Iwaniec.]** BFI pushed primes in progressions with a *fixed
residue* $a$ beyond Bombieri–Vinogradov: for well-factorable weights
$\lambda_q$ of level $Q\le x^{4/7-\epsilon}$,
$\sum_q\lambda_q\bigl(\psi(x;q,a)-x/\varphi(q)\bigr)\ll x(\log x)^{-A}$;
Maynard reached $x^{3/5-\epsilon}$ for triply well-factorable weights.
**[PROVED.]**

Applied to Goldbach with $a=N$, $q\mid N-p$: this is distribution of the
shifted prime $N-p$ to moduli up to $N^{4/7}$ (resp. $N^{3/5}$), exactly
the input that improves Chen-type almost-prime exponents. The precise
sufficient statement one would want is

> (DISP) $\sum_{q\le N^{\theta}}\lambda_q\,
> \bigl(\psi(N;q,N)-N/\varphi(q)\bigr)=o(N/\log N)$ for some
> $\theta>1/2$ and sieve weights $\lambda_q$ ⟹ $\mathcal G_\phi(N)>0$.

**(DISP) is FALSE as stated.** Level $\theta<1$ distribution data is
congruence (Type-I) information; the parity obstruction says such data
cannot separate $\Omega(N-p)$ odd from even, and the linear-sieve lower
bound needs $s=\log D/\log z>2$ with $z\approx N^{1/2}$, i.e. $D>N$,
which no distribution theorem can give. Even Elliott–Halberstam
($\theta\to1$) does not by itself prove binary Goldbach. **[PROVED
barrier: Selberg parity; BFI/Maynard levels are the proved inputs.]**
Dispersion hybridised with the operator projection fares no better:
averaging $\mathcal P(N)$ over moduli $q$ near $N$ destroys the exactness
that made modulus $=N$ special (the projection detects $n+m=N$ only at
$q=N$), and what remains is a Barban–Davenport–Halberstam-type variance
— an averaged statement. **Trade-off, stated plainly: exactness at
$q=N$ or averageability over $q$, not both. [PROVED as a structural
identification.]**

## 2. The $\delta$-method (Duke–Friedlander–Iwaniec; Heath–Brown)

The $\delta$-symbol detects $n+m-N=0$ by a smooth partition of the
circle: $\delta_{h=0}\approx Q^{-2}\sum_{q\le Q}\sum_{a(q)}^{*}e(ah/q)
\times(\text{smooth weight})$, $Q\approx N^{1/2}$, converting the
correlation into complete exponential sums where averaging over $a$ (and,
in Heath–Brown's refinement, over $q$) produces Kloosterman sums —
the Kloosterman refinement of the circle method. **[PROVED machinery;
DFI invented it for shifted convolutions/subconvexity, Heath–Brown
developed the double refinement.]** For $\Lambda*\Lambda$ the sufficient
statement is

> (DELTA) the $\delta$-method off-diagonal (all $q$ above the major-arc
> range, after Poisson/Voronoi in both variables) is $o(N)$ unweighted,
> uniformly in even $N$.

**(DELTA) is EQUIVALENT** to the pointwise minor-arc estimate: the
$\delta$-symbol *is* a smoothed circle method, so its off-diagonal is
the minor arcs after Voronoi dualisation. The method earns its keep
when one sequence has a Voronoi formula with a shorter dual sum —
divisor functions, Hecke eigenvalues — where DFI-type shifted-convolution
bounds with power saving are **PROVED**. $\Lambda$ has no such formula;
it must first be decomposed (Vaughan/Heath–Brown, §5) into Type-I
(smooth, evaluable, parity-blind) and Type-II (bilinear) pieces, at
which point the $\delta$-method is re-deriving the circle-method
minor-arc problem in Kloosterman coordinates. No cancellation is created
by the rewriting; the Weil bound for individual Kloosterman sums is
exactly one logarithm too weak, matching the parity deficit.
**[EQUIVALENT; barrier sourced to parity/minor arcs.]**

## 3. Linnik dispersion and Goldbach: almost-all and ternary

Two conflations must be separated. (a) *Almost-all binary Goldbach*
(exceptional set $E(x)\ll x^{0.72}$, Pintz; Montgomery–Vaughan
$x^{1-\delta}$) is an $L^2$-over-$N$ statement — Parseval plus the
fourth moment of prime exponential sums — dispersion-*like* in spirit
but not Linnik's theorem, and it is **PROVED** only as an average.
Amplifying it to "no exceptions" is precisely the open step (§6).
(b) *Ternary Goldbach* (Helfgott) works because the third prime supplies
a spare factor $\sup_{\mathfrak m}|S(\alpha)|$ to spend against
$\int|S|^2$; binary has no spare factor. **[PROVED.]** The claim
"dispersion solved ternary, hence a dispersion hybrid should reach
binary" is **FALSE**: what dispersion/circle methods spend in ternary
is the extra variable, and no hybrid manufactures an extra variable at
fixed $N$ — smoothing, weights, and projections all act on the same two
factors. Linnik-type results in short intervals (Goldbach numbers in
$[N,N+(\log N)^{3+\epsilon}]$ under RH) likewise give existence
*somewhere* in a window, not at $N$. **[PROVED, conditional as stated.]**

## 4. Smoothing-weight optimisation; operator + sieve weights

Optimising $\phi$ (support, Mellin decay, $c_\phi$ versus
$\|v_N\|$ and $\|T_N\|_{HS}$) moves constants in
$|\mathcal G_\phi-c_\phi\mathfrak S|\ll\|T_N\|$; the gap is
$(\log N)^2$ versus $o(1)$, a matter of exponents of $\log N$, not
constants. The variational problem over $\phi$ in this fixed
two-variable setting has a finite optimum ratio, so "choose $\phi$
cleverly to close the gap" is **FALSE**. Contrast Maynard–Tao: there
the weight $F(t_1,\dots,t_k)$ lives in $k$ dimensions and the ratio
$M_k=\sup_F kJ(F)/I(F)\ge\log k-2\log\log k-2$ *grows with $k$*, which
is why bounded gaps follow from Bombieri–Vinogradov alone. Binary
Goldbach is frozen at $k=2$; there is no dimension to grow. **[PROVED:
Maynard's variational lower bound and its $k$-dependence.]** Short-window
smoothing ($|n-N/2|\le N^{1/2}(\log N)^B$) makes the target strictly
stronger, not weaker.

Inserting sieve weights into the operator identity — e.g. Chen weights
$w(n)w(N-n)$ penalising $\Omega(N-n)\ge3$, or Selberg weights
$(\sum_{d\mid n(N-n)}\lambda_d)^2$ — gives a weighted
$\mathcal G^w=\mathcal D^w-\mathcal P^w$ whose positivity for
*almost-prime* pairs is **PROVED** (Chen $1+2$; modern refinements via
BFI/Maynard levels improve the exponent in $1+1.9$-type results).
Extracting prime–prime requires

> (SIEVE) $\mathcal G^{1+2}(N)-\mathcal G^{1+pq}(N)>0$, i.e. an upper
> bound for the semiprime contribution strictly below the proved
> almost-prime lower bound, at the same $N$.

**(SIEVE) is EQUIVALENT** to binary Goldbach given Chen, and parity says
the two terms are indistinguishable to congruence data at the required
precision: the sieve lower bound and semiprime upper bound meet at the
parity wall. Operator language does not change this: $\mathcal P^w\ge0$
still, and $\mathcal P^w<\mathcal D^w$ with prime-purifying weights is
the same one-sided inequality. **[EQUIVALENT; parity barrier.]**

## 5. Heath–Brown identity as the hybrid engine

Heath–Brown's identity, for $z=N^{1/k}$, $n\le N$:
$\Lambda(n)=\sum_{j=1}^k(-1)^{j-1}\binom{k}{j}
(\mu_{\le z}^{*j}*\log*\mathbf 1^{*(j-1)})(n)$ — an exact convolution
decomposition into $2j$ variables, the $\mu$-variables truncated at $z$.
**[PROVED, elementary convolution algebra.]** Inside $P_\chi$ this turns
twisted prime sums into multilinear character sums; inside the
$\delta$-method it produces shifted convolutions of divisor-like
functions with truncated-$\mu$ coefficients. This is the one place a
hybrid can import genuinely external structure: divisor correlations
$\sum_n\tau(n)\tau(N-n)$ admit Motohashi's spectral decomposition
(§7) with power-saving error, pointwise in the shift. The sufficient
statement is

> (HB) every Heath–Brown piece of $\mathcal G_\phi(N)$ with $j\ge2$,
> after $\delta$/Voronoi dualisation, is $o(1)$ in the
> $\mathcal G_\phi$ normalisation, uniformly in $N$, *with the
> truncated-$\mu$ coefficients retained*.

**(HB) is EQUIVALENT** to the minor-arc bound — it is Vaughan/Heath–Brown
minor-arc analysis restated — *unless* the spectral side (§7) bounds the
dual sum by automorphic input (Kuznetsov, spectral large sieve) rather
than by absolute values. That conditional is the honest non-circular
angle, assessed in §8. Note the failure mode to avoid: dropping the
$\mu$-truncation (replacing $\mu_{\le z}$ by $\mu$) or bounding pieces
separately destroys the cancellation between pieces, exactly as bounding
$\mathscr P_N,\mathscr D_N,\mathscr K_N$ separately lost $(\log N)^2$ in
the operator route. **[PROVED identity; (HB) EQUIVALENT as stated.]**

## 6. Averaged-to-pointwise amplification

Amplification (Duke–Friedlander–Iwaniec; Iwaniec) embeds a target $z_{j_0}$
in a family $\{z_j\}$, weights by an amplifier
$\mathcal L_j(\mathbf a)=\sum_n a_n\lambda_j(n)$ large at $j_0$ and
small on average, and deduces a pointwise bound from an amplified
second moment: $|z_{j_0}|\le K\|\mathbf a\|/|\mathcal L_{j_0}(\mathbf a)|$.
**[PROVED machinery, the engine of subconvexity.]** For Goldbach the
candidate families are: even $N'$ near $N$ (shifting/convolution
$\sum_h w_h\mathcal G(N+h)$), odd characters $\chi\bmod N$, and zeros of
$L(s,\chi)$. Each fails the amplifier test for a stated reason.
Shifting: positivity of a window average plus a variance bound still
permits $N$ itself to be exceptional; an amplifier distinguishing one
even integer from its neighbours would need coefficients correlating
with $\mathfrak S(N+h)$ beyond its known smooth dependence on small
prime divisors — that correlation is the conjecture. **[FALSE as a
route from almost-all to all, without new input.]** Characters:
weighting $\mathcal P(N)$ by $\sum_{l\le L}a_l\chi(l)$ changes the
identity — the weighted sum no longer equals $\mathcal D-\mathcal G$ —
unless the amplifier is $\equiv1$ on all odd $\chi$, impossible for
$L\ll N$ by orthogonality. **[PROVED obstruction.]** Zeros: the
pair-correlation form of the operator identity is an average over zeros
of conductor dividing $N$; amplifying there is amplifying inside an
**EQUIVALENT** reformulation. Amplification works in subconvexity
because Hecke eigenvalues $\lambda_j(n)$ are known to be large at the
target for *chosen* $n$; no analogous known-large quantity singles out
$N$. This asymmetry is the precise reason averaged Goldbach results
(exceptional sets, dispersion, BDH variance) do not amplify.

## 7. Motohashi spectral theory: what it does and does not give

Motohashi's formula expresses the fourth moment
$\int|\zeta(\tfrac12+it)|^4V(t/T)dt$ as a main term plus a spectral sum
over Maass forms involving $L(\tfrac12,\psi_j)^2$ — a cubic moment of
GL(2) $L$-functions — via the spectral decomposition of the binary
additive divisor problem $\sum_n\tau(n)\tau(n+b)V(n/b)$, whose
off-diagonal is $\sum_j b^{1/2}\lambda_j(b)L(\tfrac12,\psi_j)^2
\widetilde V(t_j)/L(1,\psi_j,\mathrm{Ad})+\cdots$. **[PROVED;
Motohashi 1994/1997, precursor and formula.]** Relevance to Goldbach is
real but indirect, in three ways. (i) The $L^2$-over-$N$ Goldbach error
*is* a fourth moment of prime exponential sums, the $\Lambda$-analogue
of what Motohashi computes for $\zeta$; his formula is the proved model
showing such moments have spectral content. (ii) After Heath–Brown
decomposition (§5), the divisor-like pieces of $\mathcal G_\phi$ are
exactly shifted convolutions to which Motohashi/Kuznetsov technology
applies, with the shift $b=N$ entering through Hecke eigenvalues
$\lambda_j(N)$ — external automorphic data, not defined from Goldbach.
(iii) Spectral reciprocity in this circle (Motohashi-type formulae for
fourth moments of Dirichlet $L$-functions) underlies modern subconvexity
and hence distribution results feeding §1. What Motohashi does *not*
give: a spectral expansion of $\sum_n\Lambda(n)\Lambda(N-n)$ itself.
$\Lambda$ is not a Hecke eigenvalue sequence; the $\mu$-truncations in
§5 are precisely the parity-sensitive residue. The sufficient statement

> (MOT) $\mathcal G_\phi(N)=c_\phi\mathfrak S(N)+
> \sum_j \lambda_j(N)\,c_j(\phi,N)$ with
> $\sum_j|\lambda_j(N)c_j|=o(1)$ by spectral large sieve / moment bounds

is **EQUIVALENT** to pointwise Hardy–Littlewood if the bound is merely
asserted, and **CIRCULAR** if $c_j$ are defined so as to encode the
error (the Hypothesis-S failure mode). It becomes non-circular only if
the expansion is *derived* (via $\delta$ + Voronoi + Kuznetsov) with
$c_j$ explicit in $L$-values and the bound proved from automorphic
inputs whose strength is independently known. No such derivation for
$\Lambda*\Lambda$ exists; for $\tau*\tau$ it is Motohashi. **[PROVED
for divisor; EQUIVALENT/CIRCULAR for $\Lambda$ as stated.]**

## 8. Verdict: the genuinely non-circular hybrid angle

One angle survives honest labelling, and it is a research programme, not
a proof. **Heath–Brown + $\delta$-method + Motohashi/Kuznetsov spectral
reciprocity applied to the operator's $\mathcal P(N)$**: decompose both
$\Lambda$'s, dualise the shifted convolutions, and land on a spectral
sum over automorphic forms (level dividing a power of the moduli in
play) with coefficients $\lambda_j(N)$ and central $L$-values. This is
non-circular in the same sense the pair-correlation equivalence is: the
spectrum is defined independently of Goldbach, so a bound there would be
new cancellation, not a restatement — *if* it can be proved from
spectral large sieve / moment estimates at the required strength. The
honest caveat: every known estimate of that strength for the
$\mu$-truncated pieces is currently **EQUIVALENT** to minor-arc control,
and parity predicts the spectral sum must encode the same one-logarithm
deficit; the programme's value is that it moves the deficit to a place
where subconvexity technology has repeatedly found savings unavailable
to elementary bounds. Secondary, proved-value hybrids: dispersion +
sieve weights improving Chen exponents and exceptional sets (§§1, 4) —
real progress *around* binary Goldbach, never through it. Everything
else surveyed — weight optimisation at $k=2$, amplifier-free shifting,
$\delta$-method alone, Hypothesis-S-style spectral assumptions — is
**FALSE** as an implication or **CIRCULAR**. The wall is one wall:
parity / minor arcs / average-to-pointwise, and hybrids help exactly
when they import structure (extra variable, bilinearity, automorphic
spectrum) that the binary prime–prime correlation does not natively
have.

## 9. Lean fragment idea

Formalise the two finite, exact ingredients whose analytic analogues
carry the loss, in core Lean (no Mathlib), extending the operator toy
model: (a) **amplifier inequality**: for $w_j\ge0$,
$\sum_j w_j|z_j|^2\le K$ and $w_{j_0}\ge A>0$ imply
$|z_{j_0}|^2\le K/A$ — with the hypothesis $w_{j_0}\ge A$ explicit, so
the formal statement itself exhibits what Goldbach lacks; (b) **finite
Heath–Brown identity** over $\mathbb Q$ with $\log$ replaced by a formal
additive function $\ell$ satisfying $\ell(mn)=\ell(m)+\ell(n)$ on the
relevant range, i.e. Dirichlet-convolution algebra
$\Lambda=\sum_j(-1)^{j-1}\binom{k}{j}\mu_{\le z}^{*j}*\ell*
\mathbf 1^{*(j-1)}$ for $n\le z^k$, proved by the
$(\epsilon-\mathbf1*\mu_{\le z})^{*k}$ vanishing argument. Both are
kernel-checkable finite algebra; neither claims analytic content.
**[PROVED-able; toy/fragment only.]**

## 10. Computational test idea

For even $N\le2\times10^6$ (sieve $\Lambda$, FFT convolution), compute
$\mathcal G_\phi(N)$, $\mathcal D(N)$, $\mathcal P(N)/\mathcal D(N)$ for
a family of $\phi$ (varying support width), the $\delta$-method
truncation error at $Q=N^{\theta}$, $\theta\in\{1/3,1/2,4/7,3/5\}$, and
the Heath–Brown piece-wise cancellation ratio
$\sum_j|\text{piece}_j|/|\sum_j\text{piece}_j|$ for $k=2,3,4$.
Predictions to falsify: (i) $\mathcal P/\mathcal D=1-c_\phi\mathfrak
S(N)/\mathcal D+o(1/\log N)$ with no $\phi$ improving the *rate*;
(ii) $\delta$-truncation error plateaus at the parity scale rather than
improving past $\theta=1/2$; (iii) HB pieces cancel only jointly, ratio
growing like a power of $\log N$. Negative control: replace $\Lambda(n)$
by $\Lambda(n)$ on $\Omega$-odd $n$ only versus the parity-twisted
sequence $(1+\lambda_{\mathrm{Liouville}}(n))$-weighted analogue and
verify every hybrid statistic above is unchanged to within the parity
margin — a computational exhibit that the statistics are parity-blind.
Any statistic that *does* separate the control from $\Lambda$ at scale
$o(1/\log N)$ relative would be a genuine lead; none is expected.

## Sources

- Operator context: `~/workspace/dyas/research/operator-approach.md`
  (Li–Liu projection, GRH conditional identity, Hypothesis S circular).
- Dispersion/BFI: Drappeau, *Sums of Kloosterman sums… dispersion
  method*, overview of Linnik → BFI:
  https://arxiv.org/html/1504.05549 ; Linnik, *Dispersion of divisors…*:
  https://sovietrxiv.org/items/ru-195801.70800 ; BFI level $4/7$,
  Maynard $3/5$: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/6F019883E34D9946AFD27A30A4061440/S0008414X00009342a.pdf/on_a_theorem_of_bombieri_friedlander_and_iwaniec.pdf
- $\delta$-method: Li–Myerson–Vishe, two-dimensional $\delta$-symbol
  (DFI origin, Heath–Brown refinement): https://www.maths.dur.ac.uk/users/pankaj.vishe/2dDelta.pdf ;
  Munshi, circle method and $L$-functions: https://arxiv.org/pdf/1202.4068
- Almost-all/ternary/short intervals: Goldston, *Linnik's theorem on
  Goldbach numbers in short intervals*:
  https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F73ED944781B38B244B14ADD72AD7B24/S001708950000937Xa.pdf/linniks_theorem_on_goldbach_numbers_in_short_intervals.pdf ;
  Helfgott, *Minor arcs for Goldbach's problem*:
  https://archive.org/stream/arxiv-1205.5252/1205.5252_djvu.txt
- Weights/Maynard variational problem:
  https://mathatlas.app/twin-primes/maynard-tao-and-polymath
- Heath–Brown identity (finite form):
  https://openmaths.org/courses/NT-DIRL/NT-DIRL-14.html
- Amplification philosophy: Ricotta, *The amplification method…*:
  https://ia803108.us.archive.org/30/items/arxiv-1502.04332/1502.04332.pdf ;
  Chamizo, *Correlation and lower bounds…*: https://arxiv.org/pdf/2305.07277
- Motohashi: *Local integral transforms and global spectral
  decomposition* (Motohashi formula and binary additive divisor
  precursor): https://link.springer.com/article/10.1007/s00039-025-00714-0 ;
  Ivić–Motohashi fourth-moment error:
  https://explore.openaire.eu/search/publication?pid=10.1112%2Fplms%2Fs3-69.2.309
- Parity/Chen/Friedlander–Iwaniec barrier summary:
  https://readaiproject.org/chapters/appendix-f-even-and-odd.html
