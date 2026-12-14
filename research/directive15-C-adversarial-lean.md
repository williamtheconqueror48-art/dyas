# DYAS Directive 15-C — Spectral route: adversarial audit + Lean

DYAS internal, 14 Dec 2026. Fragment C of Directive 15: parity
twist / circularity / uniformity / constants audit of the spectral
route (Heath–Brown + δ-method + Voronoi + Kuznetsov, MISS-SPEC),
adversarial coefficient sequences, quantifier mismatch, and the
Lean status. Inputs: `objective-spectral.md`,
`liouville-limit-obstruction-spectral.md`, `minimum-theorem.md` §3,
`bilinear-closure.md` §5, `bilinear-main-structure.md` (twist test),
`parity-duality-audit.md` §§3.5–3.6 (gate criteria), Directive 11
(Fourier/minor-arc), Directive 12-C (spectral graph, killed — a
different "spectral", not this one). **Goldbach is NOT proved. MIN
is NOT proved. BIL-MAIN is NOT proved. MISS-SPEC is NOT proved.**
Labels: PROVED / CONDITIONAL / HEURISTIC / OPEN / EQUIVALENT /
FALSE / MODEL, as in prior DYAS.

## 0. Verdict, up front

The spectral route is the closest **non-circular reformulation**
and is **not close in constants, quantifier, or sign**. Adversarial
summary, each item developed below:

1. **Gate failure as it stands.** Every input currently available
   to the spectral argument — Kuznetsov identity, spectral large
   sieve, Weyl law, Kim–Sarnak, cubic/fourth moments, subconvexity,
   reciprocity, bilinear Kloosterman savings — is either an exact
   identity or a coefficient-agnostic bound: it holds verbatim for
   adversarial coefficient sequences (sign-flipped, |μ|-replaced,
   twist-aligned) for which the conclusion is false. By the twist
   test (`parity-duality-audit.md` §3.6(3)) an argument using only
   those inputs is **Type-I in disguise**, however automorphic its
   clothing. The one input that *is* false in the countermodel
   $G'=0$, $S'=0.9152W$ is MISS-SPEC itself (equivalently BIL-MAIN,
   equivalently the one-sided minor-arc bound) — which is
   EQUIVALENT-TO-MIN modulo the main term (§6, Lean
   `missSpec_of_min`). Naming it is honest; assuming it unlabelled
   is CIRCULAR.
2. **Four core sub-problems, none has an escape on the market:**
   mollifier-to-family ratio $1$ vs the $1/4$ moment theory needs;
   large sieve exactly at balance $M=T^2$ (diagonal bound, signs
   discarded); joint alternating sum over Heath–Brown pieces with
   worst piece $j=k$ present for every $k$ (overshoot $N^{1/2}$);
   no Motohashi transplant for Liouville $\lambda$ — the formal
   analogue is a **negative moment** with truncated-inverse
   coefficients $\mathcal A_j$, sign-indefinite, where Motohashi's
   $L(1/2,\psi_j)^2\ge0$ positivity is destroyed (§§2–3).
3. **Quantifier mismatch is structural, not technical:** all
   spectral bounds are family averages / RMS / absolute values;
   MIN is $\forall$ even $N\ge N_0$, one-sided, constant
   $<0.2025725$ in $E/W$. Average $\not\Rightarrow$ pointwise and
   per-form $\not\Rightarrow$ uniform are finite counterexamples,
   formalised (§5, Lean).
4. **Spectrum independence is genuinely non-circular as a
   reformulation and buys nothing as an estimate.** The spectrum
   of $SL_2(\mathbb Z)$ is defined independently of Goldbach; the
   exact identity relocates $\mathscr L(N)$ onto it. But the
   relocated statement at the needed strength is equivalent to
   MIN, and every proved theorem about that spectrum is
   parity-blind in the precise sense of (1) (§6).

Lean: new module `lean/DyasResearch/Directive15.lean` (30
theorems, wired into `DyasResearch.lean`; full `lake build` clean,
56 jobs, Lean 4.36.0 core, no Mathlib; `#print axioms` standard
only — propext / Classical.choice / Quot.sound or subsets, no
sorryAx). It formalises **only exact finite/conditional algebra**:
coefficient replacement, sign-flip and $L^2$ blindness, mollifier
extension, exponent arithmetic, twist falsity, MISS-SPEC $\Rightarrow$
MIN and the converse equivalence, quantifier counterexamples,
constants arithmetic. **The MISS-SPEC / Motohashi analytic estimate
is not formalised** — it appears only as an explicit hypothesis
definition (`MissSpec15`, aliasing `Statements.SpectralEstimate`),
never asserted. §8 inventories existing modules.

## 1. Setup and constants audit

