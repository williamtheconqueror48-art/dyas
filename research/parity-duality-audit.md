# Parity-duality commission, part 3 — main term, audit, obstruction

DYAS internal, 13 Dec 2026. Inputs: `minimum-theorem.md`,
`liouville-limit.md` (+ heuristic-averaged engine), `objective-attempt.md`.
**Goldbach is NOT proved. MIN is NOT proved. Separation is NOT proved.**
Labels: PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / OPEN / CIRCULAR /
EQUIVALENT-TO-MIN (finite computation: PROVED-finite, i.e. verified to the
stated bound only).

Notation: $N$ even, $z=N^{1/3}$, $\rho_N(m)=1$ iff no prime $\ell\le z$
divides $m$,
$$\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S(N)-G(N),\qquad
R=G+S,\qquad 2G=R-\mathscr L\quad\text{[PROVED]},$$
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.6601618\ldots$ Target (MIN): $\exists c>0,N_0$:
$\mathscr L(N)\le-cW(N)$ for all even $N\ge N_0$ [OPEN].

Scope note [PROVED, by inspection of the workspace]: no parity-duality
part 1/2 file was on disk when this part was written, so no specific
dual formula from those parts could be quoted. This audit therefore
(i) treats *any* exact dualisation $\mathscr L=D$ uniformly — the
obstruction in §3 is formula-independent — and (ii) verifies three
concrete exact duals numerically in §4 (Möbius-square swap,
sieve-inclusion swap, discrete-Fourier dual). If parts 1–2 define a
fourth dual, §3.4 applies to it verbatim provided it is exact; if it is
approximate, its error term joins $E$ in §1.3 and inherits the same
equivalence.

## 1. Stage 5 — decomposition $\mathscr L=M+E$ and the main term

### 1.1 The decomposition is a definition, not a theorem [PROVED]

Set
$$M(N):=-C_2(1-\ln2)\,W(N)=-0.2025725\ldots\,W(N),\qquad
E(N):=\mathscr L(N)-M(N),$$
so $\mathscr L=M+E$ identically. Nothing is proved by writing this;
all content is in (a) why $M$ is the right centre (§1.2) and (b) what
bound on $E$ would suffice and what it costs (§1.3).

### 1.2 Derivation of $M=-C_2(1-\ln2)W$ [HEURISTIC pointwise; PROVED averaged]

$\mathscr L=S-G$, so $M$ is (heuristic $S$) minus (heuristic $G$).
The two counts share one singular series and differ by one density
integral; $\ln2<1$ is the entire source of the negative sign.

*Local factors — same singular series for $G$ and $S$*
[local counts PROVED arithmetic; assembly HEURISTIC].
For $G$ ($p+q=N$): at odd $\ell\nmid N$ the forbidden residues
$p\equiv0,N$ leave $\ell-2$ of $\ell$, ratio to independence
$\ell(\ell-2)/(\ell-1)^2=1-1/(\ell-1)^2$; at $\ell\mid N$ the forbidden
residues coincide, ratio $\ell/(\ell-1)$; at $\ell=2$, ratio $2$. Hence
$$\mathfrak S(N)=2\prod_{\ell>2}\Bigl(1-\tfrac1{(\ell-1)^2}\Bigr)
\prod_{\substack{\ell\mid N\\\ell>2}}\frac{\ell-1}{\ell-2}
=2C_2\prod_{\substack{\ell\mid N\\\ell>2}}\frac{\ell-1}{\ell-2},
\qquad \mathfrak S(N)N=2C_2W(N)\log^2N\quad\text{[PROVED arithmetic]}.$$
For $S$ ($p+rs=N$, $r,s>z$): at odd $\ell\le z$, $r,s\not\equiv0
\pmod\ell$ automatically; counting $(p,r,s)\in(\mathbf F_\ell^\times)^3$
with $p+rs=N$ gives $(\ell-1)(\ell-2)$ triples if $\ell\nmid N$ and
$(\ell-1)^2$ if $\ell\mid N$, against independence prediction
$(\ell-1)^3/\ell$ — ratios $1-1/(\ell-1)^2$ and $\ell/(\ell-1)$,
*identical to $G$* [PROVED arithmetic]; $\ell=2$ again gives ratio $2$.
For $\ell>z$, $r=\ell$ or $s=\ell$ is a boundary effect [HEURISTIC
$o(1)$]. Conclusion: $S$ carries the same $\mathfrak S(N)$ as $G$
[HEURISTIC]. This is why all $N$-dependence of both counts is captured
by $W(N)$ and $\mathscr L/W$ can have a constant limit at all
[HEURISTIC].

*Density integral for $G$* [HEURISTIC]:
$$G(N)\approx\mathfrak S(N)\int_2^{N/2}\frac{dp}{\log p\,\log(N-p)}
\approx\mathfrak S(N)\frac{N}{2\log^2N}=C_2W(N),$$
using prime density $1/\log t$ and $\log p,\log(N-p)\sim\log N$ on the
bulk. (Unordered $p\le N/2$ is the factor $1/2$.)

