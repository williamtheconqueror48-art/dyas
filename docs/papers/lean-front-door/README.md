# DYAS Lean front-door paper

LaTeX source for *A Hypothesis Interface for an Open Problem: The DYAS
Lean Front Door from a Single Estimate to Eventual Goldbach, with a
Strength Lattice for the Missing Estimate* (ITP/CPP/JFR style,
arXiv-ready in form; **no submission has been made**).

**Goldbach, MIN and separation are NOT proved** — in the paper, in the
Lean library, or anywhere in DYAS. The paper formalises what would
follow from a single `Estimate : Prop` hypothesis
(`Estimate → MIN → QG → GoldbachEventual`, eventual only), the five
candidate forms of the missing estimate (equivalence only where true,
side inputs explicit), twist/LP no-go finite shadows, and the
Directive-17 strength lattice (MISS-SPEC ⟺ MIN modulo main term;
NEG-MOLL conjunction strictly stronger, clauses incomparable;
prescribed-window μ₄⁺ strictly stronger than MIN) with abstract
countermodels. Hypotheses are explicit `Prop` arguments, never axioms;
axiom audit is standard axioms only (`propext`, `Classical.choice`,
`Quot.sound`, or subsets).

## Files

- `main.tex` — paper source (article class, pdflatex).
- `refs.bib` — bibliography (Lean 4, Mathlib, Goldbach literature,
  sieve/parity references, DYAS repo).

## Build the paper

```sh
pdflatex main && bibtex main && pdflatex main && pdflatex main
# or: latexmk -pdf main
```

## Verify the artifact the paper describes

```sh
cd ../../../research/lean && lake build   # DyasResearch (Lean 4.36.0, core only, no Mathlib)
cd ../../../formalisation && lake build   # Dyas, 45 theorems, Goldbach kernel-verified to 10000
```

Counts in the paper (grep `^theorem` / `^def` over
`research/lean/DyasResearch/*.lean`): research library 778 theorems,
343 definitions, 26 content modules (+ `Index`/`Audit`);
`FrontDoor.lean` 45 theorems, `Directive17.lean` 41 theorems;
formalisation leg 45 theorems. Claim index:
`research/lean/INDEX.md` (its headline count predates Directive17;
the paper's figures are the current grep counts).

Repo: https://github.com/williamtheconqueror48-art/dyas ·
Site: https://dyas-one.vercel.app
