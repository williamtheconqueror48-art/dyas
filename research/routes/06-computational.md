# Route 6 — Computational / certificate limits for binary Goldbach

**Internal research note, DYAS, 13 December 2026. No public claim.**
Labels: **PROVED** (literature theorem), **VERIFIED-TO-BOUND** (finite
computation), **CONJECTURED**, **PREDICTED/ESTIMATE** (heuristic or
extrapolation, never a theorem), **BARRIER**.

## 0. Verdict

Computation closes a Goldbach-type problem only when analysis first
supplies an *explicit finite threshold* $N_0$: every target $\ge N_0$ is
handled analytically, every target $<N_0$ by a finite check, and the two
ranges overlap. Ternary Goldbach was closed exactly this way
(Helfgott–Platt). Binary Goldbach has no such threshold at any height —
not a large one, not an ineffective one that merely needs making
explicit, but *none*: there is no proved pointwise statement of the form
"every even $N\ge N_0$ is $p+q$" for any $N_0$, effective or not, because
that statement, minus a finite check, *is* the conjecture. **[BARRIER]**
Everything computational in this route — pushing $4\cdot10^{18}$ higher,
better explicit zero-free regions, Lean certificates — operates on the
finite leg or on constants inside other theorems. None of it shortens an
infinite remaining range. The route's value to DYAS is therefore
metrological: it measures the frontier honestly, prices its extension,
and specifies what a certificate can and cannot certify.

## 1. The template: analytic threshold + finite check

The closing architecture has three parts, all explicit:

1. **Analytic leg.** A theorem: for all targets $n\ge N_0$ (stated
   number), a weighted representation count satisfies
   $\text{main term} - \text{error} > 0$, with every constant in the
   error evaluated numerically — no $O(\cdot)$ with unspecified
   constant, no "sufficiently large", no ineffective Siegel-type input
   left unevaluated.
2. **Finite leg.** A computation verifying all targets $<N_0$ (in
   practice overshooting $N_0$ for safety margin), with rigorous
   arithmetic where floating point is used (interval arithmetic), and
   independent cross-checks.
3. **Overlap audit.** The two ranges must provably meet; the seam is
   where such proofs most often leak.

If any constant in leg 1 is ineffective, $N_0$ is not a number and leg 2
cannot start. If leg 1 is only an *almost-all* statement, leg 2 would
have to check an exceptional set that is not known to be finite, let
alone located. Binary Goldbach fails at leg 1 in both ways (§4).

## 2. The verification frontier: $4\cdot10^{18}$, still current

**[VERIFIED-TO-BOUND]** Oliveira e Silva, Herzog & Pardi verified even
Goldbach for all even $n\le 4\cdot10^{18}$ (*Mathematics of Computation*
83 (2014), 2033–2060; published electronically 2013), double-checking to
$4\cdot10^{17}$, at a cost of roughly 770 single-core CPU-years. Method:
cache-efficient segmented sieve plus minimal-partition marking — for
each even $n$ they computed the least prime $p(n)$ with $n-p(n)$ prime;
the largest minimal prime needed anywhere in range is $9781$, first at
$n=3\,325\,581\,707\,333\,960\,528$. Near $10^{18}$ their code averaged
about 10 clock cycles per odd number tested for primality. Via
Ramaré–Saouter, the same computation implies ternary Goldbach to
$8.37\cdot10^{26}$ with no extra work.
<https://sweet.ua.pt/tos/bib/4.12.html>

**Currency check (13 Dec 2026).** A web search for any refereed
extension beyond $4\cdot10^{18}$ found none: the 2014 bound remains the
published frontier cited in current literature (e.g. the explicit-Chen
paper below still cites it as the verification limit). Unrefereed
volunteer claims of small extensions past $4\cdot10^{18}$ circulate but
are not journal-verified and are **not** counted here. **[ESTIMATE of
literature state, search-based]** DYAS's own run — every even
$n\le10^9$, 0 failures, ~21 s wall on 4 threads — is nine orders of
magnitude below the frontier and is an independent checkable artefact,
not a frontier claim (`compute/ANALYSIS.md`).

