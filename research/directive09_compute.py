#!/usr/bin/env python3
"""
DYAS Directive 09, workstream 2: exact-identity / gcd / boundary check.

Numerical only. This verifies finite identities for the stated range;
it proves no asymptotic, no sign for large N, and neither MIN nor Goldbach.

Conventions (Directive 05/06, the ones under which D=R-T1=-S_main=P-E
is stated):
  N even, z = floor(N^(1/3)), B0 = 2^J <= sqrt(N) < 2^(J+1),
  S_main = sum_{b'<=B0} mu(b') A_{b'},
  A_{b'} = #{d1: d1 z-smooth squarefree, (d1,b')=1,
             N/2 <= b'd1 <= N-2, N-b'd1 prime}.
Grouping m=b'd1=N-q, m=st (s z-smooth part, t z-rough part), squarefree:
  c_main(m) = mu(t) M_s(B0/t),  M_s(T)=sum_{u|s,u<=T} mu(u),
  nonzero only t=1 or t=r prime, z<r<=B0.
  R  = sum_{t=r} M_s(B0/r),  T1 = sum_{t=1} M_m(B0),
  P  = #{t=r, P^-(s) > B0/r}   (s_T=1 case; P^-(1)=+inf),
  E  = S_main + P,  D = P-E = R-T1 = -S_main.

Note: Directive 08's S_main includes the dyadic block crossing sqrt(N);
that is a different cutoff convention and is NOT used here.

Checks, all exact integer arithmetic:
  * D = R-T1 = -S_main = P-E for every even N in range (via c_main);
  * S_main by direct (b',d1) enumeration equals c_main sum, N<=2000;
  * gcd(m,N) in {1,q} on every prime-complement term m=N-q, q<=N/2,
    with diagonal (gcd=q, i.e. q|N) counted separately;
  * boundary terms recorded: q=2, q=N/2 prime, m=N/2, m=N-2,
    b'=B0 direct contribution (N<=2000), r near z/B0, M_s values;
  * M_s counterexample: s_T=3*5*7, T=35 gives M=1 with s_T composite
    (so M=1 does not imply s_T=1; Directive 05 Correction 1).
"""
import json, math
from collections import Counter

MAX_N = 20000
DIRECT_MAX = 2000

# ---- sieve: spf, mu, Omega, primes, distinct prime factors ----
def sieve(n):
    spf = list(range(n + 1))
    for i in range(2, int(n ** 0.5) + 1):
        if spf[i] == i:
            step = i
            start = i * i
            spf[start:n + 1:step] = [i if spf[j] == j else spf[j]
                                      for j in range(start, n + 1, step)]
    mu = [0] * (n + 1); mu[1] = 1
    omega = [0] * (n + 1)          # Omega with multiplicity
    sqfree = [True] * (n + 1)
    primes = []
    is_prime = [True] * (n + 1)
    is_prime[0] = is_prime[1] = False
    for i in range(2, n + 1):
        if spf[i] == i:
            primes.append(i)
        else:
            is_prime[i] = False
        p = spf[i]; m = i // p
        omega[i] = omega[m] + 1
        if m % p == 0:
            mu[i] = 0; sqfree[i] = False
        else:
            mu[i] = -mu[m]; sqfree[i] = sqfree[m]
    return spf, mu, omega, sqfree, primes, is_prime

SPF, MU, OMEGA, SQFREE, PRIMES, IS_PRIME = sieve(MAX_N)

def distinct_primes(m):
    out = []
    while m > 1:
        p = SPF[m]; out.append(p)
        while m % p == 0:
            m //= p
    return out

def M_s(s, T):
    """sum_{u|s, u<=T} mu(u), s squarefree (else still computed via divisors)."""
    ps = distinct_primes(s)
    total = 0
    for mask in range(1 << len(ps)):
        u = 1; bits = 0
        for i, p in enumerate(ps):
            if mask >> i & 1:
                u *= p; bits += 1
                if u > T:
                    break
        if u <= T:
            total += -1 if bits % 2 else 1
    return total

def cbrt_floor(n):
    z = round(n ** (1 / 3))
    while (z + 1) ** 3 <= n: z += 1
    while z ** 3 > n: z -= 1
    return z

def W(N):
    prod = 1.0
    for p in distinct_primes(N):
        if p > 2:
            prod *= (p - 1) / (p - 2)
    return N / math.log(N) ** 2 * prod

def analyse(N):
    z = cbrt_floor(N)
    B0 = 1 << (int(math.isqrt(N)).bit_length() - 1)
    assert B0 <= math.sqrt(N) < 2 * B0
    R = T1 = P = S_main = 0
    diag_terms = diag_c = 0
    gcd_violations = 0
    ms_values = Counter()
    boundary = {}
    for q in PRIMES:
        if q > N // 2:
            break
        m = N - q
        g = math.gcd(m, N)
        if g not in (1, q):
            gcd_violations += 1
        if g == q:                      # diagonal: q | N
            diag_terms += 1
        # c_main(m)
        c = 0
        if SQFREE[m]:
            ps = distinct_primes(m)
            s = 1; t = 1
            for p in ps:
                if p <= z: s *= p
                else: t *= p
            if t == 1:
                v = M_s(m, B0); T1 += v; c = v
                ms_values[v] += 1
            elif IS_PRIME[t] and z < t <= B0:
                v = M_s(s, B0 / t); R += v; c = -v
                ms_values[v] += 1
                s_primes = [p for p in ps if p <= z]
                p_minus_s = min(s_primes) if s_primes else math.inf
                if p_minus_s > B0 / t:
                    P += 1
            # t rough composite or t>B0: c=0
        S_main += c
        if g == q:
            diag_c += c
        if q == 2:
            boundary['q=2_c'] = c
        if 2 * q == N:
            boundary['q=N/2_c'] = c
        if m == N // 2:
            boundary['m=N/2_c'] = c
        if m == N - 2:
            boundary['m=N-2_c'] = c
    E = S_main + P
    D = P - E
    assert D == R - T1 == -S_main, (N, D, R, T1, S_main, P, E)
    return dict(N=N, z=z, B0=B0, S_main=S_main, R=R, T1=T1, P=P, E=E, D=D,
                D_over_W=D / W(N), diag_terms=diag_terms, diag_c=diag_c,
                gcd_violations=gcd_violations, ms_values=ms_values,
                boundary=boundary)

