# DYAS Directive 12 — Workstream B: function-field laboratory

Internal research fragment, 14 Dec 2026. Question: does geometry over
$\mathbf F_q[t]$ distinguish the prime joint object from its parity twist
beyond local densities? **MIN is unproved. Goldbach over $\mathbf Z$ is not
proved or claimed here. Binary Goldbach over fixed small $\mathbf F_q[t]$
is also open.** Labels: PROVED / DERIVABLE (standard machinery, not
executed here) / CONDITIONAL / HEURISTIC / COMPUTED HERE / OPEN / FALSE /
BARRIER. Compute: `directive12_ff_compute.py`, data
`directive12_ff-data.json`, table `directive12_ff-table.tsv` (same folder).
Prior internal note: `routes/04-function-field.md`.

## 0. Falsification criteria (stated first)

Notation is defined in §1; criteria are stated before results so the
laboratory can fail.

- **F1 (identity/support).** If $R\ne G+S$ for any target, or $G,S$ are
  nonzero on non-even targets at $q=2$, the definition or code is wrong.
  Kill the run, not the idea.
- **F2 (sign).** If at the largest feasible $(q,n)$ the median
  $\mathscr L_q/W_q$ is $\ge0$, or the fraction of targets with
  $\mathscr L_q\ge0$ is not shrinking toward $0$ as $W_q$ grows, the
  laboratory does not reproduce the DYAS sign. Kill the analogy.
- **F3 (centres).** If mean $G/W_q$ does not approach $1$, or the exact
  semiprime centre $s_{q,n}$ (§2) does not approach $\ln2$, or
  $S/G$ does not fall below $1$, the normalisation is wrong.
- **F4 (dispersion).** If the RMS residual of $\mathscr L_q/W_q$ after the
  singular series, multiplied by $\sqrt{\text{mean }W_q}$, grows
  systematically with $n$ or $q$, local densities are missing a global
  term of larger than Poisson scale in this range. The claim "geometry
  separates twist from prime at constant-factor scale, residuals at
  square-root scale" is falsified in range.
- **F5 (twist separation).** If the twist ratios $J_\pm/\widehat R$ (§2)
  are not separated around $1$ by a constant factor (asymptotically
  $2\ln2/(1+\ln2)=0.819$ and $2/(1+\ln2)=1.181$), the twist is empirically
  indistinguishable and the laboratory shows nothing.
- **F6 ($q$-scaling).** At fixed $n$, if residuals do not decrease as $q$
  grows (roughly $W_q^{-1/2}\asymp nq^{-(n-1)/2}$), the large-$q$
  geometric prediction fails in range.
- **Kill criterion for transfer.** Any proposed transfer to $\mathbf Z$
  that cannot name a replacement for Frobenius / the second parameter
  $q$ / characteristic-$p$ identities is killed on arrival (§5),
  regardless of how clean the function-field separation is.

**Outcome against F1–F6 [COMPUTED HERE]: all pass in range** (§3). That is
evidence the laboratory is correctly normalised and that the separation
is real where geometry applies; it is not a proof at fixed small $q$,
$n\to\infty$, where the binary statement remains OPEN (§4).

## 1. Definition of the DYAS correlation over $\mathbf F_q[t]$

The additive/multiplicative tension is the first design constraint: for
$A$ monic of degree $n$ and $P$ irreducible, $A-P$ can have degree much
smaller than $n$ by cancellation, so "complement in $[N/2,N]$" has no
literal analogue. The adjacent-degree (Bender–Pollack) normalisation
fixes this by spending one degree on the leading coefficient [1]:

- $A\in\mathbf F_q[t]$ monic, $\deg A=n\ge4$. **Even analogue:** $A$ is
  divisible by every irreducible of norm $2$; vacuous for $q>2$, and for
  $q=2$ means $t(t+1)\mid A$ [3]. Leading-coefficient condition: $A$
  monic, summand degrees $n-1$ and $n$ (below).
- $P$ ranges over **monic irreducibles of degree $n-1$**
  ($|P|=q^{n-1}=|A|/q$; at $q=2$ exactly the $p\le N/2$ slice).
  The complement $M=A-P$ is then automatically **monic of degree $n$**.
