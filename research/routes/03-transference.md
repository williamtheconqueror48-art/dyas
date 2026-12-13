# Route 3 — Additive combinatorics / transference for binary Goldbach

**Internal research note, DYAS, 13 December 2026. No public claim.**
Question: can the Green–Tao transference principle — dense models,
pseudorandom majorants, Gowers uniformity, structure theorems — be pushed
from patterns in the primes to a prime pair $p_1+p_2=N$ for *every* large
even $N$? Short answer: transference proves almost-all and density
versions, and its failure at a fixed sum is not a technical gap but a
named, sourced barrier: the binary system has infinite Cauchy–Schwarz
complexity, and the missing estimate is exactly a uniform, pointwise
convolution bound — equivalent in strength to the open problem, with the
parity obstruction sitting inside the dense model itself.

Labels: **PROVED** (cited theorem / elementary derivation),
**PREDICTED** (Hardy–Littlewood heuristic), **CONJECTURED**,
**EQUIVALENT-TO-KNOWN-OPEN**, **CIRCULAR** (assumes the needed estimate),
**FALSE** (as a general implication; counterexample given),
**PROPOSED** (not yet formalised/computed).

## 1. What transference actually says

Green–Tao prove the primes contain arbitrarily long arithmetic
progressions by a *transference principle*: Szemerédi's theorem for dense
sets is transferred to any subset of a sufficiently pseudorandom set of
positive relative density, the primes being placed inside a pseudorandom
measure concentrated on almost-primes (Goldston–Yıldırım sieve input)
[1]. Schematically, at scale $X$, after the $W$-trick (restricting to a
reduced residue class $b \bmod W$ to remove small-prime bias), a prime
weight $f \ge 0$ with $\mathbb{E}f = \delta > 0$ (relative density
$\delta$; $\delta = 1$ for all primes) is majorised by a pseudorandom
$\nu \ge f$ with $\mathbb{E}\nu = 1 + o(1)$, built from truncated sieve
weights. The **dense model theorem** (Green–Tao–Ziegler; exposition by
Reingold–Trevisan–Tulsiani–Vadhan [4]) then gives a bounded model
$0 \le g \le 1$ with $\mathbb{E}g = \mathbb{E}f$ such that $f$ and $g$
are $\varepsilon$-indistinguishable against a prescribed test class
$\mathcal{F}$ of bounded functions:
$|\langle f-g, h\rangle| \le \varepsilon$ for all $h \in \mathcal{F}$,
provided $\nu$ is pseudorandom against a suitable power
$\mathcal{F}^k$. Everything hinges on $\mathcal{F}$: in applications it
is a fixed-complexity class — Fourier characters, Gowers dual functions,
nilsequences of bounded complexity — specified *before* $f$ is examined.
**[PROVED, cited.]**

For a pattern count that is a multilinear average over independent
shifts, indistinguishability against such an $\mathcal{F}$ suffices:
the count for $f$ equals the count for the dense model $g$ up to $o(1)$,
and dense combinatorics (Szemerédi, Roth, popular differences) supplies
positivity for $g$. This is how progressions in the primes, and
asymptotics for every finite-complexity linear system in the primes, are
obtained [2][3]. **[PROVED, cited.]**

## 2. Gowers norms and structure: what they control

The Gowers uniformity norm $\|u\|_{U^{s+1}}$ measures correlation with
degree-$s$ structure. The Green–Tao–Ziegler inverse theorem says that if
$\|u\|_{U^{s+1}[N]} \ge \delta$ for $1$-bounded $u$, then $u$ correlates
with a bounded-complexity $s$-step nilsequence $F(g(n)\Gamma)$, with
bounds depending only on $s,\delta$ [3]. Combined with Möbius/nilsequence
orthogonality, this yields the Hardy–Littlewood asymptotic for prime
tuples from any linear system of *finite* complexity [2][3]. In
regularity language: $f = f_{\mathrm{struct}} + f_{\mathrm{unif}} +
f_{\mathrm{err}}$, where $f_{\mathrm{struct}}$ is a nilsequence-type
object (for the $W$-tricked prime weight, essentially the constant/local
density, since $\Lambda$ is orthogonal to nilsequences),
$f_{\mathrm{unif}}$ is small in $U^{s+1}$, and $f_{\mathrm{err}}$ is
small in $L^2$. For finite-complexity patterns, a generalised von
Neumann inequality (repeated Cauchy–Schwarz, each step eliminating one
form not in the affine span of the others) shows $f_{\mathrm{unif}}$
contributes $o(1)$. **[PROVED, cited.]**

## 3. Why fixed-sum pairs are outside this machinery

