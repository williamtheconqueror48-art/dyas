# DYAS Directive 12 — Geometry scouting

**Question.** Does extra geometry distinguish the true prime joint object from its parity twist beyond local densities?
**Verdict: No transferable mechanism found. Two geometries killed, one laboratory confirms what sufficient input looks like without supplying an integer analogue. MIN, BIL-MAIN, separation, Goldbach unproved. No Goldbach claim.**

Fragments: [A Gaussian/Eisenstein](directive12-A-gaussian.md), [B function field](directive12-B-functionfield.md), [C spectral graph](directive12-C-spectral.md). Scripts/data prefixed directive12_gaussian, directive12_ff, directive12_spectral in this directory.

## Falsification criteria (stated before computation)
A geometry survives only if (i) it separates prime from semiprime/twist by a main-term-sized quantity not matched by local densities, (ii) at fixed-target quantifier or with a credible route to it, (iii) with transfer to rational primes not assuming BIL-MAIN/MIN. Averaged-only, coefficient-change-only, or twist-matched effects kill it as a MIN mechanism.

## A. Gaussian/Eisenstein norm geometry — KILL
Exact Gaussian DYAS analogue defined; identity L_i=S_i−G_i proved. Structural point proved: Omega_i, lambda_i, roughness depend only on norm; angle is independent coordinate. Dirichlet series sum lambda_i Xi_k N^-s = L(2s,Xi_k^2)/L(s,Xi_k): angular cancellation is Hecke-PNT strength, no signed main term.
Computed exact: annuli to 1e6 prime |mean Xi_1|=0.00028 (n=147,640), semiprime 0.00034 (n=378,404), both equidistribute. Joint FFT to 1.6e5, 31,360 targets: L_i/R_i=-0.397, L_i<0 on 100%, twist +0.603 R_i; angular joint same order true vs twist, shared coherence. Sector coherence main-term sized but twist-matched opposite sign: coefficient change = smooth archimedean weighting. Local/Hecke densities twist-matched, deviation shrinking 0.050→0.028. Eisenstein same verdict.
Literature: Gaussian Goldbach binary open, Chen in Z[i] stops at P2, sector results averaged only. Friedlander–Iwaniec is the only genuine parity break nearby, because tested values factor in Z[i] giving bilinear structure averaged over thin sequence; fixed complement nu−pi has no such parametrisation. Missing information remains fixed-target joint cancellation: BIL-MAIN in Gaussian dress.

## B. Function-field laboratory — GEOMETRY WORKS THERE, NO TRANSFER
Adjacent-degree normalisation: R_q=G_q+S_q exact, L_q=S_q−G_q, centres G/W→1, S/W→ln2, L/W→ln2−1. Exact enumeration q=2 n≤18, q=3 n≤11, q=4 n≤9, q=5 n≤8: L_q<0 every target at largest sizes; residuals Poisson/square-root scale, RMS×sqrt(mean W) in [0.50,1.21]; twist separated from local-density predictor by ~18% while true split matches to square-root residuals. Finite-n trap: semiprime centre oscillates O(1/n); centring at ln2 manufactures fake bias.
Literature: ternary all q (Effinger–Hayes, Weil+circle), binary large q (Bender–Pollack, Bary-Soroker, relative O_n(q^-1/2)), average/exceptional (Pollack), fixed large odd q level>1/2 (Sawin–Shusterman). Binary fixed small q pointwise still open. Sufficient input identified: uniform G,S asymptotics rel. error <0.153, or level>1/2+switching, or non-circular Chowla cancellation. Transfer blocked: no Frobenius on Spec Z, no second parameter q, archimedean place. Laboratory calibrates sufficient-input strength; no new integer lever.

## C. Spectral graph — KILL, bottom rank
Proved: reflection correlation depends only on mod-M residue distributions; matched-density twist identical all t. Mixing contracts signal: |D_t|≤||p|| rho^t ||p−s||; better gap erases prime–semiprime difference faster. No uniform gap fixed generator size: abelian spectrum = character averages; infinitely many prime moduli q≡1 mod 8 prod p≤y disconnected, gap 0 (y=13 q=1559). Reflection leaves unit set 50–62.5% computed; inter-stratum mass is singular series Type-I.
Computed X=1e6 composite moduli: primorial disconnected, D_t persists/sign-flips; connected y=43 D_t decays to 1e-7–1e-10 relative. Affine-sieve expansion buys level of distribution/almost-primes; Bourgain–Kontorovich needed bilinear forms to cross parity. Every scale regime blind, erasive, circular, or tautological.

## Ranking and obstruction
1. Function-field Frobenius/Weil: genuine distinguishing geometry, sufficient input known, structurally non-transferable.
2. Friedlander–Iwaniec algebraic factorisation: genuine parity break, averaged thin sequence, no fixed-complement parametrisation.
3. Gaussian/Eisenstein angular/sector: twist-matched coefficient change. Kill.
4. Spectral graph: blind/erasive. Kill.
Exact obstruction unchanged: fixed-N joint prime-complement cancellation false in twist (BIL-MAIN/FI(B)/restricted Type-II), OPEN. Geometry tested either does not see parity, sees it only averaged, or sees it via Frobenius with no integer analogue.

## Next experiment or kill
Kill angular, sector, Eisenstein, spectral-graph tuning. Only continuations: (a) positive-control norm-form complement quantifying FI averaged quantifier, not a MIN attack; (b) execute US2-double-prime to bank AVG-MAIN; (c) Heath–Brown/spectral on semiprime side. No Lean: no exact finite identity needed beyond fragments; no axioms introduced.