Why has nobody pushed it? Not impossibility (§6 prices
$10^{19}$–$10^{20}$ as feasible) but absence of payoff: with no analytic
threshold, $10^{20}$ proves exactly as much as $4\cdot10^{18}$ — a finite
initial segment. The frontier is a record, not a lemma.

## 3. How ternary Goldbach actually closed

**[PROVED]** Helfgott's proof is the template of §1 executed at full
scale, and it is worth stating precisely because it shows what binary
would need.

*Analytic leg.* Circle method with Gaussian smoothing. Major arcs
($\alpha$ near rationals of small denominator) are handled by explicit
formulas for $\sum \Lambda(n)\chi(n)$; crucially, instead of a zero-free
region, Helfgott uses Platt's *finite, rigorous verification of GRH* for
Dirichlet $L$-functions of bounded conductor ($q\le150\,000$, even
$q\le300\,000$) and bounded height, with interval arithmetic — a finite
computation feeding the analytic leg, still unconditional because the
verification is a proof for that finite range, not an assumption.
Minor arcs are handled by explicit exponential-sum bounds (Vaughan
identity, large sieve) with every constant evaluated. The 2013
major-arcs paper states the proof works for $n\ge10^{29}$ (later
presentations quote $10^{27}$; the discrepancy is immaterial because of
the finite leg's overshoot). Contrast Vinogradov 1937: threshold
$e^{3100}\approx10^{1346}$ in the best pre-Helfgott explicit form —
finite in principle, uncheckable forever. Helfgott's achievement was
dragging $N_0$ down ~1317 orders of magnitude into computational reach.
<https://arxiv.org/abs/1305.2897v3>

*Finite leg.* Helfgott–Platt verified ternary Goldbach to
$8.875\cdot10^{30}$ (*Experimental Mathematics* 22 (2013), 406–409),
overshooting $10^{29}$ by a factor of ~89. They did **not** enumerate
$10^{30}$ numbers. The prime-ladder trick: binary verification to
$4\cdot10^{18}$ plus a ladder of primes $p_i$ with gaps
$p_{i+1}-p_i\le4\cdot10^{18}$ implies ternary up to $4\cdot10^{18}$ past
the last rung (for odd $n$, pick a rung $p_i$ with $n-p_i$ even and
$\le4\cdot10^{18}$; then $n-p_i$ is a sum of two primes). Rungs were
found as Proth primes $k2^m+1$ (fast deterministic primality test),
492,700 ranges checked, ~40,000 core-hours — about 4.6 core-years to
certify a range $2.2\cdot10^{12}$ times wider than the binary frontier.
The ladder is the one genuinely reusable computational idea here: a
*covering certificate* whose size is (range)/(verified width), not
(range). It works for ternary because one prime can be peeled off
freely; for binary there is nothing to peel. **[BARRIER: no ladder
analogue for binary]**
<https://arxiv.org/pdf/1305.3062>

## 4. What binary would need, and why the range is currently infinite

A binary analogue needs an explicit pointwise lower bound
$R(N)\ge \mathfrak S(N)N - E(N) > 0$ for all even $N\ge N_0$, where
$R(N)=\sum_{p_1+p_2=N}\log p_1\log p_2$ and
$\mathfrak S(N)\ge2C_2\approx1.32$. Three independent obstructions:

**(a) No pointwise theorem exists at any threshold.** The circle method
for binary has one prime too few: main term $\asymp N$, while minor-arc
control via $L^2$ (Parseval: $\int|S(\alpha)|^2\approx N\log N$) only
yields *almost-all* results. Best classical exceptional-set bounds are
of the form $E(X)\ll X^{0.72}$ (Pintz 2018, improving Lu's $X^{0.879}$),
with *ineffective* implicit constant and threshold — i.e. they permit
$\sim X^{0.72}$ exceptions, do not locate them, and do not even give a
computable $X_0$ above which the bound holds. Even under GRH the
exceptional set is only $O(N^{1/2}\log^3 N)$ (Goldston): GRH sharpens
major arcs but is not known to imply binary Goldbach pointwise.
(Unrefereed 2026 preprints claiming stronger exceptional exponents, and
quasi-RH zero-free strips, surfaced in search; excluded here pending
refereeing.) **[PROVED state of knowledge; BARRIER]**
<https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf>

**(b) The nearest pointwise theorem is (1+2), with an absurd explicit
threshold.** Chen's theorem (prime + semiprime) was made fully explicit
by Bordignon–Johnston–Starichkova: every even
$N>\exp(\exp(32.7))\approx10^{6.9\cdot10^{13}}$ is prime + product of
$\le2$ primes; under GRH, $\exp(\exp(15.85))\approx10^{3.3\cdot10^6}$
(Bordignon–Starichkova). So even the *weakened* pointwise statement,
once explicit, sits $10^{13}$ digits beyond any conceivable finite leg —
and the parity barrier says sieve methods cannot upgrade (1+2) to (1+1)
at any threshold. Explicitness and feasibility are different axes;
binary currently has neither. **[PROVED]**
<https://arxiv.org/html/2207.09452>

**(c) Ineffectivity.** Where Siegel zeros enter (Siegel–Walfisz,
exceptional-modulus cases), constants are ineffective in principle, not
just unevaluated. Helfgott circumvented this for ternary by finite GRH
verification at bounded conductor; a binary proof would need the same
circumvention *plus* a minor-arc/parity breakthrough. Computation can
supply the first, never the second.

Conclusion: the "remaining range" for binary is $[4\cdot10^{18},\infty)$,
genuinely infinite. Any finite extension, however large, leaves it
infinite. **[BARRIER]**

## 5. Explicit zero-free regions and PNT in AP: relevance and limits

These results are the constant-sharpening machinery inside leg 1 of any
future threshold proof, and inside explicit Chen-type results now:

- **Zero-free regions.** For $\zeta$: Mossinghoff–Trudgian–Yang,
  no zeros with $\sigma\ge1-1/(5.558691\log|t|)$, $|t|\ge2$, plus an
  explicit Vinogradov–Korobov region; Platt–Trudgian verified RH to
  height $3\cdot10^{12}$. For Dirichlet $L$-functions: Kadiri, $R=5.60$
  in $\sigma\ge1-1/(R\log(q\max(1,|t|)))$ for $3\le q\le400\,000$
  (the range where finite GRH verification assists), improving
  McCurley's $R=9.646$; Khale gave the first explicit
  Vinogradov–Korobov region for Dirichlet $L$-functions.
  <https://arxiv.org/pdf/2212.06867v1>
  <https://www.cs.uleth.ca/~kadiri/articles/explicit_zerofree_regions_for_dirichlet_l_functions.pdf>
- **Explicit PNT in AP.** Bennett–Martin–O'Bryant–Rechnitzer: e.g.
  $|\theta(x;q,a)-x/\varphi(q)|<\frac1{160}x/\log x$ for $3\le q\le10^5$,
  $x\ge8\cdot10^9$, with sharper per-modulus constants; stronger
  de la Vallée Poussin-type bounds for larger $q$ at much larger $x$.
  This is the input that makes explicit sieve/Chen thresholds finite
  numbers at all. <https://arxiv.org/abs/1802.00085>

**Relevance, quantified.** In threshold proofs $N_0$ typically looks
like $\exp(\exp(C))$ with $C$ built from zero-free constants, sieve
constants and arc parameters (cf. Chen: $C=32.7$). Halving $R$ or
sharpening BMOR constants moves $C$ by $O(1)$, i.e. moves $\log\log N_0$
— enormous in $N_0$, irrelevant to feasibility while $C$ stays
$\gg\log\log(4\cdot10^{18})\approx3.7$. To meet the existing finite leg,
a binary analytic leg would need $N_0\le4\cdot10^{18}$, i.e. an explicit
pointwise proof whose constants are *already* in computational range —
a qualitative breakthrough (parity/minor arcs), after which
constant-sharpening of the Platt–Trudgian/Kadiri/BMOR type would decide
whether the seam closes at $10^{18}$ or needs $10^{25}$. Until then
these results improve (1+2) thresholds and exceptional-set exponents,
not binary Goldbach. **[PROVED inputs; ESTIMATE of impact]**

## 6. Cost of extending the frontier beyond $4\cdot10^{18}$

**[ESTIMATE]** Verification cost is essentially linear in range
(segmented sieve; per-number work grows only like $\log\log N$ and the
slow growth of minimal primes — mean $p(n)$ was 36.4 on
$(10^8,10^9]$ in DYAS's run, max 1789; max 9781 to $4\cdot10^{18}$).
Scaling Oliveira e Silva's ~770 core-years (2012-era cores) linearly,
with a generous 4× modern per-core speedup:

| target | factor | core-years (2012) | core-years (modern, est.) |
|---|---|---|---|
| $10^{19}$ | 2.5 | ~1,900 | ~480 |
| $10^{20}$ | 25 | ~19,000 | ~4,800 |
| $10^{21}$ | 250 | ~190,000 | ~48,000 |
| $10^{27}$ (ternary-style $N_0$) | $2.5\cdot10^8$ | $1.9\cdot10^{11}$ | $4.8\cdot10^{10}$ |

So $10^{19}$ is a modest cluster project (480 core-years ≈ 1 year on
500 cores), $10^{20}$ a serious one, and direct enumeration to a
hypothetical analytic threshold of $10^{27}$ is absurd — which is why
ternary needed the ladder, and why any future binary closure would need
either $N_0$ near $10^{18}$–$10^{20}$ or a covering-certificate idea
that does not currently exist. Cross-checks (double-checking, as
Oliveira e Silva did to $4\cdot10^{17}$) roughly double the price;
hardware-error rates at $10^{20}$ operations make some redundancy
mandatory, not optional.

Certificate *storage* is worse than compute. A per-even certificate
(minimal-prime index, ≤11 bits since $p(n)\le9781$ in range) for
$2\cdot10^{18}$ evens is ~2.75 exabytes; even a 1-bit pass/fail record
is 250 petabytes. Nobody stores the certificate; the computation is
trusted via code review, double-checking and spot re-runs. That trust
model is exactly what Lean kernel checking was supposed to improve —
at a price (§7).

DYAS calibration: linear extrapolation of its $10^9$ run (84
core-seconds) to $4\cdot10^{18}$ gives ~10,600 core-years, ~14× the
optimised frontier cost.

## 7. Certificate and Lean kernel limits: $10^4$ vs $10^9$

DYAS currently has three tiers, and the gaps between them are the
lesson:

- **Kernel-checked (Lean, `decide +kernel`): $10^4$.** 4,999 certificate
  entries (least prime per even), checker `checkFrom` proved sound
  (`checkFrom_sound`), 10 chunks, ~39 s clean build on 4 cores, no
  `native_decide`, axiom audit clean. This tier's value is logical, not
  numerical: it proves the *checker* means what it claims.
- **Computed (C/OpenMP): $10^9$.** VERIFIED-TO-BOUND, cross-checked by
  independent Python/FFT/Miller–Rabin, but trusted as a program run.
- **Literature frontier: $4\cdot10^{18}$.** Trusted as a refereed
  computation with partial double-check.

Why can't the kernel tier simply scale? DYAS's checker trial-divides
$n-p$ up to $\sqrt{n-p}$, so total divisor steps to bound $B$ grow like
$B^{3/2}/3$: $3.3\cdot10^5$ steps at $B=10^4$, $3.3\cdot10^8$ at
$10^6$ (~1000× the current kernel work, i.e. core-hours), $10^{13}$ at
$10^9$ (~$3\cdot10^7$×, i.e. $\sim10^5$ core-years of kernel
reduction). Kernel reduction is term rewriting — orders of magnitude
slower per step than compiled code; only `Nat` literal arithmetic is
accelerated (delegated to GMP). `native_decide` would run compiled code
but adds a compiler-trust axiom (`Lean.ofReduceBool`/`Lean.trustCompiler`),
collapsing tier 1 into tier 2 with extra steps; DYAS correctly forbids
it. Even with a Miller–Rabin checker (polylog per entry), $10^9$ needs
$5\cdot10^8$ certificate entries (~1 GB at 2 bytes/entry raw, far more
as Lean terms) and $\ge10^{11}$ kernel reduction steps. **[ESTIMATE]**
<https://lean-lang.org/doc/reference/4.28.0-rc1/ValidatingProofs/>

The plausible kernel-scaling trick is *packing*: encode a segmented
sieve bitset (62.5 MB at $10^9$ in DYAS's compute leg) as a few huge
`Nat` literals and let GMP-accelerated bitwise `Nat` operations do
word-parallel work inside the kernel, with a once-proved soundness
theorem for the packed checker (reflection). This could plausibly move
kernel verification to $10^7$–$10^9$ — still $10^9$ times short of the
frontier, and it certifies a finite segment that is already believed.
Its real use would be certifying *covering* objects (ladders, arc
parameter tables, interval-arithmetic bounds) whose size is logarithmic
in the range they cover — the Helfgott–Platt pattern — not per-even
certificates. **[PREDICTED design direction, not implemented]**

## 8. Lean fragment idea: the threshold interface

The honest formalisation target for this route is not a bigger
certificate but the *seam* of §1, stated so that any future analytic
threshold plugs in and the finite leg is checked against it:

```lean
-- DESIGN SKETCH, not compiled; names follow DYAS formalisation/
theorem goldbach_of_threshold
    (N₀ : Nat)
    (analytic : ∀ n, Even n → N₀ ≤ n → ∃ p q, Prime p ∧ Prime q ∧ p + q = n)
    (cert : List Nat)
    (hcert : checkFrom 4 cert = true)          -- kernel-checked finite leg
    (hseam : N₀ ≤ 4 + 2 * cert.length) :        -- ranges overlap, no gap
    GoldbachBinary := by
  intro n hn hgt
  by_cases h : N₀ ≤ n
  · exact analytic n hn h
  · exact checkFrom_sound 4 cert hcert (by decide) n hn
      (by omega) (by omega)  -- n in [4, 4 + 2*length) by h, hseam, hn
```

Companion pieces worth formalising, in order of value: (i) a
`Ladder` structure + soundness theorem (binary-to-$B$ + prime ladder
with gaps $\le B$ ⇒ ternary to last rung $+B$) — this formalises
Helfgott–Platt's finite leg modulo its two computational inputs, stated
as explicit hypotheses; (ii) a packed-bitset sieve checker with
reflection soundness, benchmarked at $10^6$–$10^7$ before any claim;
(iii) `ChenExplicit` as STATEMENT-ONLY with threshold
$\exp(\exp(32.7))$ recorded, to keep "explicit" and "feasible"
visibly distinct on the site. None of these advances binary Goldbach;
all of them make DYAS's labelling machine-checkable at the seam where
a future proof would have to close. **[Design proposal]**

## 9. Barrier summary

| Question | Answer | Label |
|---|---|---|
| Frontier current? | $4\cdot10^{18}$ (2014), no refereed extension found | VERIFIED-TO-BOUND |
| Analytic threshold for binary? | None at any height; exceptional set $O(X^{0.72})$, ineffective | BARRIER |
| Explicit (1+2) threshold? | $\exp(\exp(32.7))$; GRH: $\exp(\exp(15.85))$ | PROVED |
| Cost to $10^{19}$ / $10^{20}$? | ~480 / ~4,800 modern core-years | ESTIMATE |
| Per-even certificate at frontier? | ~2.75 EB; not storable, trust via re-run | ESTIMATE |
| Lean kernel tier? | $10^4$ proved-checker; $B^{3/2}$ scaling blocks $10^9$ | VERIFIED-TO-BOUND |
| What computation *can* do | finite legs, ladders, finite GRH checks, constant-sharpening | PROVED (ternary) |

Computation is a closing tool, not an opening one: it finished ternary
Goldbach because analysis first made the remaining range finite and
small. For binary, the remaining range is infinite, and this route's
honest output is the measurement of that fact.
