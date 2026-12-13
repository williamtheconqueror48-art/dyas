// DYAS Goldbach calculator core — arbitrary precision (BigInt throughout).
//
// Honesty labels:
//  - Primality below DETERMINISTIC_BOUND is DETERMINISTIC: Miller–Rabin with
//    the first 13 prime bases is proved exact for n < 3,317,044,064,679,887,
//    385,961,981 (Sorenson & Webster 2015, extending Jaeschke 1993).
//  - Above that bound primality is PROBABLE: Baillie–PSW (strong Miller–Rabin
//    base 2 + strong Lucas test; no counterexample known at any size) plus
//    k additional Miller–Rabin rounds with random bases, recorded in the
//    result. A composite passes k independent random-base rounds with
//    probability < 4^-k.
//  - Finding a pair for one N checks that instance. It does not prove the
//    conjecture, which is a claim about every even N.

import { C2, sieve } from './goldbach.js';

export const DETERMINISTIC_BOUND = 3317044064679887385961981n; // 3.317…e24
export const DET_BASES = [2n, 3n, 5n, 7n, 11n, 13n, 17n, 19n, 23n, 29n, 31n, 37n, 41n];
export const MAX_DIGITS = 5000;
export const TRIAL_FACTOR_BOUND = 100000; // singular-series partial factorisation
// No search ceiling: candidate primes p are generated indefinitely
// (segmented sieve, then BigInt stepping beyond 2^53) until a pair is
// found, the user cancels, or p passes N/2 — a complete search.

const SMALL_PRIMES = sieve(100000).primes; // Numbers, for trial division / p candidates

export function parseEvenInput(raw) {
  const cleaned = String(raw ?? '').replace(/[\s,_]/g, '');
  if (!cleaned) return { error: 'Type an even integer — any size, commas and spaces are stripped.' };
  if (!/^\d+$/.test(cleaned)) {
    return { error: 'That is not a non-negative integer. Digits only (commas, spaces and underscores are stripped).' };
  }
  const digits = cleaned.replace(/^0+(?=\d)/, '');
  if (digits.length > MAX_DIGITS) {
    return { error: `${digits.length.toLocaleString('en-IN')} digits is beyond this calculator's ${MAX_DIGITS.toLocaleString('en-IN')}-digit cap — primality testing at that size belongs in a dedicated tool, not a browser tab.` };
  }
  const n = BigInt(digits);
  if (n <= 2n) return { error: 'Goldbach starts above 2: the smallest case is 4 = 2 + 2.' };
  if (n % 2n === 1n) {
    return {
      error: `${groupDigits(digits)} is odd. Binary Goldbach is about even N. The odd form — every odd N > 5 is a sum of three primes (ternary Goldbach) — is PROVED (Helfgott, 2013). Try N−1 or N+1.`,
      odd: true,
    };
  }
  return { n, digits };
}

export function groupDigits(s) {
  // Indian grouping for display of moderate lengths; plain for huge.
  if (s.length > 40) return s;
  return Number(s.length <= 15 ? s : 0) && s.length <= 15
    ? Number(s).toLocaleString('en-IN')
    : s.replace(/\B(?=(\d{3})+(?!\d))/g, ',');
}

function modPow(base, exp, mod) {
  let result = 1n;
  let b = base % mod;
  let e = exp;
  while (e > 0n) {
    if (e & 1n) result = (result * b) % mod;
    b = (b * b) % mod;
    e >>= 1n;
  }
  return result;
}

// One strong Miller–Rabin round. Returns true if n is a strong probable
// prime to base a (or a is a multiple of n, which is uninformative).
export function millerRabinRound(n, a) {
  a %= n;
  if (a === 0n) return true;
  let d = n - 1n;
  let s = 0n;
  while ((d & 1n) === 0n) { d >>= 1n; s += 1n; }
  let x = modPow(a, d, n);
  if (x === 1n || x === n - 1n) return true;
  for (let r = 1n; r < s; r += 1n) {
    x = (x * x) % n;
    if (x === n - 1n) return true;
  }
  return false;
}

