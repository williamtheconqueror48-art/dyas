# DYAS Directive 06 — Principal-term theorem and cancellation of POS masses

Date: 13 December 2026. Sources: directive05-pos.md, bilinear-main-structure.md,
liouville-limit-heuristic-averaged.md, fourth-moment.md.
Detail: directive06-missionA.md, directive06-missionB.md, directive06-missionC.md.

## Verdict

**No new theorem; precise obstruction identified.**

AVG-MAIN is not proved. No weaker averaged theorem is proved
unconditionally in this phase (density consequences are conditional
on AVG execution). No new fixed-N theorem is proved. MIN, BIL-MAIN,
BIL-TAIL, separation and Goldbach remain unproved. Heuristic
coefficients 0.4407 and 0.2025725 are not claimed as proved.

## Mission A — AVG-MAIN principal lemma

Definitions audit [PROVED]: directive05-pos.md §6 states
$C_d(\Phi)=-(1-\ln2)(Y/\log Y)\int\Phi+O(Y\log\log Y/\log^2Y)$,
uniform odd $d\le(\log Y)^B$, without defining $C_d,\Phi,Y,B$,
regularity/support, or coprimality. Reconstruction (labelled):
$Y$ block scale, $z=Y^{1/3}$, $B_0=c_B\sqrt Y$, $\Phi$ smooth on
$[1/2,1]$, $C_d(\Phi)=\sum_{b'\le B_0}\mu(b')\sum_{d_1}
\Phi(b'd_1/Y)$, $(b'd_1,2d)=1$ forced by factor check.

Established: $\rho'(3)=-(1-\ln2)/3$ [PROVED, Dickman delay
equation, $\rho(2)=1-\ln2$]; coprimality factors cancel exactly
$c_EA_1=1$ [PROVED arithmetic]; $\mu$-mean pole cancellation
$A(w)=\zeta(w)^{-1}H_z(w)$, $H_z,H_z'=O(\log\log\log Y)$ uniform
odd $d\le(\log Y)^B$, Perron/zero-free error
$(\log\log\log Y)e^{-c\sqrt{\log x}}$ [PROVED sketch];
sharp-cutoff coefficient $-f'(0)/\log Y$, not
$-(\log X)^{-1}\int f'$ [PROVED correction]; principal singular
sum $\sum\mu(d)/\phi(d)^2=C_2$, Siegel-Walfisz prime density
(ineffective), nonprincipal negligible, large modulus
$d>(\log Y)^B$ by divisor/Cauchy, $B\ge14$ gives $O((\log Y)^{-9})$
[DERIVABLE].

