#!/usr/bin/env python3
"""
DYAS Directive 16, fragment B: higher-order Fourier (U3) experiment.

Decision rule (stated before the results section of the companion report;
this is a decision rule for this dataset, not a time-stamped pre-registration):
  Primary endpoint rho3(N) = (U3*(P)-U3*(Q))/U3*(P), where P is the prime
  indicator on I=[N/2,N-2], Q=alpha*T is the mass-matched rough-semiprime
  parity twist, and U3* is the degeneracy-pruned cube-correlation root
  defined in the report.  Secondary endpoint rho3_G(N) is the same quantity
  for the Goldbach supports {m prime, N-m prime} vs scaled
  {m rough semiprime, N-m prime}.
  * U3 distinguishes / lead survives: |rho3|>=5% at the two largest interval
    scales with the same sign, >5 null sd under parity-label shuffle, and
    |rho3_G|>=5% at the largest Goldbach scale.
  * U3 blind / lead moves: |rho3|<=2% at the two largest interval scales,
    within 3 null sd, and |rho3_G|<=2% at the largest Goldbach scale.
  * Otherwise inconclusive.

All cube numerators are exact integers computed by the embedded C program
(integer arithmetic; OpenMP reduction over integers is order-independent).
Supports are odd, so positions are mapped m -> (m-1)/2, Z_{2N} -> Z_N,
which preserves every numerator exactly (asserted in the self-test);
normalisations still use M=2N.

Usage:  python3 directive16-B_u3_compute.py [--quick] [--out PATH]
Default output: directive16-B-u3-data.json next to this script.
Full run takes several minutes on 4 cores; --quick reduces scales/replicates.
"""
import argparse, itertools, json, math, os, subprocess, sys, tempfile, time
import numpy as np

SEED = 20261214
C2 = 0.6601618158468696  # twin-prime constant

C_SOURCE = r"""
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
/* Input: M K signed_mode, then K positions, then K weights (+1/-1) if signed.
   Output: total pruned u2 npairs psum_eligible
     total  = sum_{a,b in Z_M} P(a,b)^2,
              P(a,b)=sum_x f(x)f(x+a)f(x+b)f(x+a+b)
     pruned = sum over a not in {0,M/2}, b not in {0,a,-a,M/2} of
              (P(a,b)^2 - D(a,b)), D(a,b)=sum_x prod f(vertex)^2
     u2     = sum_h c(h)^2, c(h)=sum_x f(x+h)f(x)
     psum_eligible = sum of P(a,b) over the pruned (a,b) range
   Uses P(-a,b)=P(a,b) to halve the a loop. Exact integer arithmetic. */
int main(void){
 int M,K,signed_mode;
 if(scanf("%d %d %d",&M,&K,&signed_mode)!=3) return 1;
 int *pos=malloc(sizeof(int)*K); int *w=malloc(sizeof(int)*K);
 for(int i=0;i<K;i++){ if(scanf("%d",&pos[i])!=1) return 1; w[i]=1; }
 if(signed_mode) for(int i=0;i<K;i++){ if(scanf("%d",&w[i])!=1) return 1; }
 int H=M/2;
 long long *cnt=calloc(H+1,sizeof(long long));
 for(int i=0;i<K;i++) for(int j=0;j<K;j++){
   int h=pos[j]-pos[i]; if(h<0)h+=M; if(h<=H) cnt[h]++; }
 long long *off=malloc(sizeof(long long)*(H+2)); off[0]=0;
 for(int h=0;h<=H;h++) off[h+1]=off[h]+cnt[h];
 long long NP=off[H+1];
 int *A=malloc(sizeof(int)*NP); signed char *D=malloc(NP);
 long long *cur=malloc(sizeof(long long)*(H+1));
 memcpy(cur,off,sizeof(long long)*(H+1));
 for(int i=0;i<K;i++) for(int j=0;j<K;j++){
   int h=pos[j]-pos[i]; if(h<0)h+=M;
   if(h<=H){ long long p=cur[h]++; A[p]=pos[i]; D[p]=(signed char)(w[i]*w[j]); } }
 long long total=0,pruned=0,u2=0,psum=0;
 #pragma omp parallel reduction(+:total,pruned,u2,psum)
 {
  int *pcnt=calloc(M,sizeof(int));
  int *dcnt=signed_mode?calloc(M,sizeof(int)):NULL;
  int *seen=signed_mode?calloc(M,sizeof(int)):NULL;
  int *touched=malloc(sizeof(int)*M);
  #pragma omp for schedule(dynamic,1)
  for(int h=0;h<=H;h++){
   long long s=off[h], e=off[h+1];
   long long cf=0; for(long long i=s;i<e;i++) cf+=D[i];
   long long mult=(h==0||h==H)?1:2;
   u2 += mult*cf*cf;
   int nt=0; int marker=h+1;
   if(!signed_mode){
    for(long long i=s;i<e;i++){ int ai=A[i];
     for(long long j=s;j<e;j++){ int t=A[j]-ai; if(t<0)t+=M;
       if(pcnt[t]==0) touched[nt++]=t; pcnt[t]++; } }
    for(int i=0;i<nt;i++){ int t=touched[i]; long long p=pcnt[t];
      total+=mult*p*p;
      if(h!=0&&h!=H&&t!=0&&t!=h&&t!=M-h&&t!=H){
        pruned+=mult*(p*p-p); psum+=mult*p; }
      pcnt[t]=0; }
   } else {
    for(long long i=s;i<e;i++){ int ai=A[i]; int di=D[i];
     for(long long j=s;j<e;j++){ int t=A[j]-ai; if(t<0)t+=M;
       if(seen[t]!=marker){seen[t]=marker;touched[nt++]=t;pcnt[t]=0;dcnt[t]=0;}
       pcnt[t]+=di*D[j]; dcnt[t]++; } }
    for(int i=0;i<nt;i++){ int t=touched[i]; long long p=pcnt[t];
      total+=mult*p*p;
      if(h!=0&&h!=H&&t!=0&&t!=h&&t!=M-h&&t!=H){
        pruned+=mult*(p*p-(long long)dcnt[t]); psum+=mult*p; } }
   }
  }
  free(pcnt);free(dcnt);free(seen);free(touched);
 }
 printf("%lld %lld %lld %lld %lld\n",total,pruned,u2,NP,psum);
 return 0;
}
"""

