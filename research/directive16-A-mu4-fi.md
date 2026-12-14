# DYAS Directive 16, fragment A — Route 2 ($\mu_4^+$ / majorant) and Route 3 (FI axiom (B))

Internal, 14 Dec 2026. Inputs: `fourth-moment-exhausted.md` ll.13–29,
48–56, 78–90; `fourth-moment-exhausted-theory.md` §§1–6;
`parity-duality-audit.md` l.191, ll.357–392 (gate), l.179 (FI row);
`parity-duality-transformations.md` Stage 4. Notation as before:
$N$ even, $z_N=\lfloor N^{1/3}\rfloor$, $\rho_N(m)=1$ iff no prime
$\ell\le z_N$ divides $m$,
$\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S-G$,
$W(N)=\frac{N}{\log^2N}\prod_{\text{odd }\ell\mid N}\frac{\ell-1}{\ell-2}$,
$f=\mathscr L/W$, $f_0=C_2(\ln2-1)=-0.2025725\ldots$,
$\kappa=C_2(1+\ln2)=1.1177511\ldots$ [PROVED definitions;
$f_0,\kappa$ HEURISTIC pointwise limits]. MIN:
$\mathscr L(N)\le-cW(N)$ for all large even $N$, some fixed $c>0$
[OPEN]. **MIN NOT proved. Goldbach NOT proved. No manufactured
theorem below: every route ends at its exact obstruction.**

## 0. Verdicts up front

**Route 2** ($\mu_4^+(f_0)=o(1/M)$): valid exclusion implication
[PROVED], weakest sufficient centring [PROVED], statement OPEN and
strictly stronger than MIN [PROVED]. Two-sided version about $f_0$
HEURISTICALLY FALSE (drift). Sign-definite/Fejér/Jackson/polynomial
majorant push: **does not improve proof requirements; it restates
them, with a quantifiable smoothness–sharpness trade** [PROVED
majorant lemma + MODEL/HEURISTIC falsification of fixed-degree
forms, §2]. Exact obstruction unchanged: relative $o(1/X)$
quadruple prime–Liouville correlation cancellation after centring,
signs intact [PROVED scale, OPEN estimate].

**Route 3** (FI axiom (B)): correct parity-breaking shape
[PROVED lit. as hypothesis], proved only for thin polynomial
sequences ($a^2+b^4$ and kin) [PROVED lit.]. Calibrated to the
prime-complement sequence it is OPEN and stronger than MIN in the
form that would close MIN; calibrated to the rough-complement
sequence it is HEURISTICALLY FALSE (parity bias is built into that
sequence) [§3]. Literal FI theorem conclusion ($G$ asymptotic)
alone does **not** give MIN — a calibration correction to the
shorthand in prior DYAS files [PROVED accounting, §3.3]. Exact
obstruction: $\mu(mn)$-cancellation against
$\mathbf 1_{N-mn\text{ prime}}$ at fixed $N$, summed absolutely
over $m$, with no algebraic structure to prove it from.

Gate (both routes, audit ll.357–392): any successful proof must
use an input **false on the twist** $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=+0.9152$ [PROVED abstract countermodel]. Both routes
pass the gate *as statements* (their hypotheses are false on the
twist, §2.6/§3.5) and fail it *as proofs* (no known input proves
them). That is the whole content of "not obviously twist-blocked"
(audit l.191) for $\mu_4$, and of "(B) fails for the Selberg
extremal" for FI.

---

## 1. Route 2 restated exactly

Dyadic window $I=\{N\text{ even}:x<N\le2x\}$, $M=|I|\sim x/2$
[PROVED definitions]. One-sided moment about the HL limit:
$$\mu_4^+(f_0)=M^{-1}\sum_{N\in I}\bigl((f(N)-f_0)_+\bigr)^4
\qquad\text{[PROVED definition].}$$

- **Implication** [PROVED]: for fixed $0<c<|f_0|$,
  $\delta:=|f_0|-c>0$, $f(N)>-c\Rightarrow f(N)-f_0>\delta$, so
  $\#\{N\in I:f(N)>-c\}\le M\mu_4^+(f_0)/\delta^4$. Hence
  $\mu_4^+(f_0)=o(1/M)$ on every dyadic window $\Rightarrow$ MIN,
  any $c<0.2025725$, **no mean input used**. Threshold $o(1/M)$ is
  sharp for exclusion from $\mu_4^+$ alone (one spike saturates
  Markov) [PROVED].
- **Weakest sufficient** [PROVED]: dyadic-mean centring (A) needs
  additionally $\bar f_I\le-m<0$ [DERIVABLE mean] and is strictly
  stronger as a statement (downward spikes are invisible to (B),
  fatal to (A)/(C); explicit countermodels in theory file §3.2).
  Phase centring (C-emp) likewise stronger. One-sided beats
  two-sided within every centring [PROVED].
- **Strictly stronger than MIN** [PROVED]:
  $\mu_4^+=o(1/M)\Rightarrow\sup_I(f-f_0)_+=o(1)$, uniform
  convergence with margin; MIN + mean + boundedness implies no
  $\mu_4$ bound [PROVED model]. Advantage is purely formal: an
  averaged correlation quantity *might* admit technology a sup
  bound does not [assessment].
