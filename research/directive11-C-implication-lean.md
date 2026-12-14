# DYAS Directive 11, Parts F/G — Fourier-to-MIN implication audit and Lean

Commissioned 14 Dec 2026. Companion: `directive11.md` (synthesis,
§§F–H), `directive11-A-kernel-arcs.md` (kernel, arcs, conjecture
F11), `directive11-C-compute.py` (numeric sizes below), Lean
`lean/DyasResearch/Directive11.lean`. Inputs read first:
`directive09.md`, `bilinear-closure.md`, `minimum-theorem.md`,
`routes/02-circle-minor-arcs.md`, Lean `Directive09.lean`,
`Statements.lean`.

**Frozen status preserved.** MIN unproved. BIL-MAIN unproved.
BIL-TAIL unproved. Parity-twist countermodel valid. Goldbach
unproved. Labels: PROVED / DERIVABLE (standard method, adaptation
not executed here) / CONDITIONAL / HEURISTIC / NUMERICAL / OPEN /
FALSE / CIRCULAR / EQUIVALENT-TO-MIN.

## Verdict (F/G)

The Fourier connection is **exact, and the conditional implication
is proved, not merely suggestive** — but the hypothesis that would
feed it at the required strength is the original parity content
relocated, not supplied:

1. $S_{\rm main}$ is a convolution, so the circle identity
   $S_{\rm main}=\int_{\mathbb T}\widehat c(\alpha)P(\alpha)
   e(-N\alpha)\,d\alpha$ is exact [PROVED, §1], as is its finite
   grid form with aliasing [PROVED, kernel-checked, §7].
2. **Major-arc contribution**: heuristically
   $-C_2(1-\ln2)W=-0.2025725\,W$, singular factor inside $W$
   [HEURISTIC, prior DYAS]. Evaluating it at fixed $N$ with
   $o(W)$ error uniform in even $N$ is a substantial Type-I
   principal-term lemma [DERIVABLE in principle, not executed;
   §3]. It is not circular — $c_{\rm main}$ is defined without
   the prime complement — but defining its constant from the
   target value would be.
3. **Minor arcs**: a one-sided bound
   $\int_{\mathfrak m}\widehat c\,P\,e(-N\alpha)\le\tau W$,
   $\tau<0.2025725$, plus major evaluation plus tail bound
   implies MIN with explicit constant [PROVED implication, §6,
   kernel-checked]. Modulo the two-sided major evaluation this
   minor-integral bound is **equivalent to BIL-MAIN**
   [PROVED logic, §6]. It is OPEN.
4. **Size-only minor bounds cannot substitute** [PROVED
   arithmetic, §5]: $\sup_{\mathfrak m}|\widehat c|\ll
   N/\log^A N$ for any fixed $A$ (conjecture F11) times
   $\|P\|_1\asymp\sqrt{N/\log N}$ overshoots $W=N/\log^2N$ by
   $\asymp\sqrt N$ up to logs. The sup bound that would close by
   absolute values, $\sup_{\mathfrak m}|\widehat c|\ll
   \sqrt N/\log^{3/2}N$, is at/below the Parseval floor
   $\|\widehat c\|_2=\|c\|_2$ [HEURISTIC/NUMERICAL scale
   $\approx0.17\sqrt N$; provable lower bound
   $\|c\|_2\gg\sqrt N/\log^{3/2}N$, §2]. Symmetrically
   Vinogradov's $\sup_{\mathfrak m}|P|\ll_A N/\log^A N$ times
   $\|\widehat c\|_1$ overshoots by $\asymp\sqrt N$; closing
   that way needs power saving $\sup_{\mathfrak m}|P|\ll
   \sqrt N/\log^2N$, FALSE at $\alpha=1/q$, $q$ just above the
   major-arc cutoff [PROVED, §5]. Cauchy–Schwarz $L^2$–$L^2$
   overshoots by $\asymp\log^{3/2}N$ [HEURISTIC scale; NUMERICAL
   factor $19$–$25$ over the margin at $N\le10^6$]. There is no
   spare factor: this is the binary ($s=2$) wall of
   `routes/02` in DYAS coordinates, worsened by
   $\log^{1/2}N$ because $c_{\rm main}$ has support density
   $\approx2\%$, not prime density $1/\log N$.

