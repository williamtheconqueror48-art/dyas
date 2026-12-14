# DYAS Directive 09, Workstream 2 — falsification + literature

Inputs read: `directive08-bivariate-C.md`, `directive05-pos.md`,
`directive06-missionB.md`, `directive06-missionC.md`,
`parity-duality.md` (with `parity-duality-audit.md` §§3.2–3.6 for the
countermodel constants), `minimum-theorem.md`,
`bilinear-main-structure.md`. Compute: `directive09_compute.py`,
output `directive09-data.json` (§7).

**Goldbach is NOT proved. MIN is NOT proved. BIL-MAIN/BIL-TAIL are
NOT proved. Separation is NOT proved.** Labels: PROVED / PROVED lit. /
DERIVABLE / CONDITIONAL / HEURISTIC / MODEL / OPEN / FALSE /
CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND. "PROVED abstract"
means proved for an explicitly stated axiom class, not for the
literal sequence. No countermodel below disproves BIL-MAIN for the
literal DYAS coefficient; several disprove implications from
structural restrictions alone, which is a different statement.

## Verdict

1. **The five proposed restrictions, read structurally, do not
   collectively exclude the parity twist, and each one in isolation
   admits elementary adversarial sequences violating the sign
   conclusion** [PROVED for the structural classes defined in §1;
   HEURISTIC magnitudes where labelled]. Smooth/rough support,
   $M_s$-truncation *form*, prime-complement *Type-I data*, gcd
   isolation, and scale grouping are all preserved by the twist
   (§2) or by sign-flip/zero/deletion adversaries (§3).
2. **Read exactly, the five restrictions pin the literal coefficient
   and the literal prime indicator, so the "restricted theorem" is
   BIL-MAIN itself** [PROVED logic, §4]: collective exclusion is
   then tautological and supplies no estimate. This is the
   dichotomy every Directive-09 proposal must escape explicitly:
   *structural $\Rightarrow$ twist survives; exact $\Rightarrow$
   EQUIVALENT-TO-MIN.* The only exit is a named parity-sensitive
   estimate false in the countermodel (FI axiom (B) / Harman
   Type-II / dispersion with the actual signed weights, at fixed
   $N$), which is OPEN (§§5–6, 8).
3. **New countermodels found beyond the standard twist** (§5):
   negation-pair and zero coefficient (proved, unconditional, for
   any negation-closed structural class); $t$-class sign flip
   $D\mapsto -R-T_1$ and $t=r$ deletion $D\mapsto -T_1$
   (HEURISTIC magnitude $\asymp(\log\log N)W$, wrong sign);
   character/pretentious twist $\varepsilon_u=\mu(u)\chi(u)$,
   $\mu(u)u^{it}$ inside $M_s$ (HEURISTIC main term shrunk/rotated
   below any fixed $\eta W$); diagonal/boundary loading if
   divisor-boundedness or $N$-independence is dropped (PROVED,
   elementary); generic-bilinear $\beta=\lambda$ conspiracy
   $\mu(u)\lambda(v)=\lambda(uv)$ (Directive 08 §4.2). None
   touches the literal sequence; each kills a specific weakening.
4. **Literature (§8): no cited theorem resolves the fixed-$N$
   reflected estimate.** BV/Siegel–Walfisz/Type-I are twist-blind
   by the countermodel, at any level $\theta\le1$ including
   EH/GEH [PROVED abstract]. FI axiom (B) is a *hypothesis* in
   Friedlander–Iwaniec's asymptotic sieve, proved only where
   algebraic structure (norm form $a^2+b^4$, Jacobi reciprocity)
   supplies it; quoting (B) for $a^{(N)}_m=\mathbf1[N-m\text{
   prime}]$ as known is CIRCULAR. Dispersion levels
   $4/7,3/5,66/107$ require (triply) well-factorable modulus
   weights and (essentially) fixed residue; DYAS weights grouped
   by modulus are $\rho(q)\mu(q)$-type with residue $a=N$.
   Chen gives $p+P_2$, i.e. exactly the parity-ambiguous
   conclusion. Averaged Chowla/Hardy–Littlewood–Chowla
   (Tao–Teräväinen, Lichtman–Tao) average over shifts/scales;
   DYAS needs every even $N$, reflection form, nonzero main term.
5. **Compute (§7):** $D=R-T_1=-S_{\rm main}=P-E$ verified exactly
   for all even $8\le N\le20000$, direct $(b',d_1)$ enumeration
   agreeing for $N\le2000$, gcd classification
   $\gcd(m,N)\in\{1,q\}$ with zero violations, diagonal and
   boundary terms recorded. Numerical only; $D/W$ ranges
   $0$–$0.372$ on the range with $371$ zeros, so even the finite
   data warn against reading a uniform $\eta$ off small $N$.

## 1. Objects, conclusion, and the two readings of each restriction

Notation (Directive 05/06 convention, under which
$D=R-T_1=-S_{\rm main}=P-E$ is stated; Directive 08's $S_{\rm main}$
additionally includes the dyadic block crossing $\sqrt N$ — the
conventions differ by one boundary block and must not be mixed):
$N$ even, $z=\lfloor N^{1/3}\rfloor$, $B_0=2^J\le\sqrt N<2^{J+1}$,
$W(N)=N\log^{-2}N\prod_{\rm odd\ \ell\mid N}(\ell-1)/(\ell-2)$,
$\mathscr L=S-G$, $R_{\rm rough}=G+S$ (written $R$ below only in
$R-T_1$; context disambiguates),

$$S_{\rm main}=\sum_{b'\le B_0}\mu(b')A_{b'},\quad
A_{b'}=\#\{d_1\ z\text{-smooth sqfree},\ (d_1,b')=1,\
N/2\le b'd_1\le N-2,\ N-b'd_1\text{ prime}\}.$$

Grouping $m=b'd_1=N-q=st$ ($s$ $z$-smooth part, $t$ $z$-rough
part), $m$ squarefree, $c_{\rm main}(m)=\mu(t)M_s(B_0/t)$,
$M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$, nonzero only for $t=1$ or
$t=r$ prime, $z<r\le B_0$ [PROVED, Directive 05 §1]. Then

