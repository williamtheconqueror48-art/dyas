# DYAS Directive 16, fragment B — U3 cube-correlation experiment

Internal, 14 Dec 2026. Companion script `directive16-B_u3_compute.py`,
data `directive16-B-u3-data.json` (exact integer numerators, null replicates,
seed 20261214; full run 225 s on 4 cores). Labels: PROVED / COMPUTED /
HEURISTIC / OPEN / FALSE. **MIN and Goldbach are not proved here. No
manufactured constant.**

## 0. Verdict: the U3 lead moves (blind at the tested scale)

The degeneracy-pruned cube correlation — the part of the Gowers U3 norm
that is not diagonal/sparsity artefact — **does not distinguish the prime
indicator from the mass-matched parity twist** at anything near the
$\Theta(1/\log N)$ scale, on either the interval sequences or the Goldbach
supports themselves:

- Interval, two largest scales: relative difference
  $\rho_3=+0.340\%$ ($N=65536$), $-0.124\%$ ($N=131072$);
  $(\log N)\,\Delta U_3^* = +0.00250,\ -0.00091$, against
  $(\log N)U_3^*(P)\approx0.74$. Null (parity-label shuffle) sd of
  $\rho_3$ is $0.90\%$ at $N=65536$ [COMPUTED].
- Goldbach supports, largest scale $N=1048576$: $\rho_3=-0.406\%$,
  with label-shuffle null sd $1.79\%$ at $N=262144$ [COMPUTED].
- The **full** U3 norm does separate ($-4.68\%$ at $N=131072$), but the
  separation is reproduced almost exactly by shuffling parity labels on
  the rough support (null mean $-11.31\%$ vs observed $-11.18\%$ at
  $N=32768$; null mean $-6.35\%$ vs observed $-5.73\%$ at $N=65536$):
  it is the sparsity/amplitude degeneracy of the twist support, not
  parity information [COMPUTED]. As an input it fails the gate in
  substance: it is equally true of a random relabelling.
- Type-I control is exact: divisor sums of prime vs twist agree exactly
  for $1<d\le z$ and at $d=1$ by construction [PROVED, §1.3]. Pruned U2
  differs by $\le0.15\%$ at the two largest scales [COMPUTED], as the
  local-factor calculation predicts exactly ($\beta_\ell^{(2)}=1$ for
  every $\ell$) [PROVED, §3].

By the decision rule stated in §2 (before the results), this is the
**blind branch: if invariant close, lead moves.** A proof input consisting
solely of a U3 norm / cube correlation of these sequences, at precision
$o(1/\log N)$ in the root (relative $o(1)$), cannot separate the true
world from the gate countermodel $G'=0$, $S'=0.9152W$,
$\mathscr L'/W=+0.9152$. What is *not* ruled out is listed in §6.3 —
in particular a U3-*dual* correlation against a specified nilsequence,
which would be a different input and would have to be shown false on
the twist on its own.

## 1. Exact definitions

### 1.1 Sequences and the twist

$N$ even (powers of 2 below, so $W(N)=N/\log^2N$), $z=\lfloor N^{1/3}\rfloor$,
$I=[N/2,\,N-2]$, $\rho(m)=\mathbf 1[P^-(m)>z]$, embedded in the cyclic
group $\mathbb Z_M$, $M=2N$, zero outside $I$. On $I$, $\rho(m)=1$ implies
$\Omega(m)\in\{1,2\}$ [PROVED, rough-complement identity], so with
$\lambda$ the Liouville function:

$$P(m)=\rho(m)\tfrac{1-\lambda(m)}2=\mathbf 1_I(m)\mathbf 1[m\text{ prime}],\qquad
T(m)=\rho(m)\tfrac{1+\lambda(m)}2=\mathbf 1_I(m)\mathbf 1[m\text{ rough semiprime}],$$
$$R(m)=\rho(m)\mathbf 1_I(m)=P(m)+T(m),\qquad
f_\lambda(m)=\rho(m)\lambda(m)\mathbf 1_I(m)=T(m)-P(m).$$