So: estimate + major + tail $\Rightarrow$ negative $\mathscr L$
is a proved conditional; the estimate at sufficient strength is
EQUIVALENT-TO-MIN modulo major/tail; F11-strength kernel-only
cancellation is insufficient and twist-preserved. No promotion.

## 1. Exact identities

Notation as Directive 09/11A: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$B_0=2^J\le\sqrt N<2^{J+1}$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$c(m)=c_{\rm main}(m)=\mu(t)M_s(B_0/t)$ for squarefree
$m=st\in[N/2,N-2]$ ($s$ $z$-smooth part, $t$ $z$-rough part),
$0$ otherwise; support $t=1$ or $t=r$ prime, $z<r\le B_0$
[PROVED, prior DYAS]. $a(q)=\mathbf 1[q\text{ prime},\,q\le N/2]$,
$e(x)=e^{2\pi ix}$,
$$\widehat c(\alpha)=\sum_m c(m)e(m\alpha),\qquad
P(\alpha)=\sum_q a(q)e(q\alpha).$$

**Circle identity [PROVED].** $S_{\rm main}=\sum_q a(q)c(N-q)$ is
the convolution $(c*a)(N)$, and orthogonality
$\int_0^1e(\alpha(m+q-N))d\alpha=\mathbf 1[m+q=N]$ gives
$$\boxed{\;S_{\rm main}
=\int_0^1\widehat c(\alpha)P(\alpha)e(-N\alpha)\,d\alpha\;}$$
exactly. Sign conventions: both transforms carry $+$, the
extracting phase carries $-N$. The form
$\int\widehat c(\alpha)\widehat a(-\alpha)e(-N\alpha)$ sometimes
written down is **wrong** (it extracts $m-q=N$); the correct
reflected forms are $\int\widehat c(\alpha)P(\alpha)e(-N\alpha)$
and, by Parseval for the inner product
$\sum_q c(N-q)a(q)$,
$\int e(N\alpha)\widehat c(-\alpha)\overline{P(\alpha)}\,d\alpha$,
equal by $\alpha\mapsto-\alpha$ since $a$ is real [PROVED
algebra]. Identically
$\mathscr L=\int\widehat{a_N}P\,e(-N\alpha)$ for the complete
kernel $a_N=\rho_N\lambda$, and
$S_{\rm tail}=\int\widehat{c_{\rm tail}}P\,e(-N\alpha)$, with
$\mathscr L=S_{\rm main}+S_{\rm tail}+E_{\rm square}$,
$E_{\rm square}=O(\sqrt N)=o(W)$ [PROVED, prior DYAS]. The full
kernel is Goldbach correlation in disguise:
$\widehat{a_N}$ is the rough Liouville exponential sum,
$-G+S$ with $G$ the prime-complement count; the $B_0$-truncation
to $c_{\rm main}$ is what makes the major arcs Type-I in
principle (§3) and moves the Goldbach/semiprime mass into the
tail. No equivalence $\widehat{c_{\rm main}}\asymp\widehat{a_N}$
is claimed [FALSE as stated without proof, cf. 11A §A.2].

**Discrete grid [PROVED, kernel-checked §7].** On $\mathbb Z/M$
with $\omega=e^{2\pi i/M}$,
$\frac1M\sum_{k<M}\widehat c_M(k)P_M(k)\omega^{-kN}
=\sum_{m,q<M,\,m+q\equiv N\;(M)}c(m)a(q)$: congruence, not
equality — aliasing. With $m\le N$, $q\le N/2$, $N<M$ the alias
$m+q=N+M$ is impossible ($m+q\le3N/2<N+M$), so the grid integral
is exactly $S_{\rm main}$; the numeric FFT below uses
$M>2N$ for this reason.