$N$ even, $z=N^{1/3}$, $\mathscr L(N)=S(N)-G(N)$,
$W(N)=N\log^{-2}N\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
$C_2=0.6601618\ldots$ [PROVED definitions, prior DYAS].
Heuristic [HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.2025725$,
$G/W\to C_2$, $S/W\to C_2\ln2=0.4575893$, $R/W\to1.1177511$.
Provable [PROVED]: $|\mathscr L|\le R\le2.6406W$ (limsup form),
sign unknown.

**(MIN)** $\mathscr L(N)\le-cW(N)$, some $c>0$, all large even $N$.
With $\mathscr L=-0.2025725W+E(N)$ [PROVED algebra],

$$\text{(MIN)}\iff \limsup_{N\text{ even}} E(N)/W(N)\le
0.2025725-c\ \text{for some }c>0\qquad\text{[EQUIVALENT].}$$

The spectral engine eats a smoothed $\Lambda$-weighted correlation
$\mathcal C_\phi(N)=\sum_{n+m=N}\Lambda(n)b_N(m)\phi(n/N)$,
$b_N=\rho_N\lambda$, main term
$(\ln2-1)\mathfrak S(N)N/\log N$, so $\mathcal C_\phi/(2\log N)$ is
comparable to $\mathscr L$ and the needed error scale is
$o(N/\log N)$ for an asymptotic or one-sided
$E_\phi\le(1-\delta)|\text{main}|$ for MIN — **not** $o(N)$
[PROVED normalisation, `objective-spectral.md` §1; the loose
"$o(N)$" in early sketches overstates the room by $\log N$ and any
constants audit quoting it is wrong by that factor].

Constants ledger [PROVED arithmetic on prior constants;
Lean `constants_audit`, rational proxies]:

| quantity | value ($/W$) | label |
|---|---:|---|
| heuristic $\mathscr L/W$ | $-0.2025725$ | HEURISTIC |
| needed $E/W$ for MIN | $\le0.2025725-c$ | EQUIVALENT-TO-MIN |
| parity twist $\mathscr L'/W$ | $+0.9152$ ($=2C_2\ln2$) | MODEL extremal; ceiling PROVED for Type-I class |
| twist error $E'/W=0.9152+0.2025725$ | $+1.1178$ ($=R/W$ heuristic) | PROVED arithmetic |
| provable $E/W$ (trivial/BV) | $\le2.8432$ | PROVED; factor $14.04$ over allowance |
| EH-level $E/W$ | $\le1.5229$ | CONDITIONAL; factor $7.52$ |
| Type-I compatible interval for $\mathscr L/W$ | $[-1.3203,+0.9152]$ | PROVED abstract |

Three constant traps, each fatal alone:

- **Absolute vs one-sided.** Even $|E_{\rm spec}|\ll N/\log N$
  with a large implied constant does not give MIN. The allowance
  is a *named* constant $<0.2025725$ in $E/W$, one-sided. Every
  spectral bound on the market is absolute-value with unspecified
  or large constant [PROVED lit.]. An $O(W)$ error fails §3.6(2)
  of the gate criteria regardless of how it was obtained.
- **Logarithmic losses are not rounding.** Parseval/Cauchy on
  minor arcs overshoots by $\sqrt{\log N}$; unsmoothing
  $\phi\to\mathbf1_{(0,1/2)}$ costs $\log N$ at provable strength
  ($O(\delta\log N\cdot W)$ endpoint strips vs $O(\delta W)$
  needed) [PROVED bound scales]. At a constant-factor margin,
  a $\log$ loss must be compensated by a proved power saving —
  which is precisely what §§2–3 show is absent.
- **Normalisation drift.** $\Lambda$-normalisation
  ($\mathfrak S(N)N/\log N$), unweighted ($W$), and
  $\mathcal C_\phi/(2\log N)$ differ by $\log N$ and by
  $\int\phi$; the singular series $\prod_{\ell\mid N}$ must be
  carried uniformly in $N$, including adversarial classes
  (small $\omega_{\rm odd}(N)$) where sampled $\mathscr L/W$ is
  largest [PROVED-finite, prior DYAS]. A bound uniform in the
  spectral parameter but with constant depending on $N$'s small
  prime factors fails uniformity (§5).

## 2. The four core sub-problems

### 2.1 Ratio 1 vs 1/4: mollifier length = family size

After Heath–Brown ($k$ pieces), δ-method, Voronoi and Kuznetsov,
the off-diagonal is schematically [HEURISTIC schematic, prior
DYAS; no published derivation for $\Lambda\cdot b_N$ exists]

$$E_{\rm spec}(N)\approx N^{1/2}\sum_j\widetilde\Phi(t_j)\,
\frac{\lambda_j(N)\,\mathcal A_j\,\mathcal B_j}
{L(1,\psi_j,\mathrm{Ad})}+\text{(hol)}+\text{(Eis)},$$

$$\mathcal A_j\approx\sum_{D\le N^{j/k}}
\frac{\mu_{\le z_0}^{*j}(D)\,\lambda_j(D)}{D^{1/2}}
\times(\log\text{-factors}),\qquad
\mathcal B_j\approx L(1/2,\psi_j)\times(\text{sieve factor}),$$

so $\mathcal A_j$ is a **truncated inverse $L$-value** (mollifier)
of length $N^{j/k}$ against a family $|t_j|\lesssim T_j=N^{j/(2k)}$
of size $T_j^2=N^{j/k}$: **mollifier length equals family size,
ratio 1** [PROVED arithmetic from the schematic exponents; Lean
`ratio_one_not_quarter`]. Moment theory needs the opposite:
BHKM twist by Dirichlet polynomials of length $q^{1/4}$ against
family $\asymp q$, ratio $1/4$ [PROVED lit.]. At ratio 1 the
mollifier is long enough to *be* the family: $\mathcal A_j$ has no
pointwise control, its RMS is $(\log N)^{O(1)}$ at best, and
$\mathcal A_j\mathcal B_j\approx1$ heuristically means the sum is
a mollified **negative moment** (§2.4), for which no moment
theorem exists at any ratio, let alone 1.

Escapes tested: shorten the mollifier (truncate $\mu_{\le z_0}$
harder / smaller $z_0$ in some pieces) — the Heath–Brown identity
then no longer equals $\Lambda$; the truncation error is exactly
the omitted $\mu$-mass, main-term scale, and re-enters $E$
(§4, row "shortened mollifier"; Lean `coeffSum_append` +
`mollifier_extension_uncontrolled`: a bound at one length controls
nothing at another without a tail estimate, and the tail estimate
is the same problem). Smooth the cutoff — changes
$\widetilde\Phi$ decay, not exponents [PROVED identification].
Well-factorable splitting $D=D_1D_2$ — product length unchanged,
family unchanged; factorability helps dispersion in fixed residue,
here residue is $N$ itself [OPEN as input, prior DYAS].

### 2.2 Balance $M=T^2$: the large sieve gives the diagonal bound

Spectral large sieve [PROVED lit.]:
$\sum_{|t_j|\le T}|\sum_{m\sim M}a_m\lambda_j(m)|^2
\ll M^\varepsilon(T^2+M)\sum_m|a_m|^2$.
For $\mathcal A_j$: $M=N^{j/k}$ and $T_j^2=N^{j/k}$ coincide, so
$T^2+M\asymp2M$ — **exactly the diagonal bound** (Lean
`large_sieve_balance`): RMS $\mathcal A_j\asymp(\log N)^{O(1)}$,
no cancellation in $\mu(D)\lambda_j(D)$ extracted. The signs of
$\mu$ — the parity information — are discarded when $|a_D|^2$ is
taken. This is not a constants problem: improving the factor 2,
using the local form $(K\Delta+M)$, or sharpening $M^\varepsilon$
cannot create a power saving at balance, and the $T^2$ term is
sharp in general (Eisenstein contribution) [PROVED lit.].
Narrowing $\Delta$ averages over *fewer* forms — the opposite of
what fixed $N$ needs.

Adversarial form [PROVED, Lean `l2Mass_sign_flip`,
`l2Mass_does_not_determine_coeffSum`]: $L^2$ mass
$\sum_D|a_D|^2$ is invariant under arbitrary pointwise sign flips
$a_D\mapsto s_Da_D$, $s_D\in\{\pm1\}$, while the signed sum
$\sum_D a_Dw_D$ can flip from $+2$ to $-2$ at equal mass (finite
example). Any estimate factoring through coefficient $L^2$ mass
alone is therefore parity-blind *by construction*, before any
analytic subtlety. The large sieve, RMS moments and
Cauchy–Schwarz groupings all factor this way at the decisive step.

### 2.3 Joint alternating sum: worst piece $j=k$ for every $k$

Cauchy scaling from proved inputs [HEURISTIC scaling]:
$|E_j|\lesssim N^{1/2}T_j^2(\log N)^{O(1)}=N^{1/2+j/k}(\log N)^{O(1)}$
against needed $N/\log N$. Overshoot iff $j/k>1/2$ (Lean
`piece_overshoots_iff`: $1/2+j/k>1\iff2j>k$). Every Heath–Brown
order $k$ contains pieces $j=k/2,\dots,k$ on the wrong side, and
the worst piece $j=k$ always overshoots by $N^{1/2}\log N$
($1/2+k/k=3/2$; Lean `worst_piece_always_overshoots`). Larger $k$
shrinks each $\mu$-variable but the $j=k$ piece always has frozen
product $D\le N$ [PROVED arithmetic from the identity]. At $k=3$:
$j=1$ passes by $N^{1/6}$, $j=2$ overshoots $N^{1/6}\log N$,
$j=3$ overshoots $N^{1/2}\log N$.

The pieces cancel **jointly** — polar mains are each
$\gg N/\log N$ and only the alternating sum
$\sum_j(-1)^{j-1}\binom{k}{j}(\cdots)$ gives $\Lambda$'s main
term. Bounding pieces separately is FALSE as a route [PROVED
identification, prior DYAS]; Lean `piece_bounds_sharp` +
`joint_cancellation_is_extra_input`: from $|P_1|,|P_2|\le B$ alone
the sharp joint conclusion is $|P_1+P_2|\le2B$, and huge pieces
cancelling to a small joint sum is consistent with every
piece-wise bound. **Joint cancellation between pieces at fixed
$N$ is exactly the parity content**, and no known theorem bounds
the joint sum below the sum of piece bounds [OPEN]. This is the
spectral form of the parity wall: the wall is not in any piece,
it is in the alternation.

Savings on the market vs needed [PROVED arithmetic; Lean
`saving_gaps`]: Weyl subconvexity saves $N^{-1/12}$ in conductor
$\le N$ against $N^{-1/2}$ needed at $j=k$ (gap $N^{5/12}$); even
full Lindelöf ($N^{-1/4}$, OPEN) leaves $N^{1/4}$ overshoot and
says nothing about sign. Bilinear Kloosterman: $N^{1/20}$ proved
(Bettin–Chandee), $N^{1/16}$–$N^{1/12}$ reported unrefereed, not
relied on — against $N^{1/6}$ needed already at $j=2,k=3$ (gap
$N^{7/60}$), $N^{1/2}$ at $j=k$ (gap $N^{9/20}$); applicability
with $\mu_{\le z_0}$ coefficients at fixed shift $N$ is itself
OPEN. Kim–Sarnak $\theta=7/64$ is not the bottleneck (exceptional
terms $\ll N^{1/2+7/64}$) [PROVED lit.] — auditing it as the
obstruction would be a misdiagnosis.

### 2.4 No Motohashi transplant: negative moment, sign destroyed

Motohashi works for $\tau*\tau$ because $\tau$ *is* Eisenstein
coefficients: $\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}
+\sum_j b^{1/2}\lambda_j(b)L(1/2,\psi_j)^2\widetilde V(t_j)/
L(1,\psi_j,\mathrm{Ad})+\cdots$ [PROVED lit.], with
$L(1/2,\psi_j)^2\ge0$ sign-definite. Here neither side is
automorphic: $\Lambda$ has series $-\zeta'/\zeta$, Liouville
$\lambda$ has $\zeta(2s)/\zeta(s)=\mu*\mathbf1_{\rm square}$ — a
ratio, not a GL(2) $L$-function [PROVED identification]. Both
sides must first be divisorised ($b_N=\rho_N(\tau-3)+\mathbf1_{p^2}$
[PROVED]; Heath–Brown for $\Lambda$), and the residue is
$\mu$-truncations on both sides. Formally
$\sum_D\mu(D)\lambda_j(D)D^{-s}=1/L(s,\psi_j)$, so the spectral
sum is a **negative moment**
$\sum_j\lambda_j(N)L(1/2,\psi_j)^{a-1}\widetilde\Phi(t_j)/
L(1,\mathrm{Ad})$ with mollifier $\mathcal A_j$ — exponent
grouping-dependent, not claimed [OPEN: no published derivation].
$\mathcal A_j$ is a short Dirichlet polynomial, not a Hecke
eigenvalue; $\mathcal A_j\mathcal B_j\approx1$ gives no sign
(Lean `inverse_product_no_sign`: $xy=1$ is satisfied by
$x=y=-1$). Positivity tricks, amplifier arguments that need a
known-large target quantity, and moment nonnegativity
($L(1/2)^3$ moment $\Rightarrow$ subconvexity) all fail to
transplant for the same reason: the sign-definiteness was in the
square, and the square is gone.