The parity twist is $\rho\mapsto\rho(1+\lambda)=2T$: it kills the prime
part and doubles the semiprime part. In Goldbach correlation
($p=N-m\le N/2$ prime) this is exactly the gate countermodel
$G'=0$, $S'=2S\to0.9152W$ [HEURISTIC limit $2C_2\ln2=0.9152$;
COMPUTED $2S/W=0.975$ at $N=1048576$, finite-$\log$ correction upward,
§5.3]. Two mass-matched versions are tested, so that no separation can
come from total mass alone:

$$Q=\alpha T,\quad \alpha=\frac{\sum P}{\sum T}\quad(\text{same mass as }P);
\qquad \text{gate}=\gamma T,\quad \gamma=\frac{\sum R}{\sum T}=1+\alpha
\quad(\text{same mass as }R).$$

$\alpha$ computed: $1.937,1.840,1.789,1.626,1.663$ at
$N=8192,\dots,131072$ (heuristic limit
$\frac{1/2}{(\ln2)/2}=1.443$; convergence is slow and non-monotone in
$z$) [COMPUTED/HEURISTIC].

Goldbach supports (the literal $\mathbf 1_{N-p\text{ prime}}$ object,
$m=N-p$):

$$G_{\rm sup}(m)=\mathbf 1_I(m)\mathbf 1[m\text{ prime}]\mathbf 1[N-m\text{ prime}],\qquad
S_{\rm sup}(m)=\mathbf 1_I(m)T(m)\mathbf 1[N-m\text{ prime}],$$
tested as $G_{\rm sup}$ vs $\alpha_G S_{\rm sup}$,
$\alpha_G=G/S$ ($G=\sum G_{\rm sup}$, $S=\sum S_{\rm sup}$, $L=G+S$).

Densities in $\mathbb Z_M$: $\delta_P=\sum P/M\sim\frac1{4\log N}$
[HEURISTIC; COMPUTED $\delta_P=0.02177$ at $N=131072$],
$\delta_Q=\delta_P$ exactly, $\delta_{G_{\rm sup}}\sim
\frac{C_2}{2\log^2N}$ [HEURISTIC]. Hence a root-scale separation
$\Theta(1/\log N)$ for the interval pair is exactly a relative
separation $\Theta(1)$; $o(1/\log N)$ is relative $o(1)$. For the
Goldbach pair the same statement holds with $\log^2N$.

### 1.2 Statistics

For real $f$ on $\mathbb Z_M$, the Gowers norms
$\|f\|_{U^k}^{2^k}=\mathbb E_{x,h_1,\dots,h_k}\prod_{\varepsilon\in\{0,1\}^k}
f(x+\varepsilon\cdot h)$. Writing
$\mathcal P_f(a,b)=\sum_x f(x)f(x+a)f(x+b)f(x+a+b)$ (parallelogram count)
and $c_f(h)=\sum_x f(x+h)f(x)$:

$$\|f\|_{U^3}^8=M^{-4}\sum_{a,b}\mathcal P_f(a,b)^2,\qquad
\|f\|_{U^2}^4=M^{-3}\sum_h c_f(h)^2 \qquad\text{[PROVED, expanding the square].}$$

The full $U^3$ norm of a sparse indicator is dominated at computable
$N$ by degenerate cubes ($a=0$, $b=0$, $c=0$, …): the degeneracy part of
$F_3:=\|f\|_{U^3}^8/\delta^8$ is of order $1/(M\delta^4)$ [HEURISTIC
scaling], and $M\delta_P^4\approx0.06$ even at $N=131072$. The primary
statistic therefore prunes the main degeneracies:

$$C_3^*(f)=M^{-4}\!\!\sum_{\substack{a\notin\{0,M/2\}\\ b\notin\{0,\pm a,M/2\}}}
\bigl[\mathcal P_f(a,b)^2-D_f(a,b)\bigr],\qquad
D_f(a,b)=\sum_x\prod_{\text{vertices}}f(\cdot)^2,$$

