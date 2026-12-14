# DYAS Directive 17, fragment A — NEG-MOLL strength separation

Internal, 14 Dec 2026. Inputs: `directive15-spectral-reciprocity.md`
§1 (MISS-SPEC), §9 (NEG-MOLL); `directive15-B-literature.md` §4
(exact NEG-MOLL wording); `objective-spectral.md` §§3–5 (assembly,
scalings); `directive16-A-mu4-fi.md` §1 ($\mu_4^+$ implication and
strictness); `research/lean/DyasResearch/FrontDoor.lean`
(`Estimate`, `Form1`–`Form3`, `min_implies_form2_of_main`).
**Goldbach NOT proved. MIN NOT proved. MISS-SPEC, NEG-MOLL,
$\mu_4^+=o(1/M)$ all OPEN.** Every claim labelled
PROVED / CONDITIONAL / OPEN / HEURISTIC / MODEL (abstract
countermodel). "MODEL" means a countermodel in the abstract
decomposition class of §2: it proves no implication follows from
the decomposition plus known bounds; it is not an arithmetic
counterexample, and any real implication would have to use deeper
structure — which is exactly the open content.

## 0. Verdict up front

**Precisely qualified verdict: neither binary option as stated.**

1. **NEG-MOLL as literally stated in Directive 15 is
   insufficient and logically incomparable with MISS-SPEC/MIN**
   [PROVED, MODEL countermodels §4]. Its short clause
   $\ll T^{2-\delta}$ is scale-weak by a factor
   $\asymp N^{1/2-\delta/2}\log N$ at the worst Heath–Brown piece:
   assembled, it permits an error $\gg N/\log N$, indeed it is
   *satisfied on the parity twist* $G'=0$, $S'=0.9152W$ with tail
   $\Delta=0$. So literal NEG-MOLL does not imply MIN, fails the
   twist gate as a sufficient input, and is not implied by MIN
   either (cancellation between short and tail parts). It is not
   a strictly weaker sufficient target, and not equivalent to
   MISS-SPEC. **Retire the literal form; do not rename it.**
2. **A repaired form NEG-MOLL\* that is sufficient is strictly
   stronger than MISS-SPEC/MIN, not weaker** [PROVED abstractly,
   §4.3]: bounding the short part and the tail part *separately*,
   one-sidedly, forbids cancellation between them, which
   MISS-SPEC permits. This is forced by logic: since
   MISS-SPEC $\iff$ MIN modulo side inputs (§3.1), *no* strictly
   weaker statement can imply MIN — any sufficient target is
   equivalent to MIN or strictly stronger. "Strictly weaker new
   best target" is therefore impossible in implication order;
   what can be weaker is only proof difficulty of a *piece* of a
   stronger split, and here the tail piece already carries
   equivalent-strength difficulty [OPEN, prior DYAS].
3. **Tail clause alone and short clause alone are each
   incomparable with MIN/MISS-SPEC/$\mu_4^+$** [PROVED, MODEL]:
   neither implies, nor is implied by, any of them. The
   conjunction is where sufficiency lives, and only after repair.
4. $\mu_4^+=o(1/M)$ and repaired NEG-MOLL\* are **incomparable
   with each other**, both strictly stronger than MIN/MISS-SPEC
   in different directions [PROVED, MODEL §5].
5. Consequently **fragment B is not triggered in its presupposed
   form** (attack the short clause as a strictly weaker best
   target). The exact short sum, its twist test, and its collapse
   analysis are stated in §6 anyway, for the repaired joint
   target, so B can be re-scoped honestly if commissioned.

Statement strength and proof difficulty are separated throughout:
a statement can be scale-weak yet logically incomparable
(short clause), scale-strong yet incomparable alone (tail), or
strictly stronger as a statement while containing a piece that
looks more tractable (short mollifier in BHKM ratio regime).
None of these is a reduction of MIN.

## 1. Exact statements, quantifiers, one-sidedness

