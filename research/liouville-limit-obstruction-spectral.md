# The Liouville limit: pointwise obstruction and spectral engine

DYAS internal, 13 Dec 2026. Engines 3 (pointwise obstruction) and 4
(spectral) for the formula below. **Goldbach is not proved. The limit is
not proved. Separation is not proved.** Every claim is labelled
PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT / FALSE / MODEL /
SKETCH (schematic derivation, constants/exponents not claimed) /
CLAIMED (unrefereed, not relied on).

Inputs read: `separation-attempt.md`, `liouville-dispersion.md`,
`alternatives.md`, `routes/07-hybrids.md`, `operator-approach.md`
(all DYAS internal, 13 Dec 2026). Constants and ceilings quoted from
those files are labelled as prior DYAS results; external literature is
cited at the end with URLs from web search.

## 0. Notation and the formula

$N$ even, $z=N^{1/3}$, $\rho_N(m)=\mathbf 1_{(m,P_z)=1}$ ($z$-rough
indicator, $P_z$ product of primes $\le z$), $\lambda(m)=(-1)^{\Omega(m)}$
Liouville. Unordered normalisation ($p\le N/2$) throughout, matching
prior DYAS files [PROVED convention]:

$$\mathscr L(N)=\sum_{\substack{p\le N/2\\ p\ \mathrm{prime}}}
\rho_N(N-p)\,\lambda(N-p),\qquad
W(N)=\frac{N}{\log^2 N}\prod_{\substack{\ell\mid N\\ \ell\ \mathrm{odd}}}
\frac{\ell-1}{\ell-2},\qquad C_2=0.66016\ldots$$

$R(N)$ = rough-complement count, $G(N)$ = prime complements,
$S(N)$ = semiprime complements $N-p=rs$, $z<r\le s$ primes. Since a
$z$-rough $m\le N$ has $\Omega(m)\le2$ [PROVED, elementary:
$z^3=N$], $\lambda(m)=-1$ on primes, $+1$ on semiprimes, and

$$R=G+S,\qquad \mathscr L=S-G,\qquad 2G=R-\mathscr L,\qquad
2S=R+\mathscr L \qquad\text{[PROVED, Lean-checked in prior work].}$$

Target formula:

$$\lim_{\substack{N\to\infty\\ N\ \mathrm{even}}}
\frac{\mathscr L(N)}{W(N)}=C_2(\ln2-1)=-0.2026\ldots
\qquad\text{[HEURISTIC; OPEN as a theorem].}$$

Heuristic companions [HEURISTIC, prior DYAS]: $G/W\to C_2=0.6602$,
$S/W\to C_2\ln2=0.4576$, $R/W\to C_2(1+\ln2)=1.1178$,
$\mathscr L/R\to-0.1812$. Note $\mathscr L=o(R)$ is FALSE
heuristically: the sum has a negative main term, it is not a
cancellation-to-zero statement [PROVED arithmetic from the heuristic
constants; the constants themselves HEURISTIC].

Statements to be compared (all as $N\to\infty$ through even $N$,
"for all large even $N$" unless stated):

- **(F)** the limit above: $\mathscr L/W\to C_2(\ln2-1)$.
- **(HL-G)** $G/W\to C_2$; **(HL-S)** $S/W\to C_2\ln2$;
  **(HL-R)** $R/W\to C_2(1+\ln2)$. (HL) = Hardy–Littlewood asymptotic
  for the relevant correlation, unordered form.
- **(SEP)** separation: $\liminf R/W>\limsup S/W$ (prior DYAS
  $A>B$).
- **(QG)** quantitative Goldbach: $G(N)\ge c_G W(N)$, some $c_G>0$,
  all large even $N$.
- **(GB)** Goldbach: $G(N)\ge1$ (unordered; $p\le N/2$), all large
  even $N$.
- **(BL1)** prior DYAS factorisation: (i) $R\ge cW$, $c>0$;
  (ii) $\mathscr L\le(1-\eta)R$, $\eta>0$, all large even $N$.
- **(CHOWLA-2)** two-point Chowla: for fixed shifts,
  $\sum_{n\le x}\lambda(n)\lambda(n+h)=o(x)$, each fixed $h\ge1$
  [OPEN in ordinary form in the refereed literature surveyed;
  logarithmically averaged form PROVED, Tao 2016, §3.4].

---

## 3. Pointwise obstruction

### 3.1 The implication diagram, with proofs

```
 (HL-G) + (HL-S)  <==>  (F) + (HL-R)  <==>  (HL-G)+(HL-R) <==> (HL-S)+(HL-R)
        |                                                    [PROVED, linear algebra]
        v
      (SEP)  ==>  (QG)  <==>  (BL1)  ==>  (GB)
        ^            ^                         [PROVED implications]
        |            |
      (F) ===========+   (F) ==> (QG) directly, c_G = C2(1-ln2)-o(1) [PROVED]
      (F) =/=> (SEP), (HL-*), (CHOWLA-2)  [no reverse from identities; §3.2]
      (QG) =/=> (SEP), (F)                [MODEL counterexamples; §3.2]
      (GB) =/=> (QG), (SEP), (F)          [MODEL counterexamples; §3.2]
      (CHOWLA-2) incomparable with (F)    [different geometry/quantifier; §3.4]
      GRH =/=> (F),(QG),(GB) by known proof; EH =/=> ditto [§3.5, method ceilings]
```

Proofs of the arrows [all PROVED, elementary algebra from
$R=G+S$, $\mathscr L=S-G$, $G,S,R\ge0$]:

1. **Any two of {(F),(HL-R)} / {(HL-G),(HL-S)} / {(HL-G),(HL-R)} /
   {(HL-S),(HL-R)} are equivalent.** The map
   $(G,S)\mapsto(R,\mathscr L)=(G+S,S-G)$ is linear invertible
   ($G=(R-\mathscr L)/2$, $S=(R+\mathscr L)/2$), so convergence of
   any two of the four normalised quantities to the heuristic
   constants gives the other two. In particular
   (F)+(HL-R) $\iff$ (HL-G)+(HL-S): the full Hardy–Littlewood
   package for prime and semiprime complements. [PROVED]
