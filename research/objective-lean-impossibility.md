# Objective leg — new exact identities (Lean) + method-class impossibility synthesis

DYAS internal, 13 Dec 2026. Companion to `minimum-theorem.md`.
**Goldbach is NOT proved. Separation is NOT proved. MIN is NOT proved.**
Labels: PROVED / CONDITIONAL / HEURISTIC / OPEN / MODEL / FALSE.
Notation as in `minimum-theorem.md`: $N$ even, $z=N^{1/3}$,
$\mathscr L(N)=S(N)-G(N)$, $R=G+S$, $2G=R-\mathscr L$ [PROVED, Lean],
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.66016$. Heuristic [HEURISTIC]: $G/W\to C_2$,
$S/W\to C_2\ln2=0.45759$, $R/W\to C_2(1+\ln2)=1.11775$,
$\mathscr L/W\to C_2(\ln2-1)=-0.20257$.
**(MIN)** $\exists c>0$: $\mathscr L(N)\le -cW(N)$ for all large even $N$.

Headline, in three parts of *different* logical status — conflating
them is the main error to avoid:

1. **PROVED (narrow):** the linear-sieve functions $f,F$ are sharp for
   abstract sequences satisfying only Type-I sieve axioms at level
   $D=N^\theta$. Hence no deduction from those axioms alone gives a
   lower constant for $R/W$ above $A(\theta)\le 2C_2\ln2=0.9152$
   ($\theta\le1$), or an upper constant below $2C_2/\theta\ge1.3203$.
2. **MODEL (parity split):** the axioms do not see the split
   $R=G+S$. Assigning the extremal sifted mass entirely to even
   $\Omega$ gives a model of the axioms with $G'=0$,
   $S'/W=\mathscr L'/W=+0.9152$, violating MIN, QG, SEP and BL1(ii)
   for every $c,\eta>0$. This is a countermodel to *deduction from
   the axioms*, not a literal arithmetic sequence.
3. **HEURISTIC (literal twist):** the concrete twisted sequence
   $(1+\lambda(m))a_m$ has those counts [MODEL arithmetic from the
   heuristic constants], and Möbius randomness predicts it has the
   same Type-I data. For *this* sequence $\mathcal A=\{N-p\}$ that
   prediction is itself an open $\lambda$-correlation statement.
   So "Type-I methods cannot prove MIN" is proved relative to the
   axiom class in (1)–(2), and heuristic for the informal class of
   all sieve-flavoured arguments. It is **not** a theorem that
   MIN/Goldbach is unprovable, nor that GRH/EH do not imply MIN as
   material implications.

Prior DYAS files sometimes compress (1)–(3) into "PROVED for method
class" (e.g. `separation-lower-upper.md` §3, `minimum-theorem.md` §0).
This note refines that label: the $A\le0.9152$ ceiling is proved;
the $B\ge0.9152$ ceiling for upper bounds on $S$ is proved only in
the abstract axiom-plus-parity-split model, and heuristic for
literal sequences. The practical conclusion is unchanged.

## 1. The method class, formalised

Fix even $N$, $z=N^{1/3}$, $\mathcal A$ the complement sequence
$a_m=\mathbf 1_{m=N-p,\ p\le N/2\text{ prime}}$, $X=\pi(N/2)$.
**Type-I data at level $\theta$** is the following package, for
squarefree $d\mid P_z$, $(d,2N)=1$, $d\le D=N^\theta$:

- densities $g(d)$ (here $g(\ell)=1/(\ell-1)$ for odd $\ell\nmid N$,
  $g(\ell)=0$ for $\ell\mid2N$, multiplicative);
- remainders $r_d=\sum_{d\mid m}a_m-g(d)X$ and bounds on them
  (individual, or averaged $\sum_{d\le D}|r_d|$ as in
  Bombieri–Vinogradov / Elliott–Halberstam);
- nonnegativity $a_m\ge0$, support $m\le N$, and the exact
  identities $R=G+S$, $\mathscr L=S-G$, $G,S,R\ge0$.

**Class $\mathcal C(\theta)$** = deductions of bounds on $R,S,G$ or
$\mathscr L$ from that package alone. A bound proved in
$\mathcal C(\theta)$ must hold for *every* abstract nonnegative
sequence satisfying the same axioms (same $g,X$, remainder bounds of
the same strength), because the axioms are all the proof uses.
That universal quantification over abstract sequences is what makes
impossibility statements provable at all; without it, "sieve
methods" is an informal sociological class and impossibility is
only heuristic (Tao, Polymath8b §8, §4 below).

