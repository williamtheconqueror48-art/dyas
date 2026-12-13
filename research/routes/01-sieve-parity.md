# Route 1 — Sieve / parity for binary Goldbach

**Internal research note, DYAS, 13 December 2026. No proof claim.**
Context: DYAS has verified Goldbach to $10^9$ (finite check, 0 failures;
`data/summary.json`), and the operator route is conditional on GRH with
Hypothesis S circular (`research/operator-approach.md`, verdict §0). This
note asks what the sieve route would need, stated exactly, and where its
ceiling is proved to be. Every claim labelled **PROVED**,
**EQUIVALENT-TO-OPEN**, **CIRCULAR**, or **FALSE**.

## 0. Verdict

The sieve route has a *proved ceiling*, not merely a missing estimate.
Chen's $1+2$ is that ceiling's current occupant, and the parity problem
explains why no refinement of congruence (Type-I) input — including the
full Elliott–Halberstam conjecture, and including Maynard's
multidimensional weights — crosses it. What would cross it is a
parity-breaking (Type-II / Liouville-correlation) input for the specific
sequence $m=N-p$, $p$ prime. Stated in its weakest useful one-sided form
(§3) that input is strictly weaker than Goldbach itself, but it is still
open, of Hardy–Littlewood–Chowla type, and no known theorem supplies it
for a fixed even $N$. Averaged versions exist; the quantifier is wrong
for binary Goldbach, exactly as on the operator route. **No unconditional
pointwise positivity follows from this route either. [PROVED as a
statement about known inputs; the barrier is sourced in §2.]**

## 1. The ceiling: Chen $1+2$