i.e. the cube average over $x,a,b,c$ with $a,c\ne0$, $a\ne M/2$,
$b\notin\{0,\pm a,M/2\}$ ($c$ is the third difference; subtracting
$D_f$ removes exactly $c=0$). Retained collisions ($c=\pm a,\pm b,a\pm b$)
are heuristically relative $O(1/(M\delta^2))\approx0.8\%$ in $C_3^*$,
$0.1\%$ in the root, at $N=131072$, and are present identically in the
null [HEURISTIC]. $U_3^*(f)=C_3^*(f)^{1/8}$ (signed root if negative),
$F_3^*=C_3^*/\delta^8$, ratio $U_3^*/\delta=(F_3^*)^{1/8}$ — invariant
under the scalings $\alpha,\gamma,\alpha_G$, so prime-vs-twist comparison
is a comparison of ratios. Pruned U2:
$U_2^*(f)=\bigl(M^{-3}\sum_{h\ne0}c_f(h)^2\bigr)^{1/4}$.

Primary endpoint $\rho_3(N)=
\bigl(U_3^*(P)-U_3^*(Q)\bigr)/U_3^*(P)$; secondary $\rho_3^G$ for the
Goldbach pair; controls $\rho_2$, $\rho_3^{\rm full}$, $R$ vs gate,
$f_\lambda$, Type-I divisor sums, residue-class distributions.

### 1.3 Matched local densities [PROVED exact parts]

- **Type-I.** For $1<d\le z$: $\sum_{d\mid m}P(m)=\sum_{d\mid m}Q(m)=0$
  exactly (a prime $m\in I$ has no divisor in $(1,z]$; a rough
  semiprime has no prime factor $\le z$, hence no divisor $d\le z$,
  $d>1$). At $d=1$ masses match by construction of $\alpha$. Same for
  $R$ vs gate. So Type-I data to level $z$ are *identical*, not merely
  close. First separation is at the first prime $d>z$ (§5.4).
- **Residues.** For $\ell\le z$, $P,T,R$ are all supported on units mod
  $\ell$. Computed RMS relative deviation from uniform over unit
  classes at $N=131072$, $\ell=13$: $P$ $1.72\%$, $Q$ $1.74\%$, $R$
  $0.65\%$; smaller for $\ell\le11$ [COMPUTED, §5.4]. The twist's local
  densities match the prime's as well as finite-$N$ equidistribution
  allows; no residue-class rescaling beyond the single mass constant
  $\alpha$ is applied (a per-class matching would only shrink any
  residual difference further).

## 2. Decision rule (stated before the results)

This is a decision rule for this dataset, recorded here ahead of the
results section and in the script docstring; it is not claimed as a
time-stamped pre-registration.

- **Distinguishes / lead survives:** $|\rho_3|\ge5\%$ at the two largest
  interval scales, same sign, $>5$ null sd under parity-label shuffle,
  and $|\rho_3^G|\ge5\%$ at the largest Goldbach scale. ($5\%$ relative
  $\approx(\log N)\Delta U_3^*\approx0.037$: a $\Theta(1/\log N)$
  separation, not $o(1/\log N)$.)
- **Blind / lead moves:** $|\rho_3|\le2\%$ at the two largest interval
  scales, within $3$ null sd, and $|\rho_3^G|\le2\%$ at the largest
  Goldbach scale.
- Otherwise inconclusive. Finite-$N$ blindness does not prove
  relative $o(1)$; it moves the lead, per the commission.

## 3. Why blindness is the heuristic prediction

Cube local factor at a prime $\ell$ for the 8 forms $x+\varepsilon\cdot h$:
$\beta_\ell=\Pr(\text{all forms}\not\equiv0\bmod\ell)/(1-1/\ell)^8$,
computed exactly by inclusion–exclusion over the $2^8$ subsets
(rank of the form system mod $\ell$) [COMPUTED]:

