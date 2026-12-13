# DYAS (δυάς) — compute analysis

**Label: VERIFIED-TO-BOUND.** Every even n with 4 ≤ n ≤ 1,000,000,000 is a sum of two
primes in this computation (499,999,999 evens, 0 failures).
This is a finite check, **not a proof** of Goldbach's conjecture. The published
frontier (4×10^18, Oliveira e Silva, Herzog & Pardi, 2014) is REPORTED from the
literature, not computed here; this run is an independent, checkable artefact,
not a frontier claim.

## Method and runtime

Odd-only bitset sieve to 1,000,000,000 (62.5 MB), then for each even n an
increasing-prime search for the least prime p with n−p prime (C, OpenMP,
4 threads, AMD EPYC 9D25 shared VM, gcc 13.3 `-O3 -march=native`).
Phases: sieve 1.583s, verify 11.624s, π/gaps 1.919s,
sampled r(n) 5.886s, total 21.031s wall in the recorded run
(identical repeat runs took 26–42s under varying shared load).
π(10^8) = 5,761,455, π(10^9) = 50,847,534 — both match known values.

Independent cross-check (no shared code): Python sieve + vectorised
minimal-prime assignment agrees entry-by-entry with the C minimal primes for
**all** evens to 10^7 (0 mismatches); FFT convolution gives r(n) > 0 for all
evens to 10^7 with r(100) = 6 and 200/200 direct-count spot checks matching;
deterministic Miller–Rabin re-derives the minimal prime at 3,000 seeded samples
with n in (10^7, 10^9] (0 mismatches).

## Definitions

- r(n) = #{(p,q) prime : p ≤ q, p+q = n} (unordered partitions).
- min_prime(n) = least prime p with n−p prime.
- S(n) = 2·C₂·∏_{p|n, p>2} (p−1)/(p−2), C₂ = 0.6601618158468696.
- predicted(n) = (S(n)/2)·n/(ln n)²·f(ln n),
  f(L) = 1 + 2/L + (6−π²/6)/L² + (12+4ζ(3))/L³ — the integral correction
  I(n)/(n/(ln n)²), I(n) = ∫₂^(n−2) dx/(ln x · ln(n−x)), validated against
  numeric integration (error < 0.01% for n ≥ 10^7, ~0.06% at 10^6).
  Without f, the naive prediction under-reads r(n) by ~15% on [10^6,10^7]
  (mean naive ratio 1.1524).

## Hardy–Littlewood vs r(n)

| range | count | mean r/pred | sd | 1% | 50% | 99% | min (n) | max (n) |
|---|---|---|---|---|---|---|---|---|
| [10,000, 100,000] | 45,001 | 0.9906 | 0.0238 | 0.9258 | 0.9913 | 1.0484 | 0.8473 (13,892) | 1.1197 (10,306) |
| [100,000, 1,000,000] | 450,001 | 0.9972 | 0.0100 | 0.9705 | 0.9974 | 1.0217 | 0.9193 (144,128) | 1.0631 (107,986) |
| [1,000,000, 10,000,000] | 4,500,001 | 0.9991 | 0.0040 | 0.9885 | 0.9991 | 1.0090 | 0.9651 (1,044,652) | 1.0299 (1,260,136) |

Sampled r(n) (80 seeded pseudo-random evens per decade + endpoints):
- [100,000, 999,999]: 80 points, mean ratio 1.0007, sd 0.0131, range [0.9729, 1.0627]
- [1,000,000, 9,999,999]: 81 points, mean ratio 0.9994, sd 0.0043, range [0.9886, 1.0110]
- [10,000,000, 99,999,999]: 81 points, mean ratio 1.0001, sd 0.0018, range [0.9947, 1.0055]
- [100,000,000, 1,000,000,000]: 82 points, mean ratio 1.0001, sd 0.0014, range [0.9986, 1.0099]

Decade endpoints: r(1,000,000) = 5,402 (pred 5,414, ratio 0.9978); r(10,000,000) = 38,807 (pred 38,790, ratio 1.0005); r(100,000,000) = 291,400 (pred 291,596, ratio 0.9993); r(1,000,000,000) = 2,274,205 (pred 2,272,081, ratio 1.0009).

### Mod classes ([10^6, 10^7], exact over all evens)