2. **(F) $\Rightarrow$ (QG), with $c_G$ up to $C_2(1-\ln2)=0.2026$.**
   $G=S-\mathscr L\ge-\mathscr L$ since $S\ge0$. Under (F),
   $-\mathscr L/W\to0.2026$, so $G/W\ge0.2026-o(1)$. [PROVED]
   Note this uses only the *sign and size* of the limit, not
   (HL-R): the negative bias alone is already quantitative
   Goldbach. Equivalently the one-sided bound
   $\mathscr L\le-cW$, $c>0$, all large even $N$, implies (QG)
   with $c_G=c$ [PROVED]; prior DYAS: this is separation with
   margin, $G-S\ge cW$.
3. **(SEP) $\Rightarrow$ (QG).** $G=R-S$, so
   $\liminf G/W\ge\liminf R/W-\limsup S/W=A-B>0$. [PROVED]
4. **(HL-G)+(HL-S) $\Rightarrow$ (SEP).** Limits $1.1178>0.4576$.
   [PROVED from constants]
5. **(QG) $\iff$ (BL1)** modulo the proved upper bound
   $R\le2.6406W$ [PROVED, prior DYAS `separation-liouville-bl1.md`
   §4]: (BL1) gives $2G=R-\mathscr L\ge\eta R\ge\eta cW$;
   conversely (QG) gives $R\ge G\ge c_GW$ (BL1)(i), and
   $\mathscr L=R-2G\le R-2c_GW\le(1-\eta)R$ using $R\le2.6406W$
   to convert $2c_GW\ge\eta R$. [PROVED modulo cited upper bound]
6. **(QG) $\Rightarrow$ (GB)** since $W(N)\to\infty$ along even $N$
   ($W\ge N/\log^2N$ up to the product factor $\ge1$) [PROVED].

So (F) is **strictly stronger than (GB) and than (QG) in the
implication order, and strictly weaker than the full (HL) package**
(it is one linear combination, the difference, where (HL) is
difference + sum) [PROVED implications; strictness in the sense of
§3.2]. (F) versus (SEP): **incomparable from the identities alone**
— (F) controls $S-G$ exactly but lets $R=G+S$ oscillate; (SEP)
controls $\liminf R-\limsup S$ but says nothing about the exact
value of $S-G$ [PROVED as formal non-implication, §3.2]. Both imply
(QG) [PROVED above], by different mechanisms: (F) through the
negative bias $G\ge-\mathscr L$, (SEP) through $G=R-S$ with
separated envelopes.

### 3.2 Why the reverses fail: abstract countermodels

Caveat first [PROVED logic]: (F), (QG), (GB), (SEP), (HL) are all
open as arithmetic statements and all heuristically true, so no
unconditional proof that e.g. (GB) does not imply (F) *as arithmetic
truths* can exist today (if both are true, the material implication
holds). "Strictly stronger" above and below means: the forward
implication is proved from the identities, and the reverse is not
derivable from the identities/nonnegativity/proved bounds — shown
by abstract sequences $(G_N,S_N)$ of nonnegative reals satisfying
$R=G+S$, $\mathscr L=S-G$, $R\le2.6406W$ and the weaker statement
but not the stronger [MODEL]. Any proof of a reverse would need
genuinely new arithmetic input, which is exactly the open content.

- **(QG) $\not\Rightarrow$ (F), (SEP)** [MODEL]: take
  $G/W=0.3$ constant, $S/W$ oscillating between $0.1$ and $1.5$
  (respecting $R/W\le1.8<2.6406$). Then (QG) holds, $\mathscr L/W$
  oscillates between $-0.2$ and $1.2$ (no (F)), and
  $\liminf R/W=0.4<1.5=\limsup S/W$ (no (SEP)). In-phase
  oscillation of $R$ and $S$ is invisible to $G=R-S$ lower bounds.
- **(GB) $\not\Rightarrow$ (QG)** [MODEL]: $G=1$, $S/W=0.4576$:
  (GB) holds, $G/W\to0$. Goldbach is a positivity statement at
  scale $1$; (QG)/(F) are statements at scale $W\asymp N/\log^2N$.
  The gap is not a constant factor but the full main-term scale.
- **(F) $\not\Rightarrow$ (SEP), (HL-R)** [MODEL]:
  $\mathscr L/W=-0.2026$ constant, $S/W$ oscillating in
  $[0.1,1.5]$, $G=S-\mathscr L$. Then (F) and (QG) hold,
  $\liminf R/W=0.4026<\limsup S/W=1.5$: no (SEP), no (HL-R).
  The difference can be exactly right while the sum oscillates.
- **(SEP) $\not\Rightarrow$ (F)** [MODEL]: $R/W=1.2$, $S/W$
  oscillating in $[0.4,0.5]$: (SEP) holds ($1.2>0.5$),
  $\mathscr L/W=2S/W-R/W$ oscillates in $[-0.4,-0.2]$, no limit.
- **(HL-G) alone $\not\Rightarrow$ (F)** [MODEL]: $G/W=C_2$,
  $S/W$ oscillating. The classical Hardy–Littlewood conjecture
  for prime pairs, by itself, does not formally give (F); one
  needs in addition (HL-S) or (HL-R), i.e. the semiprime/rough
  correlation asymptotic. Heuristically all hold together
  [HEURISTIC]; formally (F) is equivalent to (HL-G) *given*
  (HL-R), and to (HL-S) given (HL-R) [PROVED, §3.1.1]. This is
  worth stating plainly because (F) is sometimes marketed as
  "weaker than Hardy–Littlewood": it is weaker than the pair
  {(HL-G),(HL-S)} but not a consequence of (HL-G) alone via
  identities — the missing input is control of $S$ or $R$ at
  asymptotic precision, itself a pointwise correlation of the
  same difficulty class [OPEN].

### 3.3 The parity-twist extremal: what Type-I data allows

