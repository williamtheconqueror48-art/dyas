# The Liouville limit C₂(ln 2 − 1): heuristic derivation and averaged version

DYAS research note, 13 December 2026. Internal only.
**The pointwise limit is NOT proved. Goldbach is not proved.** [OPEN]
Every claim below is labelled PROVED / HEURISTIC / OPEN / CONDITIONAL
(finite computation is labelled PROVED–finite, i.e. verified to the stated
bound only). Definitions follow `rough-complement.md`,
`separation-attempt.md`, `liouville-dispersion.md`,
`separation-averaged-compute.md`.

## 0. Notation and exact identities [PROVED]

$N$ even, $z=\lfloor N^{1/3}\rfloor$, $\rho_N(m)=1$ iff no prime
$\ell\le z$ divides $m$ ($m$ is $z$-rough),
$$\mathscr L(N)=\sum_{\substack{p\le N/2\\ p\ \mathrm{prime}}}
\rho_N(N-p)\,(-1)^{\Omega(N-p)},\qquad
R(N)=\#\{p\le N/2\ \mathrm{prime}:\rho_N(N-p)=1\},$$
$G(N)=\#\{p\le N/2: N-p\ \mathrm{prime}\}$,
$S(N)=\#\{p\le N/2: N-p=rs,\ z<r\le s\ \mathrm{primes}\}$,
$W(N)=\dfrac{N}{(\log N)^2}\prod_{\text{odd }\ell\mid N}\dfrac{\ell-1}{\ell-2}$,
$C_2=\prod_{\ell>2}\bigl(1-\frac1{(\ell-1)^2}\bigr)=0.6601618\ldots$
Since a rough complement $m\in[N/2,N]$ has $\Omega(m)\le2$ [PROVED,
elementary; Lean kernel-checked in `research/lean/RoughComplement.lean`
and `AlphaIdentity.lean`]:
$$R=G+S,\qquad \mathscr L=S-G,\qquad 2G=R-\mathscr L\qquad\text{[PROVED]}$$
($(-1)^{\Omega(m)}=\lambda(m)$ on rough $m$, since $\Omega(m)\in\{1,2\}$;
$\mathscr L$ is the Liouville-weighted rough count.) The target formula is
$$\frac{\mathscr L(N)}{W(N)}\longrightarrow C_2(\ln2-1)=-0.2025725\ldots
\qquad\text{[HEURISTIC pointwise; OPEN as a theorem]}$$
equivalently $G/W\to C_2$, $S/W\to C_2\ln2=0.4575893\ldots$,
$R/W\to C_2(1+\ln2)=1.1177511\ldots$,
$\mathscr L/R\to(\ln2-1)/(1+\ln2)=-0.1812322\ldots$ [HEURISTIC pointwise].
Note $\mathscr L=o(R)$ is FALSE under the heuristic: the bias is a main
term, not cancellation to zero [HEURISTIC]. An upper bound
$\mathscr L(N)\le(1-\eta)R(N)$, any fixed $\eta>0$, all large even $N$,
is equivalent (with $R\ge cW$) to quantitative Goldbach
$G\ge c_GW$ [PROVED algebra, `separation-liouville-bl1.md`]; it is
[OPEN] and parity-breaking (see §4).

## 1. Heuristic derivation of C₂(ln 2 − 1) [HEURISTIC]

The derivation is Hardy–Littlewood/Bateman–Horn style: a local factor
(singular series) times a global density integral. Each step is labelled;
the assembly is heuristic because independence of the local conditions
from the size conditions is assumed, not proved, at a single $N$.

### 1.1 Local factors: G and S have the same singular series [HEURISTIC assembly; local counts PROVED arithmetic]

