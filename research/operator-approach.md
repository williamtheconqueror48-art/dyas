# The operator approach to binary Goldbach: investigation

**Internal research note, DYAS, 13 December 2026. No public claim.**
Commissioned question: can the weighted Goldbach correlation be written as an
exact quadratic form of a compact self-adjoint operator $T_N$ built from
Dirichlet-character projections and the complementary-prime condition, and can
$\|T_N\| = o(\mathfrak S(N))$ be proved uniformly for large even $N$ without
GRH or an additional spectral zero-free hypothesis — or a weaker explicit
inequality guaranteeing $\mathcal G_\phi(N) > 0$? Every lemma labelled.
No conjectural spectral condition is used as an axiom anywhere below.

## 0. Verdict in one paragraph

**The quadratic-form representation is real but conditional; the norm bound is
the whole conjecture in spectral clothing.** The construction is that of
Li–Liu, *A conditional proof of the Goldbach conjecture* (preprint,
arXiv:2612.01076v1, unrefereed as of this note): odd characters modulo $N$
project the correlation exactly; under GRH for the inducing $L$-functions the
residual kernel is holomorphic on a strip and defines a compact self-adjoint
Hilbert–Schmidt operator $T_N$ on a Hardy space, with the exact identity
$\mathcal G(N) = c_\phi\mathfrak S(N) - \langle T_N v_N, v_N\rangle$.
GRH alone gives only $\|T_N\| \ll (\log N)^2$ in their estimate, whereas
positivity needs the quadratic form below $c_\phi\mathfrak S(N) \asymp 1$:
a gap of $(\log N)^2$, closed in the paper by an added spectral zero-free
Hypothesis S, which their own dictionary shows is *equivalent* to the norm
bound $\|T_N\| \le \mathfrak S(N)/(2h(N)\sqrt{1-\eta_N})$. Removing GRH
breaks the construction itself (poles of $L'/L$ enter the strip), and
removing Hypothesis S leaves exactly the minor-arc / parity barrier,
renamed. **No unconditional pointwise positivity follows. The spectral
reformulation adds a genuinely new exact identity and a pair-correlation
equivalence, but no new cancellation.** Labels: identity **PROVED
(conditional on GRH(N), modulo refereeing)**; norm bound
**EQUIVALENT-TO-KNOWN-OPEN**; unconditional version **CIRCULAR** if the
spectral hypothesis is assumed, **FALSE as stated** if claimed from known
inputs.

## 1. Precise definitions

Fix nonzero $\phi \in C_c^\infty(\mathbb R)$, $0\le\phi\le1$,
$\phi(u)=\phi(1-u)$, $\operatorname{supp}\phi\subset[1/3,2/3]$. For even
$N\ge4$:

$$\mathcal G_\phi(N)=\frac1N\sum_{\substack{n+m=N\\(nm,N)=1}}
\Lambda(n)\Lambda(m)\,\phi(n/N)\phi(m/N),\qquad
c_\phi=\int_0^1\phi(u)^2\,du>0,$$

$$\mathfrak S(N)=2C_2\prod_{\substack{p\mid N\\p>2}}\frac{p-1}{p-2},
\qquad C_2=\prod_{p>2}\Bigl(1-\frac1{(p-1)^2}\Bigr)\approx0.66016,$$

so $2C_2\le\mathfrak S(N)\ll\log\log N$. Positivity
$\mathcal G_\phi(N)>0$ for all large even $N$, after removing proper prime
powers (contribution $O(N^{-1/2}\log^2 N)$ in this normalisation), gives
prime pairs $p_1+p_2=N$ with $p_i\in[N/3,2N/3]$, hence Goldbach.
**[PROVED, elementary.]**

## 2. The candidate operator and the exact identity

### 2.1 Finite projection (unconditional)

Let $X_N^-$ be the odd Dirichlet characters mod $N$ (imprimitive included,
extended by $0$ off units). Orthogonality gives, for $(nm,N)=1$,

$$\frac{2}{\varphi(N)}\sum_{\chi\in X_N^-}\chi(n)\overline{\chi(m)}
=\mathbf 1_{n\equiv m\;(N)}-\mathbf 1_{n\equiv -m\;(N)}.$$

On $\operatorname{supp}\phi$, $|n-m|\le N/3$ and $2N/3\le n+m\le4N/3$, so
the two congruences mean $n=m$ and $n+m=N$ respectively. Hence exactly

$$\mathcal G_\phi(N)=\mathcal D(N)-\mathcal P(N),\quad
\mathcal P(N)=\frac{2}{\varphi(N)}\sum_{\chi\in X_N^-}|P_\chi|^2,\quad
P_\chi=\frac1{\sqrt N}\sum_n\Lambda(n)\chi(n)\phi(n/N),$$

with $\mathcal D(N)=\frac1N\sum_{(n,N)=1}\Lambda(n)^2\phi(n/N)^2$ the exact
diagonal. **[PROVED, unconditional; elementary orthogonality. This is the
one genuinely new-looking exact step: modulus = the represented integer
itself, where circle/sieve methods use moduli $\ll N^{1/2}$.]**

Note the sign structure: $\mathcal G = \mathcal D - \mathcal P$ with
$\mathcal P\ge0$. Positivity is equivalent to $\mathcal P(N)<\mathcal D(N)$:
a *one-sided* inequality. Remember this in §5.

### 2.2 Analytic kernel, Beta model, residual

With $\Phi(u)=\sqrt u\,\phi(u)$ and Mellin transform $\widetilde\Phi$,
$P_\chi$ is a contour integral of $L'/L(1/2+s,\chi)$; averaging over
$X_N^-$ gives a two-variable kernel
$\mathscr P_N(s,z)=\frac{2}{\varphi(N)}\sum_\chi
\frac{L'}L(1/2+s,\chi)\frac{L'}L(1/2+z,\bar\chi)$,
absolutely convergent for $\Re s,\Re z>1/2$, with the congruence expansion
into diagonal plus three off-diagonal families
($m=n+kN$, $n=m+kN$ with sign $+$, $n+m=kN$ with sign $-$).
**[PROVED, unconditional in that half-plane.]**

The model $\mathscr K_N$ replaces the three families by continuous
integrals with local density $\mathfrak S(kN)$; the integrals are Euler
Beta functions, $K_-(s,z)=B(1/2-s,s+z)+B(1/2-z,s+z)-B(1/2-s,1/2-z)$, and
$\sum_k\mathfrak S(kN)k^{-w}=\mathfrak S(N)\zeta(w)P_N(w)$ with an explicit
Euler product $P_N$. Gamma factorisation + zeta functional equation
continue $\mathscr K_N$ holomorphically to $0<\Re s,\Re z<3/2$
**unconditionally**, and its weighted Mellin integral is exactly
$-c_\phi\mathfrak S(N)$: the singular series enters as the density of the
$k=1$ sum family, the difference families cancel against the pole.
**[PROVED in the preprint; the local-density computation is standard
singular-series arithmetic.]**

The residual is
$\mathscr E_N=\mathscr P_N-\mathscr D_N-\mathscr K_N$ where
$\mathscr D_N(w)=\sum_{(n,N)=1}\Lambda(n)^2n^{-1-w}$.

### 2.3 Where GRH is load-bearing

$\mathscr P_N$ has poles wherever some $L(s,\chi^*)$ ($\chi^*$ inducing,
conductor $\mid N$) has a zero $\rho=\beta+i\gamma$: at
$s=\rho-1/2$, i.e. $\Re s=\beta-1/2$. The construction needs
$\mathscr E_N$ holomorphic on the strip
$S_N=\{1/\log N<\Re s<1/8\}$ to define $T_N$ on the Hardy space
$H^2(S_N)$ and to shift Mellin contours from $\sigma>1/2$ down to
$\sigma\le1/9$. That holomorphy is exactly $\beta=1/2$ for all such zeros:
GRH(N). **[PROVED: GRH(N) is necessary for *this* strip; see §4.1 for
unconditional substitutes and their cost.]**

Under GRH(N), $\mathscr E_N(s,\bar z)=\overline{\mathscr E_N(z,\bar s)}$
(Gram form $\frac{2}{\varphi(N)}\sum_\chi g_\chi(s)\overline{g_\chi(z)}$,
$g_\chi=L'/L(1/2+s,\chi)$, minus Hermitian diagonal/model), and

$$(T_Nh)(s)=\int_{\Gamma_N}\frac{\mathscr E_N(s,\bar z)}
{(1+s)(1+\bar z)}h(z)\,|dz|,\qquad \Gamma_N=\partial S_N,$$

is Hilbert–Schmidt, hence compact, and self-adjoint; eigenvalues
$\mu_j(N)\in\mathbb R$, $\sum_j\mu_j^2=\|T_N\|_{HS}^2$,
$\|T_N\|=\sup_j|\mu_j|$. With $v_N$ the Riesz vector of the weight
functional $\ell_N(h)=\frac1{2\pi i}\int N^s\widetilde\Phi(s)(1+s)h(s)ds$,
$\|v_N\|^2\ll_\phi1$ uniformly (the moving left edge $\alpha_N=1/\log N$
keeps $N^{2\alpha_N}=e^2$), the exact identity is

$$\boxed{\;\mathcal G_\phi(N)=c_\phi\mathfrak S(N)-\langle T_Nv_N,v_N\rangle\;}$$

**[PROVED conditional on GRH(N), modulo refereeing of the preprint's
growth/contour estimates.]** Consequently
$|\mathcal G_\phi(N)-c_\phi\mathfrak S(N)|\ll_\phi\|T_N\|$, and
$\|T_N\|=o(\mathfrak S(N))$ would give the weighted Hardy–Littlewood
asymptotic and positivity. The identity is exact; all the difficulty is
concentrated in one number, $\|T_N\|$ — or, more precisely, in the single
quadratic-form value $\langle T_Nv_N,v_N\rangle$.

### 2.4 Spectral function and zero–norm dictionary

With $\delta_N^2=\mathfrak S(N)(\log N)^3/N$,
$\mathfrak X_N(q)=\prod_j\bigl(1-4\mu_j^2\delta_N^{-2}q(1-q)\bigr)
=\det(I-4\delta_N^{-2}q(1-q)T_N^2)$ on the complex slice. Zeros: for
$|\mu_j|\le\delta_N$, on $\Re q=1/2$ (quaternionic 2-spheres); for
$|\mu_j|>\delta_N$, real pairs $q=\frac12\pm\frac12\sqrt{1-\delta_N^2/\mu_j^2}$,
finitely many by compactness. Exact dictionary, $0<\eta<1/2$:

$$\mathfrak X_N(q)\ne0\ (\Re q>1-\eta)\iff
\|T_N\|\le\frac{\delta_N}{2\sqrt{\eta(1-\eta)}}.$$

**[PROVED, elementary from the factorisation.]** This is the crux for
honesty: a "spectral zero-free hypothesis" for $\mathfrak X_N$ is not an
independent arithmetic input like a zero-free region for $L$-functions. The
zeros of $\mathfrak X_N$ are *defined from* the eigenvalues; excluding them
from $\Re q>1-\eta_N$ with
$\eta_N=h(N)^2(\log N)^3/(N\mathfrak S(N))$ is, by the dictionary,
*verbatim equivalent* to $\|T_N\|\le\mathfrak S(N)/(2h(N)\sqrt{1-\eta_N})$.
Hypothesis S is the desired norm bound restated in Riemann-symmetric
coordinates. **[CIRCULAR if presented as an explanation; legitimate only as
a reformulation.]** Contrast GRH: zeros of $L$-functions are defined
independently of Goldbach, so GRH is a real hypothesis with external
content. $\mathfrak X_N$ has no such independence.

## 3. What the norm bound is equivalent to

1. **Sufficient, not necessary, for positivity.** $\|T_N\|=o(\mathfrak S(N))$
   $\Rightarrow$ $\mathcal G_\phi(N)\sim c_\phi\mathfrak S(N)$
   $\Rightarrow$ positivity. But positivity needs only the one-sided
   $\langle T_Nv_N,v_N\rangle<c_\phi\mathfrak S(N)$ for the specific
   vector $v_N$; the norm controls all vectors and both signs. The norm
   bound is strictly stronger than Goldbach. **[PROVED implication;
   converse FALSE in general.]**
2. **Equivalent to pointwise Hardy–Littlewood at relative precision, via
   the quadratic form.** $\langle T_Nv_N,v_N\rangle=o(\mathfrak S(N))$
   $\iff$ $\mathcal G_\phi(N)=c_\phi\mathfrak S(N)+o(\mathfrak S(N))$,
   by the identity. That asymptotic for every large even $N$ is the
   classical open pointwise problem (stronger than Goldbach).
   **[EQUIVALENT-TO-KNOWN-OPEN.]**
3. **Pair-correlation form.** Under GRH(N), the preprint proves
   $\mathcal G_\phi(N)=c_\phi\mathfrak S(N)+o(1)$ iff
   $\mathcal C_\phi(N)=c_\phi\log N+\ell_\phi-c_\phi\mathfrak S(N)+o(1)$,
   where $\mathcal C_\phi$ averages
   $|\sum_\rho N^{i\tau}\widetilde\Phi(i\tau)|^2$ over odd $\chi\bmod N$,
   $\rho=1/2+i\tau$ zeros of the *same* inducing $L$-function. This is a
   genuine reformulation with external content (zeros defined
   independently), in the Montgomery/Goldston–Montgomery tradition, but
   pointwise in $N$ at modulus $N$ — far beyond proved pair-correlation
   results, which are averaged over families/heights.
   **[EQUIVALENT-TO-KNOWN-OPEN; reformulation PROVED conditional on GRH.]**
4. **Minor-arc form.** In circle-method coordinates the same error is
   $\int_{\mathfrak m}S(\alpha)^2e(-\alpha N)d\alpha$ plus major-arc
   error; pointwise $o(N)$ (unweighted) is exactly the unproved uniform
   minor-arc estimate. The operator norm is that estimate after two
   changes of variables (characters mod $N$ instead of arcs; Mellin/Hardy
   instead of Fourier). No cancellation is created by either change:
   orthogonality and Mellin inversion are isometries/identities, and the
   only inequality in the whole chain is Cauchy–Schwarz
   $|\langle T_Nv_N,v_N\rangle|\le\|T_N\|\|v_N\|^2$, which *loses*
   information (sign and direction of $v_N$). **[PROVED: reformulation,
   not new cancellation.]**

## 4. Why known inputs do not close it

### 4.1 Without GRH: the operator is not even constructed

Classical zero-free regions give $\beta\le1-c/\log(q(|\gamma|+2))$ for
conductor $q\mid N$, i.e. poles of $\mathscr E_N$ may sit at
$\Re s$ up to $\frac12-c/\log N$, deep inside any strip reaching
$\sigma\le1/9$. Options, all costly: (a) keep $\sigma>1/2$: then the
weight functional norm grows like $N^{\sigma}$-type factors and the
quadratic form no longer isolates the error at scale $\mathfrak S(N)$;
(b) shrink the strip to $\Re s>\frac12-c/\log N$: the Hardy space then
hugs the pole line, Hilbert–Schmidt bounds blow up through
$L'/L$ near zeros (zero-density estimates control *counts* of near zeros
on average over $q$, not at the single modulus $N$ pointwise);
(c) subtract pole contributions explicitly: the residual then contains
explicit sums over off-line zeros $\sum_\rho N^{\rho-1/2}(\cdots)$ whose
pointwise control is at least GRH-strength. A Siegel zero for a real
character mod $N$ is the extreme case. **[PROVED obstruction to the
construction as stated; unconditional compact self-adjoint $T_N$ with the
exact identity and useful norm is not available.]** Note the finite
projection §2.1 and the identity $\mathcal G=\mathcal D-\mathcal P$ *are*
unconditional — what fails is the analytic continuation that turns
$\mathcal P$ into a spectral object.

### 4.2 With GRH: still short by $(\log N)^2$

The preprint's GRH estimate is $\|T_N\|\le\|T_N\|_{HS}\ll(\log N)^2$,
proved by bounding the three components
$\mathcal P_N,\mathcal D_N,\mathcal K_N$ separately — explicitly *not*
measuring cancellation between them. Needed: $o(\mathfrak S(N))=o(1)$ up
to $\log\log N$. Gap: $(\log N)^2$, i.e. the full size of the diagonal
$\mathcal D(N)\asymp\log N$ squared-ish scale. This matches the classical
picture: GRH gives exceptional set $E(x)\ll_\varepsilon x^{1/2+\varepsilon}$
(Hardy–Littlewood) but not emptiness; no proof of Goldbach from GRH alone
is known. Any argument closing the $(\log N)^2$ gap must exploit
cancellation between $\mathscr P_N$ and $\mathscr D_N+\mathscr K_N$ at the
single modulus $N$ — that cancellation *is* the conjecture.
**[EQUIVALENT-TO-KNOWN-OPEN.]**

### 4.3 Large sieve / Bombieri–Vinogradov: averaged norms only

Operator-norm language is native to the large sieve: for
$\delta$-spaced points, $\sum_r|\sum_n a_ne(n\alpha_r)|^2\le
(N+\delta^{-1})\sum_n|a_n|^2$ is exactly a norm bound for the exponential
matrix (Montgomery–Vaughan sharp constant), and its arithmetic form bounds
character sums averaged over moduli $q\le Q$. Bombieri–Vinogradov is the
resulting level-of-distribution $1/2$ statement: GRH-quality error
*averaged over $q\le x^{1/2}/\log^B x$*. The present problem fixes the
single modulus $q=N$ (level $1$, no averaging, no max-to-average slack).
Large-sieve norms therefore give exactly the averaged conclusions of §5
and cannot give the pointwise norm: a norm bound averaged over moduli is
compatible with $\|T_N\|$ being large at every individual $N$ in a sparse
exceptional set — which is precisely what exceptional-set theorems allow.
**[PROVED limitation: wrong quantifier.]**

### 4.4 Parity barrier

Sieve-side, the obstruction is Selberg's parity problem (Tao's exposition):
congruence/Type-I data cannot distinguish $\Omega(n)$ even from odd, so
lower-bound sieves cap at Chen's $1+2$. Circle-side, the same defect is
the missing spare factor: binary minor arcs have no
$\sup_{\mathfrak m}|S|$ factor to spend. Operator-side, it reappears as:
the character projection sees $n\equiv\pm m\pmod N$ (congruence data at
modulus $N$) and the Beta model is built from local densities
(congruence data at all moduli); the residual $\mathscr E_N$ is therefore
exactly the part of the correlation invisible to local/congruence
information, i.e. the parity-sensitive part. Bounding its norm pointwise
is a parity-breaking estimate. The spectral language does not supply one.
**[PROVED as a structural identification; the barrier itself is the known
open problem.]**

