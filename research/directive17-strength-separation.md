# DYAS Directive 17 — Strength-separation audit

Internal, 14 Dec 2026. Bounded: (A) NEG-MOLL tail clause vs MISS-SPEC
vs MIN vs $\mu_4^+$; (B) signed short-mollifier large sieve only if A
gives strict weakness; otherwise bounded negative-moment literature
sweep + conditional theorem. No push/deploy/site edit (parallel
deploy). Fragments: `directive17-A-logic.md`,
`directive17-B-literature-conditional.md`, `directive17-C-lean.md`;
Lean `research/lean/DyasResearch/Directive17.lean`.

**Goldbach NOT proved. MIN, MISS-SPEC, NEG-MOLL, $\mu_4^+=o(1/M)$,
separation all OPEN.** Labels: PROVED / CONDITIONAL / OPEN /
HEURISTIC / MODEL (abstract countermodel in the decomposition class;
proves no implication follows from decomposition + known bounds, not
an arithmetic counterexample).

Notation: $\kappa_0=C_2(1-\ln2)=0.2025725\ldots$ (fragment B writes
$\kappa=C_2(1+\ln2)=1.1178$ for the twist gap; not used here).
$\mathfrak U(N)=2W(N)\log N$, main-term scale. $f=\mathscr L/W$,
$f_0=-\kappa_0$.

## 0. Verdict: neither binary option as stated; retire literal NEG-MOLL

1. **Literal NEG-MOLL (Directive 15 §9) is insufficient and logically
   incomparable with MISS-SPEC/MIN** [PROVED, MODEL]. Short clause
   $s_r\ll T_r^{2-\delta}$ per piece assembles, with prefactor
   $N^{1/2}$ and worst piece $T_k=N^{1/2}$, to allowance
   $N^{3/2-\delta/2}$ against needed $\lesssim\mathfrak U\asymp
   N/\log N$: overshoot $N^{1/2-\delta/2}\log N$ for every
   $\delta<1$, $\log N$ at $\delta=1$ (random-sign heuristic
   $s_r\approx T_r$), sufficient only $\delta>1$, which per-piece
   uniform is HEURISTICALLY FALSE. Twist decomposition
   $f'\equiv+0.9152$, $\Delta\equiv0$, $U=1.1178\,\mathfrak U$,
   $s_k\asymp T_k/\log N$ satisfies SHORT-lit ($\delta=1/2$, even
   absolute) and TAIL-abs, while MIN/MISS-SPEC/$\mu_4^+$ fail.
   **Directive 15 §9's claim NEG-MOLL "passes the twist gate in
   principle" is incorrect for the literal bound** [PROVED]. MIN
   also does not imply it (cancellation models). Not strictly
   weaker sufficient, not equivalent. **Retire literal form; do not
   rename.**
2. **Repaired sufficient form NEG-MOLL\* is strictly stronger than
   MISS-SPEC/MIN, not weaker** [PROVED abstractly + Lean]. With
   $E_{\rm spec}=U+\Delta$ (short + tail), SHORT\*:
   $\limsup U/\mathfrak U\le\alpha$, TAIL+:
   $\limsup\Delta/\mathfrak U\le\beta$, $\alpha+\beta\le\kappa_0-c$,
   conjunction implies MISS-SPEC by limsup subadditivity; converse
   fails: $U=10\mathfrak U$, $\Delta\approx-10\mathfrak U$ satisfies
   MIN/MISS-SPEC, violates SHORT\*; mirror violates TAIL+.
   Bounding pieces separately forbids cancellation MISS-SPEC
   permits. Forced by logic: MISS-SPEC $\iff$ MIN modulo side
   inputs S0 (exact assembly, two-sided main identification,
   unsmoothing), so **no strictly weaker statement can imply MIN**;
   any sufficient target is equivalent or strictly stronger. What
   can be weaker is proof difficulty of a piece; tail piece already
   carries equivalent-strength joint Heath–Brown difficulty [OPEN].
3. **Tail alone, short alone (literal or repaired): each
   incomparable with MIN/MISS-SPEC/$\mu_4^+$** [PROVED, MODEL;
   Lean countermodels]. Neither implies (other piece twist-scale)
   nor is implied (cancellation).
4. **$\mu_4^+$ vs NEG-MOLL\*: incomparable, both strictly stronger
   than MIN** [PROVED, MODEL]. $\mu_4^+$ = no exceptions + margin
   rate $\sup(f-f_0)_+=o(1)$ (indeed $o(x^{-1/4})$ scale);
   NEG-MOLL\* = no short/tail cancellation. $f\equiv-c$,
   $\Delta=0$ satisfies NEG-MOLL\*, $\mu_4^+=(\kappa_0-c)^4$;
   $f\equiv f_0$ with $U=-\Delta=10\mathfrak U$ satisfies
   $\mu_4^+$, violates NEG-MOLL\*.
