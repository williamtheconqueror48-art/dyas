# Liouville distinction and balanced semiprimes — notebook questions A and B

DYAS internal, 13 Dec 2026. Internal only; no public claim.
**Goldbach is not proved. Separation is not proved.** Every claim labelled
PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT / FALSE / CLAIMED
(unrefereed) / VERIFIED-TO-BOUND.

Notation as in `separation-attempt.md` / `separation-liouville-bl1.md`:
$N$ even, $z=\lfloor N^{1/3}\rfloor$, $R(N)$ = rough-complement count
($p\le N/2$ prime, $N-p$ $z$-rough), $G(N)$ prime complements,
$S(N)$ semiprime complements $N-p=rs$, $z<r\le s$ primes,
$\mathfrak L(N)=\sum_{\text{rough }N-p}\lambda(N-p)=S-G$,
$R=G+S$, $2G=R-\mathfrak L$ [PROVED, Lean-checked].
$W(N)=N(\log N)^{-2}\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.66016$. Heuristic point [HEURISTIC]:
$R/W\to1.1178$, $G/W\to0.6602$, $S/W\to0.4576$,
$\mathfrak L/W\to-0.2026$, $\mathfrak L/R\to-0.1812$.
Best provable today [PROVED, prior reports]: $\liminf R/W\ge0$,
$\limsup S/W\le4C_2=2.6406$; Type-I data at any level $\theta\le1$
cannot prove separation (parity-twist ceiling $A\le0.9152\le B$).

Notebook questions (Vansh, 13 Dec 2026):
A. Pointwise Liouville distinction — can we establish an upper bound
for $\mathfrak L(N)$ with the correct negative bias?
B. Balanced semiprime contributions — can a Type-II dispersion estimate
give a sufficiently strong upper bound for $S(N)$?
Addendum: can Heath–Brown + Kuznetsov/Motohashi produce cancellation in
the Liouville-weighted correlation that ordinary sieve cannot?

**Short answers.** A: No, not pointwise with current technology; the
negative-bias bound at the required strength is BL1(ii), OPEN and
Goldbach-strength. Averaged versions are PROVED. B: No known dispersion
estimate reaches the needed constant; best provable $S/W\le2.6406$
against needed $<0.9152$ (with Elliott–Halberstam lower) or $<1.1178$
(with lower-at-truth). Dispersion's averaging is over moduli/residues
with fixed residue; here the shift/residue is $N$ itself, growing, and
the target is one $N$. Addendum: Heath–Brown + $\delta$ + Kuznetsov is
the one non-circular reformulation (external automorphic spectrum), but
every estimate at the required strength is currently EQUIVALENT to
minor-arc control; parity re-enters through the truncated-$\mu$
coefficients, which are not Hecke eigenvalues.

---

## A. Pointwise Liouville distinction

### A.1 What the bound would say

$\mathfrak L(N)=S(N)-G(N)$ exactly [PROVED]. So an upper bound "with the
correct negative bias", e.g. $\mathfrak L(N)\le -cW(N)$ for some $c>0$
and all large even $N$, is *exactly* $G(N)-S(N)\ge cW(N)$: separation
with margin [PROVED algebra]. The weaker one-sided BL1(ii),
$\mathfrak L(N)\le(1-\eta)R(N)$, is $\iff G(N)\ge\eta R(N)/2$
[PROVED algebra]; paired with any $R\ge cW$, $c>0$, it is equivalent to
quantitative Goldbach $G\ge c_GW$ [PROVED modulo proved $R$ upper bound;
`separation-liouville-bl1.md` §4]. Heuristically $\eta$ could be as
large as $1.181$ since $\mathfrak L/R\to-0.1812$ [HEURISTIC]; nature's
margin is wide (compute §C: $\mathfrak L/R\approx-0.21$ at $10^8$
sampled, max $-0.208$ in window [VERIFIED-TO-BOUND]). The difficulty is
purely proof technology, not margin.

### A.2 What is provable pointwise

Only the trivial sign-free bound $|\mathfrak L(N)|\le R(N)\le2.6406W(N)$
[PROVED]. No pointwise upper bound $\mathfrak L(N)\le(1-\eta)R(N)$,
any $\eta>0$, is known; any such bound is parity-breaking, since the
parity-twist extremal sequence has $\mathfrak L/R=+1$ while matching all
Type-I congruence data at any level $\theta\le1$ [PROVED for method
class, `separation-lower-upper.md`]. In particular GRH and
Elliott–Halberstam, being distribution/Type-I inputs, do not yield it
[CONDITIONAL arithmetic in prior reports: EH gives lower $0.9152W$ vs
upper $1.3203W$, unseparated].

