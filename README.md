# DYAS — δυάς

**Goldbach, made checkable.** Every even number, a pair of primes — the frontier, measured.

DYAS computes the Goldbach comet r(n) (unordered prime pairs p ≤ q, p + q = n),
makes partitions searchable, and formalises the statements in Lean 4 — with
absolute labelling discipline:

- **PROVED** — cited literature theorem or kernel-checked Lean statement.
- **VERIFIED-TO-BOUND** — computed over a stated finite range. Never a proof.
- **CONJECTURED** — binary Goldbach itself. Open since 1742; DYAS does not prove it.
- **PREDICTED** — Hardy–Littlewood singular-series heuristic output.

The published verification frontier is 4×10¹⁸ (Oliveira e Silva, Herzog &
Pardi, *Mathematics of Computation* 83, 2014). Ternary Goldbach is PROVED
(Helfgott, 2013); Chen's "1 + 2" theorem (1973) is the closest sieve result.
No novelty is claimed for any known result; sources are cited on the site.

## Objective — the minimum theorem (OPEN)

The site's headline objective: ∃ c > 0, ∃ N₀ such that for all even N ≥ N₀,
ℒ(N) ≤ −c·W(N), where z = ⌊N^{1/3}⌋, ρ_N is the z-rough indicator,
λ is the Liouville function, ℒ(N) = Σ_{p ≤ N/2 prime} ρ_N(N−p)·λ(N−p),
R(N) is the rough count, G(N) the unordered Goldbach count, and
W(N) = (N/log²N)·∏_{odd ℓ|N} (ℓ−1)/(ℓ−2). Since R = G + S and ℒ = S − G
(S = semiprime complements), 2G = R − ℒ and G ≥ −ℒ ≥ c·W > 0 would follow —
quantitative Goldbach. Status, labelled exactly: OPEN pointwise; heuristic
limit ℒ/W → C₂(ln 2 − 1) = −0.20257; AVG-MAIN (averaged S_main/W) CONDITIONAL
on US2″ + LAYER, not proved unconditionally; provable pointwise
|ℒ| ≤ 2.6406·W, sign unknown; compute ℒ/W = −0.24546 sampled at 10⁹.
Goldbach, MIN, QG and unconditional AVG-MAIN are NOT proved.

Directive 17 (strength separation) retired literal NEG-MOLL: as stated it
is insufficient and logically incomparable with MIN — a twist
decomposition satisfies it while MIN fails. The repaired NEG-MOLL*
(joint short-mollifier margin + one-sided tail) is strictly stronger
than MIN, not weaker. MISS-SPEC ⇔ MIN modulo a fixed side-input
package (exact assembly, main identification, unsmoothing); the
meta-result is scoped exactly that way — "MIN-implying, fixed
side-input package" — and is NOT "no weaker target", because
quantitative Goldbach QG (G(N) ≥ c·W(N)) is logically weaker than MIN
and remains OPEN, as do Goldbach, MIN and unconditional AVG-MAIN.
The strongest formal asset is the μ₄⁺ conditional theorem:
μ₄⁺(f₀) = o(1/M) ⇒ MIN for every c < C₂(1−ln 2) [implication proved;
statement OPEN], and signed four-point HL–Chowla with relative errors
plus the mean ⇒ MIN [conditional, stronger than Chowla+HL at standard
strength]. Friedlander–Iwaniec axiom (B) is calibration only; U³ is
parity-blind and closed. Publication drafts (survey negative-logic
paper + Lean front-door formalization paper, arXiv-ready, not
submitted) are in `docs/papers/`. Lean front door
(`research/lean/DyasResearch/FrontDoor.lean`): a single `Estimate : Prop`
with kernel-checked Estimate → MIN → QG → GoldbachEventual; Estimate is an
explicit open hypothesis, never an axiom. Research Lean: 778 theorems,
343 definitions, 26 content modules (grep '^theorem' / '^def' per module,
Index/Audit excluded), plus 45 theorems in the formalisation leg. See the
blackboard and ledger on the site.

## Calculator

Type any even integer (up to 5,000 digits) and DYAS finds its minimal prime
pair in the browser. The prime search has no ceiling: candidates are
generated indefinitely (segmented sieve, chunked async with progress and
cancel) until a pair is found. BigInt Miller–Rabin, deterministic and exact below
3.317×10²⁴ (first 13 prime bases), Baillie–PSW plus recorded random-base
rounds beyond it, labelled probable prime with the error bound stated.
Each result carries a Lean 4 certificate snippet — an exact kernel-checked
proof term (`decide +kernel`) for N ≤ 10¹⁰, statement + pair + Miller–Rabin
data above that, with no theorem claimed. Checking an instance is not
proving the conjecture. Tests: `node scripts/test_calculator.mjs`.

## Build

```sh
npm install
npm run ingest   # reads data/*.json + formalisation/status.json if present;
                 # otherwise generates labelled fallback sieve data to 100,000
npm run build    # static export to out/
npm run og       # regenerate public/og.png (1200×630)
```

## Data contract (compute leg → app)

- `data/summary.json` — `{ bound, runtimeSeconds|runtime, method, failures?, source? }`
- `data/comet.json` — `{ n: [...], r: [...] }` (or `{points: [[n,r],...]}`)
- `data/records.json` — `{ maxR: {n,r}, maxMinimalPrime: {n,p}, recordR: [...], recordMinimalPrime: [...] }`
- `data/analysis.json` — `{ findings: [{title, label, body}] }`
- `formalisation/status.json` — `{ theorems: [{name, statement, status}] }` (Lean leg; read-only for the app)

Ingestion normalises these into `data/generated.json`, the only file the app
imports. Re-run `npm run ingest && npm run build` after compute/Lean data lands.

MIT-licensed.