- **Rough complement:** $\rho(M)=1$ iff no monic irreducible factor of
  $M$ has degree $\le n/3$ (i.e. $|{\mathfrak p}|\le|A|^{1/3}$, the
  $z=N^{1/3}$ analogue). Since $\deg M=n$, roughness forces
  $\Omega(M)\le2$ [PROVED, degree count], and $M\ne1$.
- $$G_q(A)=\#\{P:M\text{ irreducible}\},\qquad
    S_q(A)=\#\{P:M=RS,\ R,S\text{ monic irreducible, unordered}\},$$
  $$R_q(A)=\#\{P:\rho(M)=1\}=G_q(A)+S_q(A)\quad\text{[PROVED identity]},$$
  $$\mathscr L_q(A)=S_q(A)-G_q(A)=\sum_P\rho(M)\lambda(M),\qquad
    \lambda(M)=(-1)^{\Omega(M)}.$$
  $S_q$ counts semiprime *complements*, not factor pairs; ordered pairs
  would double the semiprime term and flip the sign — the same trap as
  over $\mathbf Z$, avoided the same way.
- **Normalisation** (singular series included, unlike integer $W$):
  $$W_q(A)=\mathfrak S_q(A)\,\frac{q^{\,n-1}}{n(n-1)},\qquad
    \mathfrak S_q(A)=\prod_{{\mathfrak p}\mid A}\Bigl(1-\tfrac1{|{\mathfrak p}|}\Bigr)^{-1}
    \prod_{{\mathfrak p}\nmid A}\Bigl(1-\tfrac1{(|{\mathfrak p}|-1)^2}\Bigr),$$
  the Bender–Pollack main term [1]. $\mathfrak S_q(A)=0$ iff $A$ is
  non-even at $q=2$; $G_q=S_q=0$ there too [PROVED: $P,M$ prime/rough of
  degree $\ge2$ evaluate to $1$ at $0$ and $1$, so $A(0)=A(1)=0$ in
  characteristic $2$]. Statistics at $q=2$ are over even targets only
  ($2^{n-2}$ of them; mean $\mathfrak S_2\to4$ there, $\to1$ for $q>2$).

Variant not used: $P$ of any degree $<n$ (Effinger–Hayes conjecture
form). It changes the main term by a geometric factor $\approx q/(q-1)$
at fixed $q$ and mixes in small-$P$ local anomalies; Bender–Pollack note
the two forms agree only in the large-$q$ range [1]. The adjacent-degree
slice is the clean laboratory.

## 2. Local densities, centres, and the parity twist

**Heuristic centres [HEURISTIC; $G$ PROVED in large-$q$ range, §4].**
$G_q/W_q\to1$ and $S_q/W_q\to\ln2$, hence
$\mathscr L_q/W_q\to\ln2-1=-0.30685$ and $R_q/W_q\to1+\ln2$: exactly the
integer constants with $C_2$ absorbed into $\mathfrak S_q$. The $\ln2$
is the same integral: monic semiprimes of degree $n$ with both factor
degrees $>n/3$ have density
$\frac1n s_{q,n}$ where the **exact finite-$n$ centre**
$$s_{q,n}=n\,q^{-n}\!\!\sum_{\substack{n/3<d\le n/2}}
\pi_q(d)\pi_q(n-d)\ \text{(diagonal }d=n/2\text{ halved, } \tfrac{p(p+1)}2\text{)}$$
satisfies $s_{q,n}\to\ln2$ [PROVED: $\pi_q(d)=q^d/d(1+O(q^{-d/2}))$
exactly, Riemann sum for $\int_{1/3}^{1/2}du/(u(1-u))=\ln2$, error
$O(1/n)$]. The $O(1/n)$ error **oscillates** with $n$ (integer factor
degrees; endpoint terms are $O(1/n)$ each): e.g. $s_{3,9}=0.395$,
$s_{3,11}=0.694$, $s_{5,8}=0.743$ [COMPUTED HERE, exact formula];
$s_{q,320}-\ln2=+0.00234$ for $q=2,3,5$. Any finite-$n$ test that
centres $S_q/W_q$ at $\ln2$ instead of $s_{q,n}$ manufactures a fake
bias of size up to $0.3$ at these degrees. Likewise mean $G_q/W_q$
approaches $1$ from below through the exact prime-polynomial factors
$(n-1)\pi_q(n-1)/q^{n-1}$ and $n\pi_q(n)/q^n$ (e.g. $0.926$ at
$q=2,n=8$, where $8\pi_2(8)/2^8=0.9375$), not through geometry failing.
The script therefore reports residuals around both asymptotic and exact
finite-$n$ centres.