Write the binary count, in a cyclic model $G = \mathbb{Z}/M\mathbb{Z}$
with normalised prime weight $f$, as a single convolution fibre
$$R_f(N) = \mathbb{E}_x\, f(x)\,f(N-x) = \langle f, R_N f\rangle,$$
where $R_N$ is reflection $x \mapsto N-x$. Predicted:
$R_f(N) \approx \mathfrak{S}(N) \ge 2C_2 > 0$ for even $N$, up to the
local factors absorbed by the $W$-trick. **[PREDICTED.]** Three distinct
obstructions, each sufficient alone:

**(a) Infinite complexity (the sourced barrier).** As a system of affine
forms in one variable, $\Psi(x) = (x, N-x)$ has the two forms affinely
related: $\psi_2 = -\psi_1 + N$. Green–Tao's *Linear equations in
primes* explicitly excludes this: their asymptotic holds when no two
forms are affinely related, which "excludes the important 'binary' cases
such as the twin prime or Goldbach conjectures" [2]. Tao's lecture notes
state it flatly: the twin prime and even Goldbach equations "remain out
of reach of this technology (because the relevant affine linear forms
involved are commensurate, and thus have infinite complexity with
respect to the Gowers norms)", while the odd (ternary) Goldbach equation
is tractable [5]. Mechanically: repeated Cauchy–Schwarz never eliminates
a form, because each form lies in the affine span of the other; the
argument returns the same quadratic correlation it started with. No
finite $s$ helps — $U^{s+1}$-smallness of $f_{\mathrm{unif}}$ controls
averages over $(s+1)$-dimensional cubes, i.e. averages over $N$ as well,
not the single fibre $\langle f_{\mathrm{unif}}, R_N f\rangle$, where the
test function $R_N f$ is a reflected copy of the primes themselves, not
a bounded-complexity nilsequence. **[PROVED as a limitation of the
method; barrier sourced to [2][5].]**

**(b) Wrong quantifier: $L^2$ over $N$ versus every $N$.** Fourier
indistinguishability controls $\sum_N |R_f(N) - R_g(N)|^2$ (Parseval),
hence $R_f(N) > 0$ for all but $o(X)$ values of $N \le X$ — the
almost-all theorem, known since Montgomery–Vaughan (1975) with
exceptional set $E(X) \ll X^{1-\delta}$, improved by Pintz. Transference
genuinely reproves and extends this shape: Alsetri–Shao, by a Fourier
analytic transference principle with a pseudorandom majorant, show that
if $A$ is a subset of the primes of relative density $\delta > 1/2$ in
*every* reduced residue class, then almost all even integers are a sum
of two primes from $A$, and $1/2$ is best possible; without the local
hypothesis, even relative density $1-\varepsilon$ does not suffice,
since $A+A$ can miss a positive proportion of even integers [6]. Note
the contrast with the ternary problem, where density $> 5/8$ gives
*every* large odd integer [6, introduction]. Binary transference
conclusions are intrinsically almost-all. **[PROVED, cited.]**

**(c) The general implication is false.** Let $M$ be odd, fix $N_0$, and
choose $A \subset \mathbb{Z}/M\mathbb{Z}$ containing exactly one element
from each pair $\{x, N_0 - x\}$, excluding the fixed point. Set
$f = \mathbf{1}_A$, $g \equiv 1/2$, $\nu \equiv 1$. Then $0 \le f \le
\nu$ with $\nu$ perfectly pseudorandom, $\mathbb{E}f \approx 1/2 =
\mathbb{E}g$, and for random choices of $A$ the difference $f-g$ has
Fourier coefficients $O(\sqrt{\log M/M})$ and $U^{s}$-norm $o(1)$ for
each fixed $s$ — $f$ is indistinguishable from its dense model $g$ by
any fixed finite-complexity test class. Yet $R_f(N_0) = 0$ exactly,
while $R_g(N_0) = 1/4$. So "majorised by a pseudorandom measure +
dense model + weak uniformity $\Rightarrow$ every convolution fibre
positive" is **FALSE** in general. Any proof for the primes must use
arithmetic input that distinguishes the prime weight from such an
adversarial half-density twist — input that transference, by design,
discards. (The density $1/2$ here is the same threshold as in [6]; above
$1/2$, pigeonhole forces $A + A$ to be everything for a *set*, but the
prime weight is not a dense set — it is a sparse weight of relative
density $1$ inside a sieve majorant, and the model error is only weak.)

## 4. The precise transference statement that would suffice

For definiteness, the following would prove binary Goldbach for all
large even $N \in [X, 2X]$. There exist $c_0 > 0$ and bounded models
$g_X$ (equivalently, explicit local-density main terms $m_X(N)$) such
that

1. $\inf_{\text{even } N \in [X,2X]} m_X(N) \ge c_0$, where
   $m_X(N) = \mathbb{E}_x\, g_X(x) g_X(N-x)$ — the model itself
   represents every target, not merely most; and
