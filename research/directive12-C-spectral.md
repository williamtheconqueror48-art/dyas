# DYAS Directive 12-C — Spectral graph: multiplicative Cayley walk + reflection

Geometry scouting, workstream 3. Compute:
`directive12_spectral_compute.py`, data `directive12_spectral-data.json`
(same directory). **Goldbach is NOT proved. MIN is NOT proved.
Separation is NOT proved.** Labels: PROVED / DERIVABLE / CONDITIONAL /
HEURISTIC / NUMERICAL / OPEN / FALSE / CIRCULAR / EQUIVALENT-TO-MIN.

## Verdict first: KILL as a parity engine

**Rank: bottom of the geometry scouting list; kill as a standalone
route to MIN.** The multiplicative Cayley graph on $(\mathbb Z/M)^\times$
with small-prime generators, composed with the reflection
$r\mapsto N-r$, is a machine for *erasing* the prime-vs-semiprime
difference, not detecting it. Four independent falsifications, any one
sufficient:

1. **Matched-density blindness [PROVED, §2].** Every quantity the
   construction can output is a function of the residue-class
   distributions mod $M$ of the prime set and of the parity-twist
   semiprime control. Where those local densities are matched — which
   is exactly the regime where distribution theorems exist — the
   outputs are *identical*, for every walk length, every spectral
   gap, every reflection. This is the parity twist in graph language.
2. **Mixing contracts the difference [PROVED, §2].** The
   prime-minus-semiprime reflection correlation at walk length $t$
   is bounded by $\rho^t$ times its $t=0$ (pure local-density) size.
   A better spectral gap makes the parity signal decay *faster*.
   Expansion is the wrong sign of help.
3. **No uniform gap at fixed generator size [PROVED, §3].** For
   generators $p\le y$ fixed, there are infinitely many prime moduli
   $q$ where every generator is a quadratic residue mod $q$
   (e.g. $y=13$, $q=1559$ [NUMERICAL, §5]; in general any prime
   $q\equiv1\bmod 8\prod_{\text{odd }p\le y}p$, Dirichlet), so the
   graph is disconnected and the (lazy) gap is exactly $0$.
   Primorial moduli are worse: $M=2310$, $y=13$ leaves the single
   generator $\{13\}$, subgroup index $24$ [NUMERICAL]. The sieve
   modulus excludes precisely the small primes that were to generate.
4. **Reflection does not preserve the vertex set [PROVED, §4].**
   $r$ a unit does not imply $N-r$ a unit: $50$–$62.5\%$ of units are
   killed by reflection in the computed cases. The walk lives on the
   unit stratum; reflection moves mass between gcd-strata. That
   inter-stratum mass is the singular-series/local factor — Type-I
   data — and the within-stratum spectral gap says nothing about it
   beyond pair counting.

What survives is only a reformulation of Type-I equidistribution
(character sums over small primes), i.e. level-of-distribution
language of affine-sieve type, which produces almost-primes and
explicitly does not cross the parity barrier [PROVED lit., §6].
No Lean formalisation is recommended: the content is elementary
linear algebra plus a cited Dirichlet theorem; formalising it would
certify the obstruction, not advance MIN.

## 1. Setup

$M\ge2$, $G=(\mathbb Z/M)^\times$, $\varphi=|G|$. Generators: primes
$p\le y$, $p\nmid M$, as a symmetrised multiset
$S_y=\{p,p^{-1}\}$; averaging operator
$(Af)(a)=\frac1{|S_y|}\sum_{s\in S_y}f(sa)$, symmetric, lazy version
$A_{\rm lazy}=(I+A)/2$. Reflection at target $N$ (even), $n_0=N\bmod M$:
$(R_{n_0}f)(a)=f(n_0-a)$ if $n_0-a\in G$, else $0$ (killed; §4).
$\rho$ = largest absolute nontrivial eigenvalue of $A$,
$\rho_{\rm lazy}$ likewise for $A_{\rm lazy}$; gap $=1-\rho$.

Residue distributions: probability vectors on $G$ from integers
$m\in[X/2,X]$, $X=10^6$, $z=X^{1/3}=100$ [NUMERICAL setup]:
prime ($36{,}960$ values), rough semiprime $\Omega(m)=2$,
$P^-(m)>z$ ($23{,}528$), and parity-twist control
$\frac{1+\lambda(m)}2\mathbf 1[P^-(m)>z]$. In this interval rough
$m$ has $\Omega(m)\le2$ ($101^3>10^6$), so the twist control is
*exactly* the rough-semiprime set [PROVED arithmetic] — the DYAS
$S$-side. Each vector is restricted to units and normalised:
**matched local densities by construction** (total masses, whose
ratio $G/S\approx1.44$ heuristically is the parity content, are
divided out; what remains is purely where each set sits mod $M$).

