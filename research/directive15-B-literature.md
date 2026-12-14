# DYAS Directive 15, fragment B: literature / subconvexity audit of MISS-SPEC

DYAS internal, 14 Dec 2026. Inputs read first: `objective-spectral.md`
(esp. lines 393–438: joint Heath–Brown sum, mollifier/family ratio,
negative-moment form), `parity-duality-audit.md` lines 357–392
(non-circularity criteria, twist test). **Goldbach is NOT proved.
MIN is NOT proved. MISS-SPEC is NOT proved. No literature result
below closes, or materially narrows, the gap.** Every claim labelled
PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT / FALSE.
2025–2026 arXiv items are labelled PREPRINT (unrefereed) and are
never load-bearing.

## 0. Target and the saving that must be bought

Normalisation as in `objective-spectral.md` §0–§3 [PROVED algebra /
HEURISTIC main term, prior DYAS]: $\mathscr L=-0.2025725\,W+E$,
$W=N/\log^2N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
smoothed correlation $\mathcal C_\phi$ with main term
$(\ln2-1)\mathfrak S(N)N/\log N$, and

$$\text{(MISS-SPEC)}\qquad
\limsup_{N\ \text{even}} E_{\rm spec}(N)/(2W\log N)\le 0.2025725-c,
\quad c>0,$$

uniformly in the single even integer $N$, one-sided, phases intact
[OPEN; EQUIVALENT at known strength to the minor-arc bound].
Provable today: $\limsup E/W\le2.8432$, factor $14.04$ over the
needed $0.2025725$, sign unseen [PROVED, prior DYAS]. The schematic
spectral form [HEURISTIC schematic, prior DYAS] is

$$E_{\rm spec}(N)\approx N^{1/2}\sum_j\widetilde\Phi(t_j)\,
\frac{\lambda_j(N)\,\mathcal A_j\mathcal B_j}{L(1,\psi_j,\mathrm{Ad})}
+\text{hol}+\text{Eis},$$

$\mathcal A_j\approx\sum_{D\le N^{j/k}}\mu_{\le z_0}^{*j}(D)
\lambda_j(D)D^{-1/2}$ a truncated inverse $L$-value (mollifier),
$\mathcal B_j\approx L(1/2,\psi_j)\times(\text{sieve factor})$,
spectral window $|t_j|\lesssim T_j=N^{j/(2k)}$, family size
$\asymp T_j^2=N^{j/k}$ (Weyl law). Cauchy–Schwarz with RMS-$O(1)$
inputs gives the optimistic scaling
$|E_j|\lesssim N^{1/2+j/k}(\log N)^{O(1)}$ [HEURISTIC scaling from
PROVED inputs], against needed $N/\log N$. Hence the saving that
any literature input must supply, on top of that scaling, is

| HB piece ($k=3$) | scaling | saving needed |
|---|---:|---:|
| $j=1$ | $N^{5/6}$ | none (passes by $N^{1/6}$) |
| $j=2$ | $N^{7/6}$ | $N^{-1/6}\log N$ |
| $j=3$; worst piece $j=k$ for every $k$ | $N^{3/2}$ | $N^{-1/2}\log N$ |

and then one-sidedly with constant $<1$ relative to main. Two
warnings already in prior DYAS and confirmed below: (i) the scaling
is optimistic — the one-coefficient sum
$\sum_{|t_j|\le T}|\lambda_j(N)|^2/L(1,\mathrm{Ad})$ is only known
$\ll T^2+N$ (§2.1), so even $j=1$ "passing" is not a proved bound;
(ii) every bound in the literature below is absolute-value and
family-averaged, so none sees the sign at a single $N$.

## 1. The gate: twist test applied to every literature idea

Gate (parity-duality-audit §3.6, criterion 3): a route is
non-circular only if some input is **false on the parity-twist
countermodel** $G'=0$, $S'=0.9152W$, $\mathscr L'/W=+0.9152$
(the $1+\lambda$ twist: rough complements never prime, all
semiprime-like). If every input remains true on the countermodel,
the route is Type-I in disguise and cannot cross the sign line
[PROVED abstract ceiling, prior DYAS]. Applied to the spectral
literature, the verdict is uniform and structural:

- **Identities** (Kuznetsov, Voronoi, $\delta$-symbol, Motohashi,
  BHKM, Blomer–Khan reciprocity) are exact statements about
  automorphic forms / divisor functions. They are true on the
  countermodel because they never mention $\lambda$ (Liouville).
  They pass the gate only insofar as the coefficients fed into
  them encode the $\mu/\lambda$ signs *jointly and without
  absolute values* — i.e. only through $\mathcal A_j$ with its
  $\mu$-signs retained and correlated against
  $\lambda_j(N)\mathcal B_j$. The moment a proof replaces
  $\mathcal A_j$ by $|\mathcal A_j|$, $\sum_D|a_D|^2$, or
  $L(1/2,\psi_j)^2\ge0$ positivity, the twist becomes invisible:
  on the countermodel $\mathcal B_j$ acquires an extra
  Eisenstein-like positive piece and every absolute bound in this
  note continues to hold verbatim, while $\mathscr L'/W=+0.9152$.
  **Absolute-value spectral bounds are Type-I in disguise for
  this problem** [PROVED identification].
- **Inequalities** (spectral large sieve, subconvexity, cubic /
  fourth / sixth moments, Kim–Sarnak, bilinear Kloosterman) are
  likewise twist-blind as stated: their hypotheses are about
  arbitrary coefficient sequences or $L$-values, all satisfied
  under the twist. None contains an input false for
  $G'=0,S'=0.9152W$. They can only ever bound $|E_{\rm spec}|$ on
  family average; they cannot, alone or combined, produce the
  one-sided constant $<0.2025725$ [PROVED identification].