# ---------------------------------------------------------------- utilities
def sieve(n):
    is_p = np.ones(n + 1, bool); is_p[:2] = False
    for i in range(2, int(n ** .5) + 1):
        if is_p[i]:
            is_p[i * i::i] = False
    return is_p

def cube_root(signed_value):
    return math.copysign(abs(signed_value) ** 0.125, signed_value)

class CubeCounter:
    def __init__(self):
        self.tmp = tempfile.mkdtemp(prefix="dyas-u3-")
        src = os.path.join(self.tmp, "cube.c"); exe = os.path.join(self.tmp, "cube")
        with open(src, "w") as fh:
            fh.write(C_SOURCE)
        for flags in (["cc", "-O3", "-fopenmp"], ["cc", "-O3"]):
            r = subprocess.run(flags + ["-o", exe, src],
                               capture_output=True, text=True)
            if r.returncode == 0:
                break
        else:
            raise RuntimeError("C compilation failed: " + r.stderr)
        self.exe = exe

    def run_raw(self, M, pos, w=None):
        """Exact numerators on Z_M for support pos (weights +-1 if given)."""
        pos = np.asarray(pos, dtype=np.int64)
        inp = f"{M} {len(pos)} {1 if w is not None else 0}\n" + \
              " ".join(map(str, pos.tolist())) + "\n"
        if w is not None:
            inp += " ".join(map(str, np.asarray(w).tolist())) + "\n"
        t0 = time.time()
        out = subprocess.check_output([self.exe], input=inp.encode()).decode()
        total, pruned, u2, npairs, psum = map(int, out.split())
        return dict(total=total, pruned=pruned, u2=u2, psum_eligible=psum,
                    seconds=round(time.time() - t0, 3))

    def run_odd(self, M, pos, w=None):
        """Support all odd in Z_M (M even): map to Z_{M/2}; numerators identical."""
        pos = np.asarray(pos, dtype=np.int64)
        assert np.all(pos % 2 == 1), "odd-support transform requires odd positions"
        return self.run_raw(M // 2, (pos - 1) // 2, w)

def summarise(M, K, scale, raw):
    """scale c: f = c * (signed/indicator support). Numerators scale as
    total,pruned -> c^8 ; u2 -> c^4 (pruned diagonal D also scales c^8)."""
    delta = scale * K / M
    c3 = scale ** 8 * raw["pruned"] / M ** 4
    u3_full = (scale ** 8 * raw["total"] / M ** 4) ** 0.125
    u3p = cube_root(c3)
    u2_full = (scale ** 4 * raw["u2"] / M ** 3) ** 0.25
    u2p_num = raw["u2"] - K * K  # remove h=0; valid for |w|=1 supports
    u2p = (scale ** 4 * u2p_num / M ** 3) ** 0.25 if u2p_num >= 0 else float("nan")
    return dict(K=int(K), scale=scale, delta=delta,
                U3_full=u3_full, U3_pruned=u3p, U2_full=u2_full, U2_pruned=u2p,
                ratio_U3_full=u3_full / delta if delta else None,
                ratio_U3_pruned=u3p / delta if delta else None,
                ratio_U2_pruned=u2p / delta if delta else None,
                F3_pruned=c3 / delta ** 8 if delta else None,
                F3_full=(u3_full / delta) ** 8 if delta else None,
                raw=raw)

def sequences(N, is_p):
    z = int(round(N ** (1 / 3)))
    while (z + 1) ** 3 <= N: z += 1
    while z ** 3 > N: z -= 1
    m = np.arange(N // 2, N - 1)          # I = [N/2, N-2]
    rough = np.ones(len(m), bool)
    for l in range(2, z + 1):
        if is_p[l]:
            rough &= (m % l != 0)
    prime = is_p[m]
    P, T, R = m[prime], m[rough & ~prime], m[rough]
    comp_prime = is_p[N - m]
    G = m[prime & comp_prime]
    S = m[rough & ~prime & comp_prime]
    L = m[rough & comp_prime]
    assert len(R) == len(P) + len(T) and len(L) == len(G) + len(S)
    return dict(z=z, m=m, rough=rough, prime=prime, P=P, T=T, R=R, G=G, S=S, L=L)

# ---------------------------------------------------------------- self-test
def brute(M, pos, w=None):
    f = np.zeros(M)
    f[np.asarray(pos)] = 1.0 if w is None else np.asarray(w, float)
    total = pruned = psum = 0
    idx = np.arange(M)
    for a in range(M):
        for b in range(M):
            p = float(np.sum(f * f[(idx + a) % M] * f[(idx + b) % M] *
                             f[(idx + a + b) % M]))
            d = float(np.sum((f * f) * (f * f)[(idx + a) % M] *
                             (f * f)[(idx + b) % M] * (f * f)[(idx + a + b) % M]))
            total += p * p
            if a not in (0, M // 2) and b not in (0, a, (-a) % M, M // 2):
                pruned += p * p - d; psum += p
    u2 = sum(float(np.sum(f[(idx + h) % M] * f)) ** 2 for h in range(M))
    return int(round(total)), int(round(pruned)), int(round(u2)), int(round(psum))

def self_test(counter):
    N = 128; is_p = sieve(N); sq = sequences(N, is_p); M = 2 * N
    lam_w = np.where(is_p[sq["R"]], -1, 1)
    for name, pos, w in [("P", sq["P"], None), ("T", sq["T"], None),
                         ("lambda", sq["R"], lam_w)]:
        raw = counter.run_odd(M, pos, w)
        bt, bp, bu, bs = brute(M, pos, w)
        assert (raw["total"], raw["pruned"], raw["u2"], raw["psum_eligible"]) == \
               (bt, bp, bu, bs), (name, raw, (bt, bp, bu, bs))
    return "brute-force agreement at N=128 for P, T, lambda (incl. odd transform)"

# ---------------------------------------------------------------- local factors
def rank_mod(rows, p):
    rows = [r[:] for r in rows]; rank = 0
    for col in range(4):
        piv = next((i for i in range(rank, len(rows)) if rows[i][col] % p), None)
        if piv is None: continue
        rows[rank], rows[piv] = rows[piv], rows[rank]
        inv = pow(rows[rank][col] % p, -1, p)
        rows[rank] = [(v * inv) % p for v in rows[rank]]
        for i in range(len(rows)):
            if i != rank and rows[i][col] % p:
                fct = rows[i][col]
                rows[i] = [(rows[i][j] - fct * rows[rank][j]) % p for j in range(4)]
        rank += 1
    return rank

def beta_cube(p):
    """Local factor at prime p for the 8 cube forms x+eps.h:
    Prob(all forms != 0 mod p) / (1-1/p)^8, by inclusion-exclusion."""
    verts = list(itertools.product([0, 1], repeat=3))
    s = 0.0
    for mask in range(256):
        rows = [[1] + list(verts[i]) for i in range(8) if mask >> i & 1]
        r = rank_mod(rows, p) if rows else 0
        s += ((-1) ** len(rows)) * p ** (-r)
    return s / (1 - 1 / p) ** 8

def local_factors():
    is_p = sieve(1000)
    primes = [int(p) for p in np.nonzero(is_p)[0]]
    betas = {p: beta_cube(p) for p in primes}
    prod_all = math.prod(betas.values())
    out = dict(beta={str(p): betas[p] for p in primes if p <= 47},
               product_all_primes_le_1000=prod_all, partial_products={})
    for z in (20, 25, 32, 40, 50, 64, 80, 101):
        partial = math.prod(b for p, b in betas.items() if p <= z)
        out["partial_products"][str(z)] = dict(
            product_le_z=partial, tail_ratio_full_over_partial=prod_all / partial)
    # signed count of rank-2 subsets: coefficient of l^-2 in beta_l - 1
    verts = list(itertools.product([0, 1], repeat=3))
    a2 = 0
    for mask in range(256):
        rows = [[1] + list(verts[i]) for i in range(8) if mask >> i & 1]
        if rows and rank_mod(rows, 1000003) == 2:
            a2 += (-1) ** len(rows)
    out["rank2_signed_count_a2"] = a2
    out["beta_minus_1_l2_coefficient"] = a2 - 28
    return out

# ---------------------------------------------------------------- main pieces
def typeI_and_residues(N, sq, alpha, gamma):
    z = sq["z"]
    def divisor_sums(pos, scale, dmax):
        return np.array([scale * np.count_nonzero(pos % d == 0)
                         for d in range(1, dmax + 1)], float)
    dmax = 10 * z
    sP = divisor_sums(sq["P"], 1.0, dmax)
    sQ = divisor_sums(sq["T"], alpha, dmax)
    sR = divisor_sums(sq["R"], 1.0, dmax)
    sGate = divisor_sums(sq["T"], gamma, dmax)
    logN = math.log(N)
    def block(sa, sb):
        diff = np.abs(sa - sb) / (2 * N) * logN   # density diff x logN
        return dict(
            d1_diff=float(diff[0]),
            max_2_to_z=float(diff[1:z].max()) if z > 2 else 0.0,
            max_zplus1_to_10z=float(diff[z:dmax].max()),
            argmax_zplus1_to_10z=int(z + 1 + diff[z:dmax].argmax()))
    residues = {}
    for l in (3, 5, 7, 11, 13):
        if l > z: continue
        def rms(pos, scale):
            counts = np.array([scale * np.count_nonzero(pos % l == r)
                               for r in range(1, l)], float)
            mean = counts.mean()
            return float(np.sqrt(np.mean((counts - mean) ** 2)) / mean)
        residues[str(l)] = dict(P_rms_rel=rms(sq["P"], 1.0),
                                Q_rms_rel=rms(sq["T"], alpha),
                                R_rms_rel=rms(sq["R"], 1.0),
                                gate_rms_rel=rms(sq["T"], gamma))
    return dict(P_vs_Q=block(sP, sQ), R_vs_gate=block(sR, sGate),
                residue_rms_relative=residues)

def null_shuffle(counter, N, support, k_small, scale_small, reps, rng):
    """Shuffle parity labels on `support`: random subset of size k_small
    (prime analogue, scale 1) vs scaled complement (twist analogue).
    Returns per-replicate rho values for pruned/full U3 and pruned U2."""
    M = 2 * N; K = len(support); k_big = K - k_small
    rows = []
    for _ in range(reps):
        perm = rng.permutation(K)
        small = np.sort(support[perm[:k_small]])
        big = np.sort(support[perm[k_small:]])
        a = summarise(M, k_small, 1.0, counter.run_odd(M, small))
        b = summarise(M, k_big, scale_small, counter.run_odd(M, big))
        rows.append(dict(
            rho3_pruned=(a["ratio_U3_pruned"] - b["ratio_U3_pruned"]) / a["ratio_U3_pruned"],
            rho3_full=(a["ratio_U3_full"] - b["ratio_U3_full"]) / a["ratio_U3_full"],
            rho2_pruned=(a["ratio_U2_pruned"] - b["ratio_U2_pruned"]) / a["ratio_U2_pruned"],
            ratio_U3_pruned_small=a["ratio_U3_pruned"],
            ratio_U3_pruned_big=b["ratio_U3_pruned"]))
    def agg(key):
        v = np.array([r[key] for r in rows])
        return dict(mean=float(v.mean()), sd=float(v.std(ddof=1)) if reps > 1 else 0.0,
                    min=float(v.min()), max=float(v.max()))
    return dict(reps=reps, rows=rows,
                rho3_pruned=agg("rho3_pruned"), rho3_full=agg("rho3_full"),
                rho2_pruned=agg("rho2_pruned"))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--quick", action="store_true")
    ap.add_argument("--out", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "directive16-B-u3-data.json"))
    args = ap.parse_args()
    counter = CubeCounter()
    rng = np.random.default_rng(SEED)
    data = dict(seed=SEED, self_test=self_test(counter),
                local_factors=local_factors(), interval=[], goldbach=[],
                null_interval={}, null_goldbach={}, null_lambda_sign={})
    print(data["self_test"], flush=True)

    interval_N = [8192, 16384] if args.quick else [8192, 16384, 32768, 65536, 131072]
    max_N = max(interval_N + [1048576])
    is_p_all = sieve(max_N)

    for N in interval_N:
        sq = sequences(N, is_p_all); M = 2 * N
        alpha = len(sq["P"]) / len(sq["T"])       # Q = alpha*T, mass = P
        gamma = len(sq["R"]) / len(sq["T"])       # gate = gamma*T, mass = R
        row = dict(N=N, z=sq["z"], M=M, alpha=alpha, gamma=gamma,
                   logN=math.log(N))
        row["P"] = summarise(M, len(sq["P"]), 1.0, counter.run_odd(M, sq["P"]))
        row["Q_twist"] = summarise(M, len(sq["T"]), alpha, counter.run_odd(M, sq["T"]))
        row["rho3_pruned"] = (row["P"]["ratio_U3_pruned"] -
                              row["Q_twist"]["ratio_U3_pruned"]) / row["P"]["ratio_U3_pruned"]
        row["rho3_full"] = (row["P"]["ratio_U3_full"] -
                            row["Q_twist"]["ratio_U3_full"]) / row["P"]["ratio_U3_full"]
        row["rho2_pruned"] = (row["P"]["ratio_U2_pruned"] -
                              row["Q_twist"]["ratio_U2_pruned"]) / row["P"]["ratio_U2_pruned"]
        row["logN_times_delta_U3_pruned"] = math.log(N) * (
            row["P"]["U3_pruned"] - row["Q_twist"]["U3_pruned"])
        if N <= 65536:
            raw_R = counter.run_odd(M, sq["R"])
            row["R"] = summarise(M, len(sq["R"]), 1.0, raw_R)
            row["gate_gammaT"] = summarise(M, len(sq["T"]), gamma,
                                           row["Q_twist"]["raw"])
            row["rho3_R_vs_gate"] = (row["R"]["ratio_U3_pruned"] -
                row["gate_gammaT"]["ratio_U3_pruned"]) / row["R"]["ratio_U3_pruned"]
            lam_w = np.where(is_p_all[sq["R"]], -1, 1)
            raw_lam = counter.run_odd(M, sq["R"], lam_w)
            mu = (len(sq["T"]) - len(sq["P"])) / len(sq["R"])  # mean sign on R
            row["lambda"] = dict(
                raw=raw_lam, mean_sign_on_R=mu,
                C3_pruned=raw_lam["pruned"] / M ** 4,
                U3_pruned_signed_root=cube_root(raw_lam["pruned"] / M ** 4),
                U2_full=(raw_lam["u2"] / M ** 3) ** 0.25,
                mean_sign_prediction_C3=mu ** 8 * row["R"]["F3_pruned"] *
                    row["R"]["delta"] ** 8)
        row["typeI"] = typeI_and_residues(N, sq, alpha, gamma)
        data["interval"].append(row)
        print(f"interval N={N} rho3={row['rho3_pruned']:+.4%} "
              f"rho3_full={row['rho3_full']:+.4%} rho2={row['rho2_pruned']:+.4%}",
              flush=True)

    gold_N = [65536, 262144] if args.quick else \
        [65536, 131072, 262144, 524288, 1048576]
    for N in gold_N:
        sq = sequences(N, is_p_all); M = 2 * N
        alpha_G = len(sq["G"]) / len(sq["S"])
        W = N / math.log(N) ** 2   # N a power of 2: no odd prime divisors
        row = dict(N=N, z=sq["z"], M=M, alpha_G=alpha_G, W=W,
                   G=len(sq["G"]), S=len(sq["S"]), L=len(sq["L"]),
                   G_over_W=len(sq["G"]) / W, S_over_W=len(sq["S"]) / W,
                   gate_2S_over_W=2 * len(sq["S"]) / W,
                   heuristic=dict(G_over_W=C2, S_over_W=C2 * math.log(2),
                                  gate_2S_over_W=2 * C2 * math.log(2)))
        row["Gsup"] = summarise(M, len(sq["G"]), 1.0, counter.run_odd(M, sq["G"]))
        row["Ssup_twist"] = summarise(M, len(sq["S"]), alpha_G,
                                      counter.run_odd(M, sq["S"]))
        row["rho3_pruned"] = (row["Gsup"]["ratio_U3_pruned"] -
            row["Ssup_twist"]["ratio_U3_pruned"]) / row["Gsup"]["ratio_U3_pruned"]
        row["rho2_pruned"] = (row["Gsup"]["ratio_U2_pruned"] -
            row["Ssup_twist"]["ratio_U2_pruned"]) / row["Gsup"]["ratio_U2_pruned"]
        data["goldbach"].append(row)
        print(f"goldbach N={N} G={row['G']} S={row['S']} "
              f"rho3={row['rho3_pruned']:+.4%}", flush=True)

    # ---- null models: parity-label shuffle on the rough support
    null_plan = [(32768, 4)] if args.quick else [(32768, 24), (65536, 6)]
    for N, reps in null_plan:
        sq = sequences(N, is_p_all)
        alpha = len(sq["P"]) / len(sq["T"])
        data["null_interval"][str(N)] = null_shuffle(
            counter, N, sq["R"], len(sq["P"]), alpha, reps, rng)
        print(f"null interval N={N} reps={reps} "
              f"sd rho3={data['null_interval'][str(N)]['rho3_pruned']['sd']:.4%}",
              flush=True)
    for N, reps in ([(262144, 4)] if args.quick else [(262144, 12)]):
        sq = sequences(N, is_p_all)
        alpha_G = len(sq["G"]) / len(sq["S"])
        data["null_goldbach"][str(N)] = null_shuffle(
            counter, N, sq["L"], len(sq["G"]), alpha_G, reps, rng)
        print(f"null goldbach N={N} reps={reps} "
              f"sd rho3={data['null_goldbach'][str(N)]['rho3_pruned']['sd']:.4%}",
              flush=True)
    # lambda sign shuffle (small scale; signed counter is the expensive one)
    N = 16384; sq = sequences(N, is_p_all); M = 2 * N
    reps = 2 if args.quick else 6
    vals = []
    base_w = np.where(is_p_all[sq["R"]], -1, 1)
    for _ in range(reps):
        w = rng.permutation(base_w)
        raw = counter.run_odd(M, sq["R"], w)
        vals.append(raw["pruned"] / M ** 4)
    data["null_lambda_sign"][str(N)] = dict(
        reps=reps, C3_pruned_values=vals,
        mean=float(np.mean(vals)), sd=float(np.std(vals, ddof=1)))
    print(f"null lambda sign N={N} reps={reps}", flush=True)

    with open(args.out, "w") as fh:
        json.dump(data, fh, indent=1)
    print("wrote", args.out)

if __name__ == "__main__":
    main()