Reflection correlation, the proposed observable:
$$B_t(u,v)=\langle u,\,R_{n_0}A^t v\rangle
=\sum_{a\in G}u_a\,(A^tv)_{\,n_0-a},\qquad
D_t=B_t(p,p)-B_t(p,s)$$
($p$ prime vector, $s$ semiprime/twist vector), reported relative to
the uniform baseline $B_0(u_{\rm unif},u_{\rm unif})$.

## 2. The two linear-algebra obstructions [PROVED]

**Spectrum is character sums.** $G$ is abelian, so eigenfunctions are
Dirichlet characters mod $M$ and
$$\lambda_\chi=\frac1{\pi(y)_{p\nmid M}}\sum_{p\le y,\,p\nmid M}
\operatorname{Re}\chi(p)\qquad\text{[PROVED, standard]}.$$
There is no nonabelian spectral mystery to import: "spectral gap of
the multiplicative Cayley graph" *is* "cancellation in
$\sum_{p\le y}\chi(p)$ uniformly over $\chi\bmod M$". Bourgain–Gamburd
expansion for $\mathrm{SL}_2(\mathbb Z/q)$ [PROVED lit., §6] is about
quasirandom groups with high-dimensional irreps; $(\mathbb Z/M)^\times$
has only 1-dimensional irreps and the machine has nothing to act on.

**Blindness lemma.** $B_t(u,v)$ depends on $u,v$ only through their
residue vectors mod $M$. If prime and twist vectors are equal
(matched local densities exactly), $D_t=0$ for all $t$, all $y$, all
gaps [PROVED, trivially]. Quantitatively, $R_{n_0}$ is a partial
permutation ($\|R\|\le1$), $p-s$ has mean zero, so on the zero-mean
subspace $\|A^t(p-s)\|\le\rho^t\|p-s\|$ (resp. $\rho_{\rm lazy}^t$
for the lazy walk), giving
$$|D_t|\ \le\ \|p\|_2\,\rho^t\,\|p-s\|_2\qquad\text{[PROVED]}.$$
So $D_t$ is at most the $t=0$ local-density discrepancy, contracted
by mixing. As $t\to\infty$ on a connected non-bipartite graph,
$A^ts$ and $A^tp$ both tend to uniform and $B_t(p,\cdot)$ tends to
the same local-factor value for prime and semiprime inputs. **The
walk cannot manufacture a parity difference that is not already in
the mod-$M$ distributions; it can only destroy one that is.** Any
$t$ with $\rho^t$ small enough to "use expansion" has already
thrown the signal away; any $t$ retaining signal is doing raw
residue-class counting, i.e. Type-I sieve data, where the DYAS
parity twist ($\mathscr L/W=+0.9152$ model) already applies.

## 3. No uniform spectral gap at fixed $y$ [PROVED + NUMERICAL]

**Quadratic-residue moduli.** Fix $y$. Let
$q\equiv1\pmod{8\prod_{\text{odd }p\le y}p}$ be prime (infinitely
many, Dirichlet [PROVED lit.]). Then $(2/q)=1$ ($q\equiv1\bmod8$) and
for odd $p\le y$, $(p/q)=(q/p)=1$ by quadratic reciprocity
($q\equiv1\bmod4$, $q\equiv1\bmod p$). Every generator lies in the
squares subgroup of $(\mathbb Z/q)^\times$, index $2$: graph
disconnected, eigenvalue $1$ of multiplicity $\ge2$,
$\rho=\rho_{\rm lazy}=1$, gap $0$ [PROVED]. Hence no expander family
with fixed small-prime generators over all moduli; "small primes
generate and mix mod $M$" is FALSE as a uniform statement.
First such $q$ [NUMERICAL]: $y=7$: $311,479,719,839,1009$;
$y=13$: $1559,2999,5711,6551,8089$; $y=31$: $366791,\dots$
The construction needs $q>\prod_{p\le y}p=e^{(1+o(1))y}$, so it only
forces $y\gtrsim\log q$ to avoid *this* obstruction [DERIVABLE];
the known sufficient condition is far stronger: Jao–Miller–Venkatesan
prove expansion of $\mathrm{Cay}((\mathbb Z/q)^\times,\{p^{\pm1}:p\le x\})$
under GRH for $x\ge(\log q)^B$, $B>2$, degree growing polylogarithmically
[CONDITIONAL on GRH, PROVED lit., §6]. Unconditional uniform gap at
$y=(\log q)^{O(1)}$ is OPEN and is a character-sum statement of
prime-distribution strength — and per §2, even granting it only
accelerates erasure.