## 3. The parity twist and the gate

Context (given, prior DYAS): the parity twist preserves
$c_{\rm main}$/Type-I data; in the countermodel $G'=0$,
$S'=\mathscr L'=+0.9152W$, and BIL-MAIN
($S_{\rm main}\le-\eta W$) is **false** there for every $\eta>0$
[PROVED abstract; Lean `bilMain_false_at_twist`,
`min_false_at_twist` at rational proxy $9152/10000$]. Type-I data
at any level $\theta\le1$ (BV, GRH-distribution, EH) are
compatible with the twist; hence no $\theta$-only hypothesis
crosses it [PROVED ceiling for the abstract class].

**Gate (parity-duality-audit §3.6(3), restated for this route):**
a claimed spectral proof of MIN must **name the input that is
false in the countermodel $G'=0$, $S'=0.9152W$**. If none exists,
the proof is Type-I in disguise and cannot work [PROVED logic;
Lean `twist_test`, `typeI_statistic_blind`: any statistic factoring
through twist-preserved data takes equal values on the sequence
and its twist].

Audit of the spectral argument's inputs against the gate:

| input | status | true in twist / for adversarial coeffs? | gate |
|---|---|---|---|
| Kuznetsov / δ / Voronoi identities | PROVED machinery | yes — exact identities, coefficient-agnostic | passes as identity, proves nothing alone |
| spectral large sieve, Weyl law | PROVED lit. | yes — $L^2$-mass bounds, sign-flip invariant (§2.2) | **Type-I disguise if decisive** |
| cubic/fourth moments, subconvexity | PROVED lit. | yes — family averages, absolute values | **wrong quantifier + sign-blind** |
| Blomer–Khan / BHKM reciprocity | PROVED lit. | yes — moves deficit to dual family, ratio 1 vs 1/4 (§2.1) | **no smaller family exists** |
| bilinear Kloosterman saving | PROVED lit. ($1/20$) | yes — coefficient bounds via $L^2$ norms | short by $N^{7/60}$–$N^{9/20}$ regardless |
| GRH / EH distribution | CONDITIONAL | yes — $\theta$-only, twist-compatible | insufficient by ceiling $0.9152$ |
| Lindelöf for $L(s,\psi_j)$ | OPEN/CONDITIONAL | yes — absolute, sign-free | leaves $N^{1/4}$, no sign |
| joint cancellation of HB pieces at fixed $N$ | OPEN | **no — false in twist** | ✅ named parity-sensitive input; EQUIVALENT-TO-MIN strength |
| one-sided MISS-SPEC bound $E_{\rm spec}\le(0.2025725-c)W$ | OPEN | **no — twist error is $+1.1178W$** | ✅ named input; EQUIVALENT-TO-MIN (§6) |
| BIL-MAIN / one-sided minor-arc bound | OPEN | **no — false at $+0.9152W$** | ✅ named input; same statement relocated (Directive 11) |
| FI(B) for $a_m=\mathbf1_{N-m\ {\rm prime}}$ | OPEN | no | ✅ named input; stronger than MIN, unlabelled use = CIRCULAR |