- **Two-sided about $f_0$ is the wrong target** [HEURISTIC false]:
  $\mu_4^{f_0}\ge(\bar f_I-f_0)^4$ [PROVED, Jensen] and heuristic
  drift $\bar f_I-f_0\sim-0.70900/\log x$ gives
  $\mu_4^{f_0}\gtrsim0.25/\log^4x\gg1/x$. The drift is *below*
  $f_0$, which is exactly why the one-sided moment is viable
  (heuristically super-Gaussian small; empirically $0$ in compute
  blocks to $10^9$, max sampled $f=-0.2375$ [PROVED-finite]) and
  every two-sided/fixed-centre polynomial form is not (§2.3).
  **No two-sided drift argument may be used anywhere below.**
- **Provable today** [DERIVABLE]: $\mu_4^+\ll_A(\log X)^{-A}$,
  giving $O_A(X(\log X)^{-A}\delta^{-4})$ exceptions — almost-all
  MIN, wrong quantifier. Conventional power saving $X^{-\delta}$,
  $\delta<1$, permits $\asymp X^{1-\delta}$ exceptions [PROVED
  arithmetic]. Gap to $o(1/M)$ is a full power of $X$.

### 1.1 Centred correlation expansion; where the signs live

$a_p(N)=\rho_N(N-p)\lambda(N-p)\in\{-1,0,+1\}$, $\mathscr L=\sum_pa_p$
[PROVED]. Block-parity sign rule [PROVED]: a block of equal indices
of even size contributes $\rho_N(m)\ge0$ (sign erased); odd size
contributes $\rho_N(m)\lambda(m)$ (sign preserved). Exact per-$N$
configurations [PROVED]:
$T_4=R$; $T_{3+1}=4(\mathscr L^2-R)$; $T_{2+2}=3(R^2-R)$;
$T_{2+1+1}=6(R-2)(\mathscr L^2-R)$;
$T_{1+1+1+1}=\mathscr L^4-6\mathscr L^2R+3R^2+8\mathscr L^2-6R$.
Summed over $N$ with $h_i=p_1-p_i$, $m=N-p_1$ [PROVED identities]:

- distinct: $\sum_{h_2,h_3,h_4}\sum_{p,p-h_i\text{ prime}}
  \sum_m\prod_{i=1}^4[\rho\lambda](m+h_i)$ — four-point Liouville
  correlation $\times$ prime quadruplet, shifts $\asymp x$
  [PROVED identification, OPEN pointwise];
- $2{+}1{+}1$: $\sum_{h,k}\sum_{p,p-h,p-k\text{ prime}}\sum_m
  \rho(m)[\rho\lambda](m+h)[\rho\lambda](m+k)$ — even block
  $\rho\ge0$, two odd blocks $\rho\lambda$ [PROVED identification];
- $3{+}1$: $[\rho\lambda](m)[\rho\lambda](m+h)$ $\times$ prime
  pair; $2{+}2$: $\rho(m)\rho(m+h)\ge0$, no sign survives
  [PROVED].

Centring $(\mathscr L-mW)^4$, $m\approx f_0$, binomial
$1,-4,6,-4,1$ [PROVED]: $W^4$ level distinct leading $f_0^4W^4$
cancels against centring, residual needed $o(W^4/x)$ per $N$ on
average = **relative $o(1/x)$ accuracy in the distinct correlation
sum** [PROVED scale]; $W^3$ level $T_{211}$ leading
$+6\kappa f_0^2W^3$ cancels distinct subleading, residual relative
$o(1/\log^2x)$ [PROVED scale]; $W^2$ and below automatic
[PROVED]. Evaluating distinct $+$ $2{+}1{+}1$ to this accuracy is
*equivalent to* the centred $\mu_4=o(1/x)$ bound itself [PROVED],
hence strictly stronger than MIN. $\mu_4^+(f_0)$ itself has **no**
index expansion: $((f-f_0)_+)^4$ is not a polynomial [PROVED];
every expansion proof proves a stronger centred statement.

**Absolute values are fatal, quantified** [PROVED bounds; ratios
from HEURISTIC signed sizes]: distinct absolute mass
$R(R-1)(R-2)(R-3)\approx\kappa^4W^4\approx1.561W^4$ vs signed
$f_0^4W^4\approx0.001684W^4$: destruction factor $\approx928$ at
$W^4$ level, $\asymp W^2$ against target. $2{+}1{+}1$: absolute
$\approx6R^3\approx8.38W^3$ vs signed $0.275W^3$: factor
$\approx30$ at $W^3$, $\asymp W$ against target. Shift-side
absolute values (averaged Chowla form) destroy the signed
singular-series main term whose cancellation against centring is
the mechanism, and averaged Chowla/HL relative accuracy $o(1)$ or
$O(\log\log X/\log X)$ is a factor $\asymp X$ short of $o(1/X)$
even assuming Chowla/HL at usual strength [PROVED scale; OPEN
estimate]. **Any majorant expansion must therefore keep the
$\rho$ (even) vs $\rho\lambda$ (odd) signs intact through the
centring cancellation; a kernel that is nonnegative in some dual
variable does not make these correlation terms nonnegative**
[PROVED identification, §2.5].

