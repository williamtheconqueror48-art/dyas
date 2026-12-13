#!/usr/bin/env node
// DYAS ingestion.  Run:  npm run ingest   (then npm run build)
//
// Data contract (written by the compute leg into data/):
//   data/summary.json   { bound, runtimeSeconds|runtime, method, records?, generatedAt?, source? }
//   data/comet.json     { n: [even...], r: [r(n)...] }  OR  { points: [[n, r], ...] }
//                       OR a bare array of [n, r] / {n, r}
//   data/records.json   { maxR: {n, r}, maxMinimalPrime: {n, p}, recordR: [{n, r}...], ... }
//   data/analysis.json  { findings: [{title, label, body}...], ... }  (free-form, rendered if present)
//   formalisation/status.json (Lean leg, read-only here):
//                       { theorems: [{name, statement, status}], ... } OR { proved: [...], pending: [...] }
//
// If real compute data is absent (or only our own fallback is present), this
// script generates fallback sample data with a plain JS sieve to 100,000,
// clearly labelled source="fallback-sieve-100000", so the app builds
// standalone. Re-running after the compute leg lands picks the real data up.
// Output: data/generated.json — the only file the app imports.
import { readFileSync, writeFileSync, existsSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { sieve, hlPrediction } from '../lib/goldbach.js';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const readJSON = (p) => { try { return JSON.parse(readFileSync(p, 'utf8')); } catch { return null; } };

const FALLBACK_BOUND = 100000;

function fallbackData() {
  const t0 = Date.now();
  const { isPrime, primes } = sieve(FALLBACK_BOUND);
  const r = new Int32Array(FALLBACK_BOUND + 1);
  const minP = new Int32Array(FALLBACK_BOUND + 1);
  for (const p of primes) {
    for (const q of primes) {
      if (q < p) continue;
      const n = p + q;
      if (n > FALLBACK_BOUND) break;
      r[n]++;
      if (!minP[n]) minP[n] = p;
    }
  }
  const ns = [], rs = [];
  let maxR = { n: 0, r: 0 }, maxMin = { n: 0, p: 0 };
  const recordR = [], recordMin = [];
  let failures = 0;
  // analysis accumulators: ratio r/prediction by band, for n >= 10000
  const bands = { mult3: [], other: [] };
  for (let n = 4; n <= FALLBACK_BOUND; n += 2) {
    ns.push(n); rs.push(r[n]);
    if (r[n] === 0) failures++;
    if (r[n] > maxR.r) { maxR = { n, r: r[n] }; recordR.push({ n, r: r[n] }); }
    if (minP[n] > maxMin.p) { maxMin = { n, p: minP[n] }; recordMin.push({ n, p: minP[n] }); }
    if (n >= 10000) {
      const ratio = r[n] / hlPrediction(n, primes);
      (n % 3 === 0 ? bands.mult3 : bands.other).push(ratio);
    }
  }
  const stats = (a) => {
    const mean = a.reduce((s, x) => s + x, 0) / a.length;
    const sd = Math.sqrt(a.reduce((s, x) => s + (x - mean) ** 2, 0) / a.length);
    return { count: a.length, meanRatio: +mean.toFixed(4), sdRatio: +sd.toFixed(4) };
  };
  const runtimeSeconds = +((Date.now() - t0) / 1000).toFixed(2);
  return {
    summary: {
      bound: FALLBACK_BOUND, runtimeSeconds,
      method: 'Fallback sample: plain JavaScript sieve of Eratosthenes + pair enumeration (app-leg placeholder until the compute leg lands).',
      source: 'fallback-sieve-100000', failures,
      generatedAt: new Date().toISOString(),
    },
    comet: { n: ns, r: rs },
    records: { maxR, maxMinimalPrime: maxMin, recordR, recordMinimalPrime: recordMin },
    analysis: {
      source: 'fallback-sieve-100000',
      findings: [
        { title: 'The mod-3 bands are real, and measured',
          label: 'VERIFIED-TO-BOUND',
          body: `For even n from 10,000 to ${FALLBACK_BOUND.toLocaleString('en-IN')}, the mean ratio r(n) / Hardy–Littlewood prediction is ${stats(bands.mult3).meanRatio} for multiples of 3 and ${stats(bands.other).meanRatio} for the rest — the singular series already contains the factor 2 that separates the comet's bands, so both ratios sit near 1. Standard deviations: ${stats(bands.mult3).sdRatio} (multiples of 3), ${stats(bands.other).sdRatio} (rest).` },
        { title: 'No counterexample in range — and that is all it says',
          label: 'VERIFIED-TO-BOUND',
          body: `Every even n with 4 ≤ n ≤ ${FALLBACK_BOUND.toLocaleString('en-IN')} has r(n) ≥ 1 in this fallback computation (${failures} failures). This is a finite check, not a proof; the published frontier is 4×10¹⁸ (Oliveira e Silva, Herzog & Pardi, 2014).` },
      ],
      bandStats: { multiplesOf3: stats(bands.mult3), other: stats(bands.other) },
    },
  };
}

function normaliseComet(comet) {
  if (!comet) return null;
  if (Array.isArray(comet.n) && Array.isArray(comet.r)) return { n: comet.n, r: comet.r };
  const pts = comet.points || (Array.isArray(comet) ? comet : null);
  if (Array.isArray(pts)) {
    const n = [], r = [];
    for (const p of pts) {
      if (Array.isArray(p)) { n.push(p[0]); r.push(p[1]); }
      else if (p && typeof p === 'object') { n.push(p.n); r.push(p.r); }
    }
    if (n.length) return { n, r };
  }
  return null;
}

// Downsample comet to at most ~60000 plotted points, keeping record holders.
function downsample(comet, maxPts = 60000) {
  const { n, r } = comet;
  if (n.length <= maxPts) return comet;
  const step = Math.ceil(n.length / maxPts);
  const nn = [], rr = [];
  let best = -1;
  for (let i = 0; i < n.length; i++) {
    if (r[i] > best) { best = r[i]; nn.push(n[i]); rr.push(r[i]); }
    else if (i % step === 0) { nn.push(n[i]); rr.push(r[i]); }
  }
  return { n: nn, r: rr, downsampledFrom: n.length };
}

const summaryIn = readJSON(join(root, 'data/summary.json'));
const isReal = summaryIn && summaryIn.bound && summaryIn.source !== 'fallback-sieve-100000';

let data;
if (isReal) {
  console.log(`ingest: real compute data found (bound=${summaryIn.bound}, source=${summaryIn.source || 'compute'})`);
  data = {
    summary: summaryIn,
    comet: normaliseComet(readJSON(join(root, 'data/comet.json'))),
    records: readJSON(join(root, 'data/records.json')) || summaryIn.records || null,
    analysis: readJSON(join(root, 'data/analysis.json')),
  };
  if (!data.comet) { console.warn('ingest: WARNING comet.json missing/unrecognised; comet will show fallback shape labelled pending'); }
} else {
  console.log('ingest: no compute-leg data yet — generating fallback sieve data to 100,000 (labelled as such)');
  data = fallbackData();
  // Persist fallback inputs too, so the contract files exist and are inspectable.
  // The compute leg overwrites these; re-run `npm run ingest` afterwards.
  writeFileSync(join(root, 'data/summary.json'), JSON.stringify(data.summary, null, 1));
  writeFileSync(join(root, 'data/comet.json'), JSON.stringify(data.comet));
  writeFileSync(join(root, 'data/records.json'), JSON.stringify(data.records, null, 1));
  writeFileSync(join(root, 'data/analysis.json'), JSON.stringify(data.analysis, null, 1));
}

const leanStatus = readJSON(join(root, 'formalisation/status.json'));
if (leanStatus) console.log('ingest: formalisation/status.json found, embedding');
else console.log('ingest: formalisation/status.json not present yet — showcase will say pending integration');

const generated = {
  summary: data.summary,
  comet: data.comet ? downsample(data.comet) : null,
  records: data.records,
  analysis: data.analysis,
  leanStatus,
  ingestedAt: new Date().toISOString(),
  isFallback: !isReal,
};
writeFileSync(join(root, 'data/generated.json'), JSON.stringify(generated));
console.log(`ingest: wrote data/generated.json (bound=${data.summary.bound}, comet points=${generated.comet?.n.length ?? 0}, fallback=${!isReal})`);