## 5. What can be proved unconditionally

1. **Exact finite identity** $\mathcal G_\phi(N)=\mathcal D(N)-\mathcal P(N)$,
   $\mathcal P\ge0$ (§2.1). Positivity $\iff\mathcal P(N)<\mathcal D(N)$.
   **[PROVED.]**
2. **Almost-all positivity / exceptional set.** Montgomery–Vaughan (1975):
   $E(x)\ll x^{1-\delta}$, effective $\delta>0$; Pintz $\delta=0.28$
   ($E(x)\ll x^{0.72}$), later refinements to $\approx x^{0.70}$. In
   operator terms: $L^2$-over-$N$ control of the error (Parseval /
   fourth-moment of prime exponential sums) plus Chebyshev. Averaged
   quadratic-form bounds are provable; pointwise are not.
   **[PROVED, classical.]**
3. **Weaker explicit one-sided inequality — sufficient but unproved.**
   The weakest sufficient statement in this framework is
   $\langle T_Nv_N,v_N\rangle\le(1-\varepsilon)c_\phi\mathfrak S(N)$
   (under GRH(N) for the identity), or unconditionally
   $\mathcal P(N)\le(1-\varepsilon)\mathcal D(N)$. Both are *equivalent in
   strength to positivity itself* for the smoothed correlation — no
   weaker explicit inequality of this shape can suffice, because the
   identity is exact: any sufficient bound must exclude
   $\mathcal P(N)\ge\mathcal D(N)$, which is the exceptional case.
   Genuinely weaker provable inequalities (averaged, $L^2$, almost-all)
   are insufficient pointwise by §4.3. **[PROVED: no free weakening.]**
