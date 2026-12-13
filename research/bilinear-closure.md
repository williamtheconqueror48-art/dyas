# DYAS — Bilinear formal closure and arithmetic audit

Commissioned by Vansh, 13 Dec 2026. Inputs: `mobius-bilinear.md`,
`parity-duality.md` (+ dualisation/transformations/audit),
`lean/DyasResearch/MobiusBilinear.lean`, `lean/INDEX.md`.
**Goldbach is NOT proved. MIN is NOT proved. Separation is NOT
proved.** BIL-MAIN and BIL-TAIL remain OPEN explicit hypotheses.
Labels: PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / OPEN /
CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND.

Notation as in `mobius-bilinear.md`: `N` even, `z = floor(N^(1/3))`,
`script-L(N) = sum_{p<=N/2} rho_N(N-p) lambda(N-p) = S(N)-G(N)`,
`W(N) = N/log^2 N prod_{odd l|N} (l-1)/(l-2)`. Dyadic blocks
`S(2^j)` are the `a = 1` dual blocks, `2^j < b' <= 2^(j+1)`.

## Verdict

The conditional architecture is now formally closed: exact block
decomposition proved in Lean (no abstract `BlockDecomposition`),
tail aggregation and square correction bounded, conditional chain
to MIN and quantitative Goldbach kernel-checked. The one false
assertion found, `gcd(d1*b', N) = 1`, is corrected below with an
exact gcd partition; the diagonal terms it hid contribute
`O(omega(N)) = o(W)` grouped, so no constant in the architecture
changes. The two analytical inputs remain OPEN and are audited
independently in §5.

## 1. Coprimality audit: the claim is false; exact gcd partition

### 1.1 Counterexample [PROVED]

`mobius-bilinear.md` §1.1 asserted `d1` is "automatically
`(d1*b', N) = 1` on terms with `N - a^2*d1*b' > z` prime (a common
prime factor of `a^2*d1*b'` and `N` divides the prime complement)".
The parenthetical is correct; the conclusion is not: the common
factor can be the complement itself. Diagonal configuration
`N = 2p`, `a = 1`, `d1 = 1`, `b' = p`: complement `N - b' = p`
prime, `alpha = 1`, but `gcd(b', N) = p != 1`. Concrete instance
`N = 10, z = 2, b' = 5` is kernel-checked
(`DyasBilinearClosure.gcd_claim_false`,
`gcd_diagonal`). The claim in `mobius-bilinear.md` §1.1 is
corrected in place.

### 1.2 Exact classification [PROVED]

Let `m = a^2*d1*b'`, `q = N - m` prime, `N/2 <= m <= N-2`
(so `2 <= q <= N/2`). If a prime `l` divides both `m` and `N`,
then `l | N - m = q`, so `l = q`
(`DyasBilinearClosure.common_prime_eq_complement`, core-Lean
`PrimeNat`). Hence, on every nonzero dual term (where
`mu(b') != 0` forces `b'` squarefree, `d1` squarefree,
`(d1, b') = 1`, so `d1*b'` squarefree; `a > 1` terms have
`m = r^2`, §4):

- either `gcd(m, N) = 1` (coprime terms), or
- `gcd(m, N) = q`, where `q` is a prime divisor of `N`,
  `q <= N/2`, and `m = N - q` (diagonal terms).

There is no third case, and no multiplicity is lost: the
partition is by the value of `gcd(m, N)` at term level
`(a, d1, b')`. Lean formalises the `b'`-level partition of the
`a = 1` sum exactly (`a1Sum_gcd_partition`, predicate split, no
sign or multiplicity loss); term-level grouping is the text
argument here plus numeric verification (§1.4).

### 1.3 Diagonal contribution is negligible [PROVED, grouped]

Group diagonal terms by `m = N - q`, one group per prime divisor
`q <= N/2` of `N`, at most `omega(N)` groups. Within a group the
dual sum over all `(a, d1, b')` with `a^2*d1*b' = m` equals
`rho_N(m) * lambda(m) in {-1, 0, 1}` (grouping by `m` recovers
the original summand, dualisation §3; `a = 1` part alone equals
`mu(m)` if `m` is `z`-rough squarefree, else `0`). Hence total
diagonal contribution `D(N)` satisfies `|D(N)| <= omega(N)
= O(log N) = o(W(N))`. Signed contributions are retained in the
grouping; nothing is bounded term-by-term (individual diagonal
terms can be numerous — 3,802 of 127,464 nonzero `a = 1` terms
for even `N <= 2000` — but cancel/group to at most `omega(N)`).