*Density integral for $S$ — where $\ln2$ comes from* [HEURISTIC;
range and integral PROVED]. Parametrise the small factor $r=N^u$,
$u\in(1/3,1/2]$ (lower limit: roughness $r>z=N^{1/3}$; upper limit:
$r\le s$). For fixed $r$, $s$ ranges over an interval of length
$\sim N/(2r)$; densities $1/\log r=1/(u\log N)$,
$1/\log s\approx1/((1-u)\log N)$, $1/\log(N-rs)\approx1/\log N$, all
corrected by the common $\mathfrak S(N)$:
$$S(N)\approx\mathfrak S(N)\frac{N}{2\log^2N}
\int_{1/3}^{1/2}\frac{du}{u(1-u)},\qquad
\int_{1/3}^{1/2}\frac{du}{u(1-u)}
=\Bigl[\log\frac{u}{1-u}\Bigr]_{1/3}^{1/2}=\ln2
\quad\text{[PROVED arithmetic]},$$
so $S(N)\approx C_2\ln2\,W(N)=0.4575893\ldots\,W$ [HEURISTIC].
$\ln2$ is purely the logarithmic measure of the allowed small-factor
window $u\in(1/3,1/2]$ under the semiprime density $du/(u(1-u))$.
One-variable shadow [PROVED]: rough semiprimes
$\#\{m\le y:m=rs,\ r>y^{1/3}\}\sim(\ln2)y/\log y$ versus
$\pi(y)\sim y/\log y$ — semiprime complements are a factor $\ln2<1$ as
numerous as prime complements at the same scale. That inequality,
transported through the common singular series, is the sign of $M$
[HEURISTIC assembly of PROVED one-variable densities].

*Assembly* [HEURISTIC pointwise; OPEN as a theorem]:
$$\frac{\mathscr L(N)}{W(N)}\to C_2\ln2-C_2=C_2(\ln2-1)=-0.2025725\ldots,
\qquad \frac{G}{W}\to C_2,\quad \frac{S}{W}\to C_2\ln2,\quad
\frac{R}{W}\to C_2(1+\ln2)=1.1177511\ldots$$
Cross-check [HEURISTIC; $\omega$ values PROVED analysis]: Buchstab
$\omega(3)=(1+\ln2)/3$ reproduces $R/W\to C_2(1+\ln2)$ via sieve
densities $g(\ell)=1/(\ell-1)$ ($\ell\nmid N$), $0$ ($\ell\mid N$).
Finite-$N$ drift [HEURISTIC model]: $\mathscr L/W=-0.20257-0.70900/\log N
+\cdots$, i.e. $E/W\approx-0.709/\log N<0$ — the true error is
heuristically *helpful* (more negative than $M$) at accessible $N$,
consistent with sampled $\mathscr L/W\approx-0.243$ at $10^9$
[PROVED-finite, `objective-attempt.md` §5]. This helps nature, not the
proof: no proved bound sees the sign of $E$ at a single $N$.

*What is proved about $M$* [PROVED, prior DYAS]: the averaged version.
$\sum_{\text{even }N\le x}\mathscr L(N)\sim(\ln2-1)x^2/(4\log^2x)$;
mean of $\mathscr L$ over even $N\le x$ is $\sim(\ln2-1)x/(2\log^2x)$;
almost-all $N$ satisfy $\mathscr L/W\approx-0.20257$ with exceptions
$O(x/\log^Ax)$; exceptional set for $G(N)=0$ is $E(x)<x^{0.72}$ (Pintz).
So $M$ is the proved centre *on average and almost everywhere*, and
only the heuristic centre *at every $N$*. The gap between those two
quantifiers is the whole problem (§2, §3).

### 1.3 One-sided error bound $\iff$ MIN, exactly [PROVED; EQUIVALENT-TO-MIN]

**Claim.** The following are equivalent (with $M,E$ as in §1.1):
(i) MIN: $\exists c>0,N_0$, $\mathscr L(N)\le-cW(N)$ for all even
$N\ge N_0$;
(ii) $\exists\delta>0,N_0$, $E(N)\le(1-\delta)C_2(1-\ln2)W(N)$ for all
even $N\ge N_0$.

*Proof* [PROVED algebra]. (ii)$\Rightarrow$(i):
$\mathscr L=M+E\le-C_2(1-\ln2)W+(1-\delta)C_2(1-\ln2)W
=-\delta C_2(1-\ln2)W$, so MIN holds with $c=\delta\cdot0.2025725$.
(i)$\Rightarrow$(ii): $E=\mathscr L-M\le-cW+C_2(1-\ln2)W
=(1-c/0.2025725)\cdot0.2025725\,W$; if $c<0.2025725$ take
$\delta=c/0.2025725$, and if $c\ge0.2025725$ then $E\le0$ and any
$\delta\in(0,1)$ works. $\square$

Consequences, all [PROVED] implications of the algebra:
- The weakest sufficient error estimate is one-sided and
  constant-factor: $E$ may be as large as $(1-\delta)|M|$, i.e. $99\%$
  of the main term, provided the sign of the remaining $1\%$ is right,
  uniformly in $N$. $E=o(W)$ (the limit formula) is strictly stronger
  than needed; $|E|\le(1-\delta)|M|$ is stronger than needed in the
  other direction (it also bounds $E$ below).
