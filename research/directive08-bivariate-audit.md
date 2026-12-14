# DYAS — Directive 08: Bivariate Euler Product and Parity-Breaking Audit

Date: 14 December 2026. Detail files: `directive08-bivariate-A.md`,
`directive08-bivariate-B.md`, `directive08-bivariate-C.md`.
Lean: `research/lean/DyasResearch/BivariateAudit.lean`.

No result labelled DERIVABLE is promoted to PROVED. MIN, BIL-MAIN,
BIL-TAIL, separation and Goldbach remain unproved.

## Three verdicts

### 1. Bivariate factorisation: DISPROVED for the literal fixed-N kernel; PROVED for the multiplicative skeleton

No prior bivariate definition exists in the DYAS record [PROVED audit].
The literal coefficient
$\mu(b')\alpha_{1,d_1}^{(b')}\mathbf 1_{\rm prime}(N-d_1b')$
is not multiplicative: at $N=10,z=2$, $c(5,1)=c(7,1)=-1$ but
$c(35,1)=0\ne+1$. Interval truncation and the prime condition each
obstruct an Euler product. With unrestricted $H$ factorisation is
vacuous; with the natural finite-$p\le z$ class it is false for the
literal kernel [PROVED, kernel-checked counterexample].

For the skeleton obtained by deleting prime/interval/$N$/cutoff,
$$F_{z,\chi}(s,w)=\sum_{b'}\sum_{d_1\in\mathcal D_z,(d_1,b')=1}
\mu(b')\chi(d_1b')d_1^{-s}b'^{-(s+w)}
=L(s+w,\chi)^{-1}Z_{z,\chi}(s)H_{z,\chi}(s,w)$$
[PROVED], $Z=\prod_{p\le z}(1+\chi(p)p^{-s})$,
$H=\prod_{p\le z}\bigl(1+\chi(p)^2p^{-(2s+w)}/
((1-\chi(p)p^{-(s+w)})(1+\chi(p)p^{-s}))\bigr)$,
the exact $(d_1,b')=1$ correction. Primes $p\mid q$ are inert under
the imprimitive-$L$ convention, which is load-bearing; primitive
$L(s,\chi^*)$ breaks the finite-$H$ shape. Absolute convergence iff
$\Re(s+w)>1$; $H$ holomorphic for $\Re s>0,\Re(s+w)>0$;
$|H|\le118$ for $\Re s\ge15/16,|w|\le1/16$, uniform in $z,q,\chi$;
$|\partial_wH|\le3776$ on $|w|\le1/32$. At $w=0$,
$F_{z,\chi}(s,0)=\prod_{p>z}(1-\chi(p)p^{-s})$ and
$\operatorname{Res}_{w=0}F=0$: no pole. Reinserting prime condition,
interval or cutoff returns BIL-MAIN/TAIL, US2$'$ saddle, and
$w$-Mellin pole cancellation respectively. No analytic conclusion
follows from the algebra.

Lean: finite local-factor identities and the non-multiplicativity
counterexample kernel-checked; library build clean, no sorry,
standard axioms only.

### 2. Averaged DENS-1 theorem: OPEN (conditional template only)

AVG-MAIN, PROP and DENS-1 are distinct. AVG-MAIN is conditional on
US2$'$ + Siegel–Walfisz (ineffective). AVG plus unsigned bound gives
only proportion $\gg(\log X)^{-2}$, not PROP. PROP is conditional on
MAJ-C* at $O(1)$ relative error + AVG; DENS-1 on VAR-MAIN, i.e.
MAJ-C* at $o(1)$ + block transfer. US2$'$ alone does not imply
DENS-1 (principal character, $\beta=0$ only).

Double Mellin: coefficient needs $(s,w)$ for scale and $b'$-truncation;
prime complement enters diagonally via $-L'/L(s,\chi)$ at the same $s$,
or is a third variable. Euler factors
$\prod_{\ell\le z^*}(1+\chi(\ell)\ell^{-s}-\chi(\ell)\ell^{-s-w})
\prod_{\ell>z^*}(1-\chi(\ell)\ell^{-s-w})
=L(s+w,\chi)^{-1}\times$ finite ratio [exact]. Poles/zeros: prime pole
$s=1$ (principal $\chi$), truncation pole $w=0$, coefficient zero at
$s+w=1$, poles at $s=\rho_\chi$ and $s+w=\rho_\chi$ (zero-free region,
Siegel zero named), apparent poles removable. Main term is a joint
scaling-limit residue at $(1,0)$, not an isolated residue; shifting
$w$ first keeping only the residue is false. Bivariate form relocates
US2$'$, does not circumvent it.

MAJ-C exact local factors and weighted-$L^2$ restatement MAJ-C* are in
detail file B; uniform $S_\chi(\beta)=o(X/\log X)$ suffices via
$\varphi(q)^{-2}$ suppression. Parseval target
$\sum|\mathrm{resid}|^2=o(X^3/\log^4X)$; minor arcs proved from
literature with parameter-loop caveat; major arcs conditional on
MAJ-C*; exceptional set $o(X)$ only after major + minor + transfer,
and may contain any specified $N$.

Exact obstruction: MAJ-C* uniformity in nonprincipal $\chi$ mod
$q\le(\log X)^{B'}$, $\theta=2\pi\beta Y$ to polylog range, plus
non-unit/prime-power classes; equivalently uniform
$\mathcal C_\chi(s,w)$ control near $(1,0)$. Not prime pairs, not parity.

### 3. Fixed-N parity-breaking theorem: OPEN; arbitrary-coefficient form FALSE

Exact statement: $S(B)=\sum_{B<b'\le2B}\mu(b')
\sum_{d_1}\alpha_{1,d_1}^{(b')}\mathbf1_{\rm prime}(N-d_1b')$,
$\alpha$ non-separable ($d_1$ $z$-smooth squarefree unsigned,
$(d_1,b')=1$, $d_1b'\in[N/2,N-2]$, sign $\mu(b')$ only);
BIL-MAIN $S_{\le\sqrt N}\le-\eta W$ and BIL-TAIL
$|S(B)|\le\delta W/\log N$ ($\sqrt N<B\le N$), every large even $N$,
$\eta>\delta/(2\ln2)$ [OPEN]. Implication to MIN/quantitative
Goldbach with $c=\eta-\delta/(2\ln2)-o(1)$ is PROVED conditional.

Arbitrary divisor-bounded weights: FALSE as stated, proved
counterexamples (no-main-term form via Bombieri–Vinogradov;
endpoint/$N$-encoding coefficients; mean-only form false in parity
countermodel, heuristically false literally). Balanced form with full
local-factor main term OPEN, stronger than needed, no closed
product-of-means main term.

Parity twist: BIL-MAIN false in countermodel
($\mathscr L'/W=+0.9152$); BIL-TAIL twist-compatible, insufficient;
BV/dispersion/EH twist-blind. BV Type-I main term
$N/(2\varphi(d)\log N)$ iff $(d,N)=1$, else $O(\omega(N))$ diagonal;
coprime main term on $(d,N)>1$ overcounts $\Theta(N/\log N)$.
Harman/Buchstab: band $(1/4,1/3]$ mass $-0.17048W$, discarding
net-negative, Vaughan/HB overshoot $N^{1/6}$–$N^{1/2}$, FI axiom (B)
correct shape, OPEN, circular if assumed.

## Final statement

Factorisation: literal DISPROVED, skeleton PROVED. Averaged DENS-1:
OPEN. Fixed-N parity-breaking: OPEN, arbitrary-coefficient form FALSE.
No DERIVABLE result promoted. The bivariate algebra is exact where it
applies and proves nothing analytic by itself; the averaged theorem
waits on MAJ-C*/US2$'$ uniformity; the fixed-$N$ theorem waits on a
parity-sensitive input false in the twist. Different obstructions,
not conflated.