**Bipartite modes.** Characters with $\chi(p)=-1$ for all $p\le y$
give $\lambda_\chi=-1$, $\rho=1$ despite connectedness
(e.g. $y=13$, $q=67,163,293,1747$ [NUMERICAL]). The lazy walk fixes
exactly this mode ($\lambda\mapsto0$) and nothing else; all gap
claims below therefore quote $\rho_{\rm lazy}$ alongside $\rho$.

**Primorial moduli exclude the generators.** If $M$ is divisible by
all $p\le y$ — the natural sieve modulus — $S_y$ is empty. With
$y$ moderately larger, $S_y$ is the few primes in $(z_M,y]$ where
$z_M$ is the largest prime factor of $M$: $M=2310=2\cdot3\cdot5\cdot7\cdot11$,
$y=13$: $S=\{13^{\pm1}\}$, generated subgroup index $24$;
$M=4620$: index $48$ [NUMERICAL, §5]. To generate at sieve scale
$z=N^{1/3}$ one needs generators up to $\gg z$, i.e. walk steps
multiplying by primes of size $N^{1/3}$ and degree $\pi(y)$ huge;
$\lambda_\chi$ is then a prime character sum at scale $y$ mod $M$,
whose cancellation is itself equidistribution input, not a free
geometric fact [DERIVABLE identification]. Abelian Cayley expansion
in general needs degree $\Omega(\log|G|)$ even with optimally chosen
generators (Alon–Roichman scale [PROVED lit., §6]); fixed-degree
abelian "expanders" do not exist as $|G|\to\infty$ in the needed
uniformity.

## 4. Reflection: wrong space, affine conjugate [PROVED]

On the full ring $\mathbb Z/M$, multiplication by a unit preserves
each gcd-stratum $\{a:\gcd(a,M)=d\}$; $A$ is block-diagonal over
strata. Prime and rough-semiprime residues live in the unit stratum.
Reflection $a\mapsto n_0-a$ is a permutation of $\mathbb Z/M$ but
moves mass between strata; restricted to units it kills the fraction
of $a\in G$ with $\gcd(n_0-a,M)>1$ — $0.500$ ($M=30$) to $0.625$
($M=2310,4620$) in §5 [NUMERICAL]. The surviving mass
$B_0(u_{\rm unif},u_{\rm unif})=\kappa/\varphi$,
$\kappa=1-\text{killed fraction}$, is a local pair-counting factor
(singular-series shape), identical for prime and twist inputs.
$\|R A-A R\|_2$ is $O(1)$, not small ($0.49$–$0.98$ at $M\le840$,
$1.70$ at $M=2310,y=13$ [NUMERICAL]): reflection and walk do not
approximately commute, so no joint eigenbasis / "reflection in the
spectral basis" simplification exists.

Conjugating a multiplicative step by reflection gives an affine map
[PROVED algebra]: with $(T_sf)(a)=f(sa)$, $(Rf)(a)=f(n_0-a)$ on
$\mathbb Z/M$,
$$RT_sR\,f(a)=f\bigl(sa+(1-s)n_0\bigr).$$
So the group generated by walk + reflection is (a subgroup of) the
affine group $a\mapsto sa+t$ mod $M$. This is the only nonabelian
lift available inside the construction, and it does not help: affine
group irreps mod $M$ are induced from additive characters, so its
spectrum is again additive+multiplicative character data mod $M$
[DERIVABLE, standard Mackey theory; not re-derived here], and its
mixing limit is uniform on orbits — erasure again, by §2's lemma
applied to the affine walk. A genuinely nonabelian lift
($\mathrm{SL}_2$ orbit, affine sieve) changes the problem to
sieving values of a polynomial/orbit, where expansion buys level of
distribution and almost-primes, not parity (§6).

## 5. Computation [NUMERICAL only]

$X=N=10^6$, interval $[5\cdot10^5,10^6]$, dense eigensolver
($\varphi\le960$), prime-modulus scan by the character formula via
discrete logs. Script/data as header; no randomness.

