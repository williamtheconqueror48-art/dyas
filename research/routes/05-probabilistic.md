# Route 5 — Probabilistic / Cramér-model refinements for binary Goldbach

**Status: INTERNAL research note. Not a proof. Nothing here upgrades a model
prediction to a theorem about the primes.**

Labels used throughout: **[PROVED]** (theorem in the literature, or proved
here for a *model*), **[MODEL]** (true of a random set, heuristic for primes),
**[CONJECTURED]**, **[VERIFIED-TO-BOUND]** (DYAS finite computation),
**[BARRIER]** (structural reason a method cannot close the gap as stated),
**[OPEN]**.

Notation. For even $N$, $r(N)$ counts unordered prime pairs $p\le q$, $p+q=N$;
$R(N)=\sum_{p+q=N}(\log p)(\log q)$ is the weighted count. The
Hardy–Littlewood prediction is $R(N)\sim \mathfrak S(N)N$ and
$r(N)\sim \tfrac{\mathfrak S(N)}2 N/(\log N)^2$, where the singular series
$\mathfrak S(N)=2C_2\prod_{p\mid N,\,p>2}\frac{p-1}{p-2}$,
$C_2=0.6601618\ldots$ **[CONJECTURED]** pointwise; see §4 for what is proved
on average.

## 1. The Cramér model and what it predicts for Goldbach