---

## 2. The majorant push, hardest form

Target set $\mathcal E_c=\{N\in I:f(N)>-c\}$. A majorant is
$\Phi\ge\mathbf1_{(-c,\infty)}$, $\Phi\ge0$ on the proved range
$|f|\le B$ ($B=2.6406+o(1)$ [PROVED, prior DYAS]), giving
$\#\mathcal E_c\le\sum_I\Phi(f(N))$ [PROVED]. Exclusion needs
$\sum_I\Phi(f(N))=o(1)$, i.e. average $o(1/M)=o(1/x)$.

### 2.1 The optimal majorant is $\mu_4^+$ itself; sharp majorants restate MIN

$\Phi_+(t)=((t-f_0)_+/\delta)^4$ satisfies $\Phi_+\ge\mathbf1_{t>-c}$
[PROVED] and $\sum_I\Phi_+=M\mu_4^+(f_0)/\delta^4$: Route 2 is
already a majorant argument, with the one-sided quartic as kernel.

**Majorant lemma** [PROVED]: if additionally
$\Phi\le\mathbf1_{t>-c-\eta}+\varepsilon$ on $[-B,B]$ with
$\varepsilon M=o(1)$, then $\sum_I\Phi(f(N))=o(1)$ iff
$\#\{f>-c-\eta\}=0$ eventually (up to the $\eta$-margin). I.e. any
majorant sharp enough to be small on the good set has sum
equivalent to exception-exclusion with slightly larger margin.
Sharpness does not create an estimate; it deletes the smoothing
that made expansion conceivable. The indicator itself
($\Phi=\mathbf1_{t>-c}$) is the extreme: sum $=\#\mathcal E_c$,
MIN restated verbatim [PROVED logic].

### 2.2 Sign-definite polynomial majorants: quartic is minimal order, and centred

$\Phi_4(t)=((t-f_0)/\delta)^4=\bigl(((t-f_0)/\delta)^2\bigr)^2\ge\Phi_+$
is the sign-definite (square-of-square) polynomial majorant
[PROVED]. Its sum is $M\mu_4^{f_0}/\delta^4$, HEURISTICALLY FALSE
at $o(1)$ scale by drift (§1): $\sum_I\Phi_4\gtrsim
M(0.709/\log x)^4/\delta^4\gg1$ [HEURISTIC; Jensen step PROVED].
Centring at the empirical mean,
$\Phi_A(t)=((t-\bar f_I)/\delta_A)^4$, $\delta_A=m-c$ given
$\bar f_I\le-m$, escapes drift and is exactly centring (A):
heuristic sum $\sim Mx^{-4/3}=x^{-1/3}=o(1)$ (sawtooth phase floor
[HEURISTIC]) but proof $=$ centred $\mu_4=o(1/x)$ $=$ relative
$o(1/x)$ quadruple correlations (§1.1) [PROVED equivalence].
Quadratic sign-definite $\Phi_2(t)=((t-f_0)/\delta)^2$: average
$\sim(\text{drift}^2+\text{var})/\delta^2\sim1/\log^2x\gg1/x$
[HEURISTIC]. Higher centred powers $((f-\bar f_I)/\delta)^{2j}$,
$j>2$: truth easier, expansion is $2j$-point correlations needing
the same relative $o(1/x)$ cancellation at $W^{2j}$ level
[PROVED scale]. Quartic is the minimal correlation order.
One-sided quadratic $((f-f_0)_+/\delta)^2$ also implies MIN if
$o(1/M)$ [PROVED implication] but is a *stronger* statement than
$\mu_4^+$ at that threshold and equally non-polynomial [PROVED
comparison]. **One-sidedness, not degree, is the essential
feature; polynomials cannot supply it at fixed degree:**

**Fixed-degree falsification** [MODEL/HEURISTIC]: let $P$ be a
fixed polynomial, $P\ge0$ on $[-B,B]$, $P\ge1$ on $(-c,B]$. Under
the drift–fluctuation model $f=f_0-0.709/\log x+\xi$,
$\operatorname{sd}(\xi)\asymp\log x/\sqrt x$ [HEURISTIC], either
$P(f_0)>0$ and $\mathbb E P(f)\to P(f_0)>0$, or $P(f_0)=0$ with
even multiplicity $2j\ge2$ (nonnegativity) and
$\mathbb E P(f)\sim a(0.709/\log x)^{2j}\gg1/x$ for every fixed
$j$. No fixed-degree polynomial majorant centred at a fixed point
can have sum $o(1)$. The drift $1/\log x$ beats every fixed power
against $1/x$. Escapes are exactly: data-dependent centre
($\bar f_I$, route A), non-polynomial one-sided kernel ($\Phi_+$),
or degree growing with $x$ (§2.4).

### 2.3 Fejér kernel majorant: exact kernel, exact tail, degree $\gg x$