### 1.4 Numeric verification [VERIFIED-TO-BOUND]

`research/bilinear_closure_check.py`, exact integer arithmetic,
every even `4 <= N <= 2000` (999 values), all assertions passed:
127,464 nonzero `a = 1` terms, 3,802 diagonal at 954 values of
`N`, every diagonal term satisfies `gcd(m,N) = q = N-m` prime,
`q | N`, `q <= N/2`; grouped diagonal in `{-1,0,1}` per group,
`|D(N)| <= omega(N)` throughout, `D(N) in {-1,0,1,2}`.
Diagonal family `N = 2p`: 168 values, term `d1=1, b'=p` value
`-1` always present. `a > 1` terms: 13,460, of which 908
diagonal, same classification, grouped total `0` or `1`.

### 1.5 Dependent arguments [audit]

Every subsequent use of coprimality with `N` was searched
(`mobius-bilinear.md`, `parity-duality*.md`, Lean library):

- `mobius-bilinear.md` §1.1 bullet: the false assertion itself;
  corrected. No later displayed estimate in that report quotes
  `(d1*b', N) = 1` as an input.
- §4.2 (Mobius in APs, `max_{(a,q)=1}`), §4.4 (dispersion,
  `(a,q)=1` main terms, `phi(q)`), §4.5 (BV, residue `N mod q`):
  these already flag residue `a = N` growing as a mismatch.
  With the gcd partition, the coprime part is exactly where
  `(residue, modulus) = 1` can hold; the diagonal part is
  `O(omega(N))` grouped and must be removed before quoting any
  fixed-residue theorem. This changes no constant and no verdict
  in §§4–6: the obstructions there (growing residue, weights
  `rho(q)mu(q)` not well-factorable, sign loss at Cauchy) are
  unaffected.
- Lean: `alphaCoeff` assumes only `Nat.gcd d1 bp = 1` (correct,
  from the gcd collapse), never `gcd(d1*bp, N) = 1`. No Lean
  declaration depended on the false claim; affected module
  recompiled clean (§7).

## 2. Complete block decomposition [PROVED in Lean, conditional identity for scriptL]

Definitions (`DyasBilinearClosure`, exact, matching
`mobius-bilinear.md` §1): `termA1 N z b'` the `a = 1` dual
summand; `block N z j = sum_{2^j < b' <= 2^(j+1)} termA1`;
`a1Sum` the `a = 1` dual sum `1 <= b' <= N`;
`mainDyadic N z J = termA1 1 + sum_{j<J} block j` (the `b' = 1`
term plus main blocks; report choice `2^j <= sqrt N`);
`tailDyadic N z J K = sum_{J<=j<K} block j`;
`eSquare N z` the prime-square sum over `r <= Nat.sqrt N`,
`N/2 <= r^2 <= N-2`, weight `rho(r^2) lambda(r^2)`,
`N - r^2` prime.

Proved generally (kernel-checked, no finite-check upgrade):

- `dyadic_partition`: blocks `j < J` exactly cover
  `2 <= b' <= 2^J`, by induction on `J` with interval splitting.
- `termA1_eq_zero_of_gt`: terms `b' > N` vanish (interval
  condition), so the boundary block is harmless.
- `a1Sum_eq_main_add_tail`: for `2 <= N`, `J <= K`, `N <= 2^K`,
  `a1Sum = mainDyadic J + tailDyadic J K`. This replaces the
  abstract `BlockDecomposition` hypothesis for the dual sum.
- `scriptL_decomposition`: given the text identity
  `scriptL N z = a1Sum N z + eSquare N z` (dualisation +
  `a > 1` prime-square grouping; hypothesis in Lean,
  finite-checked in `ParityDuality.lean`, text-proved in
  `parity-duality-dualisation.md` §3/§5, numerically exact to
  `N = 2000` including `a > 1` dual sum `= E_square`),
  `scriptL = S_main + S_tail + E_square` exactly.

Status honesty: the decomposition of the dual sum is PROVED in
Lean; the identification of the dual sum with `scriptL` and of
the `a > 1` part with `E_square` is text-proved and
finite-checked, supplied as an explicit hypothesis
(`hdual`), not silently upgraded.

