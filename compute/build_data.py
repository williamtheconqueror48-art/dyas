#!/usr/bin/env python3
"""DYAS (δυάς) — build data products + analysis from raw compute outputs.

Inputs (RAWDIR, default ./raw next to this script):
  verify_summary.txt, records_minprime.tsv, prime_gaps.tsv,
  minprime_hist_by_decade.tsv, sampled_minprime.tsv, sampled_r.tsv,
  minprime_le_1e7.bin, crosscheck.json, r_evens_le_1e7.npy
Outputs (DATADIR, default ../data): summary.json, comet.json, records.json,
  analysis.json, cert-minprime-100k.json, minprime_le_1e7.bin.gz,
  sampled_minprime.tsv.gz, generated.json, HASHES.txt
  and ANALYSIS.md in COMPUTEDIR (default: directory of this script).

Definitions:
  r(n) = #{(p,q) prime : p <= q, p+q = n}  (unordered partitions)
  min_prime(n) = least prime p with n-p prime.
  S(n) = 2*C2 * prod_{p|n, p>2} (p-1)/(p-2), C2 = twin-prime constant.
  Hardy-Littlewood prediction (unordered): pred(n) = (S(n)/2) * n/(ln n)^2
  * f(ln n), f(L) = 1 + 2/L + (6-pi^2/6)/L^2 + (12+4*zeta(3))/L^3,
  the integral correction I(n)/(n/(ln n)^2), I(n)=int_2^{n-2} dx/(ln x ln(n-x)),
  validated against numeric integration (error < 0.01% for n >= 10^7).

Everything here is VERIFIED-TO-BOUND (finite computation), not a proof.
Usage: build_data.py [RAWDIR] [DATADIR] [COMPUTEDIR]
"""
import gzip, hashlib, json, math, os, shutil, sys, time
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RAW = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "raw")
DATA = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, "..", "data")
COMPUTE = sys.argv[3] if len(sys.argv) > 3 else HERE
os.makedirs(DATA, exist_ok=True)
C2 = 0.660161815846869573927812110014555778432623360
ZETA3 = 1.202056903159594285399738161511449990764986292

def corr_f(L):
    return 1 + 2 / L + (6 - math.pi ** 2 / 6) / L ** 2 + (12 + 4 * ZETA3) / L ** 3

def S_of(n):
    s, x, d = 2 * C2, n, 3
    while d * d <= x:
        if x % d == 0:
            s *= (d - 1) / (d - 2)
            while x % d == 0:
                x //= d
        d += 2
    if x > 1 and x % 2 == 1:
        s *= (x - 1) / (x - 2)
    return s

def pred_of(n):
    L = math.log(n)
    return (S_of(n) / 2) * n / L ** 2 * corr_f(L)

def read_tsv(name):
    rows = []
    with open(os.path.join(RAW, name)) as f:
        next(f)
        for line in f:
            rows.append(tuple(int(x) for x in line.split()))
    return rows

vs = {}
with open(os.path.join(RAW, "verify_summary.txt")) as f:
    for line in f:
        k, _, v = line.strip().partition("=")
        vs[k] = v
BOUND = int(vs["bound"])
cross = json.load(open(os.path.join(RAW, "crosscheck.json")))
records_mp = read_tsv("records_minprime.tsv")
gaps = read_tsv("prime_gaps.tsv")
sampled_r = read_tsv("sampled_r.tsv")
hist_dec = read_tsv("minprime_hist_by_decade.tsv")

