# DYAS fourth moment — off-diagonal attack engine, exhaustion pass

DYAS internal, 13 Dec 2026. Inputs read first: `fourth-moment.md`,
`fourth-moment-theory.md`, `fourth-moment-compute.md`,
`fourth-moment-lean.md`. Commission: attack the off-diagonal of the
phase-centred one-sided fourth moment by every standard mechanism —
2-point Chowla prime-restricted, 4-point Liouville, Hardy–Littlewood
prime quadruplets, shifted convolutions, Heath–Brown bilinear/trilinear,
spectral/Kuznetsov, short-interval multiplicative (Matomäki–Radziwiłł
etc.), large-sieve fourth moment, additive energy, multilinear
dispersion, spectral large sieve, maximal/concentration — stating for
each the exact missing estimate with $X$-dependence, the strongest
unconditional bound cited, whether a power saving there is independent
of MIN or encodes it, a proof-requirements comparison, and the
exceptional count the best bound permits.
**MIN NOT proved. Goldbach NOT proved. No power-saving $\mu_4$ is proved
here or known. Every attack below stops at its obstruction; no
assumption is smuggled in.**
Labels: PROVED / DERIVABLE (standard adaptation, not in literature in
this exact form) / CONDITIONAL / HEURISTIC / OPEN /
EQUIVALENT-TO-MIN / CIRCULAR. EQUIVALENT-TO-MIN is used only where the
assumed estimate is, up to proved algebra, the needed $\mu_4$ bound or
the uniform deviation bound itself; where an estimate is merely
sufficient and strictly stronger, that is said instead.

## 0. The price list every attack must meet

Notation as in prior files. $N$ even, $X<N\le2X$ dyadic,
$M\asymp X/2$ evens, $W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}
(\ell-1)/(\ell-2)\asymp X/\log^2X$ up to $\log\log X$ factors,
$f(N)=\mathscr L(N)/W(N)$, heuristic limit
$f_0=C_2(\ln2-1)=-0.20257$ [HEURISTIC], **(MIN)**
$\mathscr L(N)\le-cW(N)$ for all large even $N$, some fixed $c>0$
[OPEN]. Phase centre $m(N)$ = local mean of $f$ given the
$t=\lfloor N^{1/3}\rfloor$ sawtooth phase and the $1/\log X$ drift
[HEURISTIC object; compute file §5: sawtooth amplitude
$\approx1.2X^{-1/3}$, drift $\bar f-f_0\sim-0.709/\log X$].
Target, phase-centred one-sided:
$$\mu_4^+=\frac1M\sum_{X<N\le2X}\bigl(f(N)-m(N)\bigr)_+^4=o(1/M)=o(1/X),
\qquad m(N)\le-m_0<0\ \text{uniformly.}$$
Then with $\delta=m_0-c>0$ fixed, Markov [PROVED, Lean-checked in
`lean/FourthMoment.lean`]:
$$\#\{N:f(N)>-c\}\le M\mu_4^+/\delta^4=o(1),$$
i.e. zero exceptions for large $X$, MIN on the window [PROVED
implication]. Two centring warnings carry over from prior files
[PROVED arithmetic from HEURISTIC drift/sawtooth]: (i) two-sided
$\mu_4$ about $f_0$ has truth $\sim0.25/\log^4X$ (drift), so the
needed bound about $f_0$ two-sided is heuristically FALSE; one-sided
about $f_0$ is viable and needs no mean input, since the drift is
negative. (ii) A phase centre used in a proof must be *proved* to
satisfy $m(N)\le-m_0$ and must approximate the true local mean to
$o(X^{-1/4})$ in $f$-units, else centre error $\varepsilon$
contributes $\varepsilon^4$ to $\mu_4$ and $\varepsilon^4=o(1/X)$
fails [PROVED arithmetic]. The sawtooth amplitude $X^{-1/3}$ is
$o(X^{-1/4})$, so phase itself is affordable; the $1/\log X$ drift is
not — it must be captured by $m(N)$ to relative accuracy
$o(X^{-1/4}\log X)$, far beyond any heuristic coefficient. This is
why the one-sided-about-$f_0$ formulation is the weakest sufficient
target, and why every attack below is priced against it as well:
they all fail for both centrings at the same place.

**Master scale** [PROVED arithmetic, theory file §4]. Freeze
$a_m=\lambda(m)\mathbf1_{P^-(m)>X^{1/3}}$ [MODEL; exact $\rho_N$
strip must be handled in any real proof, an additional error already
$\gg$ fluctuation scale]. $\mathscr L(N)\approx\sum_{p\le N/2}a_{N-p}$.
Expanding $\sum_N(\mathscr L(N)-m(N)W(N))^4$ gives five terms each of
size $\asymp MW^4\asymp X^5/\log^8X$ which must cancel to
$o(W^4)=o(X^4/\log^8X)$ for $\mu_4^+=o(1/X)$ (truth
$\asymp X^3/\log^4X$, from $\mu_4\sim\log^4X/X^2$ [HEURISTIC]).
Hence:

> **Every off-diagonal attack must evaluate quadruple
> prime–Liouville correlations to relative accuracy $o(1/X)$**
> [PROVED scale]. A conventional power saving, relative
> $O(X^{-\delta})$ with fixed $\delta<1$, gives only
> $\mu_4\ll X^{-\delta}$ and permits $\asymp X^{1-\delta}$
> exceptions — still $\to\infty$. Log-saving relative
> $(\log X)^{-A}$ gives $\mu_4\ll_A(\log X)^{-A}$ [DERIVABLE, theory
> §5] and permits
> $$E_\delta:=\#\{N\in(X,2X]:f(N)-m(N)>\delta\}
> \ll_A X(\log X)^{-A}\delta^{-4}\qquad\text{for each fixed }A,$$
> e.g. $\delta=0.1$: $E_{0.1}\ll_A10^4X(\log X)^{-A}$, constants
> ineffective (Siegel–Walfisz), so no finite-$X$ count follows.
> $X(\log X)^{-A}\gg X^{1-\varepsilon}$ for every fixed
> $\varepsilon>0$ eventually: the best moderate-deviation bound is
> weaker than any power saving. This $E_\delta$ bound is the
> exceptional count permitted by the best current bound, and it is
> the fallback number for every section below unless the section's
> own technology does better on a *different* set (noted explicitly).