- Conversely MIN buys nothing beyond (ii): any proof of MIN *is* a
  proof of (ii) and vice versa. Stating the target as an error bound
  around the heuristic main term is a reformulation at exactly MIN
  strength [EQUIVALENT-TO-MIN], not a weakening. The same holds for
  every exact decomposition $\mathscr L=M'+E'$ with
  $M'/W\to-\mu<0$ known: one-sided $E'\le(1-\delta)\mu W$ uniform
  $\iff$ MIN up to constants.
- Heuristic ceiling on constants [HEURISTIC]: if the limit holds,
  $c\le0.2025725$ and $\delta\le1$ asymptotically; the sampled safe
  $c\approx0.24$ at $10^9$ is a finite-$N$ drift effect, decaying
  toward $0.20257$ [PROVED-finite + HEURISTIC model].
- Provable today [PROVED]: $E/W\le2.6406+0.2026=2.8432$ (from
  $|\mathscr L|\le2.6406W$), against needed $E/W\le0.2026-c$ — a
  factor-$14.04$ one-sided improvement, sign unseen. Under EH
  [CONDITIONAL]: $E/W\le1.5229$, factor $7.52$. See §3.5.

## 2. Stage 6 — quantifier / circularity audit of all candidate routes

Reading guide. "Quantifier" is what the route actually controls;
MIN needs $\forall$ even $N\ge N_0$, one-sided, constant-factor.
A route is CIRCULAR if it assumes, as known input, a statement of
MIN strength or stronger *for this sequence at this $N$* without
labelling it a hypothesis; EQUIVALENT-TO-MIN if it honestly restates
the missing estimate at the same strength (open, non-circular as a
reformulation, zero progress until estimated independently);
CONDITIONAL if it is a labelled hypothesis stronger than or
incomparable to MIN; PROVED-incapable if a ceiling/countermodel
shows the method class cannot yield MIN at any constants.

