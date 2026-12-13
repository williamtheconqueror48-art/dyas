# DYAS fourth-moment route — exhausted

Internal, 13 Dec 2026. Spec: exhaust fourth-moment route to MIN
($\exists c>0,N_0$: all even $N\ge N_0$, $\mathscr L(N)\le-cW(N)$),
$f=\mathscr L/W$, dyadic $E_X$, three centrings separate, complete
expansion, off-diagonal attack, logical audit, Lean. Detail:
`fourth-moment-exhausted-theory.md` (853 lines),
`fourth-moment-exhausted-attack.md` (743),
`fourth-moment-exhausted-lean.md`, `lean/FourthMomentExhausted.lean`.
**MIN NOT proved. Goldbach NOT proved. $\mu_4^+=o(1/M_X)$ NOT
established. Stopped at exact obstruction.**

## Verdict (H)

**Equivalent to the original obstruction in proof requirements;
mechanism genuinely different, accuracy required is pointwise.**
Needed phase/one-sided $\mu_4^+=o(1/M_X)$ requires quadruple
prime–Liouville correlations to relative accuracy $o(1/X)$
[PROVED scale]; conventional power saving $X^{-\delta}$, $\delta<1$,
permits $\asymp X^{1-\delta}$ exceptions, insufficient by design
[PROVED arithmetic]. Best unconditional $\mu_4^+\ll_A(\log X)^{-A}$
[DERIVABLE], gap a full power of $X$. All 12 attacks exhausted:
averaged Chowla/HL/MR technology relative $o(1)$ or
$O(\log\log X/\log X)$, factor $\asymp X$ short even assuming
Chowla/HL at usual strength [OPEN]; spectral/shifted-convolution
power savings for wrong sequence/average, $\lambda$-rough $a_m$ not
automorphic, transfer invalid/CIRCULAR; Heath–Brown/dispersion level
$<1$, log errors; additive energy wrong moment [PROVED];
maximal/concentration at needed tail EQUIVALENT-TO-MIN.

## A. Complete expanded formula

Per $N$, $R$ rough count, $\mathscr L$ Liouville sum [all PROVED]:
$T_4=R$; $T_{3+1}=4(\mathscr L^2-R)$; $T_{2+2}=3(R^2-R)$;
$T_{2+1+1}=6(R-2)(\mathscr L^2-R)$;
$T_{1+1+1+1}=\mathscr L^4-6\mathscr L^2R+3R^2+8\mathscr L^2-6R$.
Block-parity sign rule: even block $\rho\ge0$, odd block
$\rho\lambda$, signs preserved [PROVED]. Summed over $N$: exact
correlation form per config in theory file.

## B. Diagonal contribution

$T_{2+2}\approx1.151\log^4x/x^2$, $T_{3+1}\approx0.0504\log^4x/x^2$,
$T_4\approx0.225\log^6x/x^3$ normalised [HEURISTIC mains, PROVED
$O(\cdot)$]; small configs $O(W^2)=o(W^4/x)$ negligible at threshold
[PROVED].

## C. Off-diagonal correlations

$3{+}1$, $2{+}1{+}1$: two-point Chowla + prime pair/triple
conditions; distinct: four-point Chowla + prime quadruplet, shifts
$\asymp x$ [PROVED identification, OPEN pointwise]. Absolute values
destroy cancellation: distinct factor $\approx928$ at $W^4$ level,
$2{+}1{+}1$ $\approx30$ [HEURISTIC quantification]. Difficulty:
$W^4$ cancellation distinct-vs-centring relative $o(1/x)$, $W^3$
cancellation relative $o(1/\log^2x)$ [PROVED scale].

## D. Strongest unconditional estimates

$\mu_4^+\ll_A(\log X)^{-A}$ [DERIVABLE]; exceptions
$\#\{f>-c\}\le M\mu_4^+/\delta^4$ [PROVED] giving
$O_A(X(\log X)^{-A}\delta^{-4})$ moderate-deviation exceptions,
almost-all MIN only. Pintz $X^{0.72}$ bounds Goldbach zero subset
only [PROVED distinction]. Hypothetical $X^{-\eta}$:
$O(X^{1-\eta}/\delta^4)$ exceptions, still not zero.

