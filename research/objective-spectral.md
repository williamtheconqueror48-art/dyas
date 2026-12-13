# DYAS minimum theorem, engine 1: SPECTRAL

DYAS internal, 13 Dec 2026. Inputs read first:
`minimum-theorem.md`, `liouville-limit-obstruction-spectral.md`,
`routes/07-hybrids.md`. **Goldbach is NOT proved. MIN is NOT proved.
Separation is NOT proved. No spectral bound below closes MIN.**
Every claim labelled PROVED / CONDITIONAL / HEURISTIC / OPEN /
EQUIVALENT / FALSE. "Schematic" derivations are labelled HEURISTIC
scaling where the grouping/transform estimates have not been carried
out; they are not claimed as theorems about the individual pieces.

## 0. Target, normalisations, and the exact shortfall to beat

$N$ even, $z=N^{1/3}$, $\rho_N(m)=\mathbf 1_{(m,P_z)=1}$,
$\lambda(m)=(-1)^{\Omega(m)}$ (Liouville, not to be confused with
Hecke eigenvalues $\lambda_j(n)$ below),
$b_N(m)=\rho_N(m)\lambda(m)$,

$$\mathscr L(N)=\sum_{p\le N/2}b_N(N-p)=S(N)-G(N),\qquad
W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2},
\qquad C_2=0.6601618\ldots$$

[PROVED definitions/identities, prior DYAS]. Heuristic
[HEURISTIC]: $\mathscr L/W\to C_2(\ln2-1)=-0.2025725$,
$G/W\to C_2$, $S/W\to C_2\ln2=0.4575893$, $R/W\to1.1177511$.
Provable [PROVED, prior DYAS]: $|\mathscr L|\le R\le2.6406W$
(limsup form), sign unknown.

**(MIN)** $\mathscr L(N)\le -cW(N)$, some $c>0$, all large even $N$.
Writing $\mathscr L=-0.2025725\,W+E(N)$ [PROVED algebra],

$$\text{(MIN)}\iff \limsup_{N\ \text{even}}E(N)/W(N)\le 0.2025725-c
\quad\text{for some }c>0\qquad\text{[EQUIVALENT].}$$

So the spectral engine may spend a constant-factor, one-sided error
allowance — $E$ may be up to $(1-\delta)|\text{main}|$,
$\delta=c/0.2025725$ — but it must be one-sided, uniform in the
single integer $N$, with phases intact. Benchmarks [PROVED
arithmetic from prior bounds]:

| input | provable $\limsup E/W\le$ | factor over needed $0.2025725$ | sign seen? |
|---|---:|---:|---|
| trivial $|\mathscr L|\le2.6406W$ | $2.8432$ | $14.04$ | no |
| EH-level sieve [CONDITIONAL] | $1.5229$ | $7.52$ | no |
| parity twist $1+\lambda$ [MODEL ceiling, prior DYAS] | $1.1178$ (i.e. $\mathscr L/W=+0.9152$) | $5.52$ | wrong sign |
| needed for MIN | $0.2025725-c$ | $<1$ | yes, one-sided |

The whole question is whether Heath–Brown + $\delta$ + Voronoi +
Kuznetsov produces an $E_{\rm spec}(N)$ bound of the last type. It
does not, with any currently known estimate [OPEN]. The rest of this
note derives the chain term by term, bounds each piece by the best
known theorems, and quantifies where the factors above are lost.

## 1. Smoothing and weighting: what is actually fed to the spectrum

The spectral machinery does not eat $\mathscr L(N)$ directly. It eats
a smoothed, $\Lambda$-weighted correlation. Fix
$\phi\in C_c^\infty(0,1)$, $\int\phi=1$, e.g. supported in
$[1/3,2/3]$ and symmetric, and set

$$\mathcal C_\phi(N)=\sum_{n+m=N}\Lambda(n)\,b_N(m)\,\phi(n/N).$$

Normalisation [HEURISTIC main term; arithmetic PROVED]:
with singular series
$\mathfrak S(N)=2C_2\prod_{\text{odd }\ell\mid N}(\ell-1)/(\ell-2)$,
so $\mathfrak S(N)N/\log N=2C_2W(N)\log N$,

$$\mathcal C_\phi(N)\ \text{heuristically}\
=(\ln2-1)\,\mathfrak S(N)\,\frac{N}{\log N}\int\phi
\;+\;E_\phi(N),$$

i.e. $\mathcal C_\phi/(2\log N)$ is the quantity comparable to the
unordered $\mathscr L$: main term $-0.2025725\,W$. **The error scale
needed is $o(N/\log N)$ for an asymptotic, or one-sided
$E_\phi\le(1-\delta)|\text{main}|$ for MIN-strength — not $o(N)$**
[PROVED normalisation; this corrects the loose "$o(N)$" in earlier
sketches, cf. `minimum-theorem.md` §3]. Prime powers $n=p^k$, $k\ge2$,
contribute $O(N^{1/2}\log N)$ [PROVED, trivial], negligible against
$N/\log N$.