## 3. Tail aggregation [PROVED]

Tail blocks are `B = 2^j` with `sqrt N < B <= N`, i.e.
`(1/2) log2 N < j <= log2 N`; count
`<= (log N)/(2 ln 2) + 1` [PROVED arithmetic; numeric max count
5 to `N = 2000` vs bound 6.482, min slack 0.5]. The final
boundary block (`B <= N < 2B`) is included; its terms with
`b' > N` vanish (`termA1_eq_zero_of_gt`), terms `b' <= N` are
genuine tail terms bounded by BIL-TAIL as stated. From
`|S(2^j)| <= delta * W(N)/log N` per block, triangle inequality
over the explicit finite block list (`tail_aggregation`,
kernel-checked: `|sum| <= (K-J) * Bnd`) gives

`|S_tail| <= delta * W(N)/(2 ln 2) + delta * W(N)/log N
          = delta * W(N)/(2 ln 2) + o(W(N))`.

The block-count bound is an analytic input hypothesis in the
Lean chain (`hcount` form via `tau`); the finite summation and
triangle inequality are proved. Rational approximation:
`69/100 < ln 2 < 70/100` (`ln2_rat_bounds`, kernel-checked
rational inequalities), so `1/(2 ln 2) < 50/69 = 0.7246...` and
`eta > delta/(2 ln 2)` is implied by the rational condition
`eta > (50/69) * delta` — a sufficient explicit-constant form.

## 4. Square correction [PROVED bound; o(W) analytic]

`E_square` as defined is a sum of `Nat.sqrt N + 1` terms each of
`natAbs <= 1`, so `|E_square| <= Nat.sqrt N + 1`
(`eSquare_natAbs_le`, kernel-checked), i.e. `O(sqrt N)`; in fact
`E_square >= 0` is the count of primes `r > z` with
`N/2 <= r^2 <= N-2`, `N - r^2` prime [text + VERIFIED-TO-BOUND:
distribution `{0:446, 1:317, 2:184, 3:51, 4:1}` to `N = 2000`,
max `E/sqrt N = 0.4082`]. And `sqrt N = o(W(N))` [PROVED
analytic]: `W(N) >= N/log^2 N` (product factor `>= 1`), so
`(sqrt N + 1)/W(N) <= (sqrt N + 1) log^2 N / N -> 0`; explicit
eventual form: for any `eps > 0`, `|E_square| <= eps * W(N)`
for large `N`, supplied in Lean as the `herr` hypothesis with
`eps` absorbed in `hconst`. No constant in MIN depends on it.

## 5. Audit of the two analytical inputs [both OPEN]

### BIL-MAIN: `S_main(N) <= -eta * W(N)` [OPEN, parity-sensitive]

This clause carries the parity content. Heuristically
`S_main/W -> C2(ln 2 - 1) = -0.20257` (signed mass at
`alpha <= 1/2`), so any `eta < 0.20257` is eventually true in
nature [HEURISTIC; VERIFIED-TO-BOUND profile in
`mobius-bilinear.md` §1.3]. Provably: Type-I data at any level
`theta <= 1` are compatible with the parity twist
`script-L/W = +0.9152`, in which main-range mass is positive;
hence BIL-MAIN is false in the countermodel and any proof must
use a parity-sensitive input false there [PROVED abstract
incompatibility]. Equivalent in strength to MIN modulo BIL-TAIL
at `eta` just above `delta/(2 ln 2)` [EQUIVALENT-TO-MIN modulo
tail]. No known estimate supplies it at fixed `N`: Vaughan/
Heath–Brown pieces overshoot `N^(1/6) log N` to
`N^(1/2) log N`, dispersion wrong residue/weights, spectral
factor 14.04 short (`mobius-bilinear.md` §§4–6). The gcd
partition (§1) does not help or hurt: diagonal `O(omega(N))`
is inside main/tail as grouped, negligible either way.

### BIL-TAIL: `|S(B)| <= delta * W(N)/log N`, dyadic `sqrt N < B <= N` [OPEN, joint cancellation]

