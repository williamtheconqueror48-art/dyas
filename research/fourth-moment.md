# DYAS fourth-moment route — independent investigation

DYAS internal, 13 Dec 2026. Commissioned by Vansh: can the fourth-moment
route establish uniform exclusion of exceptional even integers
(MIN: $\mathscr L(N)\le-cW(N)$, all large even $N$) without assuming
Goldbach-strength cancellation? Spec: $f(N)=\mathscr L(N)/W(N)$,
$\mu_4(X)=$ average of $|f-\bar f_X|^4$ over even $N$ in dyadic $E_X$;
dyadic mean, diagonal/off-diagonal expansion, strongest unconditional
bound, equivalence question, alternatives, Lean implication; every step
classified PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / OPEN.
Detail files: `fourth-moment-theory.md`, `fourth-moment-compute.md`,
`fourth-moment-lean.md`, Lean `lean/FourthMoment.lean`.
**MIN NOT proved. Goldbach NOT proved. $\mu_4$ sufficient bound NOT
established.**

## Verdict

**The fourth-moment route does not currently establish uniform
exclusion, and the needed power saving encodes the pointwise problem
rather than circumventing it — with one precise qualification.**
Needed $\mu_4^+=o(1/M)$ on dyadic windows is [PROVED] strictly
stronger than MIN as a statement (implies $\sup(f-\bar f)=o(1)$;
MIN + mean + boundedness does not imply it, MODEL counterexamples),
averaged in form only. Its proof would require relative $o(1/x)$
evaluation of quadruple prime–Liouville correlations [PROVED scale];
provable today is $(\log x)^{-A}$ [DERIVABLE], best $x$-exponent $0$,
gap a full power of $x$. In Siegel-zero scaling even $\mu_4\ll x^{-\eta}$
is quasi-RH strength, needed $o(1/x)$ ↔ $\beta<3/4$ scale [MODEL].
Qualification: unlike pointwise MIN, $\mu_4$ is not blocked by the
per-$N$ parity twist as a global counterexample (twist $f\equiv+0.9152$
has $\mu_4\asymp1.56$, violating the bound), and averaged parity-breaking
technology exists (circle method, averaged Chowla) — but only at
log-saving accuracy. Whether averaged methods can reach power-saving
$\mu_4$ without pointwise parity input: [OPEN]. It is a genuinely
different mechanism from spectral, attacking through concentration;
the cancellation it needs is nevertheless Goldbach-strength in
consequence and quasi-RH-strength in scaling. Success criterion —
uniform exclusion without Goldbach-strength cancellation — **not met**.

## 1. Definitions and centring (correction to prior §1)

$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$f=\mathscr L/W$, $f_0=C_2(\ln2-1)=-C_2(1-\ln2)=-0.20257$ [HEURISTIC
limit]. Window $I$, $M$ evens, $\bar f_I$ window mean. Distinct moments
$\mu_4^{f_0},\mu_4^{\rm cent},\mu_{4,I}^+,\mu_4^+$ (one-sided about
$f_0$) defined in theory file §1 [PROVED algebra relations].
**Centring correction** [PROVED arithmetic from HEURISTIC drift
$\bar f-f_0\sim-0.709/\log x$]: two-sided $\mu_4(f-f_0)\sim0.25/\log^4x$,
so $\mu_4(f-f_0)\ll x^{-1-\eta}$ is heuristically **FALSE**. Viable:
window-centred $\mu_4^{\rm cent}$ (truth $\sim1.08\log^4x/x^2$
[HEURISTIC]) and one-sided $\mu_4^+$ about $f_0$ (truth super-Gaussian
small, drift helps [HEURISTIC]; compute: $\mu_4^+(f_0)=0$ exactly in all
blocks to $10^9$, no $N$ reaches $f_0$ [VERIFIED-TO-BOUND]).
**Sawtooth caveat** [VERIFIED-TO-BOUND + HEURISTIC]: local mean rises
within each $t=\lfloor N^{1/3}\rfloor$ interval, drops at $t^3$,
amplitude $\approx1.2/t$; phase-inclusive $\mu_4$ tends to
$\sim x^{-4/3}$, capping $\eta$ at $1/3$. Any fourth-moment argument
must centre at phase-dependent local mean $m(N)$, not $f_0$ or global
mean. Spec's $\mu_4(X)$ (dyadic-mean centred) inherits this: dyadic
window spans many phases, phase variance $\asymp x^{-4/3}$ dominates
Gaussian $\log^4x/x^2$ [HEURISTIC] — still $o(1/x)$, so sufficient
threshold unaffected, but $\eta>1/3$ impossible for that centring.