**$\Lambda$-weighted variant.** Replacing $a(q)$ by
$\Lambda(q)/\log N$ gives $P_\Lambda(\alpha)/\log N$ with the
same major-arc main term ($\mu(q)/\varphi(q)\cdot N/(2\log N)$
scale) and Vinogradov minor bound $\ll N/\log^{A+1}N$
[PROVED lit. shape]. The difference from $S_{\rm main}$ is
heuristically $o(W)$ (prime powers contribute
$O(\sqrt N\tau(N))$; the weight defect $1-\log q/\log N$
averages to $o(1)$ against the profile) [HEURISTIC/DERIVABLE],
but every size obstruction in §5 is unchanged. Unweighted is
primary below; normalisation is audited in §3.2.

## 2. Sizes

$F=\widehat c$. "Numeric" = `directive11-C-compute.py`, exact
integer $c$ by factorisation, FFT grid $M>2N$.

| quantity | proved bound | heuristic scale | numeric |
|---|---|---|---|
| $\sum_m\|c(m)\|$ | $\ll N\log N$ ($\|c\|\le\tau(m)$) [PROVED]; $\gg N/\log^3N$ [PROVED, below] | $\approx0.02$–$0.03\,N$, slowly growing | $3767$, $21819$, $267810$ at $N=2\cdot10^5,10^6,10^7$ |
| $\sum_m c(m)^2=\|F\|_2^2$ | $\gg N/\log^3N$; $\ll N\log^3N$ ($\sum\tau^2$) [PROVED] | $\kappa N$, $\kappa\approx0.03$ | $4833$, $29071$, $384478$ ($\kappa=.024,.029,.038$) |
| $F(0)=\sum_m c(m)$ | $\ll N\log N$ trivial | $\asymp -N/\log N$, constant not derived here | $-2107$, $-10999$, $-98806$; $F(0)/(N/\log N)=-.129,-.152,-.159$ |
| $\|F\|_1$ | $\le\|c\|_2\ll\sqrt N\log^{3/2}N$ [PROVED] | $\asymp\sqrt{\kappa N}$ | $60.3$, $147.5$ (RMS $69.5$, $170.5$) |
| $\|P\|_2^2$ | $=\pi(N/2)\sim N/(2\log N)$ [PROVED] | — | $\pi=9592$, $41538$ |
| $\|P\|_1$ | $\le\pi(N/2)^{1/2}$ [PROVED] | $\asymp\sqrt{N/\log N}$ | $64.2$, $133.2$ (RMS $97.9$, $203.8$) |
| $\sup_{\mathfrak m}\|P\|$ | $\ll_A N/\log^A N$, $Q=(\log N)^{B(A)}$ [PROVED lit., Vinogradov–Vaughan]; $\gg N/(Q\log N)$ at $\alpha=1/q$ [PROVED, §5] | — | $Q=50$: $506$, $2133$ |
| $\sup_{\mathfrak m}\|F\|$ | $\le\sum\|c\|\ll N\log N$ [PROVED]; F11 $\ll_A N/\log^A N$ [OPEN] | $\gtrsim$ RMS$_{\mathfrak m}\approx\sqrt{\kappa N}$ | $Q=50$: $326$, $1005$ |

Lower bound $\sum|c|\gg N/\log^3N$ [PROVED modulo standard PNT
interval counts]: $r$ prime in $(B_0/2,B_0]$ ($\gg\sqrt N/\log N$
choices), $s=pq$ with $p$ prime in $(2N^{1/6},4N^{1/6}]$,
$q$ prime in $[N/(2rp),N/(rp)]\subset[N^{1/3}/8,N^{1/3}]$
($\gg N^{1/3}/\log N$ choices per $p$), gives $m=rs\in[N/2,N]$,
$s$ odd $z$-smooth squarefree, $B_0/r<2$ so $M_s(B_0/r)=1$,
$c(m)=-1$; $m$ determines $(r,p,q)$ uniquely. Hence
$\|c\|_2^2\ge\#\{c=-1\}\gg N/\log^3N$ and
$\|c\|_2\gg\sqrt N/\log^{3/2}N$. Note this provable floor has
the same $\log$ power as the sufficient sup bound in §5 —
constants decide at provable strength; the heuristic
$\kappa\approx0.03$ (support density $\approx2\%$, $|c|=1$
dominant) puts the true floor at $\approx0.17\sqrt N$, a
$\log^{3/2}N$ factor above sufficient. Do not quote the
provable floor as refuting the sufficient bound by itself.