- The **only** literature-shaped object that visibly breaks on the
  countermodel is a signed, $\mu$-mollified negative-moment
  estimate (§4): under the twist, $\mathcal A_j\mathcal B_j'$
  is $\approx1+(\text{positive Eisenstein contribution})$ instead
  of $\approx1$ with cancellation against $\lambda_j(N)$, so a
  one-sided bound of the required strength is false there.
  That is precisely why it is OPEN and equivalent-strength.

Dead routes, not revived anywhere below [PROVED obstructions,
prior DYAS]: amplifier over forms (singles out a form, target is
the integer $N$); amplifier/averaging over shifts $N'$ (RMS-to-
pointwise loses $\sqrt H$); GRH/EH $\theta$-only distribution
(sieve ceiling $f(1.5)=0$, EH still $E/W\le1.5229$, factor $7.52$);
positivity from $L(1/2,\psi_j)^2$ ($\mathcal A_j$ destroys it);
Motohashi's $\tau\tau$ identity with $\lambda$ substituted
(no such identity, §3.3); tuning $k$, $Q$, $\phi$, or the spectral
window (§2.2 — all cancel or trade against themselves).

## 2. Core sub-problem 1: mollifier/family ratio, large-sieve balance, decoupling, slack

### 2.1 Spectral large sieve: exact statement, balance point, one-coefficient slack

Deshouillers–Iwaniec spectral large sieve [PROVED lit.]: for
$T,M\ge1$, $a_m$ supported on $M\le m\le2M$, all three of the
holomorphic, Maass and Eisenstein quantities
$\sum_{|t_f|\le T}\cosh(\pi t_f)^{-1}\bigl|\sum_m a_m\sqrt m\,
\rho_f(\pm m)\bigr|^2$ (and analogues) are
$\ll M^\varepsilon(T^2+M)\sum_m|a_m|^2$. At level $q$ the second
term improves to $M^{1+\varepsilon}/q$ in the usual formulation.
Jutila's local form restricts to $K\le t_j\le K+\Delta$ with bound
of shape $(K\Delta+M)\|a\|^2$ [PROVED lit.] — narrowing $\Delta$
shrinks only the first term; the $M$ term is untouched.

In DYAS scaling $\mathcal A_j$ has coefficient length
$M=N^{j/k}$ and family size $T_j^2=N^{j/k}$: **exact balance**
$M=T^2$, bound $2M^{1+\varepsilon}\|a\|^2$, RMS
$\mathcal A_j\asymp(\log N)^{O(1)}$, zero power extracted, and the
$\mu$-signs discarded in $|a_D|^2$ [PROVED arithmetic]. The $M$
term is sharp for arbitrary sequences (align $a_m$ with
$\overline{\lambda_{j_0}(m)}$ for one form in the family), and the
$T^2$ term is sharp by Weyl-law counting; no constant-factor or
$M^\varepsilon$-factor improvement is available or would help —
a power is needed [PROVED lit. + identification].

One-coefficient slack is real but not a literature input: with a
single coefficient at $m=N$ the large sieve gives only
$\sum_{|t_j|\le T}|\lambda_j(N)|^2/L(1,\mathrm{Ad})\ll T^2+N$,
and trace-formula lemmas in the literature state the same shape,
e.g. $\sum_j\lambda_j(p^2)^2\zeta(2)L(1,\mathrm{sym}^2\psi_j)^{-1}
e^{-t_j/T}=T^2/6+O_\varepsilon(T^{1+\varepsilon}p^\varepsilon+
p^{1+\varepsilon})$ [PROVED lit.]. For $T_j^2\ll N$ (every piece
except $j=k$) the error $N$ dominates the diagonal $T^2$; recovering
$\asymp T^2$ requires exploiting transform decay and the correlation
of $\lambda_j(N)$ with $\mathcal A_j$ jointly — which is part of
MISS-SPEC, not a known theorem [OPEN]. Quantifier check: a bound
$\sum_{|t_j|\le T}|\lambda_j(N)|^2\ll T^2$ at $T=O(1)$ would imply
Ramanujan-strength control of individual $\lambda_j(N)$; the
literature error term $N^{1+\varepsilon}$ is not an oversight.

Post-2024 movement here is confined to the **exceptional**
spectrum: Pascadi's large sieve inequalities for exceptional Maass
forms (Forum Math. Pi 14 (2026), arXiv:2404.04239) give the first
savings at sequence length $\approx$ level for sequences with
sparse Fourier transform, and his Nov 2026 preprint adds a
level-averaged exceptional large sieve. Hypotheses: exceptional
forms only ($t_j\in i(0,7/64]$), special coefficient structure,
averaging over levels in the newer version. DYAS bottleneck is
the generic spectrum at balance $M=T^2$ with a single fixed $N$;
exceptional terms were already $\ll N^{1/2+7/64}$ and not the
bottleneck [PROVED identification]. **Gap narrowed: no.**

### 2.2 $k$/$Q$/window/$\phi$ decoupling: all cancel

[DERIVED scaling, from the proved $\delta$/Voronoi/Kuznetsov
machinery; no literature theorem is being quoted.]

