# DYAS fourth moment, exhausted — finite/rational formalisation in Lean

13 Dec 2026. **Finite algebra and implications PROVED (kernel-checked).
The analytic estimate is NOT proved:** normalised $\mu_4^+=o(1/M)$ on
dyadic windows (in the notes $\mu_4\ll x^{-1-\eta}$,
`fourth-moment-theory.md` §3) remains an **OPEN** hypothesis, carried
below only as an explicit parameter (`Mu4Bound`,
`AnalyticMu4Hypothesis`, `PhaseMu4Hypothesis`). MIN and Goldbach are
untouched; only the implication *from* such a bound is proved.

File: `lean/FourthMomentExhausted.lean` (1,912 lines, 114 theorems,
39 definitions, core Lean 4.36, no Mathlib, rationals throughout,
self-contained — does not import `FourthMoment.lean` /
`MinimumTheorem.lean`, whose Markov/window core it re-derives in
indexed form and extends).

Notation: window `Ns` (list of indices $N$), $f(N)$ the normalised
quantity ($\mathscr L(N)/W(N)$ in the notes), constant centre $\mu$
(window mean or $f_0$), phase centre $m(N)$, $M=|Ns|$, target
$f\le-c$, located centre $\mu\le-m$, gap $\delta=m-c>0$. Sums are
unnormalised unless stated; $(e)_+=\max(e,0)$.

## What is proved, by section

### §3 Exact expansions of the centred fourth moment
- `centred4_expansion_raw`: $\sum_N(f-\mu)^4
  =S_4-4\mu S_3+6\mu^2S_2-4\mu^3S_1+M\mu^4$, $S_k=\sum f^k$ —
  the five-term identity whose cancellation is the analytic difficulty.
- `centred4_expansion_mean` ($M\mu=S_1$): $-3M\mu^4$ form;
  `centred1_eq_zero_of_mean`.
- `centred4_shift` / `centred4_shift_mean`: centre-shift form with
  $t=\mu-a$: $\sum(f-a)^4=C_4+4tC_3+6t^2C_2+4t^3C_1+Mt^4$
  ($C_1$ term drops at the mean) — unnormalised form of the
  $\mu_4^{f_0}$ vs $\mu_4^{\rm cent}$ relation, drift term $Mt^4$
  explicit.
- `phase4_expansion`: phase-centre expansion in cross terms
  $\sum(f-\mu)^3d$, $\sum(f-\mu)^2d^2$, $\sum(f-\mu)d^3$, $\sum d^4$,
  $d(N)=m(N)-\mu$.

### §4 Quadruple sums and equality patterns
- `quadProdSum_eq_pow4`: $(\sum_p u_p)^4
  =\sum_{p_1,p_2,p_3,p_4}u_{p_1}u_{p_2}u_{p_3}u_{p_4}$.
- All 15 equality patterns of $\{1,2,3,4\}$ defined (`pat4`,
  `pat123`…, `pat12_34`…, `pat12`…, `pat1111`) with decidability
  instances; `pattern_partition_pointwise` (each quadruple in exactly
  one pattern, by the six pairwise-equality cases) and
  `quadSumFun_eq_pattern_sum` for an arbitrary summand $F$.
- `quadSumFun_eq_shape_sum`: grouped $4+(3{+}1)+(2{+}2)+(2{+}1{+}1)
  +(1{+}1{+}1{+}1)$ (`diagQuad`, `tripleQuad`, `twoPairQuad`,
  `pairQuad`, `distinctQuad`); `quadSumFun_eq_diag_add_offDiag`:
  diagonal/off-diagonal split definitions + identity.
- `diagQuad_eq_sum` (duplicate-free index list):
  diagonal $=\sum_p F(p,p,p,p)$; `diagQuad_prod_eq`:
  $=\sum_p u_p^4$.
- `pat12_34_eq_double_sum` and Wick evaluation `pat12_34_prod_eq`:
  $\sum_{p_1=p_2\ne p_3=p_4}u_{p_1}u_{p_2}u_{p_3}u_{p_4}
  =(\sum_p u_p^2)^2-\sum_p u_p^4$.
- `correlation_expansion`: $\sum_N(\sum_p A_{Np})^4
  =\sum_{p_1..p_4}\sum_N\prod_i A_{Np_i}$ (exact finite Fubini,
  `sumOver_swap`); `correlation_shape_decomposition`,
  `correlation_diag_eq` ($=\sum_p\sum_N A_{Np}^4$),
  `centred_correlation_expansion` (centred convolution moment =
  quadruple sum minus centring terms).

### §5 Centring inequalities
- `oneSided4_le_centred4`: $\sum(f-\mu)_+^4\le\sum(f-\mu)^4$;
  `centred4_eq_pos_add_neg`: two-sided = positive + negative parts.
- `oneSided4_antitone_centre`: raising the centre shrinks the
  one-sided moment; phase forms `phaseOneSided4_le_of_centre_le`,
  `oneSided4_le_phase_of_centre_le` (phase centres above a constant
  centre only help the one-sided bound).
- `centred4_no_centre_monotonicity`: two-sided moments have no centre
  monotonicity (one-point counterexamples both directions).