$$D:=P-E=-S_{\rm main}=R-T_1,\qquad
R=\sum_{t=r}M_s(B_0/r),\quad T_1=\sum_{t=1}M_m(B_0),$$

$P=\#\{t=r,\ P^-(s)>B_0/r\}\ge0$, $E=S_{\rm main}+P$ [PROVED,
Directive 06 Mission B §1]. Heuristically
$D/W\to C_2(1-\ln2)=0.2025725$, while $P/W,E/W$ and $R/W,T_1/W$
each grow like $a\log\log N$,
$a=2C_2e^{-\gamma}\rho(3/2)\approx0.4407$ for $P,E$, cancelling in
the difference [HEURISTIC, Directive 05 §2]. The conclusion under
test is

$$\text{(CONC)}\qquad D(N)\ge\eta W(N)\ \text{for all large even }N,
\ \text{some fixed }\eta>0,$$

i.e. BIL-MAIN; with BIL-TAIL it implies MIN with
$c=\eta-\delta/(2\ln2)-o(1)$ [PROVED implication, Directive 08 §8].

The five proposed restrictions, each in a *structural* reading
(a property a class of sequences can share) and an *exact* reading
(the literal definition). Falsification targets the structural
reading; §4 handles the exact reading.

- **(R1) Smooth/rough structure.** Structural: coefficient
  $c(m)$ supported on squarefree $m\in[N/2,N-2]$ with at most one
  prime factor $>z$, that factor $\le B_0$ ($t=1$ or $t=r$);
  $|c|$ divisor-bounded. Exact: $c=c_{\rm main}$.
- **(R2) $M_s$ truncation form.** Structural:
  $c(m)=\mu(t)\sum_{u\mid s,u\le B_0/t}\varepsilon_u$ for some
  bounded coefficients $\varepsilon_u$ (possibly with
  normalisations to be specified: $\varepsilon_1$, multiplicativity,
  prime values, $N$-independence). Exact: $\varepsilon_u=\mu(u)$.
- **(R3) Prime-complement.** Structural: the $m$-sum is weighted
  by a sequence $a_m\ge0$ whose Type-I congruence sums
  $\sum_{d\mid m}a_m$ ($d\le N^\theta$) match the prime-complement
  densities, with nonnegativity and split identities. Exact:
  $a_m=\mathbf1[N-m\text{ prime},\ N/2\le m\le N-2]$.
- **(R4) Gcd isolation.** Terms with $\gcd(m,N)>1$ are diagonal:
  $\gcd(m,N)=q$ with $q=N-m$ prime dividing $N$, grouped
  contribution $O(\omega(N))$ for bounded $c$; coprime main term
  $N/(2\varphi(d)\log N)$ applies iff $(d,N)=1$ [PROVED,
  Directive 08 §6.1].
- **(R5) Scale grouping.** $D$ is grouped by
  $\alpha=\log b'/\log N$ (or dyadic $B$, or $\kappa=\log(B_0/r)/
  \log z$), with smooth $b'$ only for $\alpha<1/3$ and
  smooth/rough cancellation for $\alpha\in[1/3,1/2]$
  [PROVED algebra, Directive 06 Mission B §2]; bin masses may be
  bounded in absolute value.

A restriction "in isolation" below means: sequences satisfying
that one structural property (plus boundedness where stated), with
the other coordinates free. The point is not that these
adversaries are plausible DYAS coefficients — it is that a proof
using only that restriction proves (CONC) for them too, where it
is false.

## 2. The parity-twist countermodel, reproduced precisely

### 2.1 Statement

Type-I data — congruence sums $\sum_{d\mid m}a_m$ for
$d\le N^\theta$, any $\theta\le1$, including BV/EH/GEH remainder
inputs, nonnegativity, and the split identities
$R_{\rm rough}=G+S$, $\mathscr L=S-G$ — are compatible with

$$G'=0,\qquad S'=R'_{\rm rough}=0.9152\,W,\qquad
\mathscr L'/W=+0.9152=2C_2\ln2,$$

and with the opposite twist $\mathscr L'/W=-1.3203=-2C_2$; i.e.
Type-I data at any level $\theta\le1$ are compatible with
$\mathscr L/W\in[-1.3203,\,+0.9152]$ [PROVED abstract,
`parity-duality-audit.md` §§3.2–3.3]. The constant is the linear
sieve ceiling: $A(\theta)=2C_2\ln(3\theta-1)/\theta$ for
$\theta>2/3$, $0$ for $\theta\le2/3$, maximised at $\theta=1$ by
$A(1)=2C_2\ln2$ [PROVED sieve formula]. In $D$-coordinates the
twist has $D'\approx-0.9152W$ (main-range mass $+0.9152W$ in
$S_{\rm main}'$, tail density $\approx0$ in both models
[HEURISTIC]), violating (CONC) for every $\eta>0$, and violating
MIN/QG/separation/BL1($\eta>1$) simultaneously.

Status split, load-bearing: the countermodel is **proved for the
abstract axiom class**. The literal twist $(1+\lambda(m))a_m$
matching actual remainders at fixed $N$ is itself an open
Chowla-type correlation [HEURISTIC]; it is *not* shown that
GRH/EH $\not\Rightarrow$ MIN as material implication. What is
proved is the deduction statement: any proof of (CONC) from
inputs satisfied by the countermodel proves it there, where it is
false [PROVED logic]. Selberg's classical form: $a_n=(1+\lambda
(n))/2$ satisfies the sieve remainder axiom (R) at level
$D=x^{1-\varepsilon}$ and fails FI axiom (B) [PROVED lit.,
Friedlander–Iwaniec 1998, p. 1045; §8.4].

### 2.2 Which literal DYAS properties the twist preserves / violates