5. **Workstream B not triggered** in presupposed form (strict
   weakness false). Exact short sum stated §3 for honesty; its
   $L^2$ large-sieve version is PROVED lit. and twist-blind;
   signed joint version is SHORT\*, whose proof leaves MIN
   untouched without TAIL+. No rebranding: stop.
6. Equivalent-branch follow-ups done: literature sweep finds **no
   fixed-shift signed bound usable for NEG-MOLL**; conditional
   theorem via H4 signed four-point HL–Chowla (relative $o(1/x)$)
   $\Rightarrow$ MIN every $c<\kappa_0$ [CONDITIONAL], H4
   EQUIVALENT to centred $\mu_4$, $\asymp x$ stronger than
   Chowla+HL standard strength. Usual subconvexity even Lindelöf
   gives neither NEG-MOLL nor MIN [PROVED arithmetic].

Statement strength $\ne$ proof difficulty throughout: SHORT-lit
scale-weak yet incomparable; TAIL scale-strong yet incomparable
alone; NEG-MOLL\* strictly stronger statement containing a
BHKM-ratio piece that looks tractable. None is a reduction of MIN.

## 1. Exact statements

- **MIN**: $\exists c\in(0,\kappa_0),N_0$, $\forall$ even $N\ge N_0$,
  $\mathscr L(N)\le-cW(N)$. [OPEN]
- **MISS-SPEC** (margin): $\exists c\in(0,\kappa_0)$,
  $\limsup_{N\ {\rm even}}E_{\rm spec}(N)/\mathfrak U(N)
  \le\kappa_0-c$, all HB pieces signs $(-1)^{r-1}\binom{k}{r}$, all
  spectrum, $\mu$-truncations retained, prefactor $N^{1/2}$.
  [OPEN; assembly HEURISTIC schematic]
- **SHORT-lit**: $\exists\delta>0,C,N_0$, $\forall$ even $N\ge N_0$,
  $\forall r\le k$: $s_r(N)=\sum_f\widetilde\Phi_r(t_f)
  \lambda_f(N)\mathcal M_fL(1/2,\psi_f)/L(1,\psi_f,{\rm Ad})
  \le CT_r^{2-\delta}$ (one-sided; source ambiguous vs absolute,
  omits hol/Eis, $\mathcal B_f$ sieve factor/exponent, log-derivative
  factors, coefficient change $\mu_{\le z_0}^{*r}\to\mu$, joint
  signs — each omission can carry twist error [MODEL]).
  $\mathcal M_f=\sum_{d\le T_r^{1/2}}\mu(d)\lambda_f(d)d^{-1/2}
  w(d/T_r^{1/2})$, length family$^{1/4}$, family $\asymp T_r^2$,
  $T_r=N^{r/(2k)}$.
- **TAIL-abs**: $\Delta(N)=o(N/\log N)$ uniform even $N$;
  **TAIL+**: $\limsup\Delta/\mathfrak U\le0$ (one-sided weakening;
  absolute forms strictly stronger than needed [PROVED logic]).
- **NEG-MOLL-lit** := SHORT-lit $\wedge$ TAIL-abs.
  **NEG-MOLL\*** := SHORT\* $\wedge$ TAIL+ with margin split above,
  all omissions charged to $\Delta$ explicitly.
- **$\mu_4^+$**: $M^{-1}\sum_{N\in I}((f(N)-f_0)_+)^4=o(1/M)$ every
  dyadic $I$, $M\sim x/2$. [OPEN; $\Rightarrow$ MIN every
  $c<\kappa_0$, no mean input, threshold sharp, strictly stronger
  than MIN — PROVED, Directive 16-A §1. Two-sided about $f_0$
  HEURISTICALLY FALSE by drift $-0.709/\log x$; not used.]

Side inputs S0 for MISS-SPEC $\iff$ MIN: exact assembly identity,
main $=-\kappa_0\mathfrak U+o(\mathfrak U)$, unsmoothing $o(W)$.
Without S0, MISS-SPEC is about a schematic sum, formally
incomparable with MIN. Margin form equivalent; $o$-form
$E_{\rm spec}=o(\mathfrak U)$ strictly stronger [MODEL $f\equiv-c$].

## 2. Implication graph

```
mu4+ = o(1/M) ──► MIN ◄──► MISS-SPEC (margin)   [mod S0]
                     ▲            ▲
              NEG-MOLL* (repaired, strictly stronger)
              = SHORT* (joint margin) ∧ TAIL+

NEG-MOLL-lit ──✗──► MIN/MISS/mu4+   (twist model)
             ◄──✗── MIN/MISS/mu4+   (cancellation models)
             incomparable; insufficient; retire
SHORT/TAIL alone: incomparable with MIN, MISS-SPEC, mu4+
NEG-MOLL* vs mu4+: incomparable, both strictly > MIN
```

