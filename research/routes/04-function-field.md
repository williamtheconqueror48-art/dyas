# Route 4 — Function-field / algebraic analogue

**Internal research note. Labels:** `[PROVED]` established theorem · `[OPEN]`
not proved in the stated range · `[HEURISTIC]` Hardy–Littlewood prediction ·
`[COMPUTED HERE]` enumeration run for this note · `[BARRIER]` obstruction to
transfer · `[SPECULATIVE]` programme without a theorem behind it.

## 0. Verdict first

The function-field analogue is the closest thing mathematics has to a
*completed* Goldbach theory, and it still does not complete. Precisely:

- `[PROVED]` **Ternary** Goldbach over $\mathbf F_q[t]$ for every $q$
  (Effinger–Hayes 1991), with a short list of characteristic-2 exceptions.
- `[PROVED]` **Binary** Goldbach and twin primes when $q$ is **large**
  relative to the degree $n$ (Hayes; Bender; Bender–Pollack; Bary-Soroker),
  with the predicted Hardy–Littlewood asymptotic.
- `[PROVED]` Binary/twin asymptotics for **fixed but sufficiently large**
  $q$ as $n\to\infty$ (Sawin–Shusterman 2022, odd characteristic,
  $q>685090\,p^2$).
- `[OPEN]` Binary Goldbach / twin primes for a **fixed small** field —
  $\mathbf F_2[t]$, $\mathbf F_3[t]$, $\mathbf F_5[t]$ — pointwise for all
  large degrees. This is the exact analogue of the integer problem, and it
  is open there too. Anyone who says "Goldbach is proved over
  $\mathbf F_q[t]$" without a size condition on $q$ is overstating it.
- `[BARRIER]` Nothing in the proofs transfers to $\mathbf Z$. The extra
  power comes from two things $\mathbf Z$ does not have: a second parameter
  ($q\to\infty$ with $n$ fixed, i.e. geometry over a growing base field) and
  Frobenius acting on étale cohomology, which makes the Riemann hypothesis
  a theorem (Weil/Deligne) and gives square-root cancellation in character
  and Möbius sums. $\operatorname{Spec}\mathbf Z$ has no Frobenius
  endomorphism and one archimedean place that is not a point of a curve.

The route's value for the integer problem is therefore diagnostic, not
direct: it shows *which* inputs are sufficient (level of distribution
$>1/2$, Chowla-type Möbius cancellation, GRH-strength prime distribution in
progressions) and that no *combinatorial/local* obstruction exists beyond
the singular series. It is a proof that the heuristic is right in a world
where the analytic inputs are theorems.

## 1. The dictionary, and where it already bends

| $\mathbf Z$ | $\mathbf F_q[t]$ |
|---|---|
| prime $p$ | monic irreducible $P$ |
| $\lvert n\rvert$ | $\lvert F\rvert = q^{\deg F}$ |
| $\log N$ | $n=\deg F$ (since $\log_q\lvert F\rvert=n$) |
| integers $\le x$ | monics of degree $n$ ($q^n$ of them) |
| prime number theorem $\pi(x)\sim x/\log x$ | $\pi_q(n)=\frac1n\sum_{d\mid n}\mu(d)q^{n/d}\sim q^n/n$ (exact, Gauss) |
| even $N$ | "even" $F$: divisible by every irreducible of norm $2$ |
| place at $\infty$ (archimedean) | point at infinity on $\mathbf P^1$, an ordinary closed point |

Two bends matter. First, **parity nearly disappears**: an irreducible of
norm $2$ exists only for $q=2$ ($t$, $t+1$), so for $q>2$ every polynomial
is "even" and for $q=2$ even means divisible by $t(t+1)$ [3]. Degree
bookkeeping replaces it — two monic degree-$n$ irreducibles sum to leading
coefficient $2$ — giving normalisations (a) degrees $n$ and $n-1$, both
monic, or (b) $\alpha P_1+\beta P_2=A$, $P_i$ monic of degree $n$
(Pollack [3]). They are **not equivalent** at small $q,n$ (§6).

