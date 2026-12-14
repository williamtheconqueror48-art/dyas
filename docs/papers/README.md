# DYAS publication drafts

ArXiv-ready drafts, **not submitted**. Goldbach, MIN, QG and
unconditional AVG-MAIN are NOT proved in either paper or anywhere in
this repository. Lean artifact:
https://github.com/williamtheconqueror48-art/dyas
(research library 778 theorems / 343 definitions / 26 content modules;
formalisation leg 45 theorems; Directive17 41 theorems, FrontDoor 45).

1. `negative-logic/` — survey/research-exposition draft: the
   equivalence class of the minimal sufficient target, scoped
   precisely as **MIN-implying, fixed side-input package** (not
   "no weaker target": QG is logically weaker and open), no-go /
   reindexing theorems, parity-twist countermodel, LP duality,
   literal NEG-MOLL retired, NEG-MOLL* strictly stronger than MIN,
   μ₄⁺ conditional theorem as strongest formal asset, plus scoped
   future proposals (positive-density / restricted-N μ₄⁺ programme;
   direct-QG sign-definite anti-concentration attack with twist test).
   Intended venue class: Bulletin / Notices / EMS Surveys /
   Experimental Mathematics.
2. `lean-front-door/` — formalization draft (ITP / CPP / Journal of
   Formalized Reasoning class): the 41-theorem Directive17
   strength lattice and 45-theorem FrontDoor
   Estimate → MIN → QG → GoldbachEventual chain, hypotheses never
   axioms, core Lean 4.36, no Mathlib.

Build each with `pdflatex main && bibtex main && pdflatex main &&
pdflatex main` where a LaTeX toolchain is available.