- **$\delta$-parameter $Q$.** With $Q=N^\theta$, moduli
  $c\lesssim Q$, Voronoi dual length $u\ll q^2/X\asymp Q^2D/N$
  ($X\asymp N/D$), Kuznetsov argument $\sqrt{Nw}/c$ with
  $w\asymp u$: $\sqrt{N\cdot Q^2D/N}/Q=\sqrt D$. $Q$ cancels
  exactly; $T_j=\sqrt D\le N^{j/(2k)}$ for every $\theta$.
  The $\delta$-identity itself,
  $\delta(n,0)=c_QQ^{-2}\sum_q\sum_{a\bmod q}^*e(an/q)
  g(q/Q,n/Q^2)$, $c_Q=1+O_A(Q^{-A})$ [PROVED lit., Heath–Brown
  form of DFI], is exact for all $Q>1$ and buys no saving.
- **HB order $k$.** Piece $j$ has $D\le N^{j/k}$,
  $T_j\le N^{j/(2k)}$, scaling $N^{1/2+j/k}$. Pieces with
  $j/k>1/2$ overshoot for every $k$; worst piece $j=k$ always
  has $D\le N$, $T\le N^{1/2}$, overshoot $N^{1/2}$. Large $k$
  makes each $\mu$-variable short ($\le N^{1/k}$) but the
  product in piece $k$ is still $\le N$ with all free divisor
  variables bounded — there is no long automorphic variable
  left to dualise (§3.2). $k$ redistributes the overshoot; it
  does not remove it.
- **Spectral window.** Localising $\widetilde\Phi$ to a window
  of width $\Delta$ at height $K$ reduces the family to
  $\asymp K\Delta$ forms, but admissible test functions must
  decay ($h(t)\ll(1+|t|)^{-15}$ in Blomer–Khan's normalisation
  [PROVED lit.]) and Motohashi-type transforms go deeper into
  the spectrum the more oscillatory the test function is
  [PROVED lit., BHKM §1.1]. Narrowing the window forces
  oscillation in $\phi$/$h$, which re-enters as dual length.
  The local large sieve $(K\Delta+M)$ makes the trade explicit:
  at balance $M=T^2$ the $M$ term already dominates any
  $\Delta$-gain.
- **Smoothing $\phi$.** Fixed smooth $\phi$ costs only constants
  and logs; narrowing $\phi$ to width $\delta$ shrinks the main
  term by $\delta$ while derivative losses $\delta^{-A}$ widen
  every transform; unsmoothing $\phi\to\mathbf1_{(0,1/2)}$
  re-imports endpoint strips provable only at
  $O(\delta\log N\cdot W)$ against $O(\delta W)$ needed
  [PROVED bound scale, prior DYAS]. $\phi$ is not a free
  parameter that buys a power.

### 2.3 Mollifier/family ratio 1 vs BHKM 1/4

BHKM Theorem 4 [PROVED lit.]: $q$ prime, $1\le M\le q^{1/4}$,
$a(m)$ supported on squarefree $m\le M$, then
$\sum_{\chi\bmod q}|L(1/2,\chi)|^4\bigl|\sum_{m\le M}a(m)\chi(m)
\bigr|^2\ll_\varepsilon\|a\|_\infty(Mq)^{1+\varepsilon}$ — sharp
fourth moment twisted by the **square** of a Dirichlet polynomial
of length $q^{1/4}$ against family size $\asymp q$: ratio
exponent $1/4$. Watt's zeta analogue has the same $M\le T^{1/4}$
[PROVED lit., quoted in BHKM §1.3]. BHKM Theorem 1 is the exact
reciprocity behind it: $q$ prime, $(ab,q)=(a,b)=1$, $a,b$
squarefree, $a\asymp b$, $1/2\le\Re s\le\Re u<3/4$, spectral side
of level $ab$ only — the pair (level, weight arithmetic) swaps
$(q,ab)\leftrightarrow(ab,q)$ [PROVED lit.].

DYAS ratio: mollifier length $N^{j/k}$, family size $N^{j/k}$,
ratio exponent $1$ — excess $3/4$ in family units over BHKM.
Shortening $\mathcal A_j$ to family$^{1/4}=N^{j/(4k)}$ is not
available: $\mathcal A_j$ is not a chosen mollifier, it is the
forced Heath–Brown $\mu$-truncation; truncating it further
breaks the identity $\Lambda=\sum_j(-1)^{j-1}\binom kj
\mu_{\le z_0}^{*j}*\log*\mathbf1^{*(j-1)}$ and the discarded
tail is main-term scale (parity content) [PROVED identification].
Hypothesis mismatches compound: BHKM polynomial is over
characters $\chi(m)$ with squarefree support and $\|a\|_\infty$
control, bound absolute; DYAS needs $\lambda_j(D)$ with
$\mu$-convolution coefficients, an extra twist $\lambda_j(N)$
with $N$ as large as the family squared, and a sign. **No
BHKM-type theorem applies at ratio 1, and ratio 1/4 cannot be
reached without destroying the object** [OPEN].

## 3. Core sub-problems 2–3: joint HB sum; no Motohashi identity for $\lambda$

### 3.1 Motohashi / BHKM / Blomer–Khan: exact statements

- **Motohashi** [PROVED lit.]: for nice test function $F$,
  $\int|\zeta(1/2+it)|^4F(t)dt=\text{main}+\sum_j
  L(1/2,\psi_j)^3\check F(t_j)+\text{hol}+\text{Eis}$, via the
  shifted convolution $\sum_n\tau(n)\tau(n+h)$. It works because
  $\tau$ is Eisenstein coefficients. Inverted (Ivić) it gives
  Weyl-type subconvexity for $L(1/2,\psi_j)$ (§3.4).