Precise obstruction US2 [OPEN as literature]: uniform saddle
expansion of inner smooth-squarefree count $I(b')$ to
$D_0+D_1/L+D_2/L^2$, remainder $O(\log\log Y/L^3)$,
$L=\log Y$, uniformly in exclusion set $Q(b',d)$, $u\in[3/2,3]$.
Standard Dickman/Hildebrand-Tenenbaum relative error $O(1/L)$,
without squarefree/exclusion/$\Phi$/second-order uniformity, is
short by $\asymp L^2/\log\log Y$ after absolute summation over
$b'$. Given US2, principal lemma and AVG-MAIN follow, error
$O(\log\log X/\log X)$, ineffective threshold. Sharp
$\Phi=\mathbf1_{[1/2,1]}$ not covered. AVG-MAIN: DERIVABLE
modulo US2 + standard theorems, not proved. No Lean formalisation
of unproved analytic lemma; inputs would remain explicit.

## Mission B — P-E directly

Cancellation-preserving object [PROVED]:
$D:=P-E=-S_{\rm main}=R-T_1=\sum_{q\ {\rm prime}}d(N-q)$,
$R$ full $t=r$ part retaining $M_s(B_0/r)$, $T_1$ full $t=1$
part retaining $M_m(B_0)$. $P/E$ transfer $E_r=P-R$ manufactures
separately growing masses. No termwise $t=1/t=r$ pairing
preserving $m$ (disjoint supports); pairing scale-wise in
$\alpha=\log b'/\log N$, cancellation bin-by-bin
$\alpha\in[1/3,1/2]$ [PROVED algebra; numeric bins exact
enumeration $N=10^7$: $D/W=0.2452$, $R/W=0.3413$, $T_1/W=0.0961$].

Generating identity [PROVED]:
$\sum_sM_s(T)s^{-\sigma}=F_T(\sigma)$, $F_\infty\equiv1$;
coefficient Dirichlet series finite polynomial, no literal pole.
$0.2025725=C_2\rho(2)$, $\rho(2)=1-\ln2=-3\rho'(3)$, is
scaling-limit residue [HEURISTIC derivation]; prime condition
contributes full singular series, $D\sim C_2\rho(2)W$
[HEURISTIC]. Per-pair independent prime density false at
$\ell\le z$. Dyadic cutoff $B=\sqrt Ne^{-\tau}$: $D(B)$
heuristically $o(W)$-stable, $P,E,R,T_1$ move $\Theta(W)$;
uniform stability OPEN, BIL-MAIN strength in aggregate.
Uniform $D\ge\eta W$: OPEN, equivalent-to-MIN modulo tail.

## Mission C — Fixed-N barrier

Four levels strictly separated [PROVED implications]:
average (AVG) / positive proportion (PROP) / density-one
(DENS-1) / uniform (UNIF=BIL-MAIN, equivalent-to-MIN modulo
BIL-TAIL, Type-I twist-blocked).

Mean + unsigned bound $|Y_N|=O(\log^2X)$ [DERIVABLE,
Brun-Titchmarsh] gives proportion $S_{\rm main}\le-(c_0/2)W$
of size $\gg(\log X)^{-2}$ conditional on AVG, not fixed
proportion. AVG + $\mathbb EY_N^2=O(1)$ ⇒ PROP;
variance $o(1)$ (VAR-MAIN) ⇒ DENS-1 [PROVED inequalities].
Second moment cannot prove uniform even at heuristic truth;
fourth moment $o(1/X)$ first viable, OPEN (Directive 04/05
exhaustion stands). Centring drift $\Theta(1/\log^2X)$:
refined centre required.

Prime-pair correlation explicit [PROVED identity]:
$\sum_NA_*(N)^2=\sum_hR_2^*(h)C_c^*(h)$ frozen model.
Termwise $R_2(h)$ Hardy-Littlewood OPEN, assuming it CIRCULAR;
averaged form equivalent to VAR-MAIN modulo cross terms.
VAR-MAIN DERIVABLE modulo named major-arc lemma MAJ-C
($c_*$ prime-like in APs polylog modulus, local factor
$\gamma_\ell=-1/(\ell-1)$), execution OPEN, ineffective.
No new HL-strength open problem; MAJ-C is AVG-principal type
strengthened to characters/$\beta$-twist.

Parity twist: AVG/PROP/DENS-1 not twist-blocked as statements
(coherent twist changes major-arc local factors); UNIF
twist-blocked for Type-I inputs. Average never claimed as
uniformity. Exceptional set may contain any specified $N$.

## Remaining conjectural / unexecuted inputs

US2 uniform smooth-squarefree saddle expansion; MAJ-C major-arc
lemma; VAR-MAIN variance; BIL-MAIN/BIL-TAIL; MIN. Siegel-Walfisz
ineffectiveness inherited. No BIL-MAIN/MIN/Goldbach equivalent
assumed.

## Stop point

Strongest quotable: AVG-MAIN derivable modulo US2; conditional
density $\gg(\log X)^{-2}$; $D=R-T_1$ exact cancellation form;
levels separated. Next obstacle: execute US2 (averaged theorem)
or BIL-MAIN fixed-N parity input (uniform theorem). These are
different problems; conflating them would be false progress.
