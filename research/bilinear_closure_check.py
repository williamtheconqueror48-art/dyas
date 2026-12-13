#!/usr/bin/env python3
"""
Numeric audit for the DYAS bilinear closure (finite check only;
Goldbach / MIN / separation are NOT proved by this).

Definitions (per task / parity-duality-dualisation.md / mobius-bilinear.md):
  N even, z = floor(N^(1/3)),
  scriptL(N) = sum_{p <= N/2 prime} rho_N(N-p) * lambda(N-p),
    rho_N(m) = 1 iff no prime <= z divides m, lambda = (-1)^Omega.
  a = 1 dual terms: mu(bp) * alpha_{1,d1}^{(bp)} * 1_prime(N - d1*bp),
    alpha = 1[d1 z-smooth squarefree, gcd(d1,bp)=1, N/2 <= d1*bp <= N-2].
  Dyadic blocks S(B) = sum_{B < bp <= 2B} (a=1 terms), B = 2^j, j >= 0,
    plus the bp = 1 term separately.
  a > 1 dual terms use the exact alpha from the dualisation note,
    including the coverage condition P_z(a) subseteq P(d1*bp)
    (primes ell <= z dividing a must divide d1*bp), with
    t = a^2*d1*bp in [N/2, N-2] and N - t prime; sign mu(bp).

Checks, for every even N with 4 <= N <= NMAX (default 2000):
  (1) gcd(d1*bp, N) = 1 is FALSE in general.  Every nonzero a=1 term
      with gcd(m, N) > 1 (m = d1*bp, q = N - m) satisfies
      gcd(m, N) = q, q prime, q | N, q <= N/2, m = N - q
      ("diagonal" terms).  Grouped by m, the diagonal contribution
      lies in {-1, 0, 1} (indeed = mu(m) if m is z-rough squarefree,
      else 0), the number of groups is <= omega(N), hence
      |total diagonal contribution| <= omega(N).
      Diagonal family N = 2p (p prime): term d1=1, bp=p, m=q=p,
      gcd = p, value mu(p) = -1, always present.
      Same gcd classification for a > 1 terms (t = a^2*d1*bp):
      gcd(t, N) > 1  =>  gcd(t, N) = q = N - t, q | N prime, q <= N/2.
  (2) scriptL = S_main + S_tail + E_square exactly, where
      S_main = (bp=1 term) + sum_{dyadic B <= sqrt(N)} S(B),
      S_tail = sum_{dyadic B > sqrt(N)} S(B),
      E_square = scriptL - (a=1 dual sum).
      E_square equals the prime-square count
        #{r prime : r > z, N/2 <= r^2 <= N-2, N - r^2 prime} >= 0,
      hence |E_square| <= sqrt(N).
      Cross-check: (a>1 dual sum) = E_square.
  (3) Tail dyadic block count #{B = 2^j : sqrt(N) < B <= N}
      <= log(N) / (2 ln 2) + 1   (log = natural log).

All arithmetic is exact integer arithmetic; every claim above is
asserted for every N in range.  Run:  python3 bilinear_closure_check.py [NMAX]
"""

import math
import sys
from collections import Counter, defaultdict

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 2000
assert NMAX >= 4 and NMAX % 2 == 0

# ---------- sieve: primes, mu, lambda, omega, spf, factorisation ----------
LIM = NMAX + 5
is_prime = [True] * (LIM + 1)
is_prime[0] = is_prime[1] = False
for i in range(2, int(LIM ** 0.5) + 1):
    if is_prime[i]:
        for j in range(i * i, LIM + 1, i):
            is_prime[j] = False
primes = [i for i in range(2, LIM + 1) if is_prime[i]]

spf = list(range(LIM + 1))
for p in primes:
    if p * p > LIM:
        break
    for j in range(p * p, LIM + 1, p):
        if spf[j] == j:
            spf[j] = p