### A.3 What is provable on average

Averaged separation holds with the correct negative bias [PROVED]:
mean values $\sum_{N\le x}G\sim x^2/(4\log^2x)$,
$\sum S\sim\ln2\cdot x^2/(4\log^2x)$,
$\sum\mathfrak L\sim(\ln2-1)x^2/(4\log^2x)$; almost-all weighted
Hardy–Littlewood asymptotic with exceptions $O(x/\log^Ax)$; exceptional
set $E(x)\ll x^{0.72}$ (Pintz) [PROVED lit., prior reports]. So
$\mathfrak L(N)/R(N)\to-0.1812$ for almost all $N$ in the weighted
sense, and BL1(ii) holds for almost all $N$ [DERIVABLE from cited
almost-all results]. The quantifier is the entire obstruction:
almost-all $\ne$ all, and no amplifier distinguishing one $N$ from its
neighbours is known (`routes/07-hybrids.md` §6 [PROVED obstruction for
character amplifier; FALSE as route for shifting]).

### A.4 Relation to Chowla-type correlations — different problem

$\mathfrak L(N)$ is **not** a Chowla correlation. Chowla concerns
$\sum_{n\le x}\lambda(n+h_1)\cdots\lambda(n+h_k)=o(x)$ for *fixed*
shifts $h_i$, averaged over $n$ [OPEN for $k\ge2$ in ordinary form as of
the refereed literature surveyed]. Ours is a *reflection* correlation at
fixed sum $N$: $p$ prime, $m=N-p$ rough, weight $\lambda(m)$; the
"shift" is $N$ itself, growing with the range, and there is no average
over the shift. Known Chowla progress is all averaged in some variable:

- Matomäki–Radziwiłł–Tao (2015): Chowla averaged over shifts
  $h_i\le H$, $H\to\infty$, using multiplicative functions in short
  intervals [PROVED]. Tao (2016): logarithmically averaged two-point
  Chowla for fixed shift, "breaking the parity barrier for this
  problem" — the average is logarithmic in $n$ [PROVED].
  Matomäki–Radziwiłł–Tao–Teräväinen–Ziegler: higher uniformity of
  $\lambda$ in short intervals *on average* over interval location
  [PROVED].
- Lichtman (2022), Lichtman–Teräväinen (2022): Hardy–Littlewood–Chowla
  on average over shifts $h\le H$ [PROVED lit.].
- CLAIMED, unrefereed (Nov 2026 preprint, Lü–Wang–Wu,
  arXiv:2610.20242): $\sum_{p\le x}\mu(p+2)=o(\pi(x))$, fixed shift 2,
  averaged over primes $p\le x$. Even if correct, it is an average over
  $p$ at fixed shift; it does not bound $\mathfrak L(N)$ at a single
  $N$, where the complementary variable is constrained by $p+m=N$
  exactly. [CLAIMED; not relied on here.]
- CLAIMED, unrefereed (Sep 2026 manuscript): ordinary two-point Chowla
  with log saving for fixed affine forms. Same caveat: fixed forms,
  averaged over $n$; no uniformity as coefficients/shift grow like $N$
  is asserted. [CLAIMED; not relied on here.]

Why pointwise fixed-$N$ remains open: every technique above buys
cancellation by averaging over shifts, interval locations, logarithmic
scales, or $N$ itself. At fixed $N$ the sum $\mathfrak L(N)$ has
$\asymp W(N)$ terms each $\pm1$ with a *negative main term* $-0.203W$
[HEURISTIC] — it is not a cancellation-to-zero statement but a
main-term identification, equivalent to distinguishing prime from
semiprime complements inside one correlation. That is the parity
problem in its pointwise form [PROVED barrier for Type-I/sieve data].

### A.5 Verdict A

Negative-bias upper bound pointwise: **OPEN, Goldbach-strength**
(BL1(ii) is the economical form). Averaged: **PROVED**. Chowla
machinery does not transfer: wrong quantifier, wrong geometry
(fixed shift vs reflection at growing $N$).

---

## B. Balanced semiprime contributions and Type-II dispersion