**Included** [PROVED identification]: linear sieve
(Rosser–Iwaniec weights $\lambda^\pm_d$, $d\le D$), Selberg/Brun
upper-bound sieves, fundamental lemma, BV ($\theta=1/2$) and
EH/GEH ($\theta\to1$) *as remainder inputs*, nonnegative
Maynard–Tao-type weights insofar as their evaluation uses only
distribution in arithmetic progressions, Chen-type weighted counts
insofar as the subtracted terms are upper-bounded by sieve/Type-I
data, switching insofar as it replaces $S$ by prime-in-AP counts
estimated by Type-I data plus positivity. Note the subtlety:
dispersion / bilinear Kloosterman estimates used *to prove* a
remainder bound do not exit the class — what matters is the form
of the conclusion fed into the sieve, not the machinery behind it.
BV itself is proved by dispersion; its output is Type-I data.

**Excluded** (each is a potential parity-breaking input, all OPEN
at the needed strength for fixed $N$): Type-II bilinear sums with
two medium factors and arbitrary coefficients
$\sum_{r\sim N^u}\alpha_r\sum_s\beta_s\mathbf 1_{N-rs\text{ prime}}$
retained signed; Harman's asymptotic sieve Type-II pieces;
Friedlander–Iwaniec-type bilinear axioms; exact spectral formulae
(Motohashi) with phases retained; minor-arc estimates for the
Goldbach exponential sum at a single $N$; pointwise
$\lambda$-correlation / Chowla-type input
$\sum_p\lambda(N-p)$ itself; algebraic-geometry input
(Friedlander–Iwaniec $a^2+b^4$ paradigm). GRH as a logical
hypothesis is also outside $\mathcal C(\theta)$: only its known
consequence "distribution at $\theta=1/2$" is inside. Nothing here
shows GRH $\not\Rightarrow$ MIN; it shows the $\theta$-only route
from GRH cannot reach MIN.

$\theta>1$ is not a stronger hypothesis of the same type [FALSE as
a hypothesis]: moduli exceed the sequence length, $g(d)X$ ceases to
approximate $\sum_{d\mid m}a_m$ in any usable averaged sense, and
EH at $\theta\to1$ is the endpoint of the scale.

## 2. The parity-twist extremal, formal statement

Let $\lambda(m)=(-1)^{\Omega(m)}$. On $z$-rough $m\le N$,
$\Omega(m)\in\{1,2\}$ [PROVED, cube classification, Lean], so
$\lambda=-1$ exactly on the $G$-terms and $+1$ exactly on the
$S$-terms. Define twisted weights on complements
$a_m^+=(1+\lambda(m))a_m$, $a_m^-=(1-\lambda(m))a_m$. Their
rough counts are [PROVED arithmetic, given $G,S$]:

| sequence | $G'$ | $S'$ | $R'$ | $\mathscr L'$ | $\mathscr L'/W$ [HEURISTIC] |
|---|---|---|---|---|---|
| untwisted | $G$ | $S$ | $G+S$ | $S-G$ | $-0.20257$ |
| $a^+$ (even twist) | $0$ | $2S$ | $2S$ | $+2S$ | $+2C_2\ln2=+0.9152$ |
| $a^-$ (odd twist) | $2G$ | $0$ | $2G$ | $-2G$ | $-2C_2=-1.3203$ |

Convex combinations span $\mathscr L'/W\in[-1.3203,+0.9152]$
[MODEL], containing $0$ and positive values. The even twist
violates MIN ($\mathscr L'\le-cW$) for every $c>0$, QG ($G'\ge c_GW$),
SEP, and BL1(ii) ($\mathscr L'/R'=+1>1-\eta$ for every $\eta>0$)
[PROVED, from the table].

**Conditional impossibility [PROVED logic].** *If* $a^+$ satisfied
the same Type-I axioms as $a$ at level $\theta$ (same $g,X$,
remainder bounds of the same strength, error $o(W)$ at the sifted
scale), *then* no proof in $\mathcal C(\theta)$ could establish
MIN, QG, SEP or BL1(ii) for $a$: the same deduction applied to
$a^+$ would prove a false statement about $a^+$. This holds at
every $\theta\le1$ simultaneously, because the twist's counts do
not depend on $\theta$; raising the level only strengthens the
axioms the twist must match, and the extremal value $+0.9152$ is
already attained at the endpoint $\theta=1$ (see §3). Weakening
$c$ does not help: the twist sits at $+0.9152$, on the wrong side
of $-c$ for every $c>0$ [PROVED arithmetic]. The gap is not the
heuristic margin $0.20257$; it is the full distance from
$+0.9152$ to below $0$.

