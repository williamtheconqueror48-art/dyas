# DYAS — Research Directive 04: parity-sensitive theorem search

Commissioned by Vansh, 13 Dec 2026. **Verdict: unresolved. No new
unconditional parity-sensitive theorem was found. BIL-MAIN, BIL-TAIL,
MIN, separation and Goldbach remain unproved.** Strongest partials:
averaged BIL-MAIN (candidate, derivable route, strictly weaker than
MIN) and explicit unsigned/main-term tail bounds (derivable). Labels:
PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN / REPORTED (unrefereed) / VERIFIED-TO-BOUND.

## 1. Exact target (repository definitions, quoted)

Sources read: `research/mobius-bilinear.md`, `research/bilinear-closure.md`,
`research/lean/DyasResearch/MobiusBilinear.lean`,
`research/lean/DyasResearch/BilinearClosure.lean`,
`research/lean/DyasResearch/Statements.lean`.

Notation: $N$ even, $z=\lfloor N^{1/3}\rfloor$,
$\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S(N)-G(N)$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$.
MIN: $\mathscr L(N)\le-cW(N)$, some $c>0$, all large even $N$ [OPEN].

Exact coefficient (`mobius-bilinear.md` §1.1, Lean `alphaCoeff`):

$$\alpha_{a,d_1}^{(b')}=
\mathbf 1\bigl[a\ge1,\ d_1\ge1,\ b'\ge1,\
d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\
P_z(a)\subseteq P(d_1b'),\
N/2\le a^2d_1b'\le N-2\bigr].$$

$a=1$ dyadic block (§1.2, Lean `bilinearBlock`, `termA1`, `block`):

$$\boxed{\ S(B):=\sum_{B<b'\le2B}\mu(b')
\sum_{d_1}\alpha_{1,d_1}^{(b')}\,
\mathbf 1_{\rm prime}(N-d_1b')\ }$$

$\alpha_{1,d_1}^{(b')}=\mathbf1[d_1\ z$-smooth sqfree,
$(d_1,b')=1$, $d_1b'\in[N/2,N-2]]$, dyadic $B=2^j$;
$\mathscr L=S_{b'=1}+\sum_{j\ge0}S(2^j)+O(\sqrt N)$ [PROVED].
Lean: `mainDyadic N z J = termA1 N z 1 + sumIco (block N z) 0 J`,
`tailDyadic N z J K = sumIco (block N z) J K`,
`a1Sum_eq_main_add_tail`, `scriptL_decomposition` (given text identity
`hdual : scriptL N z = a1Sum N z + eSquare N z`, hypothesis in Lean).

BIL-MAIN / BIL-TAIL (`mobius-bilinear.md` §2, verbatim substance):
$S_{\le\sqrt N}=S_{b'=1}+\sum_{B\le\sqrt N}S(B)$ dyadic;

- (BIL-MAIN) $S_{\le\sqrt N}\le-\eta W(N)$ for some fixed $\eta>0$,
  uniformly for large even $N$ [OPEN];
- (BIL-TAIL) $|S(B)|\le\delta W(N)/\log N$ for every dyadic
  $\sqrt N<B\le N$ [OPEN],

with $\eta>\delta/(2\ln2)$; tail blocks $\le\log N/(2\ln2)+1$, so
$|\sum_{B>\sqrt N}S(B)|\le\delta W/(2\ln2)+o(W)$ and
$\mathscr L\le-(\eta-\delta/(2\ln2)-o(1))W$: MIN, hence $G\ge cW>0$
[PROVED implication]. Rational sufficient form $\eta>(50/69)\delta$
($69/100<\ln2<70/100$ kernel-checked). Example $\eta=0.10,\delta=0.05
\Rightarrow c\approx0.064$.

Lean hypotheses (never asserted):
`BilinearMainBound main W eta := ∃ N0, ∀ N≥N0, N%2=0 → main N ≤ -eta*W N`;
`BilinearTailEstimate block W logN delta := ∃ N0, ∀ N≥N0, N%2=0 →
∀ j, N<(2^j)^2 → 2^j≤N → absRat (block N j) ≤ delta*W N/logN N`;
`BilMain`, `BilTail` in BilinearClosure.lean likewise.
Conditional chain: `min_of_bilinear_main_tail`,
`quantitative_of_bilinear`, `min_of_bil_closure`,
`quantitative_of_bil_closure` [PROVED implications].
`MinStatement L W := ∃ c>0, ∃ N0, ∀ N≥N0 even, L N ≤ -c*W N`;
`QuantitativeGoldbach G W := ∃ c>0, ∃ N0, ∀ N≥N0 even, c*W N ≤ G N`;
`Identities`: $L=S-G$, $R=G+S$, $S\ge0$, $W>0$.

Parity-twist countermodel: Type-I data at any level $\theta\le1$ are
compatible with $\mathscr L'/W=+0.9152$, $G'=0$ (even-$\Omega$ complements,
doubled weights); BIL-MAIN is false there, BIL-TAIL compatible
(tail density $\approx0$ both models) [PROVED abstract incompatibility;
HEURISTIC literal]. Diagonal correction: $\gcd(d_1b',N)=1$ is FALSE
($N=2p$, $d_1=1$, $b'=p$); exact classification $\gcd(m,N)\in\{1,q\}$,
$q=N-m$ prime divisor of $N$, grouped diagonal $O(\omega(N))=o(W)$
[PROVED, bilinear-closure §1].

Quantifier requirements: every sufficiently large even $N$ (not almost
all), one-sided main sign, fixed $\eta,\delta$ with
$\eta>(50/69)\delta$ sufficient, $W$ singular factor included.

## 2. Literature map and transfer audits

Full audit in child report; summary (theorem / missing condition / verdict):

| Source | Missing condition vs DYAS | Verdict |
|---|---|---|
| Friedlander–Iwaniec asymptotic sieve, Ann. Math. 148 (1998): nonnegative $a_n$, remainder (R) $D>x^{2/3}$, bilinear (B) $\sum_m|\sum_{M<n\le2M}\gamma(n,C)\mu(mn)a_{mn}|\le A(x)\log^{-2}x$, $\Delta^{-1}\sqrt D<M<\delta^{-1}\sqrt x$ | With $a_t=\mathbf1[N-t\text{ prime}]$, $n=b'$, $m=d_1$, $C=1$, (B) would bound main blocks $B\lesssim\sqrt N$ absolutely — not tail $B>\sqrt N$, not sign. (R) is EH-type primes $p\equiv N\bmod d$, growing residue; (B) unproved for this $a_t$; $N$-dependent sequence, singular factor absent | Conditional framework only; assuming (R)+(B) circular |
| FI primes $x^2+y^4$: $\sum\Lambda(a^2+b^4)=\frac{4\kappa}\pi x^{3/4}(1+o(1))$, (R) $D=x^{3/4-\varepsilon}$, (B) $x^{1/4+\varepsilon}<M<x^{1/2}\log^{-A}x$ via $\mathbf Z[i]$ norm, Jacobi/spin sums | DYAS has no norm form/Jacobi structure; linear equation $q+b'd_1=N$; range below $\sqrt N$ | No transfer |
| Heath–Brown identity (exact) + $x^3+2y^3$ Type-II $[1/3,1/2]$ via norm form $\mathbf Q(\sqrt[3]2)$ | HB on $\Lambda(N-d_1b')$ trilinear, overshoot $N^{1/6}\log N$–$N^{1/2}\log N$; pair condition $N-m_1n,N-m_2n$ prime unclassified | Decomposition only |
| Banks–Shparlinski multiple Möbius (arXiv:2506.08787, 2025): ternary $\sum_{n_1+n_2+n_3=N}\mu(n_1n_2n_3)\ll N^2\log^{-C}N$, small variable $H\ge e^{(\log N)^\varepsilon}$ | DYAS binary fixed $N$, nonzero main term; embedding needs $H=1$, excluded by authors (Chowla) | No transfer |
| Lichtman–Teräväinen HL–Chowla on average (2022): shift average $H\ge(\log X)^{\ell+\varepsilon}$ | Averaged shift; DYAS reflection $h\sim N$, smooth cofactor, main term | No transfer |
| Lü–Wang–Wu (arXiv:2610.20242, REPORTED): $\sum_{p\le x}\mu(p+2)=o(\pi(x))$; Lichtman (arXiv:2611.28392, REPORTED) log savings fixed shifts | Unrefereed; fixed shift, no uniformity $h\asymp N$, no rate for explicit $\delta$, scale short | No transfer; not proved |
| Logarithmic Chowla (Pilatte; Guo 2026; OpenAI Sept 2026 REPORTED ordinary two-point) | Log weight / fixed forms; DYAS growing coefficients, prime indicator, every even $N$ | No transfer |
| Matomäki–Radziwiłł–Tao averaged Chowla; MRT nilsequences; Lichtman shifted primes averaged | Shift/interval/family averaging; exceptional set may contain target $N$ | No transfer uniform |

URLs: https://arxiv.org/pdf/math/9811186 ;
https://archive.org/download/arxiv-math9811185/math9811185.pdf ;
https://arxiv.org/pdf/2506.08787 ; https://arxiv.org/html/2111.08912v3 ;
https://arxiv.org/html/2610.20242 ; https://arxiv.org/abs/2611.28392v1 ;
https://arxiv.org/pdf/2009.08969 .

## 3. Candidate theorem

No unconditional candidate at BIL-MAIN/BIL-TAIL strength survived audit.
Precise candidates, with status:

**Candidate A (POS) [PROVED form, OPEN bounds].** With $B_0=2^J\le\sqrt N
<2^{J+1}$, grouping by $m=b'd_1=st$ ($s$ $z$-smooth, $t$ $z$-rough):
$S_{\rm main}=\sum_{q\le N/2\text{ prime}}c_{\rm main}(N-q)$,
$c_{\rm main}(m)=\mu(t)M_s(B_0/t)$, $M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$
[PROVED, bilinear-main-structure.md §1]. Hence $S_{\rm main}=-P+E$
exactly, $P\ge0$ counting $m=rs$, $z<r\le B_0$, $s$ $z$-smooth squarefree,
$P^-(s)>B_0/r$; $E$ the $t=1$ plus $s_T$-composite part. (POS):
$P\ge p_0W$, $E\le e_0W$, $p_0>e_0$ uniformly $\Rightarrow$ BIL-MAIN.
Finite $P/W=0.349$, $E/W=0.103$ at $10^7$ [VERIFIED-TO-BOUND].

**Candidate B (AVG-MAIN) [candidate, DERIVABLE route, not proved here].**
$\frac2X\sum_{X\le N\le2X,N\text{ even}}S_{\rm main}(N)/W(N)
\to-C_2(1-\ln2)=-0.2025725$. Strictly weaker than MIN.

**Candidate C (tail partial) [DERIVABLE].** Fixed $\alpha\in(1/2,1)$:
$|S(N^\alpha)|\le(1.20/(\alpha P_N)+o(1))W\log N+O(\sqrt N)$ unsigned;
for $\alpha>2/3$, $S(B)=M_B+E_B$ with $|M_B|\ll_A W\log^{1-A}N$
(main term below target), $E_B=\sum_b\mu(b)\Delta_b+O(\omega(N)\tau(N))$
uncontrolled signed. Grouped tail identity
$S_{\rm tail}=\sum_m\mu(m)R_T(m)\mathbf1_{\rm prime}(N-m)$ [PROVED].

## 4. Proof attempt / exact obstruction

BIL-MAIN: majority signed mass at $\alpha<1/3$ ($-0.1740W$ of $-0.2452W$
at $10^7$), outside balanced Type-II; unsigned main mass grows
$\asymp W\sqrt{\log N}$ heuristically. (POS) gap: $P$ lower bound is
Chen/Harman at fixed $N$, linear-sieve lower constant $0$ at BV level;
$E$ upper bound loses $F(1)=2e^\gamma\approx3.56$, $\approx0.37W$ vs
heuristic $P\approx0.35W$ before $|M_m(B_0)|$ costs; known constants give
$\mathrm{LB}(P)-\mathrm{UB}(E)\le0$. $a^2b$ collapse: no norm form,
Jacobi symbol artefactual ($a$-sum short interval, not complete residues),
involution main↔tail no sign symmetry, $\mu(b')=\mu(m)\mu(d_1)$ transfer
leaves parity observable $\mu(m)$. Dispersion: residue $N$ growing,
weights $\rho\mu$ not well-factorable; Cauchy bound $7.13W$ at $10^7$ vs
margin $0.20W$, overshoot $\asymp\log N$; Kloosterman saving $1/20$
proved / $1/12$ reported vs $1/6$ needed at HB $j=2$.

BIL-TAIL: $\log^2$ intrinsic against trivial bounds (unsigned
$\Theta(W\log N)$/block vs target $\delta W/\log N$), second $\log$ from
per-block triangle formulation (total-tail form strictly weaker by $\log$).
Top block $B_0\in(N/2,N]$ forces $d_1=1$:
$S(B_0)=\sum\mu(b')\mathbf1_{\rm prime}(N-b')$, so BIL-TAIL implies
$\sum_{p\le N/2}\mu(N-p)\ll N/\log^3N$ uniformly — reflected HL–Chowla
with $\log^2$ saving [PROVED implication, OPEN]. Cross-block grouping
gains $\approx0.5\log N$ unsigned but residual $=-S_{\rm main}$ exactly:
difficulty transferred, not removed. Vaughan/HB/dispersion/BDH/large
sieve/nilsequence/smoothing audits all fail named hypothesis (residue,
weights, quantifier, sign at Cauchy). Effective $\delta$ at $10^7$ is
$0.113$–$0.753$ adversarially [VERIFIED-TO-BOUND]; dyadic threshold
convention matters at $\delta$ scale ($0.20W/\log N$ shift).

## 5. Parity-twist audit

Explicit outcome: FAIL for every uniform candidate using Type-I/BV/
dispersion/log-averaged inputs — true in twist ($\mathscr L'/W=+0.9152$)
while BIL-MAIN false there. BIL-TAIL twist-compatible, insufficient alone.
Absolute FI-(B) main bound cannot give sign ($S_{\le\sqrt N}=0$ satisfies
it, violates $\le-\eta W$). Valid proof must name parity-sensitive input
false in twist: FI(B)/Harman Type-II/dispersion-with-$\alpha$/spectral
negative moment for this sequence — all OPEN, equivalent strength.

## 6. Circularity audit

BIL-MAIN at $\eta$ just above tail allowance: EQUIVALENT-TO-MIN modulo
BIL-TAIL [PROVED implication]. Assuming FI(B), Harman Type-II,
dispersion, or reflected HL–Chowla for $a_m=\mathbf1_{N-m\text{ prime}}$
unlabelled: CIRCULAR. (POS) in aggregate equivalent-strength. AVG-MAIN
not equivalent (exceptional set), not circular, but sup-deviation
transfer back is equivalent-strength. Tail partial bounds non-circular,
insufficient by $\log^2$.

## 7. Uniformity and constant audit

Uniformity: all literature inputs fix sequence/shift/forms or average
over shift/moduli/scale; DYAS needs every large even $N$, $N$-dependent
sequence, singular factor, diagonal $\gcd=q$ removed ($O(\omega(N))$).
Constants: budget $\eta>\delta/(2\ln2)=0.7213475\delta$, rational
$\eta>(50/69)\delta=0.7246377\delta$, slack $0.00329\delta$;
$\eta=0.10,\delta=0.05\Rightarrow c=0.06393$ exact. Literature bounds
$o(\pi(x))$, $\ll_\varepsilon x/\log^{1-\varepsilon}$, log-weighted
$(\log x)^{1-c}$ supply no fixed $\eta,\delta$. FI/HB bilinear range
smaller variable $\lesssim\sqrt x$ vs tail $B>\sqrt N$ sign on large
variable; swapping roles changes coefficient, no symmetrisation.

## 8. Lean status

No speculative estimate formalised. Existing library verified this phase:
`lake build` success, 34 jobs, axioms only
[propext, Classical.choice, Quot.sound] subsets, zero sorryAx.
Formally proved: decomposition, tail aggregation, square bound, gcd
partition, conditional chains (§1). Conditional: BIL-MAIN/BIL-TAIL as
explicit hypotheses. Unformalised: (POS) bounds, AVG-MAIN, tail partial
analytic bounds, all literature transfers. New exact coordinates
($t$-split, grouped tail $R_T$) are text-proved in child reports, not yet
Lean-formalised; formalising them is archive work, not analytic progress.

## 9. Verdict

**Unresolved** (partial progress in coordinates and partial bounds only).
No genuinely new unconditional parity-sensitive theorem at required
strength was discovered or proved. BIL-MAIN/BIL-TAIL/MIN/Goldbach OPEN.

## 10. Next mathematical obstacle

Single obstacle: a fixed-$N$, reflection-form, smooth-cofactor
Hardy–Littlewood–Chowla estimate with sign — equivalently BIL-MAIN
$\eta>0$ uniform (parity content), with BIL-TAIL $\log^2$ joint
cancellation as secondary. Any future claim must pass twist, circularity,
uniformity, constant ($\eta>(50/69)\delta$), and dependency tests in §5–7
before Lean formalisation.

Child reports: [bilinear-main-structure.md](sandbox://workspace/dyas/research/bilinear-main-structure.md)
(BIL-MAIN structure, $t$-split, POS, AVG-MAIN route). Literature and
BIL-TAIL audits incorporated above from child handoffs.