def factorise(n):
    """dict prime -> exponent"""
    out = {}
    while n > 1:
        p = spf[n]
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        out[p] = e
    return out


FACT = [None] * (LIM + 1)
FACT[1] = {}
for n in range(2, LIM + 1):
    FACT[n] = factorise(n)

mu = [0] * (LIM + 1)
lam = [0] * (LIM + 1)
omega = [0] * (LIM + 1)      # distinct prime factors
mu[1] = lam[1] = 1
for n in range(2, LIM + 1):
    f = FACT[n]
    omega[n] = len(f)
    mu[n] = 0 if any(e > 1 for e in f.values()) else (-1) ** len(f)
    lam[n] = (-1) ** sum(f.values())


def divisors(n):
    divs = [1]
    for p, e in FACT[n].items():
        divs = [d * p ** k for d in divs for k in range(e + 1)]
    return divs


def cube_root_floor(n):
    z = round(n ** (1 / 3))
    while (z + 1) ** 3 <= n:
        z += 1
    while z ** 3 > n:
        z -= 1
    return z


def is_smooth_sqfree(d, z):
    return all(p <= z and e == 1 for p, e in FACT[d].items())


def is_rough(m, z):
    return all(p > z for p in FACT[m])


# ---------- accumulators ----------
n_values = 0
# (1) a=1 diagonal
diag_terms_total = 0
diag_N_with_terms = 0
diag_terms_per_N_max = (0, None)          # (count, N)
diag_group_values = Counter()             # grouped-by-m contribution
diag_total_values = Counter()             # total diagonal contribution per N
diag_abs_over_omega_max = (0.0, None)     # |D| / omega(N)
diag_examples = []                        # first few (N, d1, bp, m, q, gcd, mu(bp))
diag_group_count_max_excess = -10**9      # groups - omega(N), must be <= 0
a1_terms_total = 0
a1_gcd1_terms = 0
# N = 2p diagonal family
two_p_count = 0
two_p_examples = []
# (1b) a>1
agt1_terms_total = 0
agt1_diag_terms_total = 0
agt1_diag_N_with_terms = 0
agt1_diag_examples = []
agt1_diag_group_values = Counter()        # grouped by t contribution
agt1_diag_total_values = Counter()
# (2) decomposition
E_values = Counter()
E_max = (0, None)                         # (E, N) first max
E_over_sqrt_max = (0.0, None)
E_positive_N = 0
E_examples = []                           # (N, E, [r, ...]) first few with E > 0
main_range = [10**18, -10**18]
tail_range = [10**18, -10**18]
at_NMAX = None
# (3) tail blocks
tail_count_max = (0, None)
tail_slack_min = (10**18, None)           # bound - count
tail_nonempty_count_max = (0, 0)          # blocks with B < N-2 (can contain bp)
tail_actual_nonzero_blocks_max = (0, 0)