4. **Conditional ladder, honestly labelled.** GRH(N) $\Rightarrow$ exact
   identity + $\|T_N\|\ll(\log N)^2$ + pair-correlation equivalence.
   GRH + Hypothesis S $\Rightarrow$ asymptotic + positivity, where
   Hypothesis S $\iff$ the norm bound (§2.4). GRH alone
   $\not\Rightarrow$ positivity by any known argument.

## 6. Lean component

Finite-dimensional toy model in core Lean 4.36 (no Mathlib), at
`research/lean/ToyOperator.lean` (653 lines, 61 theorems, parent-verified
`lean ToyOperator.lean` exit 0, axioms only
propext/Classical.choice/Quot.sound): vectors `Fin n → Rat`, complementary
operator $(Cf)(i)=f(i.\mathrm{rev})$, bilinear form
$B(f,g)=\sum_i f(i)g(i.\mathrm{rev})$. Proved: `cauchy_schwarz`,
`C_involutive`, `dot_C_left` (self-adjointness), `B_symm`, `normSq_C`
(isometry), `B_sq_le` ($B(f,g)^2\le\|f\|^2\|g\|^2$, the finite analogue of
$|\langle T_Nv_N,v_N\rangle|\le\|T_N\|\|v_N\|^2$ and exactly where the
lossy step sits), `quadForm_eq_sum`, odd projection $P=(I-C)/2$
idempotent and self-adjoint, `normSq_decomp`, and
`diagonal_sub_quadForm`: $\|f\|^2-B(f,f)=2\|Pf\|^2\ge0$, the finite shadow
of $\mathcal G=\mathcal D-\mathcal P$. Honest limit, stated in
`research/lean/README.md`: here $\|C\|=1$ trivially (coordinate
permutation), which is precisely the step that is open analytically.
**[PROVED, kernel-checked; toy model only — no analytic content claimed.]**