Comparison point [PROVED lit.]: Pintz $E(X)<X^{0.72}$ bounds the
Goldbach zero set $\{G(N)=0\}$, a *subset* of MIN exceptions
($G=0\Rightarrow f\ge0$), and says nothing about moderate deviations
$f>-c$ with $G>0$ small [PROVED distinction, theory §5]. Zhao
$X^{0.70}$ and later conditional refinements are CLAIMED / CONDITIONAL
in sources found and are not used, per prior DYAS discipline.

Logical status of the target itself [PROVED + MODEL, theory §7]:
needed $\mu_4^+$ is strictly stronger than MIN (implies
$\sup(f-m)=o(1)$; MIN + mean + boundedness does not imply it), not
EQUIVALENT-TO-MIN. An attack whose missing estimate *is* the needed
$\mu_4$ in disguise is therefore CIRCULAR and stronger than MIN; an
attack whose missing estimate is one piece of the expansion is
sufficient-but-not-necessary (pieces could cancel against each
other), hence not equivalent, but its required accuracy is the
$o(1/X)$ relative scale above regardless.

## 1. Two-point Chowla, prime-restricted

**Where it sits** [PROVED identification, theory §4]. Triple+single
and pair+two-singles equality patterns of $(p_1,p_2,p_3,p_4)$ give
terms $\rho(m)\lambda(m+h)\lambda(m+k)$ summed over $m$, weighted by
two or three prime conditions on the complements $p_1,p_1-h,p_1-k$.

**Exact missing estimate** [OPEN]. With $\mathcal W_{h,k}$ the
prime-complement weights arising from the expansion (total weight
$\asymp X^2/\log^2X$ shift pairs, each inner sum over $m\asymp X$),
$$\sum_{h,k}\mathcal W_{h,k}\sum_m\rho(m)\lambda(m+h)\lambda(m+k)
=\text{(singular-series main term)}+o\!\left(X^4/\log^8X\right),$$
i.e. relative $o(1/X)$ against the $\asymp X^5/\log^8X$ main scale,
uniformly over shifts $|h|,|k|$ up to $X$ with prime weights. A
pointwise-in-$(h,k)$ sufficient version would need average error
$o(X^2/\log^6X)$ per shift pair against inner sums of size
$\asymp X/\log X$ — already a relative $o(\log^5X/X)$ per pair
[PROVED arithmetic from the scales]. Note the comparison that kills
the naive hope: the two-point Chowla *conjecture itself*,
$\sum_{n\le x}\lambda(n)\lambda(n+h)=o(x)$ for fixed $h$, is relative
$o(1)$ — a factor $X$ short of what is needed here, before prime
restriction and shift uniformity are even imposed [PROVED scale].