for N in range(4, NMAX + 1, 2):
    n_values += 1
    z = cube_root_floor(N)
    assert z ** 3 <= N < (z + 1) ** 3

    # scriptL, direct definition
    scriptL = 0
    for p in primes:
        if p > N // 2:
            break
        m = N - p
        if is_rough(m, z):
            scriptL += lam[m]

    # ---- a = 1 dual terms, grouped by m = d1*bp ----
    a1_sum = 0
    bp1_term = 0
    blocks = defaultdict(int)             # B -> S(B)
    coeff_by_m = defaultdict(int)         # m -> sum of a=1 terms with d1*bp = m
    diag_by_m = defaultdict(int)          # m -> diagonal contribution
    diag_terms_N = 0
    m_lo = (N + 1) // 2                   # ceil(N/2)
    for m in range(m_lo, N - 1):          # m <= N-2
        q = N - m
        if not is_prime[q]:
            continue
        for d1 in divisors(m):
            bp = m // d1
            if mu[bp] == 0:
                continue
            if not is_smooth_sqfree(d1, z):
                continue
            if math.gcd(d1, bp) != 1:
                continue
            # nonzero a=1 term, value mu(bp)
            val = mu[bp]
            a1_terms_total += 1
            a1_sum += val
            coeff_by_m[m] += val
            if bp == 1:
                bp1_term += val
            else:
                B = 1 << ((bp - 1).bit_length() - 1)   # B < bp <= 2B
                assert B < bp <= 2 * B
                blocks[B] += val
            g = math.gcd(m, N)
            if g == 1:
                a1_gcd1_terms += 1
            else:
                # (1) classification
                assert g == q, (N, d1, bp, m, q, g)
                assert is_prime[q] and N % q == 0 and q <= N // 2
                assert m == N - q
                diag_terms_N += 1
                diag_by_m[m] += val
                if len(diag_examples) < 12:
                    diag_examples.append((N, d1, bp, m, q, g, val))
        # grouped coefficient identity (all m, diagonal or not)
        expect = mu[m] if (mu[m] != 0 and is_rough(m, z)) else 0
        assert coeff_by_m.get(m, 0) == expect, (N, m, coeff_by_m.get(m, 0), expect)

    diag_terms_total += diag_terms_N
    if diag_terms_N:
        diag_N_with_terms += 1
    if diag_terms_N > diag_terms_per_N_max[0]:
        diag_terms_per_N_max = (diag_terms_N, N)
    for m, v in diag_by_m.items():
        assert v in (-1, 0, 1), (N, m, v)
        diag_group_values[v] += 1
    D_total = sum(diag_by_m.values())
    diag_total_values[D_total] += 1
    assert len(diag_by_m) <= omega[N], (N, len(diag_by_m), omega[N])
    diag_group_count_max_excess = max(diag_group_count_max_excess,
                                      len(diag_by_m) - omega[N])
    assert abs(D_total) <= omega[N], (N, D_total, omega[N])
    if omega[N] and abs(D_total) / omega[N] > diag_abs_over_omega_max[0]:
        diag_abs_over_omega_max = (abs(D_total) / omega[N], N)

    # diagonal family N = 2p
    if N % 2 == 0 and is_prime[N // 2]:
        p = N // 2
        # term d1=1, bp=p: alpha holds, q = N - p = p prime, gcd(p, N) = p
        assert m_lo <= p <= N - 2 and is_prime[N - p] and mu[p] == -1
        assert math.gcd(p, N) == p and p > 1
        two_p_count += 1
        if len(two_p_examples) < 10:
            two_p_examples.append((N, p))

    # ---- a > 1 dual terms ----
    agt1_sum = 0
    agt1_diag_by_t = defaultdict(int)
    agt1_diag_terms_N = 0
    a = 2
    while a * a <= N - 2:
        a2 = a * a
        pz_a = [ell for ell in FACT[a] if ell <= z]   # coverage primes
        for t in range(m_lo, N - 1):
            if t % a2 != 0:
                continue
            q = N - t
            if not is_prime[q]:
                continue
            u = t // a2                                # u = d1*bp
            if any(u % ell != 0 for ell in pz_a):      # coverage
                continue
            for d1 in divisors(u):
                bp = u // d1
                if mu[bp] == 0:
                    continue
                if not is_smooth_sqfree(d1, z):
                    continue
                if math.gcd(d1, bp) != 1:
                    continue
                val = mu[bp]
                agt1_terms_total += 1
                agt1_sum += val
                g = math.gcd(t, N)
                if g > 1:
                    assert g == q, (N, a, d1, bp, t, q, g)
                    assert is_prime[q] and N % q == 0 and q <= N // 2
                    assert t == N - q
                    agt1_diag_terms_N += 1
                    agt1_diag_by_t[t] += val
                    if len(agt1_diag_examples) < 8:
                        agt1_diag_examples.append((N, a, d1, bp, t, q, g, val))
        a += 1
    agt1_diag_terms_total += agt1_diag_terms_N
    if agt1_diag_terms_N:
        agt1_diag_N_with_terms += 1
    for t, v in agt1_diag_by_t.items():
        assert v in (0, 1), (N, t, v)   # prime-square form, see (2)
        agt1_diag_group_values[v] += 1
    agt1_D = sum(agt1_diag_by_t.values())
    agt1_diag_total_values[agt1_D] += 1
    assert 0 <= agt1_D <= omega[N]

    # ---- (2) decomposition ----
    S_main = bp1_term + sum(v for B, v in blocks.items() if B * B <= N)
    S_tail = sum(v for B, v in blocks.items() if B * B > N)
    assert bp1_term + sum(blocks.values()) == a1_sum
    assert S_main + S_tail == a1_sum
    E_square = scriptL - a1_sum
    assert scriptL == S_main + S_tail + E_square

    sq_rs = [r for r in primes
             if r > z and m_lo <= r * r <= N - 2 and is_prime[N - r * r]]
    assert E_square == len(sq_rs), (N, E_square, sq_rs)
    assert E_square >= 0
    assert abs(E_square) <= math.sqrt(N), (N, E_square)
    # full dual sum = scriptL, i.e. a>1 part is exactly E_square
    assert agt1_sum == E_square, (N, agt1_sum, E_square)

    E_values[E_square] += 1
    if E_square > 0:
        E_positive_N += 1
        if len(E_examples) < 8:
            E_examples.append((N, E_square, sq_rs))
    if E_square > E_max[0]:
        E_max = (E_square, N)
    if E_square / math.sqrt(N) > E_over_sqrt_max[0]:
        E_over_sqrt_max = (E_square / math.sqrt(N), N)
    main_range = [min(main_range[0], S_main), max(main_range[1], S_main)]
    tail_range = [min(tail_range[0], S_tail), max(tail_range[1], S_tail)]
    if N == NMAX:
        at_NMAX = (z, scriptL, bp1_term, dict(sorted(blocks.items())),
                   S_main, S_tail, E_square, sq_rs, D_total)

    # ---- (3) tail block count ----
    tail_Bs = []
    B = 1
    while B <= N:
        if B * B > N:                     # B > sqrt(N)
            tail_Bs.append(B)
        B *= 2
    bound = math.log(N) / (2 * math.log(2)) + 1
    assert len(tail_Bs) <= bound, (N, len(tail_Bs), bound)
    if len(tail_Bs) > tail_count_max[0]:
        tail_count_max = (len(tail_Bs), N)
    slack = bound - len(tail_Bs)
    if slack < tail_slack_min[0]:
        tail_slack_min = (slack, N)
    nonempty = [B for B in tail_Bs if B < N - 2]   # can contain some bp <= N-2
    tail_nonempty_count_max = max(tail_nonempty_count_max, (len(nonempty), N))
    actual = [B for B in blocks if B * B > N]
    tail_actual_nonzero_blocks_max = max(
        tail_actual_nonzero_blocks_max, (len(actual), N))

# ---------- summary ----------
print(f"DYAS bilinear closure numeric audit: even N, 4 <= N <= {NMAX} "
      f"({n_values} values). All assertions passed.")
print()
print("(1) gcd(d1*bp, N) = 1 claim: FALSE.")
print(f"    nonzero a=1 dual terms total: {a1_terms_total} "
      f"(gcd=1: {a1_gcd1_terms}, gcd>1 diagonal: {diag_terms_total})")
print(f"    N with >=1 diagonal a=1 term: {diag_N_with_terms} / {n_values}; "
      f"max diagonal terms at one N: {diag_terms_per_N_max[0]} "
      f"(first at N={diag_terms_per_N_max[1]})")
print("    every diagonal term verified: gcd(m,N) = q = N-m, q prime, "
      "q | N, q <= N/2, m = N-q.")
print(f"    first diagonal examples (N, d1, bp, m, q, gcd, mu(bp)): {diag_examples}")
print(f"    grouped-by-m diagonal contribution values: "
      f"{dict(sorted(diag_group_values.items()))}  (all in {{-1,0,1}})")
print(f"    total diagonal contribution D(N) distribution: "
      f"{dict(sorted(diag_total_values.items()))}")
print(f"    groups - omega(N) max excess: {diag_group_count_max_excess} (<= 0); "
      f"|D(N)| <= omega(N) for all N; max |D|/omega = "
      f"{diag_abs_over_omega_max[0]:.3f} (first at N={diag_abs_over_omega_max[1]})")
print(f"    diagonal family N=2p, p prime: {two_p_count} values of N <= {NMAX}, "
      f"term d1=1, bp=p, m=q=p, gcd=p, value -1 always present.")
print(f"    N=2p examples (N, p): {two_p_examples}")
print(f"    a>1 dual terms total: {agt1_terms_total}; diagonal (gcd(t,N)>1): "
      f"{agt1_diag_terms_total} terms at {agt1_diag_N_with_terms} values of N; "
      f"all verified gcd(t,N) = q = N-t, q | N prime, q <= N/2, t = N-q.")
print(f"    first a>1 diagonal examples (N, a, d1, bp, t, q, gcd, mu(bp)): "
      f"{agt1_diag_examples}")
print(f"    a>1 diagonal grouped-by-t contribution values: "
      f"{dict(sorted(agt1_diag_group_values.items()))} (all in {{0,1}}); "
      f"total per N distribution: {dict(sorted(agt1_diag_total_values.items()))} "
      f"(0 <= total <= omega(N))")
print()
print("(2) scriptL = S_main(bp=1 + dyadic B<=sqrt(N)) + S_tail(B>sqrt(N)) "
      "+ E_square: exact for all N.")
print(f"    E_square = scriptL - a1sum = #{{r prime > z: N/2 <= r^2 <= N-2, "
      f"N-r^2 prime}} for all N (prime-square form, >= 0).")
print(f"    E_square distribution: {dict(sorted(E_values.items()))}; "
      f"E>0 at {E_positive_N} / {n_values} values of N")
print(f"    max E_square = {E_max[0]} (first at N={E_max[1]}); "
      f"max E/sqrt(N) = {E_over_sqrt_max[0]:.4f} "
      f"(first at N={E_over_sqrt_max[1]}); |E| <= sqrt(N) for all N.")
print(f"    first E>0 examples (N, E, [r]): {E_examples}")
print(f"    S_main range over range: [{main_range[0]}, {main_range[1]}]; "
      f"S_tail range: [{tail_range[0]}, {tail_range[1]}]")
z, sL, bp1, blks, Sm, St, E, rs, D = at_NMAX
print(f"    at N={NMAX}: z={z}, scriptL={sL}, bp=1 term={bp1}, "
      f"blocks S(B)={blks}, S_main={Sm}, S_tail={St}, E_square={E} "
      f"(r={rs}), diagonal total D={D}; check {Sm}+{St}+{E}={Sm+St+E}")
print()
print("(3) tail dyadic blocks #{B=2^j: sqrt(N) < B <= N} "
      "<= log(N)/(2 ln 2) + 1: holds for all N.")
print(f"    max tail block count = {tail_count_max[0]} "
      f"(first at N={tail_count_max[1]}); min slack bound-count = "
      f"{tail_slack_min[0]:.4f} (first at N={tail_slack_min[1]})")
print(f"    max tail blocks that can contain bp<=N-2 (B<N-2): "
      f"{tail_nonempty_count_max[0]} (first at N={tail_nonempty_count_max[1]}); "
      f"max tail blocks with an actual nonzero term: "
      f"{tail_actual_nonzero_blocks_max[0]} "
      f"(first at N={tail_actual_nonzero_blocks_max[1]})")