For $G$ (ordered form $p+q=N$, $p,q$ prime): at an odd prime $\ell\nmid N$
the forbidden residues are $p\equiv0,N\pmod\ell$, leaving $\ell-2$ of
$\ell$ residues, versus $(\ell-1)^2/\ell$ expected under independence of
"$p$ prime" and "$q$ prime"; ratio
$\frac{\ell(\ell-2)}{(\ell-1)^2}=1-\frac1{(\ell-1)^2}$ [PROVED arithmetic].
At $\ell\mid N$ the two forbidden residues coincide, leaving $\ell-1$
residues; ratio $\frac{\ell}{\ell-1}$ [PROVED arithmetic]. At $\ell=2$,
$N$ even forces $p,q$ odd automatically; ratio $2$ [PROVED arithmetic].
Hence the Goldbach singular series
$$\mathfrak S(N)=2\prod_{\ell>2}\Bigl(1-\tfrac1{(\ell-1)^2}\Bigr)
\prod_{\substack{\ell\mid N\\\ell>2}}\frac{\ell-1}{\ell-2}
=2C_2\prod_{\substack{\ell\mid N\\\ell>2}}\frac{\ell-1}{\ell-2},
\qquad \mathfrak S(N)\,N=2C_2W(N)(\log N)^2\quad\text{[PROVED arithmetic].}$$

For $S$ (form $p+rs=N$, $p,r,s$ prime, $r,s>z$): fix an odd prime
$\ell\le z$, so $r,s\not\equiv0\pmod\ell$ automatically. Count triples
$(p,r,s)\in(\mathbf F_\ell^\times)^3$ with $p+rs=N$: $r,s$ range over
$(\ell-1)^2$ pairs, $p=N-rs$ is then determined, and $p\ne0$ iff
$rs\ne N$. If $\ell\nmid N$, exactly $\ell-1$ pairs have $rs=N$
($r$ arbitrary in $\mathbf F_\ell^\times$, $s=N/r$), leaving
$(\ell-1)(\ell-2)$ triples; if $\ell\mid N$, $rs\ne0=N$ always, leaving
$(\ell-1)^2$ triples [PROVED arithmetic]. The independence model predicts
$\ell^2\cdot\bigl(\frac{\ell-1}{\ell}\bigr)^3=\frac{(\ell-1)^3}{\ell}$
triples (there are $\ell^2$ triples in $\mathbf F_\ell^3$ satisfying the
equation, each coordinate nonzero with probability $(\ell-1)/\ell$).
The ratios are $\frac{\ell(\ell-2)}{(\ell-1)^2}=1-\frac1{(\ell-1)^2}$
($\ell\nmid N$) and $\frac{\ell}{\ell-1}$ ($\ell\mid N$) — identical to
$G$ [PROVED arithmetic]. At $\ell=2$: $p,r,s$ odd gives $p+rs$ even,
ratio $2$, as for $G$ [PROVED arithmetic]. For $\ell>z$ the possibility
$r=\ell$ or $s=\ell$ is a boundary effect of relative size $o(1)$ in the
density integral below [HEURISTIC]. Conclusion: $S$ carries the same
singular series $\mathfrak S(N)$ as $G$ [HEURISTIC]. This is the local
reason the whole $N$-dependence of both counts is captured by $W(N)$,
and why $\mathscr L/W$ has a constant limit at all [HEURISTIC].

Cross-check via sieve densities: the sequence $\{N-p\}$ has local density
$g(\ell)=1/(\ell-1)$ for odd $\ell\nmid N$ and $g(\ell)=0$ for $\ell\mid N$
[PROVED, standard], and Buchstab's function at roughness exponent $1/3$
gives $R\sim XV(z)e^\gamma\omega(3)$ with $\omega(3)=(1+\ln2)/3$,
reproducing $R/W\to C_2(1+\ln2)$ [HEURISTIC; $\omega$ values PROVED
analysis]. The naive Mertens product $3e^{-\gamma}C_2=1.1120$ is $0.5\%$
below $1.1178$; the difference is exactly the Buchstab correction
[PROVED arithmetic].

### 1.2 Density integral for G [HEURISTIC]

Prime density at scale $t$ is $1/\log t$ [HEURISTIC as a pointwise
independence input; PROVED on average by PNT]. With the singular series
as local correction and $p\le N/2$ (unordered, half the ordered count):
$$G(N)\approx\mathfrak S(N)\int_2^{N/2}\frac{dp}{\log p\,\log(N-p)}
\approx\mathfrak S(N)\,\frac{N}{2(\log N)^2}=C_2W(N)
\qquad\text{[HEURISTIC]}$$
since $\log p,\log(N-p)\sim\log N$ on the bulk of the range [HEURISTIC].