Parseval: $\int_{\mathbb T}|F|^2=\sum c(m)^2$,
$\int_{\mathbb T}|P|^2=\pi(N/2)$ [PROVED]. Major-arc $L^2$ mass
of $F$ is numerically small (grid RMS$_{\mathfrak m}$ at $Q=50$:
$54.0$ vs $69.5$ total at $N=2\cdot10^5$ with the wide $Q/N$
arcs of 11A §B, $162.6$ vs $170.5$ at $N=10^6$; the $Q=50$
arcs at $N=2\cdot10^5$ already cover $39\%$ of the circle, a
finite-$N$ artefact — $Q=(\log N)^B$ is an asymptotic regime)
[NUMERICAL]. Heuristically $\int_{\mathfrak M}|F|^2$ is
$O(N/\log^2N)$ (height $N/\log N$, width $1/N$, $\sum_q1/\varphi(q)$
local factors) $=o(\|c\|_2^2)$ [HEURISTIC]; proving it is part
of the major evaluation, §3.

## 3. Major arcs: identification, normalisation, uniformity

Arcs as 11A §B: $Q=(\log N)^B$, $\mathfrak M$ the union over
$q\le Q$, $(a,q)=1$, of $|\alpha-a/q|\le Q/N$;
$\mathfrak m$ the complement.

### 3.1 What must be proved

$\int_{\mathfrak M}FP\,e(-N\alpha)
=-C_2(1-\ln2)W+o(W)$ uniformly for even $N$ [HEURISTIC value;
evaluation DERIVABLE-not-executed]. Ingredients, each
load-bearing:

1. **Prime factor** [PROVED lit.]: for $q\le Q$,
   $|\beta|\le Q/N$,
   $P(a/q+\beta)=\frac{\mu(q)}{\varphi(q)}P(\beta)
   +O_A(N/\log^A N)$ by Siegel–Walfisz (ineffective constant)
   plus partial summation in $\beta$. This is the only
   classical piece.