## E. Precise remaining error term

Relative $o(1/X)$ evaluation of quadruple prime–Liouville
correlations after centring cancellation; equivalently
$\mu_4^+(f_0)=o(1/M)$ dyadic, $f_0=C_2(\ln2-1)=-0.20257$ [OPEN].

## F. Power saving without MIN-equivalent cancellation?

No, within current technology [assessment, attacks itemised].
Needed bound strictly stronger than MIN [PROVED+MODEL], implies
uniform convergence; proof requires parity-sensitive cancellation
at accuracy no averaged method reaches. Centrings: (B) one-sided
$\mu_4^+(f_0)=o(1/M)\Rightarrow$ MIN, no mean input, weakest
sufficient [PROVED]; two-sided about $f_0$ heuristically FALSE
(drift). (A) dyadic-mean + mean bounded away $\Rightarrow$ MIN
[PROVED implication]; ratio-of-sums mean $\to f_0$ [PROVED],
mean-of-ratio dyadic/$H\gg x^{1/3+\varepsilon}$ [DERIVABLE],
$H\le x^{1/3}$ [OPEN]; sawtooth floor $\asymp x^{-4/3}$ caps
$\eta\le1/3$ [HEURISTIC]. Sawtooth: $df/d\alpha=-2.9707$ at
$\alpha=1/3$, rise $\approx0.990/t$, drop at $t^3$ [HEURISTIC,
compute-matched]. (C) empirical-bin phase centring valid
implication, bin means bounded away [DERIVABLE]; explicit-formula
two-sided heuristically false, mean accuracy $o(x^{-1/4})$ needed;
$m(N)=f(N)$ CIRCULAR/EQUIVALENT-TO-MIN.

## G. Lean

`lean/FourthMomentExhausted.lean`: 1,912 lines, 114 theorems, 39
definitions, core Lean 4.36, self-contained, parent re-verified
exit 0, grep sorry = 0. Axiom audit 44 headline theorems: only
propext, Classical.choice, Quot.sound. Formalised: exact expansions,
15 equality patterns grouped $4+(3{+}1)+(2{+}2)+(2{+}1{+}1)+
(1{+}1{+}1{+}1)$, diagonal/off-diagonal identity, correlation
identity, centring inequalities, Markov exceptional counting,
moment bound $\Rightarrow$ finite MIN $\Rightarrow$ quantitative
Goldbach, sharpness, MIN $\not\Rightarrow$ $\mu_4$ bound.
Analytic estimate explicit hypothesis only
(`AnalyticMu4Hypothesis`), never asserted [OPEN].

## Logical audit summary

| step | label |
|---|---|
| $\mu_4^+(f_0)=o(1/M)\Rightarrow$ MIN | PROVED (+Lean) |
| expansion/diagonal identities | PROVED; constants HEURISTIC mains |
| dyadic mean ratio-of-sums | PROVED; mean-of-ratio DERIVABLE |
| provable $\mu_4^+\ll_A(\log X)^{-A}$ | DERIVABLE |
| off-diagonal identification | PROVED; evaluation OPEN |
| needed $\mu_4^+=o(1/M)$ | OPEN, strictly stronger than MIN |
| two-sided $\mu_4(f_0)$ power saving | HEURISTIC false (drift) |
| maximal/concentration needed tail | EQUIVALENT-TO-MIN |
| automorphic transfer for $\lambda$-rough | CIRCULAR if postulated |
| empirical scaling to $10^9$ | VERIFIED-TO-BOUND, not proof |

Success criterion not met. Exact obstruction: relative $o(1/X)$
quadruple prime–Liouville correlation cancellation, uniform dyadic,
one-sided. Route exhausted; do not manufacture proof.