- **BHKM** [PROVED lit.]: Motohashi generalised to Dirichlet
  $L$-functions mod prime $q$ with non-archimedean test function
  (Theorem 1 above); sixth moment averaged over levels
  $q\le Q$ sharp in $Q$ (Theorem 2, $T$-aspect merely
  polynomial); Corollary 3: fifth moment
  $\sum_{f\in\mathcal B^*(q)}L(1/2,f)^5e^{-t_f^2}\ll
  q^{1+\theta/3+\varepsilon}$, hence level-aspect
  $L(1/2,\psi)\ll_{t_\psi,\varepsilon}q^{1/5+\theta/15+\varepsilon}
  \ll q^{0.2073}$ at $\theta=7/64$ — the level-aspect record
  quoted there, improving Blomer–Khan's $0.217$.
- **Blomer–Khan** [PROVED lit.]: $q,\ell$ distinct odd primes
  (Theorem 1: $(q,\ell)=1$, $1/2\le\Re s\le\Re w<3/4$, $F$
  cuspidal or minimal Eisenstein on $SL_3$),
  $\sum_{f\text{ level }q}L(1/2,f)^4\lambda_f(\ell)
  \rightsquigarrow\sum_{f\text{ level }\ell}L(1/2,f)^4
  \lambda_f(q)$, main term $\ll\ell^{\theta-1+\varepsilon}+
  q^{\theta-1+\varepsilon}$. Theorem 2 ($q$ prime, $(\ell,q)=1$):
  twisted fourth moment $\ll(q\ell)^\varepsilon
  (q\ell^{-1/2}+q^{1/2+\vartheta}\ell^{1/2})$, optimal for
  $\ell\le q^{1/2}$ modulo Ramanujan. Theorem 3: fifth moment
  $\ll q^{1+\vartheta+\varepsilon}$, so
  $L(1/2,f)\ll q^{(1+\vartheta)/5}\approx q^{0.221}$.
  Theorem 4 ($q$ squarefree, $(6,q)=1$):
  $L(1/2,f)\ll q^{1/4-(1-2\vartheta)/24+\varepsilon}\approx
  q^{0.217}$ at $\vartheta=7/64$, archimedean parameter fixed.

Gate: all three are exact identities / absolute moment bounds for
automorphic $L$-functions, true on the twist countermodel, with
family averaging over characters or forms of level $q$ and twist
$\ell\le q^{1/2}$ in the useful range. DYAS would need the trade
with twist $=N$ against family $T_j^2\le N$: the dual family is
not smaller, there is nowhere for reciprocity to move the deficit
[PROVED identification]. Post-2024 reciprocity generalisations
(Kwan's GL(3)$\times$GL(2) spectral moment formulae I–III,
2024–2025; Wu's adelic Motohashi generalisation, 2025;
Fourier-analytic unification preprints, 2026) widen the class of
identities — cuspidal/Eisenstein/twisted, number fields,
non-split toric variants — but every one is still an identity
between moments of automorphic $L$-functions with test-function
hypotheses, absolute in application, and none has a
$\lambda$-correlation or a negative moment as either side
[PROVED lit. as to scope; 2026 items PREPRINT].

### 3.2 Joint alternating HB sum, worst piece $j=k$

The Heath–Brown identity $\Lambda(n)=\sum_{j=1}^k(-1)^{j-1}
\binom kj(\mu_{\le z}^{*j}*\ell*\mathbf1^{*(j-1)})(n)$,
$z=x^{1/k}$, $n\le x$ [PROVED lit.] is exact, and its pieces
cancel jointly: each polar main term is $\gg N/\log N$ and only
the alternating sum gives $\Lambda$'s main term. In classical
applications (Bombieri–Vinogradov, Type I/II) pieces are grouped
so that either a long free variable survives (Type I) or both
bilinear variables are long (Type II), and each group is estimated
separately against a modulus average. Here there is no modulus
average — the shift is the single integer $N$ — and in the worst
piece $j=k$ every $\mu$-variable is $\le N^{1/k}$, their product
$D$ ranges to $N$, and the divisor-like cofactor is bounded:
grouping $\mu$-variables into two blocks of size $\approx
N^{1/2}$ does not create an automorphic coefficient, because a
partial $\mu$-convolution times a divisor function has no Voronoi
formula [PROVED identification]. No literature theorem bounds
the joint alternating sum below the sum of piece bounds in this
fixed-shift, no-average setting; that joint cancellation *is*
the parity content [OPEN]. Twist gate: estimating pieces
separately by absolute values is twist-blind; the joint signed
sum is exactly what the countermodel falsifies ($G'=0$), so any
sufficient joint estimate is equivalent-strength input, not a
literature import.

Contrast that prices the obstruction: for the automorphic
analogue $\sum_{n\le X}\tau(n)\tau(n+h)$, Deshouillers–Iwaniec
give main term $+O(X^{2/3+\varepsilon})$ for fixed $h$
[PROVED lit.], and Topacogullari's $d_3$–$d$ shifted convolution
has error $O(x^{8/9+\varepsilon})$ uniformly for $h\ll x^{2/3}$,
smoothed $O(x^{5/6+\theta/3+\varepsilon})$ [PROVED lit.]. An
$X^{2/3}$-type error would pass MISS-SPEC with room to spare.
It is unavailable solely because $\Lambda\cdot b_N$ is not a
shifted convolution of automorphic coefficients: $\lambda$ has
Dirichlet series $\zeta(2s)/\zeta(s)$, $\Lambda$ has
$-\zeta'/\zeta$, neither is a GL(2) $L$-function [PROVED
identification].

### 3.3 No Motohashi identity for $\lambda$; negative-moment reciprocity OPEN