So the spectral route has exactly one gate-passing input —
MISS-SPEC / joint cancellation — and it is the conclusion in
spectral coordinates. Everything else is true in the countermodel.
That is the precise content of "non-circular reformulation,
equivalent-strength estimate".

## 4. Adversarial coefficient sequences

The spectral sum is linear in the coefficients
$\mathcal A(a)=\sum_D a_Dw_D$ ($w_D$ abstract spectral weights).
Exact replacement identity [PROVED; Lean `coeffSum_replace`]:
$\mathcal A(a')=\mathcal A(a)+\sum_D(a'_D-a_D)w_D$ — the whole
parity content sits in the difference term; there is no smaller
"spectral" error. Adversarial replacements, each preserving
everything the proved spectral inputs see:

| replacement $a'$ | what is preserved | effect on $\mathcal A$ | verdict |
|---|---|---|---|
| sign flip $a'_D=-a_D$ | $L^2$ mass, support, Type-I profile | $\mathcal A(a')=-\mathcal A(a)$ [Lean `coeffSum_neg`] | sign is coefficient data, not spectral data |
| pointwise flips $a'_D=s_Da_D$ | $L^2$ mass exactly [Lean `l2Mass_sign_flip`] | arbitrary within $\sum|a_Dw_D|$; $+2\to-2$ at equal mass [Lean counterexample] | large sieve / RMS cannot see it |
| $\mu\to|\mu|$ (resp. all-ones on support) | support, $L^2$ mass | difference $=2\sum_{a_D=-1}w_D$, main-term scale [Lean `coeffSum_abs_sub`] | dropping $\mu$ signs = dropping parity; polar main changes |
| $\mu_{\le z_0}\to\mu$ (drop truncation) | formal Dirichlet series $1/L(s,\psi_j)$ | length $N^{j/k}\to N$; ratio $1\to$ worse; identity $\mathcal A_j\approx L(1/2)^{-1}$ becomes the claim | CIRCULAR if $\mathcal M_j\approx L(1/2)^{-1}$ assumed (§3.6(7)) |
| shortened mollifier, length $N^{\alpha}$, $\alpha<j/k$ | ratio improves toward $1/4$ | HB identity breaks; omitted tail is main-term scale, uncontrolled [Lean `coeffSum_append`, `mollifier_extension_uncontrolled`] | escape relocates error, does not bound it |
| lengthened mollifier | identity closer to $\Lambda$ | ratio $>1$, balance worse, $T$ window grows | strictly worse |
| twist-aligned $a'_D=a_D(1+\lambda(D))$-type / $c_{\rm main}$ twist | $c_{\rm main}$/Type-I data (given) | correlation $+0.9152W$, $G'=0$ [MODEL] | BIL-MAIN/MIN false; gate countermodel (§3) |
| $\lambda$ in place of $\mu$ coefficients | support-ish, $|\cdot|$ profile | Dirichlet series $\zeta(2s)/\zeta(s)$ vs $1/\zeta(s)$: different polar structure | different problem; no Motohashi identity (§2.4) |
| prime-only $\mu$ ($a_p=-1$, else 0) | $L^2$ mass smaller | $\mathcal A$ loses composite-$D$ cancellation; main term wrong | truncation error main-term scale |