Selberg's parity obstruction: congruence (Type-I) data — counts in
residue classes mod $d$ for $d$ up to the level of distribution —
cannot distinguish $\Omega$ even from $\Omega$ odd; the twisted
sequences $(1\pm\lambda(m))a_m$ have (heuristically, and in the
sieve axioms model) the same Type-I data as $a_m$ [PROVED for the
sieve method class; classical, see Sources]. Applied to the
complement variable $m=N-p$ [MODEL/heuristic constants, method
ceiling PROVED in prior DYAS]:

- Twist $1+\lambda(m)$: kills primes ($\lambda=-1$), doubles
  semiprimes ($\lambda=+1$). Twisted counts:
  $G'=0$, $S'=2S$, $R'=2S$, $\mathscr L'=R'$, so
  $\mathscr L'/W\to2C_2\ln2=0.9152$ and $\mathscr L'/R'=+1$
  [MODEL arithmetic from heuristic constants].
- Twist $1-\lambda(m)$: doubles primes, kills semiprimes.
  $G'=2G$, $S'=0$, $R'=2G$, $\mathscr L'=-R'$, so
  $\mathscr L'/W\to-2C_2=-1.3203$ and $\mathscr L'/R'=-1$
  [MODEL arithmetic].
- Untwisted truth (heuristic): $\mathscr L/W\to-0.2026$,
  $\mathscr L/R\to-0.1812$ [HEURISTIC].