Notation repaired per Directive 15 fragment A: $f$ = spectral
form (Maass $\psi_f$, holomorphic, Eisenstein), $r=1,\dots,k$ =
Heath–Brown piece ($k$ fixed), $T_r=N^{r/(2k)}$ spectral window,
family size $\asymp T_r^2$, full mollifier
$\mathcal A_{f,r}$ of length $N^{r/k}=T_r^2$ with coefficients
$\mu_{\le z_0}^{*r}(D)$, short mollifier of length
$(\text{family})^{1/4}=T_r^{1/2}=N^{r/(4k)}$,
$\mathcal M_f=\sum_{d\le T_r^{1/2}}\mu(d)\lambda_f(d)d^{-1/2}
w(d/T_r^{1/2})$, $\mathcal B_f$ the $b$-side factor
($\approx L(1/2,\psi_f)\times$ sieve factor, exponent of
$L(1/2)$ grouping-dependent, NOT claimed [OPEN, objective-spectral
§3]). $\kappa=C_2(1-\ln2)=0.2025725\ldots$,
$\mathfrak U(N)=2W(N)\log N\asymp$ main-term scale
($\mathfrak U\ge 2N/\log N$), so $o(N/\log N)$ implies
$o(\mathfrak U)$ but not conversely [PROVED arithmetic].

**(MIN)** $\exists c\in(0,\kappa),\exists N_0,\forall$ even
$N\ge N_0$: $\mathscr L(N)\le-cW(N)$. [OPEN]
FrontDoor `Form1`/`MIN`; `Estimate`/`Form2` is the
main-plus-error relocation.

**(MISS-SPEC)** $\exists c\in(0,\kappa)$:
$\limsup_{N\ \mathrm{even}}E_{\mathrm{spec}}(N)/\mathfrak U(N)
\le\kappa-c$, where $E_{\mathrm{spec}}$ is the full assembled
spectral error: all HB pieces with signs
$(-1)^{r-1}\binom{k}{r}$, all spectrum (Maass + holomorphic +
Eisenstein), $\mu$-truncations retained, no absolute values
inside $\mathcal A_{f,r}$, prefactor $N^{1/2}$ as in
objective-spectral §3 boxed display. [OPEN; the assembly itself
is HEURISTIC schematic, not a derived identity.]

Decomposition [PROVED algebra, given the schematic assembly]:
$$E_{\mathrm{spec}}(N)=U(N)+\Delta(N),$$
$U$ = assembled short-mollifier contribution (replace every
$\mathcal A_{f,r}$ by $\mathcal M_f$, keep
$\widetilde\Phi_r,\mathcal B_f$, coefficients, all spectrum),
$\Delta=E_{\mathrm{spec}}^{\mathrm{full}}-
E_{\mathrm{spec}}^{\mathrm{short}}$ = tail replacement cost.
$U,\Delta$ are real (real $\phi$; conjugate Eisenstein pairs), so
one-sided upper bounds are meaningful. Only upper bounds are
needed for MIN: a very negative $U$ or $\Delta$ helps. Absolute
values in either clause are therefore strictly stronger than
necessary [PROVED logic].

**(SHORT-lit)** [Directive 15 §9 / fragment B §4, disambiguated]
$\exists\delta>0,\exists C,\exists N_0,\forall$ even $N\ge N_0$,
$\forall r\le k$:
$$s_r(N):=\sum_f\widetilde\Phi_r(t_f)\,
\frac{\lambda_f(N)\,\mathcal M_f\,L(1/2,\psi_f)}
{L(1,\psi_f,\mathrm{Ad})}\ \le\ C\,T_r^{\,2-\delta}
\qquad\text{(one-sided reading)},$$
or $|s_r(N)|\le CT_r^{2-\delta}$ (absolute reading of $\ll$).
The source text is ambiguous between these, omits
holomorphic/Eisenstein analogues, writes $L(1/2,\psi_f)$ where
the assembly has $\mathcal B_f$, and does not say per-piece vs
joint over $r$. Each omission matters (§4.4).

**(TAIL-abs)** $\Delta(N)=o(N/\log N)$ uniformly in even $N$:
$\forall\varepsilon>0,\exists N_0,\forall$ even $N\ge N_0$,
$|\Delta(N)|\le\varepsilon N/\log N$.
**(TAIL+)** one-sided weakening:
$\limsup\Delta(N)/\mathfrak U(N)\le0$.

**(NEG-MOLL-lit)** := SHORT-lit $\wedge$ TAIL-abs. [OPEN]