There is no Motohashi-type identity with Liouville $\lambda$ in
place of $\tau$ [FALSE as stated]: Motohashi/BHKM/Blomer–Khan all
start from a period / Rankin–Selberg integral of automorphic
forms, whose Dirichlet series are products of automorphic
$L$-functions; $\zeta(2s)/\zeta(s)$ is a ratio, and formally
substituting it produces a **negative moment**
$\sum_j\lambda_j(N)L(1/2,\psi_j)^{a-1}\widetilde\Phi(t_j)/
L(1,\mathrm{Ad})$ with mollifier $\mathcal A_j$ of length equal
to family size (§2.3), where moment theory needs length a small
power of family size. Literature on negative moments confirms
the distance: lower bounds for negative moments of quadratic
Dirichlet $L$-functions are proved only assuming Chowla
non-vanishing (and GRH for the prime subfamily), are lower
bounds, and concern GL(1) families [PROVED lit., conditional].
No upper bound, asymptotic, or reciprocity formula for a
$\lambda_j(N)$-twisted negative/mollified moment of GL(2)
$L$-values at family$^{1}$ mollifier length exists in the
literature searched [OPEN]. This is the exact missing theorem,
not a gap in citation.

### 3.4 Weyl subconvexity / cubic moments: exact exponents

Normalisation care: analytic conductor of a level-1 Maass form
is $\asymp(1+|t_f|)^2$; convexity $L(1/2,f)\ll C^{1/4}\asymp
|t_f|^{1/2}$, Weyl $C^{1/6}\asymp|t_f|^{1/3}$. (Any statement
$L(1/2,\psi_j)\ll(1+|t_j|)^{1/6}$ is a normalisation error;
$1/6$ is the exponent in $C$, resp. in $q$ or $t$ for Dirichlet
$L$-functions of conductor $q(1+|t|)$.) [PROVED arithmetic.]

- **Cubic moment, spectral aspect** [PROVED lit.]: Ivić's
  Lindelöf-on-average bound on short intervals,
  $\sum_{T\le t_f\le T+M}L(1/2,f)^3/L(1,\mathrm{sym}^2f)
  \ll_\varepsilon MT^{1+\varepsilon}$ (with Eisenstein sixth-
  moment term), whence by non-negativity Weyl
  $L(1/2,f)\ll|t_f|^{1/3+\varepsilon}$. Qi (2022) proves the
  full asymptotic $\sum_{t_f\le T}2L(1/2,f)^3/L(1,\mathrm{sym}^2f)
  +\frac2\pi\int_0^T|\zeta(1/2+it)|^6/|\zeta(1+2it)|^2dt
  =T^2P_3(\log T)+O(T^{1+\varepsilon})$, short intervals to
  length $T^\varepsilon$ [PROVED lit.]. Saving over convexity:
  $C^{-1/12}$; here $C\asymp T_j^2\le N$, so at most $N^{-1/12}$
  applied to one $L$-factor, against $N^{-1/6}$ needed already
  at $j=2$ and $N^{-1/2}$ at $j=k$ [PROVED arithmetic]. Even
  full Lindelöf ($C^{-1/4}$ saving, $N^{-1/4}$) leaves
  $N^{1/4}$ overshoot on the worst piece and says nothing about
  sign [CONDITIONAL arithmetic; Lindelöf OPEN].
- **Petrow–Young** [PROVED lit.]: cube-free conductor $q$,
  $\chi$ non-quadratic, cubic moment
  $\sum_fL(1/2,f\otimes\chi)^3+\int|L(1/2+it,\chi)|^6dt
  \ll_\varepsilon q^{1+\varepsilon}$ (hybrid form with
  $T^{1+\varepsilon}q^{1+\varepsilon}$), hence Weyl
  $L(1/2+it,\chi)\ll_\varepsilon q^{1/6+\varepsilon}
  (1+|t|)^{1/6+\varepsilon}$. Family average over twists;
  no fixed-shift content.
- **Hu–Petrow–Young (2025, PREPRINT / 2026 revision)**:
  Lindelöf-on-average cubic moment for specified local-component
  families, Weyl-strength subconvexity in square-full and depth
  aspects, incl. all cusp forms of level $p^2$ (previously only
  twists from level $p$). Genuine post-2024 progress in *which
  families* reach Weyl; exponent unchanged ($C^{1/6}$), family
  average unchanged, twist-blind. **Gap narrowed: no.**
- Level aspect records remain BHKM $q^{0.2073}$ / Blomer–Khan
  $q^{0.217}$ (§3.1), both short of Burgess $q^{3/16}=q^{0.1875}$,
  let alone Weyl $q^{1/6}$; in DYAS units a saving of at most
  $q^{-0.043}$ over convexity on one factor. 2025–2026
  GL(2)$\times$GL(2) / GL(3)$\times$GL(2) subconvexity
  preprints (Weyl in generic spectral range via short second
  moments; $L(1/2,\pi\otimes f)\ll k^{9/7+\varepsilon}$ vs
  convexity $k^{3/2}$ via scale-invariant $\delta$-method)
  concern Rankin–Selberg $L$-values of automorphic forms —
  twist-blind, family/spectral averaged, wrong $L$-function.
  **Gap narrowed: no.**

### 3.5 Bilinear Kloosterman fractions: DFI / Bettin–Chandee / 2026 preprints

Attribution correction: bilinear Kloosterman fractions are
Duke–Friedlander–Iwaniec (1997), not Deshouillers–Iwaniec;
DI (1982) is sums of Kloosterman sums / spectral large sieve,
the input the 2026 works now feed into the DFI amplification.
Exact balanced-case savings over trivial
$\|\alpha\|\|\beta\|\sqrt{MN}$, $M\asymp N$ (rename bilinear
length $X$ to avoid clash with DYAS $N$):