### B.1 Where the mass is (compute, §C)

$S(N)$ split by $r=N^u$, $u\in(1/3,1/2]$ [VERIFIED-TO-BOUND, sampled
101 even $N$ in $[99.9\times10^6,10^8]$; heuristic constants
$C_2\int du/(u(1-u))$ per band]:

| band $u$ | $S_{\text{band}}/W$ mean | max | share | heuristic |
|---|---|---|---|---|
| $(1/3,0.375]$ | 0.1295 | 0.1328 | 26.8% | 0.1204 |
| $(0.375,0.40]$ | 0.0790 | 0.0811 | 16.3% | 0.0696 |
| $(0.40,0.4375]$ | 0.1115 | 0.1147 | 23.0% | 0.1018 |
| $(0.4375,0.475]$ | 0.1140 | 0.1173 | 23.6% | 0.0998 |
| $(0.475,0.5]$ | 0.0501 | 0.0514 | 10.3% | 0.0661 |
| total | 0.4842 | 0.4972 | 100% | 0.4576 |

No band is negligible; the most balanced band $u\to1/2$ is the
*smallest* share, and the bulk sits at $u\in(1/3,0.475]$. Any upper-bound
method must handle all bands; killing only the balanced end gains at
most ~10% of $S$ [VERIFIED-TO-BOUND + HEURISTIC]. Finite-$N$ values sit
~6% above heuristic limit at $10^8$ ($1/\log N$ drift, consistent with
prior compute).

### B.2 What dispersion actually gives

Linnik dispersion estimates a *variance over moduli* for a sequence in
arithmetic progressions; Bombieri–Friedlander–Iwaniec pushed level to
$4/7$ and Maynard to $3/5$ for primes in progressions with **fixed
residue $a$** and well-factorable weights [PROVED lit.]. Three
mismatches with $S(N)$:

1. **Residue/shift grows.** Here the relevant progressions are
   $p\equiv N\pmod r$ (switching: $N-p=rs$), residue $a=N$, modulus
   $r$ up to $N^{1/2}$. BFI/Maynard levels are for fixed $a$ (or
   $a$ small); prior report: dispersion $\theta\le5/8$ is
   fixed-$a$/triply-factorable and inapplicable as stated for growing
   $a=N$, and $<2/3$ anyway [PROVED assessment,
   `separation-attempt.md`].
2. **Averaging vs pointwise.** Dispersion concludes for almost all
   moduli $D$ (Chebyshev on variance); we need an upper bound at one
   $N$, summed over all $r$ in range. Averaging over $r$ is present
   (that is the sum), but the error must cancel *across $r$ at fixed
   $N$* to $o(W)$ — a bilinear estimate with shift $N$, not a variance
   over moduli of a fixed sequence.
3. **Upper bound, not asymptotic.** We need only
   $\limsup S/W<0.9152$ (EH lower) — a factor $2.9$ below current
   provable $2.6406$, factor $2.0$ above heuristic $0.4576$. Upper-bound
   sieve (linear sieve $F(s)$, switching, Chen double sieve, Harman
   sieve with Type-II information) is the natural tool; its constants
   are parity-limited: switching derived at $3.151W$, always worse than
   $S\le R\le2.6406W$ at same level [PROVED, prior report]. Chen/Wu/
   Lichtman-type constants bound $G$ or $D_{1,2}$, not $S$ [PROVED
   lit.]. No published $B<1.1178$ for $\limsup S/W$ [lit. survey,
   prior report].

### B.3 Bilinear form of $S$ and the exact missing estimate

Write (smoothed) $S(N)=\sum_{r\sim N^u}\sum_{s} \mathbf 1_{\mathbb P}(N-rs)$
with $rs\in[N/2,N]$. Detecting primality of $N-rs$ via
$\Lambda(N-rs)$ and Heath–Brown/Vaughan decomposition turns $S$ into
trilinear forms in $(r,s,d)$ with congruence condition $rs+d\equiv N$
type structure — a Type-II/III bilinear problem at fixed shift $N$
[PROVED identity machinery]. The exact missing estimate is:

> (MISS-S) Uniformly for even $N\to\infty$ and each dyadic
> $u\in[1/3,1/2]$: $\sum_{r\sim N^u}\bigl(\#\{s: N-rs\text{ prime}\}
> - \text{main term}_r\bigr)=o(W(N))$, or at least total upper bound
> $\limsup S/W\le B$ with $B<0.9152$.

