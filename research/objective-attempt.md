# Objective attempt — deepest attempt on the minimum theorem

DYAS internal, 13 Dec 2026. Commissioned by Vansh: "work on the objective
then and fucking settle it once and for all."
Target (MIN): $\exists c>0,N_0$: $\mathscr L(N)\le -cW(N)$ for all even
$N\ge N_0$, where $\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)
=S(N)-G(N)$, $z=N^{1/3}$, $W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}
(\ell-1)/(\ell-2)$. Heuristic $\mathscr L/W\to C_2(\ln2-1)=-0.20257$.
Inputs: `minimum-theorem.md`, `liouville-limit.md`,
`liouville-dispersion.md`, `routes/07-hybrids.md`. Five engines in
parallel; detail files `objective-{spectral,variation-band,novel,compute,
lean-impossibility}.md`, Lean `lean/ObjectiveAttempt.lean`.

## Verdict

**MIN is NOT proved. Goldbach is NOT proved.** Settled instead, as far
as current mathematics allows:

1. **Method-class impossibility, status-split precisely** (§6): Type-I
   sieve data at any level $\theta\le1$ (BV/EH/GEH inputs) provably
   cannot yield MIN — sharp linear-sieve ceiling $A\le0.9152$ [PROVED
   for abstract class], parity countermodel $\mathscr L'/W=+0.9152$
   [MODEL], literal twist matching remainders is itself open
   [HEURISTIC]. Weakening $c$, smoothing, multi-scale roughness,
   ordered symmetry, Harman discarding, moment union bounds at
   $\mu_2$: each proved incapable, not merely insufficient so far.
2. **Exact missing estimate, weakest forms** (§7): any one of
   one-sided spectral error, power saving in fourth moment $\mu_4$,
   FI axiom (B) for this sequence, $\eta>1$ Liouville bound — each
   OPEN, parity-sensitive, pointwise/uniform.
3. **Nature's margin measured adversarially to $10^9$** (§5): worst
   sampled $\mathscr L/W=-0.24258$; empirical safe $c\approx0.24$ at
   $10^9$, decaying toward heuristic ceiling $0.20257$.

Best provable pointwise today: $|\mathscr L|\le2.6406W$, sign unknown
[PROVED]. Needed: $\mathscr L/W\le-c<0$. The gap is sign, not size.

## 1. Spectral engine (`objective-spectral.md`)

Full chain derived term-by-term: smoothed
$\mathcal C_\phi(N)=\sum_{n+m=N}\Lambda(n)b_N(m)\phi(n/N)$, main
$(\ln2-1)\mathfrak S(N)N/\log N$, needed error $o(N/\log N)$ or
one-sided constant-factor (not $o(N)$; single-$\phi$ smoothed MIN
$\Rightarrow$ MIN is FALSE, unsmoothing costs $\log N$); exact
divisorisation $b_N=\rho_N(\tau-3)+\mathbf1_{p^2}$ [PROVED];
Heath–Brown $k=3$ pieces $j=1,2,3$, frozen $\mu$-product
$D\le N^{j/3}$; DFI/Heath–Brown $\delta$-symbol $Q=N^{1/2}$; Voronoi in
divisor variables (dual $u\ll D$, polar = main); Kloosterman
$S(-N,w;c)$, $c\lesssim N^{1/2}$; Kuznetsov schematic
$E_{\rm spec}\approx N^{1/2}\sum_j\widetilde\Phi(t_j)\lambda_j(N)
\mathcal A_j\mathcal B_j/L(1,\psi_j,\mathrm{Ad})$ + holomorphic +
Eisenstein, window $|t_j|\lesssim\sqrt D$, $\mathcal A_j$ truncated
inverse $L$-value, $\mathcal B_j\approx L(1/2,\psi_j)\times$sieve
factor [HEURISTIC schematic; MISS-SPEC OPEN/EQUIVALENT to minor arcs].

Shortfall quantified: provable $E/W\le2.8432$ vs needed
$\le0.20257-c$ — factor $14.04$, sign unseen; EH $1.5229$, factor
$7.52$ [CONDITIONAL]; twist $1.1178$ wrong sign; Parseval overshoots
$\sqrt{\log N}$. Cauchy scaling (spectral large sieve
$(T^2+M)M^\varepsilon$ + cubic moments): $|E_j|\lesssim
N^{1/2+j/k}(\log N)^{O(1)}$ [HEURISTIC scaling, optimistic] — $j=1$
passes ($N^{5/6}$), $j=2$ overshoots $N^{1/6}\log N$, worst piece
$j=k$ any $k$ overshoots $N^{1/2}\log N$. Large sieve at exact balance
$M=T^2$, $\mu$-signs discarded; sieve truncation $D\ll N^{1/2}$ is
level $s=1.5$, $f(s)=0$; Kim–Sarnak $7/64$ not bottleneck.

