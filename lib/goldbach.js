// Shared number theory for DYAS. Definitions used everywhere on the site:
//   r(n) = #{ (p,q) prime : p <= q, p + q = n }   (unordered partitions)
// Hardy–Littlewood prediction (PREDICTED, not proved):
//   r(n) ~ C2 * prod_{p | n, p > 2} (p-1)/(p-2) * n / (ln n)^2
// where C2 = 0.6601618158... is the twin-prime constant. (The ordered count
// R(n) = #{p+q=n} is ~2r(n), hence the familiar 2*C2 form in the literature.)

export const C2 = 0.6601618158468696;

export function sieve(limit) {
  const isPrime = new Uint8Array(limit + 1).fill(1);
  if (limit >= 0) isPrime[0] = 0;
  if (limit >= 1) isPrime[1] = 0;
  for (let p = 2; p * p <= limit; p++) {
    if (isPrime[p]) for (let m = p * p; m <= limit; m += p) isPrime[m] = 0;
  }
  const primes = [];
  for (let i = 2; i <= limit; i++) if (isPrime[i]) primes.push(i);
  return { isPrime, primes };
}

export function distinctPrimeFactors(n, primes) {
  const out = [];
  let x = n;
  for (const p of primes) {
    if (p * p > x) break;
    if (x % p === 0) { out.push(p); while (x % p === 0) x /= p; }
  }
  if (x > 1) out.push(x);
  return out;
}

// Singular-series factor prod_{p|n, p>2} (p-1)/(p-2). Multiples of 3 get x2,
// which is why the comet splits into bands.
export function singularFactor(n, primes) {
  let f = 1;
  for (const p of distinctPrimeFactors(n, primes)) {
    if (p > 2) f *= (p - 1) / (p - 2);
  }
  return f;
}

export function hlPrediction(n, primes) {
  if (n < 4) return 0;
  const ln = Math.log(n);
  return C2 * singularFactor(n, primes) * n / (ln * ln);
}

// All unordered partitions of even n, plus r(n) and the minimal prime.
export function partitions(n) {
  const { isPrime, primes } = sieve(n);
  const pairs = [];
  for (const p of primes) {
    if (p > n / 2) break;
    if (isPrime[n - p]) pairs.push([p, n - p]);
  }
  return { pairs, r: pairs.length, minimalPrime: pairs.length ? pairs[0][0] : null,
           prediction: hlPrediction(n, primes), factor: singularFactor(n, primes) };
}

export const fmt = (x) => x == null ? '—' : Number(x).toLocaleString('en-IN');