| $\ell$ | 2 | 3 | 5 | 7 | 11 | 13 | 17 | 23 | 47 |
|---|---|---|---|---|---|---|---|---|---|
| $\beta_\ell$ | 16 | 2.5313 | 1.2207 | 1.0635 | 1.0132 | 1.0075 | 1.0031 | 1.0012 | 1.00013 |

$\prod_{\ell\le1000}\beta_\ell=54.144$. The signed count of rank-2
subsets is $a_2=28$, so the $\ell^{-2}$ coefficient of $\beta_\ell-1$,
namely $a_2-28$, is **exactly 0**: $\beta_\ell=1+O(\ell^{-3})$
[PROVED by the subset enumeration in the script]. Hence the tail
$\prod_{\ell>z}\beta_\ell$ is already $1.00052$ at $z=50$ and $1.00011$
at $z=101$ [COMPUTED] — a $0.007\%$ effect in the root.

For $\ell\le z$ the twist has *the same* local condition as the prime
(all cube vertices units mod $\ell$, §1.3), so it inherits the same
$\beta_\ell$ [HEURISTIC: semiprime equidistribution over unit classes,
supported by §5.4]. The prime's remaining local factors $\ell>z$
contribute the tail above. Prediction: $F_3^*(P)/F_3^*(Q)\to1$ with
local-factor discrepancy $\lesssim0.1\%$ in $C_3^*$ at these $z$, the
common value $F_3^*\approx4530$ being interval-geometry $\times$
$\prod\beta_\ell\approx54.1$ (geometry factor $\approx84$, common to
$P,Q,R$ and the null, cancelling in ratios) [HEURISTIC].

U2 is blinder still: for the pair forms $x,x+h$,
$\Pr(\text{both}\not\equiv0)=(1-1/\ell)^2$ exactly, so
$\beta_\ell^{(2)}=1$ for every $\ell$ [PROVED]. Pruned U2 sees only
geometry: ratio $\approx1.574$ for every sequence tested [COMPUTED].

Goldbach supports: for $\ell\le z$, $G_{\rm sup}$ vertices satisfy
$m_i\not\equiv0,N\pmod\ell$ (both $m_i$ and $N-m_i$ prime $>\ell$, up to
the single exception $N-m_i=\ell$), and $S_{\rm sup}$ vertices satisfy
the same two exclusions ($m_i$ rough, $N-m_i$ prime) [PROVED local
conditions]. Same local factors, same predicted blindness, at the much
larger common ratio $U_3^*/\delta\approx5.30$ [HEURISTIC/COMPUTED].

## 4. Computation and error model

Exact integer numerators $\sum\mathcal P^2$, pruned sum, $\sum c(h)^2$
via the embedded C counter (derivative/parallelogram method of §1.2,
$P(-a,b)=P(a,b)$ halving, OpenMP integer reduction — order-independent).
Supports are odd; positions map $m\mapsto(m-1)/2$, $\mathbb Z_{2N}\to
\mathbb Z_N$, preserving every numerator exactly. Self-test: brute-force
agreement at $N=128$ for $P,T,f_\lambda$ including the transform
[COMPUTED]. Raw numerators are in the JSON; every ratio below is
recomputable from them.

**Null model.** Parity-label shuffle: random subset of the rough support
$R$ of size $\sum P$ (prime analogue) vs scaled complement (twist
analogue); for Goldbach, shuffle on $L=G_{\rm sup}\cup S_{\rm sup}$
support. This preserves interval, rough support, masses, support sizes
and amplitudes, destroying only the prime/semiprime arrangement. The
null sd is a reference distribution for $\rho_3$ under "labels carry no
cube information", not a sampling error on deterministic counts.
Replicates: interval $24$ at $N=32768$, $6$ at $N=65536$; Goldbach $12$
at $N=262144$; $\lambda$ sign shuffle $6$ at $N=16384$.