### 1.3 Density integral for S: where ln 2 comes from [HEURISTIC]

Parametrise by the small factor $r=N^u$, $u\in(1/3,1/2]$ (the lower limit
is roughness $r>z=N^{1/3}$; the upper limit is $r\le s$, i.e.
$r\le\sqrt N$) [PROVED range]. For fixed $r$, $s$ ranges over
$\max(r,N/(2r))\le s\le N/r$ (from $N/2\le rs\le N$ and $r\le s$)
[PROVED range], an interval of length $\sim N/(2r)$ away from the
endpoint $u\to1/2$ [PROVED arithmetic]. Densities: $r$ prime with density
$1/\log r=1/(u\log N)$, $s$ prime with density
$1/\log s\approx1/((1-u)\log N)$ (since $s\asymp N/r$), and
$p=N-rs$ prime with density $1/\log p\approx1/\log N$, all corrected by
the common singular series $\mathfrak S(N)$ from §1.1 [HEURISTIC]:
$$S(N)\approx\mathfrak S(N)\!\!\int_{z}^{\sqrt N}\!\!\int_{N/(2r)}^{N/r}
\frac{ds\,dr}{\log r\,\log s\,\log(N-rs)}
\approx\mathfrak S(N)\,\frac{N}{2(\log N)^2}
\int_{1/3}^{1/2}\frac{du}{u(1-u)}\qquad\text{[HEURISTIC]}$$
using $dr/r=(\log N)\,du$ and inner length $N/(2r)$ [PROVED arithmetic
given the model]. The $u$-integral is elementary:
$$\int_{1/3}^{1/2}\frac{du}{u(1-u)}
=\Bigl[\log\frac{u}{1-u}\Bigr]_{1/3}^{1/2}
=0-\log\tfrac12=\ln2\qquad\text{[PROVED arithmetic],}$$
so $S(N)\approx\mathfrak S(N)\frac{N\ln2}{2(\log N)^2}=C_2\ln2\,W(N)$
[HEURISTIC]. The $\ln2$ is thus purely the logarithmic measure of the
allowed small-factor window $u\in(1/3,1/2]$ under the semiprime density
$du/(u(1-u))$: roughness cuts the window off below at $u=1/3$, the
ordering $r\le s$ cuts it off above at $u=1/2$, and
$\log\frac{1/2}{1/2}-\log\frac{1/3}{2/3}=\ln2$ [PROVED arithmetic;
HEURISTIC interpretation]. Equivalently, the rough-semiprime counting
function $\#\{m\le y:m=rs,\ r>y^{1/3}\}\sim(\ln2)y/\log y$ [PROVED, PNT +
partial summation — this is a one-variable count, no correlation], versus
$\pi(y)\sim y/\log y$ [PROVED]: semiprime complements are a factor
$\ln2<1$ as numerous as prime complements at the same scale, which is
the entire source of the negative sign in $\ln2-1$ [HEURISTIC assembly
of PROVED one-variable densities].

### 1.4 Assembly [HEURISTIC]

$$\frac{\mathscr L(N)}{W(N)}=\frac{S(N)-G(N)}{W(N)}
\longrightarrow C_2\ln2-C_2=C_2(\ln2-1)=-0.2025725\ldots
\qquad\text{[HEURISTIC; OPEN pointwise]}$$
Generalisation check: at roughness exponent $\alpha\in[1/4,1/3]$ the
same computation gives $S_2/W\to C_2\ln\frac{1-\alpha}{\alpha}$
[HEURISTIC], which at $\alpha=1/3$ is $C_2\ln2$ [PROVED arithmetic];
for $\alpha<1/3$ an $\Omega=3$ class enters $\mathscr L$ with sign $-1$
and the clean two-class formula breaks [PROVED identity,
`separation-alpha-conditional.md`]. The exponent $1/3$ is the unique
point where $\mathscr L$ is exactly $S-G$ with no higher-$\Omega$ terms
[PROVED].

## 2. Finite-N corrections [HEURISTIC model; comparisons PROVED–finite]