**(SHORT\*)** repaired joint short bound:
$\limsup U(N)/\mathfrak U(N)\le\alpha$ for some
$\alpha<\kappa$ (margin form), or $U=o(\mathfrak U)$ /
$U\ll N^{1-\eta}$ (strong forms).
**(NEG-MOLL\*)** := SHORT\* $\wedge$ TAIL+, with
$\alpha+\beta\le\kappa-c$ where
$\beta=\limsup\Delta/\mathfrak U$; weakest sufficient split is
exactly this margin accounting [PROVED algebra §4.3]. [OPEN]

**($\mu_4^+$)** $\mu_4^+(f_0)=M^{-1}\sum_{N\in I}
((f(N)-f_0)_+)^4=o(1/M)$ on every dyadic window $I$,
$f=\mathscr L/W$, $f_0=-\kappa$. [OPEN; implication to MIN and
strictness PROVED, Directive 16 fragment A §1. FrontDoor `Form3`
is the window-mean-centred interface variant; the $f_0$-centred
form needs no mean input.]

## 2. Abstract model class for non-implications

Countermodels live in class $\mathfrak M$: sequences over even
$N\to\infty$ with $f(N)=\mathscr L/W$, $|f|\le2.6406$ [PROVED
bound], $E_{\mathrm{spec}}/\mathfrak U=f+\kappa$ (assembly +
main identification imposed), decomposition
$E_{\mathrm{spec}}=U+\Delta$ with per-piece inner sums $s_r$,
$U=N^{1/2}\sum_r(-1)^{r-1}\binom{k}{r}s_r$ (hol/Eis absorbed),
$|s_r|\le T_r^2(\log N)^{O(1)}$ (Cauchy/large-sieve scaling cap
[HEURISTIC scaling, objective-spectral §4] imposed as a model
constraint, generously). No individual bound on $U$ or $\Delta$
beyond this is known [OPEN], so $\mathfrak M$ is the honest
class in which "does clause X imply clause Y from what is
known" is tested. Twist point: $f'\equiv+0.9152$,
$E_{\mathrm{spec}}/\mathfrak U=1.1178$ [MODEL, prior DYAS];
provable ceiling $E/W\le2.8432$, factor $14.04$ over needed
$\kappa$ [PROVED arithmetic].

## 3. Implications that hold

### 3.1 MISS-SPEC $\iff$ MIN, modulo side inputs [CONDITIONAL]

Side inputs S0: (i) exact spectral assembly identity with
$E_{\mathrm{spec}}$ as above; (ii) two-sided main-term
identification $\mathrm{main}=-\kappa\mathfrak U+o(\mathfrak U)$
in smoothed normalisation; (iii) unsmoothing
$\phi\to\mathbf1$ at $o(W)$ cost. Given S0, MISS-SPEC $\iff$
MIN with existential margin possibly shrunk: pure algebra,
FrontDoor `estimate_implies_min` and
`min_implies_form2_of_main` (MIN $\to$ `Form2` given two-sided
main; `Form2` $\to$ MIN unconditionally as interface). Without
S0 the equivalence is not available: the assembly is schematic
[HEURISTIC], single-$\phi$ smoothed MIN $\Rightarrow$ MIN is
FALSE as stated (endpoint strips, objective-spectral §1), and
MISS-SPEC is then a statement about a schematic sum, formally
incomparable with MIN. All comparisons below are modulo S0,
labelled CONDITIONAL where they use it. Note the $o$-variant
MISS-SPEC$_o$ ($E_{\mathrm{spec}}=o(\mathfrak U)$) would be
strictly stronger than MIN [PROVED, MODEL: $f\equiv-c$,
$0<c<\kappa$, satisfies MIN, $E/\mathfrak U=\kappa-c\not\to0$];
the margin form actually stated is the equivalent one.

**Corollary (no weaker sufficient target)** [PROVED logic]:
if $X\Rightarrow$ MIN and MIN $\Rightarrow$ MISS-SPEC (mod S0),
then $X$ is equivalent to or strictly stronger than MISS-SPEC
in implication order. A "strictly weaker" NEG-MOLL that still
closes MIN cannot exist. Any genuine weakening must weaken S0
or the conclusion, not the estimate.