Lean (fragment C): `Directive17.lean` 853 lines, **41 theorems**,
9 defs, namespace `DyasDirective17`, core Lean 4.36 no Mathlib,
full `lake build` clean 60 jobs, 20 headline `#print axioms`
exactly standard three, no sorry/admit/native_decide/axiom.
Formalised: MISS-SPEC $\iff$ MIN same margin modulo main;
NEG-MOLL (fixed split allowances $a+b\le\kappa-c$) $\Rightarrow$
MIN; combined error $\iff$ MIN, conjunction strictly stronger at
fixed split; prescribed-window $\mu_4^+$ $\Rightarrow$ MIN (finite
Markov); countermodels tail-alone $\not\Rightarrow$ MIN,
short-alone $\not\Rightarrow$ MIN, MIN $\not\Rightarrow$
short/tail/conjunction at fixed allowances, no allowance re-split
(${\rm short}=N$, ${\rm tail}=-N$), MIN $\not\Rightarrow$
prescribed-window $\mu_4^+$; singleton-window collapse flagged
(free windows make $\mu_4^+$ = MIN restated). Analytic estimates
explicit hypotheses only, none formalised. Root import added; no
site/push.

## 3. Workstream B: not triggered; exact sum and collapse

Strict weakness failed, so signed short-mollifier large sieve is
not commissioned as best target. For the record, joint sum whose
bound would matter [OPEN]:
$$U(N)=N^{1/2}\sum_{r=1}^k(-1)^{r-1}\binom{k}{r}\sum_f
\widetilde\Phi_r(t_f)\frac{\lambda_f(N)
\bigl[\sum_{d\le T_r^{1/2}}\mu(d)\lambda_f(d)d^{-1/2}
w(d/T_r^{1/2})\bigr]\mathcal B_f}{L(1,\psi_f,{\rm Ad})}
+{\rm hol}+{\rm Eis},$$
needed $\limsup U/\mathfrak U\le\alpha<\kappa_0$ jointly with
TAIL+, not $s_r\ll T_r^{2-\delta}$. Here $M=T_r^{1/2}<T_r^2$
family, ratio favourable, but sum is signed linear moment at
fixed $N$ uniform even $N$, not $L^2$ large sieve. $L^2$ version
$\sum_f|\sum_da_d\lambda_f(d)|^2\ll(T^2+T^{1/2})\|a\|^2$ PROVED
lit. (Deshouillers–Iwaniec), sign-flip invariant, twist-blind,
insufficient. Hecke expansion
$\lambda_f(N)\lambda_f(d)=\sum_{e\mid(N,d)}\lambda_f(Nd/e^2)$
gives BHKM-ratio shape [PROVED identity], no signed bound.
Twist test: SHORT-lit/TAIL each true on twist decomposition,
literal conjunction fails gate; NEG-MOLL\* false on every twist
decomposition ($U+\Delta=1.1178\mathfrak U$ forces clause fail),
passes as statement, no known proof. Collapse: SHORT\* given
TAIL+ collapses to MISS-SPEC by $E=U+\Delta$ algebra — tail is
where equivalent-strength cancellation sits. Proving short piece
alone leaves MIN untouched. **Stop; do not rebrand.**

## 4. Literature sweep (bounded): no usable fixed-shift signed bound

Name checks: **Bettin–Chandee** not Betta–Chandee; BHKM M =
Milinovich. Five requirements: fixed shift uniform even $N$;
signed one-sided $\mu$-signs; GL(2) family twist $N$ up to
family$^1$; mollifier ratio $1/4$ short vs ratio $1$ arising;
power saving + tail $o(N/\log N)$.

- Harper: RH, positive absolute moments $k\ge0$, $t$-family. No
  negative/signed/fixed-shift.
- Radziwiłł–Soundararajan / Heap–RS: lower bounds, upper-bound
  principle $0\le k\le2$ absolute; mollifier floor
  $I(M_\theta)\ge c/\theta$ diagonal, twist-blind.
- Bettin–Chandee–Radziwiłł: mean square $|\zeta|^2|A|^2$,
  polynomial length $T^{1/2+1/66}$, arbitrary coefficients, signs
  squared away.
- Blomer–Khan + follow-ups (Kwan; Yang PREPRINT): signed
  $\lambda_f(\ell)$ against $L(1/2,f)^4\ge0$, twist
  $\ell\le q^{1/2}$ vs DYAS $N$ up to family$^1$; no
  mollifier/negative moment.
