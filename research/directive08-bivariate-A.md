# DYAS Directive 08 — Workstream A: bivariate Euler product audit

Date: 14 December 2026. Sources read: `parity-duality*.md`,
`mobius-bilinear.md`, `bilinear-closure.md`, `directive06*.md`,
`directive07-us2.md`. Labels: PROVED / DERIVABLE / HEURISTIC /
OPEN / FALSE / RECONSTRUCTION. **MIN, BIL-MAIN, BIL-TAIL, US2$'$,
separation and Goldbach are NOT proved. No analytic conclusion is
drawn from the algebra below.**

## Verdict

1. **There is no prior bivariate definition to audit** [PROVED
   audit]: none of the sources contains a two-variable Dirichlet
   series, an $L(s+w,\chi)^{-1}$ factor, or objects
   $Z_{z,\chi}, H_{z,\chi}$. The closest precedent is one-variable:
   $A(w)=\zeta(w)^{-1}H_z(w)$ for
   $a(b')=\mu(b')\prod_{\ell\mid b',\ell\le z}\ell/(\ell+1)$
   (`directive07-us2.md` §5), a different weight and a different $H$.
   Everything bivariate below is a new definition, labelled as such.
2. **For the literal fixed-$N$ kernel the factorisation is FALSE**
   [PROVED, §2]: the coefficient
   $\mu(b')\alpha_{1,d_1}^{(b')}\mathbf 1_{\rm prime}(N-d_1b')$ is
   not multiplicative (counterexample $N=10$, $z=2$,
   kernel-checked in Lean), so it has no Euler product, with or
   without an $H$ correction supported on $p\le z$.
3. **For the multiplicative skeleton** — $\mu(b')\chi(d_1b')$,
   $d_1$ $z$-smooth squarefree, $(d_1,b')=1$, prime/interval/$N$
   conditions deleted — the factorisation
   $F_{z,\chi}(s,w)=L(s+w,\chi)^{-1}Z_{z,\chi}(s)H_{z,\chi}(s,w)$
   is **PROVED** (§§3–5), with $H$ an explicit finite product over
   $p\le z$ correcting exactly the $(d_1,b')=1$ exclusion, uniformly
   bounded on explicit closed contours (§6), and
   $\operatorname{Res}_{w=0}F_{z,\chi}(s,w)=0$ (§7).
4. This is bookkeeping, not progress on any estimate: the deleted
   conditions are precisely where BIL-MAIN/BIL-TAIL/US2$'$ live (§8).

## 1. Exact original kernel [PROVED, prior DYAS]

$N$ even, $z=\lfloor N^{1/3}\rfloor$,
$\rho_N(m)=\mathbf 1[\text{no prime }\ell\le z\text{ divides }m]$,
$\lambda(m)=(-1)^{\Omega(m)}$,
$$
\mathscr L(N)=\sum_{p\le N/2}\rho_N(N-p)\lambda(N-p)=S(N)-G(N).
$$
Expansions $\rho_N(m)=\sum_{d\mid m,P^+(d)\le z}\mu(d)$,
$\lambda(m)=\sum_{a^2b=m}\mu(b)$, gcd collapse
$d_1=\gcd(d,b)$, $d=d_1d_2$, $b=d_1b'$,
$\mu(b)\mu(d)=\mu(b')\mu(d_2)$, summing $d_2$ exactly
(`parity-duality.md` §1, `mobius-bilinear.md` §1.1):
$$
\mathscr L(N)=\sum_{a,d_1,b'}\mu(b')\,
\alpha_{a,d_1}^{(b')}\,\mathbf 1_{\rm prime}(N-a^2d_1b'),
$$
$$
\alpha_{a,d_1}^{(b')}=\mathbf 1\bigl[d_1\ z\text{-smooth squarefree},\
(d_1,b')=1,\ P_z(a)\subseteq P(d_1b'),\
N/2\le a^2d_1b'\le N-2\bigr].
$$
The $a>1$ part groups to a prime-square sum $O(\sqrt N)$; the
archive object is the $a=1$ dyadic block
$S(B)=\sum_{B<b'\le2B}\mu(b')\sum_{d_1}\alpha_{1,d_1}^{(b')}
\mathbf 1_{\rm prime}(N-d_1b')$ with coverage vacuous
(`mobius-bilinear.md` §1.2; per-block $a>1$ deletion is false).
In the averaged architecture the prime condition is replaced by
character orthogonality and the interval by a smooth $\Phi$:
$C_d(\Phi)=\sum_{b'\le B_0}\mu(b')\sum_{d_1}\Phi(b'd_1/Y)$,
$(d_1,b')=1$, $(b'd_1,2d)=1$, $d_1$ $z$-smooth squarefree
[RECONSTRUCTION, `directive06-missionA.md` §2]. Note
$(b'd_1,2d)=1$ is exactly a principal-character twist
$\chi_0\bmod 2d$ applied to $m=d_1b'$; this motivates twisting the
whole product $d_1b'$ by $\chi$ in §3, not $b'$ alone.

Load-bearing non-multiplicative features of the literal kernel:
(i) interval $N/2\le d_1b'\le N-2$; (ii) prime complement
$N-d_1b'$; (iii) $b'\le B_0$ / dyadic $B$ in applications;
(iv) coverage $P_z(a)\subseteq P(d_1b')$ if $a>1$ is retained.
Features (i)–(ii) already kill any Euler product.

## 2. Literal kernel: factorisation FALSE [PROVED]

Attempted literal series, for fixed $N,z$ and any $\chi$:
$$
F_N(s,w)=\sum_{b',d_1}\mu(b')\alpha_{1,d_1}^{(b')}
\mathbf 1_{\rm prime}(N-d_1b')\,\chi(d_1b')\,
d_1^{-s}b'^{-(s+w)}.
$$
This is a finite Dirichlet polynomial (entire in $(s,w)$).
A factorisation $F_N=L(s+w,\chi)^{-1}Z_{z,\chi}(s)H_{z,\chi}(s,w)$
is vacuous unless the class of $H$ is fixed (otherwise
$H:=F_NL/Z$ by definition). Under the natural class — $H$ a finite
product of local corrections at $p\le z$, $H_p=1$ for $p>z$, so
that the local factor at $p>z$ is $1-\chi(p)p^{-(s+w)}$ — it is
false, because Euler-product coefficients are multiplicative
across coprime prime powers and the literal coefficient is not.

**Counterexample** [PROVED; Lean `litCoeff_not_multiplicative`].
$N=10$, $z=2$, $c(b',d_1)=\mu(b')\alpha_{1,d_1}^{(b')}
\mathbf 1_{\rm prime}(10-d_1b')$:
$c(5,1)=-1$ ($m=5$, complement $5$ prime),
$c(7,1)=-1$ ($m=7$, complement $3$ prime),
$c(35,1)=0$ ($m=35\notin[5,8]$).
Multiplicativity across the coprime pair $5,7$ would force
$c(35,1)=c(5,1)c(7,1)=+1$. Contradiction. The interval truncation
alone suffices: $c(b',1)=0$ for all $b'>N-2$, while the putative
local factor at a prime $p>\max(z,N)$, $p\nmid q$, has
$b'=p$ coefficient $-\chi(p)\ne0$. The prime condition is a second
independent obstruction: at fixed $N$, $c(p,1)$ for $p$ in the
interval is $-1$ or $0$ according as $N-p$ is prime or composite,
which no local factor at $p$ can see. Hence any bivariate Euler
product must delete (i)–(ii); what remains is the skeleton of §3,
and reinserting (i)–(ii) is the analytic problem, not algebra.

## 3. Definition: multiplicative skeleton [RECONSTRUCTION — new]

Fix an integer $z\ge1$ and a Dirichlet character $\chi\bmod q$,
$q\ge1$. Convention [load-bearing]: $L(s,\chi)$ is the
imprimitive $L$-function of $\chi$ itself,
$L(s,\chi)=\prod_p(1-\chi(p)p^{-s})^{-1}$ for $\Re s>1$, so
$\chi(p)=0$ for $p\mid q$ gives local factor $1$ at $p\mid q$.
(With the primitive $L(s,\chi^*)$ instead, primes $p\mid q$,
$p\nmid q^*$ would need correction factors at $p>z$, breaking the
finite-$H$ shape; e.g. $\chi$ principal mod $p^2$, $p>z$:
skeleton local factor $1$, $L(s,\chi^*)^{-1}$ local factor
$1-p^{-s}$.) Let $\mathcal D_z$ be the $z$-smooth squarefree
integers (a finite set). Define, for $\Re(s+w)>1$,
$$
\boxed{\;
F_{z,\chi}(s,w)=\sum_{b'\ge1}\sum_{\substack{d_1\in\mathcal D_z\\
(d_1,b')=1}}\mu(b')\chi(d_1b')\,d_1^{-s}b'^{-(s+w)}\;}
$$
i.e. $s$ is the exponent of the total mass $m=d_1b'$ and $w$ marks
$b'$ separately (the Mellin variable for a $b'$-cutoff $B_0$ or
dyadic block, if one is later imposed). Deleted relative to §1:
prime complement, interval, $b'$-cutoff, $a>1$/coverage, $N$.
Retained: $\mu(b')$ sign, unsigned $z$-smooth squarefree $d_1$,
$(d_1,b')=1$. Special case $\chi=\chi_0\bmod 2d$ recovers the
$(b'd_1,2d)=1$ condition of $C_d(\Phi)$ exactly. A general $\chi$
is a twist the original kernel does not contain; it is the shape
character orthogonality would produce, nothing more.
Define
$$
Z_{z,\chi}(s)=\prod_{p\le z}\bigl(1+\chi(p)p^{-s}\bigr)
=\sum_{d_1\in\mathcal D_z}\chi(d_1)d_1^{-s},
$$
$$
H_{z,\chi}(s,w)=\prod_{p\le z}
\left(1+\frac{\chi(p)^2p^{-(2s+w)}}
{(1-\chi(p)p^{-(s+w)})(1+\chi(p)p^{-s})}\right).
$$
$Z_{z,\chi}$ is the $d_1$-series ignoring $(d_1,b')=1$;
$L(s+w,\chi)^{-1}=\sum_{b'}\mu(b')\chi(b')b'^{-(s+w)}$ is the
$b'$-series ignoring $(d_1,b')=1$; $H$ will be exactly the
correction for the exclusion. (Twisting only $b'$ by $\chi$ would
give $Z$ independent of $\chi$; that is a different series and is
not the one audited here.)

## 4. Absolute convergence and local factors [PROVED]

**Absolute convergence.** $\sum_{d_1\in\mathcal D_z}d_1^{-\Re s}
\le\prod_{p\le z}(1+p^{-\Re s})<\infty$ for every $s\in\mathbb C$
(finite product), and $\sum_{b'}b'^{-\Re(s+w)}$ converges iff
$\Re(s+w)>1$. Hence the double sum converges absolutely, uniformly
on compacts of $\{\Re(s+w)>1\}$ ($s$ unrestricted), and
$F_{z,\chi}$ is holomorphic there. Sharpness: the $d_1=1$,
$b'=p\nmid q$ subseries is $-\sum_{p\nmid q}\chi(p)p^{-(s+w)}$,
not absolutely convergent for $\Re(s+w)\le1$.

**Euler product.** The summand is multiplicative in the pair
$(b',d_1)$: at each prime $p$, $\mu(b')\ne0$ forces
$v_p(b')\in\{0,1\}$, $d_1\in\mathcal D_z$ forces
$v_p(d_1)\in\{0,1\}$ if $p\le z$ and $=0$ if $p>z$, and
$(d_1,b')=1$ forbids $v_p(d_1)=v_p(b')=1$. Absolute convergence
justifies rearranging into the product of local sums. Writing
$x=\chi(p)p^{-s}$, $y=\chi(p)p^{-(s+w)}$:

| case | local factor of $F_{z,\chi}$ |
|---|---|
| $p>z$, $p\nmid q$ | $1-y=1-\chi(p)p^{-(s+w)}$ |
| $p>z$, $p\mid q$ | $1$ ($\chi(p)=0$ kills $b'\ni p$) |
| $p\le z$, $p\nmid q$ | $1+x-y$ (terms $(v_{d_1},v_{b'})=(0,0),(1,0),(0,1)$; $(1,1)$ excluded) |
| $p\le z$, $p\mid q$ | $1$ ($\chi(p)=0$ kills both $d_1\ni p$ and $b'\ni p$; $x=y=0$) |

Primes dividing the modulus are therefore inert in every factor:
$F$, $L^{-1}$, $Z$ ($1+\chi(p)p^{-s}=1$) and $H$ ($1+0$) all have
local factor $1$ at $p\mid q$, whether or not $p\le z$. No
exceptional factor is hidden there — under the imprimitive
convention of §3.

## 5. Factorisation [PROVED]

For $p\le z$, $(1+x)(1-y)=1+x-y-xy$, i.e. the product of the
independent $d_1$- and $b'$-local factors differs from the true
local factor by exactly the excluded $(1,1)$ term $xy$
(Lean: `local_coprime_correction`). Hence, where denominators are
nonzero,
$$
1+x-y=(1-y)(1+x)\left(1+\frac{xy}{(1-y)(1+x)}\right),
\qquad xy=\chi(p)^2p^{-(2s+w)}
$$
(Lean: `local_factorisation`, `prod_local_factorisation`).
Multiplying over $p$ and using §4, for $\Re(s+w)>1$ and
$\Re s>0$ (so $|x|<1$ or $x=0$, and $1+x\ne0$, $1-y\ne0$):
$$
\boxed{\;F_{z,\chi}(s,w)=L(s+w,\chi)^{-1}\,Z_{z,\chi}(s)\,
H_{z,\chi}(s,w)\;}
$$
with $H$ as in §3. Remarks on domains, all [PROVED] from the
explicit formulas: $Z_{z,\chi}$ is entire (finite product), its
zeros lie on $\Re s=0$; $H_{z,\chi}$ is a finite product,
holomorphic for $\Re s>0$ and $\Re(s+w)>0$ (a denominator zero
forces $|\chi(p)p^{-s}|=1$ or $|\chi(p)p^{-(s+w)}|=1$);
$L(\cdot,\chi)^{-1}$ is meromorphic on $\mathbb C$ with poles at
the zeros of $L(\cdot,\chi)$ and, for $\chi$ principal, a zero at
$s+w=1$. The identity therefore continues $F_{z,\chi}$
meromorphically to $\{\Re s>0\}$ (poles only from
$L(s+w,\chi)^{-1}$). At zeros of $Z_{z,\chi}$ ($\Re s=0$) the
displayed product is $0\cdot\infty$ and must be read as the
combined finite product $\prod_{p\le z}(1+x-y)/(1-y)$; the
factorisation as three separate factors is asserted only where
each factor is defined, in particular on $\Re s>0$,
$\Re(s+w)>0$ minus $L$-zeros. For $z<2$: $Z=H=1$,
$F_{z,\chi}=L(s+w,\chi)^{-1}$.

## 6. Uniform bounds for $H$ on explicit closed contours [PROVED]

$H$ is the only factor bounded here. No bound for
$L(s+w,\chi)^{-1}$ is claimed (that needs zero-free regions and
$L$-bounds, standard but not proved or used here), and
$Z_{z,\chi}$ is **not** uniform in $z$: on $\Re s=\sigma$,
$|Z_{z,\chi}(s)|\le\prod_{p\le z}(1+p^{-\sigma})$, e.g.
$Z_{z,\chi_0}(1)\asymp_q\log z$ for fixed $q$ [DERIVABLE, Mertens]. Uniformity of
$H$ must not be misread as uniformity of $F$.

**Theorem.** Let $\sigma=\Re s\ge15/16$ (any $\Im s$),
$|w|\le1/16$ (closed disc). Then, uniformly in $z$, $q$, $\chi$,
$\Im s$, $\Im w$:
$$
|H_{z,\chi}(s,w)|\le118.
$$
On the wider closed region $\sigma\ge7/8$, $|w|\le1/16$:
$|H_{z,\chi}(s,w)|\le696$.

*Proof.* For $p\le z$, $p\nmid q$ (else $H_p=1$):
$H_p=1+xy/((1-y)(1+x))$ with $|x|=p^{-\sigma}$,
$|y|=p^{-(\sigma+\Re w)}$. On the first region
$\sigma+\Re w\ge7/8$, so $|1+x|,|1-y|\ge1-2^{-7/8}=0.4547\ldots$
and $|xy|=p^{-(2\sigma+\Re w)}\le p^{-29/16}$. Hence
$|H_p-1|\le(1-2^{-7/8})^{-2}p^{-29/16}$ and, using
$|1+u|\le e^{|u|}$ and
$\sum_p p^{-29/16}\le\sum_{n\ge2}n^{-29/16}
\le2^{-29/16}+\int_2^\infty t^{-29/16}dt=0.9855\ldots$,
$|H|\le\exp(4.838\times0.9855)\le e^{4.77}\le118$.
The wider region is identical with $2\sigma+\Re w\ge27/16$,
denominator bound $1-2^{-13/16}$, giving $\le696$. $\square$

By Cauchy's estimate on the $w$-disc, on $\sigma\ge15/16$,
$|w|\le1/32$: $|\partial_w H_{z,\chi}(s,w)|\le32\times118=3776$,
same uniformity [PROVED]. No lower bound for $|H|$ is claimed;
the numerator $1+x-y$ is not shown bounded away from $0$ on these
contours. Initial Perron-type contours with absolute convergence
need $\Re(s+w)>1$, e.g. $\sigma\ge9/8$, $|w|\le1/16$, where the
bound above also applies; shifting $s$ left to $\sigma=15/16$
crosses the domain where $L(s+w,\chi)^{-1}$ may have poles
($L$-zeros), which the $H$-bound does not control.

## 7. The point $w=0$: value, residue, derivative [PROVED]

At $w=0$, $y=x$ and every $p\le z$ local factor collapses:
$1+x-x=1$ (the grouping identity $1+x-x=1$ of the dualisation;
Lean: `w_zero_local`, `prod_w_zero`), while
$H_p(s,0)=1/(1-x^2)=1/(1-\chi(p)^2p^{-2s})$
(Lean: `hFactor_w_zero`). For $\Re s>1$:
$$
F_{z,\chi}(s,0)=\prod_{p>z}\bigl(1-\chi(p)p^{-s}\bigr)
=L(s,\chi)^{-1}\prod_{p\le z}\bigl(1-\chi(p)p^{-s}\bigr)^{-1}.
$$
**Residue.** $F_{z,\chi}(s,\cdot)$ is holomorphic at $w=0$
(for $\Re s>1$ by §4; by continuation for $\Re s>0$,
$L(s,\chi)\ne0$). Hence
$$
\operatorname{Res}_{w=0}F_{z,\chi}(s,w)=0.
$$
There is no pole at $w=0$ to extract a main term from; anyone
claiming a $w=0$ residue for this kernel is using a different
kernel or an integrand with an explicit Mellin kernel factor.
For such integrands [PROVED, $\Re s>1$]:
$\operatorname{Res}_{w=0}F_{z,\chi}(s,w)/w=F_{z,\chi}(s,0)$ above,
and $\operatorname{Res}_{w=0}F_{z,\chi}(s,w)/w^2
=\partial_wF_{z,\chi}(s,0)$ with
$$
\frac{\partial_wF_{z,\chi}(s,0)}{F_{z,\chi}(s,0)}
=\sum_{p>z}\frac{\chi(p)\log p\;p^{-s}}{1-\chi(p)p^{-s}}
+\sum_{p\le z}\chi(p)\log p\;p^{-s}
=-\frac{L'(s,\chi)}{L(s,\chi)}
-\sum_{p\le z}\frac{\chi(p)^2\log p\;p^{-2s}}{1-\chi(p)p^{-s}}.
$$
Principal case at $s=1$: $F_{z,\chi_0}(1,0)=0$ (zero of
$L(1+w,\chi_0)^{-1}$ in $w$), and
$$
\partial_wF_{z,\chi_0}(1,0)=
\frac{\prod_{p\le z,\,p\nmid q}(1-1/p)^{-1}}
{\prod_{p\mid q}(1-1/p)},
$$
since $\frac{d}{dw}L(1+w,\chi_0)^{-1}|_{w=0}
=\prod_{p\mid q}(1-1/p)^{-1}$ and
$Z_{z,\chi_0}(1)H_{z,\chi_0}(1,0)
=\prod_{p\le z,p\nmid q}(1-1/p)^{-1}$. For $q=1$ this is
$\prod_{p\le z}(1-1/p)^{-1}\sim e^\gamma\log z$ [DERIVABLE,
Mertens] — the $\log z$ that the saddle/Dickman mechanism of
US2$'$ later converts into $\rho(u)$-densities; the factorisation
itself performs no such conversion. Nonprincipal $\chi$:
$F_{z,\chi}(1,0)=L(1,\chi)^{-1}\prod_{p\le z}(1-\chi(p)/p)^{-1}$,
nonzero iff $L(1,\chi)\ne0$ [known theorem, not proved here].

## 8. What this does not do [audit]

| Deleted in §3 | Cost of reinsertion | Status |
|---|---|---|
| $\mathbf 1_{\rm prime}(N-d_1b')$ | character orthogonality + prime sums in APs (Siegel–Walfisz range) or fixed-$N$ reflection correlation | AVG: DERIVABLE modulo US2$'$; fixed $N$: BIL-MAIN/BIL-TAIL OPEN |
| interval / $\Phi(b'd_1/Y)$ | Mellin inversion in $s$; saddle $\sigma_Q=1-\xi(u)/\log z$, $Z_{z,\chi}$ large there | US2$'$ DERIVABLE, not executed |
| $b'\le B_0$, dyadic $B$ | Mellin inversion in $w$; $\operatorname{Res}_{w=0}=0$, main term from $\partial_w$ / pole cancellation as in $A(w)=\zeta(w)^{-1}H_z(w)$, $A(1)=0$ | coefficient-class lemma DERIVABLE (`directive07-us2.md` §5) |
| $a>1$, coverage | prime-square grouping $O(\sqrt N)$ total, false per block | PROVED total; per-block OPEN shape |
| $L(s+w,\chi)^{-1}$ control | zero-free region, bounds near $\Re(s+w)=1$ | not claimed here |

The factorisation is exact algebra for a kernel with the hard
conditions removed. $H$ bounded uniformly says only that the
$(d_1,b')=1$ exclusion is a convergent correction
($H_p=1+O(p^{-2\sigma-\Re w})$); it says nothing about
cancellation in $\sum_{b'}\mu(b')$ against primes, nothing about
the saddle expansion of the $d_1$-sum, and nothing at fixed $N$.
Quoting $F_{z,\chi}=L^{-1}ZH$ as evidence for BIL-MAIN, AVG-MAIN
or MIN would be CIRCULAR if unlabelled: the main term, when it
exists, comes from the $w$-derivative/pole-cancellation and the
$s$-saddle, i.e. from analysis the factorisation does not supply.

## 9. Lean deliverable

New module `research/lean/DyasResearch/BivariateAudit.lean`
(namespace `DyasBivariateAudit`, imported by the library root;
core Lean 4.36, no Mathlib). Formalised, finite algebra only:
`local_coprime_correction` ($(1+x)(1-y)+xy=1+x-y$),
`local_factorisation` ($1+x-y=(1-y)(1+x)H_p$),
`modulus_prime_local` ($x=y=0$), `w_zero_local`,
`hFactor_w_zero` ($H_p(s,0)=1/(1-x^2)$),
`prod_local_factorisation` and `prod_w_zero` (finite products
over a list of primes $p\le z$), and the literal-kernel
counterexample `litCoeff_values` /
`litCoeff_not_multiplicative` at $N=10$, $z=2$ using the existing
`alphaCoeff`/`mu`/`isPrimeB`. Not formalised: absolute
convergence, infinite Euler product, $H$-bounds, residues —
those are the text proofs of §§4–7. Build: `lake build` clean,
40 jobs, no `sorry`/`admit`/`native_decide`; headline axioms only
`propext`/`Classical.choice`/`Quot.sound`
(`litCoeff_not_multiplicative`: `propext` only).

## 10. Ledger

| Claim | Label |
|---|---|
| Prior bivariate definition in sources | NONE — PROVED audit |
| Original kernel reconstruction (§1) | PROVED (prior DYAS) |
| Literal fixed-$N$ factorisation, natural $H$ class | FALSE — counterexample §2, Lean-checked |
| Factorisation with unrestricted $H$ | VACUOUS (definition of $H$) |
| Skeleton definition $F_{z,\chi}$, $Z$, $H$ (§3) | RECONSTRUCTION — new, imprimitive convention load-bearing |
| Absolute convergence $\Re(s+w)>1$, local factors incl. $p\mid q$ | PROVED |
| $F_{z,\chi}=L(s+w,\chi)^{-1}Z_{z,\chi}H_{z,\chi}$ on $\Re s>0$ | PROVED |
| $|H|\le118$ on $\sigma\ge15/16$, $|w|\le1/16$, uniform $z,q,\chi$ | PROVED |
| Bound for $L(s+w,\chi)^{-1}$ / uniformity of $Z$ in $z$ | NOT CLAIMED / FALSE for $Z$ |
| $\operatorname{Res}_{w=0}F_{z,\chi}=0$; $F(s,0)$, $\partial_wF(s,0)$ formulas | PROVED ($\Re s>1$; continuation as stated) |
| Any consequence for US2$'$, AVG-MAIN, BIL-MAIN/TAIL, MIN, Goldbach | NONE — all remain as in Directive 07 |
