# DYAS Directive 17, fragment B — negative-moment / short-mollifier literature sweep and conditional theorem

Internal, 14 Dec 2026. Bounded sweep only: Harper,
Radziwiłł–Soundararajan (and Heap–Radziwiłł–Soundararajan),
Bettin–Chandee (spelling verified below), Blomer–Khan and
follow-ups, BHKM, plus the negative-moment literature proper
(Gonek/Bui–Florea, Gao) needed to locate NEG-MOLL. Inputs:
`directive15-spectral-reciprocity.md` §9 (NEG-MOLL),
`directive15-B-literature.md` §§1–4, `directive16-A-mu4-fi.md`
§§0–1.1 ($\mu_4^+$ implication, correlation scales).
**MIN is NOT proved. Goldbach is NOT proved. NEG-MOLL is NOT
proved. No literature result below is a fixed-shift signed bound
usable for NEG-MOLL.** Labels on every claim: PROVED (incl.
PROVED lit.), CONDITIONAL, HEURISTIC, OPEN, EQUIVALENT, FALSE,
PREPRINT (unrefereed, never load-bearing).

Name checks [PROVED lit.]: **Bettin–Chandee**, not
"Betta–Chandee" — Sandro Bettin and Vorrapan Chandee,
*Trilinear forms with Kloosterman fractions*; with Maksym
Radziwiłł, *The mean square of the product of the Riemann
zeta-function with Dirichlet polynomials*, J. reine angew. Math.
729 (2017) 51–79. BHKM is Blomer–Humphries–Khan–**Milinovich**
(not Milićević), *Motohashi's fourth moment identity for
non-archimedean test functions and applications*, Compos. Math.
156 (2020) 1004–1038.

## 0. The exact object a literature bound would have to match

Notation as in Directive 16-A [PROVED definitions]: $N$ even,
$\mathscr L(N)=S(N)-G(N)$,
$W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2}$,
$f=\mathscr L/W$, $f_0=C_2(\ln2-1)=-0.2025725\ldots$,
$\kappa=C_2(1+\ln2)=1.1177511\ldots$ [HEURISTIC pointwise limits
for $f_0,\kappa$]. MIN: $\mathscr L(N)\le-cW(N)$ for all large
even $N$, some fixed $c>0$ [OPEN].

NEG-MOLL (Directive 15 §9; 15-B §4) [OPEN; tail clause
EQUIVALENT-strength]: uniformly in even $N$ and in the spectral
window $T=T_j$, with short mollifier
$\mathcal M_j=\sum_{D\le T^{1/2}}\mu(D)\lambda_j(D)D^{-1/2}
w(D/T^{1/2})$ (length $T^{1/2}=$ family$^{1/4}$, family size
$\asymp T^2$ by Weyl's law),

$$\sum_j\widetilde\Phi(t_j)\,
\frac{\lambda_j(N)\,\mathcal M_j\,L(1/2,\psi_j)}
{L(1,\psi_j,\mathrm{Ad})}\ll T^{2-\delta}
\quad\text{one-sidedly in the assembled }E_{\rm spec},$$

**and** replacing the full Heath–Brown mollifier $\mathcal A_j$
(length $T^2=$ family$^{1}$) by $\mathcal M_j$ changes
$E_{\rm spec}(N)$ by $o(N/\log N)$ uniformly in even $N$.

Five simultaneous requirements, against which every theorem
below is checked [PROVED identification, Directive 15-B §1]:
(i) **fixed shift** $N$, uniform in even $N$, no average over
$N$; (ii) **signed** — $\mu$-signs in $\mathcal M_j$ and the
$\lambda_j(N)$ twist retained, one-sided conclusion, no absolute
values inside; (iii) **GL(2) spectral family** with twist
$N$ as large as family$^{1}$ ($T^2\le N$ on the worst piece),
not a small twist $\ell\ll$ family$^{1/2}$; (iv) **mollifier
ratio** length $=$ family$^{1/4}$ for the short clause, but the
object actually arising has ratio $1$, the difference being the
tail clause; (v) **power saving** $T^{-\delta}$ against family
size $T^2$, plus tail $o(N/\log N)$ — logarithmic savings do
not suffice. Random-sign heuristic predicts the signed sum is
$\approx T$ [HEURISTIC], so $T^{2-\delta}$ is far weaker than
the truth; the obstruction is purely that no theorem
decorrelates $\lambda_j(N)$ from $\mathcal M_jL(1/2,\psi_j)$
across the family at fixed $N$ [OPEN].

Twist gate [PROVED abstract countermodel, prior DYAS]: any
sufficient input must be **false** on $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=f'\equiv+0.9152$ (note $0.9152+0.2025725=
1.1178\approx\kappa$). Absolute-value, family-averaged inputs
are true there and are Type-I in disguise for MIN [PROVED
identification, Directive 15-B §1].

## 1. Harper: sharp conditional positive moments — absolute, $k\ge0$, RH

**Theorem (Harper 2013)** [PROVED lit., CONDITIONAL on RH]:
for fixed $k\ge0$ and all large $T$,
$\int_T^{2T}|\zeta(1/2+it)|^{2k}\,dt\ll_k T(\log T)^{k^2}$,
sharp up to the implicit constant. This refines Soundararajan's
RH bound $\ll_{k,\epsilon}T(\log T)^{k^2+\epsilon}$ by bounding
$\log|\zeta(1/2+it)|$ by a sum of many short Dirichlet
polynomials (prime sums at multiple scales) rather than one.