| property | twist status |
|---|---|
| (R1) support shape: rough $m$, semiprime window $r\in(z,\sqrt N]$, $\alpha\in[1/3,1/2]$ mass location | **preserved** (all mass put on even-$\Omega$ rough $m$ in the same window) |
| (R2) $c_{\rm main}$ itself, incl. $M_s(B_0/t)$ values, truncation, $F_T=A_z^{\rm odd}U_T$, $F_\infty\equiv1$ | **preserved literally** — the twist changes the *joint correlation* of $c_{\rm main}$ with $a_m$, not $c_{\rm main}$ |
| (R3-structural) Type-I congruence densities/remainders, nonnegativity, split identities, singular series $\mathfrak S(N)$ and $W$ normalisation | **preserved** by construction [PROVED abstract] |
| (R4) gcd diagonal $O(\omega(N))$, coprime main term iff $(d,N)=1$ | **preserved** (can be imposed; diagonal is $o(W)$ in both models) |
| (R5) scale grouping, dyadic bins, unsigned bin masses, BIL-TAIL heuristic smallness | **preserved** [HEURISTIC for tail; grouping is a partition identity] |
| (R3-exact) $a_m=\mathbf1[N-m\text{ prime}]$ pointwise; $G'$ = actual Goldbach count | **violated**: $G'=0$; $a'_m$ is $0/2$-weighted or abstract, not a prime indicator |
| sign of $\lambda(m)$ correlation; $\mu(b')$ signed bilinear evaluation; FI (B) for $a^{(N)}$ | **violated** — this is the parity content; (B) fails for Selberg's example [PROVED lit.] |
| multiplicativity/Euler product of literal kernel $\mu(b')\alpha^{(b')}_{1,d_1}\mathbf1_{\rm prime}(N-d_1b')$ | **violated / absent**: literal kernel already has no Euler product (Directive 08-A: $N=10$, $c(5,1)=c(7,1)=-1$, $c(35,1)=0$); twist does not restore one |
| averaged sign (AVG-MAIN mean $-c_0$) | **violated if twist is coherent in $N$**; per-$N$ independent twists violate the global AP inputs (Siegel–Walfisz, MAJ-C local factor $\mu(q)/\phi(q)$) that averaged proofs use [Directive 06 Mission C §6]. Averaging is a genuine exit from the twist, at the cost of the quantifier |

Conclusion of the audit: **no restriction on $c_{\rm main}$ alone
(R1, R2, R5) and no Type-I property of $a_m$ alone (R3-structural,
R4) can exclude the twist**, because the twist keeps $c_{\rm main}$
literal and changes only $\langle c_{\rm main},a\rangle$. A valid
proof must name a joint input false in the countermodel.

## 3. Adversarial sequences: each restriction in isolation

Throughout, $D(c,a)=\sum_m c(m)a_m$ over $m\in[N/2,N-2]$,
$a_m=\mathbf1[N-m\text{ prime}]$ literal unless stated.

**(R1) alone — FALSE as an implication [PROVED].**
$c\equiv0$ satisfies support and boundedness, $D=0<\eta W$.
$c=-d$ where $d(m)$ is the literal $D$-coefficient
($d=-c_{\rm main}$) satisfies (R1) and $D(c,a)=-D$; the pair
$\{d,-d\}$ shows no negation-closed support class admits a
uniform $\eta>0$ lower bound, unconditionally, whatever the sign
of literal $D$ [PROVED]. Magnitude version [HEURISTIC]:
$c=-\mathbf1[t=r,\ P^-(s)>B_0/r]$ gives $D=-P$,
$P/W\sim a\log\log N\to\infty$ heuristically, but a fixed-$N$
lower bound $P\ge p_0W$ is Chen-type and OPEN (Directive 05);
the proved falsification is the zero/negation pair, the
$\log\log$ size is heuristic. Normalisation that would exclude
these (e.g. $c$ has prescribed mean/sign on $t=1$ support) is an
extra hypothesis, not part of (R1).

**(R2) alone — FALSE without pinning $\varepsilon$ [PROVED].**
$\varepsilon\equiv0$ gives $D=0$; $\varepsilon_u=-\mu(u)$ gives
$D\mapsto-D$ exactly (negation pair again);
$\varepsilon_u=\mathbf1$ gives $M_s$ = truncated divisor count
$\ge1$, $c(m)=\mu(t)\cdot(\ge1)$, a different sign pattern whose
$t=r$ part is $\le-P$ [PROVED inequality; total size HEURISTIC].
Fixing $\varepsilon_1=1$ excludes zero/negation but not:
$\varepsilon_u=\mu(u)$ for $u\le K$, $-\mu(u)$ for $u>K$
(scale-local flip, bounded, $\varepsilon_1=1$); nor
$\varepsilon_u=\mu(u)\chi(u)$, $\mu(u)u^{it}$ (§5). Pinning
$\varepsilon$ to $\mu$ requires multiplicativity **and**
$\varepsilon_p=-1$ for every prime $p$ [PROVED: then
$\varepsilon_u=\mu(u)$ on squarefree $u$] — at which point (R2)
is exact, §4. If $\varepsilon$ may depend on $N$, $s$, or $t$,
encode the answer: $\varepsilon$ chosen per $m$ to make
$c(m)=-a_m$ on support gives $D=-\#\{\text{support}\cap
\text{prime complements}\}$; $N$-independence and
$s,t$-independence of $\varepsilon$ are load-bearing quantifiers,
exactly as in Directive 08 §4.3 (T3).

**(R3) alone — FALSE [PROVED].** Prime complement literal, $c$
free bounded: $c\equiv-1$ gives $D=-\pi(N/2)+O(1)\sim
-N/(2\log N)$, exceeding $\eta W$ in absolute value by
$\asymp\log N$ [PROVED, PNT]. $c(m)=-a_m$ ($N$-dependent) gives
the same. So primality of the complement contributes nothing
without coefficient structure; conversely (R3-structural) with
$c=c_{\rm main}$ literal is the twist, §2. The prime condition
only bites jointly with $c$, through the correlation that is
open.