Periodise with period $2L$, $L>B$. Fejér kernel [PROVED identity]
$$F_D(\theta)=\frac1D\Bigl(\frac{\sin(D\theta/2)}{\sin(\theta/2)}\Bigr)^2
=\sum_{|k|<D}\Bigl(1-\frac{|k|}{D}\Bigr)e^{ik\theta}\ge0,$$
$K_D(u)=\frac1{2L}F_D(\pi u/L)$, $\int_{-L}^{L}K_D=1$.
Smoothed-step majorant with transition shift $\eta\in(0,\delta)$:
$\Phi_{D,\eta}(t)=\int_{-c-\eta}^{L}K_D(t-s)\,ds$ rescaled.
Tail [PROVED]: $\sin(\theta/2)\ge\theta/\pi$ gives
$K_D(u)\le L/(2Du^2)$ for $|u|\le L$, so
$\int_{|u|\ge r}K_D\le L/(Dr)$. Hence for $t>-c$,
$\Phi_{D,\eta}(t)\ge1-L/(D\eta)$ (rescale by $(1-L/(D\eta))^{-1}$,
$O(1)$ iff $D\gg L/\eta$), but at the typical point
$\Phi_{D,\eta}(f_0)\le L/(2D(\delta-\eta))$ up to rescaling.
Average $o(1/x)$ forces $\Phi$ at typical $f$ to be $o(1/x)$,
i.e. **$D\gg x$** [PROVED arithmetic from the tail bound; matching
lower tail $\asymp1/(D\delta)$ on a positive proportion of the
kernel mass makes this necessary, not an artefact of the bound].
Expansion $\Phi_{D,\eta}(f)=\sum_{|k|<D}(1-|k|/D)\hat\Phi_k
e^{i\pi kf/L}$ is then a trigonometric polynomial of degree
$\gg x$ in $f=\mathscr L/W$: exponential generating function,
all-order correlations, frequencies $k$ up to $\gg x$ oscillating
against $f$-fluctuations of size $\log x/\sqrt x$. No truncation,
no correlation content gained. **Fejér: FALSIFIED as improvement**
(tail $1/D$ too heavy by a full power of $x$).

Jackson kernel $J_D\propto K_{D/2}^2$ normalised [PROVED
construction]: tail $J_D(u)\ll L^3/(D^3u^4)$, integrated tail
$\ll L^3/(D^3\eta^3)$, forcing **$D\gg x^{1/3}$** for $o(1/x)$ at
$f_0$ [PROVED scale]. Still degree $x^{1/3}$ in $f$: correlations
of order $x^{1/3}$, coefficient cancellation uncontrolled.
**Jackson: FALSIFIED as improvement.** Beurling–Selberg extremal
majorants [PROVED lit.]: bandlimited (exponential type $\tau$)
majorant of $\operatorname{sgn}$ with optimal $L^1$ error
$1/\tau$ (scaled); pointwise tail at distance $\delta$ is
$O(1/(\tau\delta)^2)$ at best in that class, forcing
$\tau\gg\sqrt x$ here. Optimality in $L^1(\mathbb R)$ is the wrong
norm: we need pointwise smallness at $f_0$ to $o(1/x)$ *and*
expandability, and bandlimitation on $\mathbb R$ buys neither at
usable degree. Literature role of Beurling–Selberg is the large
sieve / extremal problems in Fourier analysis, where $L^1$ error
$O(1/\tau)$ is the currency — here the currency is $o(1/x)$
pointwise, a different regime [PROVED scale comparison].

### 2.4 Growing-degree polynomial majorant: exists at $D\asymp(\log x)^2$, restates MIN

On the bounded interval with a gap, Chebyshev approximation beats
bandlimited kernels [DERIVABLE, standard Bernstein-ellipse
approximation]: analytic sigmoid
$\Psi(t)=(1+e^{-(t+c+\eta/2)/\sigma})^{-1}$,
$\sigma=\eta/(4\log x)$, satisfies $\Psi\ge1-x^{-2}$ on $[-c,B]$,
$\Psi\le x^{-2}$ on $[-B,-c-\eta]$ [PROVED arithmetic]; poles at
distance $\pi\sigma$ from $\mathbb R$ give polynomial $P_D$,
$D\gg(\log x)^2/\eta$, with $\|P_D-\Psi\|_{[-B,B]}\le x^{-2}$
[DERIVABLE]. Rescaled $P_D$ is a majorant, $\le O(x^{-2})$ on the
good set, $\ge1/2$ on $[-c-\eta/2,B]$. By the majorant lemma
(§2.1) $\sum_IP_D(f(N))=o(1)$ **iff** no $f>-c-\eta/2$ eventually:
MIN with margin $c+\eta/2$, restated [PROVED]. Expansion side:
monomial/Chebyshev coefficients of $P_D$ have norm
$\exp(O(D))=x^{O(\log x)}$; $\sum_IP_D(f(N))$ written in moments
$\sum_Nf(N)^k$, $k\le D\asymp(\log x)^2$, requires cancellation
among huge coefficients reproducing $P_D(f_0)=O(x^{-2})$ to
$o(1/x)$ average — termwise, individual moment deviations
$\mathbb E T_k(f)-T_k(f_0)\approx T_k'(f_0)\cdot\text{drift}$ are
$\gg1/x$ and only cancel in the signed sum over $k$, which is the
original majorant sum. Correlations of order up to $(\log x)^2$
at relative accuracy beyond $o(1/x)$. **Verdict: REDUCED to MIN
with margin; proof requirements strictly worse than $\mu_4^+$.**