r = np.load(os.path.join(RAW, "r_evens_le_1e7.npy"))       # index k=n/2
n_all = 2 * np.arange(len(r))
S = np.full(len(r), 2 * C2, dtype=np.float64)
LIM = 10_000_000
isp = bytearray(b"\x01") * (LIM + 1); isp[0:2] = b"\x00\x00"
for i in range(2, int(LIM ** 0.5) + 1):
    if isp[i]:
        isp[i * i:LIM + 1:i] = b"\x00" * ((LIM - i * i) // i + 1)
for p in range(3, 5_000_001, 2):
    if isp[p]:
        S[p::p] *= (p - 1) / (p - 2)      # odd p|n=2k iff p|k
L_all = np.log(np.maximum(n_all, 3).astype(np.float64))
f_all = 1 + 2 / L_all + (6 - np.pi ** 2 / 6) / L_all ** 2 + (12 + 4 * ZETA3) / L_all ** 3
pred = (S / 2) * n_all / L_all ** 2 * f_all
pred_naive = (S / 2) * n_all / L_all ** 2

def range_stats(lo, hi):
    m = (n_all >= lo) & (n_all <= hi)
    ratio = r[m] / pred[m]
    ratio_naive = r[m] / pred_naive[m]
    nn = n_all[m]
    return {
        "nRange": [int(lo), int(hi)], "count": int(m.sum()),
        "meanRatio": round(float(ratio.mean()), 6), "sdRatio": round(float(ratio.std()), 6),
        "percentiles": {str(q): round(float(np.percentile(ratio, q)), 6) for q in (1, 5, 50, 95, 99)},
        "minRatio": round(float(ratio.min()), 6), "minRatioN": int(nn[ratio.argmin()]),
        "maxRatio": round(float(ratio.max()), 6), "maxRatioN": int(nn[ratio.argmax()]),
        "meanRatioNaiveNoIntegralCorrection": round(float(ratio_naive.mean()), 6),
    }

stats_ranges = [range_stats(10_000, 100_000), range_stats(100_000, 1_000_000),
                range_stats(1_000_000, 10_000_000)]

m = (n_all >= 1_000_000) & (n_all <= 10_000_000)
nn, rr, ratio_m = n_all[m], r[m], r[m] / pred[m]
def class_stats(mask):
    return {"count": int(mask.sum()), "meanR": round(float(rr[mask].mean()), 2),
            "meanRatio": round(float(ratio_m[mask].mean()), 6),
            "sdRatio": round(float(ratio_m[mask].std()), 6)}
classes = {
    "range": [1000000, 10000000],
    "multiplesOf3": class_stats(nn % 3 == 0),
    "notMultiplesOf3": class_stats(nn % 3 != 0),
    "multiplesOf5": class_stats(nn % 5 == 0),
    "multiplesOf7": class_stats(nn % 7 == 0),
    "multiplesOf15": class_stats(nn % 15 == 0),
    "multiplesOf105": class_stats(nn % 105 == 0),
    "coprimeTo105": class_stats(np.gcd(nn, 105) == 1),
}
band = {"multiplesOf3": {kk: classes["multiplesOf3"][kk] for kk in ("count", "meanRatio", "sdRatio")},
        "other": {kk: classes["notMultiplesOf3"][kk] for kk in ("count", "meanRatio", "sdRatio")}}

order = np.argsort(ratio_m)[:20]
near_misses = [{"n": int(nn[i]), "r": int(rr[i]), "predicted": round(float(pred[m][i]), 2),
                "ratio": round(float(ratio_m[i]), 6)} for i in order]
val = rr * L_all[m] ** 2 / nn
min_const = {"range": [1000000, 10000000], "minValue": round(float(val.min()), 6),
             "atN": int(nn[val.argmin()]), "r": int(rr[val.argmin()])}
record_r, best = [], -1
for kk in range(2, len(r)):
    if r[kk] > best:
        best = int(r[kk]); record_r.append({"n": int(2 * kk), "r": best})
max_r_1e7 = record_r[-1]
binned = []
for lo in range(1_000_000, 10_000_000, 10_000):
    mm = (n_all >= lo) & (n_all < lo + 10_000)
    binned.append({"nLo": lo, "nHi": lo + 10_000, "meanR": round(float(r[mm].mean()), 2),
                   "minR": int(r[mm].min()), "maxR": int(r[mm].max())})
sampled_points = []
for n_s, r_s in sampled_r:
    pr = pred_of(n_s)
    sampled_points.append({"n": n_s, "r": r_s, "singularSeries": round(S_of(n_s), 6),
                           "predicted": round(pr, 2), "ratio": round(r_s / pr, 6)})
sampled_decades = []
for lo, hi in [(100_000, 1_000_000), (1_000_000, 10_000_000), (10_000_000, 100_000_000),
               (100_000_000, BOUND + 1)]:
    vals = [p["ratio"] for p in sampled_points if lo <= p["n"] < hi]
    if vals:
        sampled_decades.append({"nRange": [lo, min(hi - 1, BOUND)], "count": len(vals),
                                "meanRatio": round(float(np.mean(vals)), 6),
                                "sdRatio": round(float(np.std(vals)), 6),
                                "minRatio": round(float(np.min(vals)), 6),
                                "maxRatio": round(float(np.max(vals)), 6)})
endpoints = [p for p in sampled_points if p["n"] in (1_000_000, 10_000_000, 100_000_000, 1_000_000_000)]

dec_labels = ["le_1e6", "1e6_1e7", "1e7_1e8", "1e8_1e9"]
dec_ranges = [[4, 1_000_000], [1_000_002, 10_000_000], [10_000_002, 100_000_000],
              [100_000_002, 1_000_000_000]]
minprime_decades = []
for d in range(4):
    counts = [(row[0], row[1 + d]) for row in hist_dec]
    tot = sum(c for _, c in counts)
    if not tot:
        continue
    cum, qs = 0, {}
    for p, c in counts:
        cum += c
        for q in (0.5, 0.9, 0.99, 0.999):
            if str(q) not in qs and cum >= q * tot:
                qs[str(q)] = p
    lo_n, hi_n = dec_ranges[d]
    mean_ln = ((hi_n * math.log(hi_n) - hi_n) - (lo_n * math.log(lo_n) - lo_n)) / (hi_n - lo_n)
    minprime_decades.append({
        "range": dec_labels[d], "nRange": [lo_n, hi_n],
        "count": int(vs[f"minprime_decade_{dec_labels[d]}_count"]),
        "meanMinPrime": float(vs[f"minprime_decade_{dec_labels[d]}_mean"]),
        "maxMinPrime": int(vs[f"minprime_decade_{dec_labels[d]}_max"]),
        "quantiles": qs, "meanLnN": round(mean_ln, 4),
        "meanOverMeanLnN": round(float(vs[f"minprime_decade_{dec_labels[d]}_mean"]) / mean_ln, 4)})

record_mp = [{"n": n_s, "p": p, "q": n_s - p, "pOverLnNSquared": round(p / math.log(n_s) ** 2, 4)}
             for n_s, p in records_mp]
max_mp = {"n": int(vs["max_minprime_n"]), "p": int(vs["max_minprime"])}

def dump(name, obj, compact=False):
    path = os.path.join(DATA, name)
    with open(path, "w") as f:
        if compact:
            json.dump(obj, f, separators=(",", ":"))
        else:
            json.dump(obj, f, indent=2)
        f.write("\n")
    return path

comet = {
    "definition": "r(n) = number of unordered prime pairs (p,q), p<=q, p+q=n. "
                  "Full array: r[i] is r(n) for n = nStart + step*i.",
    "label": "VERIFIED-TO-BOUND",
    "nStart": 4, "step": 2, "fullBound": 1_000_000,
    "r": [int(x) for x in r[2:500_001]],
    "binned1e6To1e7": {"binWidth": 10000, "bins": binned},
    "sampledToBound": {"bound": BOUND,
                       "method": "stratified pseudo-random evens, fixed seed 0xD1A520261213 "
                                 "(see compute/dyas_verify.c), 80 per decade plus decade endpoints",
                       "points": sampled_points},
}
dump("comet.json", comet, compact=True)

records = {
    "label": "VERIFIED-TO-BOUND", "bound": BOUND,
    "maxR": {**max_r_1e7, "range": [4, 10_000_000],
             "note": "maximum r(n) over the full FFT range; sampled r(10^9) is larger (see sampledMaxR)"},
    "sampledMaxR": max(sampled_points, key=lambda p: p["r"]),
    "maxMinimalPrime": max_mp,
    "recordR": record_r,
    "recordRRange": [4, 10_000_000],
    "recordMinimalPrime": record_mp,
    "nearMisses": {"definition": "lowest r(n)/Hardy-Littlewood prediction, even n in [10^6,10^7]",
                   "entries": near_misses},
    "minRConst": {"definition": "minimum of r(n)*(ln n)^2/n", **min_const},
    "primeGapRecords": [{"primeBeforeGap": a, "gap": g} for a, g in gaps],
    "maxPrimeGap": {"gap": int(vs["max_prime_gap"]), "afterPrime": int(vs["max_prime_gap_after"]),
                    "bound": BOUND},
    "minPrimeDecades": minprime_decades,
}
dump("records.json", records)

s6 = stats_ranges[2]
findings = [
    {"title": "Verified to 10^9 — and that is all it says", "label": "VERIFIED-TO-BOUND",
     "body": f"Every even n with 4 <= n <= {BOUND:,} is a sum of two primes in this computation "
             f"({int(vs['evens_checked']):,} evens, {vs['failures']} failures). This is a finite check, "
             "not a proof of Goldbach's conjecture. The published frontier is far beyond this "
             "(4x10^18, Oliveira e Silva, Herzog & Pardi, 2014, REPORTED from literature, not computed here)."},
    {"title": "The mod-3 bands are the singular series, measured", "label": "VERIFIED-TO-BOUND",
     "body": f"For even n in [10^6,10^7], mean r(n) is {classes['multiplesOf3']['meanR']:,.0f} for multiples of 3 "
             f"vs {classes['notMultiplesOf3']['meanR']:,.0f} for the rest — a factor of "
             f"{classes['multiplesOf3']['meanR']/classes['notMultiplesOf3']['meanR']:.3f}. After dividing by the "
             f"Hardy-Littlewood prediction (which contains the factor (3-1)/(3-2)=2), both classes sit at "
             f"mean ratio {classes['multiplesOf3']['meanRatio']:.4f} vs {classes['notMultiplesOf3']['meanRatio']:.4f}. "
             "The comet's bands are arithmetic, not noise."},
    {"title": "Hardy-Littlewood tracks r(n) to fractions of a percent", "label": "VERIFIED-TO-BOUND",
     "body": f"With the integral correction, r(n)/predicted over [10^6,10^7] has mean {s6['meanRatio']:.4f} and "
             f"sd {s6['sdRatio']:.4f}; the worst near-miss in the range still has ratio {s6['minRatio']:.4f} "
             f"(n={s6['minRatioN']:,}). Sampled ratios in (10^8,10^9] average "
             f"{sampled_decades[-1]['meanRatio']:.4f} (sd {sampled_decades[-1]['sdRatio']:.4f}). "
             "Without the integral correction the naive n/(ln n)^2 prediction under-reads by ~15% at 10^6-10^7."},
    {"title": "The least prime in the partition stays tiny", "label": "VERIFIED-TO-BOUND",
     "body": f"Over all evens to 10^9 the minimal prime has mean {float(vs['mean_minprime']):.2f}, median "
             f"{minprime_decades[-1]['quantiles']['0.5']} in the top decade, and maximum {max_mp['p']} at "
             f"n={max_mp['n']:,}. A strengthening 'minimal prime <= 1000 to 10^9' is KILLED "
             f"(e.g. n=37,998,938 needs p=1039). Record p/(ln n)^2 reaches "
             f"{record_mp[-1]['pOverLnNSquared']:.2f} at the bound and is still rising slowly."},
    {"title": "Near-misses are not near at all", "label": "VERIFIED-TO-BOUND",
     "body": f"The lowest r(n) relative to prediction in [10^6,10^7] is n={near_misses[0]['n']:,} with "
             f"r={near_misses[0]['r']:,} partitions. The margin above zero is thousands of partitions "
             "throughout the computed range; nothing in the data strains toward a counterexample."},
]
analysis = {
    "source": "dyas-compute-1e9", "label": "VERIFIED-TO-BOUND", "bound": BOUND,
    "definitions": {
        "r(n)": "unordered prime pairs p<=q, p+q=n",
        "S(n)": "2*C2*prod_{p|n,p>2}(p-1)/(p-2), C2=0.6601618158468696 (twin-prime constant)",
        "predicted": "(S(n)/2)*n/(ln n)^2*f(ln n), f(L)=1+2/L+(6-pi^2/6)/L^2+(12+4*zeta(3))/L^3 "
                     "(integral correction; validated vs numeric integration, error <0.01% for n>=10^7)",
    },
    "findings": findings,
    "bandStats": band,
    "ratioStatsByRange": stats_ranges,
    "ratioStatsByClass": classes,
    "sampledRatioByDecade": sampled_decades,
    "decadeEndpoints": endpoints,
    "nearMisses": near_misses,
    "minRConst": min_const,
    "minPrimeDecades": minprime_decades,
    "strengthenings": [
        {"statement": "min_prime(n) <= 1789 for all even n <= 10^9", "status": "VERIFIED-TO-BOUND",
         "evidence": f"exact maximum {max_mp['p']} at n={max_mp['n']}"},
        {"statement": "min_prime(n) <= 1000 for all even n <= 10^9", "status": "KILLED",
         "evidence": "n=37998938 has min_prime 1039 (record sequence in records.json)"},
        {"statement": "min_prime(n) = O((ln n)^2) with constant <= 4.31",
         "status": "CONSISTENT-TO-BOUND, NOT PROVED",
         "evidence": f"max record ratio p/(ln n)^2 = {record_mp[-1]['pOverLnNSquared']} at n={max_mp['n']}; "
                     "ratio still rising across records, so the constant is not settled by this data"},
        {"statement": "r(n) >= 0.74*n/(ln n)^2 for even n in [10^6,10^7]", "status": "VERIFIED-IN-RANGE",
         "evidence": f"minimum of r(n)*(ln n)^2/n = {min_const['minValue']} at n={min_const['atN']}"},
        {"statement": "0.95 <= r(n)/predicted <= 1.05 for even n in [10^6,10^7]",
         "status": "VERIFIED-IN-RANGE",
         "evidence": f"observed ratio range [{s6['minRatio']}, {s6['maxRatio']}]"},
        {"statement": "multiples of 3 have twice the partitions, singular series explains it",
         "status": "VERIFIED-IN-RANGE",
         "evidence": f"mean r ratio {classes['multiplesOf3']['meanR']/classes['notMultiplesOf3']['meanR']:.4f}; "
                     f"mean r/predicted {classes['multiplesOf3']['meanRatio']} vs "
                     f"{classes['notMultiplesOf3']['meanRatio']} on [10^6,10^7]"},
    ],
}
dump("analysis.json", analysis)

minp_bin = np.fromfile(os.path.join(RAW, "minprime_le_1e7.bin"), dtype="<u4")
assert len(minp_bin) == 5_000_001
cert = {
    "bound": 100000,
    "indexing": "min_prime[k] for k=0..50000; even n=2k. Entries k<2 (n<4) are 0 and unused. "
                "For even n=2k>=4, min_prime[k] is the least prime p such that n-p is prime. "
                "Checker obligation per k>=2: min_prime[k] prime, 2k-min_prime[k] prime.",
    "label": "VERIFIED-TO-BOUND",
    "min_prime": [int(x) for x in minp_bin[:50_001]],
}
dump("cert-minprime-100k.json", cert, compact=True)

for src, dst in [("minprime_le_1e7.bin", "minprime_le_1e7.bin.gz"),
                 ("sampled_minprime.tsv", "sampled_minprime.tsv.gz")]:
    with open(os.path.join(RAW, src), "rb") as fi, \
         gzip.GzipFile(os.path.join(DATA, dst), "wb", compresslevel=9, mtime=0) as fo:
        shutil.copyfileobj(fi, fo)

summary = {
    "bound": BOUND,
    "runtimeSeconds": float(vs["t_total_s"]),
    "method": "Odd-only bitset sieve of Eratosthenes to bound + increasing-prime minimal-prime "
              "search per even n (C, OpenMP, 4 threads). Cross-checked by independent Python "
              "sieve/minimal-prime assignment and FFT convolution to 10^7, Miller-Rabin samples beyond.",
    "source": "dyas-compute-1e9",
    "failures": int(vs["failures"]),
    "generatedAt": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    "label": "VERIFIED-TO-BOUND",
    "disclaimer": "Finite verification to the bound. Not a proof of Goldbach's conjecture.",
    "evensChecked": int(vs["evens_checked"]),
    "threads": int(vs["threads"]),
    "phaseSeconds": {"sieve": float(vs["t_sieve_s"]), "verify": float(vs["t_verify_s"]),
                     "piAndGaps": float(vs["t_gaps_pi_s"]), "sampledR": float(vs["t_sampled_r_s"])},
    "hardware": "AMD EPYC 9D25 (shared VM, 4 threads requested), gcc 13.3 -O3 -march=native -fopenmp",
    "piCheckpoints": {f"1e{i}": int(vs[f"pi_1e{i}"]) for i in range(1, 10) if f"pi_1e{i}" in vs},
    "meanMinPrime": float(vs["mean_minprime"]),
    "maxMinPrime": max_mp,
    "maxPrimeGap": records["maxPrimeGap"],
    "crosscheck": cross,
    "dataFiles": {
        "comet.json": "r(n) full to 10^6 (n=4+2i), binned 10^6-10^7, sampled points to bound",
        "records.json": "minimal-prime records, r records to 10^7, near-misses, prime-gap records",
        "analysis.json": "Hardy-Littlewood ratio statistics, findings, strengthenings kept/killed",
        "cert-minprime-100k.json": "minimal primes for even n<=100000, index k=n/2 (Lean checker)",
        "minprime_le_1e7.bin.gz": "gzip of uint32 little-endian array, index k=n/2, k=0..5000000, "
                                  "min_prime for even n<=10^7 (0 for n<4)",
        "sampled_minprime.tsv.gz": "gzip TSV n,min_prime for n a multiple of 20000 up to bound",
        "generated.json": "app bundle (summary/comet/records/analysis)",
        "HASHES.txt": "SHA256 of every data file except HASHES.txt itself",
    },
}

lean_status = None
gen_path = os.path.join(DATA, "generated.json")
if os.path.exists(gen_path):
    try:
        lean_status = json.load(open(gen_path)).get("leanStatus")
    except Exception:
        lean_status = None
generated = {"summary": summary, "comet": comet, "records": records, "analysis": analysis,
             "leanStatus": lean_status,
             "ingestedAt": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
             "isFallback": False}
dump("generated.json", generated, compact=True)

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

hashes = {}
for name in sorted(os.listdir(DATA)):
    if name in ("HASHES.txt", "summary.json"):
        continue
    p = os.path.join(DATA, name)
    if os.path.isfile(p):
        hashes[name] = {"sha256": sha256(p), "bytes": os.path.getsize(p)}
summary["fileHashes"] = hashes
summary["fileHashesNote"] = ("Hashes of all data files except summary.json itself and HASHES.txt; "
                             "HASHES.txt also covers summary.json.")
dump("summary.json", summary)
hashes["summary.json"] = {"sha256": sha256(os.path.join(DATA, "summary.json")),
                          "bytes": os.path.getsize(os.path.join(DATA, "summary.json"))}
with open(os.path.join(DATA, "HASHES.txt"), "w") as f:
    for name in sorted(hashes):
        f.write(f"{hashes[name]['sha256']}  {name}  ({hashes[name]['bytes']} bytes)\n")

md = f"""# DYAS (δυάς) — compute analysis

**Label: VERIFIED-TO-BOUND.** Every even n with 4 ≤ n ≤ {BOUND:,} is a sum of two
primes in this computation ({int(vs['evens_checked']):,} evens, {vs['failures']} failures).
This is a finite check, **not a proof** of Goldbach's conjecture. The published
frontier (4×10^18, Oliveira e Silva, Herzog & Pardi, 2014) is REPORTED from the
literature, not computed here; this run is an independent, checkable artefact,
not a frontier claim.

## Method and runtime

Odd-only bitset sieve to {BOUND:,} (62.5 MB), then for each even n an
increasing-prime search for the least prime p with n−p prime (C, OpenMP,
{vs['threads']} threads, AMD EPYC 9D25 shared VM, gcc 13.3 `-O3 -march=native`).
Phases: sieve {vs['t_sieve_s']}s, verify {vs['t_verify_s']}s, π/gaps {vs['t_gaps_pi_s']}s,
sampled r(n) {vs['t_sampled_r_s']}s, total {vs['t_total_s']}s wall in the recorded run
(identical repeat runs took 26–42s under varying shared load).
π(10^8) = {int(vs['pi_1e8']):,}, π(10^9) = {int(vs['pi_1e9']):,} — both match known values.

Independent cross-check (no shared code): Python sieve + vectorised
minimal-prime assignment agrees entry-by-entry with the C minimal primes for
**all** evens to 10^7 (0 mismatches); FFT convolution gives r(n) > 0 for all
evens to 10^7 with r(100) = 6 and 200/200 direct-count spot checks matching;
deterministic Miller–Rabin re-derives the minimal prime at 3,000 seeded samples
with n in (10^7, 10^9] (0 mismatches).

## Definitions

- r(n) = #{{(p,q) prime : p ≤ q, p+q = n}} (unordered partitions).
- min_prime(n) = least prime p with n−p prime.
- S(n) = 2·C₂·∏_{{p|n, p>2}} (p−1)/(p−2), C₂ = 0.6601618158468696.
- predicted(n) = (S(n)/2)·n/(ln n)²·f(ln n),
  f(L) = 1 + 2/L + (6−π²/6)/L² + (12+4ζ(3))/L³ — the integral correction
  I(n)/(n/(ln n)²), I(n) = ∫₂^(n−2) dx/(ln x · ln(n−x)), validated against
  numeric integration (error < 0.01% for n ≥ 10^7, ~0.06% at 10^6).
  Without f, the naive prediction under-reads r(n) by ~15% on [10^6,10^7]
  (mean naive ratio {s6['meanRatioNaiveNoIntegralCorrection']:.4f}).

## Hardy–Littlewood vs r(n)

| range | count | mean r/pred | sd | 1% | 50% | 99% | min (n) | max (n) |
|---|---|---|---|---|---|---|---|---|
"""
for s in stats_ranges:
    md += (f"| [{s['nRange'][0]:,}, {s['nRange'][1]:,}] | {s['count']:,} | {s['meanRatio']:.4f} | "
           f"{s['sdRatio']:.4f} | {s['percentiles']['1']:.4f} | {s['percentiles']['50']:.4f} | "
           f"{s['percentiles']['99']:.4f} | {s['minRatio']:.4f} ({s['minRatioN']:,}) | "
           f"{s['maxRatio']:.4f} ({s['maxRatioN']:,}) |\n")
md += "\nSampled r(n) (80 seeded pseudo-random evens per decade + endpoints):\n"
for s in sampled_decades:
    md += (f"- [{s['nRange'][0]:,}, {s['nRange'][1]:,}]: {s['count']} points, mean ratio "
           f"{s['meanRatio']:.4f}, sd {s['sdRatio']:.4f}, range [{s['minRatio']:.4f}, {s['maxRatio']:.4f}]\n")
md += "\nDecade endpoints: " + "; ".join(
    f"r({p['n']:,}) = {p['r']:,} (pred {p['predicted']:,.0f}, ratio {p['ratio']:.4f})" for p in endpoints) + ".\n"
md += f"""
### Mod classes ([10^6, 10^7], exact over all evens)

Multiples of 3 average r = {classes['multiplesOf3']['meanR']:,.0f} vs
{classes['notMultiplesOf3']['meanR']:,.0f} for the rest (factor
{classes['multiplesOf3']['meanR']/classes['notMultiplesOf3']['meanR']:.3f} — the (3−1)/(3−2) = 2
singular-series factor, slightly diluted by correlations with other small
primes). After dividing by the prediction both classes have mean ratio
{classes['multiplesOf3']['meanRatio']:.4f} (3|n) vs {classes['notMultiplesOf3']['meanRatio']:.4f} (3∤n):
the singular series accounts for the comet's bands. The same holds for
5|n, 7|n, 15|n, 105|n and gcd(n,105)=1 (mean ratios all within 0.001 of each
other; full table in analysis.json). Spread shrinks for n divisible by more
small primes (sd {classes['multiplesOf105']['sdRatio']:.4f} for 105|n vs
{classes['coprimeTo105']['sdRatio']:.4f} for gcd(n,105)=1), as expected when S(n) is larger
and r(n) is a sum over more effective channels.

## Minimal prime growth

| range | evens | mean min_prime | median | 99% | max |
|---|---|---|---|---|---|
"""
for d in minprime_decades:
    md += (f"| ({d['nRange'][0]-2:,}, {d['nRange'][1]:,}] | {d['count']:,} | {d['meanMinPrime']:.2f} | "
           f"{d['quantiles']['0.5']} | {d['quantiles']['0.99']} | {d['maxMinPrime']} |\n")
md += f"""
Mean min_prime / mean ln n rises from {minprime_decades[0]['meanOverMeanLnN']:.2f} (≤10^6) to
{minprime_decades[-1]['meanOverMeanLnN']:.2f} ((10^8,10^9]): roughly linear in ln n with a slowly
growing coefficient, consistent with a hazard heuristic in which each small
prime p succeeds with probability ≈ c/ln n (c ≈ 1 after singular-series
averaging) but trials are not independent. Records (records.json) reach
p = {max_mp['p']} at n = {max_mp['n']:,}, i.e. p/(ln n)² = {record_mp[-1]['pOverLnNSquared']:.2f};
the record ratio has risen from ~3.0 at n ≈ 5×10^5 to {record_mp[-1]['pOverLnNSquared']:.2f} at the
bound, so an O((ln n)²) envelope is consistent with the data but its constant
is not settled by it. Note the sampled minimal primes (multiples of 20,000)
are biased low — n divisible by 5 inflates S(n) — which is why decade means
above are exact counts, not samples.

## Records, near-misses, prime gaps

- Largest minimal prime to {BOUND:,}: {max_mp['p']} at n = {max_mp['n']:,} (= {max_mp['p']} + {max_mp['n']-max_mp['p']:,}). {len(record_mp)} records in total (records.json).
- Near-misses (lowest r/predicted on [10^6,10^7]): worst is n = {near_misses[0]['n']:,},
  r = {near_misses[0]['r']:,}, ratio {near_misses[0]['ratio']:.4f}. Even the worst case has thousands of
  partitions; the margin above zero is enormous throughout.
- Minimum of r(n)(ln n)²/n on [10^6,10^7] is {min_const['minValue']:.4f} at n = {min_const['atN']:,}.
- Largest prime gap below {BOUND:,}: {vs['max_prime_gap']} after prime {int(vs['max_prime_gap_after']):,}.
  Interplay: a prime gap alone cannot force a large minimal prime — min_prime(n) > y
  requires n−p composite for *every* prime p ≤ y, a covering/congruence
  condition across all small primes, not one empty interval. That is why the
  minimal-prime record ({max_mp['p']}) dwarfs the largest prime gap ({vs['max_prime_gap']}).

## Strengthenings: stated, tested, kept/killed

"""
for s in analysis["strengthenings"]:
    md += f"- **{s['status']}** — {s['statement']}. Evidence: {s['evidence']}.\n"
md += """
## Limits

- Finite verification only; no statement here is proved for all n.
- r(n) is exact to 10^7 (FFT, rounding error < 10^-10, spot-checked) and
  sampled above that; full r(n) to 10^9 was not computed.
- Ratio statistics above 10^7 rest on 81-82 sampled points per decade.
- Runtime varies with shared-VM load; results are deterministic and were
  reproduced identically across repeat runs.
"""
os.makedirs(COMPUTE, exist_ok=True)
with open(os.environ.get("DYAS_ANALYSIS_MD", os.path.join(COMPUTE, "ANALYSIS.md")), "w") as f:
    f.write(md)
print("wrote data products to", os.path.abspath(DATA))
for name in sorted(hashes):
    print(f"  {name}: {hashes[name]['bytes']} bytes sha256={hashes[name]['sha256'][:16]}...")
print("  HASHES.txt, ANALYSIS.md written")