## 2. Dyadic mean

$\bar f_X\to-C_2(1-\ln2)$: ratio-of-sums
$\sum\mathscr L\sim(\ln2-1)x^2/(4\log^2x)$,
$\sum W\sim x^2/(4C_2\log^2x)$ [PROVED, prior DYAS, swapping sums+PNT,
$W$-normalisation explicit]; mean-of-ratio dyadic [DERIVABLE via
almost-all + boundedness]; short windows $H\gg x^{1/3+\varepsilon}$
[DERIVABLE, Perelli–Pintz adaptation]; $H\le x^{1/3}$ mean-of-ratio
[OPEN] (Grimmelt positivity only). One-sided $\mu_4^+$ about $f_0$
needs no mean input [PROVED].

## 3. Union arithmetic, sharp threshold

$\#\{d_I>\delta\}\le M\mu_{4,I}^+/\delta^4$,
$\sup d_I\le(M\mu_{4,I}^+)^{1/4}$ [PROVED, sharp MODEL].
$\mu_4^+=o(1/M)$ suffices (dyadic $o(1/x)$; $H=x^\theta$: $o(x^{-\theta})$);
$\ll x^{-1-\eta}$ sufficient not necessary [PROVED]. $\mu_2$ route FALSE
even at truth (leaves $\sim30\log^2x$ exceptions) [PROVED arithmetic
from HEURISTIC variance]; fourth moment first viable, at truth allowed
exceptions $\sim5400\log^4x/x\to0$. Higher moments: no gain [PROVED].

## 4. Expansion: diagonal / off-diagonal

Frozen-roughness model $a_m=\lambda(m)\mathbf1_{P^-(m)>x^{1/3}}$
[MODEL; exact $\rho_N$ strip error must be handled in real proof].
$\sum_N\mathscr L(N)^4$ over $(p_1,\dots,p_4)$ [PROVED identity in
model]: all-equal diagonal $\sum R\approx1.118MW$ [HEURISTIC main,
upper PROVED], normalised $\log^6x/x^3$ negligible; two-pair Wick
terms $\asymp\log^4x/x^2$ Gaussian scale [HEURISTIC]; triple/pair+singles
= two-point Chowla at shifts with prime conditions [PROVED
identification, OPEN pointwise]; distinct indices = HL prime-quadruplet
+ four-point Chowla [PROVED identification, OPEN pointwise]. Centring
cancellation: five terms $\asymp MW^4$ must cancel to $o(MW^4/x)$ —
relative $o(1/x)$ accuracy in quadruple correlations [PROVED scale];
major arcs deliver $(\log x)^{-A}$ [DERIVABLE]. Averaged Chowla breaks
parity at $o(1)$ relative accuracy, not $o(1/x)$ [PROVED scale].

## 5. Circle method, additive energy, known bounds

Parseval $\int|S|^4=\sum_NR_\Lambda(N)^2$ is additive energy / $\mu_2$-type,
**not** $\sum|E(N)|^4$ (8-variable correlation, triple Fourier integral)
[PROVED identification]; Hausdorff–Young loses $\sqrt x$ [PROVED
scaling]; $\sup^2\mu_2$ interpolation best current route [DERIVABLE].
Provable $\mu_2,\mu_4\ll_A(\log x)^{-A}$ any fixed $A$ [DERIVABLE,
Vinogradov–Vaughan minor-arc sup + Parseval]; best $x$-exponent $0$;
no power-saving $\mu_2/\mu_4$ known [OPEN]; $\mu_2\ll x^{-1-\eta}$
heuristically FALSE. Exceptional-set power savings (Montgomery–Vaughan
$x^{1-\delta}$, Pintz $x^{0.72}$ [PROVED lit.]; Zhao $x^{0.70}$ CLAIMED
not used) bound zero set only, moderate deviations untouched [PROVED
distinction]. GRH: $E(x)\ll x^{1/2}\log^3x$ [CONDITIONAL], still no
power $\mu_4$ by known arguments [assessment]. Restriction/large-sieve
$L^4$, Dirichlet-$L$ fourth moments feed exceptional sets, not $\mu_4$
[assessment, citations theory §5].