Composite/primorial-ish $M$ ($D_t$ relative to uniform baseline):

| $M$ | $y$ | $\varphi$ | gens $p\nmid M$ | subgrp idx | $\rho$ | $\rho_{\rm lazy}$ | refl. killed | $\|p-s\|_1$ | $D_0$ | $D_1$ | $D_5$ | $D_{21}$ |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 30 | 13 | 8 | 7,11,13 | 1 | 1.000 | 0.667 | 0.500 | 0.007 | −0.0017 | −0.0006 | −0.0000 | −2e−5 |
| 30 | 43 | 8 | 11 primes | 1 | 0.273 | 0.546 | 0.500 | 0.007 | −0.0017 | −0.0002 | −0.0000 | ~0 |
| 210 | 13 | 48 | 11,13 | 2 | 1.000 | 1.000 | 0.583 | 0.024 | −0.0016 | +0.0023 | +0.0011 | +6.5e−4 |
| 210 | 43 | 48 | 10 primes | 1 | 0.500 | 0.668 | 0.583 | 0.024 | −0.0016 | +0.0001 | +0.0000 | ~0 |
| 420 | 13 | 96 | 11,13 | 4 | 1.000 | 1.000 | 0.583 | 0.042 | −0.0018 | +0.0025 | +0.0012 | +7.2e−4 |
| 420 | 43 | 96 | 10 primes | 1 | 0.500 | 0.700 | 0.583 | 0.042 | −0.0018 | +0.0001 | +0.0000 | ~0 |
| 840 | 13 | 192 | 11,13 | 8 | 1.000 | 1.000 | 0.583 | 0.069 | −0.0018 | +0.0023 | +0.0010 | +5.8e−4 |
| 840 | 43 | 192 | 10 primes | 1 | 0.600 | 0.800 | 0.583 | 0.069 | −0.0018 | +0.0001 | +0.0000 | ~0 |
| 2310 | 13 | 480 | 13 | 24 | 1.000 | 1.000 | 0.625 | 0.130 | −0.0068 | +0.0042 | +0.0026 | +2.1e−3 |
| 2310 | 43 | 480 | 9 primes | 1 | 0.654 | 0.827 | 0.625 | 0.130 | −0.0068 | +0.0010 | −0.0000 | −4e−8 |
| 4620 | 13 | 960 | 13 | 48 | 1.000 | 1.000 | 0.625 | 0.198 | −0.0074 | +0.0046 | +0.0032 | +2.5e−3 |
| 4620 | 43 | 960 | 9 primes | 1 | 0.691 | 0.846 | 0.625 | 0.198 | −0.0074 | +0.0016 | +0.0000 | −6e−8 |

Prime moduli $q\le2000$ (character formula): $y=7$: $12/299$
disconnected ($q=311,479,719,839,1009,1129,1151,1201,1319,1511,1559,1801$),
min lazy gap over connected $0.0095$; $y=13$: $1/297$ disconnected
($q=1559$), min lazy gap connected $0.0473$, worst connected
$\rho=0.925$ ($q=1693$); $y=43$: $0/289$ disconnected, worst
$\rho=0.778$ ($q=1663$), min lazy gap $0.186$ — but $y=43$ against
$q\le2000$ is $y/\log q\approx5.7$, far from fixed-$y$ asymptotics.

Reading, all [NUMERICAL] and consistent with §2–§3, none used as proof:
(i) at $y=43$ (connected) $D_t$ decays to $\sim10^{-7}$–$10^{-10}$
relative by $t=21$ — mixing erases the prime/semiprime difference,
exactly as the contraction bound requires; (ii) at $y=13$
(disconnected primorial) $D_t$ persists and sign-flips
($D_0<0<D_1$), i.e. the residual is a coset/local-density artefact,
not a stable parity signal; (iii) $D_0$ itself is tiny
($|D_0|\le0.0074$ relative; $B_0(p,p)/{\rm base}=0.9927$ vs
$B_0(p,s)/{\rm base}=1.0000$ at $M=4620$) although the unnormalised
counts differ by factor $36960/23528=1.57$ in this interval — the
normalisation that matches local densities has already divided out
the parity content, and the graph sees only the $0.7\%$ residue
mismatch; (iv) $\rho$ at fixed $y=43$ grows with $M$
($0.27\to0.69$ over the table), gap shrinking as §3 predicts.
Single $(X,N)$; $D_0$'s sign/size at $M=4620\approx X^{0.61}$ is a
finite residue-distribution fluctuation beyond pointwise
Bombieri–Vinogradov range and is not claimed as a bias.

