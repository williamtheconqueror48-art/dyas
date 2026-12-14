# The Negative Logic of a Goldbach Target

Survey paper (LaTeX) consolidating the DYAS strength-separation audit
(Directive 17), the parity-duality audit, and the LP-duality result.

**Status: draft for review. Not submitted anywhere. Goldbach, MIN, QG,
MISS-SPEC, NEG-MOLL\*, μ₄⁺, and H4 are all open; nothing here proves them.**

## Files

- `main.tex` — arXiv-ready source (`amsart`, standard packages only:
  amsmath/amssymb/amsthm/mathtools, booktabs, longtable, array,
  hyperref, microtype). Author is given as "DYAS Project" (placeholder;
  replace before any submission).
- `refs.bib` — bibliography (BibTeX, `plain` style). Name checks:
  Bettin–Chandee (not "Betta–Chandee"); BHKM =
  Blomer–Humphries–Khan–Milinovich (not Bui–Hall–Keating–Milinovich).
  Pintz exceptional-set result cited as arXiv:1804.09084.

## Build

```sh
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```

No LaTeX toolchain was available in the environment where this draft was
written (no pdflatex/xelatex/lualatex/tectonic/bibtex on PATH), so the
source has **not** been compiled. It was checked statically instead:
citation keys match `refs.bib`, `\ref` labels match `\label`s, and
braces/environments balance. Compile and eyeball tables (literature
landscape table, status longtable) before circulation; the literature
table is the most likely overfull-box offender.

## Claim discipline

- Scoped minimality only: "equivalence class of MIN is the minimal
  sufficient class among MIN-implying targets, relative to a fixed
  side-input package." Never "no weaker target exists" unscoped — QG
  (G ≥ cW) is strictly weaker than MIN and sufficient for Goldbach.
- Literal NEG-MOLL is retired (insufficient, incomparable,
  twist-satisfied), not renamed. Repaired NEG-MOLL\* is strictly
  stronger than MIN.
- MISS-SPEC ≡ MIN only modulo side inputs S0 (assembly, main
  identification, unsmoothing); the o-form is strictly stronger.
- μ₄⁺ incomparable with NEG-MOLL\*, both strictly stronger than MIN;
  H4 ⇒ MIN is conditional with the exact price stated.
- AVG-MAIN conditional (US2″ + LAYER), no fixed-N consequence.
- §9 proposals (restricted-N μ₄ programme; sign-definite
  anti-concentration for QG) are proposals with twist tests, no claims.
- Lean artifact: 778 research theorems / 343 definitions / 26 modules
  + 45 formalisation-leg theorems (FrontDoor 45, Directive17 41);
  analytic inputs are hypotheses only.
  Repo: https://github.com/williamtheconqueror48-art/dyas

## Sources inside the repo

- `research/directive17-strength-separation.md` (+ fragments A/B/C)
- `research/parity-duality-audit.md` (twist, reindexing no-go)
- `research/objective-novel.md` §2.3 (LP duality)
- `research/minimum-theorem.md`, `research/directive13-avg-main.md` (AVG)