Reading: every proved spectral estimate is a statement about
$\sum|a_D|^2$, family RMS, or absolute values, hence holds for
all rows simultaneously, while the conclusion (one-sided sign at
fixed $N$) differs across rows. Therefore no combination of those
estimates implies the conclusion [PROVED logic, given the finite
counterexamples]. The missing input must distinguish the rows —
i.e. must use the actual signs of truncated $\mu$ correlated
against $\lambda_j(D)$ and $\lambda_j(N)$ jointly at fixed $N$.
That is MISS-SPEC, restated.

## 5. Quantifier mismatch: family average vs fixed $N$

MIN: $\exists c>0\,\exists N_0\,\forall$ even $N\ge N_0$,
$\mathscr L(N)\le-cW(N)$ — universal in $N$, one-sided.
Spectral inputs: $\sum_{|t_j|\le T}|\cdot|^2\ll\cdots$ (family
$L^2$), moments over forms/characters of level $q$, almost-all
over $N$ in a window (exceptions $O(x/\log^Ax)$, $E(x)\ll x^{0.72}$
[PROVED lit.]). Mismatches, each independently fatal:

- **Average $\not\Rightarrow$ pointwise** [PROVED finite; Lean
  `average_not_pointwise`]: values $-2,+2$ average $0$ while the
  second violates the bound. Almost-all Goldbach-type results
  have exactly this shape; the exceptional set may contain any
  specified $N$ (cf. Directive 06
  `exceptional_set_may_contain_any_N`).
- **RMS $\not\Rightarrow$ pointwise** [Lean `rms_not_pointwise`]:
  mean square $\le1$ over a window is compatible with a spike
  $E=2$ at the target $N$; extracting one $N$ from RMS over
  window $H$ loses $\sqrt H$ [PROVED arithmetic], so $H=O(1)$ is
  forced and no averaging theorem applies there.