Reciprocity/amplifier: no Motohashi identity for $\lambda$
($\zeta(2s)/\zeta(s)$ not GL(2)); formal analogue is negative moment,
mollifier-to-family ratio $1$ vs BHKM $1/4$ [PROVED identification].
Blomer–Khan trades level$\leftrightarrow$twist, no smaller family.
Weyl subconvexity saves $N^{-1/12}$ vs $N^{-1/2}$ needed; even
Lindelöf leaves $N^{1/4}$. Bettin–Chandee bilinear Kloosterman
$N^{1/20}$ vs $N^{1/6}$ needed at $j=2$ (short $N^{7/60}$).
Amplifier: no known-large quantity singles out $N$ [PROVED
obstruction]; window-averaging loses $\sqrt H$; amplifier length $L$
costs $L$ vs gain $\le L^{1/2}$ — net loss. All bounds
absolute/family-averaged; positivity destroyed by $\mathcal A_j$.

## 2. Variation / concentration (`objective-variation-band.md` §a)

$\operatorname{Var}f\sim c_{\rm var}\log^2x/x$, $c_{\rm var}\approx
0.57$–$0.61$ fitted [HEURISTIC + VERIFIED-TO-BOUND sd $0.00386$ at
$10^7$, $0.00144$ at $10^8$]; lag-1 autocorrelation $O(1/\log x)\to0$
heuristically (shared-$m$ needs twin primes + roughness) — no
Lipschitz structure. Diagonal $p_1=p_2$ gives variance scale $1.12/W$
exactly; off-diagonal is shifted-$\lambda$ Chowla correlation whose
centring cancellation is the whole content of a sharp moment bound.
Fourth moment pairings: Gaussian $3\sigma^4\approx1.08\log^4x/x^2$;
distinct indices 4-point Chowla strength pointwise.

**Key quantification [PROVED arithmetic]:** $\mu_2$ union bound can
never close MIN on a dyadic window even at heuristic truth (leaves
$\sim30\log^2x$ allowed exceptions at $\delta=0.1$) — FALSE route.
$\mu_4$ at truth would close it (allowed exceptions
$\sim5400\log^4x/x\to0$); any $\mu_4\ll x^{-1-\eta}$ + proved mean
$\Rightarrow$ MIN. Provable today $\mu_2,\mu_4\ll_A(\log x)^{-A}$
[DERIVABLE]. **Gap is a full power $x^{1+\eta}$**; $c$ does not change
the exponent. Chaining/maximal inequalities cannot manufacture the
power: independent-spike MODEL satisfies provable moments with
$\sup=\delta$ w.h.p. [PROVED logic]. Sharpest reformulation: *power
saving in $\mu_4$* — averaged, not obviously twist-blocked, OPEN; no
averaged technology known to give it for binary prime correlations.

## 3. Band $\alpha=1/4$ (`objective-variation-band.md` §b)

