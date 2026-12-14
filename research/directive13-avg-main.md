# DYAS Directive 13 — Execute US2″ → AVG-MAIN

Date: 14 December 2026. Sole target: averaged theorem. No fixed-N, MIN,
BIL-MAIN, PROP, DENS-1, separation, or Goldbach claim.

Fragments: `directive13-A-lambdaq.md` (Λ_Q execution),
`directive13-B-assembly.md` (accumulation/assembly),
`directive13-C-literature-lean.md` (literature/Lean audit).

## Verdict: AVG-MAIN CONDITIONAL

AVG-MAIN is **not proved unconditionally**. The conditional implication is
complete: if US2″ + LAYER (below) hold, AVG-MAIN follows with no further
analytic input beyond named standard theorems (Siegel–Walfisz, ineffective).
Both hypotheses remain DERIVABLE/unexecuted. No derivable template is
promoted.

**Exact statement [CONDITIONAL on US2″ + LAYER]:**

$$\frac2X\sum_{\substack{X\le N\le2X\\N\ \mathrm{even}}}
\frac{S_{\mathrm{main}}(N)}{W(N)}
=-C_2(1-\ln2)+O\!\left(\frac{\log\log X}{\log X}\right),$$

$C_2=\prod_{\ell>2}(1-(\ell-1)^{-2})\approx0.660162$, limit
$\approx-0.2025725$. Implied constant and threshold ineffective, solely via
Siegel–Walfisz (nonprincipal $\chi$, $d\le L^B$). Rate set by prime density
$H/\log q=H/L(1+O(\log\log Y/L))$, not by the principal lemma.
Exceptional set may contain any specified $N$; no fixed-N consequence.

**Principal lemma [CONDITIONAL, effective]**, uniform odd $d\le L^B$,
$m_0=\int\Phi=1/2$:

$$C_d(\Phi)=-(1-\ln2)m_0\frac YL
+O_{\Phi,B}\!\left(\frac{Y(\log\log\log Y)^3}{L^2}\right),$$

stronger than Directive 05's $O(Y\log\log Y/L^2)$ target.

## 1. What was executed: convolution reduction [PROVED algebra]