## 7. Claim-strength ledger

| Claim | Label |
|---|---|
| Odd-character projection identity $\mathcal G=\mathcal D-\mathcal P$ | PROVED (unconditional) |
| Beta model, singular series as exact model integral | PROVED (preprint; standard arithmetic) |
| Compact self-adjoint $T_N$, exact quadratic-form identity | PROVED conditional on GRH(N), modulo refereeing |
| Spectral function zeros $\iff$ norm bound (dictionary) | PROVED (elementary) |
| Hypothesis S as independent spectral input | CIRCULAR (equivalent to norm bound by definition) |
| $\|T_N\|=o(\mathfrak S(N))$ uniformly, no GRH | EQUIVALENT-TO-KNOWN-OPEN (stronger than Goldbach); construction itself fails without GRH |
| $\|T_N\|=o(\mathfrak S(N))$ under GRH alone | EQUIVALENT-TO-KNOWN-OPEN; known bound $(\log N)^2$ |
| Pair-correlation equivalence (Hypothesis PC) | PROVED conditional on GRH; hypothesis itself EQUIVALENT-TO-KNOWN-OPEN |
| Averaged/almost-all positivity, $E(x)\ll x^{0.72}$ | PROVED (Montgomery–Vaughan, Pintz) |
| Unconditional pointwise positivity via this route | FALSE as a claim from known inputs; no such proof exists |
| Lean toy model (reflection, projection, CS bound) | PROVED, kernel-checked |