Chen Jingrun (announced 1966, full proof 1973) proved every sufficiently
large even $N$ is $p+m$ with $p$ prime and $m$ prime or a product of two
primes — "$1+2$" — quantitatively $\gg \mathfrak S(N)N/\log^2 N$
representations, with $\mathfrak S(N)$ the Goldbach singular series
([Chen's theorem, overview](https://en.wikipedia.org/wiki/Chen%27s_theorem);
[corrected simplified proof, with the constants $2.6408$ and $3.9404$
below](https://arxiv.org/pdf/2203.07871)). **[PROVED, classical.]**

The mechanism matters for what follows. Chen counts primes $p$ for which
$m=N-p$ has no prime factor $\le N^{1/10}$ and at most one prime factor in
$(N^{1/10},N^{1/3}]$ (call this count $W(N)$; then $\Omega(m)\le3$, where
$\Omega$ counts prime factors with multiplicity). The Jurkat–Richert
linear sieve gives $W(N)\ge 2.6408\,\mathfrak S(N)N/\log^2N$. The
$\Omega(m)=3$ part is not sifted away; it is bounded by a *switching*
argument (re-summing over the large prime factor) at
$\le \tfrac12\cdot3.9404\,\mathfrak S(N)N/\log^2N$, leaving
$C_1+C_2\ge0.67\,\mathfrak S(N)N/\log^2N$ for the prime ($C_1$) and
semiprime ($C_2$) counts. The sieve never separates $C_1$ from $C_2$; it
bounds their sum from below and $C_3$ from above. That is not an accident
of Chen's constants. It is the parity problem.

## 2. The barrier, named and sourced

**Selberg's parity problem (1949).** Let $\lambda(n)=(-1)^{\Omega(n)}$ be
the Liouville function: $\lambda(p)=-1$ for primes, $\lambda(pq)=+1$ for
semiprimes. Tao's formulation: "If $A$ is a set whose elements are all
products of an odd number of primes (or all products of an even number),
then (without injecting additional ingredients) sieve theory is unable to
provide non-trivial lower bounds on the size of $A$; any upper bounds must
be off by a factor of $2$ or more" (Tao, *Open question: the parity
problem in sieve theory*, 5 June 2007,
https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/;
[statement and Selberg example](https://en.wikipedia.org/wiki/Parity_problem_(sieve_theory))).
**[PROVED as an obstruction for the stated method class; see the precise
form below.]**

The mechanism is an extremal example, not a metaphor. The two sets
$A_\pm=\{n\le x:\lambda(n)=\pm1\}$ satisfy the same sieve axioms with the
same main term $x/2$ and the same local densities $1/d$ (the multiples of
$d$ split evenly up to the Liouville summatory error, which is $o(x)$ by
the prime number theorem). Sifting by primes $\le\sqrt x$, the odd set
retains $\sim x/\log x$ elements (the primes) and the even set retains
$O(\sqrt x)$; any bound derived from congruence data alone must hold for
both, so the best lower bound is $0$ and upper bounds lose a factor $2$.
Equivalently: congruence/Type-I data cannot distinguish a sequence $a_n$
from its parity twists $a_n(1\pm\lambda(n))/2$. Polymath8b made this a
theorem about a concrete target: even under the generalised
Elliott–Halberstam conjecture, purely sieve-theoretic arguments cannot
improve the prime-gap bound $H_1\le6$, because the weight
$(1-\lambda(n)\lambda(n+2))(1-\lambda(n+2)\lambda(n+6))$ vanishes on the
desired configurations while (conjecturally, and in the precise sense of
their §8) leaving all sieve inputs unchanged
([Polymath8b, *Variants of the Selberg sieve*](https://ar5iv.labs.arxiv.org/html/1407.4897v1),
abstract and §8; [PDF](https://teorth.github.io/tao-web/papers/polymath8b/newergap.pdf)).
Tao's general form (with Brady, 2014) characterises exactly which target
properties $P(L_1(n),\dots,L_k(n))$ are obstructed: those forbidding a
Liouville sign pattern that the sieve weights cannot see
(https://terrytao.wordpress.com/2014/11/21/a-general-parity-problem-obstruction/).
Goldbach at fixed $N$ — "$m=N-p$ is prime", i.e. $\Omega(m)=1$,
$\lambda(m)=-1$, with the complementary factor already prime — forbids
the $+1$ pattern on $m$. It is squarely inside the obstruction.

Two honest qualifications. First, parity is a barrier for a *method
class* (non-negative sieve weights fed by distribution-in-progressions
data), not an impossibility theorem for Goldbach. Second, it has been
broken where the sequence itself carries extra bilinear structure:
Friedlander–Iwaniec's asymptotic sieve adds a bilinear axiom (B) to the
classical axioms and detects primes $a^2+b^4$
([*Asymptotic sieve for primes*, Ann. of Math. 148 (1998)](https://emis.de/ft/50744);
[*The polynomial $X^2+Y^4$ captures its primes*](https://archive.org/download/arxiv-math9811185/math9811185.pdf)).
The Goldbach sequence $\{N-p:p\ \text{prime}\}$ has no such known extra
structure at fixed $N$; supplying axiom (B) for it is the whole problem
(§3). **[PROVED: parity broken in thin polynomial sequences; OPEN for
Goldbach.]**

## 3. Precise sufficient statements

Fix even $N$ large. Write $C_j(N)=\#\{p<N\text{ prime}:\Omega(N-p)=j\}$
(ordered count; $C_1\approx2r(N)$). Goldbach is $C_1(N)>0$.

**Exact parity identity [PROVED, elementary].** Let $z=N^{1/3}$ and
$R(N)=\#\{p<N:P^-(N-p)>z\}$ ($P^-$ = least prime factor). On this set
$\Omega(N-p)\le2$, so it splits exactly into primes and semiprimes, and
with $L(N)=\sum_{p:\,P^-(N-p)>z}\lambda(N-p)=C_2^{\mathrm{rough}}-C_1^{\mathrm{rough}}$,
$$C_1^{\mathrm{rough}}(N)=\tfrac12\bigl(R(N)-L(N)\bigr).$$
Hence the pair
$$\text{(i)}\quad R(N)\ge c\,\mathfrak S(N)N/\log^2N\ \text{for some }c>0,
\qquad \text{(ii)}\quad L(N)\le(1-\eta)R(N)\ \text{for some }\eta>0,$$
uniformly for all large even $N$, implies $C_1(N)\ge\tfrac{\eta c}{2}
\mathfrak S(N)N/\log^2N>0$, i.e. Goldbach with the right order of
magnitude. **[Implication PROVED. Both inputs OPEN.]** Note what each
input is. (i) is a lower-bound sieve statement at sifting limit
$z=N^{1/3}$ with level of distribution $N^{1/2}$: the linear-sieve
parameter is $s=\frac{\log N^{1/2}}{\log N^{1/3}}=1.5<2$, where the
lower-bound function $f(s)=0$ — (i) is itself parity-blocked, and is
*not* implied by Chen (Chen's semiprimes may have a small factor). (ii)
is the parity-breaking input in its weakest form: not cancellation
$L(N)=o(R(N))$, merely that rough complements are not *almost all*
semiprime. It is strictly weaker than Goldbach (it is compatible with
$C_1$ being positive but tiny), yet no known result proves it pointwise
in $N$. **[EQUIVALENT-TO-OPEN in strength of difficulty, though not
logically equivalent to Goldbach; claiming either input from Type-I data
alone is FALSE by §2.]**

**Weighted form (the $\sum\lambda(n)w_N(n)$ version).** Let $w_N(m)\ge0$
be any weights supported on rough $m$ with $\Omega(m)\le2$ and
$\sum_p w_N(N-p)\ge c\,\mathfrak S(N)N/\log^2N$ (a *proved* lower bound —
this is where Chen-type weights at $z=N^{1/10}$ live, at the cost of
$\Omega\le3$ and a switching term). A sufficient parity-breaking input is
$$\sum_{p<N}\lambda(N-p)\,w_N(N-p)\ \le\ (1-\eta)\sum_{p<N}w_N(N-p)
\qquad\text{for all large even }N,$$
with the $\Omega=3$ contribution separately controlled as Chen controls
it. **[Implication PROVED given the stated support/main-term hypotheses;
the displayed inequality is OPEN.]** This is a Liouville correlation
against the complementary-prime weight — a Hardy–Littlewood–Chowla type
statement. The hybrid conjecture $\sum_{n\le x}\mu(n+h)\Lambda(n)=o(x)$
("$\mu$ on shifted primes") is the model case of exactly this difficulty
([Hardy–Littlewood–Chowla, statement and status](https://arxiv.org/html/2111.08912v3));
two-point Chowla $\sum_{n\le x}\lambda(n)\lambda(n+1)=o(x)$ is open, with
only logarithmically-averaged versions proved (Tao 2016,
[log-averaged Chowla/Elliott](https://ar5iv.labs.arxiv.org/html/1509.05422)).
Averaging over $N$ or over shifts is precisely what binary Goldbach
forbids: the quantifier is *every* large even $N$. (On terminology: no
standard "Hypothesis H4" with this content was found in the literature
searched; if H4 is programme shorthand for the displayed correlation
bound, the statement above is the precise form to attach it to. Asserting
a literature H4 would be **FALSE** as cited.)

**A naive version that is FALSE.** One might hope Chen's $W(N)$ plus
$L_W(N):=\sum_{\text{Chen set}}\lambda(N-p)=o(W(N))$ or $L_W(N)\le0$
suffices via $C_1=\tfrac12(W-L_W)-C_3$. Numerically (§5) $L_W/W\approx
+0.13$ to $+0.17$ at $N\approx10^6$–$2\times10^6$, because $C_2$ dominates
the Chen set: the Liouville sum has a *positive predicted main term*, and
any sufficient hypothesis must be stated relative to that main term, not
as cancellation to zero. **[FALSE as stated; corrected form is (ii)
above, or $L_W=L_W^{\mathrm{pred}}+o(\mathfrak S(N)N/\log^2N)$ with
$L_W^{\mathrm{pred}}$ computed from semiprime counts — the latter is
EQUIVALENT-TO-OPEN, being essentially the $C_1$ asymptotic itself.]**
Assuming the correlation bound *because* $\lambda$ "should be random"
and then deriving Goldbach is **CIRCULAR** in the same sense as
Hypothesis S on the operator route: the randomness of $\lambda$ against
this specific weight is the conjecture, renamed.

## 4. Distribution levels and Maynard weights: why they do not transfer

**Bombieri–Vinogradov / Elliott–Halberstam.** Primes have level of
distribution $\theta=\tfrac12$ (Bombieri–Vinogradov 1965: equidistribution
in progressions averaged over $q\le x^{1/2}/\log^B x$); Elliott–Halberstam
conjectures $\theta=1-\varepsilon$ for every $\varepsilon>0$, and level
$1$ in the strong form is false (Friedlander–Granville)
([BV/EH statements](https://arxiv.org/pdf/1205.5020);
[overview](https://www.edgepedia.org/bombieri-vinogradov-theorem)).
**[BV PROVED; EH OPEN.]** Raising $\theta$ improves sieve constants and
shrinks admissible tuples, but §2's obstruction is *independent of
$\theta$*: Polymath8b's ceiling $H_1\le6$ holds under generalised EH.
The closest Goldbach consequence is their conditional disjunction: under
GEH, either twin primes hold or every large even number is within $2$ of
a sum of two primes ([Polymath8b Thm 1.5](https://teorth.github.io/tao-web/papers/polymath8b/newergap.pdf)).
"EH implies binary Goldbach (via sieve)" is therefore **FALSE** as a
sieve implication; whether EH implies it by some non-sieve argument is
unknown and would itself be a parity-breaking result.

**Maynard–Tao weights.** The multidimensional Selberg sieve replaces
GPY's one-dimensional weight by $F(\log d_1/\log N,\dots,\log d_k/\log N)$
over divisors of each shift separately; with $M_k$ the variational ratio,
$M_k>2/\theta$ yields two primes in some translate of any admissible
$k$-tuple, and $M_k\gtrsim\log k$ makes $k$ large win: $H_1\le600$
(Maynard, BV only), $246$ (Polymath8b), $12$ under EH, $6$ under GEH
([Maynard–Tao/Polymath8b](https://ar5iv.labs.arxiv.org/html/1407.4897v1);
[outline](https://kskedlaya.org/ant/chap-gpy.html)). **[PROVED.]**
Transfer to Goldbach fails for a structural reason, not a technical one:
the method's power is *amplification over $k$ shifts* — it proves at
least two of $k$ numbers are prime for large $k$, never that two specified
numbers are. Goldbach fixes the pair $(p,N-p)$: the forms are affinely
dependent ($n$ and $N-n$), $k=2$ is forced, and there is no tuple to
amplify over. The weights remain divisor-sum (Type-I) weights, hence
parity-blind by construction. Any claim that Maynard weights applied to
$\{n,N-n\}$ yield $C_1(N)>0$ is **FALSE**; what they yield at best is the
GEH disjunction above. **[PROVED ceiling.]**

## 5. Computational test (DYAS range, quick)

Independent sieve computation (this note; $\Omega$ and primality to
$2\times10^6$, consistent with DYAS `data/` where they overlap:
$r(10^6)$-scale counts and $\mathfrak S$ conventions as in
`data/analysis.json`). Ordered counts $C_j(N)$ as in §3:

| $N$ | $C_1$ | $C_2$ | $C_3$ | $\sum_p\lambda(N-p)$ | Chen-set $L_W/W$ | rough $z=N^{1/3}$: $L/R$ |
|---|---|---|---|---|---|---|
| $10^6$ | 10,804 | 25,585 | 23,755 | $-224$ | $+0.167$ | $-0.299$ |
| $1{,}999{,}998$ | 43,700 | 67,078 | 30,645 | $-1{,}599$ | $+0.133$ | $-0.285$ |

Averaged over 101 even $N$ near $10^6$: mean $C_1\approx15{,}386$,
$C_1/(C_1+C_2)\approx0.34$, mean $\sum_p\lambda(N-p)\approx-262$ against
$\approx78{,}498$ primes — the unrestricted Liouville correlation is
small ($|\cdot|/\text{total}\approx0.003$), as Chowla-type heuristics
predict, while on the Chen set it is large and positive (the §3 warning).
Selberg toy at $x=10^6$: sifting by primes $\le100$ leaves $120{,}759$
rough numbers, split $78{,}473$ prime / $42{,}286$ semiprime,
$\sum\lambda=-36{,}187$; sifting to $\sqrt x$ leaves only primes. And the
congruence blindness is visible directly: multiples of $210$ up to $10^6$
split $2{,}358$ even-$\Omega$ vs $2{,}403$ odd-$\Omega$ (expected
$\approx2{,}381$ each) — Type-I data sees the total, not the split.
**[VERIFIED-TO-BOUND / computed here; evidence for the heuristics, proof
of nothing asymptotic.]** A sharper DYAS-scale test, feasible with
existing data plus an $\Omega$-sieve to $10^7$–$10^8$: track
$\max_N L(N)/R(N)$ over even $N$ in dyadic ranges and check it stays
bounded away from $1$ (input (ii)) with margin growing like the
semiprime/prime ratio predicts; a drift toward $1$ would kill (ii) as a
route even before theory does.

## 6. Lean-formalisable fragment

Finite parity toy model, core Lean (no Mathlib), in the spirit of
`research/lean/ToyOperator.lean` and DYAS's existing `ChenStatement`
(STATEMENT-ONLY). Formalisable now, with no analytic content:

1. **Parity algebra.** $\Omega$ via factor lists; $\lambda(mn)=\lambda(m)
   \lambda(n)$; $\lambda(p)=-1$, $\lambda(pq)=+1$ for primes $p,q$
   (using DYAS's `Prime`/`Semiprime`).
2. **Exact identity.** For a finite index set of primes $p$ with
   $N-p$ rough ($\Omega(N-p)\le2$ as a hypothesis), as integers:
   $2\cdot C_1^{\mathrm{rough}} = R - L$ where $R,L$ are the finite sums
   of §3; corollary: $L\le(1-\eta)R\wedge R>0\Rightarrow
   C_1^{\mathrm{rough}}>0$ over $\mathbb Q$.
3. **Information-theoretic core.** If two finite sequences $a,a'$ on
   `Fin x` have identical counts in every residue class modulo each
   $d$ in a finite set $D$ (hypothesis), then any estimator that is a
   function of those counts alone returns the same value on both —
   formalising "sieve input cannot separate the parity twists" as a
   statement about functions of congruence data, with $A_\pm$ as the
   intended instance (their congruence agreement itself is analytic and
   stays STATEMENT-ONLY).

Honest limit: (3) is trivial as logic; its content is locating exactly
which hypothesis (congruence agreement of the twists) carries the
analytic difficulty, mirroring how the operator toy locates the lossy
Cauchy–Schwarz step. **[PROVED-able fragment identified; not yet
written.]**

## 7. Ledger

| Claim | Label |
|---|---|
| Chen $1+2$, quantitative | PROVED |
| Parity obstruction for Type-I sieve weights (Selberg/Tao/Polymath8b form) | PROVED (method-class ceiling) |
| BV level $\theta=\tfrac12$ | PROVED |
| Elliott–Halberstam / GEH | OPEN (level 1 strong form FALSE) |
| EH/GEH $\Rightarrow$ binary Goldbach via sieve | FALSE (ceiling: gap 6 / Goldbach-within-2 disjunction) |
| Maynard weights transfer to fixed pair $(p,N-p)$ | FALSE (needs $k\to\infty$ amplification; weights parity-blind) |
| Exact identity $C_1^{\mathrm{rough}}=\tfrac12(R-L)$; (i)+(ii) $\Rightarrow$ Goldbach | PROVED implication |
| Inputs (i) rough lower bound at $z=N^{1/3}$, (ii) one-sided $\lambda$-correlation, pointwise in $N$ | EQUIVALENT-TO-OPEN (HLC/Chowla-type; averaged versions PROVED, wrong quantifier) |
| $L_W=o(W)$ or $L_W\le0$ on Chen set as sufficient input | FALSE (positive main term, §5) |
| Assuming $\lambda$ random against $w_N$ to get Goldbach | CIRCULAR |
| Friedlander–Iwaniec parity-breaking via bilinear axiom | PROVED for $a^2+b^4$; OPEN for Goldbach sequence |
| Numerics §5 | VERIFIED-TO-BOUND (computed; no asymptotic claim) |

The wall is the same wall as the operator route — parity /
average-to-pointwise — seen from the sieve side: congruence data
determines $C_1+C_2$ (Chen) and is provably silent on the split. A
genuinely new angle on this route must manufacture bilinear structure in
$\{N-p\}$ at fixed $N$, as Friedlander–Iwaniec did for $a^2+b^4$, or
prove the one-sided correlation (ii) by non-sieve means. Neither exists.

## Sources

- Chen 1973 ($1+2$): https://en.wikipedia.org/wiki/Chen%27s_theorem ;
  constants/mechanism: https://arxiv.org/pdf/2203.07871
- Selberg parity problem; Tao 2007:
  https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ ;
  https://en.wikipedia.org/wiki/Parity_problem_(sieve_theory)
- Tao–Brady general obstruction 2014:
  https://terrytao.wordpress.com/2014/11/21/a-general-parity-problem-obstruction/
- Polymath8b (Maynard weights, $246$/$6$, parity ceiling §8, Goldbach
  disjunction Thm 1.5): https://ar5iv.labs.arxiv.org/html/1407.4897v1 ;
  https://teorth.github.io/tao-web/papers/polymath8b/newergap.pdf
- Bombieri–Vinogradov / Elliott–Halberstam levels:
  https://arxiv.org/pdf/1205.5020 ; https://www.edgepedia.org/bombieri-vinogradov-theorem
- Friedlander–Iwaniec asymptotic sieve / $X^2+Y^4$:
  https://emis.de/ft/50744 ; https://archive.org/download/arxiv-math9811185/math9811185.pdf
- Hardy–Littlewood–Chowla / Chowla status:
  https://arxiv.org/html/2111.08912v3 ;
  https://ar5iv.labs.arxiv.org/html/1509.05422
- Maynard–Tao outline: https://kskedlaya.org/ant/chap-gpy.html
- DYAS internal: `research/operator-approach.md` (verdict),
  `data/summary.json`, `data/analysis.json` (verified to $10^9$).