Exact definitions frozen: $I(b';d)$ smooth-squarefree weighted,
$x=Y/b'$, $z=Y^{1/3}$, $\ell=\log z=L/3$, $u=\log x/\ell\in[3/2,3]$,
$Q=\{p\mid2db'\}$, log-budget $\sum_{p\in Q}\log p\le L/2+B\log L$.
Arbitrary $Q\subseteq\{p\le z\}$ uniformity is FALSE
($Q=\{p\le z\}$ gives $I=0$ vs $xG_Q(1)\rho(u)\asymp x/\ell$); the budget
is essential.

Key step: $G_Q(s)=\prod_{p\in Q,p\le z}(1-p^{-s})
\prod_{p\le z,p\notin Q}(1-p^{-2s})$ has explicit coefficients
$h_Q(da^2)=\mu(d)\mu(a)$, $d\mid P_{Q,z}$, $a$ squarefree $z$-smooth
coprime to $Q$, else $0$ [PROVED]. Hence exact convolution
$I(b';d)=\sum_n h_Q(n)I_{\rm pl}(x/n)$ [PROVED], and

$$I=xG_Q(1)\Bigl[m_0\rho(u)
+\frac{(m_1+m_0(\gamma+g_1))\rho'(u)}{\ell}
+\frac{\mathcal B_2^{\rm conv}(u,\ell;\Phi,Q)}{\ell^2}\Bigr]+E_{\rm conv},$$

$g_1=c_{\rm sq}+S_1$, $E_{\rm conv}\ll xG_Q(1)(1+S_1)^3/\ell^3$ with
superpolynomial margin CONDITIONAL on quoted Saias $\Psi-\Lambda$ theorem
(exact range in fragment A; $\Psi=\Lambda$ exact for $X\le z$).
$\mathcal B_2^{\rm conv}=G_Q(1)^{-1}\sum_{n\le x}h_Q(n)
H_{u,\ell}(\log n)/n$ is an explicit signed sum, not error absorption.
This bypasses de la Bretèche–Tenenbaum class-membership for $f_Q$;
price is signed cancellation in $h_Q(n)/n$.

Coefficients re-derived via signed moments [PROVED algebra]:
$D_0=G_Q(1)\rho(u)$, $D_1=3\kappa_1/m_0$,
$D_2=9G_Q(1)\rho''(u)c_2/m_0$ ($u\ne2$),
$c_2=\frac{m_2}2+m_1(\gamma+g_1)+m_0(-\gamma_1+\gamma g_1+g_2)$,
$g_2=\frac12[g_1^2+c_{\rm sq}'-S_2]$.

Uniformity: primorial $b'$ extremal/sharp (absolute
$O(x\log\log Y/L^3)$ false); highly composite tame; single prime
$p\approx z$ pins layer $\theta=-\log(p/z)$; $p>z$ exactly irrelevant;
endpoints $u=3/2,3$ identified; sharp $\Phi$ same coefficients.

## 2. Named gaps — the obstruction

- **G1 [OPEN]:** plain layer $\mathcal B_2^{\rm pl}(v,\ell;\Phi)=O_\Phi(1)$
  uniform $v\in[1/2,3]$ + identification $c_2^{\rm pl}\rho''(v)+o(1)$ for
  $|v-2|\ge(\log\ell)^4/\ell$. This is the unverified BT24 jump term $U_2$
  for $f\equiv1$ plus $\Phi$-transfer. Layer depends on
  $\theta=\ell(u-2)$ and whole $\Phi$, not $\Phi$-average of $\rho''$
  (Directive 07 kernel unjustified).
- **G2 [DERIVABLE, not executed]:** extremal moments
  $R_Q=A_Q/G_Q(1)\ll(1+S_1)^2$,
  $M_k^{\rm abs}\ll_k G_Q(1)(1+S_1)^{k+2}$. Sharp primorial:
  $S_1\sim\log\log Y$, $G_Q(1)\sim e^{-\gamma}/S_1$, $R_Q\asymp S_1^2$.
- **G3 / LAYER [OPEN]:** signed bound
  $\mathcal B_2^{\rm conv}=O((1+S_1)^2)$ in layer, or localisation
  $|\mathcal B_2-c_2\rho''|\ll(1+S_1)^2(1+\ell|u-2|)^{-A}$, $A>1$, or
  $\tau$-integral coefficient structure. Absolute estimation gives only
  $O((1+S_1)^4)$ conditional G1+G2 — loss exactly $R_Q\asymp S_1^2$
  primorial. US2″ alone permits $\Theta(Y/L)$ layer error in $C_d$.
  Outside layer $\mathcal B_2^{\rm conv}=c_2\rho''(u)+o((1+S_1)^2)$
  conditional G1+G2.
- **G3′ [DERIVABLE]:** alternative accumulation via local $f$-moment
  window $|\log b'-L/3|\le(\log\ell)^4$; global moment too weak by $\asymp L$.
- **G5:** citation check of Saias uniformity in $X\in[z,Y]$ at quoted
  error shape.

US2″ = expansion above with relative remainder
$O(xG_Q(1)(1+S_1)^3/\ell^3)$, sharp + smooth $\Phi$. Status: DERIVABLE,
not proved. LAYER is the exact missing uniformity.

## 3. Accumulation and assembly [conditional implication complete]

$D_0$ main via Möbius pole gain ($c_EA_1=1$,
$F'(0)=1-\ln2=-3\rho'(3)$; $\rho(3)$ cancels, $\rho'(3)$ is the main
term). Structured $D_1/D_2$ cost $O(Y\log\log\log Y/L^2)$ /
$O(Y(\log\log\log Y)^2/L^3)$ via widened marking coefficient-class lemma
[PROVED sketch]. Remainder via elementary $f$-moment
$\sum f(b')(1+S_1)^3\ll L$ (tuple expansion, uniform in $d$) giving
$O(Y(\log\log\log Y)^3/L^2)$. Layer via restricted $f$-moment $O(1)$ on
log-width intervals, sharpening Directive 10.

Assembly: singular series $\sum_{d\ \mathrm{odd}}\mu(d)/\phi(d)^2=C_2$
[PROVED], $1/W$ expansion exact; nonprincipal negligible
$L^{K+3}(\log\log Y)e^{-c\sqrt L}$ via Siegel–Walfisz (sole ineffectivity);
large modulus elementary $L^{2-B}(\log\log Y)^2$, $B\ge6$ suffices;
diagonal/$q=2$/small-$q$ strip negligible; transfer $O(L^{2-K})$
(freezing $z,B_0$, endpoints, $1/W$) [sketch formalisation].
Normalisation correction: block factor $2/X$, not $2/Y$ (latter sums to
spurious $\ln2$). Multiplicative $D_0/F'(0)/m_0$ errors scale the limit
and do not cancel ($\mathfrak S$ density false by $\pi^2/4$, $\ell$ vs
$L$ factors $3,9$, odd restriction omission doubles, $m_0=1/2$ exact).

## 4. Literature audit

No located theorem proves US2″. Closest, de la Bretèche–Tenenbaum 2024
Thm 1.2 (arXiv:2305.06486, primary text checked): right shape
($\vartheta=1,J=2$, error $O(x/\ell^3)$, jump term $xU_2$ covering
$u=2,3$ layers, range $\mathcal G_\beta$ ✓, $\Phi$-transfer derivable),
but uniformity is over fixed-parameter class
$\mathcal H(\vartheta,\kappa;\beta,\mathfrak C,\delta)$ and $f_Q$ leaves
every such class on primorial $Q$ [PROVED sketch, two routes:
$a_2(f_Q)\asymp\log\log Y$ vs Cauchy bound;
$\mathcal B_Q(s)\ge\exp(c_rw^r/\log w)$ at $s=1-r+i\pi/\log w$ violating
$\mathcal B(s)\ll(1+|\tau|)^{1-\delta}$]. BT proves fixed-$Q$ only.
Hildebrand–Tenenbaum saddle: plain $\Psi$, $O(1)$ at bounded $u$.
Hildebrand/de Bruijn: relative $O(1/\ell)$ swamps $\kappa_1$.
De Bruijn–Saias $\Lambda$: arbitrary order, $f\equiv1$, method template.
Tenenbaum $\Psi_q$ 1993: wrong local factor, primorial relative error
$\asymp\log\log Y/\ell$. Soundararajan/Harper: first order, wrong range.
Classical Selberg–Delange: $a_j(f_Q)$ only, $\mathcal B_Q$ growth breaks
uniform hypotheses. Condition C6 (primorial uniformity) is where every
candidate fails.

## 5. Lean status

`lake build` clean, 44 jobs, Lean 4.36.0 core-only, standard axioms only,
no sorry/admit/native_decide/axiom. Hazard flagged:
`Us2Interface.lean` encodes old FALSE US2 absolute remainder;
`principalLemma_of_us2` is a true implication from a hypothesis no
concrete $I$ satisfies. Formalisable now (algebra only, ~400–600 lines,
not executed this directive): US2″ hypothesis definition, four-term
decomposition, remainder accumulation via $f$-moment hypothesis,
coefficient identities, $\mathcal B_2$ hypotheses + error budget ⇒
conditional principal lemma, primorial falsification arithmetic.
Not formalisable in core Lean: $\rho$/jumps, log, $\Phi$/Mellin, $\zeta$,
Mertens/PNT, Siegel–Walfisz, BT membership failure — explicit hypotheses
only. No analytic input axiomatised.

## 6. Ledger

| claim | label |
|---|---|
| Convolution reduction, $h_Q$ coefficients, $D_0,D_1,D_2$ algebra | PROVED |
| $E_{\rm conv}$ relative remainder | CONDITIONAL on Saias citation G5 |
| G1 plain layer / BT24 jump $U_2$ + $\Phi$-transfer | OPEN |
| G2 extremal moments | DERIVABLE, not executed |
| G3/LAYER signed $\mathcal B_2^{\rm conv}$ bound | OPEN |
| US2″ uniform expansion | DERIVABLE, not proved |
| Principal lemma | CONDITIONAL on US2″ + LAYER |
| AVG-MAIN | CONDITIONAL additionally Siegel–Walfisz ineffective |
| PROP / DENS-1 | OPEN, conditional MAJ-C$^*$ |
| MIN / BIL-MAIN / separation / Goldbach | OPEN, unproved |

**Final verdict: AVG-MAIN CONDITIONAL.** Convolution reduction executed;
$B_2$ coefficient class not closed. Exact missing uniformity: signed
layer cancellation G3/LAYER plus plain layer G1. Stop point named;
no manufactured theorem.