Second, the problem is **two-parameter**: size $q^n$ can grow by
$n\to\infty$ at fixed $q$ (the true analogue of $x\to\infty$) or by
$q\to\infty$ at fixed $n$ (no integer analogue at all — it is a family of
varieties over larger and larger finite fields, where Lang–Weil point
counting applies). Almost every "proved" binary result lives, wholly or
partly, in the second regime. Keeping the regimes separate is the whole
discipline of this route.

## 2. Exact statements

**Ternary `[PROVED]`.** Effinger–Hayes, *A complete solution to the
polynomial 3-primes problem* (Bull. AMS 1991) and the monograph *Additive
number theory of polynomials over a finite field* (1991): with the
exception of polynomials of the form $t^2+a$ in characteristic $2$, every
noneven monic $F\in\mathbf F_q[t]$ of degree $n\ge2$ is a sum of three
monic irreducibles, one of degree $n$ and two of degree $<n$ [1, §1].
This is the Vinogradov analogue, proved for **all** $q$ — the circle
method closes because Weil's RH supplies what Vinogradov needed
zero-free regions for, in stronger form.

**Binary, large $q$ vs $n$ `[PROVED]`.** The conjectural statement
(Effinger–Hayes, as quoted by Bender [1, Conj. 1.2]): monic $F$, $\deg
F=n\ge2$, even if $q=2$, not of the form $t^2+t+a$ if $p=2$, should be
$F=F_1+F_2$ with $F_i$ monic irreducible, $\deg F_2=n$, $\deg F_1<n$.
What is proved:

- Hayes (1963): for $q$ large relative to $n$, $F$ is a sum of two
  irreducibles both of degree $n+1$, with an asymptotic as $q\to\infty$
  (under squarefree / $p\nmid n+1$ hypotheses) [1, §1].
- Bender: odd characteristic, $q>3n^4 16^{n^4}(n+1)^{8n^4+1}$ implies a
  representation with degrees $n$ and $n-1$ [1, Thm 1.1]. (An earlier
  quoted bound $q>8(n+6)^{2n^2}$ appears in Bender–Pollack [2]; Bender's
  later paper corrects the bound in his own earlier statement [1].)
- Bender–Pollack: for odd $q$ large compared with $n$, the count
  $R(F;q)$ of $(n-1,n)$-representations has the Hardy–Littlewood
  asymptotic $R(F;q)\approx \frac{q^{\,n-1}}{n(n-1)}\prod_{P\mid F}
  (1-\lvert P\rvert^{-1})^{-1}\prod_{P\nmid F}(1-(\lvert P\rvert-1)^{-2})$
  [2]. Note the main term $q^{n-1}/n(n-1)$: one degree is "spent" fixing
  the leading coefficient.
- Pollack: in the $\alpha P_1+\beta P_2$ normalisation,
  $R(A)\sim\mathfrak S(A)q^n/n^2$ holds **on average** over $A$ of degree
  $n$, unconditionally, and the exceptional set of even $A$ with
  $R(A)=0$ is $O(n^3 q^{(n+1)/2})$-scale against $q^n$ targets [3,
  Thms 1.1–1.2] — the analogue of Hardy–Littlewood's ERH-conditional
  exceptional-set bound, here unconditional because Weil replaces ERH.

**Binary/twin, fixed large $q$, $n\to\infty$ `[PROVED]`.**
Sawin–Shusterman, *On the Chowla and twin primes conjectures over
$\mathbf F_q[T]$*, Annals of Math. 196 (2022), 457–506: for odd $p$ and
$q>685090\,p^2$, the number of monic $f$ of degree $n$ with $f$ and $f+h$
both irreducible is $\sim\mathfrak S_q(h)q^n/n^2$ with power-saving error,
for every nonzero shift $h$; the same machinery (level of distribution
$>1/2$ for irreducibles, Chowla $k$-point Möbius correlations) yields the
Goldbach form [4]. Their abstract names the ingredients: a geometric
improvement of the function-field Burgess bound, Möbius mimicked by
Dirichlet characters on special subspaces, and a Fouvry–Michel-type
exponential-sum estimate [4]. The condition $q\gg p^2$ is not cosmetic:
for $p=3$ it first bites around $q=3^{15}$. Small fields are untouched.