**Parity twist [PROVED identities; Type-I claim DERIVABLE].** Twist
weights on the complement: $w_\pm(M)=\rho(M)(1\pm\lambda(M))$, supported
on semiprime ($+$) resp. prime ($-$) rough complements. Joint sums
$$J_+(A)=\sum_P w_+(A-P)=R_q+\mathscr L_q=2S_q,\qquad
  J_-(A)=R_q-\mathscr L_q=2G_q.$$
A predictor using only local densities — prime density in residue
classes, rough density in residue classes, independence across
${\mathfrak p}$ assembled into $\mathfrak S_q$ — predicts the same main
term $\widehat R=(1+s_{q,n})W_q$ for $\rho$, $w_+$ and $w_-$, because
$\lambda$ has no main term in residue classes: for fixed modulus $D$,
$\sum_{M\text{ monic},\deg n,\,M\equiv a\,(D)}\lambda(M)
=O_D(n^{\deg D}q^{n/2})$ [DERIVABLE: character orthogonality; the
generating series is $L(u^2,\chi^2)/L(u,\chi)$, whose poles lie on
$|u|\ge q^{-1/2}$ by Weil; the untwisted case is exact,
$\sum_{\deg M=n}\lambda(M)=0$ for even $n\ge2$, $-q^{(n+1)/2}$ for odd
$n$, from $(1-qu)/(1-qu^2)$]. So Type-I/local data **cannot**
distinguish the twist, exactly as over $\mathbf Z$ — but the actual
joint sums deviate from $\widehat R$ by constant factors:
$J_+/\widehat R\to2\ln2/(1+\ln2)=0.819$,
$J_-/\widehat R\to2/(1+\ln2)=1.181$ [HEURISTIC centres; the deviation
itself is $\mathscr L_q$, so this is a restatement, not a proof].
Geometry distinguishes prime from twist **iff** it controls the joint
correlation $\sum_P\rho(A-P)\lambda(A-P)$ itself — via level of
distribution $>1/2$, Chowla-type $\mu$-correlations, or Lang–Weil /
Chebotarev in the large-$q$ regime (§4). Local densities alone provably
do not: they are what the twist preserves.

## 3. Exact enumeration [COMPUTED HERE]

All monic targets, $q=2$ ($n=8$–$18$, even targets), $3$ ($5$–$11$),
$4$ ($5$–$9$, $\mathbf F_4=\mathbf F_2[\omega]/(\omega^2+\omega+1)$),
$5$ ($4$–$8$). Method: exact sieve construction of irreducibles and
rough semiprimes; additive-group convolution by FFT
($(\mathbf Z/q)^{n+1}$, Walsh for $q=4$); singular series by exact
divisor marking with tail product to degree $80$. Checks asserted in
script: $\pi_q(d)$ against the exact formula, semiprime counts against
the formula, total pair counts, $G_q=S_q=0$ off even targets at $q=2$,
FFT rounding error $<10^{-6}$, and direct pair enumeration agreement at
the smallest $n$ for each $q$. Runtime $\approx16$s. Full rows in
`directive12_ff-table.tsv`; largest case per $q$:

| $q$ | $n$ | targets | mean $W_q$ | mean $G/W$ | mean $S/W$ | $s_{q,n}$ | mean $\mathscr L/W$ | RMS resid. | max $\mathscr L/W$ | frac $\mathscr L<0$ | $G=0$ |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 2 | 18 | 65,536 | 1713.4 | 0.9978 | 0.5434 | 0.5434 | $-0.4544$ | 0.0222 | $-0.340$ | 1.0000 | 0 |
| 3 | 11 | 177,147 | 536.8 | 0.9958 | 0.6916 | 0.6945 | $-0.3042$ | 0.0499 | $-0.036$ | 1.0000 | 0 |
| 4 | 9 | 262,144 | 910.2 | 0.9959 | 0.4186 | 0.4202 | $-0.5773$ | 0.0301 | $-0.424$ | 1.0000 | 0 |
| 5 | 8 | 390,625 | 1395.1 | 0.9983 | 0.7431 | 0.7431 | $-0.2552$ | 0.0285 | $-0.127$ | 1.0000 | 0 |