**(R4) alone — FALSE [PROVED].** $c=-1$ off the diagonal, $0$ on
it: gcd isolation holds perfectly, $D\sim-N/(2\log N)$. Gcd
isolation is bookkeeping that removes an $o(W)$ diagonal and
prevents a $\Theta(N/\log N)$ overcount from assigning the
coprime main term to $(d,N)>1$ moduli [PROVED, Directive 08
§6.1]; it carries no sign. Its only falsification-relevant role
is negative: dropping boundedness lets diagonal loading
$c(N-q)=-W$ for $q\mid N$ violate (CONC) with $O(\omega(N))$
terms [PROVED elementary], so divisor-boundedness is
load-bearing for (R4) to mean anything.

**(R5) alone — FALSE [PROVED].** Grouping is a partition: any
$c$ above can be grouped by $\alpha$-bins. Binwise *unsigned*
mass bounds are preserved by negation and by the twist.
Binwise *signed* bounds $|D_{\rm bin}|\le\delta W/\log N$ for all
bins with small $\delta$ are heuristically false on main bins
($D_{\rm bin}\sim f(\alpha)W\ln2/\log N$, $f$ substantial on
$(0,1/2)$ [HEURISTIC, Directive 08 §2.1]) and with large
$\delta$ give $|D|=O(W)$ with no sign. Assuming binwise
cancellation at the needed scale is assuming BIL-MAIN bin by
bin [CIRCULAR if unlabelled, §6]. Cutoff stability
$\sup_\tau|D(\sqrt Ne^{-\tau})-D(\sqrt N)|=o(W)$ uniformly is
likewise a boundary $\alpha=1/2$ Möbius-cancellation statement
of BIL-MAIN strength in aggregate [OPEN, Directive 06 Mission
B §6], not a consequence of grouping.

## 4. Collective exclusion test: the dichotomy

**Claim [PROVED logic].** Let $\mathcal C$ be a class of pairs
$(c,a)$ defined by (R1)–(R5) in any combination of readings.
Exactly one of the following holds.

(i) *Some coordinate is structural in a way that admits an
adversary.* If $\varepsilon$ is not pinned to $\mu$
(multiplicativity + prime values + $N$-independence), §3(R2)/§5
adversaries lie in $\mathcal C$ and violate (CONC) (proved for
zero/negation/$N$-dependent; heuristic magnitude for
character/$t$-flip). If $a$ is only Type-I-constrained, the
twist lies in $\mathcal C$ and violates (CONC) [PROVED
abstract]. If $c$ is only support/scale/gcd-constrained,
§3(R1,R4,R5) adversaries apply.

(ii) *Every coordinate is exact.* Then $\mathcal C=\{(c_{\rm
main},a^{(N)})\}$ (up to $o(W)$ diagonal/boundary conventions),
(CONC) for $\mathcal C$ is BIL-MAIN, and "collective exclusion
of countermodels" is the statement that BIL-MAIN is true —
OPEN, EQUIVALENT-TO-MIN modulo BIL-TAIL. The restrictions have
restated the problem in good coordinates ($D=R-T_1$,
$\alpha$-pairing, $M_s$ truncation visible); they have not
estimated anything.

There is no intermediate reading in which (R1)–(R5) are
simultaneously weaker than the literal definitions and strong
enough to force the sign, *unless* a sixth, parity-sensitive
estimate is added. Candidates for the sixth input, all OPEN at
fixed $N$ for this sequence: FI axiom (B) for $a^{(N)}$; Harman
Type-II in $\alpha\in[1/3,1/2]$ for $a^{(N)}$; dispersion with
weights $\rho(q)\mu(q)$ at residue $a=N$; spectral negative
moment / MISS-SPEC; one-sided minor-arc bound. Each is false in
the twist countermodel (as required) and each is
EQUIVALENT-TO-MIN in aggregate or stronger [prior DYAS audit].
Averaged inputs (AVG-MAIN, VAR-MAIN/MAJ-C, density-one) also
break the twist but change the quantifier: exceptional set
$o(X)$ may contain any specified $N$ [PROVED logic, Directive
06 Mission C §§1,6]. That is a real theorem-shaped exit, not a
uniform one.

## 5. Search for new countermodels satisfying the restrictions

Beyond §2–§3, the following were tested against (R1)–(R5)
structural + normalisations $\varepsilon_1=1$, boundedness,
$N$-independence where stated. "Violates" = $D<\eta W$ for every
fixed $\eta>0$ eventually, at the labelled strength.

1. **$t$-class flip** [HEURISTIC magnitude; algebra PROVED]:
   negate $M_s(B_0/r)$ on $t=r$ only, keep $t=1$ literal.
   Satisfies (R1),(R3-exact),(R4),(R5) and (R2) with
   $\varepsilon$ depending on $t$-class. $D\mapsto -R-T_1$,
   heuristically $\sim-2K_1(\log\log N)W$ ($R,T_1$ share the
   $\log\log$ coefficient $K_1$ [HEURISTIC, Directive 06
   Mission B §1]). Killed only by requiring $\varepsilon$
   independent of $t$ — a quantifier that must be stated.
2. **$t=r$ deletion** [HEURISTIC]: $c=0$ on $t=r$, literal on
   $t=1$; $D=-T_1\sim-K_1(\log\log N)W$. Symmetric deletion
   ($t=1$ deleted, $D=R$) heuristically *satisfies* (CONC)
   with room, but proving $R\ge\eta W$ is itself open
   (Chen-type). Deletion asymmetry = the sign lives in the
   rough class.
3. **Character twist inside $M_s$** [HEURISTIC]:
   $\varepsilon_u=\mu(u)\chi(u)$, $\chi$ nonprincipal mod small
   $q$. Multiplicative, $\varepsilon_1=1$, bounded,
   $N$-independent; violates only $\varepsilon_p=-1$ (gives
   $-\chi(p)$). Heuristic main term is the $\chi$-twisted
   local factor, $o(W)$ by MAJ-C-type character cancellation
   (averaged form DERIVABLE-route, Directive 06 Mission C §5;
   fixed-$N$ form OPEN), hence $<\eta W$. Shows prime-value
   pinning of $\varepsilon$ is essential, not cosmetic.