2. **Kernel factor** [DERIVABLE, substantial]: 
   $F(a/q+\beta)=h_q(a)F(\beta)+\text{error}$, where $h_q(a)$
   is the local density of $c$ mod $q$
   ($h_q(a)=\sum_r\lambda_q(r)e(ar/q)$,
   $\lambda_q(r)$ the share of $c$-mass in residue $r$), with
   error $o(N/\log N)$ uniformly in $q\le Q$, $(a,q)=1$,
   $|\beta|\le Q/N$, and in the interval endpoints. Via
   $F(\alpha)=\sum_{b'\le B_0}\mu(b')\sum_{d_1}\alpha(d_1)
   e(b'd_1\alpha)$ this is equidistribution of $z$-smooth
   squarefree $d_1$ in arithmetic progressions (modulus
   $q/(b',q)$, coprimality $(d_1,b')=1$) summed against
   $\mu(b')$, $b'\le\sqrt N$ — smooth-numbers-in-AP machinery
   plus a Dirichlet-series computation for the $\mu(b')$ sum.
   Type-I in principle, prime-free hence non-circular, but
   the uniformity (squarefree + coprime + phase $\beta$ +
   $N$-dependent kernel) is exactly where classical Davenport
   machinery does not directly apply (11A §C.3). Not executed
   here or in prior DYAS; in averaged form it is the
   US2$''$+Siegel–Walfisz principal-term lemma [CONDITIONAL,
   Directive 10], at fixed $N$ OPEN.
3. **Profile integral**: $\int_{|\beta|\le Q/N}F(\beta)P(\beta)
   e(-N\beta)d\beta$. Sharp cutoffs ($m\in[N/2,N-2]$,
   $q\le N/2$) give $1/(N\beta)$ profile tails, so width
   $Q/N$ with $Q\to\infty$ is needed and the tail beyond is
   a $1/Q$ fraction [HEURISTIC]; smoothing the cutoffs
   improves decay but changes the sum by endpoint strips
   whose control is itself unproved at $o(W)$
   (`minimum-theorem.md` §6) [OPEN]. $F(0)\asymp-N/\log N$
   (§2) is why the major arcs carry $W$-scale mass at all:
   $(1/N)F(0)P(0)\asymp W$ up to profile constants.
4. **Singular series**: $\sum_{q\le Q}\frac{\mu(q)}{\varphi(q)}
   \sum_{(a,q)=1}h_q(a)e(-Na/q)$ must converge to the
   singular factor with tail $o(1)$ relative to $W$,
   **uniformly in $\omega(N)$**. Naive tail bounds carrying
   $\tau(N)$ fail for primorial $N$ ($\tau(N)$ super-polylog);
   the bound must be relative to
   $\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$ via the
   Euler product [DERIVABLE requirement, not executed].
   Diagonal terms $\gcd(m,N)=q\mid N$ are inside $c$ exactly;
   separated, they contribute $O(\omega(N)\tau(N))=o(W)$
   [PROVED, prior DYAS]; the local factors at $\ell\mid N$
   are what produce $\prod(\ell-1)/(\ell-2)$ — assuming
   $(m,N)=1$ in the evaluation without the diagonal
   correction overcounts $\Theta(N/\log N)$ on gcd exceptions
   [PROVED, Directive 09 §A].

Numeric check [NUMERICAL, grid arcs width $Q/N$]:
$S_{\rm major}/W=-0.171,-0.194$ at $N=2\cdot10^5$ ($Q=10,50$;
$S_{\rm main}/W=-0.196$) and $-0.208,-0.222$ at $N=10^6$
($S_{\rm main}/W=-0.220$). Major arcs visibly carry the main
term; this is evidence about the dissection, not an evaluation.

### 3.2 Normalisation audit

$W=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$\mathfrak S(N)=2C_2\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
heuristic main term
$-C_2(1-\ln2)W=-\frac{1-\ln2}{2}\mathfrak S(N)N/\log^2N$
[HEURISTIC, prior DYAS]. The constant factorises as
(kernel profile constant from $F$, §3.1.2–3) $\times$ (singular
sum from $h_q(a)\mu(q)/\varphi(q)$ Ramanujan factors). Neither
factor is the main term alone: $F(0)/(N/\log N)\approx-0.15$
numeric with limit not derived here, and
$|F(a/q)|$ is not $|F(0)|/\varphi(q)$ in general (numeric
$\max_a|F(a/q)|\varphi(q)/|F(0)|$: $0.38$ at $q=5$, $0.62$ at
$q=3$, $3.4$ at $q=101>z$ where fluctuation RMS dominates, at
$N=10^6$) [NUMERICAL]. Deriving the product
$C_2(1-\ln2)$ from independently computed local factors is
part of the major evaluation; inserting it as the definition
of $h_q$ or of the profile constant is CIRCULAR. The
$\Lambda/\log N$ variant (§1) has the same audit with
$P_\Lambda$ in place of $P$.

## 4. Minor arcs: the needed statement

With $\mathfrak M,\mathfrak m$ as above, the sufficient
minor-arc statement is one-sided, phase-retaining:
$$\int_{\mathfrak m}F(\alpha)P(\alpha)e(-N\alpha)\,d\alpha
\;\le\;\tau W(N)\qquad\text{for all large even }N,
\ \tau<0.2025725\ \text{fixed.}\tag{MINOR}$$
No absolute value, no asymptotic, no $o(W)$ needed — constant
strength suffices, matching MIN's weakest form
(`minimum-theorem.md` §0). [OPEN; EQUIVALENT-TO-MIN modulo
major/tail, §6.] Heuristically the left side is $o(W)$
(singular tail $q>Q$ plus fluctuation; numeric
$S_{\rm minor}/W=-0.025,-0.012$ at $Q=10$ and
$-0.002,+0.002$ at $Q=50$, $N=2\cdot10^5,10^6$) [NUMERICAL],
while $\int_{\mathfrak m}|FP|/W=2.30,3.06$ at $Q=10$ and
$1.35,2.72$ at $Q=50$ [NUMERICAL]: the integral cancels
against its absolute value by a factor already $\gg10$ at
$10^6$ and growing like $\log^{3/2}N$ heuristically (§5).
That cancellation is the theorem, not a lemma.

## 5. Size-only bounds: exact shortfall

Target: bound $|\int_{\mathfrak m}FP\,e(-N\alpha)|$ or its
one-sided version by $\tau W$, $\tau<0.2026$, from norms alone.

**(a) $\sup_{\mathfrak m}|F|\cdot\|P\|_1$.**
$\|P\|_1\le\pi(N/2)^{1/2}\asymp\sqrt{N/\log N}$ [PROVED].
F11($A$), $\sup_{\mathfrak m}|F|\ll_A N/\log^A N$, gives
$\ll N^{3/2}/\log^{A+1/2}N$: overshoot
$\asymp\sqrt N/\log^{A-3/2}N$ over $W$ for **every fixed $A$**
[PROVED arithmetic]. Answer to the posed question: **no,
$N/\log^A$ for $\widehat c$ does not suffice, for any $A$**;
logarithmic saving cannot close a $\sqrt N$ gap. Sufficient
would be $\sup_{\mathfrak m}|F|\ll\sqrt N/\log^{3/2}N$
(up to $\prod_{\ell\mid N}$ and constants), i.e. power saving
to the Parseval scale — but
$\sup_{\mathfrak m}|F|\ge(\int_{\mathfrak m}|F|^2)^{1/2}$
($|\mathfrak m|=1-o(1)$) and
$\int_{\mathfrak m}|F|^2=\|c\|_2^2-\int_{\mathfrak M}|F|^2$
with $\|c\|_2\gg\sqrt N/\log^{3/2}N$ provable (§2) and
$\approx0.17\sqrt N$ heuristic/numeric, major $L^2$ mass
$o(\|c\|_2^2)$ heuristic. Sufficient sup bound is therefore
FALSE at heuristic scale, borderline at provable scale
(constants), and in neither case a plausible conjecture:
$F$ does not cancel below its own $L^2$ mass on a set of
measure $1-o(1)$ [PROVED logic + HEURISTIC scale].

**(b) $\sup_{\mathfrak m}|P|\cdot\|F\|_1$.**
Vinogradov–Vaughan $\sup_{\mathfrak m}|P|\ll_A N/\log^A N$
[PROVED lit.] times $\|F\|_1\le\|c\|_2$ (heuristic
$\asymp\sqrt{\kappa N}$) gives $\ll N^{3/2}/\log^A N$:
same $\sqrt N$ overshoot, every fixed $A$ [PROVED
arithmetic]. Sufficient: $\sup_{\mathfrak m}|P|\ll
W/\|F\|_1\asymp\sqrt N/\log^2N$ — power saving. FALSE:
at $\alpha=1/q$, $q$ prime just above $Q=(\log N)^B$,
Siegel–Walfisz equidistribution gives
$P(1/q)\approx-\pi(N/2)/(q-1)$, so
$\sup_{\mathfrak m}|P|\gg N/(Q\log N)\gg\sqrt N/\log^2N$
[PROVED]. Enlarging $\mathfrak M$ to $q\lesssim\sqrt N/\log N$
to exclude this point puts major-arc evaluation beyond
Siegel–Walfisz and Bombieri–Vinogradov pointwise (GRH reaches
$q\ll\sqrt N/\log^2N$ for $P$ alone, and $F(a/q)$ there is
fluctuation-dominated, §3.2 numeric) [PROVED obstruction
shape, cf. routes/02 §2].

**(c) Cauchy–Schwarz / Hölder.**
$|\int_{\mathfrak m}FP|\le\|F\|_2\|P\|_2
=\|c\|_2\pi(N/2)^{1/2}$, heuristic
$\sqrt{\kappa N\cdot N/(2\log N)}
=W\log^{3/2}N\sqrt{\kappa/2}/\prod_{\ell\mid N}$:
overshoot $\asymp\log^{3/2}N$ [HEURISTIC scale]. Numeric
Cauchy bound $3.80W$, $4.97W$ at $N=2\cdot10^5,10^6$ vs
margin $0.2026W$ [NUMERICAL]. The extra $\log^{1/2}$ over
classical binary Goldbach ($\|S_X\|_2^2\sim X\log X$ vs main
$X$, overshoot $\log X$, routes/02 §2) is the support-density
effect: $c$ is $O(1)$ on $\approx2\%$ of $[N/2,N]$, primes
have density $1/\log N$. Hölder at any exponents has the same
random-phase scaling $\|F\|_p\|P\|_{p'}\asymp
\sqrt{\kappa N}\sqrt{N/\log N}$ [HEURISTIC]; no norm
combination manufactures the missing factor. Mean-square over
$N$ (exceptional sets) is where these bounds do win
(routes/02 §4) — wrong quantifier for MIN [PROVED logic,
Directive 09 §D].

Kernel-checked arithmetic core: `size_bound_cannot_certify`,
`cauchy_bound_cannot_certify` (§7) — if factor lower bounds
multiply past the margin, the size bound cannot certify it.
The analytic sizes fed to them are labelled above; the Lean
lemmas assert no analytic size.

## 6. Conditional implication and equivalence

**Theorem [PROVED implication].** Suppose, for fixed
$\kappa,\tau,\tau',\varepsilon$ with
$\tau+\tau'+\varepsilon<\kappa$ and all large even $N$:
(i) $\int_{\mathfrak M}FP\,e(-N\alpha)\le-\kappa W$
(major main term, §3);
(ii) $\int_{\mathfrak m}FP\,e(-N\alpha)\le\tau W$ (MINOR, §4);
(iii) $S_{\rm tail}\le\tau'W$ (aggregate one-sided tail, R09
tail clause, Directive 09);
(iv) $E_{\rm square}\le\varepsilon W$ eventually
($O(\sqrt N)=o(W)$ [PROVED]).
Then $\mathscr L\le-(\kappa-\tau-\tau'-\varepsilon)W$:
MIN with $c=\kappa-\tau-\tau'-\varepsilon$, hence quantitative
Goldbach $G\ge cW$. E.g. $\kappa=0.20$ (below heuristic
$0.2025725$), $\tau=\tau'=0.05$, $\varepsilon$ small gives
$c\approx0.10$ eventually [arithmetic]. This is exact
algebra from $\mathscr L=\int_{\mathfrak M}+\int_{\mathfrak m}
+S_{\rm tail}+E_{\rm square}$, not a heuristic suggestion.

**Equivalence [PROVED logic].** $S_{\rm main}
=\int_{\mathfrak M}+\int_{\mathfrak m}$ exactly. Given a
two-sided major evaluation
$\int_{\mathfrak M}=-\kappa W+o(W)$, (MINOR) with constant
$\tau$ holds iff BIL-MAIN holds with $\eta=\kappa-\tau$
(up to $o(1)$ in constants): major+minor $\Rightarrow$
BIL-MAIN, and BIL-MAIN plus major lower bound
$\int_{\mathfrak M}\ge-\kappa W$ $\Rightarrow$ minor bound.
Both directions kernel-checked (§7). Hence the Fourier
reformulation **relocates** the parity content into phase
cancellation in the minor integral; it does not reduce it.
F11 (kernel-only sup cancellation) is strictly weaker
information, preserved by the parity twist which fixes
$c_{\rm main}$ literally and changes only
$\langle c_{\rm main},a\rangle$ (Directive 09 §D, 11A/11D):
F11 for all $A$ + major prime asymptotics + BIL-TAIL does
**not** imply MIN [PROVED, §5 scaling + twist invariance].
What is missing is unchanged: fixed-$N$ joint cancellation
of $\mu(b')$ against the prime complement — BIL-MAIN /
FI(B) / restricted Type-II [OPEN].

Tail note: $S_{\rm tail}=\int\widehat{c_{\rm tail}}P\,e(-N\alpha)$
admits the same dissection; no size bound on
$\widehat{c_{\rm tail}}$ helps by §5 applied to $c_{\rm tail}$
(unsigned tail mass $\sim20W$, Directive 09). (iii) is kept
as the R09 aggregate hypothesis, twist-compatible and
insufficient alone [OPEN].

## 7. Lean fragment

New module `lean/DyasResearch/Directive11.lean` (529 lines),
imported in library root `lean/DyasResearch.lean` following
the Directive09 pattern; `Index.lean`/`Audit.lean` untouched,
existing interfaces preserved (`MinStatement`,
`MainTermBound`, `ErrorEstimate`, `BilMain`, `Identities`).
Core Lean 4.36, no Mathlib, no `sorry`/`admit`/`native_decide`,
no new axioms. Coefficient/estimate separation: analytic
inputs are explicit hypotheses, never asserted; $c_{\rm main}$
itself is **not** formalised (absent from Lean, as flagged in
Directive 09 §F — the DFT is over abstract rational sequences
$c,a$, instantiated in text by $c_{\rm main}$,
$\mathbf 1_{\rm prime}$).

Contents:

- Gaussian rationals `GQ = Rat × Rat` with ring lemmas
  (core Lean has no $\mathbb C$; this is the algebraic
  stand-in, stated as such in the module header).
- `dft`, `Orth` (character orthogonality as explicit
  hypothesis; model $\omega=e^{2\pi i/M}$ in $\mathbb C$).
- `dft_convolution`: exact grid identity with aliasing
  ($m+q\equiv N\pmod M$); `mod_eq_iff_alias`;
  `dft_convolution_no_alias`: under no-alias support
  hypothesis, grid integral $=M\sum_{m+q=N}c_ma_q$.
- `orth_i_four`: `Orth i (-i) 4` proved — the orthogonality
  hypothesis is satisfiable in GQ, not vacuous. (General $M$
  orthogonality is standard in $\mathbb C$, supplied as
  hypothesis; GQ contains only 4th roots of unity, flagged.)
- `min_of_major_minor_tail`,
  `quantitative_of_major_minor_tail`: §6 conditional chain,
  $c=\kappa-\tau-\tau'-\varepsilon$.
- `bilMain_of_major_minor`, `minor_error_of_bilMain_major`:
  §6 equivalence directions.
- `size_bound_cannot_certify`, `cauchy_bound_cannot_certify`:
  §5 arithmetic core (sup$\times L^1$ and squared
  Cauchy–Schwarz forms).

Build: `lake build` clean, 44 jobs (library root including
Directive11). Axiom audit (`#print axioms` in module): every
headline theorem depends only on
`[propext, Classical.choice, Quot.sound]`. A Lean proof of
the conditional implication is not a proof of F11, the major
evaluation, (MINOR), BIL-MAIN, or MIN.

## Prohibited conclusions — none claimed

F11 does not imply MIN at any logarithmic strength; average /
exceptional-set cancellation does not imply fixed-$N$;
major-arc numeric mass does not evaluate the major arcs;
$\sup_{\mathfrak m}|\widehat c|\ll\sqrt N/\log^{3/2}N$ is not
conjectured (Parseval floor); MIN, BIL-MAIN, separation and
Goldbach are not proved.

## Answer to the F/G question

Does estimate + major + tail imply negative $\mathscr L$, or
is it merely suggestive? **The implication is exact and
proved** (§6, kernel-checked): major main term
$-\kappa W$ + one-sided minor-integral bound $\tau W$ +
aggregate tail $\tau'W$ + $o(W)$ square error, with
$\tau+\tau'<\kappa$, gives MIN with
$c=\kappa-\tau-\tau'-\varepsilon$. **The estimate that would
feed it is not available and not weaker than the original
problem**: at F11 strength ($N/\log^A$ kernel-only sup
cancellation) it is insufficient by $\asymp\sqrt N$ and
twist-preserved; at sufficient strength (phase-retaining
minor integral) it is equivalent to BIL-MAIN modulo the
major evaluation, which itself is an unexecuted Type-I
principal-term lemma. Fourier coordinates locate the parity
content precisely — cancellation of
$\int_{\mathfrak m}\widehat c\,P\,e(-N\alpha)$ against
$\int_{\mathfrak m}|\widehat c\,P|$, a factor
$\asymp\log^{3/2}N$ heuristically — and supply none of it.
Verdict: **OPEN; insufficiency of the kernel-only estimate
PROVED.**