Transfer back is not free [PROVED identification; OPEN estimate]:
one fixed $\phi$ with $\mathcal C_\phi\le-c_\phi\mathfrak S(N)N/\log N$
gives a smoothed quantitative-Goldbach statement, **not MIN**:
$\phi$ sees only $n/N$ in its support, and letting
$\phi\to\mathbf 1_{(0,1/2)}$ re-imports endpoint strips
$p\le\delta N$, $p\ge(1/2-\delta)N$ whose provable bound is
$O(\delta\log N\cdot W)$ (Brun–Titchmarsh scale) against heuristic
$O(\delta W)$ [PROVED bound scale, prior DYAS]. "Smoothed MIN
$\iff$ MIN modulo unsmoothing" is therefore FALSE as stated for a
single $\phi$; the unsmoothing is itself unproved at $o(W)$. What is
EQUIVALENT is: smoothed asymptotic for this $\phi$ $\iff$ minor-arc
integral for this $\phi$ is $o(N/\log N)$ uniformly in $N$, given
major-arc evaluation [EQUIVALENT, standard circle-method
identification]. Parseval already shows the size of the problem
[PROVED arithmetic]: $\|S(\alpha)\|_2^2=\sum\Lambda(n)^2\asymp
N\log N$ and $\|A(\alpha)\|_2^2=\sum b_N(m)^2=R(N)\asymp W\asymp
N/\log^2N$ (upper bound $2.6406W$ PROVED), so Cauchy–Schwarz on the
minor arcs gives $|E_\phi|\ll N/\sqrt{\log N}$, overshooting the
main term $N/\log N$ by a factor $\asymp\sqrt{\log N}$ — unbounded,
and with no sign. Every spectral bound below is, at bottom, an
attempt to recover this $\sqrt{\log N}$ (and then a constant factor
more, one-sidedly) at a single $N$.

## 2. Exact algebraic preliminaries: exposing divisor structure

Two exact identities drive the chain.

**(a) The $b_N$ side is a divisor function in disguise.**
On $z$-rough $m\le N$, $\Omega(m)\le2$ [PROVED, $z^3=N$], and
$\tau(m)=2,4,3$ for $m$ prime, product of two distinct primes,
$p^2$ respectively. Hence [PROVED, elementary]

$$b_N(m)=\rho_N(m)\bigl(\tau(m)-3\bigr)+\mathbf 1_{m=p^2,\,p>z}.$$

The square term contributes $O(N^{1/2}\log N)$ to $\mathcal C_\phi$
[PROVED, trivial: $p\le N^{1/2}$], negligible. The main term must
come from $\rho_N(\tau-3)$: $\tau$ has a Voronoi formula, but the
factor $\rho_N(m)=\sum_{d\mid\gcd(m,P_z)}\mu(d)$ [PROVED identity]
does not — it is a sieve coefficient. Expanding it,
$b_N(m)=\sum_{d\mid P_z}\mu(d)\mathbf 1_{d\mid m}(\tau(m)-3)+\text{sq}$,
with $d$ ranging over squarefree $z$-smooth integers, in principle
up to $N$. Truncating at $d\le D_{\rm sieve}$ is a sieve-weight
approximation whose remainder is parity-scale unless
$D_{\rm sieve}$ is large (§5). This is the first place parity
re-enters: $\tau$ is automorphic (Eisenstein coefficients), $\rho_N$
is not [PROVED identification].

**(b) The $\Lambda$ side via Heath–Brown.** For $z_0=N^{1/k}$,
$n\le N$ [PROVED identity, convolution algebra; prior DYAS
`routes/07-hybrids.md` §5],

$$\Lambda=\sum_{j=1}^{k}(-1)^{j-1}\binom{k}{j}\,
\mu_{\le z_0}^{*j}*\log*\mathbf 1^{*(j-1)}.$$

Take $k=3$, so $z_0=N^{1/3}=z$ aligns with $\rho_N$:

| piece $j$ | coeff. | $\mu$-variables | divisor-like variables | frozen $\mu$-product $D$ |
|---|---|---|---|---|
| 1 | $+3$ | $\mu_{\le z_0}$ | $\log$ | $D\le N^{1/3}$ |
| 2 | $-3$ | $\mu_{\le z_0}^{*2}$ | $\log*\mathbf 1$ | $D\le N^{2/3}$ |
| 3 | $+1$ | $\mu_{\le z_0}^{*3}$ | $\log*\mathbf 1^{*2}$ | $D\le N$ |

Freezing the $\mu$-variables at product $D$ (coefficient
$\mu_{\le z_0}^{*j}(D)$), the remaining variable has length $\asymp
N/D$ and is a generalised divisor function
($\log*\mathbf 1^{*(j-1)}$, Dirichlet series
$-\zeta^{(j-1)}$-type, a derivative of $\zeta(s)^j$), which has a
Voronoi formula with polar main terms [PROVED machinery].
**The pieces cancel jointly**: each piece's polar main term is of
size $\gg N/\log N$ (logarithmic factors from the divisor variables),
and only the alternating sum gives $\Lambda$'s main term; bounding
pieces separately before subtracting their polar mains is FALSE as a
route [PROVED identification, prior DYAS: dropping the
$\mu$-truncation or bounding separately destroys the parity
information, exactly as in the operator route]. Below, $E_j$ always
means piece $j$ *after* its polar main $M_j$ is subtracted,
$\sum_jM_j+\text{($b$-side polar)}=\text{main term of §1}$
[HEURISTIC identification of the polar bookkeeping; the joint
evaluation is standard major-arc technology, not re-derived here].

For general $k$: piece $j$ has $D\le N^{j/k}$. Larger $k$ shrinks
each $\mu$-variable but the worst piece $j=k$ always has $D\le N$.
This invariance is the spectral form of the parity wall (§5)
[PROVED arithmetic from the identity].