| route | quantifier actually controlled | sign seen? | status | stopping point / gap |
|---|---|---|---|---|
| Type-I sieve (Brun/Selberg/linear), BV level $\theta=1/2$ | $\forall N$, remainders $d\le N^{1/2}$ | no — nonneg weights, $f(1.5)=0$ | PROVED-incapable | $R\ge0$, $|\mathscr L|\le2.6406W$; ceiling §3.2 |
| Type-I at EH/GEH level $\theta\to1$ | $\forall N$ [CONDITIONAL input] | no | CONDITIONAL + PROVED-incapable | $A=0.9152$ ceiling; frontier needs $B<0.45759=$ heuristic $S$ itself |
| GRH | $\forall N$ distribution $\theta=1/2$ [CONDITIONAL] | no | CONDITIONAL, insufficient | same $f(s)=0$; operator norm gap $(\log N)^2$; no known derivation of MIN |
| Switching upper $S$ + lower $R$ (frontier $A>2B$) | $\forall N$ | no — both sides nonneg counts | OPEN; both sides parity-breaking at weakest constants [PROVED accounting] | EH sits exactly at $B=A/2$ vs heuristic truth; no slack to trade |
| Buchstab bands $\alpha\in(1/4,1/3]$ | $\forall N$ band counts | band sign only via intra-band cancellation | OPEN | dominant mass $-0.17048W$ [HEURISTIC]; granting it exact still leaves $\mathscr L\le+2.47W$ [PROVED arithmetic]; $\alpha=1/4$ exact wall |
| Harman discarding / Bombieri asymptotic sieve | $\forall N$ | discarded bands sign-constant | PROVED-incapable (signed case) | gain $\le2.97<$ loss $4.38$ per unit $\alpha$; one parity scalar left undetermined $=$ $f$ itself |
| Friedlander–Iwaniec axiom (B) for $a_m=\mathbf1_{N-m\text{ prime}}$ | $\forall N$ if assumed | yes | CONDITIONAL (stronger than MIN, OPEN here; proved only thin polynomial sequences) | would give MIN any $c<0.20257$; assuming it unlabelled $=$ CIRCULAR |
| Dispersion / Type-II (BFI $4/7$, Maynard $3/5$) | variance over moduli, fixed residue, well-factorable weights | averaged | OPEN, inapplicable as stated [PROVED assessment] | residue $a=N$ grows, moduli $r\in(N^{1/3},N^{1/2}]$, one $N$, $\Lambda$-detection retained — three mismatches |
| Spectral: Heath–Brown + $\delta$-method + Voronoi + Kuznetsov (MISS-SPEC) | single $N$ in principle; known bounds family-$L^2$ | phases intact in identity, lost in every known bound | OPEN; one-sided constant form EQUIVALENT-TO-MIN in strength, non-circular in principle | provable $E/W\le2.8432$ vs needed $\le0.2026-c$, factor $14.04$; $\mathcal M_j(z_0)$ not Hecke, positivity destroyed |
| Motohashi / spectral reciprocity (Blomer–Khan, BHKM) | family moments (level/twist/spectral) | positivity for $\tau$, destroyed here by $\mathcal M_j$ | PROVED-incapable as identification; application CIRCULAR if $\mathcal M_j\approx L(1/2,\psi_j)^{-1}$ pointwise is assumed | no Motohashi identity for $\lambda$ ($\zeta(2s)/\zeta(s)$ not GL(2)); reciprocity moves deficit to dual family, wrong quantifier |
| Amplifier | family average around target | RMS only | PROVED-incapable | no known-large quantity singles out $N$; length $L$ costs $L$, gain $\le L^{1/2}$ |
| Circle method, major/minor arcs | single $N$; major arcs evaluable [HEURISTIC constants] | minor-arc sign is the content | one-sided minor-arc bound EQUIVALENT-TO-MIN given major arcs; OPEN | $L^2$ overshoots $\sqrt{\log N}$; sup route needs cutoff $Q\gg\sqrt N$ unavailable |
| Vaughan / Heath–Brown dualisation of $\Lambda$ | single $N$, exact identity | $\mu$-signs ride along as coefficients | PROVED exact, no estimate; CIRCULAR only if a piece is bounded by assuming its own cancellation | $j=1$ Type-I piece parity-blind; $j\ge2$ pieces are the problem restated |
| Poisson / Voronoi dualisation | single $N$, exact where applicable | dual coefficients carry parity | PROVED exact for $\mathbf1,\log,\tau$; no Voronoi for $\rho_N\lambda$, $\mu_{\le z_0}$ [PROVED identification] | inapplicable exactly where parity lives; §3.4 |
| Möbius-square / sieve-swap / Fourier dual (§4) | single $N$, exact identity | $\mu$/$\lambda$/Fourier coefficients retain sign | PROVED exact; bound on dual EQUIVALENT-TO-MIN | rearrangement creates no cancellation, §3.4 |
| Weights $w(p)$, $a(u)$, $\Omega$-weights, multi-scale roughness, symmetry $p>N/2$ | $\forall N$ | margin/bound ratio invariant | PROVED-incapable (domination lemma; $\mu=\delta_{1/3}$ unique MIN-implying profile) | discounting $S$ repaid on conversion at exchange rate $\ge1$; nonconstant $w\Rightarrow$ QG only |
| Smoothing in $p$ ($C_N(F)$) / in $N$ | single $N$ smoothed / window average | main term shrinks to $\int F$ | PROVED: one fixed $F$ already QG-strength, does not imply MIN; unsmoothing costs $\log N$ | endpoint strips provable $O(\delta\log N\cdot W)$ vs needed $O(\delta W)$ |
| Averaged bias + almost-all asymptotic | mean / a.e. $N$ | yes, on average | PROVED, wrong quantifier | transfer needs sup deviation $\le0.10$ uniform, which given the mean is EQUIVALENT-TO-MIN [PROVED logic]; provable sup deviation $5.281$, factor $\ge53$ short |
| Moments $\mu_2$ / $\mu_4$ of $f=\mathscr L/W$ | dyadic window average | even powers, sign via mean | $\mu_2$ union bound PROVED-incapable (leaves $\sim30\log^2x$ exceptions even at truth); $\mu_4\ll x^{-1-\eta}$ OPEN sufficient | provable $\mu_4\ll_A(\log x)^{-A}$; gap a full power $x^{1+\eta}$; not obviously twist-blocked |
| Exceptional set + maximal gap between good $N$ | density / gaps | a.e. | PROVED results; FALSE as route alone; gap+variation EQUIVALENT-TO-MIN | density-$o(1)$ exceptional set can contain any given $N$ and can cluster [PROVED logic] |
| Chowla / Liouville correlations (MRT averaged) | averaged shifts | yes, averaged | PROVED averaged; incomparable [PROVED identification] | reflection $m=N-p$, growing $N$, every $N$, nonzero main term — four mismatches |
| Operator / spectral-gap approach | $\forall N$ if gap held | would see sign | CONDITIONAL on GRH-strength input, still $(\log N)^2$ short [CONDITIONAL, prior DYAS] | no unconditional positivity; norm bound equivalent-to-open/stronger |
| Computation to $10^9$ | sampled $N$ | yes, sampled | PROVED-finite | worst sampled $\mathscr L/W=-0.24258$; proves nothing for unsampled $N$; safe $c$ decaying to $0.20257$ [HEURISTIC] |
| Assuming HL asymptotic / limit formula (F) / BL1 $\eta>1$ | $\forall N$ | yes | stronger than MIN [PROVED implications]; CIRCULAR if used as known | (F)$\Rightarrow$MIN$\Rightarrow$QG$\Rightarrow$GB; none reverse from identities |

Audit conclusions [PROVED accounting from the table]:
1. No route is both non-circular and proved at MIN quantifier.
   Every route is exactly one of: proved but wrong quantifier
   (averaged/a.e./family), proved-incapable by ceiling/countermodel
   (Type-I, weights, Harman, amplifier, $\mu_2$), conditional on a
   stronger open hypothesis (FI(B), HL, GRH/EH — the latter two
   insufficient anyway), or an honest EQUIVALENT-TO-MIN reformulation
   whose estimate is open (spectral one-sided, minor arcs, sup
   deviation, dual bound, frontier $A>2B$).