| result | saving | hypotheses | status |
|---|---:|---|---|
| DFI Thm 2 | $X^{1/48-o(1)}$ | fixed numerator $a$; arbitrary $\alpha,\beta$ | PROVED lit. |
| Bettin–Chandee Thm 1 | $X^{1/20-o(1)}$ ($X^{1/20}A^{3/20}$ with $a$-average) | arbitrary sequences | PROVED lit. |
| Dong–Robles–Zeindler | $X^{1/16-\varepsilon}$ ($X^{1/16}A^{1/8}$) | $a\ll X^{1/10}$, dyadic $m\sim M,n\sim N$, $(m,n)=1$ | PREPRINT 2026 (v3, Nov 2026) |
| Pascadi Thm 1.1/1.2 | $X^{1/12-o(1)}$ ($X^{1/12}A^{1/3}$, $A\ll X^{1/14}$) | $\lvert a\rvert\ll X^{4/3}$; arbitrary sequences; level-averaged exceptional large sieve | PREPRINT Nov 2026 |

Conjectured optimum is $X^{1/2-o(1)}$ (square-root cancellation,
largest singular value $\ll(M+N)^{1/2+o(1)}$) [OPEN conjecture,
stated in Pascadi]. Even granting Pascadi's $1/12$ and granting
applicability — both unproved here — it is short of the
$N^{-1/6}$ needed at $j=2$ by $N^{1/12}$ and of $N^{-1/2}$ at
$j=k$ by $N^{5/12}$ [PROVED arithmetic]. Applicability itself
fails the hypothesis check in the interesting range: the DYAS
numerator is the target $a=N$ itself, while bilinear length
$X\asymp D\le N^{2/3}$ at $j=2$ gives $X^{4/3}\le N^{8/9}<N$,
outside Pascadi's uniformity; and the DYAS sum is
$\sum_c c^{-1}S(-N,w;c)\Phi(4\pi\sqrt{Nw}/c)$, not
$\sum_{m,n}\alpha_m\beta_ne(a\bar m/n)$ — no literature theorem
identifies the two with $\mu$-convolution coefficients and fixed
shift [OPEN]. Twist gate: arbitrary-sequence bounds are
twist-blind by hypothesis. **This is the one post-2024 exponent
that moved ($1/20\to1/12$, preprint); it narrows a sub-gap that
is not the binding one, by less than the sub-gap.**

### 3.6 Kim–Sarnak; $\delta$/Voronoi hypotheses

Kim–Sarnak $\vartheta=7/64$: $|\lambda_j(n)|\le\tau(n)n^{7/64}$,
$|\Im t_j|\le7/64$ for Maass forms; $\vartheta=0$ holomorphic
(Deligne) [PROVED lit.; stated in Blomer–Khan and BHKM as
current record, no post-2024 improvement found]. It enters
DYAS only in exceptional-spectrum and $\lambda_j(q)$-type
losses, e.g. Blomer–Khan main term $q^{\theta-1+\varepsilon}$,
BHKM $q^{0.2073}$ via $\theta/15$. Setting $\vartheta=0$
(Selberg/Ramanujan, OPEN) would gain at most $N^{7/64}$ on
terms already not the bottleneck and nothing at the balance
point $M=T^2$ [PROVED arithmetic]. Not the gap.

$\delta$-method and Voronoi are exact identities under
smoothness hypotheses, not estimates: Heath–Brown $\delta$
(§2.2); Voronoi for divisor/automorphic coefficients requires
smooth compactly supported weight, $(a,c)=1$, and produces polar
main terms plus dual sum of length $\asymp c^2/X$ with Bessel
transform [PROVED lit.]. Hypotheses that bind in DYAS: the
weight must stay smooth (endpoint/unsmoothing loss, §2.2), the
coefficient must be automorphic/divisor-like (fails for
$\mu$-convolutions and $\rho_N$, §3.2), and dual length
$c^2/X$ is what forces $T_j=\sqrt D$ with no $Q$-freedom.
2024–2026 $\delta$-method variants (two-dimensional $\delta$
symbol; scale-invariant Heath–Brown $\delta$ for
GL(3)$\times$GL(2)) are exact-detection refinements for other
problems; none changes dual-length arithmetic here [PREPRINT /
PROVED lit. as to scope].

## 4. Strongest bet: $\lambda$ negative moment with short mollifier

The only route that passes the twist gate in principle, and the
strongest bet this audit can name, is to prove the signed
mollified negative-moment estimate directly, with the mollifier
shortened into the regime where moment technology has traction,
and to pay for the shortening honestly. Precisely, the open
statement that would matter [OPEN; EQUIVALENT-strength unless
the tail estimate below is proved independently]:

> **(NEG-MOLL)** Uniformly in even $N$ and in the window
> $T=T_j$, with short mollifier
> $\mathcal M_j=\sum_{D\le T^{1/2}}\mu(D)\lambda_j(D)D^{-1/2}
> w(D/T^{1/2})$ (length family$^{1/4}$, BHKM ratio),
> $$\sum_j\widetilde\Phi(t_j)\,
> \frac{\lambda_j(N)\,\mathcal M_j\,L(1/2,\psi_j)}
> {L(1,\psi_j,\mathrm{Ad})}\ll T^{2-\delta}
> \quad\text{one-sidedly in the assembled }E_{\rm spec},$$
> **and** the replacement of the full $\mathcal A_j$ (length
> $T^2$) by $\mathcal M_j$ changes $E_{\rm spec}(N)$ by
> $o(N/\log N)$ uniformly in $N$.

