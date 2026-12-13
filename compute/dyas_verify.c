/* DYAS (δυάς) — Goldbach verification compute leg.
 *
 * Verifies: every even n with 4 <= n <= BOUND is a sum of two primes.
 * This is VERIFIED-TO-BOUND only. It is not a proof of Goldbach's conjecture.
 *
 * Method:
 *   1. Odd-only bitset sieve of Eratosthenes up to BOUND (bit i <-> value 2i+1,
 *      bit set = composite / non-prime). Sieved in parallel over disjoint
 *      byte-aligned index ranges.
 *   2. For each even n >= 6, search odd primes p in increasing order
 *      (precomputed prime list up to 10^6, then odd candidates tested against
 *      the bitset as a completeness fallback) for the first p with n-p prime.
 *      That p is the minimal prime of n. n = 4 is 2+2.
 *      Parallel over contiguous even ranges; per-thread record candidates are
 *      merged in range order to give exact global minimal-prime records.
 *   3. Prime counting pi(x) at powers of ten, prime-gap records, sampled
 *      minimal primes, and sampled partition counts r(n) (p <= q, p+q = n)
 *      at stratified pseudo-random evens (fixed seed, documented in output).
 *
 * Usage: dyas_verify BOUND OUTDIR [NTHREADS]
 * Outputs (in OUTDIR): verify_summary.txt, records_minprime.tsv,
 *   minprime_hist.tsv, sampled_minprime.tsv, sampled_r.tsv, prime_gaps.tsv,
 *   minprime_le_1e7.bin (uint32 LE; index k = n/2 for even n, k=0..5000000;
 *   entry 0 for n<4; only written when BOUND >= 10^7)
 */
#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <time.h>
#include <omp.h>

static uint8_t *bits;          /* odd-only composite bitset */
static uint64_t BOUND;
static uint64_t NIDX;          /* number of odd indices: values 1,3,...,<=BOUND */