(MISS-S) at asymptotic strength is EQUIVALENT to pointwise
Hardy–Littlewood for the semiprime correlation, hence Goldbach-strength
given $R$ bounds [EQUIVALENT, by $G=R-S$]. At constant strength
$B<0.9152$ it is the parity-breaking upper bound $\kappa<2$ of the
separation report [OPEN]. Known bilinear technology (DFI bilinear
Kloosterman, Bettin–Chandee, spectral methods; CLAIMED 2026
improvements to $N^{1/12}$ saving in balanced bilinear Kloosterman
forms, unrefereed) gives power savings in *averaged* bilinear forms
with arbitrary coefficients in restricted length/modulus ranges
[PROVED lit. for classical results]; none reaches (MISS-S) uniformly
in the growing shift $N$ at moduli $r\asymp N^{1/3..1/2}$ with the
$\Lambda$-detection of $N-rs$ retained. The deficit is the familiar
one logarithm / parity factor 2 [PROVED barrier identification,
`routes/07-hybrids.md` §§1–2,4].

### B.4 Verdict B

Type-II dispersion as known: **insufficient** — wrong residue regime,
wrong quantifier, constants parity-capped at $2.6406W$ provable vs
$0.9152W$ needed. Best achievable constant with current tech:
$\limsup S/W\le2.6406$ [PROVED]; no dispersion variant in the literature
improves this for $S(N)$ at fixed $N$. Missing estimate: (MISS-S)
above, OPEN, Goldbach-strength at asymptotic strength.

---

## C. Computation

C sieve to $10^8$, sampled even $N$ step 1000 in top $10^5$ windows at
$10^7$ and $10^8$ (101 values each), exact $G$ by prime lookup,
$S$ by enumerating $r$ bands and prime $s$ with $N-rs$ prime
[VERIFIED-TO-BOUND]:

- $10^7$ window: $G/W$ mean 0.7586 (min 0.7322), $S/W$ 0.4906
  (max 0.5172), $R/W$ 1.2492, $\mathfrak L/W$ $-0.2681$,
  $\mathfrak L/R$ $-0.2146$ (max $-0.2086$).
- $10^8$ window: $G/W$ mean 0.7425, $S/W$ 0.4842 (max 0.4972),
  $R/W$ 1.2267, $\mathfrak L/W$ $-0.2583$, $\mathfrak L/R$ $-0.2106$
  (max $-0.2084$). Band split in §B.1.
- Consistent with prior compute to $10^8$ and heuristic limits with
  $1/\log N$ drift [VERIFIED-TO-BOUND]. Script: `/tmp/split.c`
  (ephemeral; method stated above, reproducible).

## D. Lean fragment

No new Lean: band decomposition $S=\sum_{\text{bands}}S_{\text{band}}$
is finite additivity over a partition of the $r$-range, and the
identities $R=G+S$, $\mathfrak L=S-G$, $2G=R-\mathfrak L$ are already
kernel-checked (`research/lean/AlphaIdentity.lean`,
`RoughComplement.lean`) [PROVED]. A band-split formalisation would add
no analytic content.

---

## E. Addendum: Heath–Brown + Kuznetsov/Motohashi for $\mathfrak L(N)$

**Question.** Can Heath–Brown decomposition plus Kuznetsov/Motohashi
spectral machinery produce cancellation in the Liouville-weighted
correlation that ordinary sieve cannot?

**The machinery, honestly.** Heath–Brown's identity decomposes
$\Lambda$ exactly into convolutions of truncated $\mu_{\le z}$ with
$\log$ and $\mathbf 1$ [PROVED identity]. Inserted into the correlation
$\sum_n\Lambda(n)\lambda(N-n)$-type sums (or $\mathfrak L(N)$ via
$R,\mathfrak L$ identities), and detecting $n+m=N$ by the
$\delta$-method, one obtains shifted convolutions and, after
Poisson/Voronoi, sums of Kloosterman sums $S(m,n;c)$ [PROVED machinery].
Kuznetsov's trace formula converts averaged Kloosterman sums into a
spectral sum over Maass/holomorphic forms with Hecke eigenvalues
$\lambda_j(m)\lambda_j(n)$ and central $L$-values; the spectral large
sieve (Deshouillers–Iwaniec) bounds such families [PROVED lit.].
Motohashi's formula is the proved model: fourth moment of $\zeta$
$\leftrightarrow$ cubic moment of GL(2) $L$-functions, via spectral
decomposition of the divisor correlation $\sum_n\tau(n)\tau(n+b)$
[PROVED]. Blomer–Khan spectral reciprocity and Blomer–Humphries–Khan–
Milinovich Motohashi generalisations extend this to Dirichlet
$L$-functions and twisted moments [PROVED lit.]. This spectrum is
*external*: defined independently of Goldbach, so a bound there would
be genuinely new cancellation, not a restatement — **if** proved at
required strength [assessment, `routes/07-hybrids.md` §8].