function jacobi(a, n) {
  // n odd positive.
  a = ((a % n) + n) % n;
  let result = 1;
  while (a !== 0n) {
    while ((a & 1n) === 0n) {
      a >>= 1n;
      const nmod8 = n % 8n;
      if (nmod8 === 3n || nmod8 === 5n) result = -result;
    }
    [a, n] = [n, a];
    if (a % 4n === 3n && n % 4n === 3n) result = -result;
    a %= n;
  }
  return n === 1n ? result : 0;
}

// Strong Lucas probable-prime test with Selfridge parameter choice
// (the Lucas half of Baillie–PSW).
export function strongLucas(n) {
  // Perfect square check first (Lucas test needs non-square).
  const root = bigIntSqrt(n);
  if (root * root === n) return false;
  let D = 5n;
  for (;;) {
    const j = jacobi(D, n);
    if (j === -1) break;
    if (j === 0) return D < 0n ? -D === n : D === n; // |D| = n means prime factor found unless equal
    D = D > 0n ? -(D + 2n) : -(D - 2n); // 5, -7, 9, -11, 13, …
    if (D > 1000000n || D < -1000000n) return false; // unreachable in practice
  }
  const P = 1n;
  const Q = (1n - D) / 4n;
  let d = n + 1n;
  let s = 0;
  while ((d & 1n) === 0n) { d >>= 1n; s += 1; }
  // Binary Lucas sequences U_d, V_d, Q^d (mod n).
  let U = 1n, V = P, Qk = Q;
  const bits = d.toString(2);
  const mod = (x) => ((x % n) + n) % n;
  for (let i = 1; i < bits.length; i++) {
    // Double: U_2k = U_k V_k ; V_2k = V_k^2 − 2 Q^k ; Q^2k = (Q^k)^2
    U = mod(U * V);
    V = mod(V * V - 2n * Qk);
    Qk = mod(Qk * Qk);
    if (bits[i] === '1') {
      // Advance: U_{k+1} = (P U_k + V_k)/2 ; V_{k+1} = (D U_k + P V_k)/2
      let U2 = P * U + V;
      let V2 = D * U + P * V;
      if (U2 & 1n) U2 += n;
      if (V2 & 1n) V2 += n;
      U = mod(U2 / 2n);
      V = mod(V2 / 2n);
      Qk = mod(Qk * Q);
    }
  }
  if (U === 0n || V === 0n) return true;
  for (let r = 1; r < s; r++) {
    V = mod(V * V - 2n * Qk);
    Qk = mod(Qk * Qk);
    if (V === 0n) return true;
  }
  return false;
}

export function bigIntSqrt(n) {
  if (n < 2n) return n;
  let x = 1n << BigInt(Math.ceil(n.toString(2).length / 2));
  let y = (x + n / x) >> 1n;
  while (y < x) { x = y; y = (x + n / x) >> 1n; }
  return x;
}

function randomBase(n) {
  // Uniform-ish base in [2, n−2] from crypto randomness; recorded by caller.
  const bits = n.toString(2).length;
  const bytes = Math.ceil(bits / 8);
  const buf = new Uint8Array(bytes);
  globalThis.crypto.getRandomValues(buf);
  let a = 0n;
  for (const byte of buf) a = (a << 8n) | BigInt(byte);
  return 2n + (a % (n - 3n));
}

// Full primality verdict with honest label.
// Returns { prime, deterministic, method, bases: [strings], rounds }
export function primality(n, extraRounds = 16) {
  if (n < 2n) return { prime: false, deterministic: true, method: 'trivial', bases: [] };
  for (const p of SMALL_PRIMES) {
    const bp = BigInt(p);
    if (bp * bp > n) return { prime: true, deterministic: true, method: `trial division to √n (complete)`, bases: [] };
    if (n % bp === 0n) return { prime: n === bp, deterministic: true, method: `trial division (divisor ${p})`, bases: [] };
    if (p > 1000) break; // small-factor screen only; MR decides the rest
  }
  if (n < DETERMINISTIC_BOUND) {
    for (const a of DET_BASES) {
      if (!millerRabinRound(n, a)) {
        return { prime: false, deterministic: true, method: 'deterministic Miller–Rabin (first 13 prime bases, exact below 3.317×10²⁴)', bases: DET_BASES.map(String) };
      }
    }
    return { prime: true, deterministic: true, method: 'deterministic Miller–Rabin (first 13 prime bases, exact below 3.317×10²⁴)', bases: DET_BASES.map(String) };
  }
  // Beyond the deterministic bound: Baillie–PSW + random-base rounds.
  if (!millerRabinRound(n, 2n)) {
    return { prime: false, deterministic: false, method: 'Miller–Rabin base 2 (witness found: certainly composite)', bases: ['2'] };
  }
  if (!strongLucas(n)) {
    return { prime: false, deterministic: false, method: 'strong Lucas test (witness found: certainly composite)', bases: ['2'] };
  }
  const bases = ['2'];
  for (let i = 0; i < extraRounds; i++) {
    const a = randomBase(n);
    bases.push(a.toString());
    if (!millerRabinRound(n, a)) {
      return { prime: false, deterministic: false, method: `Miller–Rabin (witness found: certainly composite)`, bases };
    }
  }
  return {
    prime: true, deterministic: false, bases,
    method: `Baillie–PSW (Miller–Rabin base 2 + strong Lucas; no counterexample known) + ${extraRounds} random-base Miller–Rabin rounds — probable prime, composite-pass probability < 4^-${extraRounds}`,
  };
}