## 8. Does any genuinely new angle survive?

Yes, two, precisely stated. (i) The **modulus-$N$ projection**: using
characters at the represented integer itself, rather than moduli
$\ll N^{1/2}$, is a real change of coordinates, and the exact identity
$\mathcal G=\mathcal D-\mathcal P$ with $\mathcal P\ge0$ reframes
positivity as a one-sided moment inequality. (ii) The **pair-correlation
equivalence at a single modulus**: pointwise weighted Goldbach
$\iff$ an explicit averaged pair-correlation statistic for zeros of
$L$-functions of conductor dividing $N$, with the singular-series term
visible. Both are reformulations whose hard side is exactly as hard as
the original — but reformulations with external content (zeros) are how
Montgomery's pair correlation eventually paid off elsewhere. What does
not survive is any claim of unconditional progress: remove GRH and the
operator is undefined; keep GRH and the norm bound is the conjecture;
assume the spectral zero-free condition and you have assumed the norm
bound. The wall is the same wall — parity / minor arcs / average-to-
pointwise — now with an exact spectral address.

## Sources

- Li–Liu, *A conditional proof of the Goldbach conjecture*,
  arXiv:2612.01076v1 (preprint, unrefereed): projection identity, Beta
  model, $T_N$ construction, Hypothesis S/PC, GRH norm bound
  $\|T_N\|\ll(\log N)^2$, zero–norm dictionary.
- Montgomery–Vaughan 1975; Pintz 2018 ($E(x)\ll x^{0.72}$); Bhowmik–Grimmelt
  survey, *The exceptional set of the Goldbach problem*.
- Montgomery, *The analytic principle of the large sieve*, Bull. AMS 1978;
  Montgomery–Vaughan large sieve constant $N+\delta^{-1}$.
- Bombieri–Vinogradov 1965, level of distribution $1/2$ on average.
- Selberg parity problem; Tao, *Open question: the parity problem in sieve
  theory* (2007).
- Hardy–Littlewood: GRH exceptional set $x^{1/2+\varepsilon}$; Vaughan
  identity / minor-arc bounds (Helfgott, ternary case).
- Chen 1973 ($1+2$); Friedlander–Iwaniec 1998 (parity broken only in thin
  sequences with extra bilinear input).