static inline int is_composite_idx(uint64_t i) {
    return (bits[i >> 3] >> (i & 7)) & 1u;
}
static inline int is_prime_u64(uint64_t v) {
    if (v == 2) return 1;
    if (v < 2 || (v & 1) == 0) return 0;
    return !is_composite_idx(v >> 1);
}
static double now_s(void) {
    struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

/* simple sieve returning primes <= lim */
static uint32_t *small_primes(uint32_t lim, uint32_t *count) {
    uint8_t *comp = calloc(lim + 1, 1);
    for (uint32_t i = 2; (uint64_t)i * i <= lim; i++) if (!comp[i])
        for (uint32_t j = i * i; j <= lim; j += i) comp[j] = 1;
    uint32_t c = 0;
    for (uint32_t i = 2; i <= lim; i++) if (!comp[i]) c++;
    uint32_t *p = malloc(c * sizeof(uint32_t));
    uint32_t k = 0;
    for (uint32_t i = 2; i <= lim; i++) if (!comp[i]) p[k++] = i;
    free(comp); *count = c; return p;
}

#define HIST_MAX 10000u
#define MINPRIME_BIN_BOUND 10000000ull
#define SAMPLE_STEP 20000ull

typedef struct { uint64_t n; uint32_t p; } Rec;

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s BOUND OUTDIR [NTHREADS]\n", argv[0]); return 2; }
    BOUND = strtoull(argv[1], NULL, 10);
    const char *outdir = argv[2];
    int nthreads = argc > 3 ? atoi(argv[3]) : 4;
    if (BOUND < 4 || (BOUND & 1)) { fprintf(stderr, "BOUND must be even, >=4\n"); return 2; }
    omp_set_num_threads(nthreads);
    double t0 = now_s();

    NIDX = (BOUND + 1) / 2;               /* values 1,3,...,BOUND-1 */
    bits = calloc((NIDX + 7) / 8, 1);
    if (!bits) { fprintf(stderr, "alloc failed\n"); return 1; }
    bits[0] |= 1u;                        /* 1 is not prime */

    uint32_t nsp; uint32_t *sp = small_primes(1000000, &nsp); /* search list */
    uint32_t sqrtb = (uint32_t)sqrt((double)BOUND) + 1;

    /* ---- parallel sieve over byte-aligned index ranges ---- */
    double ts0 = now_s();
    #pragma omp parallel
    {
        int tid = omp_get_thread_num(), nt = omp_get_num_threads();
        uint64_t bytes = (NIDX + 7) / 8;
        uint64_t b0 = bytes * tid / nt, b1 = bytes * (tid + 1) / nt;
        uint64_t i0 = b0 * 8, i1 = b1 * 8; if (i1 > NIDX) i1 = NIDX;
        uint64_t vlo = 2 * i0 + 1, vhi = 2 * i1 + 1; /* values in [vlo, vhi) */
        for (uint32_t pi = 1; pi < nsp && sp[pi] <= sqrtb; pi++) {
            uint64_t p = sp[pi];
            uint64_t start = p * p;
            if (start < vlo) {
                uint64_t m = (vlo + p - 1) / p * p;
                if ((m & 1) == 0) m += p;   /* odd multiple only */
                start = m;
            }
            for (uint64_t v = start; v < vhi && v <= BOUND; v += 2 * p) {
                uint64_t i = v >> 1;
                bits[i >> 3] |= (uint8_t)(1u << (i & 7));
            }
        }
    }
    double t_sieve = now_s() - ts0;

    /* ---- verification + minimal primes, parallel over even ranges ---- */
    uint64_t nev = BOUND / 2 - 1;         /* evens 4..BOUND inclusive */
    uint32_t *minprime_bin = NULL;
    uint64_t bin_kmax = 0;
    if (BOUND >= MINPRIME_BIN_BOUND) {
        bin_kmax = MINPRIME_BIN_BOUND / 2;
        minprime_bin = calloc(bin_kmax + 1, sizeof(uint32_t));
    }
    uint64_t nsamp = BOUND / SAMPLE_STEP;
    uint32_t *samp_p = calloc(nsamp + 1, sizeof(uint32_t)); /* index n/SAMPLE_STEP */

    typedef struct {
        Rec *recs; size_t nrec, cap;
        uint64_t *hist; uint64_t hist_over;
        uint64_t *hist_dec; /* [4][HIST_MAX+1]: disjoint ranges n<=1e6, (1e6,1e7], (1e7,1e8], (1e8,1e9] */
        uint64_t dec_sum[4], dec_cnt[4]; uint32_t dec_max[4];
        uint64_t sum_p, failures, first_fail;
        uint32_t max_p; uint64_t max_p_n;
    } TRes;
    TRes *tres = calloc(nthreads, sizeof(TRes));

    double tv0 = now_s();
    #pragma omp parallel
    {
        int tid = omp_get_thread_num(), nt = omp_get_num_threads();
        TRes *R = &tres[tid];
        R->hist = calloc(HIST_MAX + 1, sizeof(uint64_t));
        R->hist_dec = calloc(4 * (HIST_MAX + 1), sizeof(uint64_t));
        uint64_t e0 = nev * tid / nt, e1 = nev * (tid + 1) / nt; /* even index: n=2*(e+2) */
        uint32_t local_max = 0;
        for (uint64_t e = e0; e < e1; e++) {
            uint64_t n = 2 * (e + 2);
            uint32_t found = 0;
            if (n == 4) found = 2;
            else {
                for (uint32_t pi = 1; pi < nsp; pi++) {   /* odd primes */
                    uint32_t p = sp[pi];
                    if (p > n - 3) break;
                    if (is_prime_u64(n - p)) { found = p; break; }
                }
                if (!found) { /* completeness fallback: odd candidates > 10^6 */
                    for (uint64_t p = 1000001; p <= n / 2; p += 2) {
                        if (is_prime_u64(p) && is_prime_u64(n - p)) { found = (uint32_t)p; break; }
                    }
                }
            }
            if (!found) {
                R->failures++;
                if (!R->first_fail) R->first_fail = n;
                continue;
            }
            R->sum_p += found;
            if (found <= HIST_MAX) R->hist[found]++; else R->hist_over++;
            { int d = n <= 1000000 ? 0 : n <= 10000000 ? 1 : n <= 100000000 ? 2 : 3;
              R->dec_sum[d] += found; R->dec_cnt[d]++;
              if (found > R->dec_max[d]) R->dec_max[d] = found;
              if (found <= HIST_MAX) R->hist_dec[d * (HIST_MAX + 1) + found]++; }
            if (found > R->max_p) { R->max_p = found; R->max_p_n = n; }
            if (found > local_max) {
                local_max = found;
                if (R->nrec == R->cap) { R->cap = R->cap ? R->cap * 2 : 64; R->recs = realloc(R->recs, R->cap * sizeof(Rec)); }
                R->recs[R->nrec++] = (Rec){n, found};
            }
            if (minprime_bin && n <= MINPRIME_BIN_BOUND) minprime_bin[n / 2] = found;
            if (n % SAMPLE_STEP == 0) samp_p[n / SAMPLE_STEP] = found;
        }
    }
    double t_verify = now_s() - tv0;

    uint64_t failures = 0, first_fail = 0, sum_p = 0, hist_over = 0;
    uint32_t max_p = 0; uint64_t max_p_n = 0;
    uint64_t *hist = calloc(HIST_MAX + 1, sizeof(uint64_t));
    for (int t = 0; t < nthreads; t++) {
        failures += tres[t].failures; sum_p += tres[t].sum_p; hist_over += tres[t].hist_over;
        if (tres[t].first_fail && (!first_fail || tres[t].first_fail < first_fail)) first_fail = tres[t].first_fail;
        if (tres[t].max_p > max_p) { max_p = tres[t].max_p; max_p_n = tres[t].max_p_n; }
        for (uint32_t i = 0; i <= HIST_MAX; i++) hist[i] += tres[t].hist[i];
    }
    /* global records: merge per-thread candidates in range order */
    Rec *grec = NULL; size_t ngrec = 0, capg = 0; uint32_t gmax = 0;
    for (int t = 0; t < nthreads; t++)
        for (size_t i = 0; i < tres[t].nrec; i++)
            if (tres[t].recs[i].p > gmax) {
                gmax = tres[t].recs[i].p;
                if (ngrec == capg) { capg = capg ? capg * 2 : 64; grec = realloc(grec, capg * sizeof(Rec)); }
                grec[ngrec++] = tres[t].recs[i];
            }

    /* ---- pi(x) checkpoints + prime gap records (sequential bit scan) ---- */
    double tg0 = now_s();
    uint64_t pi_bound = 1; /* prime 2 */
    uint64_t prev_prime = 2, max_gap = 0, max_gap_after = 0;
    Rec *gaps = NULL; size_t ngaps = 0, capgap = 0; uint64_t gmaxgap = 0;
    uint64_t pi_pow10[19] = {0};
    uint64_t pow10_[19]; pow10_[0] = 1;
    for (int k = 1; k <= 18; k++) pow10_[k] = pow10_[k-1] * 10;
    int next_pow = 1;
    for (uint64_t i = 1; i < NIDX; i++) {
        if (is_composite_idx(i)) continue;
        uint64_t v = 2 * i + 1;
        while (next_pow <= 18 && pow10_[next_pow] < v) next_pow++;
        pi_bound++;
        if (next_pow <= 18 && pow10_[next_pow] <= BOUND) pi_pow10[next_pow] = pi_bound;
        uint64_t gap = v - prev_prime;
        if (gap > max_gap) { max_gap = gap; max_gap_after = prev_prime; }
        if (gap > gmaxgap) {
            gmaxgap = gap;
            if (ngaps == capgap) { capgap = capgap ? capgap * 2 : 64; gaps = realloc(gaps, capgap * sizeof(Rec)); }
            gaps[ngaps++] = (Rec){prev_prime, (uint32_t)gap};
        }
        prev_prime = v;
    }
    double t_gaps = now_s() - tg0;

    /* ---- sampled r(n): stratified pseudo-random evens, fixed seed ---- */
    /* LCG (Knuth MMIX constants); seed fixed so samples are reproducible. */
    uint64_t rng = 0xD1A520261213ULL;
    typedef struct { uint64_t n; uint64_t r; } RSamp;
    RSamp *rs = NULL; size_t nrs = 0, caprs = 0;
    uint64_t decades[][2] = {{100000,1000000},{1000000,10000000},{10000000,100000000},{100000000,1000000000}};
    for (int d = 0; d < 4; d++) {
        uint64_t lo = decades[d][0], hi = decades[d][1];
        if (lo >= BOUND) break;
        if (hi > BOUND) hi = BOUND;
        int want = 80;
        for (int s = 0; s < want; s++) {
            rng = rng * 6364136223846793005ULL + 1442695040888963407ULL;
            uint64_t n = lo + (rng >> 11) % (hi - lo);
            n &= ~1ULL; if (n < lo) n += 2;
            if (nrs == caprs) { caprs = caprs ? caprs * 2 : 256; rs = realloc(rs, caprs * sizeof(RSamp)); }
            rs[nrs++] = (RSamp){n, 0};
        }
        /* decade endpoint itself */
        if (nrs == caprs) { caprs *= 2; rs = realloc(rs, caprs * sizeof(RSamp)); }
        rs[nrs++] = (RSamp){hi, 0};
    }
    double tr0 = now_s();
    /* prime list up to BOUND/2 for r(n) counting */
    uint64_t half = BOUND / 2;
    uint64_t nprimes_half = 1;
    for (uint64_t i = 1; 2 * i + 1 <= half; i++) if (!is_composite_idx(i)) nprimes_half++;
    uint32_t *primes_half = malloc(nprimes_half * sizeof(uint32_t));
    primes_half[0] = 2; uint64_t pk = 1;
    for (uint64_t i = 1; 2 * i + 1 <= half; i++) if (!is_composite_idx(i)) primes_half[pk++] = (uint32_t)(2 * i + 1);
    #pragma omp parallel for schedule(dynamic, 1)
    for (size_t s = 0; s < nrs; s++) {
        uint64_t n = rs[s].n, cnt = 0;
        for (uint64_t i = 0; i < nprimes_half && primes_half[i] <= n / 2; i++)
            if (is_prime_u64(n - primes_half[i])) cnt++;
        rs[s].r = cnt;
    }
    double t_r = now_s() - tr0;
    free(primes_half);

    /* ---- outputs ---- */
    char path[1024]; FILE *f;
    snprintf(path, sizeof path, "%s/verify_summary.txt", outdir);
    f = fopen(path, "w");
    fprintf(f, "bound=%llu\n", (unsigned long long)BOUND);
    fprintf(f, "evens_checked=%llu\n", (unsigned long long)nev);
    fprintf(f, "failures=%llu\n", (unsigned long long)failures);
    fprintf(f, "first_failure=%llu\n", (unsigned long long)first_fail);
    fprintf(f, "threads=%d\n", nthreads);
    fprintf(f, "t_sieve_s=%.3f\nt_verify_s=%.3f\nt_gaps_pi_s=%.3f\nt_sampled_r_s=%.3f\n", t_sieve, t_verify, t_gaps, t_r);
    fprintf(f, "t_total_s=%.3f\n", now_s() - t0);
    fprintf(f, "pi_bound=%llu\n", (unsigned long long)pi_bound);
    for (int k = 1; k <= 18; k++) {
        uint64_t pw = 1; for (int j = 0; j < k; j++) pw *= 10;
        if (pw <= BOUND) fprintf(f, "pi_1e%d=%llu\n", k, (unsigned long long)pi_pow10[k]);
    }
    fprintf(f, "mean_minprime=%.6f\n", (double)sum_p / (double)nev);
    fprintf(f, "max_minprime=%u\nmax_minprime_n=%llu\n", max_p, (unsigned long long)max_p_n);
    fprintf(f, "hist_overflow_over_%u=%llu\n", HIST_MAX, (unsigned long long)hist_over);
    fprintf(f, "max_prime_gap=%llu\nmax_prime_gap_after=%llu\n",
            (unsigned long long)max_gap, (unsigned long long)max_gap_after);
    { uint64_t ds[4] = {0}, dc[4] = {0}; uint32_t dm[4] = {0};
      for (int t = 0; t < nthreads; t++) for (int d = 0; d < 4; d++) {
          ds[d] += tres[t].dec_sum[d]; dc[d] += tres[t].dec_cnt[d];
          if (tres[t].dec_max[d] > dm[d]) dm[d] = tres[t].dec_max[d];
      }
      const char *dl[4] = {"le_1e6", "1e6_1e7", "1e7_1e8", "1e8_1e9"};
      for (int d = 0; d < 4; d++) if (dc[d])
          fprintf(f, "minprime_decade_%s_count=%llu\nminprime_decade_%s_mean=%.6f\nminprime_decade_%s_max=%u\n",
                  dl[d], (unsigned long long)dc[d], dl[d], (double)ds[d] / (double)dc[d], dl[d], dm[d]);
    }
    fprintf(f, "sample_step=%llu\nsampled_r_count=%zu\nsampled_r_seed=0xD1A520261213\n",
            (unsigned long long)SAMPLE_STEP, nrs);
    fclose(f);

    snprintf(path, sizeof path, "%s/records_minprime.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "n\tmin_prime\n");
    for (size_t i = 0; i < ngrec; i++) fprintf(f, "%llu\t%u\n", (unsigned long long)grec[i].n, grec[i].p);
    fclose(f);

    snprintf(path, sizeof path, "%s/prime_gaps.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "prime_before_gap\tgap\n");
    for (size_t i = 0; i < ngaps; i++) fprintf(f, "%llu\t%u\n", (unsigned long long)gaps[i].n, gaps[i].p);
    fclose(f);

    snprintf(path, sizeof path, "%s/minprime_hist.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "min_prime\tcount_evens\n");
    for (uint32_t i = 2; i <= HIST_MAX; i++) if (hist[i]) fprintf(f, "%u\t%llu\n", i, (unsigned long long)hist[i]);
    fclose(f);

    snprintf(path, sizeof path, "%s/minprime_hist_by_decade.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "min_prime\tcount_n_le_1e6\tcount_1e6_1e7\tcount_1e7_1e8\tcount_1e8_1e9\n");
    for (uint32_t i = 2; i <= HIST_MAX; i++) {
        uint64_t c[4] = {0};
        for (int t = 0; t < nthreads; t++) for (int d = 0; d < 4; d++)
            c[d] += tres[t].hist_dec[d * (HIST_MAX + 1) + i];
        if (c[0] || c[1] || c[2] || c[3])
            fprintf(f, "%u\t%llu\t%llu\t%llu\t%llu\n", i,
                    (unsigned long long)c[0], (unsigned long long)c[1],
                    (unsigned long long)c[2], (unsigned long long)c[3]);
    }
    fclose(f);

    snprintf(path, sizeof path, "%s/sampled_minprime.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "n\tmin_prime\n");
    for (uint64_t s = 1; s <= nsamp; s++) fprintf(f, "%llu\t%u\n", (unsigned long long)(s * SAMPLE_STEP), samp_p[s]);
    fclose(f);

    snprintf(path, sizeof path, "%s/sampled_r.tsv", outdir);
    f = fopen(path, "w"); fprintf(f, "n\tr\n");
    for (size_t s = 0; s < nrs; s++) fprintf(f, "%llu\t%llu\n", (unsigned long long)rs[s].n, (unsigned long long)rs[s].r);
    fclose(f);

    if (minprime_bin) {
        snprintf(path, sizeof path, "%s/minprime_le_1e7.bin", outdir);
        f = fopen(path, "wb");
        size_t wrote = fwrite(minprime_bin, sizeof(uint32_t), bin_kmax + 1, f);
        if (wrote != bin_kmax + 1 || fclose(f) != 0) {
            fprintf(stderr, "ERROR writing %s: wrote %zu of %llu entries\n",
                    path, wrote, (unsigned long long)(bin_kmax + 1));
            return 1;
        }
    }
    printf("BOUND=%llu evens=%llu failures=%llu pi=%llu max_minprime=%u at n=%llu "
           "sieve=%.2fs verify=%.2fs gaps=%.2fs sampled_r=%.2fs total=%.2fs\n",
           (unsigned long long)BOUND, (unsigned long long)nev, (unsigned long long)failures,
           (unsigned long long)pi_bound, max_p, (unsigned long long)max_p_n,
           t_sieve, t_verify, t_gaps, t_r, now_s() - t0);
    return failures ? 1 : 0;
}