Check against §0 [PROVED identification]: family is the
$t$-aspect (size $\asymp T$), integrand is $|\zeta|^{2k}$ —
**absolute, positive moment, $k\ge0$ only**; there is no
negative moment ($k<0$ is excluded, and $\zeta$ has zeros on
the line under RH, so the unshifted negative moment is not even
finite), no sign, no fixed shift $N$, no $\lambda_j(N)$ twist,
no GL(2) family. The "short Dirichlet polynomials" are
majorants for $\log|\zeta|$, not a $\mu$-mollifier correlated
against a Hecke eigenvalue; their lengths are sub-polynomial
prime-sum truncations, not family$^{1/4}$ in the BHKM sense.
True on the twist countermodel (it never mentions Liouville
$\lambda$). **Usable for NEG-MOLL: no** [FALSE as a candidate
input]. Harper's later character-sum moment work (low moments
$\frac1{r-1}\sum_{\chi\bmod r}|\sum_{n\le x}\chi(n)|^{2q}$,
$0\le q\le1$, $x\le r^{0.499}$ and extensions) is likewise
absolute-value and family-averaged [PROVED lit./PREPRINT for
the 2026 items]; the $\mu$-twist variant bounds
$|\sum_n\mu(n)\chi(n)|$ moments — absolute value outside, so
the $\mu$-signs are inside a modulus and the conclusion is a
size bound, not a signed one-sided bound at fixed shift
[PROVED identification].

## 2. Radziwiłł–Soundararajan: lower bounds, upper-bound principle, mollifier limits

Three distinct bodies of work, none signed/fixed-shift:

(a) **Continuous lower bounds** (Radziwiłł–Soundararajan)
[PROVED lit.]: for real $k\ge1$ (in their normalisation,
$2k$-th moment), $M_k(T)=\int_0^T|\zeta(1/2+it)|^{2k}dt
\gg_k T(\log T)^{k^2}$ unconditionally, continuous in $k$;
method applies to $L$-function families where slightly more
than the first moment is understood. Heap–Soundararajan extend
tight lower bounds to $0<k\le1$ [PROVED lit.]. Lower bounds on
absolute moments: wrong direction, wrong sign structure for
NEG-MOLL [PROVED identification].

(b) **Upper-bound principle** (Radziwiłł–Soundararajan 2015;
Heap–Radziwiłł–Soundararajan 2019) [PROVED lit.]: roughly, if a
$k$-th moment in a family can be computed with a little room
to spare — power-saving error, equivalently the moment twisted
by a **short Dirichlet polynomial** — then sharp upper bounds
$\ll(\text{family size})(\log)^{k^2}$-type hold for all moments
below $k$. Instance: $\int_0^T|\zeta(1/2+it)|^{2k}dt\ll
T(\log T)^{k^2}$ unconditionally for all real $0\le k\le2$,
using the fourth moment of $\zeta$ twisted by a short
Dirichlet polynomial (Hughes–Young; Bettin–Bui–Li–Radziwiłł).
Quantifiers: $k$ fixed in $[0,2]$, absolute moment, $t$-family;
the short polynomial is an auxiliary device whose length is a
small power of $T$, and the conclusion discards all phase.
This is the closest *methodological* relative of "short
mollifier" technology, and it proves the opposite kind of
statement from NEG-MOLL: an absolute upper bound on a positive
moment, true on the twist [PROVED identification].

(c) **Limitations to mollifying $\zeta(s)$** (Radziwiłł)
[PROVED lit.]: for mollifiers $M_\theta$ of length $T^\theta$,
$I(M_\theta)=\frac1T\int_T^{2T}|\zeta(1/2+it)M_\theta(1/2+it)|^2dt
\ge c/\theta$ for all $\theta>0$ and all such $M_\theta$,
unconditionally, for some absolute $c>0$; under RH + pair
correlation $c\ge1-\epsilon$ for large $\theta$. I.e. mollified
second moments have a floor — mollification cannot make the
mean square $o(1)$. Relevant as a warning [PROVED
identification]: in the $\zeta$ $t$-aspect, even arbitrarily
long mollifiers do not produce cancellation below the diagonal
floor in mean square. NEG-MOLL asks for signed cancellation
across a spectral family at fixed $N$, a different quantity,
so (c) does not falsify NEG-MOLL; but it kills any naive
"mollify harder" intuition and confirms that absolute mollified
moments are diagonal-dominated, hence twist-blind.

**Usable for NEG-MOLL: no** — (a) wrong direction, (b) absolute
positive moments, (c) a limitation on absolute mollification
[FALSE as candidate inputs; (b) is methodologically adjacent
only].

## 3. Bettin–Chandee (+ Radziwiłł): trilinear Kloosterman, mean square past $T^{1/2}$

**Theorem (Bettin–Chandee–Radziwiłł 2017, Thm 1)** [PROVED
lit.]: let $A(s)=\sum_{n\le T^\theta}a_nn^{-s}$ be an
**arbitrary** Dirichlet polynomial, $\theta<1/2+\delta$ with
$\delta=1/66\approx0.01515$ (i.e. $\theta<17/33$), $\phi$ a
fixed smooth weight. Then
$\int|\zeta(1/2+it)|^2|A(1/2+it)|^2\phi(t/T)dt$ equals the
diagonal main term
$\sum_{d,e\le T^\theta}\frac{a_d\bar a_e}{[d,e]}
\int(\log\frac{t(d,e)^2}{2\pi de}+2\gamma)\phi\,dt$
plus error $O(T^{3/20+\epsilon}N^{33/20+\epsilon}+T^{1/3+\epsilon})$,
$N=T^\theta$. This breaks the $\theta=1/2$ barrier for
arbitrary polynomials (Balasubramanian–Conrey–Heath-Brown had
$\theta<1/2$; mollifier-shaped $A$ allowed
$\theta<1/2+1/34$); via Watt, special-shaped polynomials reach
length $T^{3/4}$. The engine is Bettin–Chandee's trilinear
Kloosterman-fraction estimate (balanced bilinear saving
$X^{1/20-o(1)}$ over trivial, arbitrary sequences [PROVED
lit.], Directive 15-B §3.5). Application: sharp upper bound
for the third moment of $\zeta$ ($k=3/2$ in §1 notation),
i.e. the $k=1+1/n$ cases in the Heap–Radziwiłł–Soundararajan
range. The authors state explicitly that the proof does not
extend to Dirichlet $L$-functions in the $q$-aspect without
additional input [PROVED lit.].