// Fast screen for q = N − p during search. With `screen` (N mod l for odd
// primes l ≤ 1000, precomputed once per search), q mod l is Number
// arithmetic — (N mod l − p mod l) mod l — so most composite q are killed
// without BigInt division at any digit count. Survivors go to primality().
// Returns verdict or null if certainly composite.
const SCREEN_PRIMES = SMALL_PRIMES.filter((p) => p >= 3 && p <= 1000);
function makeScreen(N) {
  return SCREEN_PRIMES.map((l) => Number(N % BigInt(l)));
}
function candidateVerdict(q, p, screen) {
  if (screen && q > 1000n) {
    for (let i = 0; i < SCREEN_PRIMES.length; i++) {
      const l = SCREEN_PRIMES[i];
      if ((screen[i] - Number(p % BigInt(l)) + l) % l === 0) return null; // l | q, q > l
    }
  } else {
    for (const l of SCREEN_PRIMES) {
      if (q % BigInt(l) === 0n) return q === BigInt(l) ? primality(q) : null;
    }
  }
  const v = primality(q);
  return v.prime ? v : null;
}

// Odd prime candidates, generated indefinitely — there is no ceiling.
// Three regimes, all exact while p is in Number range:
//  1. the pre-sieved primes to 100,000;
//  2. a segmented sieve in blocks beyond that (base primes extended as
//     sqrt(block end) grows), exact for p < 2^53;
//  3. beyond 2^53, odd BigInt stepping with primality() deciding p itself
//     (deterministic below 3.317×10^24, probable above — the returned
//     pVerdict carries that label; reaching this regime would need
//     ~10^15 candidates tested, so it is a correctness backstop, not a
//     practical path).
// `startAfter` (BigInt, default 2n) resumes the search above a bound —
// used by tests to exercise the beyond-any-old-ceiling code path.
export function* oddPrimeCandidates(startAfter = 2n) {
  for (const pNum of SMALL_PRIMES) {
    if (pNum === 2) continue;
    const p = BigInt(pNum);
    if (p > startAfter) yield p;
  }
  // Segmented sieve from max(100001, first odd > startAfter).
  let low = startAfter >= 100001n ? startAfter + 1n : 100001n;
  if ((low & 1n) === 0n) low += 1n;
  const BLOCK = 1 << 20; // numbers per block (odds only stored)
  let basePrimes = SMALL_PRIMES;
  let baseLimit = 100000;
  while (low + BigInt(BLOCK) <= BigInt(Number.MAX_SAFE_INTEGER)) {
    const lowNum = Number(low);
    const highNum = lowNum + BLOCK; // exclusive
    const need = Math.ceil(Math.sqrt(highNum)) + 1;
    if (need > baseLimit) {
      baseLimit = need * 2;
      basePrimes = sieve(baseLimit).primes;
    }
    const size = Math.ceil((highNum - lowNum) / 2);
    const isPrime = new Uint8Array(size).fill(1);
    for (const bp of basePrimes) {
      if (bp === 2) continue;
      if (bp * bp >= highNum) break;
      // First odd multiple of bp in [lowNum, highNum), at least bp*bp.
      let start = Math.max(bp * bp, Math.ceil(lowNum / bp) * bp);
      if ((start & 1) === 0) start += bp;
      for (let m = start; m < highNum; m += 2 * bp) {
        isPrime[(m - lowNum) / 2] = 0;
      }
    }
    for (let i = 0; i < size; i++) {
      if (isPrime[i]) yield BigInt(lowNum + 2 * i);
    }
    low = BigInt(highNum);
    if ((low & 1n) === 0n) low += 1n;
  }
  // Beyond 2^53: BigInt stepping, primality() decides each candidate.
  let c = low;
  for (;;) {
    if (primality(c).prime) yield c;
    c += 2n;
  }
}