**Status of the antecedent.** For the literal twist of this
$\mathcal A$, matching remainders means
$\sum_{d\mid N-p}\lambda(N-p)$ over primes $p$ in the relevant
residue classes is small at level $d\le N^\theta$ — a
$\lambda$-correlation in arithmetic progressions against a prime
weight, Chowla-type, **OPEN** pointwise in $N$. Möbius randomness
predicts it [HEURISTIC]. Contrast $a_m\equiv1$: there the twist's
Type-I data matching *is* provable (summatory $\lambda$ is $o(x)$,
PNT-equivalent; GRH gives power saving in progressions), which is
Selberg's original example. The prime weight in $\mathcal A$ is
exactly what promotes the antecedent from theorem to conjecture.
Hence the literal twist is a MODEL, and any claim of the form
"the twist *has* the same Type-I data" for $\mathcal A$ must be
labelled HEURISTIC, not PROVED.

## 3. What is actually proved: linear-sieve sharpness

The Jurkat–Richert / Iwaniec linear sieve gives, from Type-I data
at level $D$ with $s=\log D/\log z=3\theta$ [PROVED lit.; constants
derived in `separation-lower-upper.md` §§1–2]:
$$XV f(s)\le R\le XV F(s),\qquad XV/W\to3e^{-\gamma}C_2=1.1120,$$
$f(s)=0$ for $s\le2$, $f(s)=2e^\gamma\log(s-1)/s$ for $2\le s\le4$,
$F(s)=2e^\gamma/s$ for $1\le s\le3$. In $W$-units:
$$R/W\ge A(\theta):=\frac{2C_2\log(3\theta-1)}{\theta}\ (\theta>2/3),
\qquad R/W\le\frac{2C_2}{\theta}.$$
$f,F$ are **best possible given only the Type-I axioms**
[PROVED lit.: Selberg's parity examples / extremal sequences
attain them; this is the rigorous content of the parity problem
for the linear sieve]. Therefore:

- Any lower bound $R\ge AW$ deducible in $\mathcal C(\theta)$ has
  $A\le A(\theta)$, and $A(\theta)$ is increasing on $(2/3,1]$ with
  $A(1)=2C_2\ln2=0.9152$. At BV level $\theta=1/2$, $A=0$:
  no positive lower bound at all [PROVED].
- Any upper bound $R\le BW$ deducible in $\mathcal C(\theta)$ has
  $B\ge2C_2/\theta\ge1.3203$ [PROVED]. (Provable today:
  $B=2.6406$ at $\theta=1/2$.)
- The frontier for MIN via $R\ge AW$, $S\le BW$ is $A>2B$
  [PROVED, Lean `frontier_implies_min`]. Even granting EH
  ($\theta\to1$, $A=0.9152$) one needs $B<0.45759$, i.e. an upper
  bound on $S$ *below its heuristic value* — impossible if the
  heuristic limit holds [HEURISTIC bound], and in the abstract
  model of §2 the best Type-I upper constant for $S$ is
  $B\ge0.9152$, giving $A-2B\le-0.9152$ [MODEL]. Both sides of the
  frontier are parity-breaking; there is no constant slack to
  trade (`minimum-theorem.md` §2).