Check against §0 [PROVED identification]: family $t\in[T,2T]$
(size $T$), polynomial length $T^{1/2+1/66}$ — ratio exponent
$\approx0.515$ against family $T$, which *exceeds* the
family$^{1/4}$ ratio of NEG-MOLL's short clause; but the
comparison is meaningless for DYAS because the integrand
$|\zeta|^2|A|^2$ is **nonnegative**: all $\mu$-signs in a
mollifier-shaped $A$ are squared away, the main term is the
diagonal, and the conclusion is an asymptotic for an absolute
mean square. No $\lambda_j(N)$, no fixed shift, no one-sided
signed bound; arbitrary-sequence hypotheses make it true on
the twist by construction. The trilinear estimate itself is a
bound on $\sum\alpha_m\beta_n\gamma_\ell e(\cdot)$ with
absolute values on coefficients — twist-blind [PROVED
identification, Directive 15-B §3.5].

**Usable for NEG-MOLL: no** [FALSE as candidate input]. Its
real content for DYAS is already priced in Directive 15: the
$1/20$ bilinear saving is below the smallest needed saving
$1/6$ at piece $j=2$, with mismatched sum shape.

## 4. Blomer–Khan and follow-ups: signed twist, nonnegative moment, small twist

**Theorems (Blomer–Khan 2019)** [PROVED lit., Directive 15-B
§3.1]: $q,\ell$ distinct odd primes. Reciprocity:
$\sum_{f\text{ level }q}L(1/2,f)^4\lambda_f(\ell)
\rightsquigarrow\sum_{f\text{ level }\ell}L(1/2,f)^4
\lambda_f(q)$, main term $\ll\ell^{\theta-1+\epsilon}+
q^{\theta-1+\epsilon}$, $\theta=7/64$. Twisted fourth moment
$\ll(q\ell)^\epsilon(q\ell^{-1/2}+q^{1/2+\vartheta}\ell^{1/2})$,
optimal (modulo Ramanujan) for $\ell\le q^{1/2}$. Fifth moment
$\ll q^{1+\vartheta+\epsilon}$; level-aspect subconvexity
$L(1/2,f)\ll q^{1/4-(1-2\vartheta)/24+\epsilon}\approx q^{0.217}$.

This is the only item in the sweep with a **signed** Hecke
twist $\lambda_f(\ell)$ inside the family sum — and it still
fails §0 on three counts [PROVED identification]:
(i) the moment factor $L(1/2,f)^4\ge0$ is a fourth power, not
the first power $L(1/2,\psi_j)$ times a $\mu$-mollifier
$\mathcal M_j$; there is no mollifier at all, short or
otherwise, and no negative-moment structure — $\mathcal M_j
L(1/2,\psi_j)$ approximates $1$ (inverse $L$-value times
$L$-value), whereas $L(1/2,f)^4$ is large and positive;
(ii) the useful twist range is $\ell\le q^{1/2}=$
family$^{1/2}$, while DYAS needs twist $N$ up to family$^{1}$
($T^2\le N$ worst piece) — at $\ell\asymp q$ the Blomer–Khan
bound is $\approx q^{1+\vartheta}$, worse than trivial family
size, and reciprocity trades to a dual family of level $\ell$
that is not smaller [PROVED arithmetic];
(iii) the conclusion is an absolute bound $\ll$, not one-sided
in an assembled error with a sign to protect; it is an exact
identity/bound about automorphic forms, true on the twist
countermodel.

Follow-ups widen scope, not sign structure [PROVED lit. as to
scope; 2025–2026 items PREPRINT]: Kwan's GL(3)$\times$GL(2)
spectral moment formulae I–III (2024–2025), Wu's adelic
Motohashi generalisation, Fourier-analytic unification
(Dec 2025, arXiv:2512.03305), Yang's symmetric spectral
reciprocity for GL(2) over number fields with uniform
subconvexity $L(1/2,\pi)\ll C(\pi)^{1/4-1/120+\epsilon}$
(2026 PREPRINT, arXiv:2607.04476 — note explicitly that the
amplified fourth-moment spectral side is **nonnegative**).
Kowalski–Michel–VanderKam-type twisted fourth moments
$M(\ell)=\sum_f^h\lambda_f(\ell)|L(f,1/2+\mu)|^4$, $\ell<q$,
with asymptotic $=$ main terms $+O(q^{-\eta(\ell)})$,
$\ell\le q^{1/15}$ for the essentially optimal bound
(DFI), are the same shape: signed twist, nonnegative moment,
small $\ell$ [PROVED lit.]. **Usable for NEG-MOLL: no** —
reciprocity has no smaller family to trade to at twist $N$,
and no follow-up introduces a $\mu$-mollifier, a first-power
$L$-value, or a negative moment [FALSE as candidate input;
OPEN that any such extension exists].

## 5. BHKM: the family$^{1/4}$ benchmark — absolute, squarefree, GL(1) family

**Theorem 4 (BHKM 2020)** [PROVED lit.]: $q$ prime,
$1\le M\le q^{1/4}$, $a(m)$ supported on squarefree $m\le M$,
then $\sum_{\chi\bmod q}|L(1/2,\chi)|^4
\bigl|\sum_{m\le M}a(m)\chi(m)\bigr|^2
\ll_\epsilon\|a\|_\infty(Mq)^{1+\epsilon}$.
Family size $\asymp q$ (characters mod $q$), Dirichlet
polynomial length $q^{1/4}$: ratio exponent $1/4$, the source
of NEG-MOLL's short-mollifier ratio. Theorem 1 is the exact
reciprocity behind it ($q$ prime, $(ab,q)=(a,b)=1$, $a,b$
squarefree, $a\asymp b$, $1/2\le\Re s\le\Re u<3/4$, spectral
side of level $ab$); Corollary 3 gives fifth moment
$\sum_{f\in\mathcal B^*(q)}L(1/2,f)^5e^{-t_f^2}\ll
q^{1+\theta/3+\epsilon}$ and level-aspect
$L(1/2,\psi)\ll q^{1/5+\theta/15+\epsilon}\ll q^{0.2073}$
[PROVED lit.].

