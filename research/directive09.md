# DYAS — Directive 09: Restricted Type-II Problem

Commissioned 14 Dec 2026. Companion files:
`directive09-A-coefficients.md` (exact dictionary, 1,174 lines),
`directive09-B-falsification-literature.md` (countermodels, compute,
literature), `directive09-C-theorem-lean.md` (narrowest statement,
constants), `directive09_compute.py`, `directive09-data.json`,
Lean `lean/DyasResearch/Directive09.lean`.

**Frozen status preserved.** $\mathscr L(N)=S(N)-G(N)$ exact.
MIN ($\mathscr L(N)\le-cW(N)$, fixed $c>0$, every large even $N$)
OPEN. Main/tail decomposition and conditional implication available.
Fixed-$N$ parity-breaking estimate OPEN. BIL-MAIN false in the
parity-twist countermodel. BIL-TAIL twist-compatible, insufficient
alone. Arbitrary divisor-bounded Type-II weights do not satisfy the
desired statement. No unconditional parity-sensitive theorem, MIN,
or Goldbach proof established. Labels: PROVED / DERIVABLE /
CONDITIONAL / HEURISTIC / NUMERICAL / OPEN / FALSE / CIRCULAR /
EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND.

## G (stated first). Final verdict

**OPEN: No decisive proof or counterexample has been found.**

The conditional implication (restricted estimate $\Rightarrow$ MIN
with constants) is PROVED and kernel-checked. The restricted
estimate itself is neither proved nor falsified for the literal
coefficients. It is not REDUCED in parity content: read exactly, the
restrictions pin the literal coefficient and prime indicator, so the
narrowest sufficient statement's main clause *is* BIL-MAIN,
EQUIVALENT-TO-MIN modulo a one-sided aggregate tail clause. Read
structurally, the same restrictions do not exclude the parity twist
(§D dichotomy, proved logic). The only exit is a named
parity-sensitive sixth input — FI(B), Harman Type-II, or dispersion
with the actual signed weights at fixed $N$ — all OPEN. Optimising
for truth, not a positive report: the exact arithmetic structure, as
far as every test in this directive can determine, does not by
itself force the sign; what is missing is precisely a fixed-$N$
parity-sensitive cancellation input false in the twist.

## A. Exact coefficient reconstruction

Full dictionary in `directive09-A-coefficients.md`; essentials here.
$N$ even, $z=\lfloor N^{1/3}\rfloor$, $B_0=2^J\le\sqrt N<2^{J+1}$
(Directive 04/05/06 convention, used for $D$; Directive 08's
crossing-block convention differs by one boundary block and is
flagged wherever it matters),
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$.