**Twin primes / Hardy–Littlewood tuples.** Bary-Soroker: for fixed $n,r$
and odd $q\to\infty$, $\#\{f \text{ monic}, \deg n: f+a_1,\dots,f+a_r
\text{ all irreducible}\}=q^n/n^r+O_{n,r}(q^{n-1/2})$, shifts not even
fixed in advance [5] — in the large-$q$ regime the singular series
collapses to $1$ because local obstructions at small primes are washed
out. At fixed $q$, Hall-type elementary constructions give infinitely
many twin pairs $f,f+1$ for $q\ge3$ along sparse degrees, and
Castillo–Hall–Lemke Oliver–Pollack–Thompson adapted Maynard to bounded
gaps over $\mathbf F_q[t]$; the full Hardy–Littlewood asymptotic at fixed
small $q$ remains `[OPEN]`, exactly as over $\mathbf Z$.

## 3. Why it works there: Weil bounds and the polynomial circle method

Three inputs, in increasing order of "no integer analogue":

1. **Exact prime polynomial theorem.** $\pi_q(n)=q^n/n+O(q^{n/2}/n)$ from
   Möbius inversion of $q^n=\sum_{d\mid n}d\,\pi_q(d)$ — GRH-strength
   error for free, because $\zeta_{\mathbf F_q[t]}(s)=1/(1-q^{1-s})$ has
   no zeros at all. For general curves / $L$-functions, Weil (1948,
   curves) and Deligne (1974, general) prove every Frobenius eigenvalue
   on $H^i$ has absolute value $q^{i/2}$: the Riemann hypothesis is a
   theorem about weights of cohomology.
2. **Circle method with a clean major/minor arc split.** Hayes's
   polynomial circle method works on the compact group
   $\mathbf F_q((1/t))/\mathbf F_q[t]$-type unit interval; arcs around
   rationals $G/H$ are *disjoint balls* in an ultrametric, so there is no
   archimedean leakage between arcs and no smoothing losses. Pollack's
   fundamental estimate — approximation of the prime exponential sum by
   $\mu(H)/\varphi(H)$ on major arcs with Weil-strength error — is
   unconditional [3, §2.3]. Over $\mathbf Z$ the corresponding minor-arc
   bound is precisely what fails for binary problems: Parseval consumes
   the whole $L^2$ budget and no spare factor of the exponential sum
   remains to beat the main term $x/\log^2x$.
3. **Geometric square-root cancellation.** Character sums, Kloosterman
   sums, and Möbius correlations over $\mathbf F_q[t]$ are traces of
   Frobenius on $\ell$-adic sheaves; Deligne's weight bounds give
   cancellation $\ll q^{n/2}$ where the trivial bound is $q^n$, with
   constants controlled by Betti numbers. Sawin–Shusterman's level of
   distribution beyond $1/2$ — the exact input whose integer analogue
   (Elliott–Halberstam beyond $1/2$) would settle binary Goldbach/twins
   via standard sieve machinery — is obtained this way, plus a
   characteristic-$p$ trick with no characteristic-$0$ shadow: the
   derivative of $r+s^p$ equals that of $r$, so $\mu(r+s^p)$ can be
   related to a quadratic character in $s$ on suitable subspaces [4].
   Frobenius is doing real work, not bookkeeping.

## 4. Why none of it transfers to $\mathbf Z$ `[BARRIER]`

- **No Frobenius.** Weil's proof is intersection theory on $X\times X$
  plus the Lefschetz fixed-point formula for the Frobenius morphism
  $x\mapsto x^q$ [6]. $\operatorname{Spec}\mathbf Z$ is not a variety
  over a finite field; there is no endomorphism raising "coordinates" to
  a power, no $\ell$-adic cohomology of $\operatorname{Spec}\mathbf Z$
  with a Frobenius action whose eigenvalues are the zeta zeros. This is
  the single missing object behind RH, GRH, Burgess-type bounds, and
  level-of-distribution $>1/2$ alike.