Multiples of 3 average r = 38,865 vs
19,433 for the rest (factor
2.000 — the (3−1)/(3−2) = 2
singular-series factor, slightly diluted by correlations with other small
primes). After dividing by the prediction both classes have mean ratio
0.9991 (3|n) vs 0.9991 (3∤n):
the singular series accounts for the comet's bands. The same holds for
5|n, 7|n, 15|n, 105|n and gcd(n,105)=1 (mean ratios all within 0.001 of each
other; full table in analysis.json). Spread shrinks for n divisible by more
small primes (sd 0.0022 for 105|n vs
0.0046 for gcd(n,105)=1), as expected when S(n) is larger
and r(n) is a sum over more effective channels.

## Minimal prime growth

| range | evens | mean min_prime | median | 99% | max |
|---|---|---|---|---|---|
| (2, 1,000,000] | 499,999 | 19.80 | 11 | 113 | 523 |
| (1,000,000, 10,000,000] | 4,500,000 | 25.47 | 13 | 157 | 751 |
| (10,000,000, 100,000,000] | 45,000,000 | 30.82 | 17 | 193 | 1093 |
| (100,000,000, 1,000,000,000] | 450,000,000 | 36.42 | 19 | 229 | 1789 |

Mean min_prime / mean ln n rises from 1.55 (≤10^6) to
1.82 ((10^8,10^9]): roughly linear in ln n with a slowly
growing coefficient, consistent with a hazard heuristic in which each small
prime p succeeds with probability ≈ c/ln n (c ≈ 1 after singular-series
averaging) but trials are not independent. Records (records.json) reach
p = 1789 at n = 721,013,438, i.e. p/(ln n)² = 4.30;
the record ratio has risen from ~3.0 at n ≈ 5×10^5 to 4.30 at the
bound, so an O((ln n)²) envelope is consistent with the data but its constant
is not settled by it. Note the sampled minimal primes (multiples of 20,000)
are biased low — n divisible by 5 inflates S(n) — which is why decade means
above are exact counts, not samples.

## Records, near-misses, prime gaps

- Largest minimal prime to 1,000,000,000: 1789 at n = 721,013,438 (= 1789 + 721,011,649). 34 records in total (records.json).
- Near-misses (lowest r/predicted on [10^6,10^7]): worst is n = 1,044,652,
  r = 4,879, ratio 0.9651. Even the worst case has thousands of
  partitions; the margin above zero is enormous throughout.
- Minimum of r(n)(ln n)²/n on [10^6,10^7] is 0.7440 at n = 8,930,354.
- Largest prime gap below 1,000,000,000: 282 after prime 436,273,009.
  Interplay: a prime gap alone cannot force a large minimal prime — min_prime(n) > y
  requires n−p composite for *every* prime p ≤ y, a covering/congruence
  condition across all small primes, not one empty interval. That is why the
  minimal-prime record (1789) dwarfs the largest prime gap (282).

## Strengthenings: stated, tested, kept/killed

- **VERIFIED-TO-BOUND** — min_prime(n) <= 1789 for all even n <= 10^9. Evidence: exact maximum 1789 at n=721013438.
- **KILLED** — min_prime(n) <= 1000 for all even n <= 10^9. Evidence: n=37998938 has min_prime 1039 (record sequence in records.json).
- **CONSISTENT-TO-BOUND, NOT PROVED** — min_prime(n) = O((ln n)^2) with constant <= 4.31. Evidence: max record ratio p/(ln n)^2 = 4.3004 at n=721013438; ratio still rising across records, so the constant is not settled by this data.
- **VERIFIED-IN-RANGE** — r(n) >= 0.74*n/(ln n)^2 for even n in [10^6,10^7]. Evidence: minimum of r(n)*(ln n)^2/n = 0.744036 at n=8930354.
- **VERIFIED-IN-RANGE** — 0.95 <= r(n)/predicted <= 1.05 for even n in [10^6,10^7]. Evidence: observed ratio range [0.965126, 1.029891].
- **VERIFIED-IN-RANGE** — multiples of 3 have twice the partitions, singular series explains it. Evidence: mean r ratio 2.0000; mean r/predicted 0.999073 vs 0.999091 on [10^6,10^7].

## Limits

- Finite verification only; no statement here is proved for all n.
- r(n) is exact to 10^7 (FFT, rounding error < 10^-10, spot-checked) and
  sampled above that; full r(n) to 10^9 was not computed.
- Ratio statistics above 10^7 rest on 81-82 sampled points per decade.
- Runtime varies with shared-VM load; results are deterministic and were
  reproduced identically across repeat runs.