## 6. Literature: what expansion actually buys [PROVED lit.]

- **Abelian Cayley spectrum = character sums; GRH expansion.**
  Jao–Miller–Venkatesan: Cayley graph of $(\mathbb Z/q)^\times$ with
  small-prime generators is an expander under GRH, generator bound
  $x\ge(\log q)^B$, $B>2$, nontrivial eigenvalues
  $O(x^{1/2}\log(xq))$ against degree $\sim2\,\mathrm{li}(x)$
  [CONDITIONAL]. This is the exact graph proposed here, and its
  expansion is *equivalent in content* to prime character-sum
  cancellation — an input of prime-distribution strength, not a
  geometric free lunch. https://arxiv.org/abs/0811.0647 ;
  https://web.williams.edu/Mathematics/sjmiller/public_html/crypto/handouts/JaoMillerVenkatesan_ExpanderGraphsGRHEllCurveCrypto.pdf
- **Bourgain–Gamburd / super-strong approximation** is nonabelian:
  Cayley graphs of $\mathrm{SL}_2(\mathbb F_p)$ (prime $p$:
  Bourgain–Gamburd, via Helfgott product theorem; squarefree moduli:
  Bourgain–Gamburd–Sarnak; general: Bourgain–Varjú, Salehi
  Golsefidy–Varjú) form expander families for fixed generating sets
  of a Zariski-dense subgroup. Hypotheses (quasirandomness,
  non-elementary subgroup) fail for $(\mathbb Z/M)^\times$ by §2.
  https://arxiv.org/pdf/0911.3022 ;
  https://library.slmath.org/books/Book61/files/80sale.pdf
- **Affine sieve: expansion → level of distribution → almost-primes,
  parity barrier intact.** Bourgain–Gamburd–Sarnak's affine linear
  sieve uses congruence-graph expansion to sieve orbit values,
  producing almost-primes; Bourgain–Kontorovich state explicitly
  that sieve methods had not produced actual primes because of
  "the well-known parity barrier … sieves alone cannot distinguish
  between integers having an odd or even number of prime factors",
  and inject bilinear forms to break it in a thin-orbit setting.
  That is the correct transfer template: expansion supplies Type-I
  level; parity requires an additional bilinear/Type-II input.
  https://www.ias.edu/sites/default/files/math/avi/Bourgain_Kontorovich.pdf ;
  https://arxiv.org/abs/1307.3535
