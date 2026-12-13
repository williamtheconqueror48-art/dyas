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