- **The archimedean place is not a point.** On a curve over
  $\mathbf F_q$, infinity is one more closed point with a finite residue
  field; the product formula is a finite sum of integers. Over
  $\mathbf Q$, $\infty$ contributes $\mathbf R$, continuous spectrum,
  and the gamma factors in functional equations. Arakelov geometry
  adjoins it formally with Hermitian metrics and Green currents so that
  intersection theory *formally* resembles a complete curve [6], and it
  has real theorems (Faltings, arithmetic Riemann–Roch) — but it does
  not manufacture a Frobenius, a Lefschetz formula, or weight bounds.
  It compactifies; it does not discretise.
- **No second parameter.** Large-$q$ results are Lang–Weil / Chebotarev
  over a growing base field: the "random polynomial of degree $n$"
  becomes a point of a variety and irreducibility a Frobenius conjugacy
  condition. $\mathbf Z$ has one parameter. There is no family
  "$\mathbf Z$ over a bigger base" to average over.
- **Characteristic $p$ identities.** $s\mapsto s^p$ being additive,
  derivatives killing $p$-th powers, Artin–Schreier covers — the
  Sawin–Shusterman Möbius trick is of this type. Characteristic $0$ has
  no analogue; this is a barrier of kind, not of degree.

**Motives / $\mathbf F_1$ / Deninger `[SPECULATIVE]`.** Programmes that
aim to *build* the missing geometry — $\mathbf F_1$-geometry
($\operatorname{Spec}\mathbf Z$ as a curve over the field with one
element, intersection theory on
$\overline{\operatorname{Spec}\mathbf Z}^2$ mimicking Weil [6]),
Deninger's motivic site, Connes–Consani — are motivated by this route's
success, and after decades none has produced one estimate usable in
analytic number theory: no zero-free region, no character-sum bound, no
level of distribution. Not refuted, but not yet mathematics that can be
*spent*; and even RH via such a programme would give only the
exceptional-set bound, not binary Goldbach. Deepest route intellectually,
least actionable practically.

## 5. What the analogue does teach

- The Hardy–Littlewood singular series is *correct* in every regime
  where it can be tested as a theorem, including the local-factor
  structure. There is no hidden global obstruction to binary Goldbach
  beyond analysis.
- The sufficient inputs are identified sharply: level of distribution
  $>1/2$ for primes in progressions, or Chowla-type two-point Möbius
  cancellation, each of which is a theorem over $\mathbf F_q[t]$ for
  large $q$ and open over $\mathbf Z$. Function fields calibrate *how
  strong* an input must be, and show sieve parity barriers are artefacts
  of method, not of the problem — geometry breaks parity there.
- Exceptional sets are unconditional there (Pollack), ERH-conditional
  over $\mathbf Z$; the gap is exactly GRH.

## 6. Computational test `[COMPUTED HERE]`