Cramér (1936) modelled the primes by independent Bernoulli variables
$X_n$, $\Pr(X_n=1)=1/\log n$ **[MODEL]**. The random set
$\mathcal C=\{n:X_n=1\}$ reproduces $\pi(x)\sim\mathrm{li}(x)$, typical gaps
$\sim\log p$, and maximal gaps $\sim(\log x)^2$ almost surely; Cramér
conjectured the same limsup constant $1$ for real primes
([Ford, lecture slides](https://www.ford126.web.illinois.edu/montreal_talk1_primegaps.pdf);
[overview](https://en.wikipedia.org/wiki/Cram%C3%A9r%27s_conjecture)).

For Goldbach the model computation is elementary and worth stating exactly,
because its strength is also its weakness. Fix even $N$. The $\approx N/2$
candidate pairs $(m,N-m)$ are (in the model, up to the diagonal) independent
with success probability $\approx 1/(\log N)^2$ each, so the representation
count is approximately Poisson/binomial with mean
$\mu_N\asymp N/(\log N)^2\to\infty$, and
$\Pr(r_{\mathcal C}(N)=0)\approx \exp(-cN/(\log N)^2)$ **[PROVED for the
model, by Chernoff/Borel–Cantelli]**. This is summable over $N$, so a
Cramér-random set satisfies Goldbach for all large $N$ almost surely, with
enormous margin: at $N=10^6$ the model failure probability is already
$\approx 10^{-1500}$ (§6). The model therefore predicts binary Goldbach is
not a borderline statement but a *very* safe one — failure would require a
fluctuation of size $\mu_N$ against a standard deviation of size
$\sqrt{\mu_N}$, i.e. a $\sqrt{\mu_N}\approx\sqrt N/\log N$ sigma event.
**[BARRIER]** None of this is evidence *in the proof-theoretic sense*: the
primes are one deterministic set, not a draw from $\mathcal C$, and every
step above used independence that the primes do not have.

## 2. Where the naive model is provably wrong: singular series, Granville, Maier

The naive model is equidistributed modulo every prime $p$; real primes
$>p$ avoid the class $0\bmod p$ entirely. Banks–Ford–Tao stress this is the
model's "most dramatic" weakness: it predicts prime $k$-tuples for *every*
finite pattern $\mathcal H$, including inadmissible ones like $\{0,1,2\}$,
with the wrong constant in admissible cases
([Banks–Ford–Tao, *Inventiones* 2023](https://link.springer.com/article/10.1007/s00222-023-01199-0);
[preprint PDF](https://www.ford126.web.illinois.edu/wwwpapers/gaps-model.pdf)).
For Goldbach this defect is exactly the singular series: naive Cramér
predicts mean $\approx \tfrac12 N/(\log N)^2$ for every even $N$, but the
correct prediction carries $\mathfrak S(N)$, which is $\ge 2C_2\approx1.32$,
doubles when $3\mid N$ (factor $\frac{3-1}{3-2}=2$), and grows like
$\prod_{p\mid N}(1+\frac1{p-2})$ for highly composite $N$. DYAS measures
this directly (§6): the comet's bands are $\mathfrak S(N)$, not noise.

**Granville's refinement (1995)** repairs the local bias: first sieve out
multiples of small primes $p\le z$, then toss coins only on survivors, with
probability inflated by the reciprocal survivor density so the mean still
matches $\mathrm{li}(x)$ **[MODEL]**. The singular series then re-emerges
automatically, twin primes get the right constant $2C_2$, and the maximal-gap
prediction changes: $\limsup g_n/(\log p_n)^2\ge 2e^{-\gamma}\approx1.1229$,
contradicting Cramér's constant $1$ — Granville's refinement is now widely
believed to show Cramér's conjecture as originally stated is *false*
([overview](https://en.wikipedia.org/wiki/Cram%C3%A9r%27s_conjecture);
[Soundararajan's lectures](https://ia800708.us.archive.org/18/items/arxiv-math0606408/math0606408.pdf)).
Lesson for Goldbach: any probabilistic argument that does not build in
$\mathfrak S(N)$ is wrong at the level of constants, and constants are
exactly what a pointwise lower bound $r(N)>0$ would need control of —
although here $\mathfrak S(N)\ge2C_2>0$ helps: the local factors never
suppress the mean towards zero for even $N$. (For odd $N$ they do:
$\mathfrak S(N)=0$, correctly.)

**Maier's theorem (1985)** shows the failure is not only about constants.
For any $A>1$ there are arbitrarily large $x$ with
$\pi(x+(\log x)^A)-\pi(x)$ exceeding $(1+\delta_A)(\log x)^{A-1}$, and
others below $(1-\delta_A)(\log x)^{A-1}$ **[PROVED]**, whereas Cramér
predicts Poisson fluctuations of relative size $(\log x)^{-(A-1)/2}\to0$.
The proof is the **Maier matrix**: rows are short intervals
$Qx_1+j$ ($1\le j\le y^C$, $Q=\prod_{p<y}p$ a primorial), columns are
arithmetic progressions mod $Q$; counting primes by columns via PNT in
progressions, then averaging over rows, forces some rows to be prime-rich
and others prime-poor, because the density of integers coprime to $Q$ in a
short interval oscillates (Buchstab function)
([Thorne, *Maier matrices beyond $\mathbb Z$*](https://people.math.sc.edu/thornef/survey.pdf);
[Granville–Soundararajan, uncertainty principle](https://archive.org/download/arxiv-math0406018/math0406018.pdf)).
Montgomery–Soundararajan similarly show Cramér's variance prediction for
$\psi(x+H)-\psi(x)$ is wrong for $H$ a power of $x$: variance
$\sim H\log(N/H)$, not $H\log N$ **[PROVED under Hardy–Littlewood-type
input / conjectured in general]**
([arXiv:math/0409258](https://arxiv.org/pdf/math/0409258)).
**[BARRIER]** A model can be right about means, wrong about variances, and
wrong about extremes simultaneously. Goldbach needs an extreme (the
minimum of $r(N)$ over all even $N$), which is precisely the statistic
models handle worst.

**Prime races** make the same point in a different register. Chebyshev's
bias — $\pi(x;4,3)>\pi(x;4,1)$ for most $x$ — is invisible to any model
treating residue classes symmetrically; Rubinstein–Sarnak quantified it
(logarithmic density $0.9959\ldots$ for the mod-4 race) only by importing
the zeros of Dirichlet $L$-functions under GRH + linear independence
**[PROVED conditionally]**
([Fiorilli](https://arxiv.org/pdf/1210.6946);
[Devin](https://arxiv.org/html/1706.06394v2)). The bias comes from prime
squares and low-lying zeros — deterministic arithmetic structure that no
coin-tossing model contains. For Goldbach, the analogue is that
fluctuations of $R(N)-\mathfrak S(N)N$ are governed by zeros of
$L$-functions (major arcs) plus minor-arc cancellation, not by sampling
noise.

## 3. Better random models: random shift, random sieve, random subset

Three refinements are worth distinguishing, because they suggest different
*provable* randomised variants (§4).

1. **Granville / sieved Cramér** (above): independent coins on
   $z$-rough numbers. Captures $\mathfrak S(N)$ for patterns involving
   primes $\le z$; still independent beyond that.
2. **Banks–Ford–Tao random-sieve model $\mathcal R$**: choose a random
   residue class to delete modulo each prime $p$ below a bound; $\mathcal R$
   is the survivor set **[MODEL, rigorously analysable]**. Unlike coin
   models, $\mathcal R$ has genuine sieve correlations at all small moduli
   simultaneously, and its largest-gap behaviour can be proved and related
   to Hardy–Littlewood-type statements for arbitrary sets
   ([Banks–Ford–Tao](https://link.springer.com/article/10.1007/s00222-023-01199-0)).
   This is currently the most faithful probabilistic prime model.
3. **Random shift / random subset of the actual primes**: keep the primes,
   randomise the question. E.g. fix a random even shift $2t$, $t\le H$, and
   ask whether $N+2t$ is Goldbach; or retain each prime independently with
   probability $\delta$ and ask whether the thinned set still represents
   $N$. These are not models of the primes but *randomised theorems about
   the primes*, provable by second-moment methods because the randomness
   supplies the independence the primes lack. Tao's notes frame the general
   philosophy: overlapping models, each accurate for some statistics, none
   unified
   ([Tao, 254A supplement](https://www.readpipe.org/posts/bf3f1d2b-f7f5-4ce7-b1e4-fd8855e7f1a7)).

**Lindeberg exchange** is the natural tool one might hope transfers model
results to primes: replace variables one at a time, matching first two
moments, controlling third-derivative error (Chatterjee's generalisation)
([arXiv:math/0508519](https://arxiv.org/pdf/math/0508519)). **[BARRIER]**
It does not apply here: there is no sequence of exchanges from
$\Lambda(n)$ to independent coins with matched moments and small
influences — the "influence" of the congruence conditions mod small primes
is $O(1)$, not $o(1)$, as Maier/Granville show. Lindeberg-type invariance
explains *why* smooth aggregate statistics (means, variances over long
ranges) match the model; it cannot certify a pointwise minimum.

## 4. Second moment / Paley–Zygmund: what is actually proved

The second-moment method: for $Z\ge0$,
$\Pr(Z>0)\ge (\mathbb EZ)^2/\mathbb E[Z^2]$, refined by Paley–Zygmund,
$\Pr(Z>\theta\mathbb EZ)\ge(1-\theta)^2(\mathbb EZ)^2/\mathbb E[Z^2]$
**[PROVED]**
([second moment method](https://en.wikipedia.org/wiki/Second_moment_method);
[Paley–Zygmund](http://en.wikipedia.org/wiki/Paley%E2%80%93Zygmund_inequality);
[Tao, 254A Notes 9](https://readpipe.org/posts/d7150c57-b746-4766-b7b7-6d8b362d181e)).
Applied with $Z=R(N)$ and $N$ ranging over even integers $\le X$ (i.e.
"random $N$"), or with $N$ fixed and a random shift/subset, it yields
**almost-all** results: the exceptional set
$\mathcal E(X)=\{N\le X \text{ even}: r(N)=0\}$ satisfies
$|\mathcal E(X)|\ll_A X/(\log X)^A$ (van der Corput, Čudakov, Estermann,
1937–38), improved to a power saving $|\mathcal E(X)|\ll X^{1-\delta}$
(Montgomery–Vaughan 1975) and explicitly $|\mathcal E(X)|<X^{0.72}$ for
large $X$ (Pintz 2018) **[PROVED]**
([Bhowmik–Grimmelt survey](https://arxiv.org/html/2607.27282v2);
[Pintz](https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf)).
These are genuine theorems, but their proofs are circle-method/zero-density
arguments, not probability: the "second moment" is
$\sum_{N\le X}|R(N)-\mathfrak S(N)N|^2$, controlled via major/minor arcs.
Probability supplies the *strategy* (mean vs variance $\Rightarrow$ most
$N$ work); analysis supplies every estimate.

Randomised variants that second moments prove cleanly **[PROVED, standard]**:
(i) *Random shift*: for $H$ a suitable power of $X$, almost all even
$N\in[X,X+H]$ are Goldbach (short-interval exceptional-set bounds are the
same circle-method input). (ii) *Random subset*: retain each prime
$\le N$ with probability $\delta$; the retained representation count for
fixed $N$ has mean $\delta^2 r(N)$-ish and variance controlled by pair
overlaps, so Paley–Zygmund gives a positive-probability (indeed
high-probability for $\delta$ not too small) representation — but this
*assumes* $r(N)$ large, i.e. assumes what Goldbach needs. (iii) *Model
itself*: §1. In each case randomness is added to the problem; removing it
is the whole difficulty.

## 5. Precise sufficient statement, and why $L^2$ alone cannot suffice

**Sufficient statement (fourth moment at model strength).** Suppose
$$\sum_{\substack{X<N\le 2X\\ N\ \mathrm{even}}}
\bigl|R(N)-\mathfrak S(N)N\bigr|^4 = o(X^4)\qquad(X\to\infty).$$
Then binary Goldbach holds for all large even $N$. *Proof:* if some even
$N\in(X,2X]$ had $r(N)=0$ then $R(N)=0$ and that single term contributes
$|\mathfrak S(N)N|^4\ge(2C_2X)^4\gg X^4$, contradicting $o(X^4)$. ∎
The model predicts much more: fluctuations of $R(N)$ of size
$\approx\sqrt N\log N$ give a fourth-moment sum $\approx X^3(\log X)^4$,
comfortably $o(X^4)$ **[MODEL]**. So a fourth-moment bound at anywhere near
model strength closes the problem — and is far beyond current technology,
which controls the second moment only with losses and gets
$|\mathcal E(X)|\ll X^{0.72}$, not $0$.

**[BARRIER — $L^2$ is structurally insufficient.]** Even the *true*
(model-predicted) second moment cannot exclude a single exception by
Chebyshev: model variance gives
$\sum_{X<N\le2X}|R(N)-\mathfrak S(N)N|^2\asymp X^2(\log X)^2$, while one
exception contributes only $\asymp X^2$ — a factor $(\log X)^2$ *below*
the total variance budget. Hence no argument of the form "mean $\gg$
standard deviation, therefore no exceptions" can work at second-moment
level, however sharp the estimates; one needs higher moments, exponential
tails, or genuinely pointwise input (minor-arc bounds for *every* $N$,
which is the circle method's open core). This is the precise sense in
which the probabilistic route "predicts but cannot prove": the prediction
$\Pr(\text{failure})\approx e^{-cN/(\log N)^2}$ is a *tail* statement,
and second moments see only polynomial tails.

## 6. Computational test against DYAS data

Data: `~/workspace/dyas/data/comet.json` ($r(n)$ full to $10^6$, binned to
$10^7$, sampled to $10^9$), `analysis.json`, `summary.json`
**[VERIFIED-TO-BOUND]**: all $499{,}999{,}999$ even $n\le10^9$ are Goldbach,
$0$ failures; cross-checked by independent Python sieve + FFT convolution
to $10^7$.

- **Singular series is real, naive Cramér is not.** On $[10^6,10^7]$,
  mean $r(n)=38{,}865$ for $3\mid n$ vs $19{,}433$ otherwise — ratio
  $2.000$, exactly the $\mathfrak S$ factor. After dividing by the
  Hardy–Littlewood prediction (with integral correction), both classes have
  mean ratio $0.9991$ (sd $0.0029$ / $0.0044$). A model without local
  factors mispredicts half the comet by a factor of two.
- **Ratio concentration.** $r(n)/\mathrm{predicted}$: mean/sd
  $0.9906/0.0238$ on $[10^4,10^5]$, $0.9972/0.0100$ on $[10^5,10^6]$,
  $0.9991/0.0040$ on $[10^6,10^7]$, sampled $1.0001/0.0014$ on
  $(10^8,10^9]$. Worst ratio on $[10^6,10^7]$ is $0.9651$
  ($n=1{,}044{,}652$, still $r=4{,}879$). The minimum is nowhere near $0$,
  consistent with the model's $\sqrt{\mu_N}$-sigma margin.
- **Variance vs Poisson.** Recomputing from `comet.json` with the
  `analysis.json` prediction formula: $z=(r-\mathrm{pred})/\sqrt{\mathrm{pred}}$
  has sd $0.467$ on $[10^4,10^5]$ and $0.501$ on $[10^5,10^6]$ — i.e.
  $\mathrm{Var}(r)\approx \mathrm{pred}/4$, *half* the Poisson/Cramér
  standard deviation. The primes are more regular than independent coins
  here (ordered-vs-unordered pairing and negative correlations), another
  quantitative model defect, in the favourable direction. It does not
  help a proof: §5's $(\log X)^2$ gap is unaffected by constant factors.
- **Model failure probability.** With $\mu_N\ge C_2N/(\log N)^2$,
  $\log_{10}\Pr_{\text{model}}(r(N)=0)\approx-\mu_N/\ln10$: $\approx-1502$
  at $N=10^6$, $-11{,}036$ at $10^7$, $-667{,}603$ at $10^9$. The DYAS
  verification to $10^9$ is therefore testing a range where the model says
  failure was never remotely possible; computation confirms the model,
  it does not stress it. **[VERIFIED-TO-BOUND, not evidence beyond bound]**

## 7. Lean fragment (finite second-moment / Paley–Zygmund core)

The finitary heart — a large mean with controlled second moment forces a
large support — is formalisable without probability machinery. Fragment
below is **stated, not compiled in this note**; the proof is
Cauchy–Schwarz on the support (`Finset.sum_mul_sq_le_sq_mul_sq`).

```lean
import Mathlib

/-- Finite Paley–Zygmund / second-moment support bound:
    (∑ x)² ≤ |support x| · ∑ x²  for nonnegative x on a finset.
    Corollary: if ∑ x ≥ c·|s| and ∑ x² ≤ C·|s| then
    |support x| ≥ (c²/C)·|s| — "almost all" in finitary form.
    Applied with x N = R N this is the shape of every almost-all
    Goldbach argument; it cannot give support = everything. -/
theorem support_lower {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) :
    (∑ i ∈ s, x i) ^ 2 ≤
      (s.filter (fun i => x i ≠ 0)).card * ∑ i ∈ s, x i ^ 2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s
    (fun i => if x i = 0 then 0 else 1) x
  -- LHS of h simplifies to (∑ i ∈ s, x i)^2;
  -- first factor on RHS simplifies to the support card.
  convert h using 2 <;> simp [Finset.sum_ite_eq, Finset.filter_card_eq]
  sorry -- simplification details to be discharged when compiled
```

The `sorry` is deliberate and labelled: this note does not claim a checked
formalisation. The mathematical content is the inequality; the barrier in
§5 is that support $\ge (1-o(1))|s|$ is the ceiling of this method.

## 8. Verdict

Probabilistic refinements are the best *prediction* technology available —
Granville/Banks–Ford–Tao models get constants, bands, and margins right,
and DYAS data confirms them to fractions of a percent — and second-moment
methods are the engine behind every proved almost-all theorem. But the
route has a hard ceiling: models are wrong about extremes in provable
ways (Maier, prime races, variance defects), $L^2$ cannot exclude even
one exception at model strength, and the tail bound that would suffice
(fourth moment $o(X^4)$, §5) is exactly as hard as the analytic inputs
the model was meant to bypass. **Use this route for prediction, sanity
checks, and almost-all statements. Do not present it as a path to
pointwise Goldbach without new analytic input.** **[OPEN]**