The density integrals of §1, kept unexpanded, predict the slow
$1/\log N$ approach to the limits. Expanding them gives explicit drift
coefficients [HEURISTIC model; expansion arithmetic PROVED].

### 2.1 G: relative drift 2/log N [HEURISTIC]

With $p=vN$, $L=\log N$:
$$\frac{G}{W}\approx2C_2\int_0^{1/2}
\frac{dv}{(1+\frac{\log v}{L})(1+\frac{\log(1-v)}{L})}
=C_2\Bigl(1+\frac{2}{L}+\frac{c_2}{L^2}+\cdots\Bigr)
\qquad\text{[HEURISTIC model]}$$
since $\int_0^{1/2}-(\log v+\log(1-v))\,dv=1$ [PROVED arithmetic:
$\int_0^{1/2}-\log v\,dv=\frac12+\frac{\ln2}{2}$,
$\int_0^{1/2}-\log(1-v)\,dv=\frac12-\frac{\ln2}{2}$] and
$c_2=2\int_0^{1/2}\bigl((\log v)^2+\log v\log(1-v)+(\log(1-v))^2\bigr)dv
=4.3551$ [PROVED arithmetic, numerical quadrature]. So the relative
$1/\log N$ coefficient for $G/W$ is exactly $2$ in this model
[HEURISTIC]. At $N=10^8$ ($L=18.42$) the unexpanded integral predicts
$G/W=0.74204$ versus observed top-window mean $0.74184$ [PROVED–finite,
`separation-averaged-compute.md`]: agreement to $0.03\%$, and $G/W$ is
still $12.4\%$ above its limit $0.66016$ [PROVED–finite arithmetic].
Halving that excess needs $\log N$ to roughly double, i.e. $N\sim10^{16}$
[HEURISTIC extrapolation].

### 2.2 S: relative drift 1.336/log N, with an endpoint correction [HEURISTIC]

With $r=N^u$, $t=rs/N\in[1/2,1]$, the model integral is exactly
$$\frac{S}{W}\approx2C_2\!\!\int_{1/3}^{1/2}\!\!\int_{t_-(u)}^{1}
\frac{du\,dt}{u\bigl((1-u)+\frac{\log t}{L}\bigr)
\bigl(1+\frac{\log(1-t)}{L}\bigr)},\qquad
t_-(u)=\max\bigl(\tfrac12,N^{2u-1}\bigr)\quad\text{[HEURISTIC model]}$$
($t_-$ encodes $s\ge r$) [PROVED change of variables]. Expanding:
the inner $t$-integrals are
$\int_{1/2}^1-\log t\,dt=\frac12-\frac{\ln2}{2}=0.15343$ and
$\int_{1/2}^1-\log(1-t)\,dt=\frac12+\frac{\ln2}{2}=0.84657$
[PROVED arithmetic]; the $u$-integrals are
$\int_{1/3}^{1/2}\frac{du}{u(1-u)}=\ln2$ and
$\int_{1/3}^{1/2}\frac{du}{u(1-u)^2}=\frac12+\ln2$ [PROVED arithmetic];
and the endpoint layer $u\in[\frac12-\frac{\ln2}{2L},\frac12]$, where
$t_->1/2$ truncates the $t$-range, subtracts $(1-\ln2)/L$ from the
double integral [PROVED arithmetic given the model]. Assembling,
$$\frac{S}{W}=C_2\ln2\Bigl(1+\frac{c_S}{L}+O(L^{-2})\Bigr),\qquad
c_S=\frac{2}{\ln2}\Bigl[\Bigl(\tfrac12-\tfrac{\ln2}{2}\Bigr)
\Bigl(\tfrac12+\ln2\Bigr)+\Bigl(\tfrac12+\tfrac{\ln2}{2}\Bigr)\ln2
-(1-\ln2)\Bigr]=1.3360\quad\text{[HEURISTIC model].}$$
Without the endpoint correction the coefficient would be $2.22$
[PROVED arithmetic]; the $r\le s$ truncation is therefore a first-order
effect, not a detail [HEURISTIC]. At $N=10^8$ the unexpanded integral
predicts $S/W=0.49598$ versus observed $0.4837$ (top window) / $0.4867$
(sampled) [PROVED–finite]: the model overpredicts by $\approx2.5\%$.
The deficit is diagnosed, not fitted: the rough-semiprime density itself
is $2.46\%$ below the integral prediction on $[5\cdot10^7,10^8]$ while
the conditional primality of $N-m$ matches the singular series by
$r$-bin [PROVED–finite, `separation-averaged-compute.md`]. Cause:
$\pi(x)/\mathrm{li}(x)=0.938$ at $x=z\approx464$, $0.971$ at $10^3$,
$0.986$ at $10^4$, versus $0.99987$ at $10^8$ [PROVED–finite]: the small
factor $r$ lives exactly where $\mathrm{li}$ overcounts primes by
percent-level amounts. This $\pi<\mathrm{li}$ bias decays roughly like
$1/\sqrt r$ at the $r$-scale — asymptotically negligible against
$1/\log N$ [HEURISTIC] — but at accessible $N$ it cancels much of the
$1/\log N$ rise, which is why observed $S/W$ is nearly flat
($0.484$–$0.489$, $3\cdot10^5$ to $10^8$) while sitting $5.7\%$ above its
limit [PROVED–finite]. Quadratic $1/\log N$ fits to $S/W$ are therefore
unstable and must not be extrapolated [PROVED–finite diagnosis].