// Search the minimal prime p (smallest prime with N − p prime).
// p = 2 only works for N = 4; for N > 4 both primes are odd, so p runs
// over odd primes upward with NO ceiling: the search ends only when a
// pair is found, the caller cancels (options.signal, an AbortSignal), or
// p passes N/2 — a complete search, reported as `exhausted`, which (the
// composite verdicts being witness-certain) would be a counterexample,
// not a search limit. Async + time-chunked (~40ms slices) so huge inputs
// don't freeze the tab; onProgress receives { steps, currentP, elapsedMs }.
// Second argument may be an options object or a bare onProgress function.
export async function findMinimalPair(N, options = {}) {
  const { onProgress, signal, startAfter = 2n } =
    typeof options === 'function' ? { onProgress: options } : options;
  const t0 = performance.now();
  if (N === 4n) {
    return { p: 2n, q: 2n, steps: 1, ms: performance.now() - t0, qVerdict: primality(2n), pVerdict: primality(2n) };
  }
  let steps = 0;
  let lastYield = t0;
  let currentP = null;
  const screen = makeScreen(N);
  for (const p of oddPrimeCandidates(startAfter)) {
    if (signal?.aborted) {
      return { p: null, q: null, steps, currentP, cancelled: true, ms: performance.now() - t0 };
    }
    if (p > N / 2n) break;
    currentP = p;
    steps += 1;
    const q = N - p;
    const verdict = candidateVerdict(q, p, screen);
    if (verdict) {
      return { p, q, steps, ms: performance.now() - t0, qVerdict: verdict, pVerdict: primality(p) };
    }
    const now = performance.now();
    if (now - lastYield >= 40) {
      if (signal?.aborted) {
        return { p: null, q: null, steps, currentP, cancelled: true, ms: now - t0 };
      }
      onProgress?.({ steps, currentP: p.toString(), elapsedMs: now - t0 });
      await new Promise((r) => setTimeout(r, 0));
      lastYield = performance.now();
      if (signal?.aborted) {
        return { p: null, q: null, steps, currentP, cancelled: true, ms: performance.now() - t0 };
      }
    }
  }
  return { p: null, q: null, steps, currentP, exhausted: true, ms: performance.now() - t0 };
}

// Singular-series factor from odd prime divisors of N, by trial division to
// TRIAL_FACTOR_BOUND. Partial factorisation is stated: if the residual is
// composite with all factors above the bound, the true factor is larger
// (every term (p−1)/(p−2) > 1), so the prediction is a lower bound.
export function singularSeriesPartial(N) {
  let residual = N;
  const factors = [];
  for (const p of SMALL_PRIMES) {
    if (p > TRIAL_FACTOR_BOUND) break;
    const bp = BigInt(p);
    if (bp * bp > residual) break;
    if (residual % bp === 0n) {
      factors.push(p);
      while (residual % bp === 0n) residual /= bp;
    }
  }
  let complete = residual === 1n;
  let residualPrime = false;
  if (!complete && residual > 1n) {
    // If trial division reached √residual, residual is prime; else test it.
    const reachedSqrt = BigInt(TRIAL_FACTOR_BOUND) ** 2n >= residual;
    if (reachedSqrt || primality(residual, 8).prime) {
      residualPrime = true;
      complete = true;
      if (residual <= BigInt(Number.MAX_SAFE_INTEGER)) factors.push(Number(residual));
      else factors.push(residual.toString());
    }
  }
  let factor = 1;
  for (const f of factors) {
    const p = typeof f === 'number' ? f : Number(BigInt(f) > 10n ** 15n ? 10n ** 15n : BigInt(f));
    if (p > 2) factor *= (p - 1) / (p - 2);
  }
  return { factors: factors.map(String), factor, complete, residualPrime, residual: residual.toString() };
}