## 5. Results

### 5.1 Interval pair $P$ vs $Q=\alpha T$ [COMPUTED]

| $N$ | $z$ | $\sum P$ | $\sum T$ | $\alpha$ | $U_3^*/\delta$ $P$ | $Q$ | $\rho_3$ | $(\log N)\Delta U_3^*$ | $\rho_2$ | $\rho_3^{\rm full}$ |
|---|---|---|---|---|---|---|---|---|---|---|
| 8192 | 20 | 463 | 239 | 1.937 | 2.8438 | 2.7850 | $+2.07\%$ | $+0.01496$ | $+0.05\%$ | $-21.34\%$ |
| 16384 | 25 | 872 | 474 | 1.840 | 2.8421 | 2.8373 | $+0.17\%$ | $+0.00125$ | $-0.45\%$ | $-15.65\%$ |
| 32768 | 32 | 1612 | 901 | 1.789 | 2.8594 | 2.8475 | $+0.42\%$ | $+0.00303$ | $-0.10\%$ | $-11.18\%$ |
| 65536 | 40 | 3030 | 1864 | 1.626 | 2.8644 | 2.8547 | $+0.34\%$ | $+0.00250$ | $+0.03\%$ | $-5.73\%$ |
| 131072 | 50 | 5708 | 3432 | 1.663 | 2.8638 | 2.8674 | $-0.12\%$ | $-0.00091$ | $-0.15\%$ | $-4.68\%$ |

$\rho_3$ changes sign, stays $\le0.42\%$ from $N=16384$ on, and
$(\log N)\Delta U_3^*$ is two orders below $(\log N)U_3^*(P)\approx0.74$:
the separation, if any, is $o(1/\log N)$ at every tested scale, not
$\Theta(1/\log N)$. $F_3^*$: $P$ $4525$, $Q$ $4570$ at $N=131072$.

### 5.2 Rough vs gate, and $\lambda$ [COMPUTED]

$R$ vs gate $\gamma T$: $\rho_3=+2.34\%,+0.72\%,+0.61\%,+0.39\%$ at
$N=8192,\dots,65536$ ($R$ ratio $2.8660$, gate $2.8547$ at $65536$) —
the gate sequence's cube correlation matches the true rough sequence
to the same accuracy. $f_\lambda=T-P$: signed $U_3^*$ root
$-0.0304,+0.0374,+0.0311,+0.0268$ and $\|f_\lambda\|_{U^2}$
$0.0254,0.0218,0.0188,0.0156$ at $N=8192,\dots,65536$, against
$\delta_R\approx0.041$–$0.037$. Its $C_3^*$ is accounted for by the
mean-sign bias $\mu=(\sum T-\sum P)/\sum R$ alone:
$C_3^*(f_\lambda)/(\mu^8C_3^*(R))=-0.14,1.80,1.01,1.48$, and at
$N=16384$ the sign-shuffle null gives $C_3^*=(3.13\pm0.75)\times10^{-12}$
vs observed $3.79\times10^{-12}$ ($0.9$ sd). The cube sees *how many*
of each parity, not *where* they sit.

### 5.3 Goldbach pair $G_{\rm sup}$ vs $\alpha_G S_{\rm sup}$ [COMPUTED]

| $N$ | $G$ | $S$ | $G/W$ | $S/W$ | $2S/W$ (gate) | $U_3^*/\delta$ $G$ | $S$ | $\rho_3^G$ | $\rho_2^G$ |
|---|---|---|---|---|---|---|---|---|---|
| 65536 | 435 | 275 | 0.816 | 0.516 | 1.032 | 5.2065 | 5.2609 | $-1.04\%$ | $-1.66\%$ |
| 131072 | 749 | 446 | 0.794 | 0.473 | 0.945 | 5.2615 | 5.2550 | $+0.12\%$ | $-0.79\%$ |
| 262144 | 1314 | 827 | 0.780 | 0.491 | 0.982 | 5.3030 | 5.2545 | $+0.92\%$ | $+0.04\%$ |
| 524288 | 2367 | 1413 | 0.783 | 0.467 | 0.935 | 5.2927 | 5.3127 | $-0.38\%$ | $-0.61\%$ |
| 1048576 | 4239 | 2660 | 0.777 | 0.488 | 0.975 | 5.3001 | 5.3217 | $-0.41\%$ | $-0.39\%$ |