So Type-I data at any level is compatible, in the extremal model,
with $\mathscr L/W$ anywhere in the range spanned by
$[-1.3203,\,+0.9152]$ (convex combinations of the twists), which
contains $0$, contains positive values (where even the sign of the
bias is wrong and (QG) fails in the model, $G'=0$), and does not
pin the value $-0.2026$ [MODEL; ceiling PROVED for method class in
prior DYAS: parity-twist caps lower-bound constant
$A\le2C_2\ln2=0.9152\le B$]. In particular:

- No proof of (F), of $\mathscr L\le-cW$, of (BL1)(ii)
  $\mathscr L\le(1-\eta)R$ for any $\eta>0$, or of (SEP) can use
  only Type-I/congruence input at any level $\theta\le1$
  [PROVED for method class, prior DYAS]. The twist has
  $\mathscr L/R=+1$, violating every such bound, while matching
  the congruence data.
- The obstruction is not about the size of the margin: nature's
  margin is wide ($\mathscr L/R\approx-0.21$ sampled at $10^8$,
  max $-0.208$ in window [VERIFIED-TO-BOUND, prior DYAS compute]),
  but the twist sits at $+1$, on the other side of every
  one-sided bound. Parity-breaking input is necessary, not
  merely better constants [PROVED identification].

Polymath8b's parity argument is the same phenomenon in the
prime-gaps setting: even under generalised Elliott–Halberstam,
purely sieve-theoretic arguments cannot beat gap $6$, because a
Liouville-weighted count vanishing on the target configurations
matches the unweighted congruence data [PROVED, Polymath8b §8;
see Sources]. The Goldbach analogue: distribution hypotheses
alone do not yield a fixed-$N$ prime pair [PROVED barrier
identification, prior DYAS routes/07 §1].

### 3.4 Chowla two-point: incomparable, different geometry

(CHOWLA-2) is $\sum_{n\le x}\lambda(n)\lambda(n+h)=o(x)$ for
*fixed* $h$, averaged over $n$ [OPEN ordinary form; PROVED
logarithmically averaged, Tao 2016; PROVED averaged over shifts,
Matomäki–Radziwiłł–Tao 2015; see Sources]. (F) differs in every
structural parameter [PROVED identification]:

1. **Geometry**: translation ($n$, $n+h$, fixed difference) vs
   reflection ($p$, $N-p$, fixed sum $N$ growing with the range).
   In (F) the "shift" is $N$ itself; there is no fixed-$h$
   regime and no uniformity in Chowla results as $h$ grows like
   the range is asserted in the cited literature [PROVED lit.
   status as surveyed in prior DYAS].
2. **Quantifier**: average over $n\le x$ (Chowla) vs every large
   even $N$ with no average over $N$ (F). Averaged versions of
   (F) are PROVED: mean values
   $\sum_{N\le x}\mathscr L(N)\sim(\ln2-1)x^2/(4\log^2x)$,
   almost-all weighted Hardy–Littlewood with exceptions
   $O(x/\log^Ax)$, exceptional set $E(x)\ll x^{0.72}$ (Pintz)
   [PROVED lit., prior DYAS]. The quantifier is the entire
   obstruction: almost-all $\ne$ all.
3. **Main term**: Chowla predicts cancellation to $o(x)$ (no main
   term); (F) identifies a nonzero main term $-0.2026W$ created
   by the roughness restriction $\rho_N$ forcing $\Omega\le2$.
   Without $\rho_N$, $\sum_{p\le N/2}\lambda(N-p)$ is
   heuristically $o(W)$-scale cancellation [HEURISTIC, prior
   DYAS compute: unrestricted sum tiny]; with $\rho_N$ it is a
   prime-vs-semiprime distinction. Chowla-type cancellation
   machinery (multiplicative functions in short intervals,
   entropy decrement) buys cancellation by averaging over shifts,
   interval locations, or logarithmic scales [PROVED lit.
   methods]; at fixed $N$ there is nothing left to average.
4. **Neither implies the other** from known results [OPEN both;
   no implication known]: (CHOWLA-2) for all fixed $h$ says
   nothing about a single reflection correlation at height $N$;
   (F) for all even $N$ is a statement about $\lambda$ on rough
   complements of primes, not about $\lambda(n)\lambda(n+h)$
   correlations. A hypothetical *uniform* Chowla/Elliott
   statement with shift growing to $\asymp x$ and prime weights
   would be a different, Hardy–Littlewood–Chowla-type conjecture
   [HEURISTIC identification]; averaged-over-shifts versions are
   PROVED (Lichtman, Lichtman–Teräväinen, prior DYAS survey),
   pointwise-in-shift is exactly what is missing. Unrefereed
   2026 claims of fixed-shift ordinary Chowla / prime-shift
   $\mu(p+2)$ results, even if correct, average over the free
   variable at fixed shift and do not bound $\mathscr L(N)$ at a
   single $N$ [CLAIMED, not relied on; prior DYAS assessment].

Verdict: (F) is not a Chowla correlation and Chowla progress does
not transfer [PROVED identification]. The correct relatives of
(F) are (HL-G)/(HL-S) (same reflection geometry) and (BL1)(ii)
(one-sided form).

### 3.5 What GRH and Elliott–Halberstam give: $\theta$ ceilings

Level of distribution $\theta$: congruence data for moduli
$d\le N^\theta$. Linear sieve with $z=N^{1/3}$ has
$s=\log D/\log z=3\theta$; lower-bound function $f(s)=0$ for
$s\le2$, i.e. $\theta\le2/3$ gives no positive lower bound for
$R$ at all [PROVED sieve theory, prior DYAS table:
$\theta=0.5\to0$, $0.62\to0$, $2/3\to0$, $0.75\to0.393$,
$1\to0.915$ for $\liminf R/W$ lower constant
$2C_2\ln(3\theta-1)/\theta$].

- **Unconditional / Bombieri–Vinogradov, $\theta=1/2$** [PROVED
  lit.; note prior DYAS caveat: BV is the level quotable for this
  sequence because the residue $a=N$ grows; dispersion levels
  $4/7$, $3/5$ are fixed-residue/well-factorable and inapplicable
  as stated, and $<2/3$ anyway]: $s=1.5$, $f=0$, so
  $\liminf R/W\ge0$ only; upper $\limsup S/W\le\limsup R/W\le
  4C_2=2.6406$ [PROVED, prior DYAS]. Hence provable
  $\mathscr L/W\in[-2.6406,\,2.6406]$ via
  $|\mathscr L|\le R$ [PROVED]. No sign, no bias, no (QG).
- **GRH**: gives $\theta=1/2$ distribution quality pointwise in
  modulus (error $O(x^{1/2}\log x)$ in progressions) but does not
  raise the sieve level past $1/2$ in the sense needed: $s=1.5$,
  $f(s)=0$, no gain for $R$ lower bound [PROVED assessment,
  prior DYAS]. What GRH does give: exceptional set
  $E(x)\ll_\varepsilon x^{1/2+\varepsilon}$ (Hardy–Littlewood
  1924) [CONDITIONAL on GRH, PROVED implication; see Sources],
  major-arc control, and in the operator formulation the exact
  identity $\mathcal G_\phi=c_\phi\mathfrak S(N)-
  \langle T_Nv_N,v_N\rangle$ with only
  $\|T_N\|\ll(\log N)^2$ against the needed $o(1)$ — a
  $(\log N)^2$ gap [CONDITIONAL on GRH(N), prior DYAS operator
  note; underlying preprint unrefereed]. No proof of (GB), (QG),
  or (F) from GRH alone is known [OPEN; lit. status]. GRH is a
  statement about zeros of Dirichlet $L$-functions — external
  content — but its known consequences are averaged/exceptional-set
  in shape, wrong quantifier for (F) [PROVED identification].
- **Elliott–Halberstam, $\theta\to1$** [CONDITIONAL arithmetic,
  prior DYAS]: $s\to3$, lower constant
  $2C_2\ln2=0.9152$ for $R/W$; upper constant $2C_2=1.3203$ for
  $S/W$ (via $S\le R$, $F(3)$). So EH gives
  $\liminf R/W\ge0.9152$, $\limsup S/W\le1.3203$: gap
  $-0.4051W$, **unseparated** — (SEP) fails to follow, with the
  lower constant exactly the parity-twist value $2C_2\ln2$
  (§3.3: the twist's $R'/W$), i.e. EH-level Type-I data is
  saturated by the extremal sequence [CONDITIONAL; ceiling
  PROVED for method class]. For $\mathscr L$: EH + sieve gives
  only $\mathscr L/W\in[-1.3203,\,1.3203]$ [CONDITIONAL],
  essentially the full twist range of §3.3. Parity-optimal upper
  bound $0.9152$ for $S/W$ would need $\theta>1$ [infeasible;
  exact tie at $\theta=1$, prior DYAS]. No $\theta$-only
  hypothesis suffices for (SEP), (QG) via this route, or (F)
  [PROVED ceiling]. EH does not imply Goldbach [PROVED barrier
  identification; Polymath8b parity, Sources].

Summary of ceilings [PROVED/CONDITIONAL as marked]:

| input | $\theta$ | $\liminf R/W\ge$ | $\limsup S/W\le$ | $\mathscr L/W$ range | (F)/(QG)? |
|---|---|---|---|---|---|
| BV unconditional | $1/2$ | $0$ | $2.6406$ | $[-2.6406,2.6406]$ | no |
| GRH | $1/2$ | $0$ | $2.6406$ | same (+ $E(x)\ll x^{1/2+\varepsilon}$) | no |
| EH ($\theta\to1$) | $1$ | $0.9152$ | $1.3203$ | $[-1.3203,1.3203]$ | no |
| heuristic truth | — | $1.1178$ | $0.4576$ | $-0.2026$ | (F) itself |

### 3.6 Minor-arc translation of (F)

Weighted form [SKETCH normalisation, standard]: with
$S(\alpha)=\sum_{n\le N}\Lambda(n)e(n\alpha)$ and
$A(\alpha)=\sum_{m\le N}\rho_N(m)\lambda(m)e(m\alpha)$ (smooth
weights suppressed), orthogonality gives
$\sum_{n+m=N}\Lambda(n)\rho_N(m)\lambda(m)
=\int_0^1 S(\alpha)A(\alpha)e(-N\alpha)\,d\alpha$.
Heuristic main term: $(\ln2-1)\mathfrak S(N)N$ where
$\mathfrak S(N)=2C_2\prod_{\ell\mid N}(\ell-1)/(\ell-2)$
[HEURISTIC; consistent with unordered (F) via
$\mathfrak S(N)N/\log^2N=2C_2W$ and ordered = $2\times$unordered,
PROVED arithmetic]. Major arcs ($\alpha\approx a/q$, $q$ small)
produce this main term from local densities — congruence data,
parity-blind, and in principle evaluable [PROVED machinery
identification, standard circle method]. Therefore

> (F), weighted form, $\iff$ minor-arc integral
> $\int_{\mathfrak m}S(\alpha)A(\alpha)e(-N\alpha)d\alpha=o(N)$
> uniformly in even $N$, given major-arc evaluation
> [EQUIVALENT, modulo standard major-arc technology].

Three obstructions, all [PROVED identifications, prior DYAS
alternatives route 02 / hybrids §2]:

1. **Parseval overshoot**: $\int_0^1|S(\alpha)|^2d\alpha
   =\sum\Lambda(n)^2\asymp N\log N$, and similarly the $L^2$
   mass on minor arcs overshoots the $O(N)$ main term by a
   logarithm. Cauchy–Schwarz on $\int_{\mathfrak m}|SA|$ loses
   exactly that log — the same one-logarithm parity deficit as
   §3.3. Binary problems have $s-2=0$ spare factors: ternary
   Goldbach spends $\sup_{\mathfrak m}|S(\alpha)|$ against
   $\int|S|^2$; binary/(F) has no third factor [PROVED
   structural shortfall].
2. **Sup bounds false at needed strength**:
   $\sup_{\mathfrak m}|S(\alpha)|\gg N/P$ type lower bounds mean
   no pointwise sup estimate repairs the Parseval loss
   [PROVED lit. identification, prior DYAS]. The actual
   minor-arc contribution does cancel in nature (FFT test at
   $X=2^{20}$: mean $0.026N$, max $0.62N$ vs trivial $7.69X$,
   cancellation factor 12–300 [VERIFIED-TO-BOUND, prior DYAS]),
   but proving it pointwise is the open estimate.
3. **One-sided weakening**: (QG) needs only
   $\mathscr L\le-cW$, i.e. minor-arc integral
   $\le(1-\delta)\times$|main term| in the right direction —
   a one-sided bound, formally weaker than $o(N)$
   [PROVED implication]. But no known technique proves even
   the one-sided version pointwise; it is (BL1)(ii)-strength
   [OPEN]. Size-only (absolute value) minor-arc bounds at
   $o(N)$ are exactly (F)-strength; one-sided is (QG)-strength;
   both are parity-breaking [PROVED identification].

Relation to the $\Lambda\Lambda$ minor arcs: since on rough $m$,
$\rho_N(m)\lambda(m)=\mathbf1_{\text{semiprime}}(m)-
\mathbf1_{\text{prime}}(m)$ [PROVED], $A(\alpha)$ is (up to
$\log$ weights) semiprime generating function minus prime
generating function; (F)'s minor-arc estimate plus (HL-R) is
equivalent to the usual pointwise Hardy–Littlewood minor-arc
estimate [EQUIVALENT, §3.1.1]. Alone, (F) is the difference of
the two correlations' errors; it does not control either error
separately [PROVED formal point, §3.2].

### 3.7 Verdict, engine 3

(F) sits strictly between (QG) and the full (HL) package,
incomparable with (SEP) and with (CHOWLA-2), and far above (GB)
in strength [PROVED implications + MODEL non-reverses]. Its
one-sided shadow $\mathscr L\le-cW$ already gives (QG)
[PROVED]. Every known input — BV, GRH, EH, Chowla machinery,
minor-arc size bounds — either has the wrong quantifier
(averaged/almost-all) or is parity-blind (Type-I, saturated by
the twist at $\mathscr L/R=+1$, $\mathscr L/W=+0.9152$)
[PROVED ceilings]. A proof of (F) must contain a pointwise,
parity-sensitive estimate; §4 asks whether spectral theory can
supply one.

---

## 4. Spectral engine: Heath–Brown + $\delta$ + Kuznetsov/Motohashi

### 4.1 Why this is the candidate

The spectrum of $SL_2(\mathbb Z)$ (Maass/holomorphic forms,
Hecke eigenvalues $\lambda_j(n)$, central values
$L(1/2,\psi_j)$) is defined independently of Goldbach, so a bound
proved there would be genuinely new cancellation, not a
restatement — the only identified non-circular hybrid angle
[assessment, prior DYAS alternatives §3, hybrids §8]. Model:
Motohashi's formula, fourth moment of $\zeta$ $\leftrightarrow$
cubic moment of GL(2) $L$-functions, via spectral decomposition
of the divisor correlation
$\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}
+\sum_j b^{1/2}\lambda_j(b)L(1/2,\psi_j)^2
\widetilde V(t_j)/L(1,\psi_j,\mathrm{Ad})+\cdots$
[PROVED, Motohashi 1994/1997; Sources]. Note $\tau$ *is* an
Eisenstein Hecke eigenvalue sequence; $\Lambda$ and $\lambda$
are not [PROVED identification] — the whole difficulty is in
that sentence.