Check against §0 [PROVED identification]: the polynomial
enters **squared**, $\bigl|\sum a(m)\chi(m)\bigr|^2$, against
$|L(1/2,\chi)|^4$ — doubly absolute; coefficients $a(m)$ are
arbitrary bounded squarefree-supported, so $\mu$-signs are
permitted as a choice of $a$ but are invisible to the bound,
which holds verbatim for $a=|\mu|$; family is GL(1) characters,
twist is absent (no $\chi(N)$ factor with $N\asymp q$, let
alone $\lambda_j(N)$); conclusion is an absolute upper bound
of diagonal size $(Mq)^{1+\epsilon}$, not a signed saving
below family size. True on the twist. The mollified-fourth-moment
literature since BHKM moves the ratio the *other* way for
asymptotics: Gao–Wu–Zhao (2025 PREPRINT, arXiv:2509.24690)
prove an asymptotic with power-saving error for the fourth
moment mod $q$ mollified by a polynomial of length
$q^{1/22-\epsilon}$, all $q\not\equiv2\pmod4$ — ratio $1/22$,
absolute $|L|^4|A|^2$ shape; Zacharias's mollified fourth
moment has $\mu$-mollifier length $q^\lambda$,
$\lambda<11/8064$, again $|L|^4|M(\chi)|^4$ [PROVED lit./
PREPRINT as marked]. Asymptotic (rather than upper-bound)
control of absolute mollified moments currently lives at
ratios $\ll1/4$; NEG-MOLL needs a *signed* bound at ratio
$1/4$ with an extra twist of size family$^{1}$, plus a tail
clause at ratio $1$ where no absolute asymptotic exists either
[OPEN].

**Usable for NEG-MOLL: no** [FALSE as candidate input]. BHKM
supplies the ratio benchmark and nothing else; Directive 15's
diagnosis stands: DYAS ratio is $1$, BHKM ratio is $1/4$, and
shortening to $1/4$ breaks the Heath–Brown identity, the tail
being main-term scale [PROVED identification].

## 6. Negative moments proper: shifted, conditional, lower-bound, or GL(1)

For completeness, the literature that actually studies
negative moments [PROVED lit. throughout]:

- **Gonek's conjecture** (1989) [OPEN conjecture]: for fixed
  $k>0$, $1/\log T\le\alpha\le1$,
  $\frac1T\int_T^{2T}|\zeta(1/2+\alpha+it)|^{-2k}dt
  \asymp_k\alpha^{-k^2}$, with a transition at
  $\alpha\asymp1/\log T$ (for $0<k<1/2$ the moment saturates
  at $(\log T)^{k^2}$; $k=1/2$ has a logarithmic factor).
  Note the shift $\alpha>0$ off the critical line is essential:
  at $\alpha=0$ zeros make the negative moment diverge.
- **Bui–Florea** (J. reine angew. Math. 806 (2024) 247–288)
  [PROVED lit., CONDITIONAL on RH]: asymptotics for
  $I_{-k}(\alpha,T)$ when $\alpha$ is roughly
  $\gg1/\log T$ and $k<1/2$; nontrivial upper bounds for much
  smaller shifts as long as $\log(1/\alpha)\ll\log\log T$,
  e.g. for $k\ge1/2$ and
  $\alpha\gg(\log\log T)^{4/k+\epsilon}/(\log T)^{1/(2k)}$,
  $I_{-k}\ll(\log\log T)^k(\log T)^{k^2}$ up to the stated
  factors, deteriorating to $T^{(1+\delta)(ku-1/2+k\epsilon)}$,
  $u=\log(1/\alpha)/\log\log T$, for very small $\alpha$.
  Absolute value $|\zeta|^{-2k}$, $t$-family, RH, shift
  $\alpha$ in the $s$-aspect — no resemblance to a signed
  $\lambda_j(N)$-twisted spectral sum beyond the words
  "negative moment" [PROVED identification]. (2026 follow-up
  by Bui–Florea–Heycock sharpening $k<1/2$ to
  $\ll\alpha^{-k^2}$ for $\alpha\gg1/\log T$ is PREPRINT.)
- **Gao** (2022) [PROVED lit., CONDITIONAL]: lower bounds
  $\sum_{0<d\le X,(d,2)=1}^*|L(1/2,\chi_{8d})|^{2k}
  \gg_k X(\log X)^{k(2k+1)}$ for all real $k<0$, assuming
  Chowla's non-vanishing conjecture
  $L(1/2,\chi)\ne0$ for primitive real $\chi$; prime-modulus
  subfamily additionally assumes RH + GRH. Lower bound, GL(1)
  quadratic family, conditional on non-vanishing — wrong
  direction and wrong family for NEG-MOLL. Quadratic twists
  of modular forms have analogous conditional lower bounds
  (2024) [PROVED lit., CONDITIONAL on generalised Chowla].
- **Florea** (IMRN 2023) [PROVED lit.]: shifted negative
  moments of quadratic Dirichlet $L$-functions over function
  fields, asymptotics for $k<1$ in certain shift ranges —
  function-field, absolute, GL(1).

**Usable for NEG-MOLL: no** [FALSE as candidate inputs]. The
honest summary is Directive 15-B §3.3: negative-moment
literature is conditional (RH/Chowla), lower-bound, shifted
off the critical point, or GL(1)/function-field. No upper
bound, asymptotic, or reciprocity for a signed
$\lambda_j(N)$-twisted mollified first moment of GL(2)
$L$-values at any mollifier length was found in this sweep
[OPEN; bounded-sweep negative, not a proof of absence].

### Sweep summary