- BHKM Thm 4: ratio benchmark only, $|L|^4|{\rm poly}|^2
  \ll(Mq)^{1+\epsilon}$, $M\le q^{1/4}$, squarefree, GL(1),
  absolute. Gao–Wu–Zhao PREPRINT ratio $1/22$ absolute.
- Negative moments proper: Bui–Florea (RH, shifted
  $\alpha\gg1/\log T$, $|\zeta|^{-2k}$), Gao (lower bounds,
  Chowla non-vanishing, quadratic GL(1)), Florea (function
  fields). All true on twist $G'=0$, $S'=0.9152W$.

Verdict [PROVED as sweep; general absence OPEN]: every proved
theorem absolute/family-averaged, signed-twist vs nonnegative
fourth power small twist, or conditional/lower-bound/shifted
negative moment. None uniform fixed even shift, $\mu$-signs
retained one-sidedly.

## 5. Conditional theorem (clean deliverable)

**Proposition** [PROVED]: $\mu_4^+(f_0)=o(1/M)$ dyadically
$\Rightarrow$ MIN every $c<\kappa_0$, no mean input; twist value
$(1.1178)^4\approx1.56$, gate passed; strictly stronger than MIN.

**Hypothesis H4** [OPEN]: signed four-point HL–Chowla dyadic,
signs intact: distinct correlation = singular-series main,
relative error $o(1/x)$; $2{+}1{+}1$ relative $o(1/\log^2x)$;
shifts $\asymp x$, prime/rough weights; mean $\bar f_I\to f_0$.
**Theorem** [CONDITIONAL on H4; implication PROVED]: H4
$\Rightarrow\sum_I(f-\bar f_I)^4=o(1)$ $\Rightarrow$ MIN every
$c<\kappa_0$ ($c<m_0$ if mean only $\le-m_0$). H4 Chowla-shaped
but $\asymp x$ stronger relative error than Chowla, growing
shifts, signed not absolute-averaged, EQUIVALENT to centred
$\mu_4$; twist-false only via specified main terms + mean clause
(centred fluctuation alone $0$ on twist — flagged). Not a named
conjecture; assuming unlabelled CIRCULAR, labelled honest price:
relative $o(1/x)$ signed quadruple prime–Liouville correlation
shifts $\asymp x$. Absolute values destroy factor $\approx928$
($W^4$), $\approx30$ ($W^3$) [PROVED bounds].

**Subconvexity** [PROVED arithmetic]: usual shift-aspect
subconvexity, even Lindelöf, gives neither NEG-MOLL nor MIN:
absolute, twist-true, saving $\le N^{-1/4}$ vs $N^{-1/2}$ needed
worst piece, $N^{-1/6}$ at $r=2$.

**Correction to fragment B Theorem 4**: H-spec-sub literal
($\ll T^{2-\delta}$) + tail does **not** imply MISS-SPEC/MIN
(§0.1 twist model; fragment A scale audit overrides fragment B
assembly claim). Valid conditional form: **NEG-MOLL\***
(SHORT\* joint margin + TAIL+, mod S0) $\Rightarrow$ MIN every
$c<\kappa_0$ [CONDITIONAL; algebra PROVED]. H-spec-sub is not a
named conjecture; tail EQUIVALENT-strength.

| hypothesis | gives | twist-false? |
|---|---|---|
| $\mu_4^+=o(1/M)$ | MIN any $c<\kappa_0$ [PROVED impl.] | yes $\approx1.56$ |
| H4 rel. $o(1/x)$ | MIN any $c<\kappa_0$ [CONDITIONAL] | yes via main+mean |
| Chowla / averaged Chowla | neither; factor $\asymp x$ short | statement yes; proved forms blind |
| subconvexity / Lindelöf | neither [PROVED arith.] | no |
| SHORT-lit + TAIL-abs | nothing (insufficient) [MODEL] | no, true on twist decomp. |
| NEG-MOLL\* mod S0 | MIN any $c<\kappa_0$ [CONDITIONAL] | yes |
| BHKM/Blomer–Khan/Harper/RS | ratio benchmark only | no |

## 6. Bottom line

NEG-MOLL is not a strictly weaker best target and not equivalent
as literally stated: insufficient, incomparable, retire literal
form. Repaired NEG-MOLL\* strictly stronger than MIN, tail clause
equivalent-strength difficulty, short clause alone incomparable.
$\mu_4^+$ incomparable with NEG-MOLL\*, both strictly above MIN.
No literature fixed-shift signed bound. Clean conditional:
H4 $\Rightarrow$ MIN, price exact. Lean implication lattice
kernel-checked, analytic inputs hypotheses only. MIN, MISS-SPEC,
NEG-MOLL\*, $\mu_4^+$, H4, separation, Goldbach OPEN. No theorem
manufactured; no push/deploy/site edit.