### 2.5 Sign-definite kernels in $N$ or in $p$: dilution and fluctuation floors

Kernel in shift variable: $\Phi(N)=\sum_hK(h)\psi(f(N+h))$,
$K\ge0$, $\sum K=1$ [PROVED model]: single-spike sequence
$f(N_0)=0$, $f=f_0$ elsewhere gives $\Phi(N_0)\approx
K(0)\psi(0)+(1-K(0))\psi(f_0)$; majorising
$\mathbf1_{f(N_0)>-c}=1$ forces $K(0)\approx1$, i.e. no smoothing.
Fejér averaging over $N$ dilutes exactly the exceptional $N$ it
must detect. **FALSIFIED** [PROVED counterexample model; consistent
with prior smoothing-in-$N$ unsmoothing cost $\log N$].
Sign-definite quadratic form in $a_p$,
$(\sum_pw_pa_p-\mu_wW)^2/(\delta_wW)^2$ with weights $w_p\ge0$:
average $\asymp\operatorname{Var}/W^2\asymp\log^2x/x\gg1/x$
[HEURISTIC fluctuation scale; PROVED that quadratic order cannot
beat $\mu_2$ scale]. Quartic weighted form: 4-point correlations
with weights; absolute-loss factor becomes
$\kappa_w^4/f_{0,w}^4$ in place of $928$ — weights depending on
$m$-size can move this constant, weights depending on $\Omega(m)$
would be parity itself [PROVED identification]. Constant-factor
gain at most; exponent and $o(1/X)$ relative accuracy unchanged.
**No improvement** [assessment on PROVED scales].

Positivity warning [PROVED identification]: Fejér coefficients
$(1-|k|/D)\ge0$ and $K_D\ge0$ are positivity in the dual variable
$\theta$; Selberg-sieve square weights are positivity in the
sieve variable. Neither implies positivity, or even sign control,
of the correlation terms $[\rho\lambda](m+h_1)\cdots
[\rho\lambda](m+h_4)$ after centring, where the $928\times$/$30\times$
absolute losses live. Conflating the two positivities is the
majorant analogue of taking absolute values in §1.1.

### 2.6 Gate test, Route 2

Twist $f'\equiv+0.9152$ (constant model): every majorant above has
$\Phi(f')\ge1$, $\sum_I\Phi(f')\ge M\gg1$; $\mu_4^+(f_0)$ on the
twist is $(0.9152+0.20257)^4\asymp1.56$, not $o(1/M)$ [PROVED
arithmetic]. So the *statement* $\mu_4^+=o(1/M)$ is false on the
twist and any proof must use a twist-false input — precisely the
signed quadruple correlations (odd blocks $\rho\lambda$ vs even
$\rho$) at relative $o(1/X)$ [PROVED gate logic, audit
ll.369–372]. Type-I inputs, satisfied by the twist, cannot prove
it [PROVED for abstract class]. Route 2 is therefore
non-circular as a target and empty as a proof: the majorant
reformulation neither supplies nor weakens the twist-false input.

### 2.7 Route 2 ledger

| claim | verdict |
|---|---|
| $\mu_4^+(f_0)=o(1/M)\Rightarrow$ MIN, weakest centring, no mean input | PROVED |
| $\mu_4^+=o(1/M)$ itself; any power saving | OPEN; strictly stronger than MIN [PROVED] |
| two-sided $\mu_4^{f_0}=o(1/M)$ | HEURISTICALLY FALSE (drift; Jensen PROVED) |
| centred correlation evaluation $\Leftrightarrow$ centred $\mu_4$ bound; relative $o(1/X)$ at $W^4$, $o(1/\log^2x)$ at $W^3$ | PROVED equivalence/scale; estimate OPEN |
| absolute-value bounds on distinct / $2{+}1{+}1$ | PROVED incapable ($928\times$ / $30\times$ destruction) |
| provable $\mu_4^+\ll_A(\log X)^{-A}$ | DERIVABLE; almost-all only, wrong quantifier |
| fixed-degree polynomial majorant, fixed centre | FALSIFIED [MODEL/HEURISTIC drift] |
| Fejér majorant | FALSIFIED as improvement: degree $\gg x$ [PROVED tail] |
| Jackson majorant | FALSIFIED as improvement: degree $\gg x^{1/3}$ [PROVED tail] |
| Beurling–Selberg bandlimited majorant | PROVED lit. optimal in $L^1$; wrong norm, $\tau\gg\sqrt x$ [PROVED scale] |
| growing-degree Chebyshev majorant $D\asymp(\log x)^2$ | REDUCED to MIN with margin [PROVED lemma]; expansion worse |
| shift-kernel (Fejér in $N$) majorant | FALSIFIED [PROVED spike model] |
| weighted sign-definite quartic | constant-factor only; same obstruction [assessment] |