| result | family / size | mollifier/poly. ratio | signed? | fixed shift? | hypotheses | for NEG-MOLL |
|---|---|---|---|---|---|---|
| Harper 2013 | $t$-aspect, $T$ | prime-sum majorants, sub-poly. | no, $\|\zeta\|^{2k}$, $k\ge0$ | no | RH | no |
| Radziwiłł–Soundararajan lower | $t$/families | short poly. auxiliary | no, lower bound | no | none ($k\ge1$) | no |
| Heap–Radziwiłł–Soundararajan upper | $t$-aspect, $T$ | short poly. auxiliary | no, $0\le k\le2$ absolute | no | none | no |
| Radziwiłł mollifier limits | $t$-aspect, $T$ | any $T^\theta$, floor $c/\theta$ | no, mean square | no | none; RH+PC for $c\to1$ | no (warning) |
| Bettin–Chandee–Radziwiłł | $t$-aspect, $T$ | $T^{1/2+1/66}$, ratio $\approx0.515$ | no, $\|\zeta\|^2\|A\|^2$ | no | arbitrary $A$ | no |
| Blomer–Khan + follow-ups | level $q$ forms, $\asymp q$ | none; twist $\ell\le q^{1/2}$ | twist signed, $L^4\ge0$ | twist $\ell$, not $N\asymp$ family | $q,\ell$ distinct odd primes | no |
| BHKM Thm 4 | characters mod $q$, $\asymp q$ | $q^{1/4}$, ratio $1/4$, squared | no, $\|L\|^4\|\text{poly}\|^2$ | no | $q$ prime, squarefree support | ratio benchmark only |
| Gao–Wu–Zhao mollified 4th | characters mod $q$ | $q^{1/22-\epsilon}$, ratio $1/22$ | no | no | PREPRINT 2025 | no |
| Bui–Florea negative moments | $t$-aspect, $T$ | shift $\alpha\gg1/\log T$ | no, $\|\zeta\|^{-2k}$ | $s$-shift $\alpha$, not $N$ | RH | no |
| Gao negative moments | quadratic $\chi_{8d}$, $\asymp X$ | none | no, lower bound, $k<0$ | no | Chowla non-vanishing (+GRH prime case) | no |
| **NEG-MOLL (needed)** | spectral, $\asymp T^2$ | $T^{1/2}=$ family$^{1/4}$ + tail at ratio $1$ | **yes, one-sided** | **yes, $N$ up to family$^{1}$, uniform even $N$** | — | OPEN |

Every row except the last is true on the twist countermodel
$G'=0$, $S'=0.9152W$ [PROVED identification]: none mentions
Liouville $\lambda$ with its signs correlated against the
family, and absolute-value conclusions are unchanged under
$\mu\to|\mu|$ or under the $1+\lambda$ twist. **Answer to the
sweep question: no fixed-shift signed bound usable for
NEG-MOLL exists in the named literature** [PROVED as a bounded
sweep; the general absence is OPEN].

## 7. Conditional theorem

Two independently studied hypothesis-types are candidates:
quantified signed four-point Chowla (for the $\mu_4^+$ route,
Directive 16-A) and shift-aspect subconvexity (for NEG-MOLL).
They give different things, and one of them gives nothing.
Constants and quantifiers are exact; where an implication
reuses a prior DYAS assembly, that dependence is labelled
rather than re-proved.

### 7.1 The $\mu_4^+$ implication (restated, exact)

Dyadic window $I=\{N\text{ even}:x<N\le2x\}$, $M=|I|\sim x/2$,
$\mu_4^+(f_0)=M^{-1}\sum_{N\in I}((f(N)-f_0)_+)^4$
[PROVED definitions].

**Proposition 1** [PROVED, Directive 16-A §1]: if
$\mu_4^+(f_0)=o(1/M)$ as $x\to\infty$ through dyadic windows,
then MIN holds for **every** fixed $c<0.2025725\ldots=|f_0|$:
there exists $N_0(c)$ such that $f(N)\le-c$, i.e.
$\mathscr L(N)\le-cW(N)$, for all even $N\ge N_0(c)$. No mean
input is used. Proof: $\delta=|f_0|-c>0$;
$f(N)>-c\Rightarrow f(N)-f_0>\delta$, so
$\#\{N\in I:f(N)>-c\}\le M\mu_4^+(f_0)/\delta^4=o(1)$, hence
$=0$ for large $x$. The threshold $o(1/M)$ is sharp for
exclusion from $\mu_4^+$ alone (one spike saturates Markov)
[PROVED]. Note $\mu_4^+(f_0)=o(1/M)$ is **strictly stronger
than MIN** (it implies $\sup_I(f-f_0)_+=o(1)$) [PROVED], and
the two-sided analogue about $f_0$ is HEURISTICALLY FALSE by
the downward drift $\bar f_I-f_0\sim-0.709/\log x$
[HEURISTIC; Jensen step PROVED, Directive 16-A §1]. One-sidedness
is essential; no two-sided drift argument is used below.

Twist gate: on the twist $f'\equiv+0.9152$,
$\mu_4^+(f_0)=(0.9152+0.2025725)^4=(1.1178)^4\approx1.56$,
not $o(1/M)$ [PROVED arithmetic]. The hypothesis of
Proposition 1 is false on the countermodel, as required; any
proof of it must use a twist-false input.

### 7.2 Hypothesis H4: signed four-point Chowla at relative $o(1/X)$

The correlation expansion of the centred fourth moment
(Directive 16-A §1.1) identifies exactly what must be assumed.
With $a_p(N)=\rho_N(N-p)\lambda(N-p)$, block-parity sign rule
(even blocks contribute $\rho_N\ge0$, odd blocks
$\rho_N\lambda$, signs preserved) [PROVED], the centred sum
$\sum_{N\in I}(\mathscr L(N)-mW(N))^4$ decomposes into a
distinct-index term (four-point Liouville correlation
$\prod_{i=1}^4[\rho\lambda](m+h_i)$ times prime-quadruplet
counts, shifts $h_i\asymp x$), a $2{+}1{+}1$ term (one even
block $\rho$, two odd blocks $\rho\lambda$, prime triples),
and $3{+}1$, $2{+}2$, lower terms [PROVED identities].
Scales [PROVED scale, Directive 16-A §1.1]: after centring
cancellation, the distinct term must be evaluated to
**relative $o(1/x)$** accuracy (residual $o(W^4/x)$ per $N$
on average, $W\asymp x/\log^2x$ up to the singular factor),
the $2{+}1{+}1$ term to relative $o(1/\log^2x)$; $W^2$ and
below are automatic. Absolute values destroy this:
distinct absolute mass $\approx\kappa^4W^4\approx1.561W^4$
vs signed $f_0^4W^4\approx0.001684W^4$, factor $\approx928$
at $W^4$ level; $2{+}1{+}1$ factor $\approx30$ at $W^3$ level
[PROVED bounds; ratios from HEURISTIC signed sizes].