Triple coincidence at $\alpha=1/4$: $\Omega(m')\le2$ above (band
$=-\#\{p+rq\}+\#\{p+rst\}$, $-0.268W+0.097W$ heuristic); Vaughan
Type-II bottom modulus $(1+2\alpha)/3$ crosses BV $1/2$; Buchstab
$u=(1-\alpha)/\alpha$ crosses $3$. Signed density $-1.08$ to
$-2.97W$/unit-$\alpha$ vs unsigned $\approx4.38W$/unit-$\alpha$;
granting either side exact still leaves total $\le+2.47W$ or $+0.94W$
[PROVED arithmetic]. Dispersion $\theta=4/7,3/5,5/8$ formally covers
bottom edge all $\alpha\le1/3$ but never top edge (needs
$\theta\ge7/9$), and inapplicable as stated (fixed residue/
well-factorable vs $a=N$, $\mu$-weights); partial coverage must be
essentially complete ($\alpha_1-1/4\lesssim0.02$). Harman discarding
net-negative every $\alpha$ for signed bands (gain $\le2.97<$ loss
$4.38$/unit-$\alpha$) — FALSE engine. Bombieri asymptotic sieve leaves
exactly one parity scalar undetermined any $\theta\le1$; here it is
$f$ itself (twists $+0.915/-1.320$). Only FI axiom (B) for
$a_m=\mathbf1_{N-m\text{ prime}}$ breaks it — proved only thin
polynomial sequences, OPEN here; if held, MIN any $c<0.20257$
[CONDITIONAL].

## 4. Novel weights (`objective-novel.md`)

**Domination lemma [PROVED]:** coefficient objective
$\mathcal O_c=-\int c_GdG+\int c_SdS+\int c_Od(\text{other})$ implies
MIN by coefficient logic iff $c_G\le1$, $c_S\ge1$, $c_O\ge0$
(necessity LP countermodels), then Pareto-dominated by $\mathscr L$
itself in margin and provable bound, equality iff $c_G=c_S=1$,
$c_O=0$. A weight helps only via cancellation — the parity input
itself.

- $w(p)$: $G,S$ share same linear functional, ratio $\ln2$ invariant;
  nonconstant $w\Rightarrow$ QG only [PROVED]; margin/bound maximised
  iff constant [MODEL].
- Semiprime weight $a(u)$: MIN iff $a\ge1$, $a\equiv1$ simultaneously
  maximises margin, minimises switching bound; discounting converts
  back at invariant $\int b=3.1507$ [PROVED accounting]; LP extremes
  sharp cutoffs. $\Omega$-weight optimum unconstrained $y^*=0.7213$
  (QG), constrained boundary $y=1$ (MIN).
- Multi-scale roughness: $\mu=\delta_{1/3}$ unique MIN-implying
  profile [PROVED]; LP duality [MODEL]: Type-I totals all scales +
  switching caps worst-case $\mathscr L$ exactly $2.6406W$, dual
  certificate $\delta_{\alpha=1/3}$ — multi-scale data cannot beat
  trivial bound at all.
- Symmetry $p>N/2$: margin and bound both double, ratio $13.04$
  identical, implication drops to QG; ordered factorisations destroy
  margin ($+0.25502W$ heuristic).
- Generating functions: exact Dirichlet identity, sieve in disguise;
  $z=N^{1/3}$ $N$-dependent, no fixed product.
- Circle method weakest one-sided form EQUIVALENT to MIN given major
  arcs [MODEL major-arc evaluation]; $L^2$ overshoots
  $\sqrt{\log N}$; sup route needs cutoff $Q\gg\sqrt N$ unavailable.

Exchange rate: margin bought discounting $S$ repaid on conversion at
$b/s\in[6,8]$ switching, $2$ parity-optimal model, $1$ truth — never
below $1$. The parity wall as a price.

## 5. Compute (`objective-compute.md`, data json/tsv)

18,327 rows, windows $[0.9X,X]$, $X=10^6$–$10^9$, adversarial classes
(random, $2\cdot$prime, ultra $2q$, $q\equiv1$ mod primorial enumerated
all, primorial multiples deep, 19-smooth/highly composite,
$\omega_{\rm odd}=1,2$). Verified: $\mathscr L=S-G$, $R=G+S$ all rows;
direct recount 90 rows 0 mismatches; prior cross-checks exact
[VERIFIED-TO-BOUND].

$10^9$ window: random mean $\mathscr L/W=-0.24543$, sd $0.00073$
($n=1000$). Largest in adversarial pool (4,649 unique $N$):
$\mathbf{-0.24258}$ at $N=901864646$ ($\omega_{\rm odd}=1$, prod$\approx1$,
$N\equiv2\bmod3$); sampled safe $c=0.24258$. Worst class by mean ultra
(shift $+0.00047$); many small prime factors safe after
$W$-normalisation; danger = $\omega_{\rm odd}=1$/prod$\approx1$ stacked
$N\equiv2$ mod small primes, and small. Class shifts decay
$\times0.4$–$0.5$/decade. Empirical safe $c$ [sampled exact; population
MODEL]: $10^6$ $0.24175$, $10^7$ $0.25255$, $10^8$ $0.24908$, $10^9$
$0.24258$ adversarial; strata population model $0.24133$ at $10^9$;
non-monotone, decaying toward ceiling $0.20257$. Tails near-Gaussian
(QQ $\ge0.9973$); sd $0.01030\to0.00419\to0.00179\to0.00073$. Mean
reaches $-0.22$ at $\log_{10}N\approx17.5$ [MODEL]. Nothing proves
MIN; sampled maxima exact only sampled $N$.

## 6. Lean + impossibility status (`objective-lean-impossibility.md`)

Lean `lean/ObjectiveAttempt.lean` core 4.36, exit 0, axioms standard
only, zero sorry/admit/native_decide [PROVED]. New identities:
ordered/full-symmetry with corrections
$\sum_{p<N}\rho_z\lambda=S_{\rm ord}-G_{\rm ord}
+\text{SmallGold}-\text{UnitCount}$ (naive ordered identity FALSE:
$\rho_z$ kills small prime complements $q\le z$; unit complement
counted by $S_{\rm ord}$); band split corrections supported upper
band; window moment identity + Fubini. `#eval`: $N=1000$:
$-36=19-56+1-0$.

Impossibility status-split (refines prior "PROVED for method class"):
- **PROVED (narrow):** linear-sieve $f,F$ sharp for abstract Type-I
  class $\mathcal C(\theta)$ (densities, remainders $d\le N^\theta$,
  nonnegativity, split identities; includes BV/EH/GEH remainder
  inputs, Selberg/Brun, switching/Chen insofar Type-I; excludes
  Type-II/Harman signed bilinear, spectral phases, minor arcs,
  pointwise $\lambda$, GRH beyond $\theta=1/2$ distribution).
  $A(\theta)\le0.9152$ all $\theta\le1$, upper $R$ constant
  $\ge1.3203$.
- **MODEL:** axioms don't see $R=G+S$; extremal mass all even
  $\Omega$: $G'=0$, $\mathscr L'/W=+0.9152$, violating MIN/QG/SEP/
  BL1(ii) every $c,\eta>0$ — countermodel to deduction from axioms,
  $\theta$- and $c$-independent. $B\ge0.9152$ ceiling for $S$ proved
  only abstract level (label correction flagged).
- **HEURISTIC:** literal $(1+\lambda(m))a_m$ twist counts match, but
  Type-I remainders for $\mathcal A=\{N-p\}$ open Chowla-type
  correlation. Tao 2007 / Polymath8b gap-6 same dual status. Not
  shown GRH/EH $\not\Rightarrow$ MIN materially.

## 7. Synthesis — what settling means

MIN $\iff\limsup\mathscr L/W<0\iff G-S\ge cW\iff$ BL1(ii) $\eta>1$
(+$R\ge c'W$) [PROVED, Lean]. Stronger than quantitative Goldbach,
weaker than limit/separation-margin. Every engine pushed to weakest
one-sided form; every engine stops at sign:

| engine | weakest sufficient | status | shortfall |
|---|---|---|---|
| spectral | $\limsup E_{\rm spec}/W\le0.20257-c$ | OPEN/EQUIV minor arcs | factor 14.04 (EH 7.52), sign unseen |
| moments | $\mu_4\ll x^{-1-\eta}$ + mean | OPEN | full power $x^{1+\eta}$ |
| band/FI | axiom (B) this sequence | OPEN (proved thin seqs) | $\alpha=1/4$ wall; Harman FALSE |
| weights | none — domination lemma | PROVED incapable | exchange rate $\ge1$ |
| Type-I any $\theta$ | — | PROVED ceiling/MODEL countermodel | twist $+0.9152$ |
| compute | — | VERIFIED-TO-BOUND $10^9$ | safe $c\approx0.24$ sampled |

**Exact missing estimate (any one suffices, each OPEN,
parity-sensitive, uniform/pointwise/one-sided):**
(i) $\mathscr L(N)\le-cW(N)$ uniform — MIN itself;
(ii) one-sided spectral/minor-arc error $\le(1-\delta)|\text{main}|$
uniform $N$, phases intact;
(iii) $\mu_4\ll x^{-1-\eta}$ for $f=\mathscr L/W$ over dyadic window;
(iv) FI axiom (B) for $a_m=\mathbf1_{N-m\text{ prime}}$;
(v) $\mathscr L\le(1-\eta)R$, $\eta>1$, plus $R\ge c'W$.
None implied by BV/GRH/EH/GEH, averaged Chowla, exceptional sets,
smoothing, weights, multi-scale data [PROVED ceilings / OPEN].

Ranked live directions: spectral (only non-circular in principle,
factor-14 one-sided gap), $\mu_4$ power saving (averaged, not
obviously twist-blocked, power gap), FI (B) (would evaluate all
bands). Dead, proved: Type-I any level, weights/profiles/symmetry,
Harman discarding, $\mu_2$ union, amplifier, smoothing.

**Goldbach, separation, MIN remain unproved.** The objective is
settled to this extent: target is one sign; nature gives it with
$c\approx0.24$ at $10^9$ decaying to $0.20257$; every known method
class either provably cannot see the sign or stops a quantified
factor/power short; the missing estimate is written exactly in five
equivalent-strength forms. A proof requires genuinely new
parity-sensitive cancellation at fixed $N$. Nothing in this attempt
is that proof, and nothing here is labelled as if it were.

## Sources
Engine files above with external citations therein (Motohashi, BHKM,
Blomer–Khan, Deshouillers–Iwaniec, Kuznetsov, DFI $\delta$-symbol,
Voronoi, Kim–Sarnak, Bettin–Chandee, FI 1998, Merikoski, Tao parity,
Polymath8b, Pintz, Chen/Wu, Lichtman, MRT Chowla). Internal:
minimum-theorem, liouville-limit (+engine files), liouville-dispersion,
separation-attempt, alternatives route 07, operator-approach.