RMS resid. = RMS of $\mathscr L_q/W_q$ around the exact finite-$n$
centre. Findings:

- **Sign (F2 pass).** $\mathscr L_q(A)<0$ for *every* target once
  $W_q$ is moderately large: all even targets at $q=2$, $n\ge9$; all
  targets at $q=3$, $n\ge9$; $q=5$, $n\ge6$; $q=4$ has a handful of
  $\mathscr L_q\ge0$ at $n=8$ (max $\mathscr L/W=+0.015$) and none at
  $n=9$. The worst target still has margin: max $\mathscr L_q/W_q$
  ranges $-0.036$ ($q=3,n=11$, where $s_{q,n}$ is closest to $\ln2$) to
  $-0.42$. Binary exceptions $G_q=0$ occur only at $q=3$, $n=5$ (12
  targets) and $n=6$ (1 target) in the whole run — the known small-$q$
  Poisson-tail exceptions, not a sign failure.
- **Centres (F3 pass).** Mean $G/W_q\to1$ from below via the exact
  $\pi_q$ factors; mean $S/W_q$ tracks $s_{q,n}$ to within $0.005$ at
  the largest sizes, including its oscillation ($0.42$–$0.74$ across
  rows). Centring at $\ln2$ would falsely report $S$ biases of
  $\pm0.25$; centring at $s_{q,n}$ removes them. This oscillation is
  the function-field analogue of the integer $O(1/\log N)$ drift, but
  larger and sign-changing — a real disanalogy to keep in view.
- **Dispersion (F4, F6 pass).** RMS residual $\times\sqrt{\text{mean }
  W_q}$ lies in $[0.50,1.21]$ over all 28 rows with no systematic
  growth (log-slope vs $n$: $+0.01$ to $+0.06$ per degree). I.e.
  residuals after local densities are at **Poisson/square-root scale**
  $\asymp W_q^{-1/2}$, not constant scale. Log-RMS slope vs $n$ is
  $-0.22,-0.39,-0.53,-0.56$ for $q=2,3,4,5$ against
  $-\tfrac12\log q=-0.35,-0.55,-0.69,-0.80$; the gap is the
  $+\log n$ in $\log W_q^{-1/2}=-\tfrac12(n-1)\log q+\log n+O(1)$.
  At fixed $n=7$, slope vs $\log q$ is $-3.12$ against predicted
  $-(n-1)/2=-3$; at $n=8$, $-2.33$ against $-3.5$, distorted by the
  $q=2$ row (mean $W=9.1$, pre-asymptotic). Residuals of $G$ and $S$
  are negatively correlated ($-0.34$ to $-0.78$): disjoint categories
  sharing the $P$-pool, so $\mathscr L$ fluctuates slightly less than
  independent-Poisson would give.
- **Twist separation (F5 pass).** Mean $J_+/\widehat R$ and
  $J_-/\widehat R$ at the largest rows: $(0.704,1.293)$ at $q=2$,
  $(0.816,1.175)$ at $q=3$, $(0.589,1.402)$ at $q=4$, $(0.853,1.145)$
  at $q=5$ — separated around $1$ by the finite-$n$ factors
  $2s_{q,n}/(1+s_{q,n})$ and $2/(1+s_{q,n})$, tending to
  $(0.819,1.181)$. A local-density-only predictor is wrong by
  $\approx18\%$ of $\widehat R$ on the twist, in opposite directions,
  while being right (to square-root residuals) on the actual split.
  That constant-factor gap is precisely what geometry has to supply,
  and in the regimes of §4 it does.

## 4. Literature: what geometry proves, and what input suffices