- **Parity problem** (Selberg; Tao's formulation): congruence/Type-I
  data cannot distinguish $\Omega$-even from $\Omega$-odd; the
  $(1+\lambda)$ twist matches local densities. §2 is this statement
  for the specific observable $B_t$.
  https://en.wikipedia.org/wiki/Parity_problem_(sieve_theory)
- **Abelian expander degree**: near-optimal abelian Cayley expanders
  need generating sets of size $\Theta(\log|G|)$-scale
  (Alon–Roichman and refinements); bounded-degree abelian families
  are not expanders uniformly.
  https://arxiv.org/pdf/2105.01149

## 7. Transfer analysis by scale $M$ vs $N$ [DERIVABLE / OPEN]

- $M$ fixed or polylog $N$: Siegel–Walfisz + fixed-modulus
  semiprime AP asymptotics give matched local densities,
  $D_0\to0$; graph is finite/fixed, gap irrelevant. Blind [PROVED lit.
  + DERIVABLE].
- $M=N^\theta$, $\theta<1/2$: Bombieri–Vinogradov controls residue
  distributions *on average over $M$*, not for the given $M,n_0$;
  pointwise matched densities are OPEN beyond polylog, and the
  parity twist matches Type-I data at every $\theta\le1$ (prior
  DYAS). A spectral gap for all $M\le N^\theta$ at polylog $y$ is
  GRH-strength character sums (Jao et al.) and, granted, only
  contracts $D_t$ faster. No transfer to MIN [DERIVABLE].
- $M=N^\theta$, $\theta>1/2$: residue vectors are sparse enough to
  encode actual prime locations; $D_0$ differing from $0$ at the
  needed uniformity *is* prime-vs-twist distribution in AP beyond
  BV/EH — parity-breaking input, OPEN, and assuming it via a
  "spectral" hypothesis is CIRCULAR unless the hypothesis is stated
  as character sums, where it is recognisably GRH/EH-strength and
  still twist-compatible at Type-I level.
- $M\asymp N$: $B_0(p,p)$ is essentially the Goldbach residue count
  itself rescaled — tautology, EQUIVALENT-TO-MIN content with no
  graph content; $\varphi(M)\asymp N$ vertices, mixing/degree
  requirements (§3) unmet.

In every regime the graph layer is either blind, erasive, or a
relabeling of the missing input. There is no intermediate scale
where expansion creates parity information: §2's contraction bound
is scale-free.

## 8. Rank, obstruction, next-or-kill

- **Rank:** kill / lowest priority among geometry directions.
  Retain only as (a) a diagnostic language for Type-I equidistribution
  (character sums $\sum_{p\le y}\chi(p)$), and (b) a cautionary
  example that "spectral gap" in an abelian group is not
  Bourgain–Gamburd expansion.
- **Obstruction, one line:** observable depends only on mod-$M$
  distributions (twist-matched where known), and mixing contracts
  exactly the prime-minus-twist difference one hoped to detect.
- **Next:** none within this construction. The only non-circular
  continuation is a *different* workstream: nonabelian
  ($\mathrm{SL}_2$/affine-orbit) expansion for level of distribution
  **plus** an explicitly injected bilinear/Type-II coefficient
  depending on $m$ beyond its residue class — at which point the
  parity content lives in the injected coefficient (BIL-MAIN
  territory, OPEN) and the graph is scaffolding, per
  Bourgain–Kontorovich. Do not spend Lean or compute on further
  moduli/generator tuning: §2–§3 are scale-free and already decide it.
- **MIN, BIL-MAIN, separation, Goldbach: unproved.** No constant is
  manufactured; $D_t$ numerics are not evidence for or against MIN.

## Claim ledger

| Claim | Label |
|---|---|
| Spectrum $=$ character averages $\frac1{\pi(y)}\sum\operatorname{Re}\chi(p)$ | PROVED |
| Matched local densities $\Rightarrow D_t=0$ all $t$; $\|D_t\|\le\|p\|\rho^t\|p-s\|$ | PROVED |
| Fixed $y$: infinitely many prime $q$ with all $p\le y$ QR mod $q$, gap $0$ | PROVED (Dirichlet + reciprocity) |
| Primorial $M$ excludes small generators; $M=2310,y=13$ index $24$ | PROVED / NUMERICAL |
| Reflection kills $50$–$62.5\%$ of units in table; $\|RA-AR\|=O(1)$ | NUMERICAL |
| $RT_sR$ affine; affine spectrum $=$ character data | PROVED algebra / DERIVABLE |
| $(\mathbb Z/q)^\times$ small-prime expander under GRH, $y\ge(\log q)^B$ | CONDITIONAL, PROVED lit. |
| Bourgain–Gamburd expansion transfers to $(\mathbb Z/M)^\times$ | FALSE (abelian, §2) |
| Affine-sieve expansion alone crosses parity barrier | FALSE, PROVED lit. |
| $D_t$ decay/persistence/sign-flip in table | NUMERICAL |
| Spectral gap $\Rightarrow$ MIN via reflection correlation | FALSE as deduction (§2, §7) |
| MIN / Goldbach | OPEN, unproved |

## Sources

Internal: DYAS parity-twist / MIN status (`minimum-theorem.md`,
`directive11.md`); compute `directive12_spectral_compute.py`,
data `directive12_spectral-data.json` (this workstream).
External (URLs verbatim from web search, 14 Dec 2026):
Jao–Miller–Venkatesan https://arxiv.org/abs/0811.0647 and
https://web.williams.edu/Mathematics/sjmiller/public_html/crypto/handouts/JaoMillerVenkatesan_ExpanderGraphsGRHEllCurveCrypto.pdf ;
Breuillard–Gamburd / Bourgain–Gamburd context https://arxiv.org/pdf/0911.3022 ;
Salehi Golsefidy, affine sieve and expanders
https://library.slmath.org/books/Book61/files/80sale.pdf ;
Bourgain–Kontorovich https://www.ias.edu/sites/default/files/math/avi/Bourgain_Kontorovich.pdf ;
Bourgain–Kontorovich, affine sieve beyond expansion
https://arxiv.org/abs/1307.3535 ;
abelian Cayley expanders https://arxiv.org/pdf/2105.01149 ;
parity problem https://en.wikipedia.org/wiki/Parity_problem_(sieve_theory) .