The step from "$f$ sharp for $R$" to "$B\ge0.9152$ for $S$" is the
one place where the label drops from PROVED to MODEL: sharpness
supplies an abstract sequence satisfying the axioms with sifted
count $\approx0.9152W$; declaring all of that mass even-$\Omega$
($G'=0$, $S'=R'$) is consistent with the axioms plus the split
identities, since the axioms never mention $\Omega$. It is not
supplied as a literal subsequence of complements $N-p$ with
matching remainders — that is the open antecedent of §2. For
proof-theoretic purposes (no deduction from axioms) the model
suffices; for arithmetic purposes (a real sequence fooling every
sieve argument) it does not, and is not claimed.

## 4. Tao and Polymath8b: the heuristic form, stated by their authors

**Tao, "Open question: the parity problem in sieve theory"
(2007).** Statement: if $A$ consists of numbers with $\Omega$ of
fixed parity, sieve theory (without additional ingredients) gives
no nontrivial lower bound for $|A|$, and upper bounds are off by a
factor $\ge2$. Mechanism: $\lambda$ is orthogonal to smooth sets /
divisor sums; multiplying a putative divisor-sum lower bound by
the nonnegative weight $(1+\lambda(n))$ (which vanishes on the
odd-$\Omega$ target) shows the main term cannot be positive.
Tao presents this as a problem/heuristic principle, not a theorem
about a formally delimited class: the orthogonality inputs are
PNT/GRH-level for $\lambda$ against smooth weights, and the
argument shows where sieve main terms must cancel, not that every
conceivable sieve-flavoured proof fails. Our §2 is the same
argument with weight $(1+\lambda(N-p))$; the extra prime weight
is why our antecedent is open while Tao's smooth case is not.

**Polymath8b, "Variants of the Selberg sieve…" §8.** Under
generalised Elliott–Halberstam, $H_1\le6$; §8 argues $6$ is best
possible from purely sieve-theoretic considerations. The weight
$\omega(n)=(1-\lambda(n)\lambda(n+2))(1-\lambda(n+2)\lambda(n+6))$
vanishes on the target set $A'$ (two of $n,n+2,n+6$ prime), while
Möbius randomness predicts the $\omega$-weighted discrepancies and
main terms match the unweighted ones, so a sieve proof of
$H_1\le4$ would also prove a positive weighted count that is
actually $0$. The authors' own labels are explicit: "heuristically,
at least", "seems to block", and they note stronger (bilinear)
sieve axioms could circumvent the barrier. So Polymath8b §8 is a
**conditional/model obstruction**, not an unconditional
impossibility theorem — exactly parallel to §2 here, with
$\omega$ in place of $(1+\lambda(N-p))$ and GEH in place of
$\theta\le1$ Type-I data. The Goldbach analogue: distribution
hypotheses alone (EH/GEH) do not yield a fixed-$N$ prime pair or
MIN by any argument whose only inputs are those distribution
estimates [MODEL; ceiling PROVED for the axiom class of §1].

## 5. New exact identities formalised in Lean (objective leg)

`lean/ObjectiveAttempt.lean` (core Lean 4.36, no Mathlib,
standalone; half-range infrastructure copied from
`LiouvilleLimit.lean`, namespace renamed, per that file's
convention). **Verified: `~/.elan/bin/lean ObjectiveAttempt.lean`
exits 0; `#print axioms` on all headlines shows only `propext`,
`Classical.choice`, `Quot.sound`; no placeholders.** These are
exact finite identities — they break no parity barrier and prove
no bound; their content is that the ordered/full-range objects
differ from the half-range ones by exactly two correction terms,
both supported in the upper band.

**(a) Ordered identity with corrections [PROVED, `LFull_eq`].**
For even $N\ge4$, $z^3\le N<(z+1)^3$:
$$\sum_{\substack{p<N\\ p\ \mathrm{prime}}}\rho_z(N-p)\lambda(N-p)
= S_{\mathrm{ord}}-G_{\mathrm{ord}}+\mathrm{SmallGold}-\mathrm{UnitCount},$$
where $G_{\mathrm{ord}},S_{\mathrm{ord}}$ are the ordered ($p<N$)
Goldbach / rough-nonprime counts,
$\mathrm{SmallGold}$ counts ordered Goldbach pairs whose prime
complement $q=N-p$ is not $z$-rough — proved equivalent to
$q$ prime, $q\le z$ (`smallInd_eq_one_iff`) — and
$\mathrm{UnitCount}$ counts $p=N-1$ prime (complement $1$:
$z$-rough, non-prime, sign $0$, but counted by $S_{\mathrm{ord}}$).
The naive ordered identity without corrections is FALSE:
$\rho_z$ kills small prime complements $q\le z$, and the unit
complement contributes $0$ to the sum but $1$ to $S_{\mathrm{ord}}$.
Companions [PROVED]: $R_{\mathrm{ord}}=G_{\mathrm{ord}}-
\mathrm{SmallGold}+S_{\mathrm{ord}}$ (`ROrd_eq`, pure Bool algebra
termwise) and
$R_{\mathrm{ord}}-\mathscr L_{\mathrm{full}}
=2(G_{\mathrm{ord}}-\mathrm{SmallGold})+\mathrm{UnitCount}$
(`ROrd_sub_LFull`), the ordered analogue of $2G=R-\mathscr L$.

**(b) Band split [PROVED, `LFull_eq_Lscript_add_LUpper`].**
$\mathscr L_{\mathrm{full}}=\mathscr L+\mathscr L_{\mathrm{upper}}$
(half range $p\le N/2$ plus upper band $N/2<p<N$), and both
corrections live in the upper band: small-prime terms have
$p>N/2$ since $q\le z<N/2$ (`gt_half_of_smallInd_eq_one`), unit
term has $p=N-1>N/2$ (`gt_half_of_unitInd_eq_one`). This is why
the half-range identity $\mathscr L=S-G$ needs no correction.

**(c) Window moment [PROVED, `window_Lscript_eq`,
`window_Lscript_expansion`, `sumInt_fubini`].** For any finite
list of even $N\ge4$ with cube-root choices $z(N)$,
$\sum_{N\in\text{window}}\mathscr L(N)
=\sum S-\sum G$ exactly, with termwise double-sum expansion
$\sum_N\sum_{p\le N/2}(\mathrm{semiInd}-\mathrm{goldInd})$ and a
general finite Fubini swap for the integer sums. (Averaged bias
is thus exact bookkeeping; the pointwise content remains the
sup-deviation problem of `minimum-theorem.md` §5.)

Numeric checks printed on build (`#eval`), corrections nonzero:
$N=12,z=2$: $\mathscr L_{\mathrm{full}}=-1$, $S_{\mathrm{ord}}=2$,
$G_{\mathrm{ord}}=2$, $\mathrm{SmallGold}=0$, $\mathrm{UnitCount}=1$
(unit complement $12-11=1$);
$N=100,z=4$: $-9=2-12+1-0$ (small complement $100-97=3\le4$);
$N=1000,z=10$: $-36=19-56+1-0$. Each line also satisfies
$R_{\mathrm{ord}}=G_{\mathrm{ord}}-\mathrm{SmallGold}+S_{\mathrm{ord}}$
and $\mathscr L_{\mathrm{full}}=\mathscr L+\mathscr L_{\mathrm{upper}}$
[VERIFIED-TO-BOUND at these $N$; identities PROVED in general].
Not formalised, not claimed: any bound on $\mathrm{SmallGold}$
(elementarily $\le\pi(z)$, negligible against $W$, but no bound
is proved in the Lean file) — the identity is exact regardless.

## 6. Synthesis

| claim | status |
|---|---|
| $A(\theta)\le0.9152$ ceiling for Type-I lower bounds on $R/W$, all $\theta\le1$ | PROVED (linear-sieve sharpness) |
| Twist counts $G'=0$, $\mathscr L'/W=+0.9152$ | PROVED arithmetic; constant HEURISTIC |
| No deduction from Type-I axioms proves MIN/QG/SEP/BL1(ii) | PROVED (abstract countermodel, §2–3) |
| Literal twist $(1+\lambda)a$ has same Type-I data for $\mathcal A$ | HEURISTIC / OPEN (Chowla-type) |
| "Sieve methods" informally cannot prove MIN, even under EH/GEH | MODEL (Tao; Polymath8b §8, authors' labels) |
| GRH/EH do not imply MIN (material implication) | OPEN — not shown, not claimed |
| Ordered identity + corrections, band split, window moment | PROVED (Lean, exit 0, standard axioms) |
| MIN / separation / Goldbach | OPEN, unproved |

The impossibility is therefore **proved as a statement about a
formalised axiom class, and a model/heuristic as a statement
about arithmetic sequences and informal method classes** — the
same dual status as Polymath8b's gap-6 barrier. What would break
it is unchanged: a genuinely parity-sensitive input at fixed $N$
(Type-II/Harman signed bilinear control, spectral phases, or
pointwise $\lambda$-correlation), each OPEN at the required
strength. Raising $\theta$, weakening $c$, smoothing, averaging,
or passing to the ordered sum (§5) does not cross the wall: the
twist value $+0.9152$ is $\theta$-independent, $c$-independent,
and the ordered identity's corrections are exact finite terms,
not signed mass.

## Sources

Internal: `minimum-theorem.md`, `liouville-limit.md`,
`liouville-limit-obstruction-spectral.md` §3.3,
`separation-lower-upper.md` §§1–3, `separation-attempt.md`,
`lean/LiouvilleLimit.lean`, `lean/MinimumTheorem.lean`,
`lean/ObjectiveAttempt.lean` (new).
External: Tao, "Open question: the parity problem in sieve
theory", https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ ;
D.H.J. Polymath, "Variants of the Selberg sieve, and bounded
intervals containing many primes" (Polymath8b), §8,
https://ar5iv.labs.arxiv.org/html/1407.4897v1 and
https://teorth.github.io/tao-web/papers/polymath8b/newergap.pdf .
Linear-sieve $f,F$ sharpness and constants as cited in prior DYAS
files (`separation-lower-upper.md` §1: Jurkat–Richert/Iwaniec).