Why this is the bet: (i) $\mu$-signs in $\mathcal M_j$ plus the
$\lambda_j(N)$ twist make the estimate false on the
$G'=0,S'=0.9152W$ countermodel, so it is not Type-I in disguise;
(ii) at family$^{1/4}$ mollifier length, Hecke relations
$\lambda_j(N)\lambda_j(D)=\sum_{d\mid(N,D)}\lambda_j(ND/d^2)$
turn the summand into a short Dirichlet polynomial in
$\lambda_j(\cdot)$ at arguments $\lesssim NT^{1/2}$, the shape
Kuznetsov/Petersson plus reciprocity can in principle dualise,
as in BHKM/Blomer–Khan; (iii) random-sign heuristic predicts
$\approx T$ (square-root cancellation over family $T^2$), so
$T^{2-\delta}$ asks for far less than the truth — the deficit
is purely that no theorem currently decorrelates
$\lambda_j(N)$ from $\mathcal M_jL(1/2,\psi_j)$ across the family
at fixed $N$ [HEURISTIC]. Why it is still OPEN and possibly
equivalent: the tail $\mathcal A_j-\mathcal M_j$ is the same
parity-bearing object at longer length; bounding its
contribution is joint-HB cancellation (§3.2) restated. Any
proof of (NEG-MOLL) that assumes the tail bound, or that
averages over $N$, or that drops to absolute values, fails the
gate and revives a dead route. No literature result proves
either clause; negative-moment literature is conditional,
lower-bound, GL(1) (§3.3).

## 5. Post-2024 audit: did anything narrow the gap?

| post-2024 item | exponent/scope change | narrows MISS-SPEC gap? |
|---|---|---|
| Pascadi exceptional large sieve (2024/2026, refereed) | first savings, exceptional spectrum, sparse-Fourier sequences, length $\approx$ level | No — exceptional not bottleneck; hypotheses exclude fixed-$N$ generic spectrum |
| Pascadi smooth numbers / DI optimisation (2025) | moduli $x^{66/107}$, $\theta$-aspect optimisation of DI Thm 11 | No — distribution in AP, twist-blind |
| Dong–Robles–Zeindler bilinear Kloosterman (2026 PREPRINT) | $1/20\to1/16$ balanced saving | No — still $<1/6$ needed at $j=2$; applicability OPEN |
| Pascadi bilinear/trilinear Kloosterman (Nov 2026 PREPRINT) | $1/16\to1/12$, $\lvert a\rvert\ll X^{4/3}$ | No — short by $N^{1/12}$ ($j=2$) / $N^{5/12}$ ($j=k$) even if applicable; hypothesis fails at $j=2$ |
| Hu–Petrow–Young cubic moment (2025 PREPRINT) | Weyl $C^{1/6}$ extended to square-full/depth families, level $p^2$ | No — exponent and family-average unchanged |
| Kwan I–III, Wu, Yang reciprocity (2024–2026) | wider Motohashi/Blomer–Khan identity classes | No — identities between automorphic moments; no $\lambda$/negative moment |
| GL(2)$\times$GL(2), GL(3)$\times$GL(2) subconvexity (2025–2026 PREPRINTS) | Weyl generic range; $k^{9/7}$ vs $k^{3/2}$ | No — Rankin–Selberg values, twist-blind |
| Kim–Sarnak $\vartheta$ | still $7/64$ | No movement |

Net: the only exponent that moved toward a needed saving is
bilinear Kloosterman $1/20\to1/12$ (unrefereed), and it remains
below the smallest needed saving $1/6$ with hypotheses that do
not cover the DYAS sum. Provable $\limsup E/W\le2.8432$ (factor
$14.04$, sign unseen) is unchanged by the 2025–2026 literature
[PROVED assessment].

## 6. Verdict

Exact literature, gated: spectral large sieve is at its balance
point $M=T^2$ with sharp terms and a one-coefficient error
$O(N)$ that makes even the optimistic Cauchy scaling unproved;
mollifier/family ratio is $1$ against BHKM's $1/4$, and
shortening destroys the Heath–Brown identity; $k$, $Q$, window
and $\phi$ all cancel or self-trade; joint alternating HB
cancellation at fixed shift has no literature theorem and is
the parity content; Motohashi/BHKM/Blomer–Khan are exact
automorphic-moment identities with no $\lambda$ analogue, the
formal analogue being an OPEN negative moment at impossible
mollifier length; Weyl/cubic saving is $N^{-1/12}$ at best
against $N^{-1/6}$–$N^{-1/2}$ needed, Lindelöf itself
insufficient on the worst piece; bilinear Kloosterman saving
is $1/20$ refereed, $1/12$ preprint, hypothesis-mismatched;
Kim–Sarnak $7/64$ is not the bottleneck; $\delta$/Voronoi are
exact with smoothness/automorphy hypotheses that bind. Every
absolute-value, family-averaged input is true on the
$G'=0,S'=0.9152W$ countermodel and therefore Type-I in disguise
for MIN. **MISS-SPEC, MIN, separation and Goldbach remain
unproved; the strongest bet is (NEG-MOLL), the signed
$\lambda$ negative moment with short (family$^{1/4}$) mollifier,
whose tail clause is currently equivalent-strength.**

## Claim ledger