### 2.3 ℒ and ℒ/R drift [HEURISTIC]

Subtracting §2.1–2.2:
$$\frac{\mathscr L}{W}=C_2(\ln2-1)+\frac{C_2(\ln2\cdot c_S-2)}{L}+\cdots
=-0.20257-\frac{0.70900}{L}+\cdots\qquad\text{[HEURISTIC]}$$
$$\frac{R}{W}=C_2(1+\ln2)+\frac{1.93164}{L}+\cdots,\qquad
\frac{\mathscr L}{R}=-0.18123-\frac{0.32112}{L}+\cdots
\qquad\text{[HEURISTIC]}$$
($\ln2\cdot c_S-2=-1.07398$; ratio coefficient by quotient expansion
[PROVED arithmetic given the model].) Both drifts are negative for
$\mathscr L$: at finite $N$, $G$ is inflated above its limit by more
(relative $2/L$) than $S$ is ($1.336/L$, further suppressed by the
$\pi<\mathrm{li}$ bias), so $\mathscr L/W$ and $\mathscr L/R$ approach
their limits **from below** [HEURISTIC]. Numerical confrontation:

| quantity | limit | integral model $10^8$ | $1/L$ expansion $10^8$ | observed $10^8$ |
|---|---|---|---|---|
| $G/W$ | 0.66016 | 0.74204 | 0.74031 | 0.7418 |
| $S/W$ | 0.45759 | 0.49598 | 0.49078 | 0.4837 |
| $R/W$ | 1.11775 | 1.23802 | 1.22269 | 1.2255 |
| $\mathscr L/W$ | $-0.20257$ | $-0.24606$ | $-0.24106$ | $-0.2581$ |
| $\mathscr L/R$ | $-0.18123$ | $-0.19875$ | $-0.19866$ | $-0.2106$ |

Limits and model columns [HEURISTIC]; observed column top contiguous
window $[99.8,100]\cdot10^6$ [PROVED–finite,
`separation-averaged-compute.md`; sampled $\mathscr L/R\approx-0.211$,
max $-0.208$ in window, `liouville-dispersion.md` §C]. The residual gap
in $\mathscr L/R$ ($-0.1987$ model vs $-0.2106$ observed) is accounted
for by the $S$ deficit of §2.2: $\Delta(S/W)=-0.0123$ propagates to
$\Delta(\mathscr L/R)\approx\frac{2G}{R^2}\Delta(S/W)\approx-0.0122$
[PROVED arithmetic], closing the gap to $\approx-0.2109$ [HEURISTIC
accounting]. Model predictions further out: $\mathscr L/R\approx-0.1953$
at $10^{10}$, $\approx-0.1900$ at $10^{16}$ [HEURISTIC]; convergence to
$-0.1812$ is logarithmically slow and no feasible computation will see
the limit directly [HEURISTIC].

