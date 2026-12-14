# DYAS Directive 11, fragment B (Parts D/E) — falsification, parity twist, machinery

Commissioned 14 Dec 2026. Inputs: `directive09*.md`, `directive08*.md`,
`bilinear-closure.md`, `mobius-bilinear.md`, `routes/02-circle-minor-arcs.md`.
Compute: `directive11-B_compute.py`, data `directive11-B-data.json`
(exact coefficients, $N=2^{20},2^{22},2^{24},2^{26}$; FFT to $2^{24}$).
**Frozen status preserved: MIN, BIL-MAIN, BIL-TAIL, separation and Goldbach
are unproved; the parity-twist countermodel is valid against previously
tested structural information.** Labels: PROVED / DERIVABLE (standard method,
adaptation not executed) / HEURISTIC / NUMERICAL / OPEN / FALSE / CIRCULAR /
EQUIVALENT-TO-MIN. DERIVABLE is never promoted to PROVED.

## Verdict first

The estimate as commonly phrased,
$$\sup_{\alpha\in\mathfrak m}\Bigl|\sum_{N/2\le m\le N-2}c_N(m)e(\alpha m)\Bigr|
\ll_A N/\log^A N\qquad(e(t)=e^{2\pi i t}),$$
is **not one statement**. It splits by kernel version and by whether the
prime-complement indicator is inside $c_N$, and the pieces have different
truth values, different major-arc main terms, and different provability:

| version | $\alpha=0$ scale | minor-arc bound, $Q=(\log N)^{B(A)}$ | status |
|---|---|---|---|
| bare $c_{\rm main}$ (Directive 11 F11), $D=-c_{\rm main}$ | $\Theta(N/\log N)$ | plausible, not falsified | **OPEN** (proof template §E.2, exact uniformity unexecuted) |
| bare complete $\rho_N\lambda$ | $\Theta(N/\log N)$ | plausible | **DERIVABLE** template (prime + rough semiprime, §E.3) |
| bare $a=1$ dual grouped | $\Theta(N/\log N)$ | plausible | **DERIVABLE** (differs from complete by $O(\sqrt N)$) |
| prime-weighted $c_{\rm main}(m)\mathbf 1[N-m\ {\rm prime}]$ | $\Theta(W)$, $=S_{\rm main}$ | plausible, not falsified | **OPEN**, fixed-$N$ correlation (§E.5) |
| prime-weighted complete / $a=1$ dual | $\Theta(W)$, $=\mathscr L$ up to $E_{\rm square}$ | plausible | **OPEN**, same obstruction |

Three falsifications are unconditional and must not be blurred:

1. **No major arcs / fixed $Q$:** FALSE for $A>1$ (bare) and $A>2$
   (prime-weighted), at $\alpha=0$, $\alpha=1/2$, and at $a/q$ with $q$ just
   above any fixed $Q$ (§D.2). $B$ must depend on $A$; arc width must grow.
2. **$\alpha=0$ identification:** $\sum_m c_{\rm main}(m)\ne S_{\rm main}$.
   Bare sum is $\sim-\tfrac12(1-\ln2)N/\log N$ [HEURISTIC, NUMERICAL §D.7];
   $S_{\rm main}\sim-0.2025725\,W$ is the *prime-weighted* sum. Any argument
   quoting $-0.202W$ for the bare transform at $\alpha=0$ is off by a full
   $\log N$ and by the singular series.
3. **Implication to MIN:** FALSE as a deduction, for every $A$, by twist
   invariance (bare) and by the $\sqrt N$ Parseval/scaling shortfall in the
   circle integral (main text §F; §D.6 here). The minor-arc bound, even if
   proved, is sign-blind magnitude information.

No counterexample to the correctly quantified minor-arc bound was found in
any version. Numerics (§D.7) are consistent with it and equally consistent
with the parity twist, which is the point.

## D.0 Exact kernels and the two readings

$N$ even large, $z=\lfloor N^{1/3}\rfloor$, $B_0=2^J\le\sqrt N<2^{J+1}$,
$I_N=[N/2,N-2]$, $W(N)=N\log^{-2}N\prod_{{\rm odd}\,\ell\mid N}(\ell-1)/(\ell-2)$
(Directive 09 convention).

- **Complete:** $a_N(m)=\rho_N(m)\lambda(m)$,
  $\rho_N(m)=\mathbf 1[P^-(m)>z]$, $\lambda(m)=(-1)^{\Omega(m)}$.
  Support: $z$-rough $m\in I_N$, hence $\Omega(m)\le2$: prime $m$
  (value $-1$) or rough semiprime $m=pq$, $p,q>z$, incl. $m=r^2$ (value $+1$)
  [PROVED, Directive 09-A §1].