**Exact obstruction, Route 2:** relative $o(1/X)$ evaluation of
centred quadruple prime–Liouville correlations
$\prod[\rho\lambda](m+h_i)$ (and $2{+}1{+}1$ at relative
$o(1/\log^2x)$), signs intact, uniform dyadic, one-sided.
Majorant/kernel language moves this obstruction between
sharpness, degree, and coefficient cancellation; it does not
reduce it.

---

## 3. Route 3: Friedlander–Iwaniec axiom (B), calibrated

### 3.1 The literature statement

FI asymptotic sieve [PROVED lit., Friedlander–Iwaniec, *Annals*
148 (1998) 1041–1065, arXiv:math/9811186]: nonnegative sequence
$a_n$, $A(x)=\sum_{n\le x}a_n$, $A_d(x)=\sum_{d\mid n\le x}a_n
=g(d)A(x)+r_d(x)$, target $\sum_{n\le x}a_n\Lambda(n)$. Axiom (R):
$\sum_{d\le D}\mu^2(d)|r_d(t)|\le A(x)(\log x)^{-C}$ for all
$t\le x$ (their $C$ a large absolute exponent), originally
$x^{2/3}<D<x$ (R1). Axiom (B):
$$\sum_m\Bigl|\sum_{N_0<n\le2N_0,\,mn\le x}\gamma(n)\mu(mn)a_{mn}\Bigr|
\le A(x)(\log x)^{-C},\qquad
\gamma(n)=\sum_{d\mid n,\,d\le C_0}\mu(d),$$
for $\Delta^{-1}\sqrt D<N_0<\delta^{-1}\sqrt x$, all
$1\le C_0\le x/D$ [PROVED lit. statement]. Conclusion:
$\sum_{p\le x}a_p\log p=HA(x)(1+O(\log\delta/\log\Delta))$
[PROVED lit.]. Cancellation in (B) comes from $\mu(mn)$ signs
inside the $n$-sum; absolute value only afterwards over $m$
[PROVED lit. identification]. Selberg extremal
$a_n=(1+\lambda(n))/2$ satisfies (R) with $D=x^{1-\varepsilon}$
and fails (B) [PROVED lit.] — the literature form of the twist
gate. (B) is **proved only where the sequence has algebraic
structure**: $a_n=\#\{(a,b):a^2+b^4=n\}$ (FI, via $\mathbb Z[i]$
norms, quadratic characters, spectral bilinear estimates)
[PROVED lit.]; later kin: $a^2+b^4$ with $b$ prime
(Heath-Brown–Li), binary quadratic forms $f(m,\ell^2)$ (Xiao)
[REPORTED lit.]. In every proved case (R) is lattice/congruence
counting of a polynomial sequence (deterministic, high level) and
(B) reduces to exponential sums over the parametrising variables.
**Thin polynomial sequences only** — no proved case where $a_n$
is itself defined by primality.

### 3.2 Calibration A: prime-complement sequence

$a_m^{(N)}=\mathbf1_{N-m\text{ prime}}$, $m\in[N/2,N)$ (smooth
cutoff variant immaterial) [PROVED definition].
$A(N)=\pi(N/2)+O(1)\sim N/(2\log N)$ [PROVED, PNT].
$\sum_ma_m\Lambda(m)\approx(\log N)G(N)$, heuristic main
$C_2s(N)N/\log N$, so $H\approx2C_2s(N)$ [HEURISTIC main;
$g$-assembly DERIVABLE]: $g(\ell)=1/(\ell-1)$ for odd
$\ell\nmid N$, $g(\ell)=0$ for $\ell\mid N$ or $\ell=2$
($m=N-p$ odd, $p\equiv N\pmod\ell$ impossible if $\ell\mid N$,
$p>\ell$) [PROVED local densities].
$A_d=\#\{p\le N/2:p\equiv N\pmod d\}$ [PROVED identity].

- **(R) at level $\theta=1/2$** [DERIVABLE]: Bombieri–Vinogradov
  controls $\sum_{d\le N^{1/2}/(\log N)^B}\max_{(a,d)=1}
  |\pi(N/2;d,a)-\text{main}|\ll N/(\log N)^A$; here $a=N\bmod d$,
  coprime case direct, $(d,N)>1$ case $A_d$ negligible against
  $g(d)=0$ main. So (R) with $D=N^{1/2}/(\log N)^B$ is provable
  up to routine adaptation. Price: (B) range widens to
  $N_0\gtrsim\Delta^{-1}N^{1/4}$ (with $\Delta=N^\eta$,
  $N_0>N^{1/4-\eta}$) in the generalised level/bilinear trade-off
  [CONDITIONAL adaptation of FI proof, not the verbatim (R1)
  theorem — flagged].