Also record: $\lambda$ itself has Dirichlet series
$\zeta(2s)/\zeta(s)$ [PROVED, Euler product], i.e.
$\lambda=\mu*\mathbf 1_{\rm square}$ as convolution — a ratio of
$\zeta$-values, not the coefficient sequence of any GL(2) form.
$\Lambda$ has series $-\zeta'/\zeta$. Neither has an automorphic
spectral expansion [PROVED identification]. Motohashi's formula
works for $\tau*\tau$ precisely because $\tau$ *is* Eisenstein
coefficients; here both sides must first be divisorised by (a),(b),
and the residue is $\mu$-truncations on both sides.

## 3. The transformation chain, term by term

**Step 1: $\delta$-method.** Detect $n+m-N=0$ by the
Duke–Friedlander–Iwaniec / Heath–Brown $\delta$-symbol [PROVED
machinery]: for $Q\ge1$ (take $Q=N^{1/2}$, the balanced choice;
$Q=N^\theta$ trades dual lengths below),

$$\delta_{h=0}=c_QQ^{-2}\sum_{q\ge1}\sideset{}{^*}\sum_{a\bmod q}
e(ah/q)\,h\!\left(\frac qQ,\frac{h}{Q^2}\right),\qquad
c_Q=1+O(Q^{-A}),$$

$h(x,y)\ll x^{-1}$, $h(x,y)=0$ for $x>\max(1,2|y|)$, so effectively
$q\lesssim Q$ when $|h|\lesssim N=Q^2$. Insert $h=n+m-N$ into
$\mathcal C_\phi$ with $\Lambda$ replaced by HB piece $j$ and $b_N$
by (a). Fourier-expanding $h$ in its second variable introduces an
integral over a shift $t/Q^2\asymp t/N$ in both additive twists
[PROVED machinery, schematic]. The correlation becomes

$$\mathcal C_\phi^{(j)}\approx Q^{-2}\sum_{q\lesssim Q}
\sideset{}{^*}\sum_{a\bmod q}e(-aN/q)\int
\mathcal A_j\!\left(\tfrac aq+\tfrac{t}{Q^2}\right)
\mathcal B\!\left(\tfrac aq+\tfrac{t}{Q^2}\right)\widehat h\,dt,$$

where $\mathcal A_j(\alpha)=\sum_n\alpha_j(n)e(n\alpha)\phi(n/N)$,
$\alpha_j$ the HB piece, and
$\mathcal B(\alpha)=\sum_m b_N(m)e(m\alpha)\phi((N-m)/N)$
[HEURISTIC schematic: exact $h$-transforms suppressed, sizes and
phases as shown].

**Step 2: Voronoi / Poisson in the divisor variables.** Freeze
$\mu$-product $D$ on the $\Lambda$ side and sieve divisor $d$ on the
$b$ side. The divisor variable has length $X\asymp N/D$ (resp.
$N/d$), modulus $q\lesssim Q=N^{1/2}$. Voronoi for generalised
divisor functions [PROVED machinery] turns
$\sum_{x\sim X}\tau_{j}(x)e(ax/q)w(x/X)$ into polar terms
(zero frequency; these assemble into $M_j$ and the §1 main term)
plus a dual sum over frequencies

$$u\ll \frac{q^2}{X}N^\varepsilon\asymp D\,N^\varepsilon
\qquad\text{(resp. }v\ll d\,N^\varepsilon\text{)}$$

with phase $e(-\bar a u/q)$ and a Bessel/Hankel transform of $w$
[HEURISTIC scaling from the proved Voronoi formula: dual length
$q^2/X$ is the standard truncation]. Smoothness of $\phi$ makes the
tail $u\gg DN^\varepsilon$ negligible [PROVED machinery, conditional
on the grouping]. Note the asymmetry: $j=1$ has dual length
$\le N^{1/3}$, $j=3$ has dual length up to $N$. The $\mu$-variables
themselves are *not* dualised; they ride along as coefficients
$\mu_{\le z_0}^{*j}(D)$, $\mu(d)$.

**Step 3: Kloosterman sums.** The $a$-sum now reads, schematically,

$$\sideset{}{^*}\sum_{a\bmod q}e(-aN/q)\,e(-\bar a(u+v)/q)
=S(-N,\,u+v;\,q)\qquad\text{[HEURISTIC schematic, sign conventions
grouping-dependent]},$$

a Kloosterman sum with one argument exactly $-N$ — the target
integer enters here, and only here — and the other argument
$w=u+v$ built from dual frequencies and frozen $\mu$/sieve
variables. (Alternative groupings give $S(u,v;q)$ with an extra
phase $e(-aN/q)$ unabsorbed; the invariant content is: one
Kloosterman argument is $\asymp N$, the other is $\ll\max(D,d)$,
modulus $c=q\lesssim N^{1/2}$.) Termwise Weil bound
$|S(-N,w;c)|\le\tau(c)(N,w,c)^{1/2}c^{1/2}$ [PROVED lit.] applied
before summing over $c$ loses $\asymp c^{1/2}$ per modulus against
the cancellation Kuznetsov extracts; Weil alone is the
$\sqrt{\log N}$-overshoot of §1 in Kloosterman coordinates
[PROVED identification].

**Step 4: Kuznetsov.** Sum over moduli $c$ of
$c^{-1}S(-N,w;c)\,\Phi(4\pi\sqrt{Nw}/c)$, where $\Phi$ is the
combined Bessel transform from Step 2 and the $\delta$-weight.
Kuznetsov's trace formula [PROVED formula] converts this to a
spectral sum over Maass forms $\psi_j$ (spectral parameter $t_j$),
holomorphic forms, and Eisenstein series for $SL_2(\mathbb Z)$,
with Hecke eigenvalues $\lambda_j(N)\lambda_j(w)$ and transform
$\widetilde\Phi(t_j)$. The Bessel transition $t_j\asymp
\sqrt{Nw}/c$ with $c\asymp N^{1/2}$, $w\ll D$ gives the effective
spectral window