- **$a=1$ dual grouped:** coefficient of $m$ in
  $\sum_{b'\ge1}\mu(b')A_{b'}$ grouped by $m=b'd_1$:
  $c_{a=1}(m)=\mu(m)$ if $m$ rough squarefree, else $0$ [PROVED,
  Directive 09-A §3.4]. Differs from $a_N$ exactly on $m=r^2$, $r>z$:
  at most $\sqrt N$ terms, so their transforms differ by $O(\sqrt N)
  \ll_A N/\log^A N$ for every fixed $A$ [PROVED arithmetic]. Prime-weighted
  difference is $E_{\rm square}=O(\sqrt N)$ grouped.
- **Main:** $c_{\rm main}(m)=\mu(t)M_s(B_0/t)$ for squarefree $m=st$
  ($s$ $z$-smooth part, $t$ $z$-rough part),
  $M_s(T)=\sum_{u\mid s,u\le T}\mu(u)$, and $0$ otherwise; support exactly
  $t=1$ ($c=+M_m(B_0)$) or $t=r$ prime, $z<r\le B_0$ ($c=-M_s(B_0/r)$)
  [PROVED, Directive 09-A §3]. $D(m)=-c_{\rm main}(m)$; $|D|$ transform is
  identical. $\Omega(m)\ge3$ on support; rough $m$ (the Goldbach/semiprime
  mass) has coefficient $0$ — it sits in the tail.
- **Prime-weighted:** $c_*(m)\mathbf 1[N-m\ {\rm prime}]$ for any $*$ above.
  At $\alpha=0$ these are $S_{\rm main}$, $\mathscr L$, $\mathscr L-E_{\rm square}$
  respectively [PROVED identities].

Major arcs (main text §B): $Q=(\log N)^{B}$, $B=B(A)$,
$\mathfrak M=\bigcup_{q\le Q,(a,q)=1}\{|\alpha-a/q|\le Q/N\}$,
$\mathfrak m$ the complement. The FFT numerics in §D.7 use the narrower
width $Q/(qN)$, i.e. a *larger* minor set, at fixed $Q\in\{10,30,100\}$;
they test shape, not the asymptotic quantifier.

## D.1 Support, $L^1$, $L^2$, Parseval: no falsification, and a floor

Parseval: $\int_0^1|\widehat c|^2=\sum_m|c(m)|^2$ [PROVED]. Sizes
[HEURISTIC leading terms; NUMERICAL §D.7]:

- **Bare $c_{\rm main}$ is not sparse at density $1/\log N$.** Support is
  $m$ squarefree with at most one prime factor in $(z,B_0]$ and none
  $>B_0$: numerically $2.4\%$–$2.7\%$ of $N$ ($4.9\%$–$5.4\%$ of $I_N$)
  for $N=2^{20}$–$2^{26}$, slowly rising. $M_s$ is a small integer,
  both signs, $M_s=1$ iff $s_T=1$ is false in general
  ($M_{105}(35)=1$), $|c_{\rm main}|\le\tau(m)$ [PROVED].
  $\sum|c_{\rm main}|\approx0.027N$–$0.031N$,
  $\sum|c_{\rm main}|^2\approx0.036N$–$0.047N$ over the computed range,
  both drifting up like a $\log\log N$ factor [NUMERICAL]; crude provable
  bound $\sum\tau(m)^2\ll N\log^3N$. RMS of $\widehat{c_{\rm main}}$ is
  therefore $\asymp\sqrt{N\log\log N}$ up to constants — far below
  $N/\log^A N$, so Parseval does not falsify F11; equally, the $L^2$ mass
  is genuinely there, so no sup bound at scale $\ll\sqrt N$ is possible
  (main text §F.3). Chebyshev: ${\rm meas}\{|\widehat c|>N/\log^A N\}
  \ll \log^{2A+1}N/N$ [PROVED from Parseval + crude $L^2$]: exceptional
  frequencies are rare, but rationals are exactly the exceptional set.
- **Bare complete / $a=1$:** support count $=$ rough primes $+$ rough
  semiprimes in $I_N$ $\sim0.846\,N/\log N$ (Buchstab $\omega(3)=(1+\ln2)/3$;
  interval factor $1/2$) [HEURISTIC/DERIVABLE]; $\sum|c|^2=$ support count
  $\approx0.060N$ at $2^{20}$ falling to $0.047N$ at $2^{26}$
  [NUMERICAL, consistent with $0.846/\log N$]. RMS $\asymp\sqrt{N/\log N}$.
- **Prime-weighted $c_{\rm main}$:** support $\approx0.29\%$–$0.24\%$ of $N$;
  $\sum|c|\approx0.65W$–$0.92W$ and $\sum|c|^2\approx0.95W$–$1.48W$ over
  $2^{20}$–$2^{26}$ [NUMERICAL], heuristically $\asymp W\log\log N$ both
  ($P,E\sim0.4407\log\log N\cdot W$ cancelling; Directive 05/09).
  Ungrouped $\sum_{b'\le B_0}A_{b'}\approx2.2W$–$4.4W$ over the same range,
  heuristically $\asymp W\sqrt{\log N}$: grouping by $m$ cancels a
  $\sqrt{\log N}/\log\log N$ factor before any phase is applied
  [NUMERICAL/HEURISTIC]. Trivial bound therefore gives prime-weighted
  minor bound only for $A<2$ (and that modulo a sieve upper bound for the
  grouped $L^1$, itself only DERIVABLE at $O(W\log\log N)$ with unclosed
  gaps, Directive 05 §4); $A\ge2$ needs genuine phase cancellation.
- **Prime-weighted complete:** $\sum|c|^2=G+S\sim(C_2+C_2\ln2)W\approx1.118W$
  [HEURISTIC], numerically $1.23W$–$1.26W$; RMS $\asymp\sqrt W$.

Conclusion: Parseval is consistent with the bound in all versions and
simultaneously blocks the stronger sup bound that the absolute-value
circle argument would need. Both facts are sign-blind.

## D.2 Rational frequencies: exact main terms, growing denominators

### Bare kernels: local factor $\mu(q)/\varphi(q)$

Heuristic main term [HEURISTIC; Directive 08-B §7 MAJ-C, execution OPEN]:
for $(a,q)=1$, $q$ fixed or $q\le(\log N)^{B'}$,
$$\widehat{c_{\rm main}}(a/q+\beta)
=\frac{\mu(q)}{\varphi(q)}\,I_C(\beta)+E_C,\qquad
I_C(0)\sim-\tfrac12(1-\ln2)\frac{N}{\log N},$$
$I_C(\beta)=I_C(0)\cdot\widehat{\mathbf 1_{I_N}}(\beta)/(N/2)$ up to the
interval Fourier factor, decaying like $\min(1,1/(N|\beta|))$.
Mechanism: class sums of $c_{\rm main}$ mod $\ell$ ($\ell\le Q\ll z$) are
$o(I_C(0))$ on $r\equiv0$ (truncation cancellation
$1+\ell^{-s}-\ell^{-s-w}=1$ at $(s,w)=(1,0)$ in the skeleton) and
$\approx I_C(0)/\varphi(q)$ on each unit class; CRT gives $\mu(q)/\varphi(q)$;
$q=\ell^k$, $k\ge2$: $\mu(q)=0$, main term $0$, deviation of unit classes
mod $\ell^k$ and of $\ell\mid r$ classes is pure error [Directive 08-B §7].
Same shape for bare complete/$a=1$ with $I_C(0)$ replaced by
$\sum_m a_N(m)\sim-\tfrac12(1-\ln2)N/\log N$ [HEURISTIC: $-$(primes)
$+$(rough semiprimes) $=-(0.5-0.346)N/\log N$; NUMERICAL
$-0.191$ to $-0.175$ in units $N/\log N$, approaching $-0.153$ slowly].
For complete kernel and prime $q=\ell\le z$ the factor is elementary:
support $m$ is prime to $\ell$, unit classes equidistribute to leading
order, $\widehat a(1/\ell)\approx-\widehat a(0)/(\ell-1)$; at $\ell=2$,
support $m$ is odd, $\widehat a(1/2)=-\widehat a(0)$ *exactly* [PROVED].

Numerics [NUMERICAL, $N=2^{26}$, scaled by $N/\log N$]:
bare $c_{\rm main}$: $\widehat c(0)=-0.164$, $\widehat c(1/2)=+0.163$,
$\widehat c(1/3)=+0.079$, $\widehat c(1/5)=+0.038$, $\widehat c(1/7)=+0.023$,
$\widehat c(1/11)=+0.013$ — ratios to $|\widehat c(0)|$ are
$0.99,0.48,0.23,0.14,0.08$ against $1/(\ell-1)=1,0.5,0.25,0.167,0.1$:
the $\mu(\ell)/\varphi(\ell)$ shape with slow $O(\log\ell/\log N)$
corrections. Composite smooth $q$ converges much more slowly:
$\widehat c(1/30)=+0.0081$ (predicted $\mu(30)/\varphi(30)\cdot(-0.164)
=+0.0205$), $\widehat c(1/210)=+0.0039$ (predicted $-0.0034$, sign not yet
settled), $\widehat c(1/2310)=-0.0015$ (predicted $+0.00034$),
$\widehat c(1/30030)=+0.00069$ (predicted $-0.000028$). Unit-class sums
mod $210$ already match $I_C/\varphi$ to $\approx8\%$ at $2^{26}$; the
discrepancy is the non-unit classes, whose total is still $14\%$ of
$\widehat c(0)$ at $q=210$, $24\%$ at $q=30030$ [NUMERICAL]. This is the
finite-$N$ shadow of the MAJ-C error term: for $q$ with many small prime
factors, $\log q/\log N$ is not small at accessible $N$, and pointwise
relative error $o(1)$ at $q=(\log N)^B$ is exactly the unexecuted
uniformity. It is not a counterexample: magnitudes decay roughly like
$q^{-1+o(1)}$ in units $N/\log N$, consistent with $B(A)$ existing.

**Falsification content [PROVED given the heuristic main term at fixed
$q$; NUMERICAL at computed $N$]:** for any fixed $Q$, prime
$q$ with $Q<q\le2Q$ gives $|\widehat c(1/q)|\asymp N/(q\log N)
\gg N/\log^A N$ for $A>1$ as $N\to\infty$. Hence $B$ must grow with $A$,
roughly $B>A-1$ at least. Identically for arc width: at boundary
$|\beta|=Q/N$ (main-text width) the envelope is
$|\widehat c|\lesssim (N/(q\log N))\cdot(1/Q)$; fixed width parameter
leaves $\Theta(N/\log N)$ at the boundary. Width $\gg1/N$ growing like
$(\log N)^B/N$ is necessary, not cosmetic.

### Prime-weighted kernels: eligible-class local factor, $N\bmod q$ matters

For prime-weighted $c_{\rm main}$ (and complete, same local shape),
$\widehat{c^{\rm pw}}(a/q)$ is **not** $\mu(q)/\varphi(q)$ times the total.
Class $m\equiv r\bmod q$ contributes only if $(r,q)=1$ ($c_{\rm main}$
unit-class concentration) *and* $(N-r,q)=1$ (prime complement $N-m$ in a
unit class); each eligible class carries $\approx$ total/eligible-count,
so [HEURISTIC local-factor computation]
$$\frac{\widehat{c^{\rm pw}}(a/q)}{\widehat{c^{\rm pw}}(0)}
\approx\frac{1}{\mathcal E}\sum_{\substack{r\bmod q\\(r,q)=(N-r,q)=1}}e(ar/q),
\qquad
\mathcal E=\prod_{\ell\mid q}\begin{cases}\ell-1,&\ell\mid N\\ \ell-2,&\ell\nmid N,\ \ell\ {\rm odd}\end{cases}$$
($\ell=2$ factor $1$ for even $N$). Consequences, all visible numerically:

- Prime $q=\ell\nmid N$: ratio $=|{-1}-e(aN/\ell)|/(\ell-2)\le2/(\ell-2)$,
  twice the bare decay constant. $N=2^{26}$: $|\widehat{c^{\rm pw}}(1/3)|
  =0.240W$ vs total $0.252W$ (ratio $0.95$, predicted $1$);
  $\max_a|\widehat{c^{\rm pw}}(a/5)|=0.133W$ (ratio $0.53$, predicted
  $0.539$); $\max_a|\cdot/7|=0.085W$ (ratio $0.34$).
- $q=30$: $\mathcal E=3$, ratio up to $0.539$; observed
  $|\widehat{c^{\rm pw}}(1/30)|=0.100W$ at $2^{26}$, $0.062W$ at $2^{22}$,
  sign/magnitude moving with $N\bmod 30$ [NUMERICAL]. A prime-weighted
  peak of order $W$ at denominator $30$ is real; it is a major arc, not
  a minor-arc violation, but it kills any formulation with $Q<30$ fixed
  and $A>2$, and any claim that prime-weighted local factors decay like
  $1/\varphi(q)$ with constant $1$.
- Primorial $q$: ratio $\le\prod_{\ell\mid q,\ell\ {\rm odd}}2/(\ell-2)
  =q^{-1+o(1)}$ (the $2^{\omega(q)}$ loss is $q^{o(1)}$ for primorial $q$)
  [PROVED arithmetic from the formula]. Observed:
  $|\widehat{c^{\rm pw}}(1/210)|=0.020W$, $1/2310:0.0023W$,
  $1/30030:0.0026W$, $1/510510:0.0024W$ at $2^{26}$ [NUMERICAL] — the last
  three are at the RMS floor $\sqrt{\sum|c|^2}\approx0.0027W$, i.e. no
  smooth-alignment catastrophe beyond local-factor size.
- Prime powers $q=\ell^k$, $k\ge2$, $(a,q)=1$: eligible-class phase sum
  vanishes exactly (sum over lifts $r=r_0+\ell t$ kills
  $e(ar/\ell^k)$) [PROVED from the formula]; main term $0$, matching
  $\mu(q)=0$. Observed $|\widehat{c^{\rm pw}}(1/64)|=0.0021W$,
  $1/512:0.0016W$, $1/4096:0.0029W$ at $2^{26}$ — RMS floor, no peak
  [NUMERICAL]. Bare prime powers likewise: $\widehat c(1/4)$ scaled
  $0.0075$ at $2^{24}$ falling to $0.00054$ at $2^{26}$;
  $\widehat c(1/9)$: $0.0049\to0.0010$ [NUMERICAL]. Prime-power
  denominators are not a falsification route; they are an error-term
  uniformity route (unit-class deviation mod $\ell^k$ is uncontrolled by
  the mod-$\ell$ mean, Directive 08-B §7).

### Growing denominator and boundary regimes

- $q=N^\theta$, $\theta>0$ fixed: local-factor main term
  $\ll (N/\log N)q^{-1+o(1)}$ bare, $\ll Wq^{-1+o(1)}$ prime-weighted,
  plus RMS fluctuation $\sqrt{N\log\log N}$ / $\sqrt{W\log\log N}$
  [HEURISTIC]. Both $\ll_A N/\log^A N$. No falsification; proof difficulty
  is concentrated at $q$ polylogarithmic, just above $Q$, where the main
  term is $N/\log^{B+1}N$ (bare) / $N/\log^{B+2}N$ (prime-weighted) and
  the error must be smaller still.
- Boundary $|\alpha-a/q|\asymp Q/N$: envelope decay $1/(N|\beta|)\asymp1/Q$
  relative to peak [HEURISTIC, interval Fourier factor]; numerics near
  $a/q\in\{0,1/2,1/3,1/30,1/210\}$ with $\delta=(\log N)/N$,
  $(\log N)^2/N$, $(\log N)^3/N$ show the expected collapse from
  $\Theta(N/\log N)$ / $\Theta(W)$ to RMS floor, with sinc zeros at
  $\delta N\in\mathbb Z$ that must not be read as extra saving
  [NUMERICAL, exploratory runs]. Any proof must gain exactly the $Q$
  factor at the boundary; standard, unexecuted here.
- $A$ growing with $N$: FALSE. $\alpha=1/q$, $q$ prime
  $\asymp\exp((\log N)^{1/2})$, peak $\asymp N/(q\log N)$ beats
  $N/\log^A N$ for $A\gg(\log N)^{1/2}/\log\log N$ [PROVED from §D.2
  main term shape]. The statement is for each fixed $A$, $B=B(A)$.

## D.3 Smooth/rough alignment frequencies

Tested [NUMERICAL, $N=2^{24},2^{26}$, exact residue sums]:
$\alpha=1/r$ for prime $r$ near $z$, $2z$, $B_0/2$, $B_0$, $2B_0$, $10B_0$
(the $t=r$ support alignment: $m=rs$ gives $e(m/r)=1$ exactly on that
sub-support); $\alpha=1/q$ for $q$ primorial ($30,210,2310,30030,510510$),
prime powers ($2^k,3^k,5^k$ to $32768$), $q=B_0,2B_0,z$.
Findings: no alignment peak beyond local-factor size plus RMS fluctuation.
E.g. $N=2^{26}$, $r=409$ (near $z=406$): bare $0.00108$ in units
$N/\log N$ (local prediction $0.164/408=0.00040$, RMS floor $0.00048$);
prime-weighted $0.0039W$ (local prediction $\le0.0012W$, RMS floor
$0.0027W$). $r=8209$ (near $B_0=8192$): bare $0.00041$, pw $0.0022W$.
The $t=r$ phase coherence is killed by the $s$-sum
$\sum_s M_s(B_0/r)$ cancellation and by the other $t$ classes; $M_s$
truncation at $T=B_0/r$ (with $T<2$, $M_s\equiv1$ for $r>B_0/2$) does not
create a coherent sub-sum of size $\gg$ RMS. Primorial alignment is the
largest local-factor effect (§D.2) and still decays $q^{-1+o(1)}$.
Conclusion: smooth/rough structure maximises local factors at smooth $q$
but does not falsify the bound; it dictates that $B(A)$ and the error
uniformity must be proved for smooth $q$ with many prime factors, where
$\log q/\log N$ corrections accumulate (§D.2 numerics).

## D.4 Diagonal, boundaries, prime powers in the kernel

$\gcd(m,N)\in\{1,q\}$ on prime-weighted support, diagonal $q\mid N$
grouped contribution $O(\omega(N))=o(W)$ [PROVED, bilinear-closure §1];
$(d_1b',N)=1$ is FALSE ($N=10$, $b'=5$) and coprime-residue theorems must
be quoted only after removing the diagonal. Endpoints $m=N-2$ ($q=2$,
$m$ even), $m=N/2$ ($q=N/2$): $O(\tau(N))$ terms. $m=r^2$ prime-square
terms: $O(\sqrt N)$ transform difference complete vs $a=1$ dual.
None of these affect $N/\log^A N$ scale [PROVED arithmetic]; all of them
affect exact local-factor bookkeeping if dropped silently.

## D.5 Arbitrary weights: FALSE, and why exact structure is load-bearing

Replace $c_{\rm main}$ by arbitrary divisor-bounded weights on the same
support: FALSE. Weights $w(m)=e(-\alpha_0 m)$ on support give
$\widehat w(\alpha_0)=\#{\rm supp}\asymp N$ bare-scale / $\asymp W\log\log N$
prime-weighted-scale at a prescribed minor frequency [PROVED
counterexample; Directive 08/09 arbitrary-weight audits]. Likewise
$\varepsilon$-twists inside $M_s$ ($\varepsilon_u=\mu(u)\chi(u)$,
$\mu(u)u^{it}$), $t$-class flip, $t=r$ deletion, $c\equiv-1$ on
prime-complement support ($D\sim-N/(2\log N)$) falsify every structural
relaxation in isolation [PROVED adversaries, Directive 09-B]. The bound,
if true, uses the literal $\mu(b')$ sign, literal smooth cofactor,
literal truncation $B_0/t$ simultaneously. No method in §E is claimed for
a wider coefficient class.

## D.6 Parity twist: what is preserved, what is violated, precise information

Parity twist (Directive 09 §D): abstract Type-I countermodel with
$G'=0$, $\mathscr L'/W=+0.9152=2C_2\ln2$, compatible with Type-I data at
any level $\theta\le1$ incl. BV/EH/GEH [PROVED abstract; literal
$(1+\lambda(m))a_m$ twist HEURISTIC, Chowla-open].

- **Bare kernels: twist-invariant literally.** The twist preserves
  $c_{\rm main}$/$M_s$ values, support, truncation, gcd diagonal, scale
  grouping, Type-I densities; it changes only the prime-complement
  sequence $a_m$ and hence $\langle c_{\rm main},a\rangle$.
  $\widehat{c_{\rm main}}(\alpha)$ is *identical* in the twist for every
  $\alpha$ [PROVED logic]. F11($A$) holds in the twist iff it holds
  literally. Therefore F11 + any twist-satisfied inputs (Type-I/BV/EH
  remainders, prime major-arc AP asymptotics, tail smallness) cannot
  imply MIN: that deduction would prove MIN in the twist, where it is
  false. The arithmetic information in $\widehat{c_{\rm main}}$ about
  ${\rm sgn}\langle c_{\rm main},a\rangle$ is exactly none; the twist is
  defined by varying $a$ at fixed $c_{\rm main}$.
- **Prime-weighted kernels: magnitude twist-compatible, sign violated.**
  Twist changes $\widehat{c^{\rm pw}}(0)=S_{\rm main}$ from
  $-0.2025725W$ [HEURISTIC] to positive $\Theta(W)$ (complete:
  $+0.9152W$), and $\widehat{c^{\rm pw}}(a/q)$ at fixed $a/q$ by
  $\Theta(W\times\text{local factor})$ in general (e.g. $\alpha=1/2$:
  support $m$ odd, value $=-\widehat{c^{\rm pw}}(0)$ up to $q=2$ diagonal).
  But the *minor-arc magnitude bound* is not falsified by the twist:
  twisted peaks at major rationals are the same order, minor frequencies
  have the same RMS floor $\sqrt{W\log\log N}$ and the same heuristic
  cancellation. The twist therefore does not counterexample the estimate;
  it counterexamples every attempt to extract the sign of $S_{\rm main}$
  from the estimate plus Type-I major-arc data. Precisely: preserved —
  bare transform at all $\alpha$, prime AP densities, local-factor
  *magnitudes*, $L^2$ norms (parity-flipped coefficients have identical
  $L^2$ norm, mobius-bilinear §4.3); violated — pointwise primality/$G'$
  as Goldbach count, $\lambda$-correlation sign, FI(B),
  $\langle c_{\rm main},a\rangle$ sign. A proof of MIN must name an input
  false in the twist; a minor-arc magnitude bound is not such an input.

## D.7 Numerical check [NUMERICAL only]

`directive11-B_compute.py` (exact $c_{\rm main}$ by $b',d_1$ enumeration,
complete kernel by prime/semiprime enumeration; residue-class rational
values exact; FFT grid $\alpha=k/(2N)$, minor width $Q/(qN)$).
$N$ a power of $2$, so singular factor in $W$ is $1$.

| $N$ | bare $\widehat c(0)/(N/\log N)$ | pw $\widehat c(0)/W$ | bare supp$/N$ | bare $\sum|c|^2/N$ | pw $\sum|c|^2/W$ | ungrouped $\sum A_{b'}/W$ |
|---|---|---|---|---|---|---|
| $2^{20}$ | $-0.168$ | $-0.306$ | $0.024$ | $0.036$ | $0.95$ | $2.21$ |
| $2^{22}$ | $-0.161$ | $-0.260$ | $0.025$ | $0.040$ | $1.17$ | $2.90$ |
| $2^{24}$ | $-0.174$ | $-0.266$ | $0.026$ | $0.043$ | $1.29$ | $3.62$ |
| $2^{26}$ | $-0.164$ | $-0.252$ | $0.027$ | $0.047$ | $1.48$ | $4.41$ |

FFT minor maxima, ratio $|\widehat c|/(N/\log^2N)$ (i.e. in units $W$),
$Q$ = major denominator cutoff, width $Q/(qN)$:

| $N$ | bare $Q{=}10$ | bare $Q{=}30$ | bare $Q{=}100$ | pw $Q{=}10$ | pw $Q{=}30$ | pw $Q{=}100$ | bare-comp $Q{=}100$ | pw-comp $Q{=}100$ |
|---|---|---|---|---|---|---|---|---|
| $2^{20}$ | $0.191$ | $0.158$ | $0.158$ | $0.081$ | $0.053$ | $0.051$ | $0.189$ | $0.068$ |
| $2^{22}$ | $0.220$ | $0.112$ | $0.112$ | $0.098$ | $0.060$ | $0.045$ | $0.125$ | $0.050$ |
| $2^{24}$ | $0.253$ | $0.099$ | $0.096$ | $0.101$ | $0.068$ | $0.042$ | $0.100$ | $0.054$ |

Reading: minor maxima sit at rationals just outside the cutoff
($1/14$, $5/42$, $89/210$, $1/30$, $1/42$, $19/105$ in the runs above),
decay as $Q$ grows, and are $\approx7$–$12\times$ the Parseval RMS —
rational-peak dominated, not generic-frequency dominated. At fixed $Q$
the ratio to $N/\log^3N$ is $>1$ (e.g. bare $Q=100$, $N=2^{24}$: $1.60$),
confirming $B$ must grow with $A$; no finite-$N$ trend here proves or
falsifies the asymptotic statement. Complete-kernel minor maxima track
bare $c_{\rm main}$ closely; prime-weighted maxima are smaller in $W$
units at large $Q$, consistent with eligible-class local factors.

## E. Machinery audit

### E.1 Davenport / Möbius–Liouville exponential sums

$\sum_{n\le N}\mu(n)e(\alpha n)\ll_A N/\log^A N$ uniformly in $\alpha$,
same shape for $\lambda$ [PROVED lit., ineffective; Directive 09-B §8.7].
Gap: $\mu,\lambda$ are fixed sequences, Dirichlet series $1/\zeta$,
$\zeta(2s)/\zeta(s)$, no major-arc main term. DYAS kernels are
$N$-dependent (truncation $B_0/t$, smoothness $z=N^{1/3}$, interval
$I_N$, coprimality $(d_1,b')=1$), have major-arc main terms
$\Theta(N/\log N)$ bare / $\Theta(W)$ prime-weighted, and no Euler product
for the literal kernel (Directive 08: $c(5,1)=c(7,1)=-1$, $c(35,1)=0$ at
$N=10$; skeleton factorisation is analytic-free). Expanding
$\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$ and applying Davenport to the
inner $\lambda$ sum loses $\sum_{d\ z{\rm -smooth}}1/d\asymp\log z$ and
fails for $d$ near $N$ where the inner length collapses; the main term
reappears exactly from that loss. Davenport is the correct *shape* and
the wrong *hypotheses*. Green–Tao nilsequence orthogonality: the
prime-complement weight $F(b')=\sum_{d_1}\alpha_{d_1}\mathbf1[N-d_1b'\
{\rm prime}]$ is not a bounded-complexity nilsequence (Fourier
frequencies to $\sqrt N$); inapplicable [PROVED identification,
mobius-bilinear §5].

### E.2 Bare $c_{\rm main}$: proof template and exact gaps [OPEN]

Template [DERIVABLE outline, adaptation not executed]:
$\widehat{c_{\rm main}}(\alpha)=\sum_{b'\le B_0}\mu(b')
\sum_{d_1}\alpha(d_1)\mathbf1[(d_1,b')=1,b'd_1\in I_N]e(\alpha b'd_1)$,
$\alpha(d_1)=\mathbf1[d_1\ z\text{-smooth squarefree}]$.
Dyadic $b'\sim B$, $d_1\sim N/B$, $B\le\sqrt N$.

- *Small/medium $B$:* inner smooth-squarefree exponential sum
  $D_x(\beta)=\sum_{d_1\sim x}\alpha(d_1)e(\beta d_1)$, $x=N/B$,
  $u=\log x/\log z\in[3/2,3]$. Buchstab/rough expansion
  $\alpha(d)=\sum_{e\mid d,e\ z\text{-rough}}\mu(e)\mu^2(d/e)$ has
  $e=1$, $e=p>z$, $e=pq$ only ($u\le3$): reduces $D_x$ to squarefree
  exponential sums ($e=1$; Dirichlet series $\zeta(s)/\zeta(2s)$ shape,
  major term $\propto\mu(k)/\varphi(k)$-type local factor
  $-1/(k^2-1)$ at prime $k$, minor saving via Vaughan/Davenport method),
  prime exponential sums ($e=p$, swap variables, Vinogradov–Vaughan),
  rough semiprime sums ($e=pq$, §E.3). Smooth numbers in APs /
  character twists at polylog modulus, $u$ bounded, are literature
  territory (Fouvry–Tenenbaum, de la Bretèche–Tenenbaum, Harper) but not
  at the exact uniformity needed: coprimality $(d_1,b')=1$ local factors
  $\prod_{p\mid b'}(1+p^{-s})^{-1}$, additive phase $\beta=\alpha b'$,
  interval coupling $b'd_1\in I_N$, $z=N^{1/3}$ frozen across dyadic blocks.
- *Balanced $B\asymp\sqrt N$:* bilinear Type-II exponential sum with
  arbitrary bounded coefficients gains from denominator $k>Q$ or
  $N|\beta|$ large (Iwaniec–Kowalski bilinear form estimate); saving
  $\approx\sqrt{1/k+1/B+B/N}$ relative, so $B>(\log N)^{2A}$ blocks are
  fine and only polylog $B$ needs the smooth inner sum.
- *Exceptions:* $b'$ sharing a large factor with denominator $k$ of
  $\alpha\approx a/k$ (reduced denominator $k/\gcd(b',k)\le Q'$):
  count via divisors $k_b\mid k$, $k_b\le Q'$, at most $Q'$ of them,
  contribution $\ll NQ'^2/k$; choose $Q\gg Q'^2\log^A N$. Boundary
  $\beta$ exceptions similarly gain $1/(N|\beta|)$. Bookkeeping is
  standard in shape, unexecuted in detail; Siegel-zero ineffectivity
  enters through character twists mod $q\le Q$.

Status: **OPEN**. No literature theorem has $c_{\rm main}$ in its
hypotheses; MAJ-C$^*$ (Directive 08-B §7) is the major-arc error form of
the same uniformity and is OPEN there. Note also a scaling audit flag:
MAJ-C$^*$ as written in Directive 08-B §7
($\sum_a\int|E_C|^2|I_P|^2\le\varepsilon_X^2X^3/(\varphi(q)^3\log^4X)$)
is $\varphi(q)^2$ stronger than the relative-error form its stated
sufficient character condition delivers; do not quote the exponent
without re-deriving. US2$''$ (Directive 10) is adjacent uniformity
(smooth-squarefree counts with exclusion set $Q$), conditional and
unexecuted, and implies none of: nonprincipal $\chi$, $\beta\ne0$,
non-unit classes, prime-power deviation.

### E.3 Bare complete / $a=1$ dual [DERIVABLE template]

$\widehat a(\alpha)=-\sum_{p\in I_N}e(\alpha p)
+\sum_{z<p\le\sqrt N}\sum_{q\ {\rm prime},pq\in I_N}e(\alpha pq)$.
Prime part: Vinogradov–Vaughan
$\ll\log^3N\,(N/\sqrt{k(1+N|\beta|)}+\sqrt{Nk(1+N|\beta|)}+N^{4/5})$
for $\alpha\approx a/k+\beta$ [PROVED lit. shape]; minor arcs give
$k(1+N|\beta|)>Q$, Dirichlet $k\le N^{2/5}$ caps the middle term at
$N^{4/5}$. Semiprime part: dyadic $p\sim P$, convolution
$\Lambda*\Lambda$ normalised by $\log P\log(N/P)$, Vaughan identity in
the $q$ variable; Type-I pieces reduce to prime exponential sums at
$\alpha d$, Type-II to bilinear forms with both variables
$\gg N^{1/4}$ after cutoffs. The naive bound (Vaughan per $p$, summed)
fails: the $\sqrt{X_pk(1+N|\beta|)}$ term sums over $p$ to
$\asymp N/\log N$ at the Dirichlet boundary $k(1+N|\beta|)\asymp\sqrt N$;
the dyadic bilinear treatment is essential, not optional. $p\mid k$,
$p>z$: at most one such prime factor at $k\le\sqrt N$, trivial bound
$N^{2/3}/\log N$. Status DERIVABLE, not executed; in any case
twist-invariant and MIN-irrelevant (§D.6).

### E.4 Vaughan / Heath–Brown on the prime indicator (prime-weighted)

Replacing $\mathbf1_{\rm prime}$ by $\Lambda/\log N$ and applying
Heath–Brown $k=3$, $z_0=N^{1/3}$: pieces $j=1,2,3$ with
$D\le N^{j/3}$, equation $Dxy_1\cdots+b'd_1=N$, three sign sources,
polar main terms $\gg N/\log N$ in $\Lambda$-normalisation cancelling
jointly; spectral/Cauchy scaling overshoots by $N^{1/6}\log N$ ($j=2$)
to $N^{1/2}\log N$ ($j=3$, every $k$) [HEURISTIC scaling from proved
inputs, mobius-bilinear §4.1]. Additive phase $e(\alpha b'd_1)$ with
$\alpha$ minor at polylog denominator gains at most polylog factors
against a power overshoot; at denominator $N^\theta$ dispersion/delta
methods may gain powers, but the bottleneck is $k\asymp Q$ polylog,
where the required statement is equidistribution of the prime-weighted
kernel in APs mod $k$ at fixed $N$ with error $o(W/k)$ aggregate —
BIL-MAIN-strength correlation, OPEN. Vaughan on $\mu(b')$ instead:
Type-I pieces need BV at modulus $d_1x$ with residue $N$ growing and
quotient weight retained; Type-II piece is dispersion territory with
weights grouped by modulus $q=d_1b'$ equal to $\rho(q)\mu(q)$, not
well-factorable [mobius-bilinear §4.2]. Bounding pieces separately by
absolute values loses parity at full main-term scale [PROVED
identification]; assuming a piece's cancellation unlabelled is CIRCULAR.

### E.5 Prime-weighted minor bound: why it is open despite weak scale

Heuristically true with enormous margin (RMS $\sqrt{W\log\log N}\ll_A
N/\log^A N$). Proof obstruction is quantifier, not scale:
$\widehat{c^{\rm pw}}(\alpha)=\int\widehat{c_{\rm main}}(\beta+\alpha)
P(\beta)e(-\beta N)d\beta$ exactly [PROVED, orthogonality].
Splitting $\beta$ major/minor and using sup bounds one factor at a time
loses $\sqrt N$ either way: $\sup_{\rm minor}|P|\cdot\|\widehat c\|_1
\ll (N/\log^A)\sqrt{N\log\log N}$; $\sup_{\rm minor}|\widehat c|\cdot
\|P\|_1$ likewise; $L^2$–$L^2$ gives $N\sqrt{\log\log N/\log N}$.
Averaging over $N$ in a block repairs this by Parseval (variance route,
Directive 08-B §8: minor arcs PROVED there, major arcs conditional on
MAJ-C$^*$, conclusion DENS-1 only, exceptional set may contain the given
$N$). Pointwise $N$, pointwise $\alpha$ needs phase cancellation in the
$\beta$-integral at fixed $N$ — the joint correlation itself.
Equivalently in $b',d_1$ coordinates it is a trilinear fixed-sum form
$b'd_1+q=N$ with phase $e(\alpha b'd_1)$; Harman Type-II / FI axiom (B)
for sequence $a_m=\mathbf1[N-m\ {\rm prime}]$ is the literature shape of
the missing input, OPEN here, CIRCULAR if quoted as known
(Directive 09 §E). It neither implies nor is implied by BIL-MAIN
($\alpha=0$ is major; continuity scale $1/N$ vs minor distance $Q/N$).

### E.6 Large sieve, dispersion, additive divisor, spectral

- **Large sieve:** $\sum_{q\le Q}\sum_{\chi}^*|\sum_{b'\sim B}\mu(b')
  \chi(b')|^2\ll(B+Q^2)B$ [PROVED lit.]; useful only $Q^2\lesssim B$.
  Bounds RMS over frequencies/moduli, squares $\mu$ signs, identical
  $L^2$ norm for parity-flipped coefficients. Gives mean-square scale
  §D.1, never pointwise sup, never sign.
- **Dispersion (BFI $4/7$, Maynard $3/5$, Lichtman $66/107$ smooth APs):**
  variance over moduli, (triply) well-factorable weights, fixed residue
  (moving-residue form mitigates residue only). DYAS mismatches:
  residue $a=N$ growing, weights $\rho\mu$-type not well-factorable,
  sign lost at Cauchy, conclusion averaged over moduli vs fixed-$N$
  signed correlation [PROVED assessment, Directive 09-B §8.4].
  Level-raising $\theta$ alone is twist-blind.
- **Additive divisor / shifted convolution:** averaging
  $\widehat{c^{\rm pw}}$ over $\alpha$ or $N$ produces shifted prime-pair
  correlations $R_2(h)$, Hardy–Littlewood termwise OPEN, averaged form
  is VAR-MAIN/dispersion. Motohashi is divisor/Hecke; $\zeta(2s)/\zeta(s)$
  is not GL(2), truncated-$\mu$ spectral coefficients are truncated
  inverse $L$-values with no pointwise control; no $\lambda$ identity
  to quote [Directive 09-B §8.5]. Kloosterman-fraction savings
  $1/20$ proved / $1/12$ reported vs $1/6$ needed at Heath–Brown $j=2$,
  applicability at fixed shift $N$ with smooth weights itself OPEN
  [mobius-bilinear §4.6].
- **Averaged Chowla / HL–Chowla / reflected primes:** shift/scale
  averages, wrong quantifier for every even $N$, reflection form,
  nonzero main term [Directive 09-B §8.6–8.7]. Almost-all Goldbach
  exceptional set $O(x/\log^Ax)$ to $x^{0.72}$-scale results do not
  exclude the given $N$.

### E.7 What would actually close it

For bare F11: execute §E.2 uniformity — smooth-squarefree exponential
sums with coprime exclusion set, additive phase, dyadic $b'$, exception
accounting — or cite a literature theorem whose hypotheses literally
contain the $N$-dependent kernel. Either is a substantial analytic
project whose output is Type-I information, twist-invariant, with no
MIN consequence. For prime-weighted: a fixed-$N$ parity-sensitive
bilinear input (FI(B)/Harman Type-II/dispersion with actual signed
weights at residue $N$), false in the twist — the same missing sixth
input as Directive 09, OPEN. No weaker Fourier statement at logarithmic
strength substitutes: the sufficient sup bound is below the Parseval
floor (main text §F.3), and the sufficient integral statement is
EQUIVALENT-TO-MIN modulo major/tail (main text §F.5).

## Classification ledger

| claim | status |
|---|---|
| Bound over all $\alpha$, $A>1$ bare / $A>2$ pw | FALSE ($\alpha=0,1/2$) |
| Bound with fixed $Q$ or fixed arc width, large $A$ | FALSE ($q$ just above $Q$; boundary envelope) |
| $\sum_m c_{\rm main}(m)\sim-0.202W$ | FALSE (bare sum $\Theta(N/\log N)$; $-0.202W$ is prime-weighted) |
| Bare $c_{\rm main}$ minor bound F11($A$), $B=B(A)$ | OPEN, not falsified; template §E.2 |
| Bare complete / $a=1$ minor bound | DERIVABLE template §E.3, not executed |
| Prime-weighted minor bound, $A>2$ | OPEN, fixed-$N$ correlation §E.5 |
| Prime-weighted bound $A<2$ via grouped $L^1$ | DERIVABLE modulo sieve $L^1$ upper bound gaps |
| Rational local factors bare $\mu(q)/\varphi(q)$ | HEURISTIC main term; MAJ-C execution OPEN |
| Rational local factors pw eligible-class formula | HEURISTIC; NUMERICAL agreement §D.2 |
| Prime-power main term $0$ | PROVED from local formula; error uniformity OPEN |
| Smooth/primorial alignment catastrophe | not found NUMERICAL; decay $q^{-1+o(1)}$ HEURISTIC |
| Parseval RMS $\ll N/\log^A N$ all versions | PROVED from $L^2$ sizes (crude bounds suffice) |
| Arbitrary divisor-bounded weights | FALSE (alignment) |
| F11 $\Rightarrow$ MIN | FALSE deduction (twist invariance + $\sqrt N$ scaling) |
| Twist falsifies minor magnitude bound | FALSE (magnitude twist-compatible; sign violated) |
| MIN / BIL-MAIN / BIL-TAIL / Goldbach | NOT proved |

## Answer to the Part D/E question

Can the exponential-sum estimate be falsified, and can known machinery
prove it? Falsified: every formulation without growing major arcs, every
identification of bare with prime-weighted sums, every arbitrary-weight
generalisation, and every deduction from the estimate to MIN. Not
falsified: the correctly quantified minor-arc bound itself, in any
kernel version — rational peaks, prime powers, primorial/smooth
alignment, arc boundaries and FFT maxima all match local-factor +
Parseval-floor heuristics with $B(A)$ growing. Machinery: Davenport/
Vaughan shapes are right and hypotheses wrong for the $N$-dependent
kernel; bare complete is a derivable template, bare $c_{\rm main}$ is an
open uniformity project (MAJ-C/US2$''$-adjacent), prime-weighted is the
fixed-$N$ parity-sensitive correlation in Fourier coordinates. The
parity twist preserves the bare transform literally and the
prime-weighted magnitude heuristically, and violates exactly the sign
the estimate cannot see. Verdict: **OPEN estimate, FALSE implication,
no manufactured constant.**