### 3.2 $\mu_4^+=o(1/M)\Rightarrow$ MIN, strictly [PROVED]

Directive 16 fragment A §1: Markov exclusion, threshold
$o(1/M)$ sharp, no mean input; $\mu_4^+=o(1/M)\Rightarrow
\sup_I(f-f_0)_+=o(1)$, uniform convergence to margin $\kappa$,
whereas MIN allows $f\equiv-c$, $c<\kappa$, with
$\mu_4^+=(\kappa-c)^4\ne o(1/M)$ [MODEL]. Hence
$\mu_4^+\Rightarrow$ MIN $\iff$ MISS-SPEC (mod S0), converse
false. Two-sided $\mu_4$ about $f_0$ is HEURISTICALLY FALSE
(drift $-0.709/\log x$; Jensen step PROVED) and is not used.

### 3.3 Repaired conjunction $\Rightarrow$ MISS-SPEC [PROVED algebra]

NEG-MOLL\* with $\alpha+\beta\le\kappa-c$ gives
$\limsup E_{\mathrm{spec}}/\mathfrak U\le\alpha+\beta\le\kappa-c$
by $E_{\mathrm{spec}}=U+\Delta$ and limsup subadditivity.
One-sided clauses suffice; absolute/$o$/power-saving forms are
stronger than needed. In FrontDoor terms this is `Form2` with
the error split $E=U+\Delta$ and two one-sided error bounds;
`estimate_pointwise` algebra extends trivially. The analytic
content is entirely in the split. [CONDITIONAL on S0 for the
step to MIN.]

## 4. Non-implications; tail and short clauses separately

### 4.1 SHORT-lit is scale-insufficient [PROVED arithmetic]

Assembled, SHORT-lit permits
$U\le N^{1/2}\sum_r\binom{k}{r}CT_r^{2-\delta}
\asymp N^{1/2}T_k^{2-\delta}=N^{3/2-\delta/2}$ at the worst
piece $r=k$ ($T_k=N^{1/2}$ for every $k$), against needed
$U\lesssim\mathfrak U\asymp N/\log N$: overshoot factor
$\asymp N^{1/2-\delta/2}\log N\to\infty$ for every $\delta<1$,
$\asymp\log N$ at $\delta=1$, sufficient only for $\delta>1$.
Since the statement is $\exists\delta>0$, a prover supplying
$\delta=1/2$ satisfies it while leaving $U$ up to
$N^{5/4}$-scale allowance. Random-sign heuristic
$s_r\approx T_r$ [HEURISTIC, Directive 15 fragment B §4] is
$\delta=1$ borderline; per-piece $\delta>1$ asks below RMS
heuristic at every even $N$ and is HEURISTICALLY FALSE as a
per-piece uniform bound — the needed cancellation is joint
over $r$ (and against $\Delta$), not per-piece power saving.
Compare needed inner bound: $s$-joint $\lesssim
\mathfrak U/N^{1/2}\asymp N^{1/2}/\log N=T_k/\log N$ at $r=k$,
$N^{1/2}/\log N$ independent of $r$ (i.e. $T_r^{k/r}/\log N$ in
$T_r$ units). $T_r^{2-\delta}$ matches this at no piece
uniformly. **The Directive 15 §9 claim that NEG-MOLL "passes
the twist gate in principle (false on countermodel)" is
incorrect for the literal bound** [PROVED, §4.2]; it holds only
for the repaired margin form.

### 4.2 Literal conjunction does not imply MISS-SPEC/MIN/$\mu_4^+$ [MODEL]

Twist decomposition: $f'\equiv+0.9152$, $\Delta\equiv0$,
$U=E_{\mathrm{spec}}=1.1178\,\mathfrak U$, realised by
$s_k=U/N^{1/2}\asymp T_k/\log N$, $s_r=0$ for $r<k$ (within
$\mathfrak M$ caps). Then TAIL-abs holds ($0=o(N/\log N)$),
SHORT-lit holds with $\delta=1/2$
($T_k/\log N\ll T_k^{3/2}$), even in absolute reading; but
MISS-SPEC fails ($1.1178>\kappa-c$), MIN fails,
$\mu_4^+=(0.9152+\kappa)^4\asymp1.56\ne o(1/M)$. Hence
NEG-MOLL-lit $\not\Rightarrow$ MISS-SPEC/MIN/$\mu_4^+$, and it
fails the twist gate as a sufficient input: both clauses are
true on this twist decomposition. Each clause alone likewise
does not imply any of the three (same model).