$$|t_j|\lesssim T_j:=\sqrt{D}\le N^{j/(2k)}\qquad
\text{[HEURISTIC scaling]},$$

so for $k=3$: $T_1\le N^{1/6}$, $T_2\le N^{1/3}$, $T_3\le N^{1/2}$.
Reassembling the frozen variables into Dirichlet polynomials in
$\lambda_j(\cdot)$ (Hecke multiplicativity, schematic), the
off-diagonal takes the Motohashi-shaped form

$$\boxed{\;
E_{\rm spec}(N)\;\approx\;
N^{1/2}\sum_{j}\widetilde\Phi(t_j)\,
\frac{\lambda_j(N)\,\mathcal A_j\,\mathcal B_j}
{L(1,\psi_j,\mathrm{Ad})}
\;+\;\text{(holomorphic)}+\text{(Eisenstein)}\;}
\qquad\text{[HEURISTIC schematic]}$$

modelled on Motohashi's proved $\tau\tau$ decomposition
$\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}+\sum_j
b^{1/2}\lambda_j(b)L(1/2,\psi_j)^2\widetilde V(t_j)/
L(1,\psi_j,\mathrm{Ad})+\cdots$ [PROVED lit.]. Here $b=N$ gives the
$N^{1/2}\lambda_j(N)$ factor, and the two $L(1/2,\psi_j)$ factors
are replaced by

$$\mathcal A_j\approx\sum_{D\le N^{j/k}}
\frac{\mu_{\le z_0}^{*j}(D)\,\lambda_j(D)}{D^{1/2}}
\times(\log\text{-derivative factors}),\qquad
\mathcal B_j\approx L(1/2,\psi_j)\times
(\text{sieve factor from }\rho_N),$$

[HEURISTIC identification]. Formally
$\sum_D\mu(D)\lambda_j(D)D^{-s}=1/L(s,\psi_j)$, so
$\mathcal A_j$ is a *truncated inverse* $L$-value (a mollifier of
length $N^{j/k}$), $\mathcal B_j$ is $\approx L(1/2,\psi_j)$ times a
short Euler product over $\ell\le z$, and
$\mathcal A_j\mathcal B_j\approx1$ heuristically. The exponent of
$L(1/2,\psi_j)$ in any exact version is grouping-dependent and is
**not claimed** [OPEN: no published derivation of this expansion
for $\Lambda\cdot b_N$ exists; for $\tau\tau$ it is Motohashi,
PROVED]. The exact missing estimate is unchanged from prior DYAS:

> **(MISS-SPEC)** $E_{\rm spec}(N)$ as above (all three parts of the
> spectrum, all HB pieces, $\mu$-truncations retained, no absolute
> values inside $\mathcal A_j$) satisfies
> $\limsup E_{\rm spec}(N)/(2W\log N)\le0.2025725-c$ in the §1
> normalisation, uniformly in even $N$. [OPEN; EQUIVALENT at known
> strength to the minor-arc bound / BL1(ii), prior DYAS.]

## 4. Bounding each piece with the best known theorems

Available inputs [all PROVED lit., URLs in Sources]:

- **Spectral large sieve** (Deshouillers–Iwaniec): for $a_m$,
  $M\le m\le2M$,
  $\sum_{|t_j|\le T}|\sum_m a_m\lambda_j(m)|^2\ll
  M^\varepsilon(T^2+M)\sum_m|a_m|^2$ (harmonic weights;
  holomorphic/Eisenstein analogues; local form
  $\ll(K\Delta+M)\|a\|^2$ for $K\le t_j\le K+\Delta$, Jutila).
- **Weyl law**: $\#\{|t_j|\le T\}\asymp T^2$ for $SL_2(\mathbb Z)$
  (likewise holomorphic weights $\le T$).
- **Kim–Sarnak**: $|\lambda_j(n)|\le\tau(n)n^{7/64}$,
  $\theta=7/64$ towards Ramanujan; Deligne gives $\theta=0$
  holomorphically.
- **Adjoint $L$-value**: $(\log(2+|t_j|))^{-1}\ll
  L(1,\psi_j,\mathrm{Ad})\ll\log(2+|t_j|)$ up to the standard
  normalisation (Hoffstein–Lockhart; holomorphic case as stated in
  Sources) — i.e. $1/L(1,\mathrm{Ad})$ costs only logarithms.
- **Cubic moment / Weyl subconvexity**:
  $\sum_{T\le t_j\le T+1}L(1/2,\psi_j)^3\ll T^{1+\varepsilon}$
  (Ivić; Conrey–Iwaniec in twist aspect), hence
  $L(1/2,\psi_j)\ll(1+|t_j|)^{1/6+\varepsilon}$ by nonnegativity
  [PROVED lit.]. Blomer–Humphries–Khan–Milinovich generalise
  Motohashi to Dirichlet $L$-functions mod $q$ with non-archimedean
  test functions, giving sharp fourth-moment bounds twisted by
  Dirichlet polynomials of length $q^{1/4}$ and improved level-aspect
  subconvexity [PROVED lit.] — family averages over characters/forms
  of level $q$, not uniform in a shift $N$.