Original expansion [PROVED, prior DYAS, re-derived in A]:
$\rho_N(m)=\mathbf 1[P^-(m)>z]=\sum_{d\mid m,\,P^+(d)\le z}\mu(d)$,
$\lambda(m)=\sum_{a^2b=m}\mu(b)$ (unique nonzero term),
$\mathscr L=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S-G$.
In $(a,b,d)$ coordinates $d\mid a^2b$; gcd collapse
$d_1=\gcd(d,b)$, $d=d_1d_2$, $b=d_1b'$; sign collapse
$\mu(b)\mu(d)=\mu(b')\mu(d_2)$; exact $d_2$-summation gives coverage
$P_z(a)\subseteq P(d_1b')$, sign isolated in $\mu(b')$.
$\alpha_{a,d_1}^{(b')}$ is defined in text and Lean (`alphaCoeff`):
unsigned, $b'$-dependent through $(d_1,b')=1$ and the interval,
non-separable; $a=1$ form
$\alpha_{1,d_1}^{(b')}=\mathbf 1[d_1\ z\text{-smooth squarefree},
(d_1,b')=1,\ N/2\le b'd_1\le N-2]$.
$a>1$ removal is global only: $E_{\rm square}=O(\sqrt N)=o(W)$ after
main+tail grouping; per-block removal is false.

$$S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'},\quad
A_{b'}=\#\{d_1:\alpha_{1,d_1}^{(b')}=1,\ N-b'd_1\ {\rm prime}\}.$$

Grouping by $m=b'd_1=N-q$ via the bijection $u\mid s$,
$u\le B_0/t$ ($m=st$, $s$ $z$-smooth part, $t$ $z$-rough part)
[PROVED]: $S_{\rm main}=\sum_{q\le N/2\ {\rm prime}}c_{\rm main}(N-q)$,
$c_{\rm main}(m)=\mu(t)M_s(B_0/t)$ for squarefree $m$, $0$ otherwise,
$M_s(T)=\sum_{u\mid s,\,u\le T}\mu(u)$. Support: $t=1$ or $t=r$ prime,
$z<r\le B_0$; rough composite $t$ and $t>B_0$ contribute $0$; the
Goldbach/semiprime mass sits in the tail. $D:=P-E=R-T_1=-S_{\rm main}$
with $P$ the $M_s=1$, $t=r$ count, $E$ the remainder, $R,T_1$ the
$t=r$/$t=1$ signed parts with signs as in A. Signs, multiplicities,
boundaries audited in A: $q=2$, $q=N/2$ (term always $c=0$ in
compute), prime factor exactly $z$ belongs to $s$, $r=B_0$ vacuous,
overlap band $mt\le B_0^2$ where involution $u\leftrightarrow s/u$
pairs main with main at sign ratio $\mu(s)$ (correction to any
main↔tail claim). $M_s$ depends only on
$s_T=\prod_{p\mid s,p\le T}p$; $M=1\not\iff s_T=1$
($M_{105}(35)=1$); $M$ takes both signs, no pointwise sign theorem;
finite Dirichlet polynomial, no literal pole.

Gcd/diagonal [PROVED]: $\gcd(m,N)\in\{1,q\}$; $(d_1b',N)=1$ is false
($N=2p$ diagonal, $N=10$); diagonal $O(\omega(N))$ in $\mathscr L$,
$O(\omega(N)\tau(N))$ in $D$, removable at $o(W)$; BV main term iff
$(N,d)=1$, coprime main term overcounts $\Theta(N/\log N)$ on gcd
exceptions. Correction flagged in A: "$q>z$ except diagonal" is
false for $D$ (counterexample $N=15032$, $m=15015$, $q=17\le z=24$,
$q\nmid N$, $d(m)=-2$); small-$q$ total is $o(W)$ by counting.
No simplified multiplicative skeleton is substituted anywhere; the
Directive 08 skeleton factorisation is analytic-free and does not
apply to the literal kernel.

## B. Structural properties

Each property classified; full ledger in A.

1. **Arithmetic dependence** (smooth/rough factorisation of $b'd_1$):
   exact identity (support $t\in\{1,r\}$, $s$ $z$-smooth squarefree);
   proved estimates for local conditions ($m$ odd,
   $m\not\equiv N\bmod\ell$, singular factor in $W$). Exploitable
   beyond divisor bound only as Type-I/local data — twist-blind.
2. **Truncation dependence** ($M_s(B_0/t)$): exact identities
   (recursion, Perron form, $F_T$ convolution, $F_\infty\equiv1$);
   proved: no pointwise sign, $M=1\not\iff s_T=1$; numerical:
   distribution at $10^7$ ($M=1$: 17,891; $0$: 5,294; $-1$: 376 in
   $t=r$ part). Mean of $M_s$ against prime complement at fixed $N$:
   conjecture/open, equivalent-strength (see §D circularity).
3. **Prime-complement dependence** ($N-b'd_1=q$ prime): exact
   reflection; proved local conditions; Vaughan structure of
   $\Lambda(q)$ exists but reintroduces Heath–Brown overshoot
   (prior DYAS). Fixed-$N$ cancellation from reflection: open.
4. **GCD dependence**: exact isolation proved; diagonal retained,
   $o(W)$; BV dichotomy exact. Necessary bookkeeping, no sign.
5. **Scale dependence** ($t=1$ vs $t=r$ grouping): exact partition;
   numerical/heuristic bin-wise cancellation in
   $\vartheta=\log b'/\log N$; unsigned mass grows
   ($\asymp W\sqrt{\log N}$ heuristic main, $\Theta(W\log N)$ tail
   blocks); $P/W,E/W\sim0.4407\log\log N$ cancelling to $0.2025725$
   [HEURISTIC, Directive 05; fixed $p_0>e_0$ heuristically FALSE,
   quotable $p_0=0$]. Binwise signed bounds: either heuristically
   false at useful constants or signless.

No property is both proved and parity-sensitive at fixed $N$.
That sentence is the directive's central finding.

## C. Restricted Type-II theorem (narrowest viable)

Full quantification in `directive09-C-theorem-lean.md`. With
$\kappa_N(b',d_1)=\mu(b')\mathbf 1[b',d_1\text{ odd},\
d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\ N/2\le b'd_1\le N-2]$
(sign on $b'$ only, $d_1$ unsigned, no $a>1$, prime condition
separate, diagonal included, odd restriction differs by $O(\tau(N))$):

> **(R09)** $\exists$ fixed $\eta,\tau$, $\tau<\eta$, and $N_0$ such
> that for **every** even $N\ge N_0$:
> $S_{\rm main}^{\rm odd}(N)=\sum_{1\le b'\le B_0}\sum_{d_1}
> \kappa_N(b',d_1)\mathbf 1[N-b'd_1\text{ prime}]\le-\eta W(N)$ and
> $S_{\rm tail}^{\rm odd}(N)=\sum_{B_0<b'\le N}\sum_{d_1}
> \kappa_N(b',d_1)\mathbf 1[N-b'd_1\text{ prime}]\le\tau W(N)$.

One-sided, aggregate, no absolute value, per-block bound, asymptotic,
or main term; $\eta,\tau,N_0$ independent of $N,\omega(N),c_B=B_0/\sqrt N$;
weakest constant condition exactly $\tau<\eta$ (heuristic regime
$\eta\to0.2025725$, $\tau\to0^+$). **Relation:** main clause *is*
BIL-MAIN (no weakening); tail clause replaces BIL-TAIL by its strictly
weaker one-sided aggregate consequence (BIL-TAIL $\Rightarrow$ R09
with $\tau=\delta/(2\ln2)+o(1)$; converse false abstractly). R09 is
strictly weaker than BIL-MAIN+BIL-TAIL as a pair, strictly stronger
than MIN (MIN $\not\Rightarrow$ R09, abstract counterexample
kernel-checked), EQUIVALENT-TO-MIN modulo the tail clause.
Independently meaningful and falsifiable as stated; circular only if
$\eta-\tau$ shrinks with $N$ or a main term is defined from the sums.
Failed narrowings audited in C: band-only $\alpha\in[1/3,1/2]$,
cutoff $\theta\ne1/2$, $P/E$ split, averaged $N$, arbitrary
coefficients, single total bound (= MIN restated).

Implication [PROVED]: R09 + decomposition
$\mathscr L=S_{\rm main}^{\rm odd}+S_{\rm tail}^{\rm odd}+{\rm err}$,
$|{\rm err}|\le\varepsilon W$ eventually, gives
$\mathscr L\le-(\eta-\tau-\varepsilon)W$: MIN and quantitative
Goldbach with any $c<\eta-\tau$ eventually (e.g.
$\eta=0.10,\tau=0.05\Rightarrow c<0.05$; heuristic ceiling
$c<0.2025725$).

## D. Falsification results

Full programme in `directive09-B-falsification-literature.md`.

**Dichotomy [PROVED logic].** The five restrictions read structurally
do not exclude the parity twist; read exactly they pin the literal
coefficient/prime indicator, so the restricted theorem is BIL-MAIN
itself. No intermediate reading was found that is both provable by
known inputs and sufficient.

**Parity twist reproduced.** Type-I data at any level $\theta\le1$
(including BV/EH/GEH) is compatible with $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=+0.9152=2C_2\ln2$ [PROVED abstract; literal
$(1+\lambda(m))a_m$ twist HEURISTIC, open Chowla]. Preserves: support
shape, $c_{\rm main}$/$M_s$ literally, Type-I densities, gcd
diagonal, scale grouping, tail smallness. Violates: pointwise
primality/$G'$ as Goldbach count, $\lambda$-correlation sign, FI(B).
The twist changes only $\langle c_{\rm main},a\rangle$; no restriction
on $c$ alone or Type-I $a$ alone excludes it. This answers the
directive's question directly: the literal property violated is the
prime-complement correlation itself, which is the conclusion's
content, not an independently usable hypothesis.

**Each restriction in isolation falsified** for structural classes
[PROVED]: zero/negation pairs (support, truncation form),
$\varepsilon=-\mu$, $\mathbf 1$, $N$-dependent $\varepsilon$ inside
$M_s$, $c\equiv-1$ giving $D\sim-N/(2\log N)$ (prime-complement,
gcd), grouping-as-partition with binwise bounds false or signless.

**New countermodels:** $t$-class flip $D\mapsto-R-T_1$, $t=r$ deletion
$D\mapsto-T_1$, character/pretentious twists
$\varepsilon_u=\mu(u)\chi(u),\mu(u)u^{it}$ inside $M_s$, generic
$\beta=\lambda$ conspiracy, diagonal/boundary loading if boundedness
or $N$-independence dropped, cutoff displacement. Completeness:
every countermodel relaxes $\ge1$ exact coordinate; each
single-coordinate relaxation has an adversary. Collectively the exact
restrictions exclude all countermodels only by restating BIL-MAIN.

**Circularity audit.** Support/gcd/grouping/$M_s$-exact: identities,
insufficient. $M_s$-mean vs prime complement, binwise cancellation,
cutoff stability, unlabelled FI(B): EQUIVALENT-TO-MIN/CIRCULAR.
POS $p_0>e_0$: heuristically false (Directive 05). Averaged inputs
break the twist, wrong quantifier; average $\not\Rightarrow$ uniform,
positive density $\not\Rightarrow$ uniform.

**Compute [NUMERICAL only].** $D=R-T_1=-S_{\rm main}=P-E$ exact for
all even $8\le N\le20000$ (9,997 values); direct $(b',d_1)$
enumeration agrees $N\le2000$; $\gcd(m,N)\in\{1,q\}$ zero violations;
diagonal max 5 terms, $|c|\le4$ per $N$; $D/W\in[0,0.3716]$, 371
zeros, $D<0$ never; $N\ge10000$ min $D/W=0.00437$ at $N=10010$. No
uniform $\eta$ readable from finite data; a numerical trend is not
an asymptotic.

## E. Literature gap analysis

Exact theorem/hypotheses/conclusion/gap per result, sources cited in B.
Summary: BV/Siegel–Walfisz/Type-I twist-blind at any level; quotient
weight $\alpha((N-p)/b')$ at residue $N\bmod b'$ is the obstruction,
not modulus exponent. Chen $p+P_2$ parity-ambiguous ($\Omega\le2$
there, $\Omega\ge3$ in $P$ here). Harman sieve is bookkeeping around
the missing Type-II input; signed discarding net-negative at every
$\alpha$. Friedlander–Iwaniec asymptotic sieve Theorem 1 assumes
(R)+(B) as hypotheses for $\gamma(n)=\sum_{d\mid n,d\le C}\mu(d)$;
(B) is proved only via $a^2+b^4$ norm-form/Jacobi structure, absent
here (no norm form, no Jacobi symbol, $a^2$ character artefactual);
quoting FI(B) as known for this sequence is circular, an FI-style
axiom is not a proof. Dispersion BFI $4/7$, Maynard $3/5$, Lichtman
$66/107$ require (triply) well-factorable weights and fixed residue;
here weights are $\rho\mu$-type at growing residue $a=N$.
Motohashi is divisor/Hecke, no $\lambda$ identity. Reflected-prime
almost-all results and Tao–Teräväinen/Lichtman–Tao averaged
Chowla/HL–Chowla: wrong quantifier (shift/scale average, reflection,
nonzero main term). Bilinear Möbius and truncated-Möbius results
either average over shifts/moduli or assume the cancellation at
issue. Precise missing step, unchanged: a fixed-$N$, parity-sensitive
bilinear estimate for $\mu(b')$ against the unsigned smooth-squarefree
cofactor with prime complement, false in the twist.

## F. Lean status

New module `lean/DyasResearch/Directive09.lean` (195 lines), imported
in library root `lean/DyasResearch.lean` following the recent-module
pattern; `Index.lean` untouched, existing interfaces preserved
(`alphaCoeff`, `BilMain`, `MinStatement`, `Identities`). Coefficient
definition (`coeff09`, `term09`) separate from estimate
(`RestrictedEstimate09`, OPEN hypothesis, never axiomatised as
theorem). Proved: `main_add_tail_le_of_restricted`,
`bilMain_of_restricted`, `restricted_of_bilMain_absTail`,
`min_of_restricted` ($c=\eta-\tau-\varepsilon$),
`quantitative_of_restricted`, `min_not_implies_restricted_example`,
diagonal finite check ($N=10,b'=5,d_1=1\mapsto-1$). Decomposition
supplied as explicit hypothesis; no `term09 = termA1` claimed.
$D,R,T_1,P,E,c_{\rm main},t$-split remain text-proved, absent from
Lean (flagged in A). Build: `lake build` clean, 42 jobs; all new
theorems depend only on `[propext, Classical.choice, Quot.sound]` or
subsets; no `sorry`/`admit`/`native_decide`, no new axioms. A Lean
proof of the conditional implication is not a proof of its analytic
hypothesis.

## Prohibited conclusions — none claimed

Parity problem not solved by skeleton factorisation; average
cancellation does not imply fixed-$N$; positive density does not
imply uniform; numerical trend does not establish asymptotic;
restricted estimate does not follow from divisor bounds; MIN and
Goldbach not proved.

## Answer to the central question

Can the exact arithmetic structure force a fixed-$N$ negative
contribution of order $W(N)$ surviving adversarial countermodels
without assuming the conclusion? **Not by any mechanism found.**
Every exact structural property is either twist-compatible or, read
exactly, restates BIL-MAIN. The additional mathematical information
missing is a single named thing: a parity-sensitive bilinear input
(FI(B)/Harman Type-II/dispersion with actual signed weights) at fixed
$N$, residue $N$, for these coefficients — OPEN, and equivalent in
aggregate to MIN modulo the tail. Verdict: **OPEN**.