2. $\sup_{\text{even } N \in [X,2X]} |R_f(N) - m_X(N)| \le c_0/2$
   (or $o(1)$ uniformly in $N$).

Then $R_f(N) \ge c_0/2 > 0$ for every such $N$. **[PROVED implication,
elementary.]** But hypothesis (2) with $o(1)$ is the uniform
Hardy–Littlewood asymptotic for binary Goldbach, and even the
$c_0/2$ version is positivity of the smoothed correlation for every
$N$: **[EQUIVALENT-TO-KNOWN-OPEN]**. In test-class language, (2) is
indistinguishability of $f$ from $g$ against the class
$\mathcal{F}_X = \{x \mapsto f(N-x) : N \text{ even}\}$ — reflected
copies of $f$ itself, unbounded and $f$-dependent. The dense model
theorem does not apply: its hypotheses require $\mathcal{F}$ of bounded
complexity fixed in advance and $\nu$ pseudorandom against
$\mathcal{F}^k$, and verifying that pseudorandomness against
$\mathcal{F}_X$ *is* a binary correlation estimate for almost-primes.
Assuming it is **[CIRCULAR]**. Fourier-side, (2) would follow from
$\ell^1$ control $\sum_\alpha |\hat f(\alpha)^2 - \hat g(\alpha)^2| =
o(1)$; what is known is $\ell^2$ control (Parseval, giving almost-all)
plus major-arc asymptotics — the minor-arc $\ell^1$ tail is the
classical open estimate, renamed.

## 5. Parity inside the dense model

The majorant $\nu$ is a sieve weight: it sees only small prime divisors,
i.e. congruence data. The model $g$ is produced by duality
(Hahn–Banach/minimax or energy increment) against the test class
$\mathcal{F}$ of structured functions. Both are blind to the Liouville
function $\lambda(n) = (-1)^{\Omega(n)}$: $\lambda$ is asymptotically
orthogonal to congruence conditions and to nilsequences, which is
precisely the content of Möbius/nilsequence orthogonality. Hence the
twisted weights $\nu(1+\lambda)$ (supported on even-$\Omega$
almost-primes: semiprimes and kin, no primes) and $\nu(1-\lambda)$
(odd-$\Omega$: primes mixed with products of three, five, … primes)
have, to within $o(1)$ on every structured test, the *same* dense model
$g \approx 1$ and the same model convolution. Model positivity therefore
cannot be allocated to prime+prime as opposed to prime+$P_3$ or
$P_2 + P_2$: the parity information needed to isolate $\Omega = 1$
summands is exactly what the model quotiented out. This is Selberg's
parity problem in transference clothing — Tao: even under
Elliott–Halberstam-strength hypotheses, sieve theory "is largely unable
to distinguish numbers with an odd number of prime factors from numbers
with an even number of prime factors" [7]; Chen's $1+2$ is the
parity-mixed target that remains visible. The structure theorem does
not remove this: it certifies that $\lambda$-type oscillation lives in
$f_{\mathrm{unif}}$, and §3(a) is the statement that the binary fibre is
exactly where $f_{\mathrm{unif}}$ is uncontrolled. **[PROVED as a
structural identification; the barrier is the known open problem,
sourced to [2][5][7].]**

## 6. Lean fragment idea (finite second moment)

A kernel-checkable finite core, in the spirit of
`research/lean/ToyOperator.lean`, over `Fin M` or `ZMod M` with rational
weights — no analysis, no Fourier transform needed:

- `exceptional_card_mul_sq_le`: for errors $e : \mathrm{Fin}\,M \to
  \mathbb{Q}$ and $\varepsilon > 0$,
  $\#\{N : |e_N| \ge \varepsilon\} \cdot \varepsilon^2 \le \sum_N e_N^2$
  (Chebyshev/second moment). This is the exact finite content of
  "transference $\Rightarrow$ almost-all".
- `l2_small_sup_large`: the error sequence $e = c \cdot
  \mathbf{1}_{\{N_0\}}$ has mean square $c^2/M \to 0$ but
  $\sup_N |e_N| = c$. Hence no $L^2$-over-$N$ transference estimate can
  logically imply a pointwise bound without extra input — the
  quantifier gap of §3(b) as a finite theorem.
- `sumset_of_density_gt_half`: $A \subset \mathbb{Z}/M\mathbb{Z}$,
  $|A| > M/2$ implies every $N$ is $x + y$ with $x, y \in A$
  (pigeonhole $A \cap (N - A) \ne \emptyset$), marking where the
  density threshold of [6] comes from and why it does not apply to a
  sparse prime weight.
- Optionally, the §3(c) counterexample at small explicit $M$ by
  `decide`: an antisymmetric $A$ with $R_{\mathbf{1}_A}(N_0) = 0$ and
  mean $\approx 1/2$.

**[PROPOSED — not yet formalised; all statements elementary and finite.]**