### 4.3 MIN/MISS-SPEC does not imply either clause; repaired form is strictly stronger [MODEL]

Cancellation decomposition: $f\equiv-c$ (MIN and MISS-SPEC
hold, $E_{\mathrm{spec}}=(\kappa-c)\mathfrak U$), but
$U=10\mathfrak U$, $\Delta=E_{\mathrm{spec}}-U\approx-10\mathfrak U$:
SHORT\* fails, TAIL-abs fails, TAIL+ holds. Or
$U=-10\mathfrak U$, $\Delta\approx+10\mathfrak U$: SHORT\*
holds, TAIL+ and TAIL-abs fail. Or $s_k=T_k^2/\log T_k$,
$\Delta$ cancelling: SHORT-lit fails for every $\delta>0$
($T_k^2/\log T_k\not\le CT_k^{2-\delta}$), within
$\mathfrak M$ cap. Hence MIN/MISS-SPEC $\not\Rightarrow$
SHORT-lit, SHORT\*, TAIL-abs, TAIL+, NEG-MOLL-lit, or
NEG-MOLL\*. Combined with §3.3: **NEG-MOLL\* is strictly
stronger than MISS-SPEC/MIN** (sufficient, not necessary;
forbids $U$–$\Delta$ cancellation and, in $o$/absolute forms,
also forbids negative excursions and slow convergence).
**NEG-MOLL-lit is incomparable with MISS-SPEC/MIN**
(neither direction, §§4.2–4.3). Tail alone and short alone
(literal or repaired) are each incomparable with
MIN/MISS-SPEC: sufficiency fails by §4.2-type models
($\Delta=0$, $U$ twist; or $U=0$, $\Delta$ twist), necessity
fails by cancellation models above. [All PROVED in
$\mathfrak M$.]

Heuristic truth of the separate clauses is a further question,
not settled by strength: TAIL-abs $o(N/\log N)$ asserts that
shortening $\mathcal A_{f,r}$ (length $T_r^2$, coefficients
$\mu_{\le z_0}^{*r}$) to $\mathcal M_f$ (length $T_r^{1/2}$,
coefficients $\mu$) changes the assembled error by $o$(main),
uniformly — Directive 15 identifies this as equivalent-strength
joint Heath–Brown cancellation [OPEN]; random-sign scaling
$s_r^{\mathrm{full}}-s_r^{\mathrm{short}}\approx T_r$ per piece
[HEURISTIC] makes the $o$-form plausible only through joint
$r$-cancellation, i.e. through the parity content itself.
SHORT-lit is HEURISTICALLY true ($s_r\approx T_r\ll
T_r^{2-\delta}$) but OPEN and, per §4.1, useless at that scale.

### 4.4 Literal wording gaps that independently break sufficiency [PROVED identification]

Even with $\delta>1$ or repaired scale, the literal sum omits:
holomorphic and Eisenstein spectrum; the sieve factor in
$\mathcal B_f$ vs bare $L(1/2,\psi_f)$ (exponent
$a\in\{1,2\}$ underived); log-derivative factors in
$\mathcal A_{f,r}$; coefficient change
$\mu_{\le z_0}^{*r}\to\mu$ inside the tail; joint signs
$(-1)^{r-1}\binom{k}{r}$. Any omitted term can carry the twist
error $1.1178\,\mathfrak U$ while stated clauses hold [MODEL].
A sufficient statement must either include all terms in $U$ or
charge every omission to $\Delta$ explicitly. NEG-MOLL\* in
§1 is defined that way; NEG-MOLL-lit is not.

## 5. $\mu_4^+$ vs NEG-MOLL: incomparable [MODEL]