- **Per-form $\not\Rightarrow$ uniform** [Lean
  `forall_exists_not_exists_forall`]: $\forall j\,\exists T$ does
  not imply $\exists T\,\forall j$. Bounds with threshold/constant
  depending on form, level, or $N$'s arithmetic cannot be quoted
  uniform in $N$; the swap is the missing input, not bookkeeping.
- **Amplifier fails** [PROVED obstruction, prior DYAS; Lean
  `amplifier_net_loss`]: amplification needs a distinguished
  target with known-large quantity. Here the target is the integer
  $N$; there is no known-large $\lambda_j(N)$ for a chosen $j$,
  and choosing $j$ depending on $N$ to make it large is circular
  — that largeness is what the $j$-sum must cancel. Cost
  multiplies the bound by amplifier length $L$, gain at most
  $\sqrt L$ RMS: net loss $\sqrt L$. Amplifying over shifts,
  characters mod $N$, or zeros breaks the exact identity or
  amplifies inside an equivalent reformulation [FALSE as routes].
- **Uniformity in $N$ vs in $t_j$.** Spectral windows
  $T_j=N^{j/(2k)}$ grow with $N$; a bound uniform in $t_j$ for
  fixed $N$ is not uniform in $N$, and the $N$-dependence enters
  also through $\lambda_j(N)$, $\mathfrak S(N)$, roughness
  boundary $r\approx z$, and residue $a=N$ in Kloosterman sums
  $S(-N,w;c)$ — one argument is exactly the target integer
  [PROVED identification]. Adversarial $N$ classes must be
  included (§1).

## 6. Is spectrum independence truly non-circular?

Yes as reformulation, no as progress — and the distinction is
exact, not rhetorical.

**Non-circular part [PROVED identification].** The spectrum
$\{\psi_j,t_j,\lambda_j(\cdot)\}$ of $SL_2(\mathbb Z)$,
Kuznetsov's formula, Voronoi, the δ-symbol and the Heath–Brown
identity are defined and proved independently of Goldbach, of
$\mathscr L$, and of MIN. The chain lands (smoothed, weighted)
$\mathscr L(N)$ on a spectral sum with truncated-$\mu$
coefficients; nothing in the derivation assumes the conclusion.
This is a genuine advantage over e.g. assuming FI(B) or a
Chowla-type correlation for the same sequence, and over the
operator route's Hypothesis S (circular, prior DYAS).

**Equivalent-strength part [PROVED conditional algebra; Lean
`min_of_missSpec`, `missSpec_of_min`, `missSpec15_of_two_sided`].**
Given the exact decomposition $L=\text{main}+E_{\rm spec}$ and a
two-sided main-term evaluation $\text{main}=-\kappa W+o(W)$
($\kappa$ proxy $0.2025725$):

$$\text{MISS-SPEC at margin }c\;(E_{\rm spec}\le(\kappa-c)W)
\iff \text{MIN at margin }c\;(L\le-cW),$$

eventually, uniformly in even $N$. Forward is
`Statements.min_of_main_add_error`; converse is new here
(`missSpec_of_min`). Two-sided/asymptotic MISS-SPEC
($E_{\rm spec}=o(W)$, site `MissSpecHypothesis` eps-form) is
strictly stronger than needed; one-sided constant-factor is the
weakest sufficient form and already equivalent. Weakening further
— averaged, absolute with large constant, $o(N)$ instead of
$o(N/\log N)$ — loses MIN (§§1, 5). So MISS-SPEC is not a lemma
that happens to imply MIN; modulo the main term it *is* MIN,
relocated. Proving it by spectral means would be new mathematics
of exactly MIN's strength; citing it, or any equivalent
(minor-arc one-sided bound, BIL-MAIN, joint HB cancellation), as
an input is CIRCULAR.

**Where circularity actually creeps in practice** [audit]:
(i) $\mathcal A_j\approx L(1/2,\psi_j)^{-1}$ or
$\mu_{\le z_0}\approx\mu$ used to claim
$\mathcal A_j\mathcal B_j\approx1$ with sign — assumes the
negative-moment evaluation (§2.4); (ii) polar mains of HB pieces
evaluated jointly by appealing to the known main term of
$\mathscr L$ — the joint evaluation is standard major-arc
technology but as written in DYAS it is HEURISTIC identification,
OPEN to complete, and must not import the heuristic limit as
input; (iii) amplifier/reciprocity steps that choose family,
level or form depending on $N$ using $\lambda_j(N)$ largeness
(§5); (iv) quoting family-average bounds with "uniformly in $N$"
attached (§5); (v) positivity from Motohashi transplanted to
$\mathcal A_j$ (§2.4). Each is a labelled failure mode, not a
vibe: (i)–(v) either assume an equivalent-strength statement or
apply a twist-true input as if it were twist-false.

## 7. Proposed escapes, tested