Heuristic limits $G/W\to0.660$, $S/W\to0.458$, gate $2S/W\to0.9152$
[HEURISTIC]; computed values sit above by the usual finite-$\log$
correction. Even on the support that *is* $\mathbf 1_{N-p\text{ prime}}$,
cube correlation cannot tell it from its twist beyond $\sim1\%$ noise.

### 5.4 Controls [COMPUTED]

- **Nulls.** Interval $\rho_3$: mean $-0.03\%$, sd $0.91\%$, range
  $[-2.04\%,+2.26\%]$ ($N=32768$, 24 reps); mean $-0.50\%$, sd $0.90\%$
  ($N=65536$, 6 reps). Observed $+0.42\%,+0.34\%$ are $0.5$ sd, $0.4$ sd
  from the null mean. Goldbach $\rho_3^G$: mean $-0.40\%$, sd $1.79\%$
  ($N=262144$, 12 reps); observed $+0.92\%$ there, $-0.41\%$ at
  $N=1048576$. Null $\rho_2$ sd $0.44$–$0.46\%$ (interval), $0.86\%$
  (Goldbach), observed inside.
- **Full U3 is sparsity.** Null $\rho_3^{\rm full}$ mean $-11.31\%$
  (sd $0.67\%$) vs observed $-11.18\%$ at $N=32768$; null mean $-6.35\%$
  (sd $0.73\%$) vs observed $-5.73\%$ at $N=65536$; Goldbach null mean
  $-23.94\%$ (sd $0.68\%$). Degeneracy part $F_3^{\rm full}-F_3^*$ at
  $N=131072$: $P$ $316$, $Q$ $2411$ — the twist's smaller support at
  larger amplitude inflates degenerate cubes, and a random relabelling
  inflates them identically. Any argument using the full norm's
  separation is using support size, which the gate countermodel is
  free to match by construction (it does: $2T$ has the twist support).
- **Type-I.** $\max_{2\le d\le z}$ density difference $\times\log N$:
  exactly $0$ at every scale, both pairs [PROVED §1.3, COMPUTED
  confirmation]. $\max_{z<d\le10z}$: $0.033,0.023,0.019,0.015,0.012$
  at $N=8192,\dots,131072$, attained at the first prime $d>z$
  ($23,29,37,41,53$), where $P$ contributes $0$ and $T$ contributes
  semiprimes with small factor exactly $d$ — the first place Type-I
  data can see parity at all, at level $>z=N^{1/3}$, i.e. beyond the
  sieve level where the parity barrier already sits.
- **Residues.** RMS relative deviation over unit classes, $N=131072$:
  $\ell=3$: $P$ $0.35\%$, $Q$ $0.47\%$; $\ell=7$: $0.74\%,0.89\%$;
  $\ell=13$: $1.72\%,1.74\%$; $R$ uniformly smaller ($0.04$–$0.65\%$).
  Local densities are matched to equidistribution accuracy; the cube
  blindness is not a failure to match locals — it persists *because*
  locals match (§3).

## 6. Interpretation

### 6.1 Gate accounting