## 7. Computational test idea

Two experiments, both labelled **VERIFIED-TO-BOUND** if run (finite
ranges only; neither is evidence for the conjecture beyond the range):

1. **Adversarial twist scaling.** For $M \approx 10^4, 10^5, 10^6$
   (prime), random antisymmetric $A$ as in §3(c), FFT convolution:
   report $\mathbb{E}f$, $\max_\alpha |\widehat{f-g}(\alpha)|$,
   $\|f-g\|_{U^2}$ (via Fourier), the $L^2$ convolution error
   $(\mathbb{E}_N |R_f(N) - 1/4|^2)^{1/2}$, the exceptional fraction
   $\#\{N : R_f(N) < 1/8\}/M$, and $R_f(N_0) = 0$. Expected: every weak
   norm decays with $M$ while the prescribed fibre stays exactly zero —
   a numerical picture of infinite complexity.
2. **Prime fibre fluctuations.** FFT convolution of $\Lambda$ (or prime
   indicator) up to $2X$, $X = 10^6$–$10^7$: for even $N \in [X, 2X]$,
   report RMS and maximum of $R(N)/\mathfrak{S}(N) - 1$
   (**PREDICTED** main term), the minimum ratio, and exceptional
   fractions at fixed thresholds, against a control where the prime
   indicator is shuffled within residue classes mod $W$. Expected: RMS
   deviation shrinks slowly (second-moment/almost-all regime) while the
   maximum deviation and minimum ratio move far slower — the empirical
   $L^2$-versus-$L^\infty$ gap that §4 says must be closed uniformly.

## 8. Claim-strength ledger

| Claim | Label |
|---|---|
| Green–Tao transference; dense model theorem | PROVED [1][4] |
| Gowers inverse theorem; finite-complexity prime asymptotics | PROVED [2][3] |
| Binary system $(x, N-x)$ has infinite complexity; excluded | PROVED [2][5] |
| Almost-all binary Goldbach; density $>1/2$ in all classes $\Rightarrow$ almost all, sharp | PROVED [6] |
| Weak uniformity + dense model $\Rightarrow$ every fibre $>0$ | FALSE (§3(c) counterexample) |
| Uniform transference (2) of §4 | EQUIVALENT-TO-KNOWN-OPEN |
| Indistinguishability against reflected prime weights as hypothesis | CIRCULAR |
| Parity blindness of majorant and model | PROVED (structural) [7] |
| Binary Goldbach via this route, unconditional | CONJECTURED; no such proof exists |
| Lean finite fragment; computational tests | PROPOSED |

**Verdict.** Transference is the right language for *almost-all* and
*density* Goldbach, and it names its own obstruction at a fixed sum
with unusual precision: infinite complexity, an $L^2$ quantifier, and a
parity-blind model. The statement that would suffice (§4) is not a
stronger dense model theorem waiting to be proved by soft duality; it
is the uniform binary correlation estimate itself. A genuinely new
input would have to break parity inside the fibre
$\langle f, R_N f\rangle$ — at which point the work is no longer
transference but whatever supplied that input.

## Sources

[1] Green–Tao, *The primes contain arbitrarily long arithmetic
progressions*, Annals of Math. 167 (2008).
https://arxiv.org/html/math/0404188v1

[2] Green–Tao, *Linear equations in primes*, Annals of Math. 171 (2010),
1753–1850 — finite complexity; binary cases excluded.
https://annals.math.princeton.edu/2010/171-3/p08

[3] Green–Tao–Ziegler, *An inverse theorem for the Gowers
$U^{s+1}[N]$-norm*, Annals of Math. 176 (2012), 1231–1372.
https://arxiv.org/pdf/1006.0205

[4] Reingold–Trevisan–Tulsiani–Vadhan, *New proofs of the
Green–Tao–Ziegler dense model theorem: an exposition*.
https://arxiv.org/pdf/0806.0381

[5] Tao, *254B Lecture Notes 7: The transference principle, and linear
equations in primes* (2010) — twin prime and even Goldbach of infinite
complexity w.r.t. Gowers norms.
https://terrytao.wordpress.com/category/teaching/254b-higher-order-fourier-analysis/

[6] Alsetri–Shao, *Density versions of the binary Goldbach problem*,
Acta Arith. 218 (2025), 285–295 — Fourier transference, almost-all,
threshold $1/2$ sharp.
https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/2405/2405.18576v2.pdf

[7] Tao, *Open question: the parity problem in sieve theory* (2007).
https://terrytao.wordpress.com/wp-content/uploads/2008/04/whatsnew.pdf

Also cited in text: Montgomery–Vaughan (1975) and Pintz (2018),
exceptional set for binary Goldbach; Chen (1973), $1+2$ theorem;
Goldston–Yıldırım sieve estimates (pseudorandom majorant in [1]).