- **Ternary, all $q$ [PROVED].** Effinger–Hayes (1991): every non-even
  monic of degree $\ge2$ is a sum of three monic irreducibles (degrees
  $n$, $<n$, $<n$), except $t^2+a$ forms in characteristic $2$. The
  polynomial circle method closes because Weil's Riemann hypothesis
  gives square-root cancellation in prime exponential sums over Hayes
  progressions (residue class + leading-coefficient data), and three
  sums leave a spare factor after Parseval. This is the Vinogradov
  analogue, unconditional for every $q$ including $2,3,5$.
- **Binary, $q$ large vs $n$ [PROVED].** Bender–Pollack [1]: odd $q$,
  $R(F;q)=q^{n-1}/(n(n-1))+O(n!(n-1)!\,q^{n-3/2})+\cdots$, i.e. relative
  error $O_{n}(q^{-1/2})$ with a huge $n$-constant; the singular series
  is $1+O(1/q)$ in this regime. Bary-Soroker [2]: $r$-tuples at fixed
  $n,r$, $q\to\infty$ odd, count $q^n/n^r+O_{n,r}(q^{n-1/2})$ via
  Lang–Weil — irreducibility as a Frobenius conjugacy condition in a
  Galois closure, main term from the identity component, error from
  Deligne weights. Local densities wash out as $q\to\infty$; geometry
  is doing all the work. (Our $S_q$ asymptotic in this regime is
  DERIVABLE by the same Chebotarev mechanism applied to factor-degree
  strata $d,n-d>n/3$; not cited, not executed.)
- **Binary, average/exceptional, all $q$ [PROVED].** Pollack [3]:
  Hardy–Littlewood asymptotic on average over targets and exceptional
  set of square-root scale, unconditional because Weil replaces ERH.
  Mean-square control is exactly the regime our RMS residuals live in.
- **Binary/twin, fixed large $q$, $n\to\infty$ [PROVED].**
  Sawin–Shusterman [4]: odd characteristic, $q>685090\,p^2$, twin
  asymptotic $\mathfrak S_q(h)q^n/n^2$ with power saving, via geometric
  Burgess improvement, $\mu$ mimicked by Dirichlet characters on special
  subspaces (the characteristic-$p$ derivative trick:
  $(r+s^p)'=r'$), level of distribution $>1/2$ for irreducibles, and
  Chowla $k$-point $\mu$-correlations. This is the parity barrier
  broken by geometry, at fixed $q$ — but $q$ must be enormous
  ($3^{15}$ at $p=3$) and characteristic $2$ is not covered. (Search
  surfaced Dec 2026 characteristic-2 claims from an AI-preprint server;
  unaudited, not relied on here.)
- **Binary, fixed small $q$ [OPEN].** $q=2,3,4,5$, $n\to\infty$,
  pointwise: open, exactly as over $\mathbf Z$. Our enumeration shows
  the sign holding for every target in range; no theorem currently
  proves it there. Anyone claiming "Goldbach is proved over
  $\mathbf F_q[t]$" without a size condition on $q$ is overstating.

**Sufficient geometric input for $\mathscr L_q\le-cW_q$ pointwise**
(any one; constants from §2, margin $1-\ln2=0.307$):
(i) uniform asymptotics $G_q=(1+o(1))W_q$, $S_q=(\ln2+o(1))W_q$ —
relative error $<0.153$ already suffices;
(ii) level of distribution $\theta>1/2$ for irreducibles in Hayes
progressions plus standard sieve/switching for $S_q$ [DERIVABLE
architecture; Sawin–Shusterman supply $\theta>1/2$ only for large odd
$q$];
(iii) Chowla-type cancellation in $\sum_P\rho(A-P)\lambda(A-P)$ with
error $o(W_q)$ obtained *without* assuming the conclusion — i.e. via
Vaughan decomposition into $\mu$-correlations of Sawin–Shusterman type;
stated baldly it is EQUIVALENT to the $\mathscr L_q$ asymptotic and
proves nothing;
(iv) large-$q$ Lang–Weil/Chebotarev at fixed $n$ [PROVED for $G_q$,
DERIVABLE for $S_q$].
Binary vs ternary is the same Parseval wall as over $\mathbf Z$: two
prime sums leave no spare factor, three do. Geometry breaks the binary
wall only through the extra parameter $q$, Frobenius weights, or
characteristic-$p$ identities — never through local densities, which
the twist preserves by construction.