2. Circularity enters only through unlabelled strength-smuggling:
   $\mathcal M_j\approx L(1/2)^{-1}$ pointwise, FI(B) for this
   sequence, minor-arc/MISS-SPEC bounds quoted as known, sup
   deviation quoted from computed windows, or the heuristic main
   term $M$ treated as proved at a single $N$ with $E=o(W)$. Each is
   CIRCULAR as stated; each becomes legitimate (CONDITIONAL or
   EQUIVALENT-TO-MIN) the moment it is labelled a hypothesis/target.
3. The genuinely live, non-circular directions remain: spectral
   one-sided (factor $14.04$ gap, sign unseen), $\mu_4$ power saving
   (power gap, averaged but exponent-sufficient), FI(B) (would
   evaluate all bands). None is nearer than its stated gap.

## 3. Stage 4 — obstruction

### 3.1 Where the sign is lost [PROVED identifications; costs PROVED arithmetic]

Every known proof pipeline loses the sign at an identifiable step.
The margin to protect is $|M|=0.20257W$; heuristic unsigned mass is
$R=1.11775W$, already $5.52\times$ the margin, so *any* absolute-value
step applied to the whole sum is fatal unless a later step re-creates
cancellation of the same order — which is the original problem.

| sign-loss location | what is discarded | quantified cost |
|---|---|---|
| Triangle inequality $|\mathscr L|\le R$ | $S$ vs $G$ distinction entirely | $1.11775W$ heuristic mass vs $0.20257W$ margin ($\times5.52$); provable $2.6406W$ ($\times13.04$) |
| Sieve upper/lower weights (nonneg) | parity of $\Omega(m)$; only roughness seen | lower $R$: $0$ at BV ($f(1.5)=0$), $0.9152W$ ceiling at EH; upper $R\ge1.3203W$ forced |
| Switching $S\le\#\{p+rst\}$-type counts | sign of band; $S$ bounded by nonneg triple count | $B=3.1507W$ BV / $1.5753W$ EH vs truth $0.45759W$ ($\times6.89$ / $\times3.44$); never beats $S\le R$ at same level |
| Buchstab band discarding (Harman) | signed band replaced by trivial bound | gain $\le2.97<$ loss $4.38$ per unit $\alpha$ — net negative every $\alpha$ |
| Cauchy–Schwarz / Parseval ($L^2$ minor arcs, spectral large sieve) | phases; $\mu$-coefficient signs via $L^2$ norms | overshoots $\sqrt{\log N}$; family mean-square, no single-$N$ sign |
| Weil bound on Kloosterman sums | oscillation in $a$-sum / moduli | absolute bound per modulus; summed absolute values exceed main term |
| Spectral positivity (Motohashi $L(1/2,\psi_j)^2\ge0$) | destroyed by truncated-$\mu$ factor $\mathcal M_j(z_0)$, a short Dirichlet polynomial, not a Hecke eigenvalue | no pointwise control of $\mathcal M_j$; sign of spectral sum unseen |
| $\mu_{\le z_0}\to\mu$ replacement | parity remainder of Heath–Brown truncation | remainder is main-term scale at $s=1.5$; replacing it assumes the cancellation |
| Voronoi/Poisson dual truncation + triangle inequality | dual oscillation | tail controllable [DERIVABLE], retained dual sum still needs signed estimate |
| Moment methods (even powers) | sign of deviation; only size | $\mu_2$ leaves $\sim30\log^2x$ allowed exceptions at truth; sup deviation provable $5.281$ vs needed $0.10$ |
| Amplifier RMS | phase alignment at target $N$ | cost $L$ vs gain $\le L^{1/2}$; net loss $\asymp L^{1/2}$ |
| Smoothing / endpoint truncation | sharp $p\le N/2$, roughness boundary | provable endpoint cost $O(\delta\log N\cdot W)$ vs heuristic $O(\delta W)$ — one logarithm, exactly the margin's scale |
| Averaging over $N$ / family / moduli | the specified $N$ | proved bias, wrong quantifier; exceptional set can contain the target |

### 3.2 Type-I impossibility ceiling $0.9152$ [PROVED for abstract class]

For Type-I data at distribution level $\theta$ (densities + remainders
$d\le N^\theta$ + nonnegativity + split identities; includes BV/EH/GEH
remainder inputs, Selberg/Brun, switching/Chen insofar as Type-I;
excludes Type-II/Harman signed bilinear, spectral phases, minor arcs,
pointwise $\lambda$, GRH beyond $\theta=1/2$ distribution), the linear
sieve lower bound for $R$ is
$$A(\theta)=\frac{2C_2\ln(3\theta-1)}{\theta}\quad(\theta>2/3),
\qquad A(\theta)=0\quad(\theta\le2/3)\qquad\text{[PROVED sieve formula]},$$
maximised at $\theta=1$: $A(1)=2C_2\ln2=0.9151786\ldots$ Hence no
Type-I argument at any level $\theta\le1$ proves $R\ge AW$ with
$A>0.9152$, and the matching upper constant satisfies $R\le BW$ only
for $B\ge2C_2=1.3203236\ldots$ in the abstract class [PROVED, prior
DYAS status-split]. Note the ceiling constant is $2C_2\ln2$: the same
$\ln2$ as in $M$, because both are the logarithmic measure of the
window $u\in(1/3,1/2]$ — the sieve sees exactly the semiprime window
and nothing about which side of it the mass sits on [DERIVABLE
identification].