**Where parity enters the spectral side.** $\lambda$ (Liouville) and
$\Lambda$ are not Hecke eigenvalue sequences. Their Dirichlet series
$\zeta(2s)/\zeta(s)$ and $-\zeta'/\zeta$ have no automorphic spectral
expansion; after Heath–Brown, the parity-sensitive residue is exactly
the truncated-$\mu$ coefficients $\mu_{\le z}$, which survive into the
Kloosterman/spectral side as arbitrary-looking coefficient sequences.
Spectral large sieve bounds treat them by $L^2$ norm — i.e. by absolute
values at the coefficient level — which is precisely where the
one-logarithm parity deficit reappears [PROVED barrier identification,
hybrids §§2,5,7]. Motohashi works for $\tau$ because $\tau$ *is* an
Eisenstein Hecke eigenvalue sequence; $\mu_{\le z}$ is not.

**Exact estimate needed vs known.** Needed: off-diagonal spectral sum
$=o(W(N))$ (unweighted) / $o(N)$ (weighted $\Lambda$ normalisation),
uniformly in even $N$, with $\mu$-truncations retained — equivalently
$\mathfrak L(N)\le(1-\eta)R(N)$ pointwise [EQUIVALENT to BL1(ii) /
minor-arc bound]. Known: power-saving bounds for bilinear Kloosterman
forms in restricted ranges (DFI $N^{1/48}$, Bettin–Chandee, spectral
improvements; CLAIMED 2026 $N^{1/12}$ balanced saving, unrefereed),
spectral reciprocity for moments *averaged over families* (level,
twist, spectral parameter) [PROVED lit.]. None is uniform in a single
growing shift $N$ at the required strength; family averaging is again
the wrong quantifier, and amplifier arguments fail for want of a
known-large quantity singling out $N$ [PROVED obstruction, hybrids §6].

**Verdict addendum.** Cancellation genuinely external *in principle*
(non-circular reformulation), **EQUIVALENT** to minor-arc/BL1(ii) at
the strength needed with current estimates. It remains the most
promising research direction on the map — subconvexity technology has
repeatedly found savings there — but today it produces no bound on
$\mathfrak L(N)$ beyond $|\mathfrak L|\le2.6406W$ [PROVED status].

---

## Sources

- Internal: `separation-attempt.md`, `separation-liouville-bl1.md`,
  `separation-lower-upper.md`, `routes/07-hybrids.md`,
  `rough-complement.md` (constants, ceilings, equivalences).
- Matomäki–Radziwiłł–Tao, *An averaged form of Chowla's conjecture*,
  Algebra Number Theory 9 (2015): https://arxiv.org/abs/1503.05121
- Tao, *logarithmically averaged Chowla/Elliott*:
  https://ar5iv.labs.arxiv.org/html/1509.05422
- Matomäki–Radziwiłł–Tao–Teräväinen–Ziegler, higher uniformity:
  https://arxiv.org/pdf/2007.15644
- Lü–Wang–Wu, *On the Hardy–Littlewood–Chowla Conjecture* (Nov 2026,
  CLAIMED/unrefereed): https://arxiv.org/html/2610.20242
- Blomer–Humphries–Khan–Milinovich, Motohashi identity generalisation:
  https://arxiv.org/pdf/1902.07042
- Blomer–Khan, spectral reciprocity: https://arxiv.org/pdf/1706.01245
- Helfgott, minor arcs (Vaughan Type I/II):
  https://archive.org/stream/arxiv-1205.5252/1205.5252_djvu.txt
- Bilinear Kloosterman / spectral large sieve (incl. CLAIMED 2026
  improvements): https://arxiv.org/html/2611.34917 ;
  Young, GL3 spectral large sieve: https://arxiv.org/pdf/1505.02150
