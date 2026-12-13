'use client';
import { useRef, useState } from 'react';
import { partitions, fmt } from '../lib/goldbach.js';
import {
  parseEvenInput, findMinimalPair, singularSeriesPartial, hlPredictionBig,
  leanSnippet, groupDigits, DETERMINISTIC_BOUND, MAX_DIGITS,
} from '../lib/calculator.js';

const EXAMPLES = [
  { label: '100', value: '100' },
  { label: '10¹⁸ + 2', value: '1000000000000000002' },
  { label: '100-digit even', value: '1' + '0'.repeat(98) + '2' },
  { label: '4', value: '4' },
];

function wrapDigits(s, per = 50) {
  const parts = [];
  for (let i = 0; i < s.length; i += per) parts.push(s.slice(i, i + per));
  return parts.join('\n');
}

export default function Calculator() {
  const [input, setInput] = useState('100');
  const [error, setError] = useState(null);
  const [busy, setBusy] = useState(false);
  const [progress, setProgress] = useState(null);
  const [notice, setNotice] = useState(null);
  const [result, setResult] = useState(null);
  const [copied, setCopied] = useState(false);
  const abortRef = useRef(null);

  async function run(raw) {
    const parsed = parseEvenInput(raw);
    setCopied(false);
    if (parsed.error) { setError(parsed.error); setResult(null); return; }
    setError(null); setNotice(null); setBusy(true); setProgress(null); setResult(null);
    const controller = new AbortController();
    abortRef.current = controller;
    try {
      const { n, digits } = parsed;
      const pair = await findMinimalPair(n, { onProgress: setProgress, signal: controller.signal });
      if (pair.cancelled) {
        setNotice(`Search cancelled after ${fmt(pair.steps)} candidate primes (reached p = ${pair.currentP?.toString()}). There is no search ceiling — it would have kept going. Stopping is not a counterexample; nothing about this N is settled either way.`);
        return;
      }
      if (!pair.p) {
        setError(`Complete search: every prime p ≤ N/2 tested (${fmt(pair.steps)} candidates) and N − p composite every time, each with a witness. That would be a counterexample to Goldbach — verify it independently before believing this tab.`);
        return;
      }
      const singular = singularSeriesPartial(n);
      const prediction = hlPredictionBig(digits, singular.factor);
      const small = n <= 10000000n ? partitions(Number(n)) : null;
      setResult({
        n, digits, ...pair, singular, prediction, small,
        snippet: leanSnippet(n, pair.p, pair.q, pair.qVerdict),
      });
    } finally {
      setBusy(false);
    }
  }

  const submit = (e) => { e.preventDefault(); run(input); };

  const download = () => {
    const blob = new Blob([result.snippet], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `goldbach-instance-${result.digits.length <= 20 ? result.digits : result.digits.length + '-digits'}.lean`;
    a.click();
    URL.revokeObjectURL(url);
  };

  const copy = async () => {
    try { await navigator.clipboard.writeText(result.snippet); setCopied(true); } catch { setCopied(false); }
  };

  return (
    <div>
      <form className="search-row calc-row" onSubmit={submit}>
        <label className="calc-label">
          <span className="label">Any even N — up to {fmt(MAX_DIGITS)} digits, commas stripped</span>
          <textarea
            value={input}
            onChange={(e) => setInput(e.target.value)}
            rows={3}
            spellCheck={false}
            aria-label="Even integer to check, arbitrary precision"
            placeholder="Type any even integer…"
          />
        </label>
        <button type="submit" className="go" disabled={busy}>
          {busy ? 'Searching…' : 'Find the pair'}
        </button>
        {busy && (
          <button type="button" className="chip" onClick={() => abortRef.current?.abort()}>
            Cancel search
          </button>
        )}
        {EXAMPLES.map((ex) => (
          <button key={ex.label} type="button" className="chip" disabled={busy}
            onClick={() => { setInput(ex.value); run(ex.value); }}>
            {ex.label}
          </button>
        ))}
      </form>
      {busy && (
        <p className="rule-line" role="status">
          Testing odd primes p upward from 3 — no search ceiling; this runs until a pair
          is found or you cancel
          {progress
            ? ` — ${fmt(progress.steps)} candidates tested, currently at p = ${progress.currentP}, ${(progress.elapsedMs / 1000).toFixed(1)}s elapsed`
            : ''}
          …
        </p>
      )}
      {notice && <p className="rule-line" role="status">{notice}</p>}
      {error && <p className="error" role="alert">{error}</p>}

      {result && !error && (
        <div className="search-result">
          <p className="calc-pair mono">
            {groupDigits(result.digits)} = {result.p.toString()} +{' '}
            {result.q.toString().length > 60 ? <>{wrapDigits(result.q.toString())}</> : result.q.toString()}
          </p>
          <p className="rule-line">
            <strong>Minimal-prime convention:</strong> p is the smallest prime with N − p prime
            {result.n === 100n ? ' — so 100 = 3 + 97 here, not the prettier 47 + 53' : ''}.
            Checking this one instance is not proving the conjecture.
          </p>
          <div className="numbers compact">
            <div><span className="bignum">{fmt(result.digits.length)}</span><p>digits in N</p></div>
            <div><span className="bignum">{result.p.toString()}</span><p>minimal prime p</p></div>
            <div><span className="bignum">{fmt(result.q.toString().length)}</span><p>digits in q = N − p</p></div>
            <div><span className="bignum">{fmt(result.steps)}</span><p>candidate primes tested</p></div>
            <div><span className="bignum">{result.ms < 1000 ? `${result.ms.toFixed(1)}ms` : `${(result.ms / 1000).toFixed(2)}s`}</span><p>search time, in your browser</p></div>
          </div>

          <div className="panel">
            <span className="label">Primality of q — how sure, exactly</span>
            <p style={{ margin: '8px 0 0' }}>
              {result.qVerdict.deterministic
                ? <><span className="badge proved">Deterministic</span> {result.qVerdict.method}.
                    q &lt; 3.317×10²⁴, so this is exact, not probabilistic.</>
                : <><span className="badge predicted">Probable prime</span> {result.qVerdict.method}.
                    q is beyond the deterministic Miller–Rabin bound (3.317×10²⁴), so DYAS
                    labels it probable and shows its work.</>}
            </p>
            {result.pVerdict && !result.pVerdict.deterministic && (
              <p style={{ margin: '8px 0 0' }}>
                <span className="badge predicted">Probable prime</span> p itself is beyond the
                deterministic bound: {result.pVerdict.method}.
              </p>
            )}
            {result.qVerdict.bases?.length > 0 && (
              <p className="mono calc-bases">
                bases: {result.qVerdict.bases.map((b) => (b.length > 30 ? `${b.slice(0, 18)}…(${b.length} digits)` : b)).join(', ')}
              </p>
            )}
          </div>

          {result.small ? (
            <div>
              <div className="numbers compact">
                <div><span className="bignum">{fmt(result.small.r)}</span><p>r(N) — all unordered prime pairs p ≤ q, counted exactly</p></div>
                <div><span className="bignum">{result.small.prediction.toFixed(1)}</span><p>Hardy–Littlewood PREDICTED r(N)</p></div>
                <div><span className="bignum">{(result.small.r / result.small.prediction).toFixed(3)}</span><p>actual ÷ predicted</p></div>
              </div>
              <p className="mono pairs">
                {result.small.pairs.slice(0, 60).map(([p, q], i) => (
                  <span key={p}>{i > 0 ? ' · ' : ''}{fmt(p)}+{fmt(q)}</span>
                ))}
                {result.small.pairs.length > 60 && <> · … ({fmt(result.small.r)} pairs in all; full list in the partition explorer below)</>}
              </p>
            </div>
          ) : (
            <div className="panel">
              <span className="label">Hardy–Littlewood prediction <span className="badge predicted">Predicted</span></span>
              <p style={{ margin: '8px 0 0' }}>
                Singular-series factor from the odd prime divisors of N
                ({result.singular.factors.filter((f) => f !== '2').join(', ') || 'none found'}):
                {' '}<strong>{result.singular.factor.toFixed(4)}</strong>
                {result.singular.complete
                  ? ' — factorisation of N complete at this size.'
                  : ` — partial: trial division to 100,000 only, residual unfactored, so the true factor is ≥ this and the prediction is a lower bound.`}
                {' '}Predicted r(N) ≈ {result.prediction.mantissa.toFixed(3)}×10<sup>{result.prediction.exp}</sup> unordered
                pairs. A heuristic, not a count and not a proof.
              </p>
            </div>
          )}

          <div className="panel">
            <span className="label">Lean 4 certificate for this instance</span>
            <p style={{ margin: '8px 0' }}>
              {result.n <= 10000000000n
                ? 'Exact proof term: decide +kernel trial-divides to √q in the Lean kernel (measured <1s near 10⁷, ~18s near 10⁹).'
                : 'Statement + pair + Miller–Rabin data. No kernel theorem is claimed at this size — kernel trial division is infeasible (measured >4 minutes already at 10¹²) — and the snippet says so in its own comments.'}
            </p>
            <pre className="stmt calc-snippet">{result.snippet}</pre>
            <div className="calc-actions">
              <button type="button" className="chip" onClick={copy}>{copied ? 'Copied' : 'Copy Lean snippet'}</button>
              <button type="button" className="chip" onClick={download}>Download .lean</button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