Frontier consequence [PROVED arithmetic]: $R\ge AW$, $S\le BW$ give
MIN iff $A-2B\ge c>0$. At EH, $A=0.9152$ forces $B<0.45759$, which is
the heuristic value of $S/W$ itself; any such $B$ eventually
contradicts the heuristic limit [HEURISTIC], so EH-lower + upper-$S$
cannot close MIN even in principle. Symmetrically $B$ at truth forces
$A>0.9152$. Both sides of the frontier are parity-breaking at the
weakest sufficient constants; weakening $c$ buys nothing, because the
twist below sits at $+0.9152$, on the wrong side of $-c$ for every
$c>0$.

### 3.3 Parity countermodel [PROVED abstract; HEURISTIC literal]

The Type-I axioms do not see the split $R=G+S$. Extremal model: put
all rough mass on even $\Omega$ — $G'=0$, $S'=R'=0.9152W$ — giving
$$\mathscr L'/W=+0.9152,$$
violating MIN, QG, separation, and BL1(ii) for every $c,\eta>0$,
while satisfying every Type-I axiom at every $\theta\le1$
[PROVED countermodel to deduction from the axioms]. The opposite
twist gives $\mathscr L'/W=-1.3203$; Type-I data at any $\theta\le1$
are compatible with $\mathscr L/W\in[-1.3203,\,0.9152]$ [PROVED
abstract]. Status split, precisely: the countermodel is proved for
the abstract axiom class; the literal twist $(1+\lambda(m))a_m$
matching actual remainders is itself an open Chowla-type correlation
[HEURISTIC] — same dual status as Tao's parity problem / Polymath8b
gap-6. It is *not* shown that GRH/EH $\not\Rightarrow$ MIN as material
implication (both may be true); what is shown is that no proof using
only Type-I inputs can yield MIN, because such a proof would also
prove it in the countermodel, where it is false [PROVED logic].

### 3.4 Why dualisation rearrangement alone creates no cancellation [PROVED]

**Proposition.** Let $D(N)$ be obtained from $\mathscr L(N)$ by any
exact rearrangement (reindexing, convolution swap, Fourier/Poisson/
Voronoi/Kuznetsov with full spectrum, $\delta$-symbol with full
moduli sum). Then $D(N)=\mathscr L(N)$ for all $N$, so
$D(N)\le-cW(N)$ $\forall$ even $N\ge N_0$ $\iff$ MIN
[EQUIVALENT-TO-MIN]. Moreover, if a proof of the dual bound uses only
inputs $I$ satisfied by the §3.3 countermodel, applying the same
proof inside the countermodel proves $\mathscr L'/W\le-c$ there,
contradicting $\mathscr L'/W=+0.9152$. Hence any successful proof
must use an input *false in the countermodel* — a parity-sensitive
input that distinguishes $G$ from $S$. The rearrangement itself,
being input-free, cannot supply it. $\square$

Corollaries [PROVED / DERIVABLE]:
- Cancellation is a property of an *estimate*, not of notation.
  Dualisation helps only when the new coordinates expose structure
  an estimate can exploit — smoothness (Poisson), divisor structure
  (Voronoi), automorphic coefficients (Kuznetsov), positivity
  (Motohashi) — *and* the resulting bound is proved with sign and
  quantifier intact. Bounding the dual sum by the triangle
  inequality returns $\ge$ the trivial bound in the original
  coordinates; the sign-loss table §3.1 re-applies term by term.
- Conservation of parity: whichever side of the convolution carries
  $\lambda/\mu$, that side survives into the dual as coefficients
  with no Voronoi formula and no Hecke structure (§4 exhibits this
  in all three concrete duals: $\mu$ remains, $\lambda$ remains,
  $\rho_N\lambda$ Fourier coefficients remain). Dual length trades
  against coefficient length ($Q$, dual frequencies $\ll q^2/X$);
  the product is conserved, the difficulty is conserved.
- Approximate dualisation (truncated spectrum/moduli/dual sum,
  smoothed weights) does not evade this: the truncation error is
  part of $E$, and §1.3 shows $E\le(1-\delta)|M|$ uniform is already
  EQUIVALENT-TO-MIN. An approximation whose error is merely $O(W)$
  with unspecified constant, or $o(W)$ only on average, has not
  crossed the sign line.

### 3.5 Quantitative gap [PROVED arithmetic on prior constants]

All entries are $\mathscr L/W$ or $E/W$ as labelled; $W$ factored out.