4. **Pretentious/archimedean twist** [HEURISTIC]:
   $\varepsilon_u=\mu(u)u^{it}$, $t\ne0$ fixed. Same structural
   properties; Mellin localisation (§4 of Mission B) rotates
   the scaling-limit residue, real part can be made
   $<\eta$ (indeed negative for suitable $t$ in the model).
   Excluded only by $t=0$ normalisation / non-pretentiousness
   of $\varepsilon$ relative to $\mu$ — again a hypothesis
   about $\varepsilon$, not a consequence of truncation form.
5. **Generic-bilinear $\lambda$-conspiracy** [HEURISTIC literal;
   PROVED abstract]: $\alpha_u=\mu(u)$, $\beta_v=\lambda(v)$ in
   $T_N(U,V;\alpha,\beta)$ gives $\mu(u)\lambda(v)=\lambda(uv)$
   on support, mean-only main term $\approx0$ but true size
   $c(\alpha)W/\log N$, $c(\alpha)\ne0$ (Directive 08 §4.2).
   Satisfies divisor-boundedness and balanced ranges; violates
   the unsigned-smooth-cofactor requirement. This is why
   "arbitrary coefficients" cannot be the sixth input.
6. **Diagonal/boundary loading** [PROVED, elementary]: if
   $|c|$ unbounded or $c$ $N$-dependent, load $c=-W$ on
   diagonal $m=N-q$, $q\mid N$, or on $m=N/2$ when $N/2$ prime.
   Satisfies (R1) support only if the loaded $m$ is in support
   (choose $N$ accordingly / relax support); violates
   boundedness/$N$-independence. With bounded $c$ these terms
   are $O(\omega(N))$ and $O(1)$ respectively [PROVED; §7
   counts], so boundedness + quantifier order are exactly the
   load-bearing hypotheses.
7. **Cutoff displacement** [HEURISTIC]: $B_0\mapsto z$ gives
   $R=0$, $D=-T_1(z)$ wrong-signed heuristically;
   $B_0\mapsto N$ recovers $-\mathscr L$ up to $a>1$ correction.
   The conclusion is cutoff-sensitive at $\Theta(W)$ for
   $P,E,R,T_1$ separately and only heuristically stable for
   $D$; assuming stability is §6 circularity.
8. **No new literal countermodel exists to be found** without
   disproving BIL-MAIN: any $(c,a)$ satisfying all exact
   readings *is* the literal pair (§4(ii)). The search above
   is therefore complete in the following sense [PROVED
   logic]: every countermodel must relax at least one exact
   coordinate, and §§2–3,5.1–5.7 exhibit a violating adversary
   for each single-coordinate relaxation (support, $\varepsilon$
   pinning, $\varepsilon$ $t$-independence, $a$ exactness,
   boundedness, $N$-independence, cutoff). Joint relaxations
   are a fortiori covered.

## 6. Circularity audit

| proposed restriction / input | assumes cancellation? | status |
|---|---|---|
| (R1) support, (R4) gcd isolation, (R5) grouping as identities | no — exact algebra/bookkeeping | PROVED; insufficient (§3) |
| (R2) $M_s$ form with $\varepsilon=\mu$ | no — identity; content is truncation | PROVED; estimating $\langle c_{\rm main},a\rangle$ is the problem |
| $M_s$ mean against prime complement at fixed $N$, $o(W)$ error | yes — that mean *is* $D$ up to $t$-split | EQUIVALENT-TO-MIN; CIRCULAR if quoted as known |
| $P\ge p_0W$, $E\le e_0W$, $p_0>e_0$ fixed | worse: hypotheses heuristically **false**, $P/W,E/W\sim a\log\log N$, $p_0=0$ quotable | FALSE (heuristic) [Directive 05]; implication (POS)$\Rightarrow$BIL-MAIN PROVED but vacuous |
| $R,T_1$ separately asymptotic, $o(W)$ | yes, stronger than $D$ asymptotic | OPEN; assuming both = assuming conclusion + one side |
| binwise signed bound / cutoff stability $\sup_\tau$ | yes — boundary/bin Möbius cancellation | OPEN, BIL-MAIN strength in aggregate; CIRCULAR unlabelled |
| Type-I densities, BV, Siegel–Walfisz, EH/GEH level | no — proved/conditional inputs | PROVED lit. / CONDITIONAL; twist-blind, insufficient [PROVED abstract] |
| FI axiom (B) / Harman Type-II for $a^{(N)}$ | yes — parity-sensitive estimate itself | OPEN; CIRCULAR if quoted as known; legitimate as labelled hypothesis |
| dispersion at residue $a=N$, weights $\rho\mu$ | yes as stated | inapplicable theorems (fixed residue, well-factorable); OPEN trilinear form |
| AVG-MAIN / VAR-MAIN / DENS-1 | no | CONDITIONAL on US2$'$/MAJ-C$^*$ execution; wrong quantifier for (CONC) |
| existential main term $M_B$ / $M(\alpha,\beta)$ chosen to make error small | yes by definition | CIRCULAR / EQUIVALENT-TO-MIN [Directive 08 §§2.2,4.4] |
| $\varepsilon$ pinned by multiplicativity + $\varepsilon_p=-1$ + $N$-independence | no, but pins literal $\mu$ | exact reading; restatement, §4(ii) |

Rule of thumb [DERIVABLE from §§2–4]: a restriction is
non-circular and useful only if it is *false in the twist* and
*weaker than (CONC)*. (R1)–(R5) structural are true in the
twist; (R1)–(R5) exact are (CONC) restated. Nothing in the
five, as stated, sits in between.

## 7. Computation: identities, gcd, boundary (numerical only)

Script `directive09_compute.py` (exact integer arithmetic;
$B_0\le\sqrt N$ convention), output `directive09-data.json`.
Range: all even $8\le N\le20000$ ($9997$ values); direct
$(b',d_1)$ enumeration cross-check for even $N\le2000$ ($997$
values). **Finite verification only: proves no asymptotic, no
sign for large $N$, neither MIN nor Goldbach.**