- **(R) verbatim at $D>N^{2/3}$** [OPEN; HEURISTICALLY FALSE]:
  $A_d$ for prime $d\asymp N^{2/3}$ has heuristic mean
  $\asymp N^{1/3}/\log N$ and Poisson fluctuation
  $\asymp N^{1/6}/\sqrt{\log N}$; summed absolute fluctuation over
  $\asymp D/\log D$ such $d$ is $\asymp N^{5/6}/\log^{3/2}N\gg
  A(N)(\log N)^{-C}$ [HEURISTIC model]. Unlike $a^2+b^4$, where
  $A_d$ is a lattice count with small deterministic error, here
  $A_d$ is primes in an AP and fluctuates. GRH per-$d$ error
  $O(\sqrt N\log N)$ summed over $D=N^{2/3}$ is useless
  [PROVED arithmetic]. Transplanting (R1) verbatim is therefore
  not available; the $\theta=1/2$ trade-off above is the honest
  calibration.
- **(B) for $a^{(N)}$** [OPEN]: inner sum
  $\sum_{n\sim N_0}\gamma(n)\mu(mn)\mathbf1_{N-mn\text{ prime}}$,
  summed absolutely over $m$, $N_0\in(N^{1/4-\eta},N^{1/2}/\delta)$,
  bound $A(N)(\log N)^{-C}\asymp N/(\log N)^{C+1}$. Heuristically
  true with power saving (random $\mu$ signs: inner
  $\approx\sqrt{N/(m\log N)}$, total $\approx
  N/\sqrt{N_0\log N}$ [HEURISTIC]), but it is $\mu$-cancellation
  against the prime indicator of the linear form $N-mn$ at fixed
  $N$, uniformly in $m$ up to $N^{3/4}$, in reflection form.
  No parametrisation, no Gaussian-integer norm, no character
  structure: the sequence is defined by the primality one is
  trying to detect in the complement. Averaged versions
  (Möbius over shifted primes averaged over shift, Lichtman-type)
  are PROVED lit. at wrong quantifier (average over $h$/$N$;
  here $N$ is the target, residue $a=N$ grows) [PROVED
  identification].

### 3.3 What (B) would and would not give — calibration correction

Literal FI conclusion for calibration A is a Goldbach asymptotic
$G(N)\sim C_2W(N)$ [CONDITIONAL on (R)$_{\theta=1/2}$+(B) adapted].
**That alone does not imply MIN** [PROVED accounting]: MIN needs
$G-S\ge cW$; provable $S\le R\le2.6406W$ [PROVED], switching
$S\le3.1507W$ (BV) / $1.5753W$ (EH) [PROVED/CONDITIONAL prior
DYAS], all $\gg C_2W=0.6602W$. Prior DYAS shorthand "FI(B) would
give MIN any $c<0.20257$" is correct only for the stronger
deployment: (B)-strength bilinear input inside the Harman/Buchstab
decomposition of $\mathscr L$ itself, evaluating *all* bands
including the semiprime band $S$ (equivalently $G$ and $R$, or
$\mathscr L$ directly), at fixed $N$ and all dyadic scales
[CONDITIONAL implication, prior DYAS]. That deployment is
stronger than MIN (it gives $\mathscr L/W\to f_0$). Citing literal
FI(B) $\Rightarrow$ MIN without the all-bands clause overstates
the implication; citing (B) for $a^{(N)}$ as known is CIRCULAR
(audit ll.373–377).

### 3.4 Calibration B: rough-complement sequence — (B) heuristically false

$a_m^{\text{rough}}=\rho_N(m)\mathbf1_{N-m\text{ prime}}$,
$A=R\sim\kappa W$ [HEURISTIC], $\sum a_m\Lambda(m)/\log N\approx G$,
formal $H=G/R\approx C_2/\kappa=0.5906$ [HEURISTIC]. This sequence
is already parity-biased: support $\Omega(m)\le2$,
$\sum_m\mu(m)a_m^{\text{rough}}=\mathscr L+O(\sqrt N)\sim
f_0W$, ratio to $A$ is $f_0/\kappa=-0.181$, not $o(1)$
[HEURISTIC main; identity PROVED]. $\mu$-orthogonality, the
content (B) encodes, fails by design. Concretely at
$m,n\asymp\sqrt N$: $mn$ rough forces $mn$ semiprime with
$\mu(mn)=+1$ (squarefree case), $\gamma(n)=1$ for prime
$n>C_0$, inner sum $=\#\{n\text{ prime}\sim N_0:N-mn\text{ prime}\}
\ge0$ with **no sign cancellation available** [PROVED sign
identification]; summed over prime $m\asymp\sqrt N$ heuristic
total $\asymp N/\log^3N$, ratio to $A\asymp N/\log^2N$ is
$\asymp1/\log N$, failing (B)'s $(\log N)^{-C}$, $C\ge2$, by a
log factor and the large-$C$ form by far more [HEURISTIC size].
(R) also degenerates: $A_d=0$ exactly for $1<d\le z_N$
($d\mid m$, $\rho_N(m)=1$ incompatible) [PROVED], i.e. $g$
vanishes on the initial segment — the sequence is pre-sieved and
outside FI's intended class. **Rough calibration: FALSIFIED
[HEURISTIC] / structurally inapplicable [PROVED identification].**
The rough restriction must *emerge* from Buchstab decomposition
of calibration A, not be baked into $a_m$.

### 3.5 Gate test, Route 3