The gate requires an input false on $G'=0$, $S'=0.9152W$. The pruned
cube correlation is, to computed accuracy $\lesssim0.4\%$ relative
($(\log N)\Delta U_3^*\lesssim0.003$), **true on the twist**: $Q$ and
the gate sequence $\gamma T$ have the same $U_3^*/\delta$ as $P$ and
$R$, and $S_{\rm sup}$ the same as $G_{\rm sup}$. The full norm's
separation is also true of the label-shuffled null, so it certifies
nothing about primality. U2 was already known blind
($\beta_\ell^{(2)}=1$); this experiment shows U3 cube correlation is
blind for the same structural reason — matched local factors at
$\ell\le z$, tail $\prod_{\ell>z}\beta_\ell=1+O(z^{-2}\text{-ish})$
since $\beta_\ell=1+O(\ell^{-3})$ — one level up. Higher-order Fourier
in the *norm* sense does not break parity here; it re-derives the
sieve's local data in cube form.

### 6.2 Decision

Blind branch of §2 is met on both endpoints. **The U3-norm lead
moves.** Reviving it would require a sustained $\ge5\%$ relative
separation (none seen; sign changes instead), or a different statistic
altogether (§6.3).

### 6.3 What this does not rule out [OPEN]

- A U3-**dual** correlation $\langle P,\mathcal D\rangle$ against a
  specified nilsequence/quadratic phase $\mathcal D$ that correlates
  with primes but not with the twist. The norm experiment shows no
  such $\mathcal D$ is supplied by cube correlation itself; exhibiting
  one is the whole difficulty, and it must be checked against the
  gate separately.
- Correlation of $f_\lambda$ with the prime shift $m\mapsto N-m$ —
  that is $\mathscr L(N)=S-G$ itself, i.e. MIN, not a U3 input.
- $U^4$ and higher, differently weighted sequences (von Mangoldt,
  $W$-trick centred), or cube correlations with restricted difference
  ranges ($|h_i|\le H\ll N$). Each is a new statistic needing its own
  gate test; the local-factor argument of §3 suggests any statistic
  built from bounded-complexity local conditions at $\ell\le z$ will
  match on the twist for the same reason, but that is HEURISTIC, not
  proved here.
- Asymptotics: relative $o(1)$ is not proved by five scales; the
  heuristic of §3 predicts it, the computation is consistent with it,
  and the burden is now on any revival to produce a separation the
  null does not.

## 7. Ledger

| Claim | Label |
|---|---|
| $P=\rho(1-\lambda)/2$, $T=\rho(1+\lambda)/2$ on $I$; twist $=2T$, gate $G'=0$, $S'=2S$ | PROVED (definitions + rough identity) |
| $S'=0.9152W$, $G/W\to C_2$, $S/W\to C_2\ln2$ | HEURISTIC (computed $2S/W=0.975$ at $10^6$) |
| Type-I divisor sums identical for $d\le z$ (mass-matched) | PROVED |
| $\beta_\ell^{(2)}=1$ all $\ell$; $\beta_\ell=1+O(\ell^{-3})$, $a_2=28$ | PROVED (subset enumeration) |
| $\prod_{\ell\le1000}\beta_\ell=54.144$; tail at $z=50$ is $1.00052$ | COMPUTED |
| $\rho_3\le0.42\%$ in abs. value, $N=16384$–$131072$, sign-changing | COMPUTED (exact numerators) |
| $\rho_3^G=-0.41\%$ at $N=1048576$ | COMPUTED |
| Null sd $\rho_3\approx0.9\%$ interval, $1.8\%$ Goldbach; observed inside | COMPUTED (label shuffle) |
| Full-U3 separation reproduced by label shuffle (sparsity artefact) | COMPUTED |
| $F_3^*(P)/F_3^*(Q)\to1$; cube correlation asymptotically blind | HEURISTIC (§3 local factors) |
| U3 norm / cube correlation as parity-breaking input at $o(1/\log N)$ | FALSE at tested scales; lead moves |
| U3-dual / $U^4$ / restricted-difference variants break parity | OPEN, untested, own gate test required |
| MIN, separation, Goldbach | OPEN, unproved; nothing here advances them |

Reproduce: `python3 directive16-B_u3_compute.py` (full, ~4 min) or
`--quick`; writes `directive16-B-u3-data.json`.