- NEG-MOLL\* $\not\Rightarrow\mu_4^+$: $f\equiv-c$,
  $U=E_{\mathrm{spec}}=(\kappa-c)\mathfrak U$, $\Delta=0$
  satisfies NEG-MOLL\* (margin form) and MIN/MISS-SPEC, but
  $\mu_4^+=(\kappa-c)^4$. Even $o$-form NEG-MOLL\*
  ($E_{\mathrm{spec}}=o(\mathfrak U)$, i.e. $f\to f_0$
  uniformly mod S0) does not imply $\mu_4^+=o(1/M)$:
  $f=f_0+1/\log N$ gives $\mu_4^+\asymp(\log x)^{-4}\gg1/x$
  on dyadic windows; $\mu_4^+$ needs
  $\sup(f-f_0)_+=o(x^{-1/4})$, a rate, not just convergence.
- $\mu_4^+\not\Rightarrow$ NEG-MOLL-lit or NEG-MOLL\*:
  $f$ with $\mu_4^+=o(1/M)$ (e.g. $f\equiv f_0$) and
  cancellation decomposition $U=10\mathfrak U$,
  $\Delta=-10\mathfrak U$ (TAIL-abs, SHORT\* fail), or
  $s_k=T_k^2/\log T_k$ with cancelling $\Delta$ (SHORT-lit
  fails). $\mu_4^+$ constrains $f$ only; the split $U/\Delta$
  is invisible to it.
- SHORT/TAIL alone vs $\mu_4^+$: incomparable by the same
  models ($U=0$, $\Delta$ twist: SHORT\* holds, $\mu_4^+$
  fails; $\Delta=0$, $U$ twist: TAIL holds, $\mu_4^+$ fails).

So the two live sufficient routes are strictly stronger than
MIN along orthogonal axes: $\mu_4^+$ = no exceptions + margin
rate toward $f_0$; NEG-MOLL\* = no cancellation between short
and tail spectral parts. Neither contains the other.

## 6. Exact short sum, twist test, collapse (for re-scoped B)

The signed short-mollifier sum whose *joint assembled* bound
would matter [OPEN] is, for each piece $r$ and then jointly,

$$U(N)=N^{1/2}\sum_{r=1}^{k}(-1)^{r-1}\binom{k}{r}
\sum_{f}\widetilde\Phi_r(t_f)\,
\frac{\lambda_f(N)\,
\Bigl[\sum_{d\le T_r^{1/2}}\frac{\mu(d)\lambda_f(d)}{\sqrt d}
w\!\left(\frac{d}{T_r^{1/2}}\right)\Bigr]\,
\mathcal B_f}{L(1,\psi_f,\mathrm{Ad})}
\ +\ (\mathrm{hol})+(\mathrm{Eis}),$$

with $\mathcal B_f$ of $L(1/2,\psi_f)$-type (sieve factor and
exponent NOT claimed). Needed: $\limsup U/\mathfrak U\le\alpha$,
$\alpha<\kappa$, jointly with TAIL+ — **not**
$s_r\ll T_r^{2-\delta}$ per piece. Hecke expansion
$\lambda_f(N)\lambda_f(d)=\sum_{e\mid(N,d)}\lambda_f(Nd/e^2)$
turns the bracket into a short Dirichlet polynomial at
arguments $\lesssim NT_r^{1/2}$ [PROVED identity], the BHKM-ratio
shape; but the sum is a signed *linear* moment with
$\lambda_f(N)$ twist and $L(1/2)$-type factor at fixed $N$,
uniform in even $N$ — not an $L^2$ large-sieve sum. The $L^2$
version $\sum_f|\sum_d a_d\lambda_f(d)|^2\ll
(T^2+T^{1/2})\|a\|^2$ is PROVED lit. (Deshouillers–Iwaniec) and
sign-flip invariant, hence twist-blind and insufficient
[PROVED identification, Directive 15 §3]: $\mu\to|\mu|$ or sign
flips preserve it while flipping $U$.

**Twist test** [PROVED in $\mathfrak M$]: SHORT-lit and
TAIL-abs/TAIL+ are each true on a twist decomposition (§4.2),
so neither passes the gate alone, and their literal conjunction
does not either. NEG-MOLL\* (margin split) is false on every
twist decomposition, since $U+\Delta=1.1178\,\mathfrak U>
(\kappa-c)\mathfrak U$ forces a clause to fail; it passes the
gate as a statement. No known input proves it [OPEN]:
negative-moment literature is conditional/lower-bound/GL(1)
[PROVED lit. assessment, Directive 15 §5], and reciprocity has
no smaller family to trade to (twist $N$, family $T_r^2\le N$).