- `drift_shadow`: constant window at $a-t$, $t>0$: two-sided moment
  about $a$ is exactly $Mt^4$, one-sided exactly $0$, both about the
  true mean $0$ — finite form of the centring correction (drift
  kills two-sided $\mu_4$ about $f_0$, harmless one-sided).
- `centred4_le_sup_sq_mul_centred2` (and one-sided): interpolation
  $\mu_4\le(\sup{\rm dev})^2\mu_2$ finite form.
- `centred2_sq_le_length_mul_centred4` (and one-sided):
  $(\sum e^2)^2\le M\sum e^4$, i.e. normalised $\mu_2^2\le\mu_4$,
  via the variance identity (`sq_sum_le_length_mul_sum_sq`).
- `term_pos4_le_oneSided4`: $(f_N-\mu)_+^4\le M\mu_4^+$ (sup form,
  no roots).

### §6 Exceptional-set counting
- `countWhere` infrastructure: nonnegativity, $\le M$,
  `countWhere_or_le` (union bound), `countWhere_add_complement`
  ($\#P+\#\neg P=M$), `countGt_antitone` (threshold monotonicity),
  `one_le_countWhere_of_mem`.
- `countWhere_mul_le_sumOver`: generic Markov — nonnegative terms,
  each exception costing $\ge t$, give $\#\{\text{exc}\}\cdot t\le\sum g$.
- Instances: `markov4_oneSided`, `markov4_twoSided`, `markov4_phase`,
  `markov4_oneSided_ge` (non-strict), `count_exceptions_le_div`
  ($\#\text{exc}\le M\mu_4^+/\delta^4$).
- `no_exception_of_oneSided4_le`: $\sum(f-\mu)_+^4\le\delta^4$ already
  excludes every strict exception (one exception costs $>\delta^4$);
  counting form `count_exceptions_eq_zero_of_oneSided4_le`; phase form.
- `window_exception_count_mul_le` / `_phase`:
  $\#\{f>-c\}\cdot(m-c)^4\le\sum(f-\mu)_+^4$ (resp. phase moment,
  centres located pointwise; no mean input needed).

### §7 Moment bound ⇒ finite MIN ⇒ quantitative Goldbach
- Hypothesis definitions only: `Mu4Bound`, `PhaseMu4Bound`,
  `Mu4BoundTwoSided`, `AnalyticMu4Hypothesis window f mu B`
  ($\forall i$, bound on `window i`), `PhaseMu4Hypothesis`.
  None is asserted anywhere.
- `min_finite_of_mu4Bound`: bound at threshold $(m-c)^4$ + located
  centre $\Rightarrow f_N\le-c$ on the whole window. Phase,
  two-sided, mean-centred, and normalised
  (`min_finite_of_mu4plusNorm_lt`: $\mu_4^+<(m-c)^4/M$) forms.
- `min_at_implies_quantitative_goldbach`: $f=L/W\le-c$, $L=S-G$,
  $S\ge0$, $W>0$ $\Rightarrow cW\le G-S$ and $cW\le G$;
  abstract variant `min_at_implies_G_ge_of_G_ge_neg_L` ($G\ge-L$
  alone suffices for $cW\le G$); `min_at_implies_G_pos`.
- Master implications `mu4Bound_implies_quantitative_goldbach_window`,
  `phaseMu4Bound_implies_quantitative_goldbach_window`, and
  window-family conditional theorems
  `analytic_hypothesis_implies_min`, `phase_hypothesis_implies_min`,
  `analytic_hypothesis_implies_quantitative_goldbach` — hypothesis
  parameter in, conclusion out; the hypothesis is the OPEN analytic
  content.
- `min_does_not_imply_mu4Bound`: converse fails — constant
  $f\equiv-c$ satisfies pointwise MIN yet its moment sum is
  $M(m-c)^4>(m-c)^4$ for $M\ge2$; needed $\mu_4$ is strictly
  stronger than MIN (finite shadow).
- `threshold_sharp_spike`: one spike at $\delta+\varepsilon$ costs
  exactly $(\delta+\varepsilon)^4$; threshold constant sharp.

## Build verification

```sh
cd ~/workspace/dyas/research/lean
~/.elan/bin/lean FourthMomentExhausted.lean   # Lean 4.36.0
```

Exit 0, no errors, no warnings; only output is the `#print axioms`
audit (44 headline theorems). Every audited theorem depends only on
the standard axioms `propext`, `Classical.choice`, `Quot.sound` —
no `sorryAx`. The forbidden proof shortcuts occur nowhere in the
file (grep-verified). Compile time ≈10s.

## Honest scope

Everything above is finite rational algebra: expansions, pattern
decomposition, comparisons, counting, and the conditional
implication chain. The file does **not** estimate any correlation
sum, does not bound $\mu_4^+$ for the actual $f$, and does not prove
MIN or Goldbach. The gap between the hypothesis
(`AnalyticMu4Hypothesis` at threshold) and known results is exactly
the gap recorded in `fourth-moment-theory.md`: needed
$\mu_4^+=o(1/M)$, provable $(\log x)^{-A}$, truth heuristically
$\log^4x/x^2$ centred — a full power of $x$ in relative accuracy of
quadruple prime–Liouville correlations.
