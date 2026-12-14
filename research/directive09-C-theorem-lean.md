# DYAS Directive 09, Workstream 3 — narrowest weakest sufficient restricted Type-II statement + Lean

Inputs: `bilinear-main-structure.md`, `bilinear-closure.md`,
`directive05-pos.md`, `directive06-missionB.md`,
`directive08-bivariate-C.md`; Lean `PosTheorem.lean`,
`BilinearClosure.lean`, `MobiusBilinear.lean`.
**Goldbach is NOT proved. MIN is NOT proved. BIL-MAIN is NOT
proved. The estimate below is OPEN.** Labels: PROVED /
DERIVABLE / HEURISTIC / OPEN / CIRCULAR / EQUIVALENT-TO-MIN /
REDUCED / CONDITIONAL.

## Verdict

The narrowest weakest sufficient form found is **BIL-MAIN
unchanged, with BIL-TAIL weakened from a per-dyadic-block
absolute bound to a single one-sided aggregate bound**, on the
exact specific coefficients only ($\mu(b')$ against the unsigned
$z$-smooth squarefree cofactor indicator), odd support only,
diagonal included (removable at $o(W)$ cost):

> **(R09)** There exist fixed $\eta,\tau\in\mathbb R$ with
> $\tau<\eta$ and $N_0$ such that for every even $N\ge N_0$,
> $$S_{\rm main}^{\rm odd}(N)\le-\eta\,W(N),\qquad
> S_{\rm tail}^{\rm odd}(N)\le\tau\,W(N),$$
> with $S_{\rm main}^{\rm odd},S_{\rm tail}^{\rm odd}$ exactly
> as in §1. [OPEN. Implication to MIN / quantitative Goldbach
> PROVED, §3, kernel-checked.]

Classification: **CONDITIONAL** (implication proved),
**OPEN** (estimate unproved), **REDUCED only in form** — the
tail clause is strictly weaker than BIL-TAIL and the support is
narrowed to the exact nonzero odd terms — but **not reduced in
parity content**: the main clause *is* BIL-MAIN, is false in the
Type-I parity-twist countermodel, and is EQUIVALENT-TO-MIN
modulo the tail clause (§4). It is independently meaningful as
a specific-coefficient reflected estimate (falsifiable, fixed
constants, no existential main term), and it is not circular as
stated; it becomes circular only if $\eta,\tau$ are allowed to
depend on $N$ or on the sums themselves. No narrower sufficient
statement was found that does not either restate MIN, lose the
sign, or leave an uncontrolled unsigned mass (§5).

## 1. Exact statement, fully quantified

Fix once, for every even $N$:

- $z=\lfloor N^{1/3}\rfloor$, i.e. $z^3\le N<(z+1)^3$;
- $J$ maximal with $B_0:=2^J\le\sqrt N$, i.e.
  $B_0^2\le N<4B_0^2$, $c_B:=B_0/\sqrt N\in(1/2,1]$
  (the Directive 05/06 convention; Directive 08's variant moves
  the one boundary dyadic block across the split, an
  $O(W/\log N)$ heuristic shift that must be assigned to exactly
  one side — here the block $B_0<b'\le2B_0$ is in the tail);
- $W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)>0$,
  singular factor included in the normalisation, so uniformity
  below is uniformity *with* that factor;
- coefficient, for integers $b',d_1\ge1$:
  $$\kappa_N(b',d_1)=\mu(b')\cdot
  \mathbf 1\bigl[b'\text{ odd},\ d_1\text{ odd},\
  d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\
  N/2\le b'd_1\le N-2\bigr],$$
  sign $\mu(b')\in\{-1,0,1\}$ only ($b'$ squarefree on the
  support), $d_1$ unsigned, no $\lambda(d_1)$, no arbitrary
  $\alpha,\beta$, no $a>1$ variable (that mass is
  $E_{\rm square}=O(\sqrt N)=o(W)$, separate);
- prime condition kept separate from the coefficient:
  $q=N-b'd_1$ prime. On odd support $q$ is odd, $3\le q\le N/2$
  (the interface bound $b'd_1\le N-2$ sharpens to $\le N-3$
  automatically); $q=2$ is exactly the even-support diagonal,
  excluded here;
- $$S_{\rm main}^{\rm odd}(N)=
  \sum_{1\le b'\le B_0}\sum_{d_1\ge1}\kappa_N(b',d_1)\,
  \mathbf 1[N-b'd_1\text{ prime}],\qquad
  S_{\rm tail}^{\rm odd}(N)=
  \sum_{B_0<b'\le N}\sum_{d_1\ge1}\kappa_N(b',d_1)\,
  \mathbf 1[N-b'd_1\text{ prime}]$$
  (finite sums: the interval forces $d_1\le N$, and $b'>N$ terms
  vanish identically; $d_1\asymp N/b'$ is forced, not an
  independent dyadic variable);
- **gcd/diagonal:** $(d_1,b')=1$ is imposed, but
  $\gcd(b'd_1,N)=1$ is *not* imposed and is false in general:
  on every nonzero term $\gcd(b'd_1,N)\in\{1,q\}$ with $q\mid N$
  the diagonal case [PROVED, `bilinear-closure.md` §1,
  kernel-checked counterexample $N=10$, $b'=5$, $d_1=1$].
  Diagonal terms are **included** in both sums as written.
  Removing them (imposing $\gcd(b'd_1,N)=1$) changes each sum
  by $o(W)$ [PROVED bound: grouped diagonal $O(\omega(N))$ in
  the full dual sum, $O(\omega(N)\tau(N))$ per dyadic block,
  Directive 08 §6.1], so the coprime-restricted variant is
  equivalent at the cost of an arbitrarily small constant
  eventually; the included form is primary because it needs no
  extra error term in the statement.
- **Odd restriction cost:** the unrestricted $a=1$ sums
  $S_{\rm main},S_{\rm tail}$ of prior DYAS differ from the odd
  sums only by even $b'$ or $d_1$ terms, which force $q=2$,
  $m=b'd_1=N-2$ fixed, at most $\tau(N-2)$ representations:
  $S_{\rm main}^{\rm odd}=S_{\rm main}+O(\tau(N))$,
  $S_{\rm tail}^{\rm odd}=S_{\rm tail}+O(\tau(N))$ [PROVED
  counting], $o(W)$ either way.
- **Quantifiers:** $\eta,\tau,N_0$ absolute constants,
  independent of $N$, of $\omega(N)$, of $c_B$, and of any dyadic
  block; **every** even $N\ge N_0$ (not almost all, no
  exceptional set, no averaging over a window, no density);
  one-sided upper bounds only — no absolute value, no lower
  bound, no asymptotic, no main-term subtraction, no per-block
  statement. Negative order $W$ is carried by the pair:
  $S_{\rm main}^{\rm odd}+S_{\rm tail}^{\rm odd}\le-(\eta-\tau)W$
  with $\eta-\tau>0$ fixed. The weakest sufficient constant
  condition is exactly $\tau<\eta$; the heuristically expected
  regime is the canonical normalisation $\eta>0$,
  $0\le\tau<\eta$ (main negative order $W$, tail at most small
  positive order $W$), with heuristic ceiling
  $\eta\to C_2(1-\ln2)=0.2025725$, $\tau\to0^+$ [HEURISTIC,
  Directive 04/06]. Allowing $\tau<0$ (tail also negative order
  $W$) or $\eta\le0$ is a logical weakening of one clause paid
  for by strengthening the other; it is not the expected regime
  and is recorded only to mark the exact weakest form.

Equivalent $m$-coordinate form of the main clause [PROVED
regrouping, Directive 05 §1 / Directive 06 §1]:
$S_{\rm main}^{\rm odd}=\sum_{q\le N/2\text{ prime}}c_{\rm main}(N-q)$
up to the $O(\tau(N))$ even diagonal, where for
$m=N-q=st$ squarefree ($s$ $z$-smooth part, $t$ $z$-rough part)
$c_{\rm main}(m)=\mu(t)M_s(B_0/t)$,
$M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$, nonzero only for $t=1$ or
$t=r$ prime, $z<r\le B_0$; i.e. $S_{\rm main}=-R+T_1$ with $R$
the rough-$b'$ part, $T_1$ the smooth-$b'$ part, cancellation
scale-wise in $\alpha=\log b'/\log N$ (smooth alone for
$\alpha<1/3$, smooth/rough cancellation for
$\alpha\in[1/3,1/2]$), never termwise in $m$ and never
$P$ versus $E$ separately (fixed-constant $P\ge p_0W$,
$E\le e_0W$ is heuristically false, Directive 05). This form
narrows the $m$-support to non-rough $m$; it does not narrow
the estimate's strength.

## 2. Relation to BIL-MAIN / BIL-TAIL: replacement, strictly weaker tail

- Main clause of (R09) **is** BIL-MAIN (modulo the proved
  $O(\tau(N))$ odd-restriction difference, absorbed by any
  $\eta'<\eta$ eventually). Not a replacement for it; no
  weakening of the main clause is claimed.
- Tail clause **replaces** BIL-TAIL
  ($|S(B)|\le\delta W/\log N$ for every dyadic
  $\sqrt N<B\le N$) by its one-sided aggregate consequence.
  BIL-TAIL $\Rightarrow$ tail clause with
  $\tau=\delta/(2\ln2)+o(1)$ (block count
  $\le\log N/(2\ln2)+1$, triangle inequality [PROVED,
  `bilinear-closure.md` §3]; rational sufficient form
  $\eta>(50/69)\delta$). Converse is false already at the
  abstract sequence level: dyadic blocks $+W,-W$ cancel in the
  aggregate while violating every per-block absolute bound, and
  a tail $\ll-W$ satisfies the one-sided clause while violating
  BIL-TAIL [PROVED, abstract counterexamples]. So (R09) is
  strictly weaker than BIL-MAIN + BIL-TAIL as a pair of
  sequence statements. Whether the literal tail can exploit
  that slack is unknown [OPEN]; heuristically the literal tail
  is $o(W)$, so both forms are heuristically true with room.
- (R09) is **not** implied by MIN: abstractly,
  $S_{\rm main}=+W$, $S_{\rm tail}=-2W$ gives
  $\mathscr L\approx-W$ (MIN) while violating the main clause
  for every $\eta>0$ [PROVED, abstract; kernel-checked instance
  in Lean, §6]. So (R09) is strictly stronger than MIN as
  stated — it asserts *where* the negative mass sits
  (main range, $\alpha\le1/2$), which is exactly the
  density-profile content. Conversely MIN + tail clause
  $\Rightarrow$ main clause with $\eta=c+\tau$ up to $o(1)$
  (from $\mathscr L=S_{\rm main}+S_{\rm tail}+o(W)$), i.e.
  **main clause is EQUIVALENT-TO-MIN modulo the tail clause**
  [PROVED implication both ways], same status as BIL-MAIN
  modulo BIL-TAIL, with the modulo now weaker.

## 3. Conditional implication to MIN and quantitative Goldbach [PROVED]

Assume (R09) with constants $\eta>\tau$, and the exact
decomposition [PROVED text identity + kernel-checked dyadic
partition, `bilinear-closure.md` §2; supplied as hypothesis
`hdecomp` in Lean]
$$\mathscr L(N)=S_{\rm main}^{\rm odd}(N)+S_{\rm tail}^{\rm odd}(N)
+\mathrm{err}(N),\qquad
\mathrm{err}=E_{\rm square}+O(\tau(N))\text{ even diagonal},$$
$|\mathrm{err}(N)|\le\varepsilon W(N)$ eventually for every
fixed $\varepsilon>0$ [PROVED bounds
$|E_{\rm square}|\le\sqrt N+1$, diagonal $O(\tau(N))$;
$\sqrt N=o(W)$ analytic]. Then for all large even $N$,
$$\mathscr L(N)\le-\eta W+\tau W+\varepsilon W
=-(\eta-\tau-\varepsilon)W(N).$$
Choosing e.g. $\varepsilon=(\eta-\tau)/2$ gives MIN with the
explicit constant $c=(\eta-\tau)/2>0$; letting
$\varepsilon\to0$ through the eventual bound gives any
$c<\eta-\tau$ eventually. Since $\mathscr L=S-G$, $S\ge0$,
$G\ge-\mathscr L\ge cW$: quantitative Goldbach with the same
$c$, no constant lost in MIN $\Rightarrow$ QG [PROVED].
Examples: $\eta=0.10$, $\tau=0.05$ (aggregate tail allowance,
vs $\tau\approx0.036$ that BIL-TAIL at $\delta=0.05$ would
give) $\Rightarrow$ any $c<0.05$ eventually, $c=0.025$ at the
explicit $\varepsilon=(\eta-\tau)/2$ threshold; heuristic
limits $\eta\to0.2025725$, $\tau\to0^+$ give any
$c<0.2025725$ [HEURISTIC ceiling]. All constant loss is the
tail allowance $\tau$ and the $o(1)$ error; there is no
$\log N$ loss because no per-block bound is summed.

## 4. Independent meaning vs equivalence/circularity audit

Criteria used: **REDUCED** = strictly weaker than the prior
pair by a proved one-way implication with abstract
counterexample to the converse, on restricted
support/coefficients; **CONDITIONAL** = implication to
MIN/QG proved with constants, estimate itself a hypothesis;
**OPEN** = no known input proves the estimate at any admissible
constants; **CIRCULAR** = constants/main term defined from the
sums or from MIN itself; **EQUIVALENT-TO-MIN** = implies MIN
and is implied by MIN modulo an explicitly named weaker clause.

- **Independently meaningful: yes, in form.** (R09) is a
  statement about one explicit sequence
  $\kappa_N(b',d_1)\mathbf 1[N-b'd_1\text{ prime}]$ — a
  fixed-$N$, reflection-form, smooth-cofactor
  Hardy–Littlewood–Chowla correlation with sign — with fixed
  constants and every-even-$N$ quantifier. It is falsifiable
  without reference to MIN (compute both sums; the main clause
  fails or holds at each $N$), it does not quantify over
  arbitrary divisor-bounded coefficients (those versions are
  FALSE with no/mean-only main term or endpoint ranges, and
  OPEN-unformulated with a full local main term, Directive 08
  §4), and it asks for strictly less than an asymptotic:
  one-sided, aggregate, no main term. In literature shape it is
  a restricted Friedlander–Iwaniec-(B)-type input for this
  sequence, with the absolute value and the per-scale
  quantification removed.
- **Not independently easier: parity content unchanged.** The
  main clause is false in the abstract Type-I countermodel
  ($\mathscr L'/W=+0.9152$, main-range mass positive there)
  [PROVED abstract incompatibility, prior DYAS], so any proof
  of (R09) must use a parity-sensitive input false in that
  countermodel — FI(B)/Harman Type-II in
  $\alpha\in[1/3,1/2]$, dispersion with the actual signed
  weights at residue $N$, spectral negative moment — all OPEN
  at fixed $N$ for this sequence. BV/dispersion level-raising,
  large sieve, Cauchy correlation (overshoot $\asymp\log N$),
  averaged Chowla/Lichtman (wrong quantifier), and
  GRH/EH (Type-I ceiling $0.9152$) provably do not supply it
  [PROVED identifications, Directive 04 §5, Directive 08 §§5–7].
  The tail clause alone is twist-compatible and insufficient
  [HEURISTIC tail density $\approx0$ in both models].
- **Circularity:** none as stated. $\eta,\tau$ are fixed
  constants chosen before $N$; no main term $M_B$ depending on
  $S(B)$; no coefficient encodes
  $\mathbf 1[N-b'd_1\text{ prime}]$ beyond the stated prime
  condition (the Directive 08 §4.3 encoding counterexample is
  excluded by fixing $\kappa_N$ exactly). It would become
  CIRCULAR if $\eta-\tau$ were allowed to shrink with $N$
  (then no fixed $c$, MIN does not follow), if the split point
  $B_0$ were chosen depending on the sums, or if a smooth
  $\alpha$-cutoff/$\tau$-average were substituted while
  assuming the uniform cutoff-stability that is itself OPEN at
  BIL-MAIN strength (Directive 06 §6).
- **Equivalence:** EQUIVALENT-TO-MIN modulo the one-sided
  aggregate tail clause (§2), which is the weakest modulo
  found: weaker than BIL-TAIL, twist-compatible, and
  heuristically $o(W)$. Dropping the tail clause entirely
  leaves unsigned tail mass $\sim20W$ uncontrolled [HEURISTIC
  profile; PROVED identification that bounding either inner
  sum absolutely is fatal], so some tail clause is necessary
  for sufficiency; a single total bound
  $S_{\rm main}+S_{\rm tail}\le-\eta W$ is MIN restated modulo
  $E_{\rm square}$, i.e. CIRCULAR as a "Type-II" statement.
  (R09) sits exactly between those: the minimal split that
  keeps the statement a restricted bilinear estimate rather
  than a restatement.

## 5. Why no further narrowing is sufficient (audited)

- **Band-only** ($\alpha\in[1/3,1/2]$ rough-$b'$ Type-II):
  remaining $\alpha<1/3$ smooth part and $\alpha>1/2$ tail are
  uncontrolled; unsigned mass in $\alpha<1/3$ alone is
  $\approx0.66W$ at $N=10^7$ and growing [VERIFIED-TO-BOUND,
  Directive 04 §1], against margin $0.20W$; no provable
  one-sided bound for the remainder is known. Insufficient.
- **Cutoff $\theta<1/2$** ($b'\le N^\theta$ main): with an
  absolute tail it forces $\delta\gtrsim0.4$ from main-term mass
  in $(\theta,1/2)$ [HEURISTIC arithmetic, Directive 08 §2.2];
  with the one-sided aggregate tail it is a tradeoff, not a
  weakening — main clause easier (smaller $\eta(\theta)$,
  heuristically $\eta(\theta)\le0$ for $\theta\lesssim0.14$ by
  the $\alpha$-bin profile, Directive 06 §7), tail clause
  harder (larger range, same $\tau$). $\theta=1/2$ is forced
  jointly by the density sign change and the BV modulus
  threshold. Cutoff $\theta>1/2$ is the symmetric tradeoff.
- **$P/E$ positivity split:** fixed $p_0>e_0$ heuristically
  false; $P/W,E/W\sim0.4407\log\log N$ cancelling
  [HEURISTIC + VERIFIED-TO-BOUND, Directive 05]. The
  cancellation-preserving objects are $R,T_1$ / the aggregate
  main sum, as in (R09).
- **Absolute-value or asymptotic main clause**
  ($|S_{\rm main}+\eta W|$ small, per-block
  $|S(B)-M_B|\le\varepsilon W/\log N$): strictly stronger,
  total error $\varepsilon W/\ln2$ over all blocks; not needed
  for the sign. Rejected as non-minimal.
- **Averaged $N$** (AVG-MAIN): DERIVABLE route, strictly
  weaker, exceptional set $o(X)$ may contain any specified
  $N$; insufficient for uniform MIN [Directive 05 §6].
  Rejected as insufficient, retained as the strongest partial
  direction.
- **Arbitrary coefficients:** FALSE / OPEN-unformulated
  (Directive 08 §4). The restriction to the exact
  $\mu(b')\times$unsigned-smooth-indicator coefficients, odd
  squarefree support, $(d_1,b')=1$, interval
  $N/2\le b'd_1\le N-2$, prime complement $q\le N/2$, is
  load-bearing, not cosmetic: replacing $\mu(b')$ by $1$ makes
  the block $\gg N/\log N$ [DERIVABLE from BV, Directive 08
  §4.1]; replacing the $d_1$-indicator by $\lambda(d_1)$
  produces the parity-twisted sum.
- **Constants:** $\eta-\tau>0$ fixed is necessary and
  sufficient for a fixed MIN constant $c$ via §3; any
  $\eta(N)-\tau(N)\to0$ form yields no $c>0$. No positive
  $\eta$ is currently provable (quotable $\eta=0$); manufacturing
  one would be exactly the unlabelled assumption this audit
  exists to prevent.

## 6. Lean formalisation

New module `lean/DyasResearch/Directive09.lean`, core Lean
4.36, no Mathlib. Import pattern checked: `DyasResearch/Index.lean`
imports only the older modules and carries `#check`s for them;
recent modules (`BilinearClosure`, `PosTheorem`,
`Us2Interface`, `BivariateAudit`) are imported by the library
root `lean/DyasResearch.lean` only. Following that pattern,
`import DyasResearch.Directive09` was added to the root, not to
`Index.lean`. Interfaces preserved: `alphaCoeff`/`mu`/
`isPrimeB`/`ind` from `MobiusBilinear`/`ParityDuality`,
`BilMain` from `BilinearClosure`, `MinStatement`/
`QuantitativeGoldbach`/`Identities`/`absRat` from `Statements`.

Coefficient definition kept separate from the estimate:

- `coeff09 N z bp d1 : Int` — $\mu(bp)\cdot\alpha_{1,d_1}^{(bp)}$
  if $bp,d_1$ odd, else $0$ ($\alpha$ carries $z$-smooth
  squarefree, $(d_1,bp)=1$, interval); prime condition not in
  the coefficient. Proved: `coeff09_even_bp` (even $bp$
  coefficient $0$), `coeff09_of_odd` (odd support:
  `coeff09 = mu bp * alphaCoeff N z 1 d1 bp`),
  `coeff09_diagonal_example` (finite check: $N=10,z=2,bp=5,d_1=1$
  gives $-1$ with $\gcd(bp,N)=5\ne1$ — diagonal included, not
  excluded).
- `term09 N z bp : Int` — coefficient summed against
  $\mathbf 1[N-d_1\cdot bp\text{ prime}]$ over $d_1<N+1$,
  the odd-restricted analogue of `termA1`. No identity
  `term09 = termA1` is claimed (they differ by the $q=2$
  diagonal); the decomposition is an explicit hypothesis in
  the implication, as in `BilinearClosure`.

Estimate as explicit OPEN hypothesis, never asserted:

- `RestrictedEstimate09 main tail W eta tau : Prop` —
  $\exists N_0$, every even $N\ge N_0$:
  $main\,N\le-\eta\cdot W\,N\ \wedge\ tail\,N\le\tau\cdot W\,N$
  (abstract rational sequences, same interface style as
  `BilMain`/`PosBounds`).
- `main_add_tail_le_of_restricted` — at each large even $N$,
  $main+tail\le-(\eta-\tau)W$ [exact algebra].
- `bilMain_of_restricted` — main clause is exactly
  `BilMain main W eta` [definitionally the BIL-MAIN shape].
- `min_of_restricted` — decomposition
  $L=main+tail+err$, (R09), $err\le\varepsilon W$ eventually,
  $\tau+\varepsilon<\eta$ $\Rightarrow$ `MinStatement L W`
  with $c=\eta-\tau-\varepsilon$.
- `quantitative_of_restricted` — plus `Identities`
  $\Rightarrow$ `QuantitativeGoldbach G W`, same $c$, via
  `Statements.min_implies_quantitative`.
- `restricted_of_bilMain_absTail` — weakening direction:
  `BilMain` + aggregate $|tail|\le\tau W$ eventually
  $\Rightarrow$ (R09) (one-sided tail is weaker than absolute).
- `min_not_implies_restricted_example` — abstract strictness:
  $L\equiv-1$, $main\equiv1$, $tail\equiv-2$, $W\equiv1$
  satisfies `MinStatement` but not
  `RestrictedEstimate09` at $\eta=1/10$, $\tau=0$ [exact
  counterexample; MIN does not imply (R09)].

No `sorry`/`admit`/`native_decide`, no new axioms; headline
theorems depend only on standard axioms
(`propext`, `Classical.choice`, `Quot.sound` or subsets, via
`#print axioms` in the module). Build result reported in the
workstream summary; full library `lake build` clean.

## 7. Ledger

| Statement | Status |
|---|---|
| Exact coefficient/support/diagonal classification | PROVED (prior DYAS; finite diagonal check kernel-checked) |
| Odd restriction cost $O(\tau(N))$, diagonal removal $o(W)$ | PROVED bounds |
| (R09) main clause = BIL-MAIN | OPEN, parity-sensitive, false in Type-I countermodel |
| (R09) tail clause (one-sided aggregate) | OPEN, twist-compatible, strictly weaker than BIL-TAIL [PROVED weakening] |
| BIL-MAIN + BIL-TAIL $\Rightarrow$ (R09), $\tau=\delta/(2\ln2)+o(1)$ | PROVED implication |
| (R09) $\Rightarrow$ MIN, QG, $c=\eta-\tau-\varepsilon$, any $c<\eta-\tau$ | PROVED implication, kernel-checked |
| MIN $\Rightarrow$ (R09) | FALSE abstractly [PROVED counterexample] |
| (R09) vs MIN | EQUIVALENT-TO-MIN modulo one-sided aggregate tail clause |
| Band-only / $\theta\ne1/2$ / $P$-$E$ / averaged / arbitrary-coeff. narrowings | insufficient, tradeoff, heuristically false, or FALSE (§5) |
| MIN / separation / Goldbach | NOT proved |

**Obstruction, one line:** (R09) is the minimal honest form of
the missing input — one-sided, aggregate, specific
coefficients, odd squarefree coprime support, diagonal
included, every even $N$, fixed $\eta>\tau$ — and its main
clause is still BIL-MAIN itself: the parity content does not
shrink when the statement is narrowed, only the tail allowance
and the quantifier overhead do. **Stop; no manufactured
constant. MIN, BIL-MAIN, separation and Goldbach remain
unproved.**