## 3. Averaged version [PROVED / CONDITIONAL, as labelled]

Averaging over $N$ converts the heuristic into theorems, at three
distinct strengths that must not be conflated.

### 3.1 First moments: ratio of sums [PROVED]

$$\sum_{\substack{N\le x\\ N\ \mathrm{even}}}G(N)\sim\frac{x^2}{4(\log x)^2},
\quad
\sum_{\substack{N\le x\\ N\ \mathrm{even}}}S(N)\sim
\frac{(\ln2)\,x^2}{4(\log x)^2},
\quad
\sum_{\substack{N\le x\\ N\ \mathrm{even}}}\mathscr L(N)\sim
\frac{(\ln2-1)\,x^2}{4(\log x)^2},
\quad
\sum_{\substack{N\le x\\ N\ \mathrm{even}}}W(N)\sim
\frac{x^2}{4C_2(\log x)^2}\qquad\text{[PROVED]}$$
hence $\bigl(\sum\mathscr L\bigr)/\bigl(\sum W\bigr)\to C_2(\ln2-1)$ and
the mean of $\mathscr L(N)$ over even $N\le x$ is
$\sim(\ln2-1)x/(2(\log x)^2)$ [PROVED]. Proof is by swapping sums, no
Hardy–Littlewood input: $\sum_{N\le x}G(N)=\sum_{m\ \mathrm{prime}}
\pi(\min(m,x-m))+O(\pi(x))$, evaluated by PNT and partial summation;
for $S$ the rough-semiprime count $\sim(\ln2)y/\log y$ of §1.3 replaces
$\pi(y)$, the roughness threshold $(p+m)^{1/3}$ being sandwiched between
$m^{1/3}$ and $(2m)^{1/3}$ with the strip contributing
$O(x^2/\log^3x)$; for $W$, the singular series has Cesàro mean $1$ over
all integers (mean $2$ over even $N$) [PROVED; sketch in
`separation-averaged-compute.md` T1]. The $G$ mean is classical:
Landau (1900) proved $\sum_{n\le x}g_2(n)\sim\frac12x^2/(\log x)^2$ for
the ordered count $g_2$ over all $n$ [PROVED, literature; consistent
with the unordered even-$N$ constant above by the factor $2$ for ordering
and the restriction to even $N$]. Sharp error terms for the weighted
first moment $\sum_{n\le x}R(n)=\frac12x^2-2\sum_\rho
x^{\rho+1}/(\rho(\rho+1))+\text{error}$, $R(n)=\sum_{m+m'=n}\Lambda(m)
\Lambda(m')$, are known only under RH (Fujii 1991;
Bhowmik–Schlage-Puchta 2010, error $O(x\log^5x)$ and
$\Omega(x\log\log x)$) [CONDITIONAL on RH, literature];
Brüdern–Kaczorowski–Perelli give unconditional explicit formulae for
Cesàro/Riesz-smoothed first moments [PROVED, literature]. These are
first-moment results, **not** almost-all asymptotics [PROVED attribution
correction].

### 3.2 Almost-all asymptotic [PROVED for G weighted; CONDITIONAL for S, ℒ unweighted]

For the weighted Goldbach count $R(N)=\sum_{m_1+m_2=N}\Lambda(m_1)
\Lambda(m_2)$ and every fixed $A>0$,
$$\sum_{n\le x}\bigl|R(n)-\mathfrak S(n)n\bigr|^2\ll_A\frac{x^3}{(\log x)^A}
\qquad\text{[PROVED, literature]}$$
(van der Corput, Chudakov, Estermann 1937/38 via Vinogradov's method;
short-interval form for $H\gg x^{1/3+\varepsilon}$ by Perelli–Pintz
1992/93) [PROVED, literature]. By Chebyshev, all but
$O_{A,\varepsilon}(x/(\log x)^A)$ even $N\in(x/2,x]$ satisfy
$|R(N)-\mathfrak S(N)N|\le\varepsilon x$ [PROVED consequence].
The corresponding unweighted statement for all three counts
simultaneously — all but $O_{A,\varepsilon}(x/(\log x)^A)$ even
$N\in(x/2,x]$ satisfy
$|G/W-C_2|<\varepsilon$, $|S/W-C_2\ln2|<\varepsilon$,
$|\mathscr L/W-C_2(\ln2-1)|<\varepsilon$, in particular
$\mathscr L/R\to-0.18123$ along that set — is a standard adaptation of
the same variance argument (replace one $\Lambda$-sequence by
$(\log m)\mathbf 1_{\text{rough semiprime}}(m)$; major arcs via
Siegel–Walfisz for semiprime counts in progressions; de-weighting by
dyadic blocks), sketched in `separation-averaged-compute.md` T4 but not
written up verbatim in the literature found [CONDITIONAL on that
write-up; routine but unwritten]. Given it, the mean of the ratio also
converges, $\frac2x\sum_{\text{even }N\le x}\mathscr L(N)/W(N)\to
C_2(\ln2-1)$, using the pointwise upper bound $R/W\le4C_2+o(1)$ to
dominate the exceptional set [CONDITIONAL on T4; upper bound PROVED,
linear sieve, `rough-complement.md` §D]. Ratio-of-sums (§3.1) needs no
such input and is unconditional [PROVED].

### 3.3 Exceptional set for positivity: Montgomery–Vaughan, Pintz [PROVED]

Let $E(x)=\#\{\text{even }N\le x:G(N)=0\}$. Montgomery–Vaughan (1975)
proved $E(x)\ll x^{1-\delta}$ for some effectively computable
$\delta>0$, the first power saving [PROVED, literature]. Pintz (2018)
proved $E(x)<x^{0.72}$ for large $x$, with ineffective constant
[PROVED, literature]. This is a much smaller exceptional set than §3.2
but for a much weaker conclusion — mere positivity $G(N)>0$, not
$G/W\approx C_2$ or $\mathscr L/W\approx C_2(\ln2-1)$ [PROVED
distinction]. Claiming "almost-all asymptotic with $O(x^{0.72})$
exceptions" conflates §3.2 and §3.3 and is not in the cited literature
[OPEN / not established]. Under GRH, $E(x)\ll x^{1/2}\log^3x$
(Hardy–Littlewood 1924; Goldston) [CONDITIONAL on GRH, literature] —
still not $E(x)=0$.

## 4. Distance from averaged to pointwise [OPEN]

The averaged results say $\mathscr L(N)/W(N)$ is near $C_2(\ln2-1)$ for
almost all $N$ and exactly right in mean [PROVED §3.1; CONDITIONAL
§3.2]. They say nothing about any individual $N$: the exceptional set of
§3.2 could a priori contain every $N$ in a thin subsequence of density
$(\log x)^{-A}$, and $E(x)<x^{0.72}$ still permits $\approx x^{0.72}$
exceptions to Goldbach itself [PROVED logical gap]. Pointwise,
$\mathscr L(N)\le(1-\eta)R(N)$ for any fixed $\eta>0$ and all large even
$N$ is [OPEN] and Goldbach-strength (§0). The obstruction is parity:
Type-I/sieve data at any level of distribution $\theta\le1$ admit a
parity-twisted extremal sequence with $\mathscr L/R=+1$, capping any
sieve-only lower bound at $R/W\ge A$ with $A\le2C_2\ln2=0.9152$
[PROVED for the method class, `separation-attempt.md`]. Elliott–
Halberstam ($\theta\to1$) would give $0.9152$ versus upper bound
$1.3203$, still unseparated [CONDITIONAL arithmetic]; GRH gives
$\theta=1/2$ for this sequence and no gain [PROVED assessment].
$\mathscr L$ is not a Chowla correlation (fixed shift, averaged over
$n$); it is a reflection correlation at fixed sum $N$ with a negative
main term, and Chowla machinery (Matomäki–Radziwiłł–Tao and successors)
buys cancellation only by averaging over shifts, scales, or $N$ itself
[PROVED assessment, `liouville-dispersion.md` §A]. Closing the gap
requires a pointwise parity-sensitive input — equivalently a bound
$\mathscr L(N)\le(1-\eta)R(N)$ at a single $N$ — which no current
theorem, conditional or otherwise, supplies [OPEN].

## 5. Ledger

| Claim | Label |
|---|---|
| $R=G+S$, $\mathscr L=S-G$, $2G=R-\mathscr L$ | PROVED (elementary + Lean) |
| Local factors for $G$ and $S$ identical; common $\mathfrak S(N)$ | PROVED arithmetic; assembly HEURISTIC |
| $\int_{1/3}^{1/2}du/(u(1-u))=\ln2$; rough semiprimes $\sim(\ln2)y/\log y$ | PROVED |
| $G/W\to C_2$, $S/W\to C_2\ln2$, $\mathscr L/W\to C_2(\ln2-1)$, $\mathscr L/R\to-0.18123$ pointwise | HEURISTIC; OPEN as theorems |
| Drift coefficients: $G$ rel. $2/L$ ($c_2=4.3551$), $S$ rel. $1.3360/L$, $\mathscr L/W$ abs. $-0.70900/L$, $\mathscr L/R$ $-0.32112/L$ | HEURISTIC model (expansion arithmetic PROVED) |
| $G/W$ integral model matches $10^8$ window to $0.03\%$; $S/W$ model $2.5\%$ high, deficit = $\pi<\mathrm{li}$ at $r$-scale | PROVED–finite |
| $\mathscr L/R\approx-0.211$ sampled at $10^8$ vs limit $-0.18123$, approached from below | PROVED–finite + HEURISTIC direction |
| $\sum_{\text{even }N\le x}\mathscr L(N)\sim(\ln2-1)x^2/(4\log^2x)$; ratio of sums $\to C_2(\ln2-1)$ | PROVED |
| Weighted $G$ variance $\ll_Ax^3/\log^Ax$; almost-all weighted asymptotic, exceptions $O_A(x/\log^Ax)$ | PROVED (1937/38; Perelli–Pintz) |
| Almost-all unweighted $G,S,\mathscr L$ near constants; mean of ratio $\mathscr L/W\to C_2(\ln2-1)$ | CONDITIONAL (standard adaptation, unwritten) |
| $E(x)\ll x^{1-\delta}$ (Montgomery–Vaughan 1975); $E(x)<x^{0.72}$ (Pintz 2018) | PROVED (literature) |
| Almost-all asymptotic with $O(x^{0.72})$ exceptions | OPEN / not established |
| Sharp first-moment error via zeta zeros (Fujii; Bhowmik–Schlage-Puchta) | CONDITIONAL on RH |
| Pointwise $\mathscr L\le(1-\eta)R$, any $\eta>0$; separation; Goldbach | OPEN |
| Sieve/Type-I data at any $\theta\le1$ proves pointwise bias | FALSE (parity ceiling $0.9152$) [PROVED obstruction] |
| EH or GRH closes pointwise separation | FALSE [CONDITIONAL arithmetic / PROVED assessment] |

## Sources

Internal: `rough-complement.md`, `separation-attempt.md`,
`liouville-dispersion.md`, `separation-averaged-compute.md` (T1–T4,
computation to $10^8$), `separation-liouville-bl1.md`.

External (verified by web search 13 Dec 2026; unrefereed 2026
exceptional-set improvements seen in search results were not relied on):
- Landau mean value; Fujii; Bhowmik–Schlage-Puchta, as surveyed in
  Goldston–Yang, *The average number of Goldbach representations* —
  https://arxiv.org/pdf/1601.06902
- Bhowmik–Halupczok, *Asymptotics of Goldbach representations*
  (variance, exceptional sets, Montgomery–Vaughan, Pintz) —
  https://arxiv.org/pdf/1809.06920
- Pintz, *A new explicit formula in the additive theory of primes with
  applications II. The exceptional set in Goldbach's problem*,
  $E(x)<x^{0.72}$ —
  https://storage.googleapis.com/arxiv-dataset/arxiv/arxiv/pdf/1804/1804.09084v2.pdf
- Perelli, *Explicit formulae for averages of Goldbach representations*
  (Brüdern–Kaczorowski–Perelli Riesz means) —
  http://www.rnta.eu/4MSRNTA/Perelli-Tonon.pdf