- $D=R-T_1=-S_{\rm main}=P-E$ exact for all $9997$ values;
  direct enumeration agrees with the $c_{\rm main}$ sum for all
  $997$ checked values. $M_s$ counterexample asserted:
  $M_s(105,35)=1$ with $s_T=3\cdot5\cdot7$ composite
  (so $M=1\not\Rightarrow s_T=1$), $M_s(15,5)=-1$.
- Gcd: $\gcd(m,N)\in\{1,q\}$ on every prime-complement term,
  **zero violations**; diagonal terms ($q\mid N$) total $29296$
  across the range, max $5$ per $N$, diagonal $c_{\rm main}$
  contribution max $|\cdot|=4$ per $N$ — consistent with
  $O(\omega(N))$ grouped, $o(W)$ [finite check of a PROVED
  bound]. Pair-level diagonal count ($N\le2000$): $53$.
- Boundary: $q=N/2$ prime for $1227$ values, its $c_{\rm main}$
  always $0$ ($m=N/2$ prime $>B_0$ for $N>4$, $t>B_0$)
  [PROVED reason; verified]. $q=2$ term nonzero for $197$
  values. $b'=B_0$ direct contribution always $0$ in range
  because $B_0$ is a power of $2>1$, $\mu(B_0)=0$ [PROVED
  reason] — the boundary content is the *block* crossing
  $\sqrt N$ (Directive 08 convention), not the single term.
  $M_s$ values seen: $-2,-1,0,1,2,3,4$ (counts in JSON; $1$
  dominant, as $s_T=1$ dominates at these sizes).
- Values: $D/W\in[0,\,0.3716]$ on $8\le N\le20000$
  (max at $N=17132$); $D>0$ for $9626$, $D=0$ for $371$,
  $D<0$ for $0$ values. For $N\ge10000$: $D/W\in[0.00437,\,
  0.3716]$, min at $N=10010=2\cdot5\cdot7\cdot11\cdot13$
  (large singular factor in $W$), all $5001$ values $D>0$.
  Samples: $N=10006$: $D=34$, $R=31$, $T_1=-3$, $P=31$,
  $E=-3$, $D/W=0.288$; $N=19998$: $D=36$, $R=38$, $T_1=2$,
  $D/W=0.0787$; $N=100,1000$: $D=R=T_1=P=E=0$ exactly
  (small $B_0$, few/no support terms). Honest reading: sign
  is favourable on this range but $D/W$ is nowhere near a
  proved uniform $\eta$; zeros at $N\le2000$ and the
  $0.00437$ minimum at $N=10010$ show small-$N$/singular-factor
  effects dominate any constant read off finite data.

## 8. Literature: closest results, exact hypotheses, gap to DYAS