**Strongest unconditional bound cited** [PROVED lit.].
Matomäki–Radziwiłł–Tao averaged Chowla:
$\sum_{h\le H}\bigl|\sum_{n\le X}\lambda(n)\lambda(n+h)\bigr|
\ll HX\bigl(\frac{\log\log H}{\log H}+\frac1{\log^{1/3000}X}\bigr)$,
$H\to\infty$ arbitrary slowly, $H\le X$
(https://arxiv.org/abs/1503.05121). Tao logarithmically averaged:
$\sum_{x/\omega<n\le x}\lambda(a_1n+b_1)\lambda(a_2n+b_2)/n
=o(\log\omega)$ for fixed affine forms
(https://arxiv.org/abs/1509.05422v2). Prime-restricted hybrid
(Hardy–Littlewood–Chowla on average): for $k,\ell\ge1$,
$\sum_{h_1\le H}\bigl|\sum_{n\le X}\mu(n+h_1)\cdots
\Lambda(n+a_\ell)\bigr|\ll HX\frac{\log\log H}{\log H}$ for
$(\log X)^{\ell+\varepsilon}\le H$, also valid with $\lambda$ in
place of $\mu$ (https://arxiv.org/html/2111.08912v3). All are
relative $O(\log\log H/\log H)$ or $o(1)$: log-saving at best, one
shift averaged, no $X$-power.

**Independent or encodes MIN?** The averaged statements are
independent of MIN (they do not imply it; exceptional shifts are
allowed and accuracy is $o(1)$ relative) [PROVED logic]. The missing
estimate above does not by itself imply MIN (the 4-point piece could
in principle cancel its error), so it is not EQUIVALENT-TO-MIN; but
proving it at relative $o(1/X)$ is strictly beyond Chowla-strength
by a factor $X$ in accuracy plus prime restriction plus uniformity
to shift $X$. Any proof would have to contain parity-breaking
cancellation at an accuracy no averaged-Chowla technology approaches.

**Exceptional count permitted.** Transferring the best averaged bound
formally (ignoring prime weights, which only worsen it) gives
$\mu_4$ error $O(\log\log X/\log X)$, $E_\delta\ll
X\log\log X/(\delta^4\log X)$ [HEURISTIC transfer; rigorous fallback
$X(\log X)^{-A}\delta^{-4}$ via circle method]. Gap to $<1$:
factor $\asymp X/\log X$ in relative accuracy. **Verdict: OPEN;
obstruction = relative accuracy $o(1/X)$ vs available
$O(\log\log X/\log X)$, and Chowla itself insufficient.**

## 2. Four-point Liouville correlations

**Where it sits** [PROVED identification]. All-distinct $p_i$:
$\sum_m\lambda(m)\lambda(m+h_2)\lambda(m+h_3)\lambda(m+h_4)$ (rough
restriction understood) with four prime conditions.

**Exact missing estimate** [OPEN].
$$\sum_{h_2,h_3,h_4}\mathcal W_{h_2,h_3,h_4}
\sum_m\prod_{i}\lambda(m+h_i)\rho\text{-factors}
=\text{main}+o\!\left(X^4/\log^8X\right),$$
relative $o(1/X)$, shifts to $X$, prime-weighted. Fixed-shift
4-point Chowla $\sum_{n\le X}\prod\lambda(n+h_i)=o(X)$ is OPEN and,
again, relative $o(1)$: factor $X$ short even if proved [PROVED
scale].

**Strongest unconditional bound cited** [PROVED lit.]. MRT averaged
Chowla for general fixed $k$ (here $k=4$):
$\sum_{h_1,\dots,h_k\le H}\bigl|\sum_{n\le X}\prod_i
\lambda(n+h_i)\bigr|=o(H^kX)$ with quantitative rate roughly
$\log\log H/\log H$ (https://arxiv.org/abs/1503.05121). Higher-order
uniformity: $\int_X^{2X}\|\lambda\|_{U^{k+1}([x,x+H])}dx=o(X)$ for
$X^\theta\le H\le X$, any fixed $\theta>0$
(https://arxiv.org/pdf/2007.15644) — $o(1)$ Gowers uniformity on
average over interval position, no rate approaching a power, no
prime weights, no main-term extraction.

**Independent or encodes MIN?** Averaged 4-point Chowla is
independent of MIN [PROVED logic: $o(1)$ relative, exceptional
tuples allowed]. The missing prime-weighted relative-$o(1/X)$
version is sufficient (with §1, §3 pieces) but not necessary, hence
not EQUIVALENT-TO-MIN; its proof requirement exceeds the 4-point
Chowla conjecture by factor $X$ in accuracy. There is no known
mechanism that evaluates a 4-point $\lambda$ correlation to
relative $o(1/X)$; entropy-decrement / concentration inputs behind
MRT are intrinsically $o(1)$-relative (see §12).

**Exceptional count permitted.** Formal transfer: $\mu_4$ error
$O(\log\log X/\log X)$, $E_\delta\ll X\log\log X/(\delta^4\log X)$
[HEURISTIC transfer]; rigorous fallback $X(\log X)^{-A}\delta^{-4}$.
**Verdict: OPEN; obstruction identical in scale to §1, with one more
$\lambda$ factor and no prime-restricted averaged theorem at the
needed uniformity.**

## 3. Hardy–Littlewood prime quadruplets

**Where it sits** [PROVED identification]. The same all-distinct
term read from the prime side: counts of prime quadruplets
$p_1,p_1-h_2,p_1-h_3,p_1-h_4$ weighted by the $\lambda$-correlation
of complements. Even discarding $\lambda$ (bounding it by $1$), the
attack needs prime-quadruplet counts averaged over all shift triples
to $X$ with singular-series main term.

**Exact missing estimate** [OPEN].
$$\sum_{h_2,h_3,h_4}\Bigl[\sum_{p}\prod_i\mathbf1_{p-h_i\text{ prime}}
-\mathfrak S(h_2,h_3,h_4)\tfrac{X}{\log^4X}\Bigr]
\cdot(\lambda\text{-weight})=o\!\left(X^4/\log^8X\right),$$
relative $o(1/X)$. Pointwise Hardy–Littlewood for a single
admissible quadruplet, $\sim\mathfrak S X/\log^4X$, is OPEN; it is
relative $o(1)$ for fixed shifts — factor $X$ short, and uniformity
to shifts $\asymp X$ is beyond the conjecture's usual form [PROVED
scale].

**Strongest unconditional bound cited** [PROVED lit.]. (i) Upper
bounds of correct order: Selberg/Brun sieve gives quadruplet count
$\ll\mathfrak S(\mathcal H)X/\log^4X$ per tuple — relative $O(1)$,
no asymptotic, no cancellation. (ii) Gallagher's singular-series
average $\sum_{h_1,\dots,h_k\le h}\mathfrak S(h_1,\dots,h_k)\sim h^k$
evaluates the *predicted* main term on average, not the prime count
(https://arxiv.org/pdf/2210.09775 for the singular-series average
and its extensions). (iii) Averaged prime-tuple asymptotics over
shifts are exactly what the circle method delivers at log-saving
relative accuracy $(\log X)^{-A}$ [DERIVABLE, theory §5] — this is
the current $\mu_4\ll_A(\log X)^{-A}$, not an improvement on it.

**Independent or encodes MIN?** Prime-quadruplet asymptotics at
needed uniformity would imply twin-prime-type statements (restrict
to sub-tuples) and are independent of MIN as statements (no
$\lambda$ sign information), but the *combined* prime$\times\lambda$
estimate is the §2 estimate. Requiring the prime side alone to
relative $o(1/X)$ is stronger than Hardy–Littlewood by factor $X$.
Not EQUIVALENT-TO-MIN; proof requirement strictly exceeds an open
conjecture that is itself parity-blocked for sieve methods.

**Exceptional count permitted.** Sieve upper bound alone:
$\mu_4=O(1)$, $E_\delta=O(X)$ trivial [PROVED arithmetic]. With
circle-method averaging: $X(\log X)^{-A}\delta^{-4}$. **Verdict:
OPEN; obstruction = quadruplet asymptotic itself open at relative
$o(1)$, needed $o(1/X)$ uniformly to shift $X$.**

## 4. Shifted convolutions

**Reformulation** [PROVED identity in frozen model]. Each
off-diagonal piece is a shifted convolution
$C_a(h)=\sum_m a_ma_{m+h}$ (or $\rho$–$\lambda$ variants) summed
against prime-pair weights $w_h$; equivalently
$\sum_N\Delta(N)^4$ is a quadruple shifted convolution of the
convolution sequence $\Delta=\Lambda*a-\text{main}$ with itself.

**Exact missing estimate** [OPEN].
$\sum_h w_hC_a(h)=\text{main}+o(X^4/\log^8X)$, relative $o(1/X)$,
$h$ to $X$, where $a_m=\lambda(m)\mathbf1_{P^-(m)>X^{1/3}}$.

**Strongest unconditional bound cited** [PROVED lit., wrong
sequence]. For divisor functions, shifted convolution has power
saving: $\sum_{n\le x}d(n)d(n+h)=xP_{2,h}(\log x)+O(x^{2/3+\varepsilon})$
(binary additive divisor), and $d_3$–$d$ versions with error
$O(x^{8/9+\varepsilon})$ uniformly for $h\ll x^{2/3}$, smoothed
versions better (https://arxiv.org/pdf/1506.02608;
https://ar5iv.labs.arxiv.org/html/2509.07556). Relative saving
$X^{-1/3}$ resp. $X^{-1/9}$. Two independent failures of transfer:
(a) $d(n)$ is an Eisenstein Fourier coefficient with a spectral
decomposition; $a_m$ is parity-twisted, Dirichlet series of
$\zeta(2s)/\zeta(s)$ type times a sieve factor, with no GL(2)
functional equation — the spectral proof has no object to act on
[assessment, theory §7]. (b) Even if transferred verbatim, relative
$X^{-1/3}$ gives $\mu_4\ll X^{-1/3}$, permitting
$E_\delta\asymp X^{2/3}\delta^{-4}$ exceptions [PROVED arithmetic] —
a conventional power saving is quantitatively insufficient; needed
relative $o(1/X)$ exceeds square-root cancellation in the
correlation sum.

**Independent or encodes MIN?** Divisor shifted convolution is
independent of MIN and its power saving is genuine — for a sequence
without parity content. Assuming an analogous spectral decomposition
for $a_m$ is CIRCULAR: it assumes the parity sequence is automorphic,
which is the cancellation to be proved. The missing estimate itself
is sufficient-not-necessary, not EQUIVALENT-TO-MIN.

**Exceptional count permitted.** Rigorous (for $a_m$): fallback
$X(\log X)^{-A}\delta^{-4}$. Hypothetical divisor-strength transfer:
$X^{2/3}\delta^{-4}$, still $\to\infty$. **Verdict: OPEN for $a_m$;
obstruction = no spectral object for the parity sequence, and
available power savings are $\delta<1$ where $\delta>1$ is required.**

## 5. Heath–Brown bilinear / trilinear decompositions

**Mechanism.** Heath–Brown's identity decomposes $\Lambda$ (and
$\mu$-type sequences) into $O((\log X)^{O(1)})$ Type I/II/III
convolution pieces; minor-arc and bilinear estimates then bound
exponential sums $\sum_n\Lambda(n)e(n\alpha)$ and Dirichlet
polynomials. This is the engine behind the current
$\mu_4\ll_A(\log X)^{-A}$ [DERIVABLE].

**Exact missing estimate** [OPEN]. In minor-arc form: with
$S(\alpha)=\sum_{n\le X}\Lambda(n)e(n\alpha)$,
$A(\alpha)=\sum_m a_m(\log m)e(m\alpha)$, need the triple integral
for $\sum_N|E(N)|^4$ (theory §5) to be $o(X^4/\log^8X)$ after
centring; a sufficient sup-form is
$\sup_{\alpha\in\mathfrak m}|S(\alpha)|\ll X^{1/2-\eta}$-type control
combined with $L^2$ bounds — in fact interpolation
$\sum|E|^4\le\sup|E|^2\sum|E|^2$ with $\sup|e|=O(1)$ is what forces
the present bound, and beating it needs either $\sup_N|e(N)|=o(1)$
(which is MIN-strength uniform deviation [PROVED implication]) or
genuine $L^4$ cancellation in the triple integral, i.e. §1–§3
correlations. In bilinear form: for every factorisation scale
$M\in[X^{1/3},X^{2/3}]$ arising from the identity, bilinear forms in
the specific coefficients (rough $\lambda$ against prime weights)
must cancel to relative $o(1/X)$ after squaring — not merely
$X^{-\delta}$ or $(\log X)^{-A}$.

**Strongest unconditional bound cited** [PROVED lit.].
Vinogradov–Vaughan: $\sup_{\mathfrak m}|S(\alpha)|
\ll_AX(\log X)^{-A}$ for major arcs $q\le(\log X)^B$ [PROVED lit.,
theory §5]. Type I/II ranges in short intervals reach
$H\ge X^{2/3+\varepsilon}$ for prime exponential sums against
polynomial phases (https://arxiv.org/pdf/1902.04708); trilinear
improvements push Möbius cancellation in *all* short intervals to
$X^{19/35+\varepsilon}$-type lengths in recent work — lengths, not
relative accuracies approaching $1/X$. Prime exponential-sum bounds
of shape $X^{19/24}$ in restricted denominator ranges are reported
in the exceptional-set literature; even if uniform over minor arcs
(which is not established in that form), they would give
$\mu_2\ll X^{-5/12}$ and via $\sup^2\mu_2$, $\mu_4\ll X^{-5/12}$,
$E_\delta\ll X^{7/12}\delta^{-4}$ [PROVED arithmetic from the
hypothetical input; input itself range-restricted, not used].

**Independent or encodes MIN?** Heath–Brown identity is PROVED and
independent. Bilinear estimates for *arbitrary* bounded coefficients
at relative $o(1/X)$ are FALSE (coefficients can align with the
phase) [PROVED, trivial alignment]; for the specific coefficients
they are exactly the §1–§3 correlations, so assuming them is
CIRCULAR, proving them is the whole problem. Conventional bilinear
power savings $X^{-\delta}$, $\delta<1$, are independent but
insufficient by the master scale.

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$.
Hypothetical uniform $X^{19/24}$ minor-arc sup: $X^{7/12}\delta^{-4}$.
**Verdict: OPEN; obstruction = identity exact, estimates log-saving
in the ranges that matter, and $\sup$-route is MIN in disguise.**

## 6. Spectral / Kuznetsov

**Mechanism.** Kuznetsov formula converts sums of Kloosterman sums
into spectral sums over Maass/holomorphic forms; Motohashi's identity
equates a smoothed fourth moment of $\zeta$ with a spectral cubic
moment $\sum_jL(1/2,\psi_j)^3\check F(t_j)$ via the shifted
convolution $\sum_n\tau(n)\tau(n+h)$
(https://arxiv.org/pdf/1902.07042).

**Exact missing estimate** [OPEN]. An identity or bound of the form
$$\sum_N|E(N)|^4=\text{main}+\text{(spectral sum in }a_m\text{)}
+o(X^4/\log^8X)$$
with the spectral sum proved $o(X^4/\log^8X)$. No such identity is
known: $\lambda$ is not a Hecke eigenvalue sequence, $a_m$ has no
automorphic $L$-function, and $\sum_N|E(N)|^4$ is an 8-variable
correlation whose Fourier form is a triple integral, not a single
$L^4$ norm to which Motohashi applies [PROVED identification,
theory §5]. Kloosterman sums do arise if prime conditions are
detected by circle-method congruences, but then coefficients carry
$\Lambda$ and $\lambda$ and the spectral side must still cancel to
relative $o(1/X)$.

**Strongest unconditional bound cited** [PROVED lit.]. Motohashi
identity and Young-type fourth moments give power-saving errors
*relative to $L$-function family size*: e.g. prime-modulus Dirichlet
fourth moment error $O(q^{-5/512+\varepsilon})$ relative
(https://arxiv.org/pdf/math/0610335). Transferred formally with
$q\asymp X$ that is $\mu_4$ error $X^{-5/512}$, permitting
$E_\delta\asymp X^{507/512}\delta^{-4}$ [PROVED arithmetic] — and
the transfer itself is invalid (wrong family, wrong average).

**Independent or encodes MIN?** Spectral technology for
$\zeta$/Dirichlet/divisor objects is independent of MIN. Postulating
a spectral decomposition of the parity sequence $a_m$ with the
needed bound is CIRCULAR. Kim–Sarnak $\theta\le7/64$ losses
[CONDITIONAL improvements under Selberg $\theta=0$] move exponents
by fractions $<1$ and cannot reach relative $o(1/X)$ [assessment].

**Exceptional count permitted.** Rigorous for $\mu_4$: fallback
$X(\log X)^{-A}\delta^{-4}$. **Verdict: OPEN; obstruction = no
automorphic object, no identity for $\sum|E|^4$, and spectral power
savings are $\delta\ll1$ where $\delta>1$ is required.**

## 7. Short-interval multiplicative methods (Matomäki–Radziwiłł etc.)

**Mechanism.** Short averages of bounded multiplicative functions
track long averages for almost all interval positions; Fourier/Gowers
uniformity of $\lambda$ in short intervals on average; entropy
decrement. This powers averaged Chowla (§1–§2).

**Exact missing estimate** [OPEN]. Our object is not a short-interval
average of $\lambda$: $\mathscr L(N)=\sum_{p\le N/2}a_{N-p}$ is a
prime-sampled convolution of length $\asymp X/\log X$, and the need
is deviation $o(W(N))$ for *every* $N$ (equivalently $\mu_4^+=o(1/X)$),
not for almost all interval positions. A short-interval sufficient
input would be: $\lambda$ (rough-restricted, prime-weighted)
cancels in *all* intervals / residue samplings at relative $o(1)$
with exceptional count $o(1)$ per dyadic block — i.e. no exceptional
positions at all.

**Strongest unconditional bound cited** [PROVED lit.].
Matomäki–Radziwiłł: short average of $f:[-1,1]$ multiplicative
differs from long average by $\le\delta+C\frac{\log\log h}{\log h}$
outside $\ll CX\bigl(\frac{(\log h)^{1/3}}{\delta^2h}
+\frac1{\delta^2(\log X)^{1/50}}\bigr)$ positions; e.g. saving
$(\log h)^{-1/200}$ outside $O(X(\log h)^{-1/100})$ positions
(https://www.math.mcgill.ca/radziwill/ShorterIntervals.pdf?utm_source=chatgpt.com).
Matomäki–Radziwiłł II: power-saving exceptional bounds
$\ll Xh^{-c}$ for multiplicative functions vanishing at a positive
proportion of primes (https://arxiv.org/html/2007.04290v1) —
$\lambda$ does not vanish at primes, so the eligible class excludes
the parity sequence itself. Fourier uniformity on average:
$\int_X^{2X}\sup_\alpha\bigl|\sum_{x<n\le x+H}\lambda(n)e(-n\alpha)
\bigr|dx=o(XH)$ for $H\ge X^\theta$, any fixed $\theta>0$
(https://arxiv.org/html/1812.01224v1): $o(1)$ relative, averaged
position.

**Independent or encodes MIN?** Almost-all short-interval results are
independent of MIN. Upgrading "almost all positions" to "all
positions" at the needed sampling is at least as hard as uniform
deviation control and, in the prime-sampled form needed here,
implies MIN-strength conclusions; assuming it is
EQUIVALENT-TO-MIN in effect / CIRCULAR as an attack. Power saving
in $h$ for exceptional *positions* ($Xh^{-c}$, $h=X^\theta$ gives
$X^{1-c\theta}$) is independent but leaves $\to\infty$ exceptions
and concerns the wrong sampling [PROVED arithmetic].

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$
for $E_\delta$; short-interval exceptional positions
$O(X(\log h)^{-1/100})$ at saving $(\log h)^{-1/200}$, a different
set. **Verdict: OPEN; obstruction = almost-all vs all, $o(1)$
relative vs $o(1/X)$, and $\lambda$ excluded from the power-saving
exceptional class.**

## 8. Large sieve, fourth moment

**Mechanism.** Large sieve:
$\sum_{q\le Q}\frac q{\varphi(q)}\sum_\chi^*
\bigl|\sum_{n\le N}a_n\chi(n)\bigr|^2\le(Q^2+N)\sum|a_n|^2$
[PROVED lit., https://arxiv.org/html/1105.1176v1]; fourth moments of
Dirichlet $L$-functions via Heath–Brown / Soundararajan / Young.

**Exact missing estimate** [OPEN]. Transfer from character-average
to $N$-average at relative $o(1/X)$: major arcs must widen from
$q\le(\log X)^B$ (Siegel–Walfisz range, log-saving) to $q$ a power
of $X$ while retaining error $o(X^4/\log^8X)$ in $\sum|E|^4$. That
requires zero-free input at quasi-RH scale: in Siegel-zero scaling,
$\mu_4\ll X^{-\eta}$ forces zero-free $\beta\lesssim1-\eta/4$, and
needed $\mu_4=o(1/X)$ corresponds to $\beta<3/4$ scale [MODEL,
theory §6.3]. The large sieve itself is an upper bound, sharp for
arbitrary coefficients; it cannot manufacture cancellation beyond
orthogonality [PROVED sharpness, standard equality cases].

**Strongest unconditional bound cited** [PROVED lit.]. Young:
prime-modulus fourth moment of Dirichlet $L$ at central point with
relative error $O(q^{-5/512+\varepsilon})$
(https://arxiv.org/pdf/math/0610335); Heath–Brown/Soundararajan:
asymptotic for all $q$ with log-saving error. Large sieve inequality
as above, best possible in general.

**Independent or encodes MIN?** $L$-function fourth moments are
independent of MIN; their power saving $q^{-5/512}$ is genuine and
does not encode MIN — it is simply the wrong average at an exponent
$\ll1$. Using large sieve with $Q$ a power of $X$ to control major
arcs imports exactly the zero-density / exceptional-zero problem
whose resolution at needed strength is quasi-RH [MODEL]; assuming
that input is CONDITIONAL, not an unconditional attack.

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$.
Formal Young-strength transfer: $X^{507/512}\delta^{-4}$.
**Verdict: OPEN; obstruction = sharp upper bound, wrong average,
widening arcs = quasi-RH input.**

## 9. Additive energy

**Mechanism.** $\int_0^1|S(\alpha)|^4d\alpha=\sum_NR_\Lambda(N)^2$ is
additive energy of primes; restriction theory bounds
$\|S\|_r\ll X^{1-1/r}(\log X)^{O(1)}$, $r>2$ [PROVED lit.,
https://ramare-olivier.github.io/Maths/RestrictionTheory-IJM-06.pdf];
dense prime subsets have energy
$E(\mathcal S)\ll|\mathcal S|^3(\log\log4K)/\log N$-type bounds
(https://hal.science/hal-02572807v1/file/dense_primes_israel.pdf).

**Exact missing estimate** [OPEN / CIRCULAR]. Needed is *signed*
energy: $\sum_{p_i+m_i\text{ all equal}}\prod_i a_{m_i}$ minus main
terms $=o(X^4/\log^8X)$. Unsigned energy is main-size
$\asymp X^5/\log^8X$ in the same normalisation; an upper bound of
correct order is relative $O(1)$, and positivity destroys the
$\lambda$ sign cancellation that is the entire content [PROVED
identification, theory §5]. Hausdorff–Young
$\|E\|_{\ell^4}\le\|\widehat E\|_{L^{4/3}}$ loses $\asymp\sqrt X$
against the needed bound [PROVED scaling].

**Independent or encodes MIN?** Unsigned additive energy/restriction
is independent of MIN and essentially sharp — it controls
$\mu_2$-type information ($\sum R^2$), not $\sum|E|^4$. Assuming the
signed-energy bound is assuming the needed $\mu_4$ expansion bound
verbatim: CIRCULAR, strictly stronger than MIN.

**Exceptional count permitted.** Energy alone: $\mu_4=O(1)$,
$E_\delta=O(X)$ [PROVED arithmetic]. With minor-arc input:
$X(\log X)^{-A}\delta^{-4}$. **Verdict: PROVED identification that
energy is the wrong moment; signed version CIRCULAR.**

## 10. Multilinear dispersion

**Mechanism.** Linnik dispersion + Cauchy–Schwarz + Kloosterman-sum
estimates (Deshouillers–Iwaniec, Duke–Friedlander–Iwaniec,
Bettin–Chandee) prove equidistribution of primes / convolutions in
arithmetic progressions beyond Bombieri–Vinogradov for factorable
weights: BFI level $4/7$ well-factorable; Maynard $3/5$ triply
well-factorable, $7/12$ linear-sieve weights; Lichtman $66/107$
triply well-factorable; Fouvry–Radziwiłł level $1/2+1/66$ for
unbalanced convolutions (https://arxiv.org/pdf/1811.08672). Errors
are $X(\log X)^{-A}$: log-saving at level $\theta<1$.

**Exact missing estimate** [OPEN]. Goldbach/MIN is a single residue
class at modulus $\asymp N$ (level $\theta=1$) with the parity
sequence as coefficient, in a 4-fold multilinear form, at relative
accuracy $o(1/X)$. Dispersion must therefore (i) reach level $1$,
(ii) handle $\lambda$-rough coefficients (not factorable sieve
weights), and (iii) improve error from $(\log X)^{-A}$ relative to
$o(1/X)$ relative. Cauchy–Schwarz in dispersion squares the problem:
the diagonal term alone is typically main-size after squaring, and
recovering relative $o(1/X)$ before squaring requires relative
$o(1/X^2)$-type control after squaring in the off-diagonal —
beyond the method's design [assessment from the squaring scale,
PROVED arithmetic].

**Independent or encodes MIN?** Level-of-distribution results are
independent of MIN. A dispersion estimate for arbitrary coefficients
at level $1$ and relative $o(1/X)$ is FALSE in general (alignment /
single-class obstruction); for the specific coefficients it restates
§1–§3. Assuming it is CIRCULAR; proving it is the problem.

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$.
Even a hypothetical dispersion power saving relative $X^{-\delta}$
permits $X^{1-\delta}\delta^{-4}$ exceptions [PROVED arithmetic].
**Verdict: OPEN; obstruction = level $<1$, log-saving error,
factorable-weight restriction, squaring loss.**

## 11. Spectral large sieve

**Mechanism.** Deshouillers–Iwaniec spectral large sieve bounds
averages of Fourier coefficients of automorphic forms / bilinear
forms in Kloosterman sums, with exceptional-Maass-form losses
controlled by $\theta\le7/64$ (Kim–Sarnak) and on-average
substitutes for Selberg's eigenvalue conjecture
(https://arxiv.org/pdf/1512.03278 for Kuznetsov + spectral large
sieve in divisor correlations).

**Exact missing estimate** [OPEN]. A bound on the spectral sum
arising from §6/§10 with total saving relative $o(1/X)$. The
spectral large sieve is, like the classical large sieve, a sharp
dimension-count upper bound: it bounds absolute values over a family
of size $\asymp$ (level $\times$ spectral window) and cannot beat
orthogonality for arbitrary coefficients [PROVED sharpness in
general]. It also discards the sign of $\lambda$ when applied via
absolute values.

**Strongest unconditional bound cited** [PROVED lit.].
Deshouillers–Iwaniec inequalities with $\theta=7/64$ input; applications
give level-of-distribution exponents such as $66/107$ (§10) with
log-saving errors. Under CONDITIONAL Selberg $\theta=0$, exponents
improve by fractions $<1$; relative accuracy remains
$(\log X)^{-A}$ or $X^{-\delta}$, $\delta<1$ [assessment].

**Independent or encodes MIN?** Independent technology; its power
savings (where present) do not encode MIN and are insufficient by
the master scale. No formulation of spectral large sieve evaluates
a signed parity correlation to relative $o(1/X)$.

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$.
CONDITIONAL $\theta=0$ does not change the exceptional-count shape.
**Verdict: OPEN as an attack; obstruction = sharp upper bound,
absolute values, $\delta<1$.**

## 12. Maximal inequalities / concentration

**Mechanism hoped for.** Sub-Gaussian concentration of $f(N)$ around
$m(N)$ with variance proxy $\sigma^2\asymp\log^2X/X$ [HEURISTIC
variance] would give tail $\exp(-cX/\log^2X)$ at fixed $\delta$,
hence $E_\delta=o(1)$ with room to spare; chaining / maximal
inequalities would upgrade averaged moments to sup control;
entropy decrement is the concentration input behind averaged Chowla.

**Exact missing estimate** [EQUIVALENT-TO-MIN / CIRCULAR]. Uniform
tail bound $\frac1M\#\{N:f(N)-m(N)>\delta\}=o(1/X)$ at fixed
$\delta>0$ — which is, verbatim, $E_\delta=o(1)$, i.e. MIN on the
window given $m(N)\le-m_0$ [PROVED algebra]. A sub-Gaussian proxy at
scale $\log^2X/X$ uniformly in $N$ is stronger still. Bounded-
differences concentration does not apply: changing one prime
$p\le X$ changes $f(N)$ for $\asymp X$ values of $N$; the Lipschitz
constant in the prime variables is $\asymp1$ in $f$-units, not
$\log X/\sqrt X$ [PROVED arithmetic from the convolution form].
Chaining from $\mu_2,\mu_4\ll_A(\log X)^{-A}$ cannot manufacture a
power: MODEL sequences saturate Markov at each scale (theory §3,
Lean sharpness) [PROVED].

**Strongest unconditional bound cited** [PROVED lit.]. Entropy-
decrement concentration yields Tao's logarithmically averaged Chowla
$o(\log\omega)$ (https://arxiv.org/abs/1509.05422v2) and MRT
averaged Chowla rate $\log\log H/\log H$
(https://arxiv.org/abs/1503.05121): $o(1)$-relative concentration
over logarithmic / shift averages. Montgomery–Soundararajan variance
of primes in short intervals, $\sim H\log(N/H)$, is CONDITIONAL on
Hardy–Littlewood-type input in the relevant range
(https://arxiv.org/pdf/math/0409258) and concerns interval counts,
not $f(N)$ tails.

**Independent or encodes MIN?** At needed strength it *is* MIN
(EQUIVALENT-TO-MIN); assuming concentration at variance-proxy scale
is CIRCULAR. At proved strength ($o(1)$ relative over averages) it
is independent and insufficient by factor $\asymp X/\log X$ in
relative accuracy.

**Exceptional count permitted.** Rigorous: $X(\log X)^{-A}\delta^{-4}$,
and Markov sharpness shows no better count follows from the proved
moments alone [PROVED + MODEL]. **Verdict: CIRCULAR at needed
strength; obstruction = tail bound is the conclusion.**

## 13. Proof-requirements comparison

| attack | needed relative accuracy | strongest unconditional (cited) | gap | $E_\delta$ permitted | independence |
|---|---|---|---|---|---|
| 2pt Chowla prime-restr. | $o(1/X)$, shifts to $X$, prime-wtd | $O(\log\log H/\log H)$ averaged (MRT; HL–Chowla avg) | $\asymp X/\log X$ | $X(\log X)^{-A}\delta^{-4}$ rig. | indep. at proved strength; needed $>$ Chowla by $X$ |
| 4pt Liouville | $o(1/X)$ prime-wtd | $o(1)$, rate $\log\log H/\log H$ (MRT $k{=}4$); $o(1)$ Gowers avg | $\asymp X/\log X$ | same | indep.; needed $>$ Chowla by $X$ |
| HL quadruplets | $o(1/X)$ uniform shifts | $O(1)$ sieve upper; $(\log X)^{-A}$ averaged (circle) | $X/(\log X)^A$ | $O(X)$ sieve; $X(\log X)^{-A}\delta^{-4}$ circle | indep.; needed $>$ HL by $X$ |
| shifted convolutions | $o(1/X)$ for $a_m$ | $X^{-1/3}$ rel. for $d(n)$ only | wrong seq.; $\delta{<}1$ | fallback; hyp. $X^{2/3}\delta^{-4}$ | indep. for $d$; CIRCULAR for $a_m$ |
| Heath–Brown bilinear | $o(1/X)$ all scales | $(\log X)^{-A}$ minor-arc sup | $X/(\log X)^A$ | $X(\log X)^{-A}\delta^{-4}$; hyp. $X^{7/12}\delta^{-4}$ | identity PROVED; needed est. CIRCULAR/false for arb. coeff. |
| spectral/Kuznetsov | identity + $o(1/X)$ spectral bound | $q^{-5/512}$ rel. ($L$-family) | wrong family; $\delta\ll1$ | fallback; formal $X^{507/512}\delta^{-4}$ | indep. for $L$; CIRCULAR for $\lambda$ |
| short-interval mult. | all positions, $o(1/X)$ tail | $(\log h)^{-1/200}$ saving, exc. $X(\log h)^{-1/100}$; $Xh^{-c}$ exc. only if $f$ vanishes at primes | almost-all vs all; $X/\log X$ | fallback; diff. exceptional set | indep. almost-all; all-positions EQUIVALENT-TO-MIN in effect |
| large sieve 4th moment | widen arcs, $o(1/X)$ | $q^{-5/512}$ rel. (Young); sieve sharp | quasi-RH scale [MODEL] | fallback; formal $X^{507/512}\delta^{-4}$ | indep.; widening CONDITIONAL quasi-RH |
| additive energy | signed energy $o(1/X)$ rel. | unsigned $O(1)$ rel., sharp restriction | sign cancellation absent | $O(X)$ alone; fallback with arcs | indep. unsigned; signed CIRCULAR |
| multilinear dispersion | level $1$, $\lambda$ coeff., $o(1/X)$ | level $\le66/107$-type, $(\log X)^{-A}$ error | level + accuracy + coeff. | fallback; hyp. $X^{1-\delta}\delta^{-4}$ | indep.; needed CIRCULAR/false arb. coeff. |
| spectral large sieve | $o(1/X)$ signed bound | DI bounds, $\theta\le7/64$, log-saving apps | sharp upper bound; $\delta<1$ | fallback | indep., insufficient |
| maximal/concentration | tail $o(1/X)$ at fixed $\delta$ | $o(1)$ rel. over log/shift averages | $\asymp X/\log X$ | fallback, Markov-sharp | EQUIVALENT-TO-MIN at needed strength |

## 14. Exhaustion verdict

No attack survives pricing. The twelve mechanisms fall into four
obstruction classes [assessment summarising §§1–12]:

1. **Accuracy class** (§§1,2,3,7,12): parity-breaking averaged
   technology exists and is genuinely independent of MIN, but only
   at relative $o(1)$ or $O(\log\log X/\log X)$. Needed is relative
   $o(1/X)$. Even the underlying conjectures (Chowla, Hardy–
   Littlewood) at their usual relative-$o(1)$ strength are a factor
   $X$ short. [OPEN]
2. **Wrong-sequence / wrong-average class** (§§4,6,8,11): genuine
   power savings exist for divisor, $\zeta$, Dirichlet-$L$ and
   automorphic objects — relative $X^{-\delta}$, $\delta<1$ — but
   $\lambda$-rough $a_m$ is not automorphic, the average is over
   characters/forms not over $N$, and $\delta<1$ permits
   $X^{1-\delta}$ exceptions in any case. Transfer is invalid;
   postulating the missing structure is CIRCULAR.
3. **Sharp-upper-bound class** (§§8,9,11): large sieve, additive
   energy/restriction, spectral large sieve are essentially optimal
   for arbitrary coefficients and bound absolute values; they control
   $\mu_2$-type or family-average quantities and cannot produce
   signed cancellation at relative $o(1/X)$. Signed versions restate
   the target: CIRCULAR.
4. **Level/squaring class** (§§5,10): Heath–Brown and dispersion
   reach level $<1$ with log-saving errors for factorable weights;
   MIN needs level $1$, parity coefficients, relative $o(1/X)$, and
   the $\sup$-route inside §5 is uniform deviation, i.e. MIN-strength.

Quantitative summary [PROVED arithmetic from cited bounds]: best
rigorous moderate-deviation exceptional count is
$E_\delta\ll_A X(\log X)^{-A}\delta^{-4}$ for each fixed $A$
(ineffective constants), i.e. $\mu_4^+\ll_A(\log X)^{-A}$ against
needed $o(1/X)$ — gap a full power of $X$ up to logs. Pintz
$X^{0.72}$ [PROVED lit.] bounds only the Goldbach zero subset.
Hypothetical conventional power savings relative $X^{-\delta}$,
$\delta<1$, from any single mechanism would still permit
$X^{1-\delta}\delta^{-4}\to\infty$ exceptions; the route needs
relative accuracy beyond a full power, at quasi-RH scale in
Siegel-zero scaling [MODEL]. Phase centring does not change any
verdict: it removes the sawtooth floor $\mu_4\sim X^{-4/3}$
[HEURISTIC] but adds a proved-centre requirement
$o(X^{-1/4})$ that no attack supplies; one-sided about $f_0$ avoids
the centre and fails at the same off-diagonal accuracy.

**Minimal missing lemma, unchanged** [OPEN]:
$\mu_4^+=o(1/M)$ on dyadic windows (phase-centred, or one-sided
about $f_0$). It implies MIN [PROVED], is strictly stronger than MIN
[MODEL], requires relative $o(1/X)$ quadruple prime–Liouville
correlation evaluation [PROVED scale], and no mechanism above —
individually or in any combination whose errors multiply to the
cited strengths — reaches it. Stop at obstruction. **MIN and
Goldbach remain unproved.**

## Sources

Internal: `fourth-moment.md`; `fourth-moment-theory.md` (expansion
§4, circle method §5, Siegel scaling §6.3, equivalence §7);
`fourth-moment-compute.md` (sawtooth, drift, empirical $\mu_4$);
`fourth-moment-lean.md` (Markov threshold, sharpness).
External (all web-searched 13 Dec 2026; 2026-dated exceptional-set
claims beyond Pintz treated as CLAIMED/CONDITIONAL and not used):
Matomäki–Radziwiłł–Tao averaged Chowla,
https://arxiv.org/abs/1503.05121 ; Tao logarithmically averaged
Chowla, https://arxiv.org/abs/1509.05422v2 ; Hardy–Littlewood–Chowla
on average, https://arxiv.org/html/2111.08912v3 ; higher uniformity
of $\lambda$, https://arxiv.org/pdf/2007.15644 ; Fourier uniformity
on average, https://arxiv.org/html/1812.01224v1 ;
Matomäki–Radziwiłł short intervals,
https://www.math.mcgill.ca/radziwill/ShorterIntervals.pdf?utm_source=chatgpt.com ;
Matomäki–Radziwiłł II, https://arxiv.org/html/2007.04290v1 ;
singular-series averages, https://arxiv.org/pdf/2210.09775 ;
shifted convolution of divisor functions,
https://arxiv.org/pdf/1506.02608 and
https://ar5iv.labs.arxiv.org/html/2509.07556 ; Young fourth moment
of Dirichlet $L$-functions, https://arxiv.org/pdf/math/0610335 ;
Motohashi identity survey, https://arxiv.org/pdf/1902.07042 ;
large sieve, https://arxiv.org/html/1105.1176v1 ; restriction in
primes, https://ramare-olivier.github.io/Maths/RestrictionTheory-IJM-06.pdf ;
additive energy of dense prime sets,
https://hal.science/hal-02572807v1/file/dense_primes_israel.pdf ;
dispersion / unbalanced convolutions, https://arxiv.org/pdf/1811.08672 ;
Kuznetsov + spectral large sieve in divisor correlations,
https://arxiv.org/pdf/1512.03278 ; primes in short intervals
variance, https://arxiv.org/pdf/math/0409258 ; Pintz exceptional
set $X^{0.72}$,
https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ;
prime exponential sums in short intervals,
https://arxiv.org/pdf/1902.04708 .