- **Blomer–Khan spectral reciprocity**: fourth moment of level-$q$
  forms twisted by $\lambda_f(\ell)$ $\rightsquigarrow$ fourth
  moment of level-$\ell$ forms twisted by $\lambda_f(q)$, $q,\ell$
  distinct odd primes [PROVED lit.]. It trades level for twist; both
  sides are family moments.
- **Bilinear Kloosterman fractions**
  $\sum_{m\sim M}\sum_{n\sim N}\alpha_m\beta_n e(a\bar m/n)$,
  balanced $M=N$: saving over trivial $N^{1/48}$ (DFI), improved to
  $N^{1/20}$ (Bettin–Chandee) [PROVED lit. as surveyed in Sources].
  2026 preprints claiming $N^{1/16}$–$N^{1/12}$ via spectral methods
  are unrefereed and **not relied on** [OPEN as established results].

Now piece by piece. The Cauchy–Schwarz scaling is the honest
summary of what these inputs give if the §3 grouping is completed:
with $\mathcal A_j,\mathcal B_j$ of RMS size $(\log N)^{O(1)}$ over
the family $|t_j|\le T$ (large sieve applied to $\mathcal A_j$;
cubic/second moments for $\mathcal B_j$), and
$\sum_{|t_j|\le T}|\lambda_j(N)|^2/L(1,\mathrm{Ad})\asymp T^2$
(Weyl law + large sieve with $M=N$),

$$|E_j|\ \lesssim\ N^{1/2}\cdot T\cdot T(\log N)^{O(1)}
=N^{1/2}T_j^{\,2}(\log N)^{O(1)}=N^{1/2+j/k}(\log N)^{O(1)}
\qquad\text{[HEURISTIC scaling from PROVED inputs]}.$$

| piece | $T$ window | best bound from known inputs | vs needed $N/\log N$ | label |
|---|---|---|---|---|
| square $m=p^2$; prime powers $n=p^k$ | — | $O(N^{1/2}\log N)$ | negligible | PROVED |
| polar / zero-frequency (main term) | — | main $+$ $O(\text{main}/\log N)$ via $\sum_{d\le z_0}\mu(d)/d=O(1/\log N)$ (PNT) | acceptable *if* joint polar bookkeeping completed | PROVED machinery; joint evaluation OPEN as written |
| HB $j=1$ ($k=3$), Maass+hol+Eis | $N^{1/6}$ | $N^{5/6}(\log N)^{O(1)}$ scaling | **passes** by $N^{1/6}$ | HEURISTIC scaling |
| HB $j=2$ | $N^{1/3}$ | $N^{7/6}(\log N)^{O(1)}$ scaling | overshoots by $N^{1/6}\log N$ | HEURISTIC scaling; bound OPEN |
| HB $j=3$ (worst, any $k$: $j=k$) | $N^{1/2}$ | $N^{3/2}(\log N)^{O(1)}$ scaling | overshoots by $N^{1/2}\log N$ | HEURISTIC scaling; bound OPEN |
| holomorphic forms | weight $\le T_j$ | same scaling, $\theta=0$ (Deligne) | same as Maass rows | HEURISTIC scaling |
| Eisenstein / continuous | $|t|\le T_j$ | same scaling with $\int_{|t|\le T}|\zeta(1/2+it)|^4\ll T\log^4T$ [PROVED lit.] in place of cubic moment | same, extra logs | HEURISTIC scaling |
| exceptional Maass ($t_j\in i(0,7/64]$) | — | if level raised (amplifier/reciprocity), term $\ll N^{1/2+7/64}(\log N)^{O(1)}$ by Kim–Sarnak | not the bottleneck | PROVED lit. bound |
| sieve truncation $d\le D_{\rm sieve}$ in $\rho_N$ | $\sqrt{D_{\rm sieve}}$ | Cauchy scaling needs $D_{\rm sieve}\ll N^{1/2}$; but $z=N^{1/3}$, $D_{\rm sieve}=N^{1/2}$ is sieve level $s=\log D/\log z=1.5<2$, $f(s)=0$: remainder is main-term scale | remainder overshoots by constant factor, wrong sign possible | PROVED sieve ceiling, prior DYAS |
| dual tail $u\gg DN^\varepsilon$ | — | negligible by smoothness of $\phi$ | passes | PROVED machinery, conditional on grouping |
| endpoint/unsmoothing $\phi\to\mathbf1$ | — | $O(\delta\log N\cdot W)$ provable vs $O(\delta W)$ needed | overshoots by $\log N$ | PROVED bound scale; needed estimate OPEN |

Caveat on the scaling [PROVED identification]: it assumes the
Motohashi normalisation in which $\widetilde\Phi(t_j)$ is $O(1)$ on
its window and $\lambda_j(N)$ has RMS $O(1)$ over the family.
Taken alone, the large sieve with a single coefficient at $m=N$
gives only $\sum_{|t_j|\le T}|\lambda_j(N)|^2/L(1,\mathrm{Ad})
\ll T^2+N$, which for $T^2\ll N$ is worse than the $T^2$ used
above; recovering $T^2$ requires the transform decay and the
correlation between $\lambda_j(N)$ and $\mathcal A_j$ to be
exploited jointly — which is part of (MISS-SPEC), not a known
input. The table is therefore an optimistic scaling for what
known inputs could give after a completed grouping, not a proved
bound on any piece [OPEN].

Three structural readings of the table [PROVED identifications]:

1. **The large sieve is exactly at its balance point and gives no
   power.** For $\mathcal A_j$, coefficient length
   $M=N^{j/k}$ and family size $T_j^2=N^{j/k}$ coincide, so
   $T^2+M\asymp2M$: the bound is the diagonal bound, RMS
   $\mathcal A_j\asymp(\log N)^{O(1)}$, no cancellation in
   $\mu(D)\lambda_j(D)$ is extracted. The signs of $\mu$ — the
   parity information — are discarded when $|a_D|^2$ is taken.
   Improving the constant $2$ would not help; a power is needed.
2. **Pieces with $j/k>1/2$ overshoot, for every $k$.** Needed:
   $1/2+j/k<1$. HB with any $k$ has pieces $j=k/2,\dots,k$ on the
   wrong side, worst $j=k$ overshooting by $N^{1/2}$. Joint
   cancellation *between* pieces is exactly the parity content;
   no known theorem bounds the joint sum below the sum of the
   piece bounds [OPEN].
3. **All bounds are absolute-value.** Even a bound
   $|E_{\rm spec}|\ll N/\log N$ with a large constant would not
   give MIN; MIN needs the one-sided constant $<0.2025725$ in
   $E/W$. Positivity tricks fail because $\mathcal A_j$ (truncated
   inverse $L$-value) destroys the sign-definiteness that
   $L(1/2,\psi_j)^2\ge0$ has in Motohashi [PROVED identification,
   prior DYAS]. $\mathcal A_j$ is a short Dirichlet polynomial,
   not a Hecke eigenvalue, with no pointwise control.

## 5. Quantified shortfall: what saving would be needed vs what exists

Needed saving over the §4 Cauchy scaling: $N^{1/6}$ for $j=2$
($k=3$), $N^{1/2}$ for the worst piece $j=k$ (any $k$), in each case
times $\log N$, and then one-sided with constant $<1$ relative to
main [PROVED arithmetic from §4 scaling]. Compare the savings
actually on the market [PROVED lit.]:

- **Subconvexity**: Weyl exponent saves $C^{-1/12}$ over convexity
  in conductor $C$; here $C\asymp T^2\le N$, so at best $N^{-1/12}$
  applied once — against $N^{-1/2}$ needed. Even full Lindelöf
  ($C^{-1/4}$ saving) applied to a single $L$-factor leaves
  $N^{1/4}$ overshoot, and says nothing about the sign of the
  $j$-sum [PROVED arithmetic; Lindelöf itself OPEN/CONDITIONAL].
  Blomer–Khan reciprocity and BHKM are the engines behind such
  savings; they move the deficit to a dual family (level
  $\ell\leftrightarrow$ twist $q$) whose size here would be
  $\asymp w\le N$ with twist $N$ — no smaller family exists to
  move to [PROVED identification]. Reciprocity for a
  $\lambda$-correlation specifically: there is no Motohashi-type
  identity with $\lambda$ (Liouville) in place of $\tau$, because
  $\zeta(2s)/\zeta(s)$ is not a GL(2) $L$-function; the formal
  analogue is a *negative* moment
  $\sum_j\lambda_j(N)L(1/2,\psi_j)^{a-1}\widetilde\Phi(t_j)/
  L(1,\mathrm{Ad})$ with mollifier $\mathcal A_j$ of length
  $N^{j/k}$ against family size $T_j^2=N^{j/k}$ — mollifier length
  equal to family size, whereas moment theory needs mollifier
  length a small power of the family size (BHKM: Dirichlet
  polynomial length $q^{1/4}$ against family $\asymp q$)
  [PROVED identification from cited ranges]. This ratio — $1$
  here vs $1/4$ there — is the reciprocity form of the shortfall.
- **Bilinear Kloosterman**: Bettin–Chandee saving $N^{1/20}$
  (balanced, refereed) vs $N^{1/6}$ needed already at $j=2$:
  short by $N^{7/60}$; vs $N^{1/2}$ at $j=k$: short by $N^{9/20}$
  [PROVED arithmetic]. Applicability to the §3 sums (coefficients
  containing $\mu_{\le z_0}$, shift fixed at $N$, moduli to
  $N^{1/2}$) is itself OPEN.
- **Spectral large sieve constants**: bound $(T^2+M)M^\varepsilon
  \|a\|^2$; at balance $M=T^2$ this is $2M^{1+\varepsilon}\|a\|^2$.
  No constant-factor improvement closes a power gap, and the
  $T^2$ term is sharp in general (Eisenstein contribution)
  [PROVED lit. for the inequality; sharpness identification
  standard]. Local large sieve $(K\Delta+M)$ helps only by
  narrowing $\Delta$, i.e. averaging over fewer forms — the
  opposite of what pointwise $N$ needs.
- **GRH / EH**: GRH gives $\theta=1/2$ distribution, sieve
  $s=1.5$, $f(s)=0$ [CONDITIONAL arithmetic, prior DYAS]; EH
  $\theta\to1$ still leaves $E/W\le1.5229$, factor $7.52$ over
  needed, sign unseen. No $\theta$-only hypothesis crosses the
  twist at $\mathscr L/W=+0.9152$ [PROVED ceiling for Type-I].
  GRH for $L(s,\psi_j)$ would give Lindelöf-on-average improvements
  to moments but not the one-sided sign at fixed $N$
  [CONDITIONAL assessment; no known derivation, OPEN].

## 6. Amplifier and averaging: family vs pointwise $N$