DYAS need, for comparison in every row: fixed even $N$ (every
large $N$), reflection $q=N-m$ prime, coefficient
$\mu(b')\times$unsigned $z$-smooth squarefree cofactor,
$(d_1,b')=1$, $b'\le\sqrt N$ main / $b'>\sqrt N$ tail,
sign $D\ge\eta W$ with $W\asymp N/\log^2N$ up to singular factor.

### 8.1 Bombieri–Vinogradov [PROVED lit.]; Siegel–Walfisz [PROVED lit.]; Type-I sieve

BV: for every $A>0$ there is $B(A)$ with
$\sum_{q\le N^{1/2}/\log^BN}\max_{y\le N}\max_{(a,q)=1}
|\psi(y;q,a)-y/\varphi(q)|\ll_A N/\log^AN$.
Siegel–Walfisz: $q\le(\log x)^A$, $(a,q)=1$,
$\psi(x;q,a)=x/\varphi(q)+O(x\exp(-C_A\sqrt{\log x}))$,
ineffective constant. Linear sieve at level $\theta$: lower
function $f(s)=0$ for $s\le2$ (prime detection at BV level
$\theta=1/2$ gives lower constant $0$); DYAS ceiling
$A(\theta)$ in §2.1.
*Gap:* BV allows $a\equiv N\pmod q$ varying with $q$ provided
$(N,q)=1$ (Directive 08 §6.2) — residue is **not** the BV
obstruction. The obstruction is the quotient weight: BV
controls $\sum_d\alpha_d\#\{p\equiv N\ (d)\}$ for arbitrary
$\alpha_d$, $d\le\sqrt N/\log^B$, i.e. one coefficient arbitrary,
the other an interval indicator. DYAS needs $\mu$ on the
quotient $b'$ against a smooth cofactor and prime complement —
a Hardy–Littlewood–Chowla correlation. BV/SW/Type-I are
satisfied by the twist countermodel at any $\theta\le1$;
**they do not resolve (CONC), even conditionally on EH/GEH**
[PROVED abstract]. SW's role in DYAS is major-arc/averaged
(MAJ-C, AVG-MAIN), polylog modulus only.

### 8.2 Chen [PROVED lit.]; Harman sieve [framework; Type-II input is hypothesis]

Chen (1973): every sufficiently large even $N$ is $p+P_2$
($P_2$ prime or semiprime); infinitely many primes $p$ with
$p+2=P_2$. *Gap:* conclusion is exactly $G+S>0$-shaped
(parity-ambiguous); DYAS needs $G-S\ge cW$, the split Chen
cannot see. Quantitatively Chen-type lower bounds feed $P$
only as an OPEN fixed-$N$ lower bound in DYAS coordinates
(Directive 05). Harman: Buchstab-decompose an unsigned count,
evaluate Type-I pieces (congruence sums) and Type-II pieces
$\sum_{uv\in\mathcal A,\,u\sim U,v\sim V}\alpha_u\beta_v$,
$\alpha,\beta$ divisor-bounded, discard the rest by positivity.
*Gap:* Harman is bookkeeping around a Type-II estimate for the
specific sequence; for signed $\mathscr L$ the discarded band
$B(1/4,1/3]$ *is* the main term ($-0.17048W$ heuristic) and
discarding is net-negative at every $\alpha$ [MODEL arithmetic,
Directive 08 §7]. No Harman theorem supplies Type-II for
$a^{(N)}$; assuming it is the sixth input of §4.

### 8.3 Friedlander–Iwaniec asymptotic sieve and $a^2+b^4$ [PROVED lit.; (B) is a hypothesis]

Asymptotic sieve (Annals 148 (1998), 1041–1065), Theorem 1
(compressed core; density hypotheses on $g(d)$ in
$A_d(x)=g(d)A(x)+r_d(x)$ as in the paper): let $a_n\ge0$
(supported on squarefree $n$, removable at cost of stronger
(R)), $A(x)=\sum_{n\le x}a_n$. Assume remainder axiom
(R) $\sum_{d\le D}\mu^2(d)|r_d|\ll A(x)(\log x)^{-2}$ and
bilinear axiom

$$\text{(B)}\quad\sum_m\Bigl|\sum_{\substack{N<n\le2N\\ mn\le x}}
\gamma(n)\mu(mn)a_{mn}\Bigr|\ll A(x)(\log x)^{-2},
\quad \gamma(n)=\sum_{\substack{d\mid n\\ d\le C}}\mu(d),$$

for every $N$ with $\Delta^{-1}\sqrt D<N<\delta^{-1}\sqrt x$,
every $1\le C\le x/D$. Then
$\sum_{p\le x}a_p\log p=HA(x)\{1+O(\log\delta/\log\Delta)\}$
with explicit $H$. Note $\gamma$ is a *specific* truncated-$\mu$
convolution (the literature analogue of $M_s$ truncation),
absolute value only outside the $n$-sum, $M\asymp\sqrt x$ scale.
(B) is **assumed**, and Selberg's $(1+\lambda)/2$ satisfies
(R) at $D=x^{1-\varepsilon}$ while failing (B) [PROVED lit.].
Proved instance: $\sum_{a^2+b^4\le x}\Lambda(a^2+b^4)=
\frac4\pi\kappa x^{3/4}\{1+O(\log\log x/\log x)\}$,
$\kappa=\int_0^1(1-t^4)^{1/2}dt$ (Annals 148 (1998),
945–1040), where (B) is proved via norm form over
$\mathbf Z[i]$, Jacobi-symbol sums, quadratic reciprocity,
large sieve for quadratic characters.
*Gap:* DYAS sequence $a^{(N)}_m$ is defined by the linear
reflection $q=N-m$ prime; no norm form, no Jacobi symbol, the
$a^2$ in $\lambda(m)=\sum_{a^2b=m}\mu(b)$ is artefactual
(Directive 04 §3). (B) for $a^{(N)}$ at fixed $N$ is OPEN and
of MIN strength in aggregate. **FI axiom is not a proof for
DYAS; quoting it as known is CIRCULAR.** It is, however, the
correct *shape* of sixth input (§4), and its $\gamma$
truncation is the closest literature relative of $M_s$.

### 8.4 Dispersion / well-factorable weights: BFI, Maynard, Lichtman [PROVED lit.]

Bombieri–Friedlander–Iwaniec: $\lambda_q$ well-factorable of
level $Q\le x^{4/7-\varepsilon}$, $a$ fixed,
$\sum_{q\le Q,(q,a)=1}\lambda_q(\pi(x;q,a)-\pi(x)/\varphi(q))
\ll_{a,A,\varepsilon}x/\log^Ax$. Maynard: triply well-factorable,
$Q\le x^{3/5-\varepsilon}$ (upper linear-sieve weights
$x^{7/12-\varepsilon}$). Lichtman: triply well-factorable level
$66/107-\varepsilon$ fixed residue; moving-residue form level
$153/256-\delta$ for $|a|<N^{1+\delta}$ (as reported in the
secondary literature checked). Pascadi $5/8$ reported
(preprint/secondary; not relied on here).
*Gap:* three mismatches persist at every level: (i) modulus
weights must be (triply) well-factorable — DYAS weights grouped
by modulus $q=d_1b'$ are $\rho(q)\mu(q)$-type, not
well-factorable [PROVED assessment, prior DYAS]; (ii) residue
$a=N$ grows with $N$ (Lichtman's moving-residue form mitigates
(ii) for triply weights only, not (i) or (iii)); (iii) conclusion
is a weighted average over moduli of prime equidistribution,
not a fixed-$N$ signed correlation sign. Dispersion
(Motohashi/Linnik) is the engine inside these theorems —
Cauchy + Poisson + Kloosterman — and bounding its off-diagonal
absolutely squares the $\mu$ signs away (Directive 04 §5).
Level-raising $\theta$ alone is twist-blind (§2).

### 8.5 Motohashi / spectral reciprocity [PROVED lit., wrong sequence]

Motohashi's identity relates the fourth moment
$\int|\zeta(1/2+it)|^4F(t)dt$ to a spectral cubic moment
$\sum_jL(1/2,\psi_j)^3\check F(t_j)$ (+ holomorphic/Eisenstein);
equivalently shifted convolution $\sum_n\tau(n)\tau(n+h)$
spectrally decomposed. *Gap:* coefficients are divisor/Hecke
eigenvalues; $\mu/\lambda$ are not Hecke eigenvalues,
$\zeta(2s)/\zeta(s)$ is not GL(2), truncated-$\mu$ spectral
coefficients are truncated inverse $L$-values with no pointwise
control, positivity destroyed [PROVED identification, prior
DYAS]. No Motohashi identity for $\lambda$ exists to quote.

### 8.6 Reflected primes / almost-all Goldbach [PROVED lit., wrong quantifier]

Closest reflected-prime results are averaged: mean
$\mathscr L/W\to-c_0$ over even $N$ in dyadic windows and
almost-all asymptotic with exceptional set $O(x/\log^Ax)$
(classical circle-method variance; DYAS AVG-MAIN/VAR-MAIN
templates, Directive 06 Mission C), exceptional set for
$G(N)=0$ of size $<x^{0.72}$ (Pintz, as recorded in prior
DYAS). *Gap:* exceptional set may contain any specified $N$;
(CONC) needs it empty. Moment route: second moment leaves
$\gg\log^2X$ allowed exceptions even at heuristic truth;
uniform via moments needs one-sided fourth moment
$o(1/X)$, OPEN at quasi-RH scaling [prior DYAS].

### 8.7 Structured/truncated Möbius, Chowla/HL–Chowla averaged [PROVED lit., averaged]

Davenport: $\sum_{n\le N}\mu(n)e(\alpha n)\ll_CN\log^{-C}N$
uniformly in $\alpha$ (ineffective). Green–Tao: $\mu$
orthogonal to nilsequences, $\sum_{n\le N}\mu(n)\Psi(\{p(n)\})
\ll N\log^{-C}N$. Tao–Teräväinen: $k$-point Chowla
$\mathbb E_{n\le X}\lambda(n+h_1)\cdots\lambda(n+h_k)=o(1)$
for $k$ odd or $k=2$, all scales $X$ outside zero logarithmic
density; logarithmically averaged Chowla for odd $k$ / $k=2$.
Lichtman–Tao Hardy–Littlewood–Chowla on average:
$\sum_{h_1\le H}|\sum_{n\le X}\mu(n+h_1)\cdots\Lambda(n+a_\ell)|
\ll HX\log\log H/\log H$ for $(\log X)^{\ell+\varepsilon}\le
H\le\exp((\log X)^a)$ (compressed).
*Gap:* DYAS correlation is reflection $m=N-q$ with $N$ growing
and *every* $N$ required, coefficient $c_{\rm main}$ with
smooth truncation at $z=N^{1/3}$ (not a nilsequence, not a
fixed shift), and nonzero main term $0.2025725W$ to be signed,
not $o(\cdot)$ cancellation. Averaged/shift-averaged bounds
applied at fixed $N$ are CIRCULAR if unlabelled. Structured
$\mu$ results control $\mu$ against low-complexity phases;
prime detection at fixed sum is not low-complexity in that
sense.

### 8.8 Ledger

| statement | status |
|---|---|
| (R1)–(R5) structural $\Rightarrow$ (CONC) | FALSE [PROVED adversaries §3; twist §2] |
| (R1)–(R5) exact $\Rightarrow$ (CONC) | = BIL-MAIN, OPEN, EQUIVALENT-TO-MIN mod tail |
| parity twist $G'=0$, $\mathscr L'/W=+0.9152$ | PROVED abstract; literal twist HEURISTIC/open |
| zero/negation/$N$-dependent adversaries | PROVED (structural classes) |
| $t$-flip, $t$-deletion, character/pretentious $\varepsilon$ | algebra PROVED; violating size HEURISTIC |
| BV / SW / Type-I / EH $\Rightarrow$ (CONC) | PROVED-incapable (twist) |
| FI (B) for $a^{(N)}$ | OPEN hypothesis; CIRCULAR if quoted known |
| FI $a^2+b^4$, Chen $p+P_2$ | PROVED lit.; parity-ambiguous / algebraic, gap §8.2–8.3 |
| BFI $4/7$, Maynard $3/5$, Lichtman $66/107$ dispersion | PROVED lit. at stated weights/residue; inapplicable as stated |
| Motohashi reciprocity for $\lambda/\mu$ | absent [PROVED identification] |
| averaged Chowla / HL–Chowla / almost-all Goldbach | PROVED lit. averaged; wrong quantifier |
| identities $D=R-T_1=-S_{\rm main}=P-E$, gcd, boundary | PROVED; VERIFIED-TO-BOUND $N\le20000$ (§7) |
| MIN / BIL-MAIN / BIL-TAIL / separation / Goldbach | NOT proved |

**Obstruction, one line:** (R1)–(R5) are either true in the
parity twist or are the literal definitions; the missing sixth
input is a fixed-$N$, reflection-form, parity-sensitive estimate
for $\mu(b')\times$unsigned smooth cofactor against prime
complement — FI (B)/Harman Type-II/dispersion shape, OPEN, and
no literature theorem above supplies it at its stated
hypotheses.

## Sources

DYAS internal: files listed in header. Literature statements
checked by web search 14 Dec 2026; URLs verbatim from search
results (secondary where noted in text):

- Friedlander–Iwaniec, Asymptotic sieve for primes, Annals 148
  (1998) 1041–1065: https://arxiv.org/pdf/math/9811186
- Friedlander–Iwaniec, $x^2+y^4$ (PNAS summary / Annals
  945–1040): https://www.pnas.org/doi/10.1073/pnas.94.4.1054?cookieSet=1
- Bombieri–Vinogradov statement:
  https://en.wikipedia.org/wiki/Bombieri%E2%80%93Vinogradov_theorem
- Siegel–Walfisz statement:
  https://en.wikipedia.org/wiki/Siegel%E2%80%93Walfisz_theorem
- Chen theorem statement: https://planetmath.org/ChensTheorem
- Harman Type-I/II description (Merikoski):
  https://arxiv.org/pdf/1907.02246
- Maynard well-factorable levels (BFI $4/7$, Maynard $3/5$),
  Oxford record: https://www.maths.ox.ac.uk/node/61074
- Lichtman $66/107$, moving-residue $153/256$ (secondary):
  https://ryzfsu.github.io/html/shifted-primes-linear-sieve-level-distribution/
- Tao–Teräväinen, almost-all scales Chowla:
  https://arxiv.org/abs/1809.02518v2
- Lichtman–Tao HL–Chowla on average:
  https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-the-hardylittlewoodchowla-conjecture-on-average/C19085D31D180641DCE8C6208B5061DA
- Motohashi fourth-moment identity (Blomer–Humphries–Khan–
  Milinovich): https://arxiv.org/pdf/1902.07042
- Davenport $\mu$ exponential sum (Banks–Shparlinski, §3.1):
  https://arxiv.org/pdf/2506.08787
