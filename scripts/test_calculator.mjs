// Calculator tests: node scripts/test_calculator.mjs
import assert from 'node:assert';
import {
  parseEvenInput, primality, findMinimalPair, singularSeriesPartial,
  hlPredictionBig, leanSnippet, oddPrimeCandidates,
} from '../lib/calculator.js';
import { sieve } from '../lib/goldbach.js';

// Primality: Carmichael, strong pseudoprimes, known primes.
assert.equal(primality(561n).prime, false);
assert.equal(primality(2047n).prime, false); // spsp base 2
assert.equal(primality(3215031751n).prime, false); // spsp bases 2,3,5,7
assert.equal(primality(3825123056546413051n).prime, false); // spsp first 9 primes
assert.equal(primality(2305843009213693951n).prime, true); // Mersenne prime 2^61−1
assert.equal(primality(2305843009213693951n).deterministic, true);
const bigPrime = 10n ** 100n + 267n; // known prime 10^100+267
const bp = primality(bigPrime);
assert.equal(bp.prime, true);
assert.equal(bp.deterministic, false); // beyond 3.317e24: probable, labelled

// Parsing / validation.
assert.ok(parseEvenInput('101').error.includes('odd'));
assert.ok(parseEvenInput('abc').error);
assert.ok(parseEvenInput('2').error);
assert.ok(parseEvenInput('').error);
assert.equal(parseEvenInput('1,000,000').n, 1000000n);
assert.equal(parseEvenInput(' 100 ').n, 100n);

// Pairs.
for (const s of ['4', '100', '1000000000000000002', '1' + '0'.repeat(98) + '2']) {
  const { n } = parseEvenInput(s);
  const r = await findMinimalPair(n);
  assert.ok(r.p, `pair for ${s.slice(0, 20)}`);
  assert.equal(r.p + r.q, n);
  assert.equal(primality(r.q).prime, true);
  console.log(`N=${s.length <= 22 ? s : s.length + ' digits'}  p=${r.p}  steps=${r.steps}  ms=${r.ms.toFixed(1)}  deterministic=${r.qVerdict.deterministic}`);
}
const r100 = await findMinimalPair(100n);
assert.equal(r100.p, 3n); // minimal-prime convention: 3+97, not 47+53

// Singular series / prediction.
const sing = singularSeriesPartial(1000000000000000002n);
assert.equal(sing.complete, true);
assert.ok(sing.factor > 2); // divisible by 3
const partial = singularSeriesPartial(10n ** 99n + 2n);
assert.equal(partial.complete, false); // residual unfactored: stated partial
const hl = hlPredictionBig('1' + '0'.repeat(99), 2);
assert.ok(hl.exp > 90);

// Lean snippets by tier.
assert.ok(leanSnippet(100n, 3n, 97n, primality(97n)).includes('theorem goldbach_instance'));
const huge = leanSnippet(10n ** 99n + 2n, 839n, 10n ** 99n + 2n - 839n, bp);
assert.ok(huge.includes('NOT A KERNEL PROOF'));
assert.ok(!huge.includes('theorem goldbach_instance'));

// No search ceiling: candidate generation crosses the old limits exactly.
// (The old code iterated a 100,000 sieve under a nominal 10^7 ceiling.)
{
  const expected = sieve(300000).primes.filter((p) => p > 2).map(BigInt);
  const got = [];
  for (const p of oddPrimeCandidates()) {
    if (p > 300000n) break;
    got.push(p);
  }
  assert.deepEqual(got, expected); // exact across the 100,000 sieve boundary
  // Segmented sieve beyond 10^7 (the old nominal ceiling): first primes
  // above it, each verified prime, none skipped (checked against a sieve
  // of the window via primality of every odd in between).
  const above = [];
  for (const p of oddPrimeCandidates(10000000n)) {
    above.push(p);
    if (above.length >= 5) break;
  }
  assert.equal(above[0], 10000019n);
  for (const p of above) assert.equal(primality(p).prime, true);
  for (let c = 10000001n; c < above[4]; c += 2n) {
    assert.equal(primality(c).prime, above.includes(c), `window prime check ${c}`);
  }
  console.log(`generator: exact to 300,000; above 10^7: ${above.join(', ')}`);
}

// Pair found with p beyond the old 10^7 ceiling (resume path): N = P + Q
// with P the first prime above 10^7 and Q prime; searching from above
// 10^7 must return P immediately, not stop at a limit.
{
  const P = 10000019n;
  const Q = 999999937n; // prime near 10^9
  assert.equal(primality(Q).prime, true);
  const r = await findMinimalPair(P + Q, { startAfter: 10000000n });
  assert.equal(r.p, P);
  assert.equal(r.p + r.q, P + Q);
  console.log(`beyond-ceiling pair: p=${r.p} steps=${r.steps}`);
}

// Primorial forcing: N divisible by every prime ≤ 43, so N − p is composite
// for every prime p ≤ 43; minimal prime must exceed 43.
{
  let primorial = 1n;
  for (const p of sieve(43).primes) primorial *= BigInt(p);
  const r = await findMinimalPair(primorial);
  assert.ok(r.p > 43n, `primorial minimal prime ${r.p} > 43`);
  assert.equal(r.p + r.q, primorial);
  console.log(`primorial(43) minimal prime p=${r.p} steps=${r.steps}`);
}

// Cancellation + progress shape: a 2,000-digit even whose search runs long
// enough to observe progress, then cancel via AbortSignal.
{
  const controller = new AbortController();
  const seen = [];
  const hard = 10n ** 1999n + 2n; // q primality at this size is slow per candidate
  const promise = findMinimalPair(hard, {
    signal: controller.signal,
    onProgress: (prog) => {
      seen.push(prog);
      controller.abort();
    },
  });
  const r = await promise;
  assert.equal(r.cancelled, true);
  assert.equal(r.p, null);
  assert.ok(seen.length >= 1);
  assert.equal(typeof seen[0].steps, 'number');
  assert.equal(typeof seen[0].currentP, 'string');
  assert.ok(r.steps >= seen[0].steps);
  console.log(`cancel: progress at steps=${seen[0].steps} p=${seen[0].currentP}, cancelled at steps=${r.steps}`);
}

console.log('calculator tests: all passed');
