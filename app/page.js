import generated from '../data/generated.json';
import Comet from '../components/Comet.js';
import Search from '../components/Search.js';
import Calculator from '../components/Calculator.js';
import { fmt } from '../lib/goldbach.js';

const { summary, comet, records, analysis, leanStatus, isFallback } = generated;
const bound = summary?.bound;
const runtime = summary?.runtimeSeconds != null
  ? `${summary.runtimeSeconds}s`
  : (summary?.runtime || '—');

function Badge({ kind }) {
  const cls = kind === 'PROVED' ? 'badge proved'
    : kind === 'CONJECTURED' ? 'badge conjectured'
    : kind === 'PREDICTED' ? 'badge predicted' : 'badge';
  return <span className={cls}>{kind}</span>;
}

function LeanShowcase() {
  const theorems = leanStatus?.theorems || leanStatus?.proved || null;
  if (!theorems || !theorems.length) {
    return (
      <div className="panel">
        <span className="label">Lean 4 formalisation</span>
        <h3>Pending integration</h3>
        <p>
          The formalisation leg&rsquo;s <span className="mono">formalisation/status.json</span> has
          not landed yet, so no lemma list is shown — rather than invent one. When it lands,
          re-running <span className="mono">npm run ingest</span> embeds every kernel-checked
          statement here with its exact status. Until then, the only PROVED labels on this
          page belong to cited literature theorems.
        </p>
      </div>
    );
  }
  return (
    <div className="table-scroll">
      <table className="account">
        <thead><tr><th>Statement</th><th>Lean name</th><th>Status</th></tr></thead>
        <tbody>
          {theorems.map((t, i) => (
            <tr key={i}>
              <td>{t.statement || t.title || t.name}</td>
              <td className="mono">{t.name || '—'}</td>
              <td><Badge kind={(t.status || 'PROVED').toUpperCase()} /></td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export default function Page() {
  return (
    <main>
      {/* ---------- Hero / comet ---------- */}
      <div className="hero" id="comet">
        <div className="wrap">
          <span className="label">δυάς — Greek for a pair · Goldbach, made checkable</span>
          <h1>Every even number, <em>a pair of primes.</em></h1>
          <p className="lede">
            The frontier, measured. Below is Goldbach&rsquo;s comet: for each even n, the number
            r(n) of ways to write n = p + q with p ≤ q both prime. The bands are not noise —
            multiples of 3 sit roughly twice as high, exactly as the Hardy–Littlewood
            singular series predicts.
          </p>
          <p className="honesty">
            <strong>Read the labels.</strong> Binary Goldbach is <Badge kind="CONJECTURED" /> — open
            since 1742. Computation gives <Badge kind="VERIFIED-TO-BOUND" />, the heuristic gives{' '}
            <Badge kind="PREDICTED" />, and only cited theorems and kernel-checked Lean get{' '}
            <Badge kind="PROVED" />. Nothing on this page upgrades one into another.
          </p>
          <p className="hero-cta">
            <a className="go hero-go" href="#calculator">Check any even number — calculator ↓</a>
            <span>Arbitrary precision: type a 100-digit even integer, get its prime pair and a Lean certificate.</span>
          </p>
          <Comet comet={comet} bound={bound || 100000} />
          <div className="numbers" style={{ borderColor: 'rgba(242,234,216,.25)' }}>
            <div>
              <span className="bignum">10⁹</span>
              <p>verified bound here, every even n ≤ 1,000,000,000 <Badge kind="VERIFIED-TO-BOUND" />{isFallback ? ' — fallback sample data, compute leg pending' : ''}</p>
            </div>
            <div>
              <span className="bignum">4×10¹⁸</span>
              <p>published verification frontier (Oliveira e Silva, Herzog &amp; Pardi, 2014)</p>
            </div>
            <div>
              <span className="bignum">{records?.maxR ? fmt(records.maxR.r) : '—'}</span>
              <p>{records?.maxR ? <>largest r(n) in range, at n = {fmt(records.maxR.n)}</> : 'largest r(n) — pending'}</p>
            </div>
            <div>
              <span className="bignum">{records?.maxMinimalPrime ? fmt(records.maxMinimalPrime.p) : '—'}</span>
              <p>{records?.maxMinimalPrime ? <>largest minimal prime needed, at n = {fmt(records.maxMinimalPrime.n)}</> : 'largest minimal prime — pending'}</p>
            </div>
            <div>
              <span className="bignum">{runtime}</span>
              <p>compute runtime for the bound above</p>
            </div>
          </div>
          <p className="mono" style={{ color: 'rgba(242,234,216,.65)', fontSize: 14 }}>
            Method: {summary?.method || 'pending integration'}
            {summary?.failures != null ? ` · failures in range: ${summary.failures}` : ''}
            {comet?.downsampledFrom ? ` · comet downsampled from ${fmt(comet.downsampledFrom)} points for plotting (records kept)` : ''}
          </p>
        </div>
      </div>

      {/* ---------- Calculator ---------- */}
      <section className="block" id="calculator">
        <div className="wrap">
          <span className="label">Calculator · arbitrary precision · runs in your browser</span>
          <h2>Type any even number. Check the conjecture on it.</h2>
          <p>
            Any even integer, up to 5,000 digits. The calculator searches odd primes p upward
            from 3 with no search ceiling — candidate primes are generated indefinitely
            (segmented sieve), with progress shown and a cancel button — and tests
            q = N − p with BigInt Miller–Rabin: <strong>deterministic</strong> and
            exact below 3.317×10<sup>24</sup> (first 13 prime bases), Baillie–PSW plus recorded
            random-base rounds beyond it, labelled <strong>probable prime</strong> with the
            composite-pass probability stated. It returns the minimal prime, the search cost,
            the Hardy–Littlewood prediction, and a Lean 4 certificate for that instance.
          </p>
          <p>
            <strong>Checking an instance is not proving the conjecture.</strong> One N, however
            large, is one case of infinitely many; binary Goldbach remains{' '}
            <Badge kind="CONJECTURED" />. What the calculator certifies is exactly what it
            shows — no more, and the labels say which.
          </p>
          <Calculator />
        </div>
      </section>

      {/* ---------- Search ---------- */}
      <section className="block" id="search">
        <div className="wrap">
          <span className="label">Search · computed live in your browser</span>
          <h2>Pick an even number. Find its pairs.</h2>
          <p>
            A sieve up to n runs locally; every unordered partition p + q = n is listed, with the
            minimal prime and the Hardy–Littlewood prediction beside the true count. Capped at
            n ≤ 10,000,000 so the full list stays instant — for a single pair at any size,
            use the calculator above.
          </p>
          <Search bound={bound || 0} />
        </div>
      </section>

      {/* ---------- Formalisation ---------- */}
      <section className="block" id="formalisation">
        <div className="wrap">
          <span className="label">Formalisation · Lean 4</span>
          <h2>What is stated, what is proved, what is not.</h2>
          <div className="cols">
            <div>
              <h3>Binary Goldbach <Badge kind="CONJECTURED" /></h3>
              <div className="stmt">∀ n : ℕ, Even n → 4 ≤ n → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = n</div>
              <p>The statement DYAS formalises and computes against. Formalising a statement is not proving it; in Lean it stands as a definition / conjecture, never as a theorem, until someone actually proves it.</p>
            </div>
            <div>
              <h3>Ternary Goldbach <Badge kind="PROVED" /></h3>
              <div className="stmt">∀ n : ℕ, Odd n → 5 &lt; n → ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p + q + r = n</div>
              <p>Proved by Harald Helfgott (announced 2013), completing Vinogradov&rsquo;s 1937 result for sufficiently large odd n. It implies every even n ≥ 4 is a sum of at most four primes — and stops there. It does not imply the binary form.</p>
            </div>
            <div>
              <h3>Chen&rsquo;s theorem <Badge kind="PROVED" /></h3>
              <div className="stmt">∀ᶠ n in atTop, Even n → ∃ p m : ℕ, p.Prime ∧ (m = q ∨ m = q * r) ∧ p + m = n</div>
              <p>Chen Jingrun (1973): every sufficiently large even n is a prime plus a number with at most two prime factors — “1 + 2” where Goldbach wants “1 + 1”. The closest sieve methods have come; the parity barrier is why they stop.</p>
            </div>
            <div>
              <h3>Hardy–Littlewood <Badge kind="PREDICTED" /></h3>
              <div className="stmt">r(n) ~ C₂ · ∏{'{p | n, p > 2}'} (p−1)/(p−2) · n / (ln n)²,  C₂ ≈ 0.66016</div>
              <p>A conjectured asymptotic (1923), not a theorem. DYAS plots it dashed and labels it PREDICTED everywhere; agreement with the comet is evidence for the heuristic, not a proof of Goldbach.</p>
            </div>
          </div>

          <h3 style={{ fontSize: 28, fontWeight: 400 }}>Kernel-checked lemmas</h3>
          <LeanShowcase />
          <p>
            <strong>Certificate checking, plainly:</strong> a computation that claims “r(n) ≥ 1 for
            all even n ≤ B” can ship, for each n, one explicit pair (p, q). Checking a certificate
            is trivial and independent of how it was found — verify p + q = n and primality of p
            and q (in Lean, DYAS uses its own <span className="mono">Prime</span> definition with a trial-division test proved equivalent, checked by <span className="mono">decide +kernel</span> /
            norm_num extensions, or a Pratt-style certificate for large primes). That turns a
            program&rsquo;s say-so into a kernel-checked fact <em>about the finite range</em> — and
            about nothing beyond it.
          </p>
          <div className="not-proved">
            <h3>What is NOT proved here</h3>
            <p style={{ margin: 0 }}>
              DYAS does not prove Goldbach&rsquo;s conjecture, does not claim a new verification
              record, and does not present any finite check — ours or the literature&rsquo;s
              4×10¹⁸ — as progress toward a proof in the logical sense. The binary conjecture
              remains open. If a future version of this page ever says otherwise, it will be
              because a kernel-checked proof exists and is linked, not because a bound got bigger.
            </p>
          </div>
        </div>
      </section>

      {/* ---------- Known results ---------- */}
      <section className="block" id="known">
        <div className="wrap">
          <span className="label">Known results · prior art, cited</span>
          <h2>283 years of frontier.</h2>
          <p>
            No novelty is claimed for anything in this section. It is the map DYAS sits inside,
            with sources, so the measured frontier above can be read against the real one.
          </p>
          <div className="table-scroll">
            <table className="account">
              <thead><tr><th>Year</th><th>Result</th><th>Status</th></tr></thead>
              <tbody>
                <tr>
                  <td className="mono">1742</td>
                  <td>Christian Goldbach writes to Leonhard Euler: every number seems a sum of three primes (1 then counted as prime). Euler replies with the modern form: every even number above 2 is a sum of two primes.</td>
                  <td><Badge kind="CONJECTURED" /></td>
                </tr>
                <tr>
                  <td className="mono">1923</td>
                  <td>Hardy &amp; Littlewood conjecture the quantitative form: r(n) grows like the singular series times n/(ln n)² — the dashed curves on the comet, including the factor 2 for multiples of 3.</td>
                  <td><Badge kind="PREDICTED" /></td>
                </tr>
                <tr>
                  <td className="mono">1937</td>
                  <td>Vinogradov, by the circle method: every sufficiently large odd number is a sum of three primes. The threshold was far beyond computation.</td>
                  <td><Badge kind="PROVED" /></td>
                </tr>
                <tr>
                  <td className="mono">1973</td>
                  <td>Chen Jingrun: every sufficiently large even n is p + m with m having at most two prime factors. Sieve methods&rsquo; closest approach; the parity problem blocks “1 + 1”.</td>
                  <td><Badge kind="PROVED" /></td>
                </tr>
                <tr>
                  <td className="mono">2013</td>
                  <td>Helfgott closes the ternary case completely: every odd n &gt; 5 is a sum of three primes (analytic argument plus finite computation). Corollary: every even n ≥ 4 is a sum of at most four primes.</td>
                  <td><Badge kind="PROVED" /></td>
                </tr>
                <tr>
                  <td className="mono">2014</td>
                  <td>Oliveira e Silva, Herzog &amp; Pardi verify binary Goldbach for all even n ≤ 4×10¹⁸ (double-checked to 4×10¹⁷), computing minimal partitions throughout; via Ramaré–Saouter this also gives ternary to 8.37×10²⁶.</td>
                  <td><Badge kind="VERIFIED-TO-BOUND" /></td>
                </tr>
              </tbody>
            </table>
          </div>
          <p>
            <strong>Why the binary case resists:</strong> the circle method needs averaging room
            that two primes do not give — its error terms swamp the main term exactly where
            Helfgott&rsquo;s three-prime argument succeeds. Sieve methods hit the parity barrier:
            they cannot distinguish a prime from a product of two primes, which is why Chen&rsquo;s
            “1 + 2” has stood for fifty years. Computation, however far it runs, covers finitely
            many cases of an infinite claim.
          </p>
          <h3 style={{ fontSize: 24, fontWeight: 400 }}>Sources</h3>
          <ol className="sources">
            <li>T. Oliveira e Silva, S. Herzog, S. Pardi, “Empirical verification of the even Goldbach conjecture and computation of prime gaps up to 4·10¹⁸”, <em>Mathematics of Computation</em> 83 (2014), 2033–2060. doi:10.1090/S0025-5718-2013-02787-1. Project page: <a href="https://sweet.ua.pt/tos/goldbach.html">sweet.ua.pt/tos/goldbach.html</a></li>
            <li>H. A. Helfgott, “The ternary Goldbach problem”, arXiv:1501.05438 (announced 2013).</li>
            <li>J. Chen, “On the representation of a larger even integer as the sum of a prime and the product of at most two primes”, <em>Scientia Sinica</em> 16 (1973), 157–176.</li>
            <li>G. H. Hardy, J. E. Littlewood, “Some problems of ‘Partitio numerorum’; III”, <em>Acta Mathematica</em> 44 (1923), 1–70.</li>
            <li>Background and history cross-checked against <a href="https://en.wikipedia.org/wiki/Goldbach%27s_conjecture">Goldbach&rsquo;s conjecture (Wikipedia)</a>, accessed December 2026.</li>
          </ol>
        </div>
      </section>

      {/* ---------- Findings ---------- */}
      <section className="block" id="findings">
        <div className="wrap">
          <span className="label">Exploration findings{isFallback ? ' · from fallback sample data' : ''}</span>
          <h2>What the computation shows.</h2>
          {analysis?.findings?.length ? (
            <div className="cols">
              {analysis.findings.map((f, i) => (
                <div key={i}>
                  <h3>{f.title} <Badge kind={(f.label || 'VERIFIED-TO-BOUND').toUpperCase()} /></h3>
                  <p>{f.body}</p>
                </div>
              ))}
            </div>
          ) : (
            <div className="panel">
              <h3>Pending integration</h3>
              <p><span className="mono">data/analysis.json</span> has not landed yet. Findings will appear here, each labelled, when the compute leg&rsquo;s analysis is ingested — nothing is pre-written to fill the space.</p>
            </div>
          )}
          {records?.recordR?.length > 1 && (
            <>
              <h3 style={{ fontSize: 24, fontWeight: 400 }}>Record holders for r(n) <Badge kind="VERIFIED-TO-BOUND" /></h3>
              <p className="mono pairs">
                {records.recordR.slice(-14).map((x) => `r(${fmt(x.n)})=${fmt(x.r)}`).join(' · ')}
              </p>
            </>
          )}
        </div>
      </section>

      {/* ---------- Method ---------- */}
      <section className="block" id="method">
        <div className="wrap">
          <span className="label">Method · limits · honesty</span>
          <h2>How to check every number here.</h2>
          <div className="cols">
            <div>
              <h3>Definitions</h3>
              <p>r(n) counts unordered pairs p ≤ q, both prime, p + q = n. The literature often counts ordered pairs R(n) ≈ 2r(n); the Hardy–Littlewood constant differs by that factor 2, and DYAS states which convention is in use wherever a prediction appears.</p>
            </div>
            <div>
              <h3>Computation</h3>
              <p>{summary?.method || 'Compute method pending integration.'} Ingestion is one command — <span className="mono">npm run ingest</span> — reading <span className="mono">data/summary.json</span>, <span className="mono">comet.json</span>, <span className="mono">records.json</span>, <span className="mono">analysis.json</span> and <span className="mono">formalisation/status.json</span> if present, with a labelled sieve-to-100,000 fallback so the app builds standalone.</p>
            </div>
            <div>
              <h3>Limits</h3>
              <ul className="plain">
                <li>Verification to any bound is a finite fact, never a proof.</li>
                <li>The Hardy–Littlewood curve is a heuristic; closeness is not a theorem.</li>
                <li>Browser search caps at n ≤ 10,000,000 by design.</li>
                <li>{isFallback ? 'Current data is the labelled fallback sample (bound 100,000), not the compute leg’s frontier.' : 'Data as ingested from the compute leg; see summary.json for provenance.'}</li>
              </ul>
            </div>
            <div>
              <h3>Labels</h3>
              <ul className="plain">
                <li><Badge kind="PROVED" /> cited theorem or kernel-checked Lean.</li>
                <li><Badge kind="VERIFIED-TO-BOUND" /> computed, finite range stated.</li>
                <li><Badge kind="CONJECTURED" /> believed, open.</li>
                <li><Badge kind="PREDICTED" /> heuristic formula output.</li>
              </ul>
            </div>
          </div>
        </div>
      </section>
    </main>
  );
}