| quantity | value | label |
|---|---|---|
| heuristic $\mathscr L/W\to C_2(\ln2-1)$ | $-0.20257$ | HEURISTIC |
| needed for MIN | $\le-c$, any $c>0$ | OPEN target |
| provable $\mathscr L/W\le$ (BV, $|\mathscr L|\le R\le2.6406W$) | $+2.6406$ | PROVED |
| Type-I twist $\mathscr L'/W$ (any $\theta\le1$) | $+0.9152$ | PROVED abstract countermodel |
| Type-I compatible interval | $[-1.3203,\ +0.9152]$ | PROVED abstract |
| provable $E/W\le2.6406+0.20257$ (spectral/trivial) | $+2.8432$ | PROVED |
| needed $E/W$ | $\le0.20257-c=(1-\delta)\cdot0.20257$ | EQUIVALENT-TO-MIN |
| EH $E/W\le1.3203+0.20257$ | $+1.5229$ | CONDITIONAL |
| distance provable upper $\to$ heuristic | $2.8432$ ($\times14.04$ the needed one-sided error room) | PROVED arithmetic |
| distance twist $\to$ heuristic | $1.1178$ ($=R/W$ heuristic; $0.9152+0.2026$) | PROVED arithmetic |
| distance twist $\to$ zero (sign line) | $0.9152$ | PROVED arithmetic |
| sampled worst $\mathscr L/W$ at $10^9$ | $-0.24258$ | PROVED-finite |

The gap is sign, not size: nature's margin is $0.20257W$ and growing
relatively safer at finite $N$ (drift $-0.709/\log N$); proof's best
uniform statement is $2.8432W$ of unsigned error room, and the
method-class ceiling sits $0.9152W$ on the wrong side of zero for
every $c>0$.

### 3.6 Non-circularity criteria for any new route [DERIVABLE checklist]

A claimed proof of MIN (or of $E\le(1-\delta)|M|$) is non-circular
and complete only if it passes all of:
1. **Quantifier:** $\forall$ even $N\ge N_0$, uniform; no a.e.,
   density, family, moduli, or window average at the decisive step
   unless the transfer to every $N$ is itself proved (sup deviation,
   $\mu_4$ power saving — each then carrying its own gap, §2).
2. **Sign:** one-sided bound with the sign retained through the
   decisive estimate; every absolute-value/Cauchy/Weil step either
   avoided or its loss quantified and shown $<( \delta)\cdot0.20257W$
   in total. An $O(W)$ error with unspecified constant fails.
3. **Twist test:** the argument must visibly break on the §3.3
   countermodel. Identify the input false for $G'=0,S'=0.9152W$;
   if none exists, the proof is Type-I in disguise and cannot work
   [PROVED, §3.4]. This is the single fastest circularity check.
4. **Input strength:** every input either PROVED independently of
   this sequence's pointwise correlations, or labelled CONDITIONAL
   with its strength compared to MIN (FI(B), HL: stronger; GRH/EH:
   insufficient; MISS-SPEC/minor-arc/sup-deviation: equivalent).
   Unlabelled equivalent-strength input $=$ CIRCULAR.
5. **Constants:** final error $\le(1-\delta)C_2(1-\ln2)W$ with
   explicit $\delta>0$; logarithmic losses ($\sqrt{\log N}$ Parseval,
   $\log N$ unsmoothing/endpoint) are fatal at this margin unless
   compensated by a proved power saving.
6. **$N$-dependence:** singular series $\prod_{\ell\mid N}(\ell-1)/(\ell-2)$,
   roughness boundary $r\approx z$, ordering boundary $r\approx s$,
   and residue $a=N$ growing with $N$ all controlled uniformly —
   including adversarial $N$ classes (small $\omega_{\text{odd}}$,
   $N\equiv2\bmod$ small primes), where sampled $\mathscr L/W$ is
   largest [PROVED-finite].
7. **Dualisation honesty:** exact steps labelled exact with full
   spectrum/moduli; every truncation error included in $E$ and
   bounded one-sidedly; no $\mathcal M_j\approx L(1/2)^{-1}$,
   $\mu_{\le z_0}\approx\mu$, or positivity claim for non-Hecke
   coefficients.

## 4. Compute check — dual formulas vs $\mathscr L$, even $N\le2000$ [PROVED-finite]

Three exact duals, each verified against direct $\mathscr L=S-G$ for
all $999$ even $N$, $4\le N\le2000$ (Python, exact integer arithmetic
for A/B; $z=\lfloor N^{1/3}\rfloor$ exact cube root;
$\rho_N(m)=1$ iff no prime $\ell\le z$ divides $m$):

- **Dual A (Möbius-square swap).** $\lambda(m)=\sum_{d^2\mid m}
  \mu(m/d^2)$ [PROVED identity, $\zeta(2s)/\zeta(s)$], so
  $\mathscr L=\sum_d\sum_{p\le N/2,\,d^2\mid N-p}\rho_N(N-p)\,
  \mu((N-p)/d^2)$. Note [DERIVABLE]: on rough complements
  $\Omega(m)\le2$, so $\mu(m)=\lambda(m)$ except $m=r^2$
  ($\mu=0,\lambda=+1$); Dual A collapses to
  $\mathscr L=\sum_p\rho_N(N-p)\mu(N-p)+\#\{p:N-p=r^2\}$, the last term
  $O(\sqrt N)=o(W)$ [PROVED]. MIN is thus equivalently a one-sided
  bound on a $\mu$-correlation — Chowla-type, same difficulty.