// ln N and log10 N for arbitrary-precision N, from its decimal string.
export function logApprox(digits) {
  const head = Number(digits.slice(0, 15));
  const headDigits = Math.min(15, digits.length);
  const log10N = Math.log10(head) + (digits.length - headDigits);
  return { log10N, lnN: log10N * Math.LN10 };
}

// Hardy–Littlewood predicted r(N) (unordered) in scientific notation.
export function hlPredictionBig(digits, factor) {
  const { log10N, lnN } = logApprox(digits);
  const log10r = Math.log10(C2 * factor) + log10N - 2 * Math.log10(lnN);
  const exp = Math.floor(log10r);
  const mantissa = 10 ** (log10r - exp);
  return { mantissa, exp, lnN, log10N };
}

// Lean 4 certificate snippet for one instance. Tiers by size, honestly,
// with kernel timings measured on this machine (13 Dec 2026):
//  N ≤ 10^10: exact proof term, `decide +kernel` trial-divides to √q in
//             the kernel (plain `decide` hits maxRecDepth). Measured:
//             N≈10^7 <1s, N≈10^9 ~18s, N≈10^12 >4min (abandoned) — so
//             10^10 (~1min) is the stated ceiling.
//  N > 10^10: statement + pair + Miller–Rabin data. NOT a kernel proof;
//             primality is still deterministic-exact below 3.317×10^24,
//             probable above it, and the snippet says which.
export function leanSnippet(N, p, q, qVerdict) {
  const nS = N.toString(), pS = p.toString(), qS = q.toString();
  if (N <= 10000000000n) {
    const decide = 'by decide +kernel';
    const note = N <= 10000000n
      ? '-- Kernel-checked: `decide +kernel` evaluates Dyas.isPrimeB (trial\n-- division to √q), and Dyas.isPrimeB_iff_prime (proved in the repo)\n-- turns it into Prime. Measured <1s at this size.'
      : '-- Kernel-checked: `decide +kernel` trial-divides to √q inside the\n-- kernel (plain `decide` hits maxRecDepth). Measured ~18s at N≈10^9,\n-- ~1min near the 10^10 ceiling. The proof term itself is exact.';
    return `-- DYAS Goldbach instance certificate — N = ${nS}
-- Checking one instance is not proving the conjecture (open since 1742).
-- Requires the DYAS formalisation: github.com/williamtheconqueror48-art/dyas
-- (formalisation/ — core Lean 4, no Mathlib).
import Dyas.Basic

${note}
theorem goldbach_instance :
    ∃ p q : Nat, Dyas.Prime p ∧ Dyas.Prime q ∧ p + q = ${nS} :=
  ⟨${pS}, ${qS},
    (Dyas.isPrimeB_iff_prime ${pS}).mp (${decide}),
    (Dyas.isPrimeB_iff_prime ${qS}).mp (${decide}),
    by decide⟩
`;
  }
  const bases = (qVerdict?.bases || []).join(', ');
  return `-- DYAS Goldbach instance data — N = ${nS} (${nS.length} digits)
-- NOT A KERNEL PROOF. Kernel trial division to √q is infeasible at
-- this size (measured >4min already at N≈10^12), so no theorem is claimed.
-- What follows is the statement, the pair found, and the Miller–Rabin
-- evidence. Checking one instance is not proving the conjecture.
import Dyas.Basic

def goldbachInstance : Prop :=
  ∃ p q : Nat, Dyas.Prime p ∧ Dyas.Prime q ∧ p + q = ${nS}

/-- The pair found by the DYAS calculator (minimal prime p). -/
def candidateP : Nat := ${pS}
def candidateQ : Nat := ${qS}

-- candidateP + candidateQ = N  (kernel-checkable: addition is cheap)
example : candidateP + candidateQ = ${nS} := by decide +kernel

-- Primality evidence for candidateQ (${qVerdict?.deterministic ? 'deterministic Miller–Rabin, exact below 3.317×10^24' : 'probable prime: Baillie–PSW + random-base Miller–Rabin'}):
-- ${qVerdict?.method || 'see calculator'}
-- Miller–Rabin bases used: ${bases || '(trial division)'}
-- A Pratt / ECPP certificate would make primality kernel-checkable at
-- this size; DYAS does not generate one, and says so.
`;
}