| escape | twist test | circularity | uniformity/quantifier | verdict |
|---|---|---|---|---|
| spectral large sieve, sharper constants/local form | true in twist ($L^2$) | no | family RMS | FALSE as closer: balance $M=T^2$, no power (§2.2) |
| moments (cubic/fourth), subconvexity | true in twist | no | family average, absolute | short $N^{5/12}$ at $j=k$; no sign (§2.3) |
| Lindelöf / GRH for $L(s,\psi_j)$ | true in twist | CONDITIONAL | absolute | leaves $N^{1/4}$; sign unseen |
| GRH/EH distribution ($\theta$) | twist-compatible | CONDITIONAL | uniform but $\theta$-only | ceiling $+0.9152$; insufficient [PROVED abstract] |
| Blomer–Khan reciprocity / BHKM | true in twist | no | dual family average | ratio 1 vs 1/4; no smaller family (§2.1) |
| bilinear Kloosterman $1/20$ ($1/12$ reported) | true in twist | no / REPORTED | fixed shift applicability OPEN | short $N^{7/60}$ at $j=2$ (§2.3) |
| amplifier over forms/shifts/characters | — | circular (chooses $j$ by $\lambda_j(N)$) | net loss $\sqrt L$ | FALSE (§5) |
| positivity (Motohashi transplant) | sign-indefinite $\mathcal A_j$ | assumes negative moment | — | FALSE (§2.4) |
| shorten mollifier to ratio $1/4$ | tail twist-true, main-term scale | identity breaks | — | relocates error (§§2.1, 4) |
| larger/smaller Heath–Brown $k$ | $j=k$ always present | no | — | overshoot $N^{1/2}$ invariant (§2.3) |
| smoothing $\phi$, then unsmooth | endpoint strips twist-true | no | $\log N$ loss | FALSE at constant margin (§1) |
| average over $N$, then "hence all $N$" | exceptional set may contain target | averaged-for-pointwise substitution | wrong quantifier | CIRCULAR if unlabelled (§5) |
| raise level / exceptional spectrum | Kim–Sarnak not bottleneck | no | — | misdiagnosis; no gain (§2.3) |
| joint HB cancellation / MISS-SPEC / BIL-MAIN | **false in twist** ✅ | EQUIVALENT-TO-MIN | correct quantifier | the missing theorem; OPEN, not an escape |

No escape passes all three tests except restating the missing
estimate. That is the adversarial conclusion; it matches, and
sharpens, `objective-spectral.md` §7.

## 8. Lean status

### 8.1 Existing relevant modules (pre-Directive-15)

| module | relevant content | status |
|---|---|---|
| `Statements` | `MinStatement`, `ErrorEstimate`, `MainTermBound`, `min_of_main_add_error`, `SpectralEstimate` (= `ErrorEstimate` shape), `averaged_not_pointwise`, route estimates | conditional algebra PROVED; every estimate OPEN hypothesis |
| `SiteClaims` | `MissSpecHypothesis` (eps-form, two-sided), `typeI_ceiling_arithmetic`, heuristic constants | hypothesis definition; constant arithmetic PROVED |
| `BilinearClosure` | `BilMain`, `BilTail`, `min_of_bil_closure`, gcd/diagonal correction | BIL-MAIN/BIL-TAIL OPEN hypotheses; chain PROVED |
| `MobiusBilinear` | `BilinearMainBound/TailEstimate`, `min_of_bilinear_main_tail` | (BIL) OPEN hypotheses; implications PROVED |
| `Directive11` | finite Fourier convolution (Gaussian rationals), `min_of_major_minor_tail`, `bilMain_of_major_minor`, `minor_error_of_bilMain_major`, size/Cauchy insufficiency | exact finite + conditional PROVED; minor-arc estimate OPEN |
| `Directive12` | spectral-*graph* blindness/mixing/reflection (different route, killed), twist algebra | finite PROVED; not the Kuznetsov route |
| `Directive06/09/10/13` | AVG-MAIN levels, restricted Type-II equivalence, US2 falsification, layer gaps | averaged/conditional; no fixed-$N$ consequence |
| `RouteFragments`, `ParityDuality`, `ToyOperator` | parity indistinguishability finite form, exact dualisation, toy operator algebra | finite PROVED; estimates OPEN/CIRCULAR per reports |
| `Index` / `Audit` | `#check` headline names; `#print axioms` audit | standard axioms only |

Gap before this fragment: no module formalised the spectral
coefficient-replacement / $L^2$-blindness / mollifier-length
algebra, the MISS-SPEC $\iff$ MIN equivalence (only $\Rightarrow$
via the generic shape), or the family-average quantifier
counterexamples in spectral form. `SpectralEstimate` and
`MissSpecHypothesis` existed only as hypothesis definitions —
correctly, since the analytic estimate is not formalisable in
core Lean (no $\zeta$, $L$-functions, Kuznetsov, characters;
INDEX.md TEXT-ONLY reasons apply).

### 8.2 New module `Directive15.lean`

30 theorems, namespace `DyasDirective15`, imports
`BilinearClosure` + `SiteClaims`, wired into `DyasResearch.lean`.
**Exact conditional/finite algebra only; the MISS-SPEC/Motohashi
analytic estimate is not formalised** — `MissSpec15` is a
hypothesis definition aliasing `SpectralEstimate`, never asserted.
No sorry/admit/native_decide/axiom (the words occur only in the
header comment). Build: `lake build` in `research/lean/` clean,
56 jobs (module alone 13 jobs); `#print axioms` on 18 headline
theorems: standard axioms only (propext / Classical.choice /
Quot.sound or subsets; `twist_test` axiom-free), no sorryAx.

Formalised, by section of this report:

- Coefficient algebra (§4): `coeffSum_replace` (exact replacement
  identity), `coeffSum_neg`, `coeffSum_abs_sub` ($\mu\to|\mu|$
  difference $=2\sum_{a_D=-1}w_D$).
- $L^2$ blindness (§2.2): `l2Mass_sign_flip`,
  `l2Mass_does_not_determine_coeffSum` ($+2$ vs $-2$ at equal mass).
- Mollifier length (§2.1): `coeffSum_append`,
  `mollifier_extension_uncontrolled` (short sum $0$, extended
  $100$), `ratio_one_not_quarter`, `large_sieve_balance`.
- Pieces (§2.3): `piece_overshoots_iff` ($1/2+j/k>1\iff2j>k$),
  `worst_piece_always_overshoots` ($j=k$: $3/2>1$),
  `piece_bounds_sharp`, `joint_cancellation_is_extra_input`,
  `saving_gaps` ($5/12$, $9/20$, $7/60$).
- Twist/gate (§3): `twistRatio` ($9152/10000$ proxy),
  `bilMain_false_at_twist`, `min_false_at_twist`, `twist_test`
  (abstract logic), `typeI_statistic_blind`.
- MISS-SPEC (§6): `MissSpec15` (hypothesis definition),
  `min_of_missSpec` (conditional $\Rightarrow$ MIN),
  `missSpec_of_min` (converse: equivalence of strength modulo
  main term), `missSpec15_of_two_sided`.
- Quantifiers (§5): `average_not_pointwise`,
  `rms_not_pointwise`, `forall_exists_not_exists_forall`,
  `amplifier_net_loss` ($L/g=g>1$).
- Constants/sign (§§1, 2.4): `constants_audit` (gap $1.1177725$
  proxy, factors $>5$, $>14$), `inverse_product_no_sign`.

Not formalised, deliberately: Kuznetsov/Motohashi identities,
large sieve, moments, subconvexity, $\mu$/$\lambda$ as concrete
arithmetic functions, $\log/\zeta/L$-values, singular series —
analytic/literature content, TEXT-ONLY per INDEX.md conventions.
Rational proxies ($9152/10000$, $2025725/10000000$) stand for the
reports' decimals; analytic values ($2C_2\ln2$, $C_2(1-\ln2)$)
are not claimed as rationals.

## 9. Claim ledger

| claim | label |
|---|---|
| $\mathscr L=S-G$, $W$, $|\mathscr L|\le2.6406W$; heuristic $-0.2025725$ | PROVED / HEURISTIC as marked |
| MIN $\iff\limsup E/W\le0.2025725-c$ | EQUIVALENT |
| needed spectral error $o(N/\log N)$ / one-sided constant-factor, not $o(N)$ | PROVED normalisation |
| single-$\phi$ smoothed MIN $\Rightarrow$ MIN | FALSE as stated (unsmoothing $\log N$) |
| HB identity, δ-symbol, Voronoi, Kuznetsov | PROVED machinery |
| spectral master form with $\mathcal A_j,\mathcal B_j$; windows $T_j=N^{j/(2k)}$ | HEURISTIC schematic; derivation OPEN |
| ratio mollifier:family $=1$ vs $1/4$ needed | PROVED arithmetic from exponents; BHKM range PROVED lit. |
| large sieve at balance $M=T^2$ = diagonal bound; sign-flip invariant | PROVED lit. + PROVED finite (Lean) |
| pieces $j/k>1/2$ overshoot; $j=k$ overshoot $N^{1/2}$ for every $k$ | PROVED arithmetic (Lean); piece bounds HEURISTIC scaling |
| joint HB cancellation at fixed $N$ | OPEN; false in twist; EQUIVALENT-TO-MIN strength |
| Motohashi $\tau\tau$; positivity $L(1/2)^2\ge0$ | PROVED lit. |
| Motohashi transplant for Liouville $\lambda$; negative moment | FALSE as stated / OPEN |
| twist $G'=0$, $S'=+0.9152W$; BIL-MAIN/MIN false there | MODEL extremal; falsity PROVED abstract + Lean |
| all proved spectral inputs true in twist / adversarial coeffs | PROVED identifications + finite counterexamples (Lean) |
| family average / RMS / per-form $\Rightarrow$ fixed $N$ uniform | FALSE (finite counterexamples, Lean) |
| amplifier singles out $N$ | FALSE / PROVED obstruction |
| spectrum independence non-circular as reformulation | PROVED identification |
| MISS-SPEC (weakest one-sided form) $\iff$ MIN modulo main term | EQUIVALENT (Lean both directions) |
| MISS-SPEC / MIN / BIL-MAIN / separation / Goldbach | OPEN, NOT proved |

**Gate restated:** any future spectral claim must name its
input false in the countermodel $G'=0$, $S'=0.9152W$, with
quantifier $\forall$ even $N\ge N_0$, one-sided constant
$<0.2025725$ in $E/W$, sign retained through the decisive step,
and uniformity in $N$ including adversarial classes
(`parity-duality-audit.md` §3.6). Until then the spectral route
is an exact, non-circular relocation of MIN onto independent
spectrum, at ratio 1, at balance $M=T^2$, with the worst
Heath–Brown piece overshooting by $N^{1/2}$ and no sign — the
closest reformulation, and not close.
