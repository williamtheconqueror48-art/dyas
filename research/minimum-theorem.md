# Minimum theorem attempt — weakest sufficient one-sided bound

DYAS internal, 13 Dec 2026. Commissioned by Vansh. Inputs read first:
`liouville-limit.md`, `separation-attempt.md`, `liouville-dispersion.md`
(plus `liouville-limit-{sieve,obstruction-spectral,heuristic-averaged,
transformations}.md` for constants). **Goldbach is NOT proved. Separation
is NOT proved. The minimum theorem below is NOT proved.** Every claim
labelled PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT / FALSE /
MODEL / VERIFIED-TO-BOUND.

Notation as before: $N$ even, $z=N^{1/3}$, $\mathscr L(N)=S(N)-G(N)$,
$R=G+S$, $2G=R-\mathscr L$ [PROVED, Lean], $W(N)=N\log^{-2}N
\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$, $C_2=0.66016$.
Heuristic [HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.20257$,
$G/W\to0.66016$, $S/W\to0.45759$, $R/W\to1.11775$.
Provable today [PROVED, prior DYAS]: $|\mathscr L|\le R\le2.6406W$
(limsup form), sign unknown.

## 0. The target and its exact strength

**(MIN)** $\exists c>0,\ N_0$: $\mathscr L(N)\le -cW(N)$ for all even
$N\ge N_0$.

Equivalent forms [PROVED algebra]:
- $G(N)-S(N)\ge cW(N)$ (prime complements beat semiprime complements
  by a fixed proportion of $W$ — strictly more than positivity).
- $\limsup_{N\text{ even}}\mathscr L(N)/W(N)<0$ (take
  $c=-\tfrac12\limsup$). So MIN is exactly "the limsup is strictly
  negative": no rate, no limit, any $c>0$ however small. This is the
  weakest constant-strength form; $c$ cannot exceed $0.20257$
  asymptotically if the heuristic limit holds [HEURISTIC bound on $c$].
- BL1(ii) with $\eta>1$: $\mathscr L\le(1-\eta)R$, $\eta>1$, plus
  $R\ge c'W$ gives MIN with $c=(\eta-1)c'$; conversely MIN plus the
  proved $R\le2.6406W$ gives $\eta=1+c/2.6406>1$ [PROVED; Lean
  `lean/MinimumTheorem.lean`, §9]. Heuristically $\eta$ could be up to
  $1.181$ [HEURISTIC]. BL1 with $\eta\le1$ is exactly quantitative
  Goldbach (QG) strength [PROVED, prior DYAS]; MIN is the $\eta>1$
  overshoot beyond QG.

Placement [PROVED implications; MODEL non-reverses as in
`liouville-limit-obstruction-spectral.md` §3.2]:
$$\text{(limit }F)\ \Rightarrow\ \text{(MIN)}\ \Rightarrow\ \text{(QG)}
\ \Rightarrow\ \text{(GB)},$$
MIN $\not\Leftarrow$ QG from identities (QG allows $S/W$ large,
$G-S$ negative), MIN incomparable with (SEP) $\liminf R/W>\limsup S/W$
from identities (SEP gives $R-S$ separated, MIN needs $R-2S\ge cW$;
MIN allows $R$ to oscillate so that $\limsup S/W\ge\liminf R/W$).
So the "weakest sufficient" target is weaker than the limit and than
separation-with-margin $A>2B$, but **stronger than quantitative
Goldbach**. Weakening $c$ does not cross the parity wall: the
Type-I parity twist sits at $\mathscr L/W=+0.9152$ [MODEL extremal;
ceiling PROVED for method class], on the wrong side of $-c$ for every
$c>0$. The gap to close is not $0.20257$ of margin; it is the full
distance from provable $\mathscr L/W\le+2.6406$ (or twist $+0.9152$)
to below $0$.

Each engine below is pushed to its weakest sufficient form (any
$c>0$, one-sided, constant-factor rather than asymptotic where
possible) and its exact stopping point stated.

## 1. Sieve bands $\alpha>1/4$: partial signed mass

Buchstab: $\mathscr L=\mathscr L_{1/4}+B(1/4,1/3]$ [PROVED identity],
heuristic signed masses $-0.03209W$ and $-0.17048W$ [HEURISTIC,
`liouville-limit-sieve.md` §3]. Terminal: $\mathscr L=-G+S$,
$-0.66016W+0.45759W$ [HEURISTIC].

**Can one band's proved negative mass exceed the others' trivial
bounds? No — even granting one piece its exact heuristic value for
free, the trivial/switching upper bound on the rest swamps it**
[PROVED arithmetic from prior bounds]:

| granted exact (free) | rest upper bound [PROVED] | total $\mathscr L/W\le$ |
|---|---|---|
| $B(1/4,1/3]=-0.17048W$ | $\mathscr L_{1/4}\le R_{1/4}\le2.6406W$ | $+2.470$ |
| $\mathscr L_{1/4}=-0.03209W$ | $B\le\#\{p+rst\}\le0.9699W$ (switching, BV) | $+0.938$ |
| $S=0.45759W$ | $-G\le0$ | $+0.458$ |
| $G=0.66016W$ | $S\le R\le2.6406W$ (switching alone: $3.1507W$) | $+1.981$ |

Weakest sufficient band statement: e.g.
$B(1/4,1/3]\le-\delta W$ **and** $\mathscr L_{1/4}\le(\delta-c)W$ for
some $\delta>c>0$ — the second clause alone requires
$\mathscr L_{1/4}/W\le0.170$ against trivial $2.6406$, i.e. 94% of the
cancellation in the low bands too, where unsigned/signed ratios are
12.8–3173 [HEURISTIC masses; PROVED that no fixed-width band has a
pointwise asymptotic or positive lower bound today]. $\alpha=1/4$ is
the exact threshold: above it $\Omega(\text{cofactor})\le2$ (band =
difference of prime-configuration counts $p+rq$, $p+rst$) and the
Vaughan Type-II modulus exponent $(1+2\alpha)/3>1/2$ exits
Bombieri–Vinogradov [PROVED identity part; MODEL accounting].
**Stopping point:** sign-constant terminal bands give only one-sided
absolute bounds; signed Buchstab bands need intra-band cancellation
that is parity-breaking pointwise. OPEN.

## 2. Switching upper $S$ + lower $R$: weakest constant combinations

$G-S=R-2S$ [PROVED], so $R\ge AW$, $S\le BW$ give MIN iff
$$A-2B\ge c>0,\qquad\text{frontier }B=A/2\quad\text{[PROVED; Lean §9].}$$
Alternative pairing $G\ge gW$, $S\le BW$: need $g-B\ge c$ [PROVED].
Heuristic point: $A=1.11775$, $B=0.45759$, $A-2B=0.20257$ [HEURISTIC].
Provable: $A=0$ (BV, $s=3\theta=1.5$, $f(s)=0$), $B=2.6406$ via
$S\le R$; switching alone $B=3.1507$ at BV, $1.5753$ at EH level
[PROVED derivations, prior DYAS] — switching never beats $S\le R$ at
the same level [PROVED].

Level table ($A(\theta)=2C_2\ln(3\theta-1)/\theta$ for $\theta>2/3$,
else $0$ [PROVED sieve formula]; $\kappa_{\max}$ = largest factor by
which an upper bound $S\le\kappa\cdot0.45759W$ could exceed the
heuristic $S$ and still close MIN):

| $\theta$ | $A(\theta)$ | need $B<$ | $\kappa_{\max}=A/(2C_2\ln2)$ |
|---|---|---|---|
| $1/2$ (BV/GRH) | $0$ | $0$ | $0$ |
| $3/4$ | $0.3928$ | $0.1964$ | $0.429$ |
| $0.85$ | $0.6808$ | $0.3404$ | $0.744$ |
| $0.95$ | $0.8550$ | $0.4275$ | $0.934$ |
| $1$ (EH) | $0.9152$ | $0.45759$ | $1.000$ |
| truth | $1.1178$ | $0.5589$ | $1.221$ |

**Sharp point:** at EH level the required $B$ equals the heuristic
value of $S/W$ itself. Any $B<0.45759$ eventually contradicts the
heuristic limit [HEURISTIC], so EH-lower + upper-$S$ cannot close MIN
even in principle; one needs $A>0.9152$ — beyond the parity ceiling
$2C_2\ln2$ [PROVED ceiling for Type-I] — *and* then $B$ within a
factor $\kappa_{\max}$ of truth (e.g. $A$ at truth allows
$\kappa<1.221$, a 22% overshoot). Symmetrically, $B$ at truth forces
$A>0.9152$. **Both sides of the frontier are parity-breaking at the
weakest sufficient constants; there is no slack to trade.** Chen-type
lower bounds ($D_{1,2}\ge0.67\Theta$, Wu $0.899\Theta$ [PROVED lit.])
bound $G+S_{\text{small-factor}}$, not $R$ or $G-S$; implying MIN
from them is FALSE [prior DYAS]. **Stopping point:** frontier
$B=A/2$ sits exactly at the parity-twist value; OPEN.

## 3. Spectral MISS-SPEC, weakest (sign-only) form

Schematic [SKETCH, prior DYAS]: $\mathcal C(N)=\text{main}+E_{\text{spec}}(N)$,
main $/W\to-0.20257$ (unweighted normalisation; $\Lambda$-normalisation
main $(\ln2-1)\mathfrak S(N)N$, needed error scale $o(N/\log N)$-type,
not $o(N)$ — normalisation corrected in `liouville-limit.md` §8).
Weakest sufficient spectral estimate:
$$\limsup_N E_{\text{spec}}(N)/W(N)\ \le\ 0.20257-c\quad\text{for some }c>0,$$
one-sided, constant-factor (error may be up to $(1-\delta)|\text{main}|$,
$\delta=c/0.20257$), **not** $o(W)$ [PROVED implication]. This is
formally much weaker than MISS-SPEC-asymptotic. It does not help
today: every known spectral bound is absolute-value/$L^2$ over the
family (spectral large sieve, Motohashi/Blomer–Khan moments,
bilinear Kloosterman in restricted ranges [PROVED lit.]), overshooting
by a logarithm/power, and none sees the sign of $E_{\text{spec}}$ at a
single $N$. Positivity tricks fail because the truncated-$\mu$
coefficient $\mathcal M_j(z_0)$ destroys the sign-definiteness that
$L(1/2,\psi_j)^2$ has in Motohashi; $\mathcal M_j$ is a short Dirichlet
polynomial, not a Hecke eigenvalue, with no pointwise control
[PROVED identification, prior DYAS]. Amplifier: no known-large
quantity singles out $N$ [PROVED obstruction]. Trivial comparison:
provable $E_{\text{spec}}/W\le2.6406+0.2026=2.843$; needed $<0.2026$,
a factor-14 one-sided improvement (EH: $1.523$, factor 7.5)
[PROVED arithmetic]. **Stopping point:** one-sided constant-factor
spectral bound, uniform in $N$, phases intact — OPEN, EQUIVALENT at
known strength to minor-arc/BL1(ii) control. Non-circular in
principle; closest in spirit, no nearer in constants.

## 4. Dispersion / Type-II, weakest form

Weakest sufficient: any one of (i) $S\le BW$ with $B<A/2$ for some
proved $A$ (frontier §2 — with $A=0$ today this is vacuous; with EH
$A$ it needs $B$ below heuristic truth); (ii) a one-sided bilinear
estimate at fixed $N$: $\sum_{r\sim N^u}(\#\{s:N-rs\text{ prime}\}
-\text{main}_r)\le(\text{margin})W$ summed over $u\in[1/3,1/2]$,
error allowed a constant proportion of $W$, not $o(W)$ [PROVED
implication]. Known dispersion (BFI level $4/7$, Maynard $3/5$
[PROVED lit.]) is variance over moduli, fixed residue, well-factorable
weights; here residue $a=N$ grows, moduli $r\in(N^{1/3},N^{1/2}]$, one
$N$, $\Lambda$-detection retained — three mismatches [PROVED
assessment, `liouville-dispersion.md` §B]. Balanced band
$u\in(0.475,1/2]$ is only ~10% of $S$ [VERIFIED-TO-BOUND + HEURISTIC];
all bands must be handled. **Stopping point:** (MISS-S) at constant
strength $B<0.45759$ (EH pairing) or $B<0.5589$ (truth pairing) —
OPEN, parity-breaking; asymptotic strength EQUIVALENT to
Hardy–Littlewood for the semiprime correlation.

## 5. Averaging-to-pointwise amplification: variation

Let $f(N)=\mathscr L(N)/W(N)$, even $N$. Averaged bias is PROVED:
mean over even $N\le x$ of $\mathscr L$ is
$\sim(\ln2-1)x/(2\log^2x)$; almost-all $f(N)\approx-0.20257$ with
exceptions $O(x/\log^Ax)$ [PROVED lit.; unweighted three-count version
standard-adaptation, prior DYAS]. Transfer to a given $N$ needs
$$f(N)\le \text{(window mean)}+\text{(sup deviation in window)}
\le -m+(m-c)=-c,$$
e.g. mean $\le-0.15$ and sup deviation $\le0.10$ give $c=0.05$
[PROVED implication; Lean §9]. **The deviation bound is the entire
content, and at the needed strength it is EQUIVALENT to MIN given the
mean** (sup deviation $\le m-c$ over every window $\iff$ every $N$ in
every window satisfies $f(N)\le-c$) [PROVED logic]. What is provable:
$L^2$ deviation small on average (variance bounds [PROVED lit.] —
wrong quantifier); sup deviation only trivially
$|f(N)-f(N')|\le2.6406+2.6406=5.281$ [PROVED], a factor $\ge53$ above
the needed $0.10$.

**Computed variation** [VERIFIED-TO-BOUND; exact counts, script
`minimum_variation.c`, contiguous even $N$, threshold prime set
constant across each window]:

| window | #evens | mean $f$ | sd $f$ | max $f$ | sd $\Delta f$ (step 2) | max $|\Delta f|$ | lag-1 autocorr | sup dev. from mean |
|---|---|---|---|---|---|---|---|---|
| $[9.98,10]\times10^6$ | 10,001 | $-0.26636$ | $0.00386$ | $-0.25092$ | $0.00550$ | $0.01990$ | $-0.015$ | $0.01726$ |
| $[99.998,100]\times10^6$ | 1,001 | $-0.25810$ | $0.00144$ | $-0.25416$ | $0.00207$ | $0.00640$ | $-0.031$ | $0.00497$ |

Consistent with prior compute (means $-0.26864$ on $[9,10]\times10^6$,
$-0.2583$ at $10^8$ [VERIFIED-TO-BOUND, prior DYAS]; finite-$N$ drift
$-0.709/\log N$ [HEURISTIC model]). Reading:
- In truth the variation is tiny against the margin: sup deviation
  $0.017$ vs needed $\le0.10$ at $10^7$ (factor ~6 spare; sd ratio
  ~26). Concentration, not continuity: lag-1 autocorrelation $\approx0$,
  sd $\Delta f\approx\sqrt2\,$sd $f$ — adjacent values are
  essentially independent draws [VERIFIED-TO-BOUND]. There is no
  Lipschitz structure to exploit; $f$ is small-deviation because each
  $f(N)$ concentrates, which is the pointwise statement itself.
- Lipschitz chaining is FALSE as a route even with true step sizes:
  chaining $H$ steps at max step $0.0199$ keeps deviation $<0.10$
  only for $H<5$ evens, over which no averaged bias is provable;
  the true small sup deviation comes from cancellation of steps
  (telescoping), i.e. from sup-deviation control directly [PROVED
  arithmetic + VERIFIED-TO-BOUND steps].
- Raw $\mathscr L$ variation is large: sd of
  $(\mathscr L(N+2)-\mathscr L(N))/W(N)$ is $0.188$ at $10^7$,
  $0.182$ at $10^8$ [VERIFIED-TO-BOUND], driven by $W$'s divisor
  product jumping with $N$; normalisation by $W(N)$ is essential and
  any variation lemma must be stated for $f$, not $\mathscr L$.
- Short-window mean: dyadic mean PROVED; mean over $[x,x+H]$ at
  $H=x^\theta$, $\theta<1$, requires short-interval prime/semiprime
  input (almost-all in interval for $H\gg x^{1/3+\varepsilon}$,
  Perelli–Pintz [PROVED lit.]) — but even granting the mean for free,
  sup deviation remains equivalent to MIN [PROVED logic above].

**Stopping point:** $\sup_{N\in\text{window}}|f(N)-\text{mean}|\le0.10$
uniformly — OPEN, EQUIVALENT to MIN modulo the proved mean. Computed
truth has factor-6–20 spare; proof has factor-53 deficit. This is the
cleanest reformulation and the widest truth/proof ratio, but it is a
reformulation, not progress.

## 6. Smoothing in $N$ / weights $F$: weakest forms

- **$p$-smoothing** $C_N(F)=\sum_pF(p/N)\rho_N\lambda(N-p)$,
  $F\ge0$ fixed, $\operatorname{supp}F\subset(0,1/2)$: main term
  $2C_2(\ln2-1)W\int F$ [HEURISTIC constant]; $C_N(F)\le-c_FW$ implies
  $G\ge c_FW/\max F$ (QG) but **not MIN**, since unweighted $S$ is
  uncontrolled [PROVED]. One fixed $F$ already carries QG strength;
  smoothing circumvents nothing [prior DYAS transformations audit].
  Narrower support shrinks $|\text{main}|/W$ and makes the needed
  relative error smaller — worse. $F\to\mathbf1_{(0,1/2)}$ recovers
  MIN but endpoint strips $p\le\delta N$, $p\ge(1/2-\delta)N$ have
  provable bound only $O(\delta\log N\cdot W)$ (Brun–Titchmarsh scale)
  against heuristic $O(\delta W)$ [PROVED bound scale; HEURISTIC
  mass] — the endpoint control is itself unproved at $o(W)$.
- **$\Omega$-weights** $\mathscr L_w=-G+wS$: $w<1$ bound does not
  imply MIN (deficit $(1-w)S$ needs an upper bound on $S$ — frontier
  §2 again); $w\ge1$ is harder than MIN [PROVED]. Band weights
  $w(\alpha)$ identical logic per band [PROVED].
- **Roughness shift** $\beta\ne1/3$: $\beta>1/3$ makes
  $\mathscr L_\beta$ more negative ($S_\beta$ smaller,
  $\mathscr L_\beta/W\to C_2(\ln\frac{1-\beta}{\beta}-1)$
  [HEURISTIC]) but $\mathscr L=\mathscr L_\beta+(S-S_\beta)$ with the
  band $\alpha\in(1/3,\beta]$ to upper-bound; $\beta\to1/2$ degenerates
  to QG. $\beta<1/3$ shrinks the signed mass ($-0.032W$ at $1/4$,
  $-0.003W$ at $1/5$ [HEURISTIC]) so any fixed $c$ becomes false
  heuristically. No $\beta$ weakens the total [PROVED accounting].
- **$N$-smoothing** (kernel average over $N'$ near $N$): provable
  bias for wide kernels [PROVED mean], transfer = §5 deviation.
  **Stopping point:** every smoothing either changes the target to
  QG-strength, shrinks the main term, or re-imports the deviation/
  frontier problem. FALSE as a weakening of MIN.

## 7. Exceptional set + maximal gap between good $N$

Good $=$ $f(N)\le-c$. Known: exceptional set for $G(N)=0$ is
$E(x)<x^{0.72}$ (Pintz [PROVED lit.]); exceptions to almost-all
asymptotic $O(x/\log^Ax)$ [PROVED lit.]; Perelli–Pintz gives most $N$
good in every interval of length $H\gg x^{1/3+\varepsilon}$ [PROVED
lit.], hence maximal gap between good evens $O(x^{1/3+\varepsilon})$
[DERIVABLE]. None of this bounds a specified $N$: exceptional sets
of density $o(1)$ can contain any given $N$, and can cluster
[PROVED logic]. Gap + transfer needs variation over the gap
$\le$ margin — §5 sup deviation over distance $x^{1/3}$, computed
true at scale $0.005$–$0.017$ [VERIFIED-TO-BOUND], provable only
$5.281$ [PROVED]. **Stopping point:** gap argument alone FALSE;
gap + variation EQUIVALENT to MIN. The maximal-gap quantity is a
red herring for an every-$N$ statement.

## 8. Conditional thresholds: GRH / EH / level $\theta$

| hypothesis | gives [label] | $c$ for MIN |
|---|---|---|
| BV $\theta=1/2$ | $A=0$, $B=2.6406$, $\mathscr L/W\in[-2.6406,2.6406]$ [PROVED] | none |
| GRH | $\theta=1/2$ for this sequence, $f(s)=0$; $E(x)\ll x^{1/2}\log^3x$ [CONDITIONAL]; operator norm gap $(\log N)^2$ [CONDITIONAL, prior DYAS] | none known |
| EH $\theta\to1$ | $A=0.9152$, $B=1.3203$, gap $A-2B=-1.7254$; frontier needs $B<0.45759$ [CONDITIONAL arithmetic] | none; impossible via §2 pairing [HEURISTIC bound] |
| GEH (generalised EH) | parity ceiling persists (Polymath8b gap-6 analogue [PROVED lit. identification]) | none known |
| formal $\theta>1$ | distribution beyond modulus range; $A(\theta)$ formula not applicable [FALSE as hypothesis] | — |
| BL1 $\eta>1$ + $R\ge c'W$ | MIN, $c=(\eta-1)c'$ [PROVED implication] | any $c>0$ |
| HL asymptotic ($F$) | MIN, any $c<0.20257$ [PROVED implication] | up to $0.20257$ |
| one-sided minor-arc / MISS-SPEC (§3) | MIN [PROVED implication] | any $c>0$ |

No $\theta$-only hypothesis suffices [PROVED ceiling: twist
$\mathscr L/W=+0.9152$ matches Type-I data at every $\theta\le1$].
GRH/EH do not yield MIN by any known derivation [OPEN]; this is a
statement about known proofs, not a proof that GRH $\not\Rightarrow$
MIN as material implication (both may be true).

## 9. Lean fragment [PROVED, kernel-checked]

`lean/MinimumTheorem.lean` (core Lean 4.36, exit 0, standard axioms
only — `propext`, `Classical.choice`, `Quot.sound`; no
sorry/admit/native_decide): `min_implies_G_ge` (MIN $\Rightarrow$
$G-S\ge cW$, $G\ge cW$), `min_implies_eta_gt_one` /
`eta_gt_one_implies_min` (MIN $\iff$ BL1 $\eta>1$ form, modulo $R$
bounds), `frontier_implies_min` ($A-2B\ge c\Rightarrow G-S\ge cW$),
`mean_add_deviation_implies_pointwise` (§5 transfer). Conditional
implication to an actual Goldbach pair already exists:
`goldbach_of_BL1` in `lean/LiouvilleLimit.lean` [PROVED, prior DYAS].
All analytic inputs remain hypotheses; nothing analytic is asserted.

## 10. Synthesis

**Closest approach, honestly:** none closes. Ranked by
truth/proof constant ratio and non-circularity:
1. **Variation/sup-deviation (§5)** — computed deviation beats the
   needed bound by factor 6–20, provable bound misses by factor 53;
   EQUIVALENT to MIN given the proved mean. Cleanest statement of
   the missing lemma, zero proof traction.
2. **Spectral one-sided (§3)** — only non-circular reformulation;
   weakest form needs error $\le(1-\delta)|\text{main}|$ one-sided,
   known bounds absolute and a logarithm/power too big.
3. **Frontier $B=A/2$ (§2/§4)** — exact constant accounting shows
   EH sits precisely at equality with heuristic truth, so *both*
   sides need parity-breaking input; no constant slack anywhere.
4. **Band $\alpha\in(1/4,1/3]$ (§1)** — dominant signed mass,
   factor-2.14 intra-band cancellation needed, $\alpha=1/4$ exact
   wall; granting it exact still leaves total $\le+2.47W$.
5. Averaged/exceptional/gap/smoothing (§§6–7): PROVED results,
   wrong quantifier or changed target; FALSE as routes to MIN alone.

**Minimal missing lemma, weakest form** (any one suffices; each is
OPEN and parity-breaking pointwise):
> (i) $\limsup \mathscr L(N)/W(N)<0$ — MIN itself;
> (ii) $\mathscr L\le(1-\eta)R$ with $\eta>1$ (plus any $R\ge c'W$);
> (iii) $R\ge AW$, $S\le BW$ with $A>2B$ (necessarily $A>0.9152$ or
> $B<0.45759$ beyond Type-I/heuristic limits);
> (iv) one-sided spectral/minor-arc error $\le(1-\delta)|\text{main}|$
> uniformly in $N$;
> (v) sup deviation of $f(N)=\mathscr L(N)/W(N)$ from its window mean
> $\le0.10$ (any bound $<0.20257$ in the limit) uniformly.
Each implies $G\ge cW$ [PROVED]; none is implied by BV, GRH, EH, GEH,
Chowla-type averaged cancellation, exceptional-set bounds, or
smoothing by any known argument [PROVED ceilings / OPEN].
**MIN, separation, and Goldbach remain unproved.** The weakening to
any $c>0$ buys exactly one thing: the missing estimate may be
constant-factor and one-sided rather than asymptotic — and no current
engine can spend even that allowance, because every engine's error
control is absolute-value, averaged, or parity-blind at precisely the
point where the sign is decided.

## Sources

Internal: `liouville-limit.md`, `separation-attempt.md`,
`liouville-dispersion.md`, `liouville-limit-sieve.md`,
`liouville-limit-obstruction-spectral.md`,
`liouville-limit-heuristic-averaged.md`,
`liouville-limit-transformations.md`, `separation-lower-upper.md`,
`lean/LiouvilleLimit.lean`, `lean/MinimumTheorem.lean` (new),
`minimum_variation.c` (new; variation compute §5).
External (as cited in prior DYAS files): Tao, parity problem,
https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ ;
Pintz exceptional set,
https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ;
Chen/Wu constants, https://arxiv.org/pdf/2203.07871 ;
Lichtman averaged Möbius on shifted primes, https://arxiv.org/pdf/2009.08969 ;
Motohashi generalisation (Blomer–Humphries–Khan–Milinovich),
https://arxiv.org/pdf/1902.07042 ; spectral reciprocity (Blomer–Khan),
https://arxiv.org/pdf/1706.01245 ; Chowla averaged
(Matomäki–Radziwiłł–Tao), https://arxiv.org/abs/1503.05121 .