- **Dual B (sieve-inclusion swap).** $\rho_N(m)=\sum_{e\mid m,\,
  P^+(e)\le z}\mu(e)$ [PROVED identity], so
  $\mathscr L=\sum_{e}\mu(e)\sum_{p\le N/2,\,e\mid N-p}\lambda(N-p)$:
  $\lambda$ survives untouched on the dual side.
- **Dual C (discrete-Fourier dual).** With $Q=4096$,
  $\mathscr L=\frac1Q\sum_{a\bmod Q}\hat A(a)\hat B(a)e(-aN/Q)$,
  $\hat A(a)=\sum_{p\le N/2}e(ap/Q)$,
  $\hat B(a)=\sum_m\rho_N(m)\lambda(m)e(am/Q)$ [PROVED orthogonality;
  $Q>p+m$ range, no wrap-around]. This is the finite avatar of the
  circle-method dual: $a=0$/major arcs carry $M$, the rest is $E$.

Result [PROVED-finite]: **0 mismatches** for $S-G$, Dual A, Dual B
(exact integers) and Dual C (max $|\text{Dual C}-\mathscr L|
=1.54\times10^{-11}$, floating-point roundoff only), over all $999$
even $N\le2000$. Spot values:

| $N$ | $z$ | $\mathscr L$ | $S$ | $G$ | $W(N)$ | $\mathscr L/W$ |
|---|---|---|---|---|---|---|
| 100 | 4 | $-4$ | 2 | 6 | 6.2871 | $-0.63623$ |
| 1000 | 10 | $-15$ | 13 | 28 | 27.9425 | $-0.53682$ |
| 2000 | 12 | $-11$ | 26 | 37 | 46.1571 | $-0.23832$ |

(Small-$N$ $\mathscr L/W$ is far below the $-0.20257$ limit, as the
$-0.709/\log N$ drift predicts qualitatively [HEURISTIC].) The check
confirms the identities, hence §3.4 applies to them with full force:
each dual *equals* $\mathscr L$, so bounding any of them one-sidedly
at constant strength is EQUIVALENT-TO-MIN, and in each the parity
coefficient ($\mu$, $\lambda$, $\rho_N\lambda$) is still present on
the dual side. Exactness is verified; cancellation is not created.

## 5. Synthesis

Stage 5: $M=-C_2(1-\ln2)W$ is derived — common singular series
$\mathfrak S(N)=2C_2\prod_{\ell\mid N}(\ell-1)/(\ell-2)$, $G$ density
integral $C_2W$, $S$ density integral $C_2\ln2\,W$ with
$\ln2=\int_{1/3}^{1/2}du/(u(1-u))$ — as HEURISTIC pointwise and PROVED
averaged/almost-all. The one-sided error bound
$E\le(1-\delta)C_2(1-\ln2)W$ uniform is EQUIVALENT-TO-MIN exactly
[PROVED], so the decomposition reformulates but does not weaken the
target. Stage 6: every candidate route is proved-wrong-quantifier,
PROVED-incapable, CONDITIONAL on stronger open input, CIRCULAR if
unlabelled, or EQUIVALENT-TO-MIN with its estimate OPEN; the live
non-circular gaps are spectral factor $14.04$, $\mu_4$ full power
$x^{1+\eta}$, FI(B) for this sequence. Stage 4: sign is lost at
thirteen identified locations, each costing at least the margin;
Type-I ceiling $A\le2C_2\ln2=0.9152$ with countermodel
$\mathscr L'/W=+0.9152$ blocks every $c>0$; exact dualisation
preserves value, countermodel, and difficulty [PROVED], verified
numerically for three concrete duals to $N=2000$ with zero
mismatches [PROVED-finite]. Quantitative gap: provable
$\mathscr L/W\le+2.6406$, spectral error room $2.8432W$, needed
$-cW$, heuristic $-0.20257W$.

**Minimal missing lemma, weakest form** [OPEN, parity-sensitive,
uniform, one-sided]: $E(N)\le(1-\delta)C_2(1-\ln2)W(N)$ for some
$\delta>0$ and all large even $N$ — equivalently MIN itself. A proof
must pass the twist test (§3.6.3): name the input false in the
countermodel. Nothing in this audit is that proof, and nothing here
is labelled as if it were. **MIN, separation, and Goldbach remain
unproved.**

## Sources

Internal: `minimum-theorem.md`, `liouville-limit.md`,
`liouville-limit-heuristic-averaged.md`,
`liouville-limit-obstruction-spectral.md`,
`liouville-limit-transformations.md`, `objective-attempt.md`
(+ engine files cited therein), `liouville-dispersion.md`,
`separation-attempt.md`. Compute: Python check §4 (script logic
stated in full; $999$ even $N\le2000$, exact integer duals A/B,
$Q=4096$ Fourier dual C). External (as cited in prior DYAS files):
Tao, parity problem,
https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ ;
Pintz exceptional set, https://arxiv.org/abs/1804.09084 ;
Motohashi generalisation (Blomer–Humphries–Khan–Milinovich),
https://arxiv.org/pdf/1902.07042 ; spectral reciprocity
(Blomer–Khan), https://arxiv.org/pdf/1706.01245 ; Chowla averaged
(Matomäki–Radziwiłł–Tao), https://arxiv.org/abs/1503.05121 .