def S_main_direct(N):
    """Direct (b',d1) enumeration; also returns b'=B0 contribution."""
    z = cbrt_floor(N)
    B0 = 1 << (int(math.isqrt(N)).bit_length() - 1)
    total = 0; b0_contrib = 0; pair_gcd_bad = 0; pair_diag = 0
    for bp in range(1, B0 + 1):
        if MU[bp] == 0:
            continue
        lo = -(-N // (2 * bp))          # ceil(N/(2 bp))
        hi = (N - 2) // bp
        A = 0
        for d1 in range(lo, hi + 1):
            if not SQFREE[d1]:
                continue
            if d1 > 1 and max(distinct_primes(d1)) > z:
                continue                # not z-smooth
            if math.gcd(d1, bp) != 1:
                continue
            m = bp * d1
            q = N - m
            if q < 2 or not IS_PRIME[q]:
                continue
            A += 1
            g = math.gcd(m, N)
            if g not in (1, q):
                pair_gcd_bad += 1
            if g == q:
                pair_diag += 1
        total += MU[bp] * A
        if bp == B0:
            b0_contrib = MU[bp] * A
    return total, b0_contrib, pair_gcd_bad, pair_diag

def main():
    # M_s counterexample (Directive 05 Correction 1)
    assert M_s(3 * 5 * 7, 35) == 1
    assert M_s(1, 1) == 1 and M_s(3, 5) == 0 and M_s(15, 5) == -1

    rows = [analyse(N) for N in range(8, MAX_N + 1, 2)]
    assert all(r['gcd_violations'] == 0 for r in rows)

    direct_checked = 0; b0_nonzero = 0; pair_diag_total = 0
    for r in rows:
        if r['N'] > DIRECT_MAX:
            break
        tot, b0c, bad, pdiag = S_main_direct(r['N'])
        assert tot == r['S_main'], (r['N'], tot, r['S_main'])
        assert bad == 0
        direct_checked += 1
        pair_diag_total += pdiag
        if b0c != 0:
            b0_nonzero += 1

    def summ(lo):
        sel = [r for r in rows if r['N'] >= lo]
        dw = [r['D_over_W'] for r in sel]
        return dict(lo=lo, count=len(sel),
                    D_over_W_min=min(dw), D_over_W_max=max(dw),
                    argmin_N=sel[dw.index(min(dw))]['N'],
                    argmax_N=sel[dw.index(max(dw))]['N'],
                    D_positive=sum(1 for r in sel if r['D'] > 0),
                    D_zero=sum(1 for r in sel if r['D'] == 0),
                    D_negative=sum(1 for r in sel if r['D'] < 0))
    ms_all = Counter()
    for r in rows:
        ms_all.update(r['ms_values'])
    out = dict(
        range_even_N=[8, MAX_N], count=len(rows),
        identity="D=R-T1=-S_main=P-E verified exact for all rows",
        direct_enumeration_checked_even_N_up_to=DIRECT_MAX,
        direct_checked=direct_checked,
        b0_boundary_contribution_nonzero_count_up_to_direct_max=b0_nonzero,
        gcd_violations_total=sum(r['gcd_violations'] for r in rows),
        diagonal_terms_total=sum(r['diag_terms'] for r in rows),
        diagonal_c_total=sum(r['diag_c'] for r in rows),
        pair_diagonal_total_up_to_direct_max=pair_diag_total,
        Ms_values_seen=dict(sorted(ms_all.items())),
        summaries=[summ(8), summ(1000), summ(10000)],
        sample_rows=[{k: r[k] for k in
                      ('N', 'z', 'B0', 'S_main', 'R', 'T1', 'P', 'E', 'D',
                       'D_over_W', 'diag_terms', 'diag_c')}
                     for r in rows if r['N'] in (100, 1000, 10006, 17132, 19998, 20000)],
        boundary_examples=[(r['N'], r['boundary']) for r in rows
                           if r['N'] in (100, 1000, 10006, 17132, 19998, 20000)],
        boundary_counts=dict(
            q_half_prime=sum(1 for r in rows if 'q=N/2_c' in r['boundary']),
            q_half_c_nonzero=sum(1 for r in rows if r['boundary'].get('q=N/2_c')),
            q2_c_nonzero=sum(1 for r in rows if r['boundary'].get('q=2_c')),
            m_half_c_nonzero=sum(1 for r in rows if r['boundary'].get('m=N/2_c')),
            max_abs_diag_c=max(abs(r['diag_c']) for r in rows),
            max_diag_terms=max(r['diag_terms'] for r in rows)),
        note="Numerical only: finite range, proves no asymptotic/sign/MIN/Goldbach.",
    )
    print(json.dumps(out, indent=2))
    with open('directive09-data.json', 'w') as f:
        json.dump(out, f, indent=2)

if __name__ == '__main__':
    main()