**Hypothesis H4 (quantified signed HL–Chowla, dyadic)**
[OPEN]: uniformly over dyadic windows $I$ as $x\to\infty$,
with all signs intact (no absolute values over shifts, blocks,
or $N$):
(i) the distinct-index correlation sum, weighted by
prime-quadruplet counts and rough weights $\rho$, equals its
Hardy–Littlewood singular-series main term with relative
error $o(1/x)$ — equivalently centred residual
$o(W_x^4)$ in total over $I$, $W_x=x/\log^2x$;
(ii) the $2{+}1{+}1$ sum equals its main term with relative
error $o(1/\log^2x)$;
(iii) the dyadic mean satisfies $\bar f_I=f_0+o(1)$
(in particular $\bar f_I\le-m_x$ with $m_x\to|f_0|$; the
$o(1)$ must in fact resolve the drift scale $1/\log x$ if
centring is at $\bar f_I$ itself, which is automatic, or
must be stated about $\bar f_I$ — centring at fixed $f_0$
two-sidedly is HEURISTICALLY FALSE, §7.1).

**Theorem 2 (conditional)** [CONDITIONAL on H4; implication
PROVED]: H4 implies $\sum_{N\in I}(f(N)-\bar f_I)^4=o(1)$,
hence MIN for every fixed $c<0.2025725\ldots$: for large $x$,
$f(N)>-c$ forces $f(N)-\bar f_I>|f_0|-c+o(1)=:\delta+o(1)$,
so $\#\{N\in I:f(N)>-c\}\le o(1)/(\delta+o(1))^4=o(1)$, i.e.
zero exceptions in every large dyadic window. If clause (iii)
is weakened to $\bar f_I\le-m_0$ for a fixed $m_0<|f_0|$
(the form labelled DERIVABLE mean in Directive 16-A), the
same proof gives MIN only for $c<m_0$ [PROVED arithmetic].
H4 does **not** literally prove $\mu_4^+(f_0)=o(1/M)$ as a
first step — the expansion proves the centred statement,
which is stronger in fluctuation control and needs the mean
clause; $\mu_4^+(f_0)=o(1/M)$ then follows from
$\sup_I(f-f_0)_+=o(1)$-type control only with the mean/drift
accounting of Directive 16-A [PROVED identification]. The
conclusion constant is capped at $|f_0|=0.2025725\ldots$ by
the main term itself; no $c\ge|f_0|$ is obtainable this way
[PROVED arithmetic from the heuristic main term; the cap is
HEURISTIC as a statement about $\mathscr L$].

**Independently studied status of H4** [PROVED lit. as to
scope]: Chowla's conjecture (1965) — for distinct **fixed**
shifts $h_1,\dots,h_k$,
$\sum_{n\le x}\lambda(n+h_1)\cdots\lambda(n+h_k)=o(x)$ — is
OPEN for every $k\ge2$ fixed-shift case; proved forms are
logarithmically averaged (Tao, two-point; Tao–Teräväinen,
Helfgott–Radziwiłł, Pilatte for higher/odd cases) and
shift-averaged: Matomäki–Radziwiłł–Tao,
$\sum_{h_1,\dots,h_k\le H}\bigl|\sum_{n\le x}
\lambda(n+h_1)\cdots\lambda(n+h_k)\bigr|
\ll_k\bigl(\frac{\log\log H}{\log H}+(\log x)^{-1/3000}\bigr)H^kx$
for $10\le H\le x$ [PROVED lit.]; Lichtman–Teräväinen prove a
Hardy–Littlewood–Chowla hybrid **on average** over shifts
[PROVED lit.]. H4 differs from every studied form in four
quantified ways [PROVED identification]: (1) relative error
$o(1/x)$, a factor $\asymp x$ stronger than Chowla's $o(1)$
relative error — averaged Chowla/HL at usual strength is a
factor $\asymp X$ short even assuming Chowla/HL
[PROVED scale, Directive 16-A §1.1]; (2) shifts $h_i\asymp x$
growing with $x$, not fixed, and uniformity over the dyadic
window and over the prime-quadruplet weights; (3) prime and
rough ($\rho_N$) weights inside the correlation, with
singular-series main term, not bare $\lambda$; (4) **signed**
summation over shifts with those weights — the proved
averaged forms put absolute values over shifts, destroying
exactly the signed main-term cancellation against centring
that H4 needs [PROVED identification]. H4 is therefore
Chowla-*shaped* and independently motivated, but it is not
Chowla's conjecture, not a named conjecture in the literature
searched, and strictly stronger than Chowla + HL at standard
strength by the factor $x$ in (1) [OPEN; EQUIVALENT to the
centred $\mu_4$ bound itself by Directive 16-A §1.1, hence
strictly stronger than MIN].

**Twist/circularity gate for H4** [PROVED identification]:
the centred-fluctuation part alone does **not** pass the gate
— on the constant twist $f'\equiv+0.9152$ the centred fourth
moment is $0$. What is false on the twist is H4 as stated
with its **specified main terms**: odd blocks
$\rho\lambda$ become $\rho\ge0$ under the $1+\lambda$ twist,
the distinct/$2{+}1{+}1$ main terms change sign and size
($f_0^4$ is replaced by a positive $\kappa$-scale quantity),
and clause (iii) $\bar f_I\to f_0<0$ fails since
$\bar f_I'=+0.9152$. So H4-with-main-term is twist-false, as
required; assuming it unlabelled would be CIRCULAR
(it is EQUIVALENT to centred $\mu_4$ control), labelling it
gives Theorem 2 as an honest CONDITIONAL with the exact
price: relative $o(1/x)$ signed quadruple prime–Liouville
correlation at shifts $\asymp x$.

### 7.3 Shift-aspect subconvexity: what it gives and what it does not

**Hypothesis H-sub (usual subconvexity)** [OPEN in general;
Weyl-strength cases PROVED lit.]: $L(1/2,f)\ll_\epsilon
C(f)^{1/4-\delta+\epsilon}$ for some fixed $\delta>0$,
uniformly in the relevant aspect, or even Lindelöf
$L(1/2,f)\ll_\epsilon C(f)^\epsilon$.