**Collapse?** Statement-level: NEG-MOLL\* does not collapse to
MISS-SPEC (strictly stronger, §4.3); SHORT\* given TAIL+
collapses trivially to MISS-SPEC by $E=U+\Delta$ algebra, which
is the point — the tail clause is where equivalent-strength
joint cancellation sits, so proving SHORT\* alone, however
tractable the family$^{1/4}$ ratio looks, leaves MIN untouched
unless TAIL+ is proved independently, and TAIL+ has no known
proof route below joint-HB strength [OPEN]. Proof-level
collapse (dualising the short sum reintroduces long dual/tail
terms) is HEURISTIC/OPEN, not proved; it must not be asserted.
Difficulty ordering [assessment on PROVED scales]: SHORT-lit
$<$ SHORT\* $\approx$ tail $\approx$ MISS-SPEC in difficulty,
while implication ordering is incomparable/strict as above.
Conflating the two orderings is what made literal NEG-MOLL
look like a weaker best target.

## 7. Implication graph

```
mu4+ = o(1/M) ──► MIN ◄──► MISS-SPEC (margin)     [mod S0]
                     ▲            ▲
                     │            │
              NEG-MOLL* (repaired, strictly stronger)
              = SHORT* (joint, margin) ∧ TAIL+

NEG-MOLL-lit = SHORT-lit (T^{2-δ}) ∧ TAIL-abs
   ──✗──► MIN/MISS-SPEC/mu4+     (twist model, §4.2)
   ◄──✗── MIN/MISS-SPEC/mu4+     (cancellation models, §4.3)
   ⇒ incomparable; insufficient; retire literal form

SHORT-lit, SHORT*, TAIL-abs, TAIL+  each alone:
   incomparable with MIN, MISS-SPEC, mu4+   [MODEL]
NEG-MOLL* vs mu4+: incomparable, both strictly > MIN  [MODEL]
MISS-SPEC_o (E=o(U)) strictly > MIN; margin form ≡ MIN [mod S0]
```

| Claim | Label |
|---|---|
| MISS-SPEC (margin) $\iff$ MIN modulo S0; no weaker sufficient target | CONDITIONAL; logic PROVED |
| $\mu_4^+=o(1/M)\Rightarrow$ MIN, strict; two-sided form drift-false | PROVED; HEURISTIC false |
| SHORT-lit scale shortfall $N^{1/2-\delta/2}\log N$; $\delta>1$ threshold | PROVED arithmetic |
| NEG-MOLL-lit $\not\Rightarrow$ MIN/MISS/$\mu_4^+$ (twist, $\Delta=0$) | PROVED [MODEL] |
| MIN/MISS/$\mu_4^+\not\Rightarrow$ SHORT/TAIL/NEG clauses (cancellation) | PROVED [MODEL] |
| NEG-MOLL\* $\Rightarrow$ MISS-SPEC, strictly stronger | PROVED algebra [MODEL strictness] |
| Tail/short alone incomparable with MIN/MISS/$\mu_4^+$ | PROVED [MODEL] |
| NEG-MOLL\* vs $\mu_4^+$ incomparable | PROVED [MODEL] |
| SHORT-lit heuristically true ($s_r\approx T_r$); TAIL $o$-form joint-HB strength | HEURISTIC; OPEN |
| Short sum signed linear moment, not $L^2$ large sieve; $L^2$ twist-blind | PROVED identification |
| NEG-MOLL\* itself; MISS-SPEC; MIN; Goldbach | OPEN |

**Final verdict:** literal NEG-MOLL is incomparable with and
insufficient for MISS-SPEC/MIN — retire it, do not rename it.
The repaired split NEG-MOLL\* is a strictly stronger sufficient
condition whose tail clause carries equivalent-strength
difficulty; it is not a weaker best target, and fragment B is
not triggered as presupposed. MIN, MISS-SPEC, $\mu_4^+$,
separation and Goldbach remain unproved.