## 5. Transfer assessment and obstruction [BARRIER]

The laboratory's verdict on the Directive 12 question: **yes, geometry
distinguishes prime from twist beyond local densities — in every regime
where Frobenius weights are available as theorems — and the separation
is constant-factor ($\pm18\%$ of $\widehat R$), with residuals at
square-root scale after the singular series.** Local densities
(singular series) are necessary bookkeeping and are exactly what the
twist preserves; they are not the distinguishing input.

Transfer to $\mathbf Z$ is blocked structurally, not by effort:
no Frobenius endomorphism on $\operatorname{Spec}\mathbf Z$ (hence no
Weil/Deligne weights, no proved GRH-strength cancellation), no second
parameter $q\to\infty$ at fixed degree, archimedean place not a closed
point of a curve, no characteristic-$p$ derivative identity. Even
inside function fields, the known geometry does **not** settle the
fixed-small-$q$ pointwise binary problem — the exact analogue of the
integer problem — so the laboratory calibrates *which input strength
suffices* (level $>1/2$ / Chowla / Chebotarev) rather than exhibiting a
mechanism available over $\mathbf Z$. That calibration is already
known to DYAS (Directives 09–11 twist control); this workstream adds
the exact DYAS-shaped object, its oscillating centre $s_{q,n}$, and
measured square-root residuals, but no new integer-side lever.
Disanalogies to keep: leading-coefficient slice ($|P|=|A|/q$, not
$N/2$ except at $q=2$); $s_{q,n}$ oscillation $O(1/n)$ sign-changing
vs integer $O(1/\log N)$ drift; mean $\mathfrak S_2\to4$ on even
targets.

## 6. Next / kill

- **Next (only if commissioned):** (a) write the large-$q$ $S_q$
  asymptotic via Chebotarev strata to complete the twist-separation
  theorem in that regime [DERIVABLE, medium effort, no integer payoff];
  (b) Pollack-style mean-square bound for $\mathscr L_q$ at fixed small
  $q$ (almost-all sign with exceptional proportion
  $O(n^{O(1)}q^{-n/2})$-scale) [DERIVABLE architecture] — would upgrade
  §3's RMS observation to a theorem about almost all targets, still
  not pointwise.
- **Kill:** further enumeration at larger $(q,n)$ for its own sake
  (F1–F6 already pass; sign margin is not in doubt in range); any
  transfer proposal without a Frobenius replacement (§0 kill
  criterion); centring $S_q$ at $\ln2$ at finite $n$ in future DYAS
  function-field work — use $s_{q,n}$.
- **Status:** MIN, BIL-MAIN, separation and Goldbach over $\mathbf Z$
  remain unproved; binary Goldbach over fixed small $\mathbf F_q[t]$
  remains open. No manufactured constant.

## Sources

[1] Bender–Pollack, *On quantitative analogues of the Goldbach and twin
prime conjectures over $\mathbf F_q[t]$*, https://arxiv.org/pdf/0912.1702
(adjacent-degree normalisation, main term, large-$q$ error).
[2] Bary-Soroker, *Hardy–Littlewood tuple conjecture over large finite
fields*, https://arxiv.org/pdf/1206.3930 ($q^n/n^r+O_{n,r}(q^{n-1/2})$,
Lang–Weil).
[3] Pollack, *The exceptional set in the polynomial Goldbach problem*,
http://www.pollack-math.net/gcremarks-ijnt.pdf (even polynomial,
average asymptotic, Weil replacing ERH).
[4] Sawin–Shusterman, *On the Chowla and twin primes conjectures over
$\mathbf F_q[T]$*, Annals 196 (2022) 457–506,
https://annals.math.princeton.edu/2022/196-2/p01 (level $>1/2$, Chowla,
$q>685090p^2$, odd characteristic).
Internal: `routes/04-function-field.md` (Effinger–Hayes ternary,
Hayes circle method, barrier analysis), `rough-complement.md`,
`minimum-theorem.md` (integer constants and twist ceiling).
Compute: `directive12_ff_compute.py` → `directive12_ff-data.json`,
`directive12_ff-table.tsv`.