**Proposition 3** [PROVED arithmetic, Directive 15-B §3.4]:
H-sub, even at Lindelöf strength, does **not** imply
NEG-MOLL and does **not** imply MIN. Reasons, quantified:
(i) it is an absolute per-form bound, true on the twist
countermodel, sign-invisible [PROVED identification];
(ii) applied to one $L$-factor with $C\asymp T_j^2\le N$ it
saves at most $N^{-1/4}$ (Lindelöf) or $N^{-1/12}$ (Weyl,
$C^{1/6}$ vs convexity $C^{1/4}$) against needed savings
$N^{-1/6}$ at piece $j=2$ and $N^{-1/2}$ at worst piece
$j=k$; even Lindelöf leaves $N^{1/4}$ overshoot on the worst
piece [PROVED arithmetic]. Shifted-convolution subconvexity
(Blomer: $\sum_{m\le M}\lambda_f(m)\lambda_f(m+h)$ nontrivial
for $h\ll M^{64/39-\epsilon}$-type ranges; Deshouillers–Iwaniec
shifted divisor main $+O(X^{2/3+\epsilon})$) is likewise about
automorphic coefficients $\tau,\lambda_f$, absolute in
application, and unavailable for $\Lambda\cdot b_N$ since
$\zeta(2s)/\zeta(s)$ and $-\zeta'/\zeta$ are not GL(2)
$L$-functions [PROVED lit. + identification, Directive 15-B
§3.2]. No form of absolute subconvexity crosses the sign line.

The only "subconvexity in the shift aspect" that would help
is the signed statement itself:

**Hypothesis H-spec-sub** [OPEN]: the short clause of
NEG-MOLL — signed $\lambda_j(N)$-twisted sum with
family$^{1/4}$ $\mu$-mollifier $\ll T^{2-\delta}$
one-sidedly, uniform in even $N$ — i.e. a power saving
$T^{-\delta}$ over trivial family size $T^2$ at **fixed
shift $N$**, signs retained. This is subconvexity-shaped
(saving over the trivial bound in the shift parameter) and
negative-moment-shaped ($\mathcal M_jL(1/2,\psi_j)\approx1$),
hence independently motivated by §§4–6; but as a signed
GL(2) statement it is **not a named conjecture** in the
literature searched, and no proved case (BHKM ratio $1/4$
absolute GL(1); Blomer–Khan twist $\ell\le q^{1/2}$,
$L^4\ge0$; Bui–Florea shifted $|\zeta|^{-2k}$ under RH)
has its quantifiers [OPEN; bounded-sweep negative].

**Theorem 4 (conditional)** [CONDITIONAL on H-spec-sub +
tail clause + Directive 15 spectral assembly; implication
as assembled there]: if H-spec-sub holds with some fixed
$\delta>0$ uniformly in even $N$ and window $T=T_j$, **and**
the tail replacement $\mathcal A_j\to\mathcal M_j$ costs
$o(N/\log N)$ uniformly in even $N$, then the assembled
error satisfies the MISS-SPEC bound
$\limsup E_{\rm spec}(N)/(2W\log N)\le0.2025725-c$ for some
$c>0$ — in fact with power-saving room, $E_{\rm spec}$ being
$o(\text{main})$ at the assembled scale — and hence MIN
holds, for every fixed $c<0.2025725\ldots$ after the
Directive 15 normalisation [CONDITIONAL]. Neither clause
alone gives anything [PROVED identification]: H-spec-sub
alone controls a short-mollifier sum that is not
$E_{\rm spec}$ (the tail is main-term scale, parity-bearing);
the tail clause alone is EQUIVALENT-strength joint
Heath–Brown cancellation (Directive 15 §§4, 9). The constant
cap $0.2025725\ldots$ is the same main-term cap as in
Theorem 2.

**Twist/circularity gate for H-spec-sub + tail** [PROVED
identification, Directive 15-B §1]: under the twist,
$\mathcal B_j$ acquires an extra positive Eisenstein-like
piece, $\mathcal A_j\mathcal B_j'\approx1+(\text{positive})$
instead of $\approx1$ with cancellation against
$\lambda_j(N)$, so the one-sided $T^{2-\delta}$ bound and the
$o(N/\log N)$ tail bound are both false on
$G'=0$, $S'=0.9152W$. The combined hypothesis passes the gate
as a statement and fails it as a proof: no known input proves
either clause, the tail clause is currently
EQUIVALENT-strength, and assuming the pair unlabelled is
CIRCULAR. Absolute-value weakenings of H-spec-sub
($\sum_j|\lambda_j(N)\mathcal M_jL(1/2,\psi_j)|/L(1,\mathrm{Ad})
\ll T^{2-\delta}$) would be twist-true, are not known either
(the one-coefficient sum is only $\ll T^2+N$ [PROVED lit.]),
and would not imply MIN by Proposition 3's sign argument
[PROVED identification].

### 7.4 What hypothesis gives what

| hypothesis | status | gives | constant | twist-false? |
|---|---|---|---|---|
| $\mu_4^+(f_0)=o(1/M)$ dyadic | OPEN; stronger than MIN [PROVED] | MIN (Prop. 1) [PROVED implication] | any $c<0.2025725$ | yes, $\approx1.56$ on twist |
| H4 signed HL–Chowla, rel. $o(1/x)$ distinct, $o(1/\log^2x)$ $2{+}1{+}1$, mean $\to f_0$ | OPEN; EQUIVALENT to centred $\mu_4$; $\asymp x$ stronger than Chowla+HL standard strength | MIN (Thm 2) [CONDITIONAL] | any $c<0.2025725$; $c<m_0$ if mean only $\le-m_0$ | yes, via specified main terms + mean clause; centred fluctuation alone no |
| Chowla conjecture (fixed shifts, $o(1)$ relative) / averaged Chowla (proved) | OPEN / PROVED lit. | does not give $\mu_4^+$ or MIN; factor $\asymp x$ short, absolute-over-shifts in proved forms [PROVED scale] | — | yes as statement; proved forms twist-blind in application |
| H-sub subconvexity, even Lindelöf | OPEN / Weyl cases PROVED lit. | does not give NEG-MOLL or MIN (Prop. 3) [PROVED arithmetic] | — | no, twist-true |
| H-spec-sub (NEG-MOLL short clause) alone | OPEN; not a named conjecture | nothing about MIN (tail main-term scale) [PROVED identification] | — | yes |
| H-spec-sub + tail $o(N/\log N)$ uniform even $N$ | OPEN; tail EQUIVALENT-strength | MISS-SPEC, hence MIN (Thm 4) [CONDITIONAL on D15 assembly] | any $c<0.2025725$ | yes, both clauses |
| BHKM / Blomer–Khan / BCR / Harper / RS bounds (§§1–6) | PROVED lit. (Harper: RH) | ratio benchmark $1/4$; no signed fixed-shift input | — | no, twist-true |