| Claim | Label |
|---|---|
| MISS-SPEC target, $2.8432$ vs $0.2025725-c$, factor $14.04$ | OPEN target; PROVED arithmetic (prior DYAS) |
| Piece scalings $N^{1/2+j/k}$, needed savings $N^{-1/6}$, $N^{-1/2}$ | HEURISTIC scaling from PROVED inputs |
| Spectral large sieve $M^\varepsilon(T^2+M)$; local $(K\Delta+M)$; balance $M=T^2$ | PROVED lit.; PROVED arithmetic |
| One-coefficient sum known only $\ll T^2+N$; $T^2$ recovery | PROVED lit.; OPEN |
| $Q$ cancels, $T_j=\sqrt D$; $k$ worst piece invariant; window/$\phi$ self-trade | DERIVED scaling |
| BHKM Thm 1/2/4, Cor 3 ($q^{0.2073}$); mollifier ratio $1/4$ vs DYAS $1$ | PROVED lit.; PROVED identification |
| Blomer–Khan Thm 1–4 ($q^{0.217}$, $q^{0.221}$, twisted 4th moment) | PROVED lit. |
| Motohashi $\tau\tau$ identity; $\lambda$ analogue | PROVED lit.; FALSE as stated |
| Joint HB cancellation at fixed shift from literature | OPEN (no such theorem) |
| DI shifted divisor $O(X^{2/3+\varepsilon})$; $d_3$–$d$ $O(x^{8/9+\varepsilon})$ | PROVED lit. |
| Cubic moment short interval $MT^{1+\varepsilon}$; Weyl $C^{1/6}$, saving $N^{-1/12}$ | PROVED lit.; PROVED arithmetic |
| Petrow–Young Weyl $q^{1/6}(1+|t|)^{1/6}$, cube-free $q$ | PROVED lit. |
| Hu–Petrow–Young square-full Weyl | PREPRINT 2025 |
| Bilinear Kloosterman $1/48$ DFI, $1/20$ Bettin–Chandee | PROVED lit. |
| Bilinear $1/16$ DRZ, $1/12$ Pascadi | PREPRINT 2026, not relied on |
| Kim–Sarnak $\vartheta=7/64$, no improvement found | PROVED lit. |
| $\delta$/Voronoi exact under smoothness/automorphy hypotheses | PROVED lit. |
| Absolute/family-averaged inputs true on twist countermodel | PROVED identification |
| (NEG-MOLL) short-mollifier negative moment + tail | OPEN; tail EQUIVALENT-strength |
| Post-2024 literature narrows MISS-SPEC gap | FALSE (assessment above) |

## Sources

Internal (DYAS): `objective-spectral.md` (MISS-SPEC, scaling,
ratio $1$ vs $1/4$, lines 393–438), `parity-duality-audit.md`
lines 357–392 (twist test, constants $0.9152/2.8432/14.04$).

External (web search / page fetch, 14 Dec 2026; URLs verbatim):

- Spectral large sieve (Deshouillers–Iwaniec) as stated in
  Blomer, triple divisor correlations, $M^\varepsilon(T^2+M)$:
  https://arxiv.org/pdf/1512.03278 ; local Jutila form:
  https://arxiv.org/pdf/2410.04637
- One-coefficient trace lemma, error $O(p^{1+\varepsilon})$:
  https://arxiv.org/html/2108.04968v4
- BHKM, Motohashi for Dirichlet $L$-functions, Thm 1/2/4,
  Cor 3, polynomial length $q^{1/4}$, $q^{0.2073}$:
  https://arxiv.org/pdf/1902.07042
- Blomer–Khan, spectral reciprocity, Thm 1–4, $\vartheta=7/64$,
  $q^{1/4-(1-2\vartheta)/24}$: https://arxiv.org/pdf/1706.01245
- Nelson, cubic moment / Motohashi-type identities, Weyl bounds:
  https://arxiv.org/pdf/1911.06310
- Qi, strong Ivić cubic moment asymptotic, error $O(T^{1+\varepsilon})$:
  https://arxiv.org/pdf/2201.03198
- Petrow–Young, Weyl bound cube-free conductor:
  https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1811/1811.02452v2.pdf
- Hu–Petrow–Young, cubic moment local-component families,
  square-full Weyl (PREPRINT): https://arxiv.org/pdf/2506.14741
- Bilinear Kloosterman fractions: DFI original:
  https://www.math.ucla.edu/~wdduke/preprints/bilinear.pdf ;
  Dong–Robles–Zeindler $X^{1/16}$ (PREPRINT):
  https://arxiv.org/abs/2601.00292v3 ; Pascadi $X^{1/12}$,
  Thm 1.1/1.2 (PREPRINT): https://arxiv.org/html/2611.34917
- Pascadi, exceptional Maass large sieve:
  https://arxiv.org/pdf/2404.04239 ;
  https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/large-sieve-inequalities-for-exceptional-maass-forms-and-the-greatest-prime-factor-of-n21/DC9B30CB4824955671C7B018C473863A
- Shifted divisor: Deshouillers–Iwaniec $O(X^{2/3+\varepsilon})$
  as surveyed: https://arxiv.org/pdf/1502.06067 ;
  Topacogullari $d_3$–$d$, Voronoi statements:
  http://arxiv.org/pdf/1506.02608v1
- $\delta$-method, Heath–Brown form, $c_Q=1+O_A(Q^{-A})$:
  https://arxiv.org/pdf/1605.05625 ; scale-invariant variant
  (PREPRINT): https://arxiv.org/html/2612.09870v1
- Kwan, spectral moment formulae GL(3)$\times$GL(2) II/III:
  https://arxiv.org/pdf/2310.09419 ;
  https://arxiv.org/pdf/2311.15417
- GL(2)$\times$GL(2) Weyl via short moments (PREPRINT):
  https://arxiv.org/html/2610.27804v1
- Negative moments, quadratic Dirichlet, conditional lower bounds:
  https://arxiv.org/pdf/2203.06845 ; Liouville/Chowla variants,
  $\zeta(2s)/\zeta(s)$: https://arxiv.org/html/2501.10962v1
