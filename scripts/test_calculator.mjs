// Calculator tests: node scripts/test_calculator.mjs
import assert from 'node:assert';
import {
  parseEvenInput, primality, findMinimalPair, singularSeriesPartial,
  hlPredictionBig, leanSnippet,
} from '../lib/calculator.js';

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

console.log('calculator tests: all passed');