Brute-force enumeration (Python, trial division by all monic irreducibles
of degree $\le n/2$; script logic reproducible from the description) of
monic targets $F$ of degree $n$, counting representations
$F=P+Q$, $P$ monic irreducible of degree $n$, $Q$ monic irreducible of
degree $<n$ (Bender's Conjecture 1.2 normalisation):

| $q$ | $n$ | targets | exceptions | min reps | avg reps |
|---|---|---|---|---|---|
| 2 (even only) | 3–7 | 2,4,8,16,32 | 0,0,0,0,0 | — | — |
| 3 | 2 | 9 | 0 | 1 | 1.00 |
| 3 | 3 | 27 | 2 | 0 | 1.78 |
| 3 | 4 | 81 | 3 | 0 | 3.11 |
| 3 | 5 | 243 | 3 | 0 | 6.32 |
| 3 | 6 | 729 | 1 | 0 | 12.73 |
| 5 | 2–5 | 25…3125 | 0 | 2,2,6,15 | 2.0,4.8,13.2,40.9 |

Reading: (i) over $\mathbf F_2$, restricting to even $F$ (divisible by
$t(t+1)$) the conjecture holds in range, the sole degree-2 even target
$t^2+t$ being exactly the excluded form; without the parity restriction
exceptions are plentiful, confirming parity is a real local obstruction
only at $q=2$. (ii) Over $\mathbf F_3$ the strict monic normalisation has
genuine small exceptions (e.g. $F=t^6+t^4+t^3+t^2+2t+2$ at $n=6$,
verified by exhaustive pair check) even as the average representation
count grows — a Poisson-tail phenomenon, and a warning that Conjecture
1.2 as stated needs either a size threshold or the looser Pollack
normalisation at small $q$. (iii) Over $\mathbf F_5$ no exceptions and
min reps already $15$ at $n=5$. Twin counts $f,f+1$ both irreducible:
$q=5$: $5,10,25,98$ for $n=2,3,4,5$ against $q^n/n^2=6.2,13.9,39.1,125$
(singular-series factor $<1$ visible); $q=2$: identically $0$, as parity
forces one of $f,f+1$ to be even of degree $>1$; $q=3$: $0,1,0,6,6$,
noisy at these sizes. All consistent with `[HEURISTIC]`, none of it
evidence about fixed-$q$ asymptotics beyond sanity.

## 7. Lean fragment idea

A finite, kernel-checkable fragment that captures the route's flavour
without pretending to the theorems: formalise the $q=2$ and $q=5$ rows
above as `Decidable` finite checks over `Polynomial (ZMod q)` —
irreducibility via `Polynomial.Irreducible` is not decidable by
`decide` directly, so state it over explicit coefficient lists
(`Fin n → ZMod q`) with a hand-rolled trial-division predicate and prove
the predicate equivalent to irreducibility for degrees $\le7$ by
`Polynomial.degree` bounds. Deliverables: (1) `theorem goldbach_F2_even_le7`
— every even monic of degree $3\le n\le7$ over $\mathbf F_2$ is a sum of
two monic irreducibles of degrees $n$ and $<n$, by `decide`;
(2) `theorem goldbach_F3_counterexample` — the explicit $n=6$ exception
above has no such representation, by `decide`; (3) the prime polynomial
count $\pi_5(n)$ for $n\le6$ matching $\frac1n\sum\mu(d)5^{n/d}$.
This is a *finite-check* artefact in the NOESIS/PARISIMAN style: honest
about being computation, useful as a regression test for normalisations,
and it makes the small-$q$ openness concrete rather than rhetorical.
It proves nothing asymptotic and should be labelled as such.

## 8. Barrier summary for planning

Route 4 cannot be pushed toward $\mathbf Z$ by effort; the missing
objects (Frobenius, base-field parameter, characteristic-$p$ identities)
are structural. Its correct use in this project: (a) source of *sufficient
condition* calibration — if another route claims to prove binary
Goldbach, check it against the inputs this route shows are needed;
(b) source of counterexamples to sloppy normalisations (parity, leading
coefficients, small cases); (c) the Lean finite fragment above as a
checkable toy. Any proposal that invokes Arakelov/motives/$\mathbf F_1$
as a *method* for Goldbach should be required to name the first
inequality it would output; until then it is `[SPECULATIVE]`.

## Sources

[1] Bender, *Representing an element in $\mathbf F_q[t]$ as the sum of two
irreducibles*, https://arxiv.org/pdf/0809.4381
[2] Bender–Pollack, *On quantitative analogues of the Goldbach and twin
prime conjectures over $\mathbf F_q[t]$*, https://arxiv.org/pdf/0912.1702
[3] Pollack, *The exceptional set in the polynomial Goldbach problem*,
http://www.pollack-math.net/gcremarks-ijnt.pdf
[4] Sawin–Shusterman, *On the Chowla and twin primes conjectures over
$\mathbf F_q[T]$*, Annals 196 (2022), https://annals.math.princeton.edu/2022/196-2/p01
[5] Bary-Soroker, *Hardy–Littlewood tuple conjecture over large finite
fields*, https://arxiv.org/pdf/1206.3930
[6] Lorscheid, *Blueprints — towards absolute arithmetic?*,
https://arxiv.org/pdf/1204.3129 (Weil proof structure, $\mathbf F_1$
motivation, Deninger programme)