### 4.2 Derivation sketch for $\mathscr L(N)$ specifically

All steps labelled; this is a schematic with exact missing
estimate isolated, not a claimed proof [SKETCH].

**Step 1: smooth weighted correlation.** Replace (F) by
$\mathcal C(N)=\sum_{n+m=N}\Lambda(n)\rho_N(m)\lambda(m)
w(n/N)$ with $w$ smooth, supported in $[1/3,2/3]$ say.
Main term $(\ln2-1)\mathfrak S(N)N\cdot c_w$ [HEURISTIC];
(F) $\iff$ $\mathcal C(N)=\text{main}+o(N)$ uniformly in even
$N$ modulo standard unsmoothing [EQUIVALENT identification,
§3.6]. The choice $z=N^{1/3}$ in $\rho_N$ is load-bearing:
$\Omega(m)\le2$ on the support [PROVED], so $\lambda(m)$ is
exactly the prime/semiprime sign.

**Step 2: Heath–Brown decomposition of $\Lambda$.** For
$z_0=N^{1/k}$ ($k=3$ aligns with $\rho_N$'s $z$),
$$\Lambda=\sum_{j=1}^k(-1)^{j-1}\binom{k}{j}\,
\mu_{\le z_0}^{*j}*\log*\mathbf 1^{*(j-1)}
\qquad\text{on }n\le N$$
[PROVED identity, elementary convolution algebra; prior DYAS
hybrids §5]. Each piece is a multilinear convolution: truncated
$\mu$ variables (length $\le z_0$ each), one $\log$ variable,
$j-1$ plain $\mathbf 1$ variables. Insert into $\mathcal C(N)$:
shifted convolutions of divisor-like functions (the
$\mathbf 1,\log$ parts, which have Voronoi formulae) against
$\rho_N(m)\lambda(m)$ and truncated-$\mu$ coefficients.

**Step 3: $\delta$-method.** Detect $n+m-N=0$ by
Duke–Friedlander–Iwaniec / Heath–Brown $\delta$-symbol,
$Q\asymp N^{1/2}$:
$\delta_{h=0}\approx Q^{-2}\sum_{q\le Q}\sum_{a(q)}^{*}e(ah/q)
\times(\text{smooth weight})$ [PROVED machinery; Sources].
Poisson/Voronoi in the divisor-like variables dualises them
(shorter dual sums — where the method earns its keep
[PROVED machinery]) and produces Kloosterman sums
$S(u,v;c)$ with $c$ up to $\asymp Q$, arguments $u,v$ built
from $N$, the $\mu$-truncation variables, and dual frequencies.
The $q$ small / zero-frequency part reproduces the major-arc
main term [SKETCH identification]; the rest is the off-diagonal.

**Step 4: Kuznetsov.** Sum over moduli $c$ of
$c^{-1}S(u,v;c)\phi(4\pi\sqrt{uv}/c)$ converts, by Kuznetsov's
trace formula, to a spectral sum over Maass forms $\psi_j$,
holomorphic forms, and Eisenstein series, with terms
$\widetilde\phi(t_j)\lambda_j(u)\lambda_j(v)$ (Hecke
eigenvalues, normalised) [PROVED formula; Sources]. With one
argument carrying the shift, $u$ or $v$ involves $N$: the
spectral side contains $\lambda_j(N)$-type factors — external
automorphic data at the target integer [SKETCH; exact argument
structure depends on how Step 2 pieces are grouped, not derived
here].

**Step 5: schematic spectral expression.** Collecting pieces
($j\ge2$ Heath–Brown pieces and nonzero dual frequencies are
the hard part; $j=1$ Type-I piece is evaluable and parity-blind
[PROVED identification, hybrids §5]):

$$\mathcal C(N)=\text{main term}
+\sum_j \widetilde w(t_j)\,
\frac{\lambda_j(N)\,L(1/2,\psi_j)^{a}\,
\mathcal M_j(z_0)}{L(1,\psi_j,\mathrm{Ad})}
+\text{(holomorphic)}+\text{(Eisenstein)}
\qquad\text{[SKETCH]}$$

where $a\in\{1,2\}$ depending on grouping (Motohashi model has
$a=2$ for $\tau\tau$ [PROVED there]; for $\Lambda\cdot
\lambda\rho$ the exponent is not derived here and is **not
claimed**), and crucially
$$\mathcal M_j(z_0)=\sum_{d\le z_0}\frac{\mu(d)\lambda_j(d)}
{d^{1/2}}\times(\text{smooth/log factors})
\qquad\text{[SKETCH]}$$
is the truncated-$\mu$ coefficient surviving from Step 2:
formally $\mathcal M_j\approx L(1/2,\psi_j)^{-1}$-type object
(truncated Euler product inverse), but with truncation at
$z_0=N^{1/3}$ and no functional equation to exploit
[SKETCH identification].

**Exact missing estimate.** (F) via this route requires

> **(MISS-SPEC)** The spectral sum in Step 5 (all three parts of
> the spectrum, all Heath–Brown pieces $j\ge2$, $\mu$-truncations
> retained, no absolute values taken inside $\mathcal M_j$) is
> $o(N)$ — or, for (QG) only, one-sided
> $\le(1-\delta)|\text{main}|$ in the favourable direction —
> uniformly for all large even $N$. [OPEN; EQUIVALENT to
> minor-arc bound / (BL1)(ii) at required strength, prior DYAS]

No weaker averaged version suffices: averaging (MISS-SPEC) over
$N$ in a window is the almost-all result, already PROVED by
other means [PROVED lit.]. Uniformity in the single growing
shift $N$ is the content.

### 4.3 Known bounds and why they fall short

- **Spectral large sieve (Deshouillers–Iwaniec)** [PROVED lit.;
  Sources]: for coefficients $a_m$, $m\sim M$,
  $\sum_{|t_j|\le T}|\sum_m a_m\lambda_j(m)|^2
  \ll(T^2+M)\sum_m|a_m|^2$ (with harmonic weights; holomorphic
  and Eisenstein analogues). Applied with
  $a_d=\mu_{\le z_0}(d)d^{-1/2}$: $\sum|a_d|^2\asymp\log z_0$,
  so $\mathcal M_j$ is controlled **on average over the family**
  $|t_j|\le T$, in $L^2$, by absolute values of coefficients.
  This is a family average with the sign information in
  $\mu(d)\lambda_j(d)$ discarded at the coefficient level
  [PROVED identification] — precisely where the one-logarithm
  parity deficit reappears (cf. §3.6 Parseval). It bounds
  moments, not the single-$N$ sum with $\lambda_j(N)$ weights
  and phases intact.
- **Pointwise Hecke bounds**: Kim–Sarnak $\theta=7/64$,
  $|\lambda_j(N)|\ll N^{\theta+\varepsilon}$ [PROVED lit.].
  Inserted termwise with Weyl-law family size $\asymp T^2$ and
  trivial $L$-value bounds, the spectral sum overshoots $o(N)$
  by a power of $N$ unless $T$ is tiny, but $\widetilde w(t_j)$
  forces $T$ up to $\asymp N^{1/2}$-scale frequencies from
  Step 3 [SKETCH scaling]. Termwise estimation is hopeless;
  cancellation *within* the $j$-sum (phases of
  $\lambda_j(N)L(1/2,\psi_j)^a\mathcal M_j$) is required, and
  no known theorem provides it uniformly in $N$ [OPEN].
- **Motohashi / cubic moment bounds** [PROVED lit.; Sources]:
  $\sum_{|t_j|\le T}L(1/2,\psi_j)^3/L(1,\psi_j,\mathrm{Ad})$
  type moments are bounded/asymptotic **on average over the
  family**. In (MISS-SPEC) the family average is weighted by
  $\lambda_j(N)\mathcal M_j(z_0)$, which destroys the positivity
  / family structure the moment bounds use [PROVED
  identification]. Motohashi works for $\tau\tau$ because both
  factors are Eisenstein coefficients and the shift enters
  cleanly as $\lambda_j(b)$ with $L(1/2,\psi_j)^2$; here the
  extra $\mathcal M_j$ factor (truncated $\mu$) has no
  automorphic home.
- **Blomer–Khan spectral reciprocity** [PROVED lit.; Sources]:
  twisted fourth moments of GL(2) $L$-functions relate to dual
  moments (asymmetric $4=3+1$ decomposition, Kuznetsov +
  GL(3) Voronoi), giving amplified moment bounds and
  subconvexity. Blomer–Humphries–Khan–Milinovich extend
  Motohashi to Dirichlet $L$-functions / non-archimedean test
  functions [PROVED lit.; Sources]. All are family averages
  (level, twist, spectral parameter). None is uniform in a
  single arithmetic shift $N$ at the strength $o(N)$ with
  $\mu$-truncations retained [PROVED lit. status as surveyed].
  Reciprocity moves the deficit to a dual family; it does not
  remove the need for (MISS-SPEC)-strength input.
- **Bilinear Kloosterman bounds** (DFI, Bettin–Chandee, spectral
  improvements) [PROVED lit. classical; 2026 $N^{1/12}$ balanced
  saving CLAIMED unrefereed, not relied on]: power savings in
  averaged bilinear forms $\sum_{m,n}a_mb_nS(m,n;c)$ in
  restricted length/modulus ranges. In Step 3 the moduli run to
  $Q\asymp N^{1/2}$ with coefficients containing $\mu_{\le z_0}$
  and the shift fixed at $N$; known ranges do not cover
  (MISS-SPEC) uniformly [PROVED assessment, prior DYAS
  liouville-dispersion §B.3/E]. The deficit is again one
  logarithm / parity factor 2.

### 4.4 Where $\mu$-truncation parity re-enters

Three precise locations [PROVED identifications]:

1. **Coefficients, not eigenvalues.** $\lambda$ has Dirichlet
   series $\zeta(2s)/\zeta(s)$; $\Lambda$ has $-\zeta'/\zeta$.
   Neither is a Hecke eigenvalue sequence, neither has an
   automorphic spectral expansion. After Heath–Brown, the
   parity-sensitive residue is exactly $\mu_{\le z_0}$
   (hybrids §5): drop the truncation (replace $\mu_{\le z_0}$
   by $\mu$) or bound pieces separately and the cancellation
   between pieces — the parity information — is destroyed,
   exactly as bounding operator components separately lost
   $(\log N)^2$ [PROVED identification, prior DYAS].
2. **$\mathcal M_j(z_0)$ vs $1/L(1/2,\psi_j)$.** Formally
   $\sum_d\mu(d)\lambda_j(d)d^{-s}=1/L(s,\psi_j)$. The
   truncation at $z_0=N^{1/3}$ is far too short for the Euler
   product to have converged at $s=1/2$; $\mathcal M_j$ is a
   short Dirichlet polynomial approximating an inverse $L$-value
   with no known pointwise control, and its correlation with
   $L(1/2,\psi_j)^a\lambda_j(N)$ in the $j$-sum is the missing
   cancellation [SKETCH identification]. Bounding
   $\mathcal M_j$ by spectral large sieve ($L^2$ over family,
   absolute coefficients) is parity-blind in the same sense as
   Type-I data: the twist $\mu\to$ (parity-flipped coefficients)
   has the same $L^2$ norm.
3. **$\rho_N\lambda$ itself.** Even before Heath–Brown,
   $\rho_N(m)\lambda(m)=\mathbf1_{S}(m)-\mathbf1_{G}(m)$
   [PROVED]: the spectral engine is being asked to distinguish
   prime from semiprime complements. Voronoi summation applies
   to the divisor-like pieces ($\mathbf1,\log,\tau$) but not to
   $\rho_N\lambda$ as a whole; whichever side of the convolution
   carries $\lambda$, that side has no Voronoi formula and
   survives into the Kloosterman/spectral side as arbitrary
   coefficients [PROVED identification, hybrids §2/§7]. This is
   the spectral restatement of Selberg parity: the external
   spectrum sees the divisor structure, the $\mu/\lambda$
   signs ride along as coefficients, and every known bound
   treats coefficients by size.

### 4.5 Amplifier obstruction

Amplification (DFI/Iwaniec) [PROVED machinery; Sources]: embed
target in a family, weight by amplifier
$\mathcal L_j=\sum_\ell a_\ell\lambda_j(\ell)$ known-large at
the target form (via Hecke relations, e.g.
$\lambda_f(p)^2-\lambda_f(p^2)=1$) and small on average; deduce
pointwise from amplified second moment. For (MISS-SPEC) every
candidate family fails [PROVED obstructions, prior DYAS hybrids
§6, restated for $\mathscr L$]:

- **Amplify over forms $j$**: singles out a form $\psi_{j_0}$,
  but the target is the integer $N$, not a form. There is no
  known-large quantity $\lambda_j(N)$ for a chosen $j$ — sign
  and size of $\lambda_j(N)$ at the given $N$ are unknown, and
  choosing $j$ depending on $N$ to make $\lambda_j(N)$ large
  is circular (that largeness is part of what must be bounded
  in sum) [PROVED identification].
- **Amplify over shifts $N'$ near $N$**: window average +
  variance permits $N$ itself exceptional; an amplifier
  distinguishing one even integer from neighbours needs
  coefficients correlating with $\mathfrak S(N+h)$ beyond smooth
  small-prime dependence — that correlation is the conjecture
  [FALSE as route without new input, prior DYAS].
- **Amplify over characters $\chi\bmod N$**: weighting the
  operator projection $\mathcal P(N)$ by $\sum_{\ell\le L}
  a_\ell\chi(\ell)$ breaks the exact identity
  $\mathcal G=\mathcal D-\mathcal P$ unless amplifier $\equiv1$
  on all odd $\chi$, impossible for $L\ll N$ by orthogonality
  [PROVED obstruction, prior DYAS]. Same for $\mathscr L$:
  exactness at modulus $N$ or averageability over moduli, not
  both.
- **Amplify over zeros**: pair-correlation form is an average
  over zeros of conductor dividing $N$; amplifying inside an
  EQUIVALENT reformulation [PROVED identification, operator
  note §3.3].

Asymmetry stated plainly [PROVED identification]: subconvexity
amplification works because Hecke eigenvalues at *chosen* primes
are known-large at the target by Hecke relations. Goldbach has
no chosen prime and no known-large quantity singling out $N$.

### 4.6 Verdict, engine 4

Heath–Brown + $\delta$ + Kuznetsov/Motohashi is a genuinely
non-circular reformulation: the spectral side (Step 5) is
external automorphic data, and (MISS-SPEC) is an exact,
checkable statement of what must be proved [SKETCH derivation;
missing estimate OPEN]. With current estimates — spectral large
sieve, Motohashi/Blomer–Khan moments, bilinear Kloosterman —
(MISS-SPEC) at $o(N)$ uniformly in $N$ is EQUIVALENT to
minor-arc control / (BL1)(ii), and parity re-enters through
$\mu_{\le z_0}$ coefficients treated by $L^2$ norm [PROVED
identifications]. It remains the most promising direction on
the map because subconvexity technology has repeatedly found
savings in exactly such spectral sums [assessment]; today it
produces no bound on $\mathscr L(N)$ beyond
$|\mathscr L|\le2.6406W$ [PROVED status], and no proof of (F),
(QG), (SEP), or (GB).

---

## 5. Claim ledger

| Claim | Label |
|---|---|
| $R=G+S$, $\mathscr L=S-G$, $2G=R-\mathscr L$ | PROVED (Lean, prior) |
| (F) limit value $-0.2026$ | HEURISTIC; OPEN |
| (F)+(HL-R) $\iff$ (HL-G)+(HL-S) | PROVED |
| (F) $\Rightarrow$ (QG) $\Rightarrow$ (GB); (SEP) $\Rightarrow$ (QG); (QG) $\iff$ (BL1) | PROVED (modulo $R$ upper bound for BL1) |
| Reverses fail from identities alone | MODEL counterexamples |
| (F) vs (SEP), (CHOWLA-2) incomparable | PROVED formal / lit. identification |
| Twist range $\mathscr L/W\in[-1.3203,0.9152]$ Type-I compatible | MODEL; ceiling PROVED for method class |
| BV/GRH $\theta=1/2$: $f=0$, $\mathscr L/W\in[-2.6406,2.6406]$ | PROVED |
| EH $\theta\to1$: $0.9152$ vs $1.3203$, unseparated | CONDITIONAL arithmetic |
| GRH exceptional set $x^{1/2+\varepsilon}$; no GRH proof of GB | CONDITIONAL / OPEN |
| Chowla log-averaged; averaged over shifts | PROVED lit. |
| Averaged (F), almost-all, $E(x)\ll x^{0.72}$ | PROVED lit. |
| Minor-arc $o(N)$ uniform $\iff$ weighted (F) | EQUIVALENT |
| Heath–Brown identity; $\delta$-method; Kuznetsov | PROVED machinery |
| Motohashi $\tau\tau$ spectral decomposition | PROVED lit. |
| Spectral expression Step 5 for $\mathscr L$ | SKETCH (exponent $a$ not claimed) |
| (MISS-SPEC) $o(N)$ uniform in $N$ | OPEN; EQUIVALENT at known strength |
| Spectral large sieve / Blomer–Khan / moments suffice | FALSE as stated (family averages) |
| Amplifier singles out $N$ | FALSE / PROVED obstruction (characters) |

## Sources

Internal (DYAS, 13 Dec 2026): `separation-attempt.md`,
`liouville-dispersion.md`, `alternatives.md`,
`routes/07-hybrids.md`, `operator-approach.md` — constants
$0.9152/1.3203/2.6406$, $\theta$ table, BL1 equivalence, twist
ceiling, amplifier obstructions, compute to $10^8$.

External (web search, 13 Dec 2026; URLs verbatim from search):

- Parity problem / Selberg twist / Polymath8b gap-6 ceiling:
  https://mathatlas.app/twin-primes/the-parity-problem ;
  Polymath8b abstract (EH, GEH gap 6, parity optimality,
  Goldbach disjunction):
  https://www.academia.edu/117413357/Variants_of_the_Selberg_sieve_and_bounded_intervals_containing_many_primes
- Chowla two-point, logarithmically averaged (Tao):
  https://arxiv.org/abs/1509.05422v2 ;
  https://ar5iv.labs.arxiv.org/html/1509.05422
- Motohashi formula / binary additive divisor spectral
  decomposition: https://link.springer.com/article/10.1007/s00039-025-00714-0 ;
  Blomer–Humphries–Khan–Milinovich Motohashi generalisation:
  https://arxiv.org/pdf/1902.07042
- Kuznetsov formula + spectral large sieve (Deshouillers–Iwaniec)
  as stated in Blomer, triple divisor correlations:
  https://arxiv.org/pdf/1512.03278
- $\delta$-method (DFI origin, Heath–Brown refinement):
  https://www.maths.dur.ac.uk/users/pankaj.vishe/2dDelta.pdf ;
  Munshi, circle method and $L$-functions:
  https://arxiv.org/pdf/1202.4068
- Exceptional set / GRH $E(x)\ll x^{1/2+\varepsilon}$ (Pintz):
  https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf ;
  survey: https://arxiv.org/html/2607.27282v2
- Amplification method (DFI): https://www.math.ucla.edu/~wdduke/preprints/bounds3.pdf ;
  amplifier/Hecke identity exposition:
  https://ar5iv.labs.arxiv.org/html/1412.5022