Twist $G'=0$, $S'=0.9152W$: calibration-A sequence twisted by
$(1+\lambda(m))/2$ on complements kills prime complements,
doubles semiprime ones; (R) survives [PROVED lit. Selberg
extremal], (B) fails — inner sums acquire the positive main term
of §3.4 type [PROVED lit. for extremal; DYAS twist identification
DERIVABLE]. So (B) is exactly a twist-false input, as the gate
requires (audit ll.369–372), and exactly the input with no proof
for $a^{(N)}$. Assuming it unlabelled $=$ CIRCULAR; labelling it
$=$ CONDITIONAL, stronger than MIN in all-bands form [PROVED
accounting].

### 3.6 Route 3 ledger

| claim | verdict |
|---|---|
| FI (R)+(B) $\Rightarrow$ prime asymptotic in sequence | PROVED lit. |
| (B) proved for $a^2+b^4$ (+ kin) | PROVED lit. / REPORTED lit. extensions; thin polynomial only |
| Selberg $(1+\lambda)/2$ satisfies (R), fails (B) | PROVED lit. |
| calibration A: $A(N),g,H$ | PROVED / DERIVABLE; main HEURISTIC |
| (R) for $a^{(N)}$ at $D=N^{1/2}/(\log N)^B$ | DERIVABLE (BV) |
| (R) verbatim $D>N^{2/3}$ for $a^{(N)}$ | OPEN; HEURISTICALLY FALSE (AP fluctuation) |
| (B) for $a^{(N)}$, $N_0>N^{1/4-\eta}$, fixed $N$ | OPEN; heuristically true with power saving |
| literal FI conclusion $\Rightarrow$ MIN | FALSE as stated ($G$ asymp. alone; $S$ uncontrolled) [PROVED accounting] |
| (B)-strength all-bands Harman input $\Rightarrow$ MIN any $c<0.20257$ | CONDITIONAL; stronger than MIN |
| rough calibration (B) | HEURISTICALLY FALSE (positive main term, ratio $1/\log N$); $\mu$-orthogonality false by $-0.181$ ratio |
| averaged Möbius-shifted-prime cancellation | PROVED lit.; wrong quantifier |

**Exact obstruction, Route 3:** $\sum_m\bigl|\sum_{n\sim N_0}
\gamma(n)\mu(mn)\mathbf1_{N-mn\text{ prime}}\bigr|
\ll N(\log N)^{-C-1}$ at fixed even $N$, $N_0$ down to
$N^{1/4-\eta}$, inside all Buchstab bands. Thin-polynomial proofs
of (B) use algebraic parametrisation (Gaussian integers,
characters, Weil/spectral bounds) that the prime-complement
sequence does not possess; its (B) is prime–Möbius correlation in
reflection form, the parity-sensitive content itself.

---

## 4. Combined statement

Routes 2 and 3 are the two genuinely live, non-circular
directions named in audit ll.45–48 ($\mu_4$ power saving; FI(B)),
and this fragment's push confirms both diagnoses with no
improvement found:

- Route 2 majorant/kernel reformulations are **equivalent or
  worse**: sharp majorant $=$ MIN restated [PROVED]; smooth
  majorant falsified by drift/fluctuation at fixed degree
  [MODEL] and by kernel tails at growing degree (Fejér $D\gg x$,
  Jackson $D\gg x^{1/3}$ [PROVED]); optimal polynomial majorant
  $D\asymp(\log x)^2$ restates MIN with margin and worsens the
  expansion [PROVED lemma]. Obstruction: relative $o(1/X)$
  centred quadruple correlations, $\rho$ vs $\rho\lambda$ signs
  intact, $928\times$/$30\times$ absolute losses avoided.
- Route 3 is **correct shape, unproved input, calibration-sensitive**:
  prime-complement (B) OPEN (with (R) only at BV level, widening
  the (B) range); rough-complement (B) HEURISTICALLY FALSE;
  literal FI conclusion insufficient for MIN without all-bands
  deployment [PROVED accounting]. Obstruction: fixed-$N$
  $\mu(mn)$-cancellation against $\mathbf1_{N-mn\text{ prime}}$,
  proved in literature only for thin polynomial sequences with
  algebraic structure absent here.

Both hypotheses are false on the twist $G'=0$, $S'=0.9152W$
[gate passed as statements]; neither has a known proof input
[gate failed as proofs]. MIN, $\mu_4^+=o(1/M)$, FI(B) for
$a^{(N)}$, and Goldbach remain OPEN. No theorem manufactured.

## Sources

Internal: `fourth-moment-exhausted.md`,
`fourth-moment-exhausted-theory.md`, `parity-duality-audit.md`,
`parity-duality-transformations.md`, `minimum-theorem.md`,
`mobius-bilinear.md` (all DYAS, 13 Dec 2026).
External: Friedlander–Iwaniec, *Asymptotic sieve for primes*,
Annals 148 (1998), https://arxiv.org/pdf/math/9811186 ;
Friedlander–Iwaniec, primes $a^2+b^4$, PNAS 94 (1997),
https://www.pnas.org/doi/10.1073/pnas.94.4.1054?cookieSet=1 ;
Beurling–Selberg extremal majorants (survey),
https://mlerma54.github.io/papers/appl_of_ef.pdf .