## 8. Verdict

Bounded sweep answer [PROVED as sweep; general absence OPEN]:
**no fixed-shift signed bound usable for NEG-MOLL exists in
Harper, Radziwiłł–Soundararajan, Bettin–Chandee(–Radziwiłł),
Blomer–Khan and follow-ups, BHKM, or the negative-moment
literature proper.** Every proved theorem is absolute-value
and family-averaged (Harper $k\ge0$ under RH; RS lower bounds
and upper-bound principle $0\le k\le2$; BCR mean square
$|\zeta|^2|A|^2$ at polynomial ratio $\approx0.515$; BHKM
$|L|^4|\text{poly}|^2$ at ratio $1/4$, squarefree, GL(1)),
or signed-twist against a nonnegative fourth power with small
twist $\ell\le q^{1/2}$ (Blomer–Khan), or conditional/
lower-bound/shifted negative moments (Bui–Florea under RH,
$\alpha\gg1/\log T$; Gao under Chowla non-vanishing). All are
true on the twist $G'=0$, $S'=0.9152W$; none has quantifiers
uniform in a fixed even shift $N$ up to family size, with
$\mu$-signs retained one-sidedly.

Conditional content, exact [CONDITIONAL implications PROVED
as stated]: $\mu_4^+(f_0)=o(1/M)$ dyadically implies MIN for
every $c<0.2025725\ldots$ with no mean input (Proposition 1),
and is false on the twist ($\approx1.56$). It would follow
in centred form from H4 — signed four-point HL–Chowla at
relative $o(1/x)$ (distinct) and $o(1/\log^2x)$ ($2{+}1{+}1$),
shifts $\asymp x$, prime/rough weights, signs intact, mean
$\bar f_I\to f_0$ — giving MIN for every $c<0.2025725$
(Theorem 2); H4 is Chowla-shaped but $\asymp x$ stronger in
relative error than Chowla's conjecture, with growing shifts
and signed (not absolute-averaged) summation, EQUIVALENT to
centred $\mu_4$ control, twist-false only through its
specified main terms and mean clause. NEG-MOLL would follow
from, and in assembled form is, H-spec-sub (signed
$T^{2-\delta}$ at family$^{1/4}$ mollifier, uniform even $N$)
plus tail $o(N/\log N)$, giving MISS-SPEC and MIN for every
$c<0.2025725$ (Theorem 4); usual shift-aspect subconvexity,
even Lindelöf, gives neither (Proposition 3: absolute,
twist-true, saving $\le N^{-1/4}$ vs $N^{-1/2}$ needed).
MIN, $\mu_4^+=o(1/M)$, H4, NEG-MOLL, separation and Goldbach
remain OPEN. No theorem manufactured; no push/deploy.

## Sources

Internal (DYAS): `directive15-spectral-reciprocity.md` §9,
`directive15-B-literature.md` §§1–4,
`directive16-A-mu4-fi.md` §§0–1.1, 2.6.

External (web search, 14 Dec 2026; URLs verbatim from search
results):

- Harper, sharp conditional bounds, RH, $k\ge0$:
  https://arxiv.org/pdf/1305.4618
- Radziwiłł, limitations to mollifying $\zeta(s)$, floor
  $c/\theta$: https://www.math.mcgill.ca/radziwill/molliff43.pdf
- Radziwiłł–Soundararajan, continuous lower bounds:
  https://www.math.mcgill.ca/radziwill/ramachandra.pdf
- Heap–Radziwiłł–Soundararajan upper-bound principle,
  $0\le k\le2$; survey of moment bounds:
  https://arxiv.org/pdf/2509.20335 ;
  https://arxiv.org/html/2112.03389
- Bettin–Chandee–Radziwiłł, mean square, $\theta<1/2+1/66$:
  https://www.math.mcgill.ca/radziwill/BCR.pdf
- Blomer–Khan, twisted moments and spectral reciprocity:
  https://arxiv.org/pdf/1706.01245 (via Directive 15-B);
  Yang symmetric reciprocity (PREPRINT):
  https://arxiv.org/html/2607.04476v2
- BHKM Thm 4 / Cor. 3 as quoted in Gao–Wu–Zhao mollified
  fourth moment, length $q^{1/22-\epsilon}$ (PREPRINT):
  https://searcharxiv.org/abs/2509.24690 ;
  https://resources.benchcouncil.org/preprints/250924690/250924690.pdf
- Zacharias, twisted/mollified fourth moment,
  $\lambda<11/8064$: https://arxiv.org/pdf/1611.09582
- Bui–Florea, negative moments of $\zeta$, RH, shifted:
  https://arxiv.org/pdf/2302.07226
- Gao, lower bounds for negative moments of quadratic
  Dirichlet $L$-functions, Chowla non-vanishing:
  https://arxiv.org/pdf/2203.06845
- Florea, negative moments over function fields:
  https://par.nsf.gov/servlets/purl/10517266
- Chowla conjecture, averaged forms (Matomäki–Radziwiłł–Tao;
  Lichtman–Teräväinen HL–Chowla on average):
  https://arxiv.org/pdf/1606.08420 ;
  https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/chowla-conjecture-and-landausiegel-zeroes/515F3378450DED201A21E26BF801CEEB
