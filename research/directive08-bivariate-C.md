# DYAS Directive 08, Workstream C — fixed-$N$ reflected Type-II audit

Commissioned 13–14 Dec 2026. Inputs read: `mobius-bilinear.md`,
`bilinear-closure.md`, `directive04.md`, `parity-duality.md`,
`parity-duality-dualisation.md`, `parity-duality-transformations.md`,
`parity-duality-audit.md`, `objective-attempt.md`, `objective-novel.md`,
`objective-spectral.md`, `objective-variation-band.md`,
`objective-lean-impossibility.md`, `objective-compute.md`.

**Goldbach is NOT proved. MIN is NOT proved. Separation is NOT proved.**
Labels: PROVED / DERIVABLE / CONDITIONAL / HEURISTIC / MODEL / OPEN /
FALSE / CIRCULAR / EQUIVALENT-TO-MIN / VERIFIED-TO-BOUND. "PROVED lit."
means a standard literature theorem quoted at its stated hypotheses;
nothing below upgrades a literature theorem past those hypotheses.

## Verdict

1. **The specific-weight reflected Type-II statement needed for DYAS is
   OPEN** (§2, boxed). It is the pair BIL-MAIN + BIL-TAIL for the exact
   coefficients $\mu(b')$ against the unsigned $z$-smooth squarefree
   cofactor indicator. The implication to MIN and quantitative Goldbach,
   with constants, is PROVED (§8). Neither input is known at any
   $\eta,\delta$ with $\eta>\delta/(2\ln2)$.
2. **The arbitrary-coefficient version, as usually misstated, is FALSE**
   (§4): with no main term, or with a main term built only from the
   means of the coefficients, or with ranges reaching an endpoint, or
   with coefficients allowed to encode the prime-complement sequence
   itself, there are counterexamples — two of them literal and PROVED
   via Bombieri–Vinogradov (§4.1, §4.3), one parity-twist
   counterexample that is PROVED in the abstract Type-I countermodel
   and HEURISTICALLY false for the literal sequence (§4.2, §5).
3. **A balanced-range arbitrary-coefficient version with a correct
   full local-factor main term is not disproved; it is OPEN and not
   even cleanly formulable** (§4.4): the main term for general
   divisor-bounded $\alpha,\beta$ is not a product of means, and
   writing it correctly requires the local densities of
   $w_m=\sum_{u\mid m}\alpha_u\beta_{m/u}$ at every prime. It is
   strictly stronger than what DYAS needs. **No arbitrary-weights claim
   is made anywhere in this report**, except the one-sided
   Bombieri–Vinogradov form in §6.2, which is PROVED lit. at its
   stated hypotheses (one coefficient arbitrary, the other the
   interval indicator, modulus $\le N^{1/2}/\log^B N$).
4. Bombieri–Vinogradov enters only as Type-I information: modulus
   $d\le N^{1/2}/\log^B N$, residue $a\equiv N\pmod d$, and the
   coprimality condition is exactly $(N,d)=1$; the $(N,d)>1$ terms are
   diagonal, $O(\omega(N))$ grouped in the dual sum, and assigning
   them the coprime main term overcounts by $\Theta(N/\log N)$ (§6).
   Harman/Buchstab machinery is bookkeeping around the missing
   bilinear input, not a source of it: signed-band discarding is
   net-negative at every $\alpha$ (§7).

## 1. Normalisations (fixed throughout)

$N$ even, large. $z=\lfloor N^{1/3}\rfloor$.
$\rho_N(m)=\mathbf 1[P^-(m)>z]$ ($z$-rough indicator),
$\lambda(m)=(-1)^{\Omega(m)}$, $\mu$ Möbius.

$$\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S(N)-G(N),$$

$G$ = prime complements, $S$ = rough semiprime complements,
$R=G+S$. [PROVED identity, prior DYAS.]

$$W(N)=\frac{N}{\log^2 N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad C_2=0.6601618\ldots$$

The product factor is part of the normalisation, not decoration: it is
$\asymp$ a singular-series factor, $1\le\prod\le O(\log\log N)$
[PROVED, standard Mertens-type bound], and every constant below is
uniform in $N$ *with* this factor included. Heuristic:
$\mathscr L/W\to C_2(\ln2-1)=-0.2025725$, $G/W\to C_2$,
$S/W\to C_2\ln2$ [HEURISTIC]. Provable: $|\mathscr L|\le2.6406W$, sign
unknown [PROVED, prior DYAS]. MIN: $\mathscr L(N)\le-cW(N)$ for some
fixed $c>0$ and all large even $N$ [OPEN].

$\Lambda$-normalisation warning: replacing
$\mathbf 1_{\mathrm{prime}}(n)$ by $\Lambda(n)/\log N$ changes the
sums below by $O(N^{1/2}\log^{O(1)}N)$ (prime powers, each with
$O(\tau(N))$ representations), negligible against $W/\log N$
[DERIVABLE]. Replacing it by unnormalised $\Lambda(n)$ multiplies
every main term and error by $\log N$: tail error $\delta W/\log N$
becomes $\delta W$, main $-\eta W$ becomes $-\eta W\log N$. Mixing the
two normalisations is a $\log N$ error at exactly the margin's scale.

## 2. The exact reflected Type-II statement that DYAS needs

### 2.1 Exact coefficient and dyadic blocks [PROVED, prior DYAS]

Dualising $\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$ and
$\lambda(m)=\sum_{a^2b=m}\mu(b)$, collapsing $d_1=\gcd(d,b)$ so the
sign $\mu(d_1)$ cancels, summing the remaining smooth variable
exactly, and removing $a>1$ *globally* (it equals a prime-square
count $E_{\mathrm{square}}$, $|E_{\mathrm{square}}|\le\sqrt N+1=o(W)$;
per-block removal is false), gives
$\mathscr L=S_{b'=1}+\sum_{j\ge0}S(2^j)+O(\sqrt N)$ with the $a=1$
dyadic block

$$\boxed{\;S(B):=\sum_{B<b'\le2B}\mu(b')\sum_{d_1}
\alpha_{1,d_1}^{(b')}\,\mathbf 1_{\mathrm{prime}}(N-d_1b'),\qquad
B=2^j,\ j\ge0,\;}$$

$$\alpha_{1,d_1}^{(b')}
=\mathbf 1\bigl[d_1\ z\text{-smooth squarefree},\ (d_1,b')=1,\
N/2\le d_1b'\le N-2\bigr].$$

Load-bearing features, each of which a generic "bilinear form"
transcription tends to lose:

- **The sign is $\mu(b')$ only.** $d_1$ is *unsigned*. Replacing
  $\mu(b')$ by $1$ or $\lambda(b')$, or the $d_1$-indicator by
  $\lambda(d_1)$, is a different statement (§4).
- **$\alpha$ depends on $b'$**, through $(d_1,b')=1$ and the interval
  $d_1b'\in[N/2,N-2]$. It is not a separable product
  $\alpha_{b'}\beta_{d_1}$ as written. Expanding
  $\mathbf 1_{(d_1,b')=1}=\sum_{e\mid d_1,\,e\mid b'}\mu(e)$ introduces
  a third variable and shifts both ranges; splitting by which of
  $d_1,b'$ carries each prime is a finite set of sub-sums with
  divisibility conditions on $b'$. Any quoted estimate for separable
  arbitrary $\alpha_u\beta_v$ must first pay this conversion.
- **Ranges.** $b'\in(B,2B]$, $d_1\asymp N/B$ forced by the interval,
  $d_1$ $z$-smooth squarefree (automatic smoothness only when
  $N/B<z$, i.e. $B>N^{2/3}$), $(d_1,b')=1$, complement
  $q=N-d_1b'$ prime, $2\le q\le N/2$. The reflection $q=N-d_1b'$ —
  fixed sum $N$, not fixed shift — is the whole difficulty.
- **Scales.** Unsigned block mass is $\Theta(W\log N)$ per dyadic
  block for $B=N^\alpha$, $\alpha$ bounded away from $0,1$
  [HEURISTIC; VERIFIED-TO-BOUND profile at $N=10^8$ in
  `mobius-bilinear.md` §1.3]. Signed block is heuristically
  $f(\alpha)W\ln2/\log N$ with $f<0$ substantial on $(0,1/2)$,
  $f\approx0$ on $(1/2,1]$, $\int_0^1f=-0.2025725$ [HEURISTIC]. Hence
  an absolute bound $|S(B)|\le\varepsilon W/\log N$ for *all* $B$ is
  the wrong target: heuristically false at small $\varepsilon$ on
  $\alpha\le1/2$ (it would bound away the main term), and at large
  $\varepsilon$ it bounds $|\mathscr L|$ and cannot give the sign
  [PROVED insufficiency as stated; HEURISTIC falsity at useful
  constants, `mobius-bilinear.md` Verdict 1].

### 2.2 The boxed missing estimate [OPEN; implication PROVED]

Fix the partition convention once: $J$ minimal with $2^J>\sqrt N$;
$S_{\mathrm{main}}=S_{b'=1}+\sum_{j<J}S(2^j)$ (so main is
$b'\le2^J$, including the block crossing $\sqrt N$); tail blocks are
$B=2^j$, $j\ge J$, i.e. $\sqrt N<B\le N$ (terms with $b'>N$ vanish by
the interval condition). The variant "$B\le\sqrt N$ main" in
`mobius-bilinear.md` §2 differs by at most this one boundary block;
it must be assigned to exactly one side of the hypothesis — at
$\delta W/\log N$ scale the convention matters
(`directive04.md` §4: $\approx0.20W/\log N$ shift).

> **(TYPE-II$_{\mathrm{DYAS}}$)** There exist fixed $\eta,\delta>0$
> with $\eta>\delta/(2\ln2)$ and $N_0$ such that for all even
> $N\ge N_0$, with $S(B),S_{\mathrm{main}},W$ as above:
> $$S_{\mathrm{main}}(N)\le-\eta\,W(N)\qquad\text{(BIL-MAIN)}$$
> $$|S(B)|\le\delta\,W(N)/\log N\quad\text{for every dyadic }
> \sqrt N<B\le N\qquad\text{(BIL-TAIL)}$$
> [OPEN. Implication to MIN/QG PROVED, §8.]

Quantifiers, explicitly: $\eta,\delta$ independent of $N$ and $B$;
*every* large even $N$ (not almost all, not a density, not averaged
over a window); every dyadic tail block; one-sided sign on the main
range, absolute bound only on the tail where the heuristic density
vanishes. Example constants $\eta=0.10$, $\delta=0.05$ satisfy
$\eta>\delta/(2\ln2)=0.0361$ and would give $c\approx0.064$ (§8).
Heuristically $\eta$ can approach $0.2025725$ and $\delta$ can be
arbitrarily small [HEURISTIC]. Splitting at $N^{\alpha_0}$,
$\alpha_0<1/2$, with an absolute tail does not work: tail blocks at
$\alpha\in(\alpha_0,1/2)$ carry main term
$|f(\alpha)|\ln2\cdot W/\log N$, forcing $\delta\gtrsim0.4$ and a tail
allowance exceeding the main-range $\eta$ [HEURISTIC arithmetic,
`mobius-bilinear.md` §2]. The split at $1/2$ is forced by the density
profile, which is also the modulus threshold: $b'\le\sqrt N$ is
Type-I/BV modulus range, $b'>\sqrt N$ is the genuine Type-II range.

Stronger structured form [OPEN, strictly stronger than MIN]:
per-block main-term subtraction
$|S(B)-M_B|\le\varepsilon W/\log N$ for $B>N^{\alpha_0}$,
$M_B=f(\log B/\log N)W\ln2/\log N$ with $f$ *fixed by the
local-factor model* (not chosen existentially, not depending on
$S(B)$ — that version is MIN restated [EQUIVALENT-TO-MIN]), plus
cumulative small-$\alpha$ evaluation. This would give
$\mathscr L=-0.2025725W+O(\varepsilon W/\ln2)+o(W)$: note the total
error is $\varepsilon W/\ln2$, since there are $\sim\log N/\ln2$
dyadic blocks each contributing $\varepsilon W/\log N$; the
main/tail pair above pays only the tail half,
$\delta W/(2\ln2)$.

Strength comparison [PROVED implications; inputs OPEN]: BIL-TAIL
alone does not imply MIN (main range uncontrolled; twist-compatible,
§5). BIL-MAIN at $\eta$ just above $\delta/(2\ln2)$ is
EQUIVALENT-TO-MIN modulo BIL-TAIL. Neither input is known for any
admissible $(\eta,\delta)$.

## 3. The generic reflected bilinear sum, for comparison

For the arbitrary-coefficient test, fix the generic object precisely.
For dyadic scales $U,V$ with $UV\asymp N$ and coefficient sequences
$\alpha,\beta$,

$$T_N(U,V;\alpha,\beta)
=\sum_{U<u\le2U}\sum_{V<v\le2V}\alpha_u\beta_v\,
a^{(N)}_{uv},\qquad
a^{(N)}_m=\mathbf 1[N/2\le m\le N-2,\ N-m\ \mathrm{prime}].$$

"Divisor-bounded" means $|\alpha_u|\le\tau(u)^k$,
$|\beta_v|\le\tau(v)^k$ for some fixed $k$ (in particular
$|\alpha|,|\beta|\le1$ sequences qualify: $1$, $\mu$, $\lambda$,
prime indicators, smooth indicators). The specific DYAS block is
*not* literally of this form (§2.1: $\alpha_{1,d_1}^{(b')}$ is
non-separable, $d_1$ is smooth-restricted, and the $d_1$-range is
pinned by the interval rather than an independent dyadic $V$), but
$T_N$ is the form in which "Harman Type-II for arbitrary coefficients"
is usually quoted, so it is the form to test. Four candidate claims:

- **(T1) No main term:** $|T_N|\le\delta W/\log N$ for all
  divisor-bounded $\alpha,\beta$ and all dyadic $U,V$, $UV\asymp N$.
- **(T2) Mean-only main term:** $|T_N-M_{\mathrm{mean}}|\le\delta
  W/\log N$ where $M_{\mathrm{mean}}$ depends on $\alpha,\beta$ only
  through their means (so $M_{\mathrm{mean}}\approx0$ when either
  mean is $\approx0$, e.g. $\alpha=\mu$, $\beta=\lambda$).
- **(T3) Endpoint / $N$-dependent coefficients:** (T1) or (T2) with
  $U$ or $V$ allowed to be $O(1)$, or $\alpha,\beta$ allowed to
  depend on $N$ without restriction.
- **(T4) Balanced, full main term:** $U,V\in[N^{1/3},N^{2/3}]$,
  $|T_N-M(\alpha,\beta)|\le\varepsilon W/\log N$ with $M$ the correct
  local-factor main term for the given $\alpha,\beta$.

## 4. Arbitrary-coefficient test

### 4.1 (T1) is FALSE, literally [PROVED via BV]

Take $\alpha_u=\mathbf 1[u\ \mathrm{prime}]$, $\beta_v=1$,
$U=N^{1/3}$, $V=N/(4U)$, and restrict further to prime
$u\in(3U/2,7U/4]$, $u\nmid N$ (removing $\le\omega(N)$ primes). For
each such $u$, the $v$-sum counts primes $p=N-uv$ with
$p\in[N-2uV,N/2]$, $p\equiv N\pmod u$, an interval of length
$\in(N/4,3N/8]$ inside $[N/8,N/2]$, with $(u,N)=1$. By
Bombieri–Vinogradov in the form
$\sum_{q\le N^{1/2}/\log^B N}\max_{y\le N}\max_{(a,q)=1}
|\psi(y;q,a)-y/\varphi(q)|\ll N/\log^A N$ [PROVED lit.], summed over
these $u$ (moduli $\le2N^{1/3}$, well inside BV range), the total
count is $\gg N/\log^2 N$: main term per $u$ is
$\asymp N/(u\log N)$, there are $\asymp U/\log U$ such primes $u$,
BV error $O(N/\log^A N)$ with $A$ chosen large. Since
$W/\log N=N\prod_{\ell\mid N}(\ell-1)/(\ell-2)/\log^3N$ and the
product is $O(\log\log N)$, $N/\log^2N$ exceeds $\delta W/\log N$ by
a factor $\gg\log N/\log\log N\to\infty$ for any fixed $\delta$.
Hence (T1) fails for a divisor-bounded pair with $\beta\equiv1$:
**the main term is $\Theta(N/\log N)$-scale in general and cannot be
omitted.** The same argument with $\alpha\equiv1$ and
$\beta=\mathbf 1[d_1\ z\text{-smooth squarefree}]$ at
$B=N^{3/5}$ (so $d_1\asymp N^{2/5}<\sqrt N$ is the BV modulus) shows
the specific DYAS block with $\mu(b')$ replaced by $1$ is
$\gg N/\log N$ [DERIVABLE from BV as above]: the sign $\mu(b')$ is
essential, not a normalisation.

### 4.2 (T2) is FALSE in the countermodel, heuristically false literally

Take $\alpha_u=\mu(u)$, $\beta_v=\lambda(v)$, both divisor-bounded
with mean $\approx0$, so $M_{\mathrm{mean}}\approx0$. But on the
support $\mu(u)\ne0$, $\mu(u)\lambda(v)=\lambda(uv)$: the sum is
$\sum_m\lambda(m)r_{U,V}(m)a^{(N)}_m$ with $r_{U,V}(m)$ the number
of representations $m=uv$ in the dyadic ranges. This is a
parity-weighted prime-complement count in a factor-size band —
semiprime complements in the band contribute with sign $+1$,
prime complements contribute $0$ (no medium divisor), and the
heuristic size is $c(\alpha)W/\log N$ with $c(\alpha)\ne0$ at
$U=N^\alpha$, $\alpha\in(1/3,2/3)$ [HEURISTIC, local-factor model;
the $\beta_v=\lambda(v)$ twist of `mobius-bilinear.md` §5]. So (T2)
with $\delta<c(\alpha)$ is heuristically false. Honest status split:
a *literal* proof that $|T_N(\mu,\lambda)|\ge cW/\log N$ in the full
balanced range is a Chen/Harman-type lower bound for band-restricted
prime+semiprime representations and is **not** available in general;
what is PROVED is falsity inside the abstract Type-I countermodel
(§5), where the twisted sequence has $\mathscr L'/W=+0.9152$ and any
mean-only-main-term arbitrary-coefficient bound strong enough to
yield BIL-MAIN would yield it there too, contradiction. Conclusion:
(T2) must not be quoted as known or as a harmless generalisation;
its main term is wrong because the true main term sees the local
structure of $\alpha,\beta$ (here: $\mu$ and $\lambda$ conspire to
produce $\lambda(uv)$), not only their means. The same defect hits
$\alpha=\beta=\mathbf 1_{\mathrm{prime}}$: mean-only prediction and
the triple-prime singular-series heuristic differ by a constant
factor at $W/\log N$ scale [HEURISTIC].

### 4.3 (T3) is FALSE, literally [PROVED, elementary]

If $V=O(1)$ is allowed (say $v=1$) and coefficients may depend on
$N$, take $\beta_1=1$, $\alpha_u=\mathbf 1[N-u\ \mathrm{prime}]$ on
$u\in[N/2,N]$: $|\alpha|\le1$ and
$T_N=\pi(N/2)+O(1)\sim N/(2\log N)\gg\delta W/\log N$ [PROVED, PNT].
So the quantifier order must exclude encoding $a^{(N)}$ into the
coefficients, and the ranges must exclude endpoints, before the
claim is even a conjecture. In sieve literature this is handled by
fixing $\alpha,\beta$ as sequences depending at most on the scale
and requiring both factors medium; a DYAS transcription that omits
either restriction is false as stated, not merely unproved.

### 4.4 (T4) is OPEN and stronger than needed; main term is the obstacle

With balanced ranges and a *correct* main term, no counterexample
above applies, and none is claimed here. But "correct main term" is
doing all the work. For general $\alpha,\beta$ the heuristic main
term is $\sum_m w_m\,\mathfrak p_N(m)$,
$w_m=\sum_{u\mid m}\alpha_u\beta_{m/u}$, where
$\mathfrak p_N(m)$ is the local probability that $N-m$ is prime
given $m$'s residue classes at *all* primes $\ell$ — e.g. for
$m=q$ prime it is $\approx2C_2\prod_{\ell\mid N}(\ell-1)/(\ell-2)
/\log N$, not $1/\log N$, because $q\not\equiv0\pmod\ell$ biases
$N-q$ away from / towards $0\pmod\ell$ [HEURISTIC local counts
PROVED, assembly HEURISTIC, prior DYAS]. There is no closed
product-of-means formula; $M(\alpha,\beta)$ must be built from the
local densities of $w_m$, and defining $M$ existentially (or as
"whatever makes the error small") makes (T4) circular
[EQUIVALENT-TO-MIN strength if used to derive BIL-MAIN]. The
literature template that avoids this is Friedlander–Iwaniec axiom
(B): $\sum_{u\sim M}\bigl|\sum_v\gamma(v)\mu(uv)a_{uv}\bigr|
\ll A(\log)^{-2}$ with $\gamma$ a *specific* truncated-$\mu$
convolution, $M$ around $\sqrt{x}$, absolute value only outside the
$v$-sum [PROVED lit. as a hypothesis; proved for thin polynomial
sequences such as $a^2+b^4$ via algebraic structure]. For
$a_m=a^{(N)}_m$ at fixed $N$, axiom (B) is OPEN and assuming it
unlabelled is CIRCULAR (`parity-duality-transformations.md` Stage 4,
`objective-variation-band.md` §2.4). (T4) for arbitrary
divisor-bounded $\alpha,\beta$ would in particular cover
$\alpha=\mu$, $\beta=$ smooth indicator (after the separability
conversion of §2.1), so it is at least as strong as
TYPE-II$_{\mathrm{DYAS}}$ and in fact much stronger; it is not a
lemma available to cite.

Summary of the test: full divisor-bounded class + (no main term /
mean-only main term / endpoint / $N$-encoding coefficients) = FALSE,
with counterexamples above. Full class + balanced ranges + correct
local main term = OPEN, unformulated in closed form, stronger than
needed. Specific coefficients $\mu(b')\times$ smooth-unsigned
indicator = OPEN, exactly what's needed. The only arbitrary-
coefficient statement used below is the BV one-sided form, §6.2.

## 5. Parity-twist audit

Countermodel [PROVED abstract; HEURISTIC literal]: Type-I data
(congruence sums $\sum_{d\mid m}a_m$, $d\le N^\theta$, any
$\theta\le1$, including BV/EH/GEH remainder inputs, nonnegativity,
split identities) are compatible with $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=+0.9152=2C_2\ln2$, and with the opposite twist
$\mathscr L'/W=-1.3203$ (`parity-duality-audit.md` §§3.2–3.3,
`objective-lean-impossibility.md` §§1–2). The literal twist
$(1+\lambda(m))a_m$ matching actual remainders is itself an open
Chowla-type correlation [HEURISTIC]; the proved statement is about
deduction from the Type-I axioms: any proof of BIL-MAIN from inputs
satisfied by the countermodel proves it there, where it is false.

Applied to the candidates:

- **BIL-MAIN / structured main-term subtraction: FALSE in the
  countermodel** (main-range mass is $+0.9152W$ there, not
  $\le-\eta W$) [PROVED abstract incompatibility]. This clause
  carries the parity content. A valid proof must name an input false
  in the countermodel: FI axiom (B) / Harman Type-II / dispersion
  with the actual signed weights / spectral negative moment, for
  this sequence at fixed $N$ — all OPEN, equivalent strength.
- **BIL-TAIL alone: twist-compatible** (heuristic tail density
  $\approx0$ in both models, main mass at $\alpha\le1/2$ either
  way) [HEURISTIC]. Genuine Type-II estimate, non-circular,
  insufficient alone.
- **(T1)/(T2) arbitrary-coefficient forms: fail the twist test in
  both directions** — they are false already for $\alpha,\beta$
  that see parity ($\beta=\lambda$, §4.2) or that see the main term
  ($\alpha=\mathbf 1_{\mathrm{prime}},\beta=1$, §4.1), so they
  cannot be the parity-breaking input; they are simply misstated.
- **BV / dispersion / EH level-raising: twist-blind.** No
  $\theta$-only extension moves the constants; EH sits exactly at
  the frontier $B=A/2$ against heuristic truth and cannot close MIN
  even in principle [PROVED accounting + HEURISTIC bound, prior
  DYAS]. Selberg's extremal $(1+\lambda)/2$ satisfies the sieve
  axiom (R) at level $x^{1-\varepsilon}$ and fails (B) [PROVED
  lit.] — the twist test in literature form.

CIRCULAR if unlabelled: FI(B)/Harman Type-II for $a^{(N)}$ quoted as
known; (T4) with existential main term; averaged Chowla / Lichtman
shift-averaged bounds applied at fixed $N$; dispersion quoted at
residue $a=N$ with weights $\rho(q)\mu(q)$ under fixed-residue
well-factorable theorems; $M_B$ depending on $S(B)$.

## 6. Bombieri–Vinogradov input: $(N,d)=1$ vs gcd exceptions

### 6.1 Exact Type-I main term and the diagonal [PROVED]

For modulus $d$, the Type-I sum for $a^{(N)}$ is
$D_d(N)=\#\{p\le N/2: d\mid N-p\}=\#\{p\le N/2:p\equiv N\pmod d\}$.
If a prime $\ell\mid d$ and $\ell\mid N$, then $\ell\mid p$, so
$p=\ell$: at most $\omega(N)$ such primes. Hence

$$D_d(N)=
\begin{cases}
\dfrac{N}{2\varphi(d)\log N}+\text{(BV error, averaged in }d),
& (d,N)=1,\\[4pt]
O(\omega(N))\ \text{exactly, no main term}, & (d,N)>1.
\end{cases}$$

The coprimality condition for the residue class $a\equiv N\pmod d$
to be reduced is *exactly* $(N,d)=1$. Assigning the coprime main
term to $(d,N)>1$ moduli overcounts catastrophically: already even
$d$ contribute $\sum_{d\ \mathrm{even}}N/(2\varphi(d)\log N)
=\Theta(N/\log N)$ of fictitious main term. In the dual sum this is
the corrected gcd classification (`bilinear-closure.md` §1,
kernel-checked counterexample $N=10$, $d_1=1$, $b'=5$): on every
nonzero term, either $\gcd(d_1b',N)=1$ or $\gcd(d_1b',N)=q$ where
$q=N-d_1b'$ is a prime divisor of $N$ and $d_1b'=N-q$ (diagonal).
Grouped by $m=N-q$ the diagonal contributes $O(\omega(N))=o(W)$;
per dyadic block $O(\omega(N)\tau(N))$, still $o(W/\log N)$
[DERIVABLE]. In the generic sum $T_N$ with divisor-bounded
$\alpha,\beta$, terms with $(uv,N)>1$ force $uv=N-q$, $q\mid N$
prime, so $\le\tau(N-q)$ representations per $q$ and total
$O(\omega(N)\tau(N)^{2k+1})=o(W/\log N)$ [DERIVABLE]. Diagonal terms
must be removed (or their main term set to $0$) before any
fixed-residue theorem is quoted; doing so changes no constant.

### 6.2 What BV actually gives [PROVED lit.]

$$\sum_{d\le N^{1/2}/\log^B N}\ \max_{(a,d)=1}
\Bigl|\psi(N/2;d,a)-\frac{N}{2\varphi(d)}\Bigr|
\ll \frac{N}{\log^A N}\qquad\text{[PROVED lit.]}$$

Note BV's $\max_{(a,d)=1}$ *does* allow $a\equiv N\pmod d$ varying
with $d$, provided $(N,d)=1$; the growing-residue obstruction in
prior DYAS files is about dispersion theorems (BFI level $4/7$,
Maynard $3/5$), which fix the residue $a$ and require well-factorable
weights — here $a=N$ grows and the weights grouped by modulus
$q=d_1b'$ are $\rho(q)\mu(q)$, not well-factorable [PROVED
assessment, `mobius-bilinear.md` §4.4]. What BV gives, precisely:
for divisor-bounded $\alpha_d$ and $D\le N^{1/2}/\log^B N$,
$\sum_{d\sim D}\alpha_d D_d(N)=\sum_{d\sim D,(d,N)=1}\alpha_d
N/(2\varphi(d)\log N)+O(\log^{k}N\cdot N/\log^{A-1}N)$
[DERIVABLE from BV by partial summation]. That is: **one coefficient
arbitrary, the other the interval indicator, modulus in BV range**
— a Type-I statement. It does not weight the quotient
$(N-p)/d$ by $\mu$ or $\lambda$, does not reach modulus
$d>\sqrt N$ (the BIL-TAIL variable $b'$ itself, and the main-range
cofactor $d_1$ up to $N^{2/3}$), and does not produce a sign: with
$\alpha_d=\mu(d)$ the BV main term is a sum BV evaluates, but the
DYAS sum needs $\mu$ on the *quotient* against a smooth cofactor,
which is the reflected correlation
$\sum_{b'}\mu(b')\mathbf 1_{\mathrm{prime}}(N-d_1b')$, a
Hardy–Littlewood–Chowla object, not a BV consequence
(`mobius-bilinear.md` §4.5). Möbius-in-APs at BV level and
Davenport's bound $\sum_{b'\sim B}\mu(b')e(\theta b')\ll
B\log^{-A}B$ similarly control $\mu$ against residue classes /
bounded-complexity phases, not against prime detection with smooth
cofactor at fixed $N$ [PROVED lit. shapes; inapplicability PROVED
identification, prior DYAS §§4.2, 5].

## 7. Harman / Buchstab entry points

Two distinct entry points, neither of which supplies the input.

**(a) Buchstab on the rough complement.** Buchstab decomposition at
roughness $\alpha\in(1/4,1/3]$ isolates the band
$B(1/4,1/3]=-\#\{p+rq=N\}+\#\{p+rst=N\}$ exactly [PROVED identity],
heuristic signed mass $-0.17048W$ of the $-0.20257W$ total, unsigned
density $\approx4.38W$ per unit $\alpha$ against signed gain
$\le2.97W$ per unit $\alpha$ (`objective-variation-band.md` §2).
$\alpha=1/4$ is a triple coincidence: $\Omega$-collapse
($3\alpha=1-\alpha$), Vaughan/BV crossing (Type-II bottom modulus
exponent $(1+2\alpha)/3=1/2$), Buchstab parameter
$u=(1-\alpha)/\alpha=3$. Harman's sieve Buchstab-decomposes an
*unsigned* count, evaluates Type-I/II pieces, and discards the rest
by positivity; for the signed $\mathscr L$ the discarded band *is*
the main term, and discarding is net-negative at every $\alpha$
[MODEL arithmetic on HEURISTIC densities; positivity giving only
unsigned bounds is PROVED]. Bombieri's asymptotic sieve determines
everything except one parity scalar, which here is the signed mass
itself [MODEL identification]. Harman machinery becomes useful only
after a bilinear axiom evaluates the discarded pieces — bookkeeping,
not engine.

**(b) Vaughan / Heath–Brown on $\Lambda(N-d_1b')$.** Decomposing
prime detection produces Type-I pieces (short $\mu$-product,
modulus $\le N^{1/3}$, scaling passes) and Type-II/III pieces
($\mu$-product $D\le N^{2/3}$, resp. $D\le N$ for the top piece at
every $k$) whose spectral/Cauchy scalings overshoot the needed
$N/\log N$ ($\Lambda$-normalisation) by $N^{1/6}\log N$ resp.
$N^{1/2}\log N$ [HEURISTIC scaling from PROVED inputs,
`mobius-bilinear.md` §4.1, `parity-duality-transformations.md`
Stage 2]. The pieces cancel jointly at main-term scale; bounding
them separately by absolute values loses parity at full scale.
Dispersion levels $\theta=4/7,3/5,5/8$ formally cover the Type-II
*bottom* edge for $\alpha\le(3\theta-1)/2$ but never the top edge
(needs $\theta\ge7/9$ for the full band $\alpha\le1/3$), and do not
apply as stated (fixed residue, well-factorable weights vs $a=N$,
$\mu$-weights) [PROVED arithmetic + assessment,
`objective-variation-band.md` §2.2]. Claiming dispersion $\theta$
evaluates any slice of the band today: FALSE as stated. The correct
parity-breaking *shape* in the literature is FI axiom (B) (§4.4);
for $a^{(N)}$ it is OPEN, and partial (B) (restricted $M$-range) is
partial $\alpha$-coverage with the same completeness requirement:
coverage must be essentially complete
($\alpha_1-1/4\lesssim0.02$ in band coordinates) for discarding
arithmetic to close [MODEL].

## 8. Implication to MIN and quantitative Goldbach, constants

[PROVED implication.] Assume TYPE-II$_{\mathrm{DYAS}}$ (§2.2).
Tail blocks number $\le\log N/(2\ln2)+1$, so by BIL-TAIL and the
triangle inequality over the explicit block list (kernel-checked
aggregation, `bilinear-closure.md` §3),

$$|S_{\mathrm{tail}}|\le\delta W/(2\ln2)+o(W).$$

With $\mathscr L=S_{\mathrm{main}}+S_{\mathrm{tail}}
+E_{\mathrm{square}}$, $E_{\mathrm{square}}=O(\sqrt N)=o(W)$ (§2.1),
and BIL-MAIN,

$$\mathscr L(N)\le-\bigl(\eta-\delta/(2\ln2)-o(1)\bigr)W(N),$$

i.e. MIN with $c=\eta-\delta/(2\ln2)-o(1)>0$ for large $N$.
Rational sufficient form: $69/100<\ln2<70/100$ (kernel-checked), so
$\eta>(50/69)\delta\approx0.7246\delta$ implies
$\eta>\delta/(2\ln2)\approx0.7213\delta$. Examples:
$\eta=0.10,\delta=0.05\Rightarrow c\approx0.0639$;
$\eta=0.18,\delta=0.05\Rightarrow c\approx0.1439$;
heuristic limits $\eta\to0.2025725$, $\delta\to0$ give any
$c<0.2025725$ [HEURISTIC ceiling; convergence itself unproved].
Since $\mathscr L=S-G$ and $S\ge0$, $G=S-\mathscr L\ge-\mathscr L
\ge cW$: quantitative Goldbach with the *same* constant $c$
[PROVED]. No constant is lost in MIN $\Rightarrow$ QG; all loss is
in the tail allowance $\delta/(2\ln2)$ and the $o(1)$.

Conversely, BIL-TAIL alone gives no $c$ (main range free, §5);
BIL-MAIN alone gives no $c$ (tail unsigned mass $\sim20W$ total,
$\sim0.9W$ per dyadic block at $\alpha\approx0.6$ against needed
$\delta W/\log N$ — cancellation factor $\approx\log^2N$ jointly in
$(b',d_1)$, and bounding either inner sum absolutely is fatal
[PROVED identification]). The structured form (§2.2) would give
$c=0.2025725-\varepsilon/\ln2-o(1)$. FI axiom (B) for $a^{(N)}$ at
needed scales would give any $c<0.20257$ [CONDITIONAL implication,
prior DYAS]. An arbitrary-coefficient (T4) estimate, if it were
formulated with correct main terms and proved, would also imply
MIN via the specific weights — but it is stronger than needed,
currently unformulated in closed form, and must not be cited as an
input (§4.4).

## 9. Ledger

| Statement | Status |
|---|---|
| Exact dualisation, $a=1$ blocks $S(B)$, $E_{\mathrm{square}}=O(\sqrt N)$ | PROVED (text; block decomposition kernel-checked) |
| gcd classification $\gcd(d_1b',N)\in\{1,q\}$, diagonal $O(\omega(N))$ grouped | PROVED + VERIFIED-TO-BOUND ($N\le2000$) |
| BIL-MAIN $S_{\mathrm{main}}\le-\eta W$ | OPEN, parity-sensitive, EQUIVALENT-TO-MIN modulo tail |
| BIL-TAIL $|S(B)|\le\delta W/\log N$, $\sqrt N<B\le N$ | OPEN, joint cancellation, twist-compatible, insufficient alone |
| TYPE-II$_{\mathrm{DYAS}}$ $\Rightarrow$ MIN, QG, $c=\eta-\delta/(2\ln2)-o(1)$ | PROVED implication (kernel-checked chain) |
| (T1) arbitrary coefficients, no main term | FALSE [PROVED counterexample via BV, §4.1] |
| (T2) arbitrary coefficients, mean-only main term | FALSE in countermodel [PROVED abstract]; HEURISTICALLY false literally (§4.2) |
| (T3) endpoint ranges / $N$-encoding coefficients | FALSE [PROVED, §4.3] |
| (T4) balanced arbitrary coefficients, full local main term | OPEN; main term not closed-form; stronger than needed; not disproved |
| BV one-sided form (one coeff. arbitrary, modulus $\le N^{1/2}/\log^B$) | PROVED lit. at stated hypotheses (§6.2) |
| BV/dispersion/EH $\Rightarrow$ BIL-MAIN | PROVED-incapable (Type-I ceiling $0.9152$, twist) |
| Harman discarding on signed bands | FALSE as engine [MODEL arithmetic; §7(a)] |
| FI axiom (B) for $a^{(N)}$ at fixed $N$ | OPEN; assuming it unlabelled CIRCULAR |
| MIN / separation / Goldbach | NOT proved |

**Obstruction, one line:** a fixed-$N$, reflection-form,
smooth-cofactor Hardy–Littlewood–Chowla estimate with sign —
BIL-MAIN $\eta>0$ uniform in every even $N$ (parity content), with
BIL-TAIL $\log^2N$ joint cancellation as secondary — for the
*specific* coefficients $\mu(b')\times$ unsigned smooth indicator.
Arbitrary divisor-bounded coefficients either falsify the statement
(no/mean-only main term, endpoints, $N$-encoding) or strengthen it
past formulability (full local main term); they are not a shortcut
around the obstruction, and no arbitrary-weights claim is asserted.