Amplification [PROVED machinery]: embed a target form $f_0$ in a
family, weight by $\mathcal L_f=\sum_{\ell\le L}a_\ell\lambda_f(\ell)$
with $a_\ell$ chosen from $f_0$'s own eigenvalues so that
$\mathcal L_{f_0}$ is known-large via
$\lambda_f(p)^2-\lambda_f(p^2)=1$, while $\mathcal L_f$ is small on
average; deduce a pointwise bound from an amplified second moment.
Every candidate family here fails the amplifier test [PROVED
obstructions, prior DYAS `routes/07-hybrids.md` §6, restated
spectrally]:

- **Amplify over forms $j$**: singles out a form $\psi_{j_0}$, but
  the target is the integer $N$. There is no known-large quantity
  $\lambda_j(N)$ for a chosen $j$; choosing $j$ depending on $N$
  to make $\lambda_j(N)$ large is circular — that largeness is
  part of what the $j$-sum must cancel. FALSE as a route.
- **Amplify over shifts $N'$ in a window of size $H$**: $L^2$ over
  $N'$ of $E_{\rm spec}(N')$ is controlled (this is the almost-all
  theorem, PROVED lit.: exceptions $O(x/\log^Ax)$,
  $E(x)\ll x^{0.72}$). Extracting one specified $N$ from an RMS
  bound loses $\sqrt H$ by Cauchy–Schwarz [PROVED arithmetic]:
  keeping the loss $O(1)$ forces $H=O(1)$, where no averaging
  theorem applies. An amplifier distinguishing $N$ from neighbours
  needs coefficients correlating with $\mathfrak S(N+h)$ beyond
  small-prime dependence — that correlation is the conjecture.
  FALSE without new input.
- **Amplify over characters mod $N$ / over zeros**: breaks the
  exact identity detecting $n+m=N$, or amplifies inside an
  EQUIVALENT reformulation [PROVED obstruction, prior DYAS].
- **Cost accounting** [HEURISTIC scaling]: an amplifier of length
  $L$ inserted in the spectral sum multiplies dual lengths by $L$,
  hence $T^2$ by $L$, hence the §4 bound by $L$, while the gain at
  a distinguished target is at most $\asymp L^{1/2}$ (RMS of
  $\mathcal L_f$). Net loss $\asymp L^{1/2}$ when there is no
  distinguished form to gain on. In subconvexity the gain is real
  because the target form's eigenvalues are known; here nothing is
  known-large at $N$. This asymmetry is the precise reason
  averaged spectral results do not amplify to MIN [PROVED
  identification].

Averaging over the spectral family is what all of §4 does; MIN is
pointwise in $N$ and one-sided. The quantifier mismatch is not a
technicality: it is the whole obstruction, matching the
almost-all vs all gap on the circle-method side [PROVED
identification].

## 7. Verdict

Heath–Brown + $\delta$ + Voronoi + Kuznetsov is a genuinely
non-circular reformulation: the spectrum of $SL_2(\mathbb Z)$ is
defined independently of Goldbach, the chain of §3 lands
$\mathscr L(N)$ (smoothed, weighted) on
$N^{1/2}\sum_j\widetilde\Phi(t_j)\lambda_j(N)\mathcal A_j
\mathcal B_j/L(1,\psi_j,\mathrm{Ad})$ with $\mathcal A_j$ a
truncated inverse $L$-value, and (MISS-SPEC) states exactly what
must be proved [HEURISTIC schematic derivation; missing estimate
OPEN]. With the best known theorems — spectral large sieve at its
balance point $M=T^2$, cubic moments/Weyl subconvexity saving
$N^{-1/12}$ against $N^{-1/2}$ needed, Blomer–Khan/BHKM reciprocity
with mollifier-to-family ratio $1$ against the $1/4$ the method
needs, bilinear Kloosterman saving $N^{1/20}$ against $N^{1/6}$
already at the second HB piece, Kim–Sarnak $\theta=7/64$ not the
bottleneck — the engine bounds $E_{\rm spec}$ only absolutely, on
family average, overshooting by $N^{1/6}$–$N^{1/2}$ (times logs) on
the pieces $j/k>1/2$ that every Heath–Brown order $k$ contains,
and never sees the sign at a single $N$ [PROVED identifications
from cited inputs; piece bounds HEURISTIC scaling]. Against the
needed $\limsup E/W\le0.2025725-c$, the provable bound remains
$2.8432$ (factor $14.04$, sign unknown); EH would give $1.5229$
(factor $7.52$) [PROVED/CONDITIONAL arithmetic]. **MIN, separation,
and Goldbach remain unproved; the spectral engine is the closest
non-circular reformulation and is not close in constants.**

## Claim ledger