Heuristic density vanishes for `alpha > 1/2`, so `delta`
arbitrarily small is consistent with nature [HEURISTIC];
unsigned tail mass is `~20W` total, `~0.9W` per dyadic block at
`alpha ~ 0.6`, so the bound demands cancellation factor
`~log^2 N` jointly in `(b', d1)` — bounding either inner sum
absolutely is fatal [PROVED identification]. Alone it does not
imply MIN and does not break the parity twist (tail density
`~0` in both models) [HEURISTIC]; it is a genuine Type-II
estimate, non-circular, insufficient alone. Known technology:
large sieve squares `mu` signs, dispersion sign loss at Cauchy
plus growing residue, Kuznetsov truncated-`mu` not Hecke,
Kloosterman saving `1/20` proved / `1/12` reported vs `1/6`
needed. Friedlander–Iwaniec axiom (B) for this sequence is the
literature form of the needed input and is OPEN here; assuming
it unlabelled would be CIRCULAR.

## 6. Final conditional theorem [PROVED implication]

`eta > delta/(2 ln 2)` (sufficient rational form
`eta > (50/69) delta`), BIL-MAIN, BIL-TAIL with tail aggregation
§3, and square error §4 imply, for large even `N`,
`script-L(N) <= -c W(N)` with
`c = eta - delta/(2 ln 2) - o(1) > 0`, hence
`G(N) >= -script-L(N) >= c W(N) > 0` (quantitative Goldbach).
Kernel-checked: `min_of_bil_closure`,
`quantitative_of_bil_closure` (constants packaged as
`tau + eps < eta`, `tau` the aggregated tail constant).
Example constants `eta = 0.10`, `delta = 0.05` give
`c ~ 0.064` eventually [arithmetic]. Every analytical estimate
in the chain remains explicitly OPEN: BIL-MAIN, BIL-TAIL;
analytic inputs `hdual`, block count, `sqrt N = o(W)` labelled
as hypotheses in Lean.

## 7. Lean deliverables, dependency graph, axiom audit

New module `research/lean/DyasResearch/BilinearClosure.lean`
(485 lines, 22 theorems, core Lean 4.36, no Mathlib), imported by
the library root; `INDEX.md` updated. Full library rebuild clean,
no `sorry`/`admit`/`native_decide`.

Dependency graph (this module):
`sumIco` lemmas (split/congr/extend-zero/partition)
→ `dyadic_partition` → `a1Sum_eq_main_add_tail`
→ `scriptL_decomposition` (with `hdual` hypothesis);
`sumIco_natAbs_le` → `eSquare_natAbs_le`;
`gcd_claim_false`, `gcd_diagonal`,
`common_prime_eq_complement`, `a1Sum_gcd_partition`;
`tail_aggregation` + `ln2_rat_bounds`;
`BilMain`/`BilTail` (OPEN hypotheses)
→ `min_of_bil_closure` → `quantitative_of_bil_closure`
(via `Statements.min_implies_quantitative`).
Imports: `MobiusBilinear` (alphaCoeff, exact interface),
`ParityDuality` (mu, isPrimeB, roughB, scriptL), `Statements`
(MinStatement, QuantitativeGoldbach, Identities, absRat).

Axiom audit (`#print axioms`, this module): every headline
theorem depends only on `[propext, Classical.choice, Quot.sound]`
or subsets (`gcd_claim_false`: `[propext]`;
`eSquare_natAbs_le`, `common_prime_eq_complement`:
`[propext, Quot.sound]`). Zero `sorryAx` in the library.

Counterexample tests: `gcd_claim_false` (N=10 diagonal,
kernel `decide`), `gcd_diagonal` (general `N = 2p`), numeric
suite `bilinear_closure_check.py` (999 even `N`, decomposition,
gcd classification, diagonal bound, tail count, all asserted).

## 8. Status summary

| Item | Status |
|---|---|
| `gcd(d1*b',N)=1` claim | FALSE, corrected; diagonal `O(omega(N))` grouped [PROVED + VERIFIED-TO-BOUND] |
| Block decomposition dual sum | PROVED in Lean |
| `scriptL = S_main + S_tail + E_square` | PROVED in Lean given `hdual` (text-proved identity) |
| Tail aggregation | PROVED (finite triangle + explicit count) |
| `|E_square| = O(sqrt N)`, `= o(W)` | PROVED bound in Lean; `o(W)` analytic |
| BIL-MAIN | OPEN, parity-sensitive, EQUIVALENT-TO-MIN modulo tail |
| BIL-TAIL | OPEN, joint Mobius cancellation, insufficient alone |
| Conditional chain to MIN / quantitative Goldbach | PROVED implication in Lean |
| MIN / separation / Goldbach | NOT proved |