## 6. Equivalence and BL4

Needed $\mu_4$ ⇒ MIN [PROVED]; converse FALSE [MODEL]; strictly
stronger than MIN, implies uniform convergence [PROVED]. Not
equivalent-strength; averaged form, parity-breaking content necessary.
BL4 $\sum|R_\Lambda-\mathfrak S N|^4=o(X^4)$ ⟺ normalised
$\mu_4^G=o(1/X)$ same sharp threshold [PROVED scaling]; BL4 ⇒ uniform
HL ⇒ Goldbach, not MIN; DYAS $\mu_4$ ⇒ MIN ⇒ quantitative Goldbach,
not BL4; transfer needs companion moment via $L^4$ triangle [PROVED
algebra]. BL4 centring drift-free (Λ-weights); unweighted analogue
inherits drift obstruction [HEURISTIC].

## 7. Alternatives

Window optimisation formal optimum $\theta\downarrow1/3$, gap still
$x^{1/3}/(\log x)^A$ [PROVED arithmetic]; smoothing/weights buy log
factors only [PROVED implications]; additive energy controls $\mu_2$
not $\mu_4$ [PROVED]; spectral correlations: Motohashi-type fourth
moments are for $\zeta$/Dirichlet $L$, $\lambda$ not Hecke sequence,
no identity for $\sum|E|^4$ [assessment]; higher moments no gain;
chaining cannot manufacture power [PROVED, MODEL].

## 8. Compute

Contiguous 50,000-even blocks at $10^6,10^7,10^8,10^9$ (+3 supplementary
per scale, 800,000 block-evens), FFT convolution, identity exact all
rows, 208 direct checks [VERIFIED-TO-BOUND]. Within-block pooled
$\mu_4$: $4.11\times10^{-8},7.85\times10^{-10},1.70\times10^{-11},
3.76\times10^{-13}$; exponents $-1.75,-1.67,-1.66$ vs
$\log^4x/x^2$ prediction; $C_4=\mu_4x^2/\log^4x$ $1.14\to1.87$ rising
[HEURISTIC approach from below]. $\mu_4x$: $0.044\to0.000350$,
$\eta_{\rm eff}$ $0.23\to0.38$. Kurtosis $3.25\to3.66$, right tail
thinner than Gaussian, skew $\to-0.39$. Sawtooth phase effect §1.

## 9. Lean

`lean/FourthMoment.lean` 520 lines, 30 theorems, core Lean 4.36,
exit 0, standard axioms only [PROVED]: Markov counting
$\#\{e_i>\delta\}\delta^4\le\sum(e_i)_+^4$; sum $<\delta^4$ ⇒ no
exception; window MIN implication $\mu_4^+<(m-c)^4/M$ ⇒ all
$f_i\le-c$; sharpness; $\mu_2$ finite shadow. Analytic estimate
remains OPEN hypothesis, stated in file.

## 10. Final classification

| step | status |
|---|---|
| $\mu_4^+=o(1/M)$ ⇒ MIN | PROVED (+Lean) |
| dyadic mean ratio-of-sums | PROVED; mean-of-ratio DERIVABLE |
| diagonal constants | HEURISTIC main, upper PROVED |
| off-diagonal identification Chowla/HL | PROVED identification, OPEN pointwise |
| provable $\mu_4\ll_A(\log x)^{-A}$ | DERIVABLE |
| power-saving $\mu_4$ | OPEN; gap full power $x$ |
| two-sided $\mu_4(f-f_0)\ll x^{-1-\eta}$ | FALSE heuristically (drift) |
| needed $\mu_4$ vs MIN | strictly stronger [PROVED+MODEL] |
| quasi-RH scaling | MODEL |
| empirical $\mu_4$ scaling to $10^9$ | VERIFIED-TO-BOUND |

**Distinction resolved:** the fourth-moment route is a genuinely
different mechanism (concentration vs spectral/pointwise), and its
target is averaged in form, not twist-blocked as a statement. But the
power saving required encodes the pointwise problem: it implies MIN
with uniform convergence, demands relative $o(1/x)$ quadruple-correlation
cancellation, and sits at quasi-RH strength in Siegel scaling. No
genuinely independent parity cancellation at the needed accuracy is
known from averaged technology. Minimal missing lemma:
$\mu_4^+=o(1/M)$ dyadic (phase-centred), OPEN. MIN/Goldbach unproved.