| Claim | Label |
|---|---|
| $\mathscr L=S-G$, $W$, heuristic $-0.2025725$, $|\mathscr L|\le2.6406W$ | PROVED / HEURISTIC as marked |
| MIN $\iff\limsup E/W\le0.2025725-c$ | EQUIVALENT |
| $\mathcal C_\phi$ main $(\ln2-1)\mathfrak S(N)N/\log N$; needed error $o(N/\log N)$ / one-sided | HEURISTIC main; PROVED normalisation |
| Single-$\phi$ smoothed MIN $\Rightarrow$ MIN | FALSE as stated |
| $b_N=\rho_N(\tau-3)+\mathbf1_{p^2}$; square term negligible | PROVED |
| Heath–Brown identity, $\delta$-symbol, Voronoi, Kuznetsov | PROVED machinery |
| Dual lengths $u\ll D$, window $T_j\le N^{j/(2k)}$, master spectral form with $\mathcal A_j,\mathcal B_j$ | HEURISTIC schematic |
| Motohashi $\tau\tau$ decomposition; BHKM; Blomer–Khan reciprocity | PROVED lit. |
| Motohashi-type identity for Liouville $\lambda$ correlation | FALSE as stated (no GL(2) $L$-function); negative-moment form OPEN |
| Spectral large sieve $(T^2+M)$; local $(K\Delta+M)$; Weyl law; Kim–Sarnak $7/64$; cubic moment/Weyl $1/6$ | PROVED lit. |
| Piece scalings $N^{1/2+j/k}(\log N)^{O(1)}$; overshoots $N^{1/6}$, $N^{1/2}$ | HEURISTIC scaling from PROVED inputs |
| Bilinear Kloosterman saving $1/48$ DFI, $1/20$ Bettin–Chandee | PROVED lit.; applicability here OPEN |
| 2026 bilinear savings $1/16$–$1/12$ | OPEN (unrefereed, not relied on) |
| Amplifier singles out $N$ | FALSE / PROVED obstruction |
| (MISS-SPEC) one-sided uniform bound | OPEN; EQUIVALENT at known strength to minor arcs |
| GRH/EH $\Rightarrow$ MIN by known derivation | OPEN; $\theta$-only route PROVED ceiling |

## Sources

Internal (DYAS, 13 Dec 2026): `minimum-theorem.md`,
`liouville-limit-obstruction-spectral.md`, `routes/07-hybrids.md`
— constants $0.2025725/0.9152/1.3203/2.6406$, twist ceiling, BL1,
amplifier obstructions, (MISS-SPEC) formulation.

External (web search, 13 Dec 2026; URLs verbatim from search):

- Motohashi formula / binary additive divisor spectral decomposition
  $\sum_n\tau(n)\tau(n+b)V(n/b)=\text{main}+\sum_j
  b^{1/2}\lambda_j(b)L(1/2,\psi_j)^2\widetilde V(t_j)/
  L(1,\psi_j,\mathrm{Ad})$:
  https://link.springer.com/article/10.1007/s00039-025-00714-0 ;
  error-term analysis: https://arxiv.org/pdf/1612.01143 ;
  shifted divisor convolutions, Deshouillers–Iwaniec
  $O(X^{2/3+\varepsilon})$: https://arxiv.org/pdf/1502.06067
- Blomer–Humphries–Khan–Milinovich, Motohashi for Dirichlet
  $L$-functions, Dirichlet-polynomial twist length $q^{1/4}$:
  https://arxiv.org/pdf/1902.07042
- Blomer–Khan, spectral reciprocity, twisted fourth moments
  level $q\leftrightarrow\ell$: https://arxiv.org/pdf/1706.01245
- Spectral large sieve (Deshouillers–Iwaniec) as stated in Blomer,
  triple divisor correlations, bound $M^\varepsilon(T^2+M)\sum|a_m|^2$:
  https://arxiv.org/pdf/1512.03278 ; local form $(K\Delta+M)$ and
  Weil bound: https://arxiv.org/pdf/2410.04637
- Kuznetsov trace formula / sums of Kloosterman sums:
  https://par.nsf.gov/servlets/purl/10175954
- $\delta$-symbol (DFI origin, Heath–Brown refinement),
  $\delta(n)=c_QQ^{-2}\sum_q\sum_a^*e_q(an)h(q/Q,n/Q^2)$:
  https://www.maths.dur.ac.uk/users/pankaj.vishe/2dDelta.pdf ;
  https://boa.unimib.it/bitstream/10281/461318/1/Dymov-2023-Sb%20Math-preprint.pdf
- Voronoi summation, GL(2)/GL(3):
  https://annals.math.princeton.edu/wp-content/uploads/annals-v164-n2-p02.pdf ;
  shifted convolutions $\Lambda\Lambda$/$\mu\mu$/$\tau\tau$
  taxonomy: https://archive.org/download/arxiv-1703.08891/1703.08891.pdf
- Kim–Sarnak $\theta=7/64$, $|\lambda_j(n)|\le\tau(n)n^{7/64}$:
  https://people.maths.bris.ac.uk/~fo19175/AndreiSH_PhD_Thesis.pdf ;
  https://ems.press/content/serial-article-files/43365
- Cubic moment / Weyl subconvexity $L(1/2)\ll t^{1/6+\varepsilon}$
  (Ivić, Conrey–Iwaniec): https://arxiv.org/pdf/1405.5457v3.pdf
- $L(1,\mathrm{sym}^2f)$ bounds, Hoffstein–Lockhart
  $(\log kN)^{-1}\ll L(1,\mathrm{sym}^2f)\ll\log kN$:
  https://ia903106.us.archive.org/27/items/arxiv-1508.00111/1508.00111.pdf
- Amplifier, Hecke identity $\lambda_f(p)^2-\lambda_f(p^2)=1$:
  https://ar5iv.labs.arxiv.org/html/1412.5022 ;
  DFI amplification/subconvexity:
  https://www.math.ucla.edu/~wdduke/preprints/bounds3.pdf
- Bilinear Kloosterman fractions, DFI $N^{1/48}$, Bettin–Chandee
  $N^{1/20}$ (as surveyed; 2026 improvements unrefereed, not relied
  on): https://arxiv.org/abs/2601.00292v3 ;
  https://arxiv.org/html/2611.34917
- Liouville $\lambda$, Dirichlet series $\zeta(2s)/\zeta(s)$,
  Chowla correlations: https://arxiv.org/pdf/1809.02518 ;
  https://arxiv.org/html/2501.10962v1
