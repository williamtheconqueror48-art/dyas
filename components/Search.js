'use client';
import { useMemo, useState } from 'react';
import { partitions, fmt } from '../lib/goldbach.js';

const CAP = 10000000; // 10^7: sieve in-browser stays instant; beyond this, use the compute data / literature.

export default function Search({ bound }) {
  const [input, setInput] = useState('100000');
  const [submitted, setSubmitted] = useState(100000);
  const [error, setError] = useState(null);
  const [showAll, setShowAll] = useState(false);

  const result = useMemo(() => {
    if (!submitted) return null;
    try { return partitions(submitted); } catch { return null; }
  }, [submitted]);

  const submit = (e) => {
    e.preventDefault();
    const v = Number(String(input).replace(/[,_ ]/g, ''));
    setShowAll(false);
    if (!Number.isInteger(v) || v < 4) { setError('Enter an even integer n ≥ 4.'); return; }
    if (v % 2 !== 0) { setError(`${fmt(v)} is odd. Binary Goldbach is about even n; the odd (ternary) form — every odd n > 5 is a sum of three primes — is PROVED (Helfgott, 2013). Try ${fmt(v - 1)} or ${fmt(v + 1)}.`); return; }
    if (v > CAP) { setError(`Capped at n ≤ ${fmt(CAP)} in the browser: the sieve and full partition list must stay instant and honest. Larger n belong to the compute leg's data (bound ${fmt(bound)}) and to the published verification frontier, 4×10¹⁸.`); return; }
    setError(null); setSubmitted(v);
  };

  const pairs = result?.pairs || [];
  const shown = showAll ? pairs : pairs.slice(0, 120);

  return (
    <div>
      <form className="search-row" onSubmit={submit}>
        <label>
          <span className="label">Even n (4 – {fmt(CAP)})</span>
          <input value={input} onChange={(e) => setInput(e.target.value)} inputMode="numeric" aria-label="Even number to decompose" />
        </label>
        <button type="submit" className="go">Find the pairs</button>
        {[100, 1000, 99998, 1000000].map((v) => (
          <button key={v} type="button" className="chip" onClick={() => { setInput(String(v)); setError(null); setShowAll(false); setSubmitted(v); }}>{fmt(v)}</button>
        ))}
      </form>
      {error && <p className="error" role="alert">{error}</p>}
      {result && !error && (
        <div className="search-result">
          <div className="numbers compact">
            <div><span className="bignum">{fmt(submitted)}</span><p>the even number</p></div>
            <div><span className="bignum">{fmt(result.r)}</span><p>r(n) — unordered prime pairs p ≤ q, computed in your browser</p></div>
            <div><span className="bignum">{fmt(result.minimalPrime)}</span><p>minimal prime: smallest p with n − p prime</p></div>
            <div><span className="bignum">{result.prediction.toFixed(1)}</span><p>Hardy–Littlewood PREDICTED r(n) (singular-series factor {result.factor.toFixed(3)})</p></div>
            <div><span className="bignum">{(result.r / result.prediction).toFixed(3)}</span><p>actual ÷ predicted</p></div>
          </div>
          <p className="mono pairs">
            {shown.map(([p, q], i) => <span key={p}>{i > 0 ? ' · ' : ''}{fmt(p)}+{fmt(q)}</span>)}
            {!showAll && pairs.length > shown.length && <> · …</>}
          </p>
          {pairs.length > 120 && (
            <button className="chip" onClick={() => setShowAll(!showAll)}>
              {showAll ? 'Show first 120' : `Show all ${fmt(pairs.length)} pairs`}
            </button>
          )}
          <p className="rule-line">
            {submitted <= bound
              ? <>Within the computed bound ({fmt(bound)}): <span className="badge">VERIFIED-TO-BOUND</span> and re-derived live above.</>
              : <>Beyond the computed bound ({fmt(bound)}), inside the browser cap: computed live just now — a check of one n, not a proof for all n.</>}
          </p>
        </div>
      )}
    </div>
  );
}
