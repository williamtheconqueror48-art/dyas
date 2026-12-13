# DYAS fourth moment — finite moment-to-pointwise implication in Lean

13 Dec 2026. **Finite implication PROVED (kernel-checked). The analytic
estimate is NOT proved:** normalised $\mu_4\ll x^{-1-\eta}$ on a dyadic
window and the window mean bound remain **OPEN** hypotheses
(`objective-variation-band.md` §1.4); MIN and Goldbach are untouched.
File: `lean/FourthMoment.lean` (520 lines, 30 theorems, core Lean 4.36,
no Mathlib, rationals throughout, same standalone convention as
`MinimumTheorem.lean`).

Notation: finite list $e_i\in\mathbb Q$, $(e)_+=\max(e,0)$; window
$f_i=\mathscr L(N_i)/W(N_i)$, $M$ points, centre $\mu$ with $\mu\le-m$,
target $f_i\le-c$, gap $\delta=m-c>0$, deviations $e_i=f_i-\mu$,
$\mu_4^+=\frac1M\sum_i(e_i)_+^4$.

## Theorems proved

1. **Markov/union bound** (`markov4_gt`, also `markov4_ge`, `markov2_gt`):
   for $\delta>0$,
   $\#\{i:e_i>\delta\}\cdot\delta^4\le\sum_i(e_i)_+^4$.
   Proved via a generic counting lemma (`countGt_mul_le_sumRat_map`):
   nonnegative terms, each exception costing $\ge t$, give
   $\#\text{exceptions}\cdot t\le\sum g(e_i)$; the exponent enters only
   through the cost $t=\delta^4$ (resp. $\delta^2$).
2. **Below one-exception threshold** (`no_exception_of_sumPos4_lt`,
   `countGt_eq_zero_of_sumPos4_lt`): $\sum_i(e_i)_+^4<\delta^4$
   $\Rightarrow$ no $e_i>\delta$, exception count exactly $0$.
   Stronger form also proved (`no_exception_of_sumPos4_le`):
   $\le\delta^4$ already suffices, since one strict exception costs
   strictly more than $\delta^4$ (strict monotonicity of $x^4$ on
   $[0,\infty)$, by factorisation).
3. **Window / finite MIN implication** (`window_exception_count_mul_le`,
   `window_exception_count_mul_le_normalized`,
   `window_all_le_of_mu4_le`, `window_all_le_of_mu4plus_lt`):
   an exception $f_i>-c$ forces deviation $f_i-\mu>m-c$, hence
   $$\#\{i:f_i>-c\}\cdot(m-c)^4\le\sum_i(f_i-\mu)_+^4
     =M\mu_4^+,$$
   i.e. exceptions $\le M\mu_4^+/(m-c)^4$, and
   $\mu_4^+<(m-c)^4/M$ (plus $\mu\le-m$) $\Rightarrow$ $f_i\le-c$ for
   every point of the window. The mean hypothesis
   $M\mu=\sum f_i$ is carried to identify $\mu$ as the window mean;
   the proof uses only $\mu\le-m$, so $\mu=f_0$ with $f_0\le-m$
   (the centring in the analytic notes) is covered by the same theorem.
   Explicit threshold: normalised $\mu_4^+$ must beat $(m-c)^4/M$ —
   on a dyadic window this is exactly the OPEN $\mu_4\ll x^{-1-\eta}$
   input, here a hypothesis, never a conclusion.
4. **Sharpness + $\mu_2$ finite shadow** (`markov4_ge_sharp`,
   `markov4_gt_near_sharp`, `mu2_bound_does_not_exclude_exception`,
   `mu2_mu4_scale_shadow`):
   - Constant $1$ is optimal: entries exactly at $\delta$ saturate
     the non-strict bound; one entry at $\delta+\varepsilon$ is one
     exception costing exactly $(\delta+\varepsilon)^4$.
   - Realisable window $f=[0,-2,-2,-2]$, mean $-3/2\le-m$ ($m=1$),
     $c=1/2$, $\delta=1/2$: normalised $\mu_2^+=9/16$ ($O(1)$,
     log-saving shape) yet $f=0>-c$ is an exception; pointwise
     threshold would be $\mu_2^+<\delta^2/M=1/16$ (example: $9\times$
     above). Its $\mu_4^+=81/64$ is likewise far above
     $\delta^4/M=1/64$ — no contradiction with (3).
   - Scale separation at toy size ($\delta=1/10$, $M=100$, abstract
     $e$-lists): typical deviations $1/32$ give $\mu_2$ sum
     $25/256\approx9.8\,\delta^2$, $\mu_4$ sum
     $25/262144<\delta^4$, no exception; replacing one entry by a
     spike $1/5$ creates an exception, $\mu_2$ sum stays within
     $2\times$ of the no-spike value, $\mu_4$ sum jumps above
     $10\,\delta^4$. MODEL illustration only.
   - Honest reading: the $\mu_2$ implication itself is equally valid
     below its threshold $\delta^2/M$ (`markov2_gt`); $\mu_2$
     insufficiency is a matter of scale at heuristic truth
     ($\mu_2$ sum $\gg\delta^2$, $\mu_4$ sum $\ll\delta^4$,
     `objective-variation-band.md` §1.4) — heuristic/OPEN input,
     not formalised here.

## Build verification

```sh
cd ~/workspace/dyas/research/lean
~/.elan/bin/lean FourthMoment.lean   # Lean 4.36.0
```

Exit 0, no warnings; only output is the `#print axioms` audit.
All 13 headline theorems depend only on the standard axioms
`propext`, `Classical.choice`, `Quot.sound`. The words
`sorry`/`admit`/`native_decide` occur nowhere in the file.
