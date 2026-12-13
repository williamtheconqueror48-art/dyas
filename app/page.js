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
    : kind === 'CONJECTURED' || kind === 'OPEN' ? 'badge conjectured'
    : kind === 'PREDICTED' || kind === 'HEURISTIC' ? 'badge predicted' : 'badge';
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

      {/* ---------- Objective ---------- */}
      <section className="block objective" id="objective">
        <div className="wrap">
          <span className="label">Objective · the minimum theorem · <Badge kind="OPEN" /> pointwise</span>
          <h2>One inequality would settle it.</h2>
          <p>
            DYAS is organised around a single target: not the full Hardy–Littlewood
            asymptotic, not an exact count — the weakest uniform statement of this shape
            that still forces a Goldbach pair for every large even N. It is stated here
            as the headline objective, with its status labelled exactly. It is{' '}
            <strong>not proved</strong>, and neither is Goldbach.
          </p>
          <div className="theorem-box">
            <span className="label">Minimum theorem — target, <Badge kind="OPEN" /></span>
            <p className="theorem-stmt">
              ∃ c &gt; 0, ∃ N<sub>0</sub> : ∀ even N ≥ N<sub>0</sub>,&nbsp; ℒ(N) ≤ −c·W(N)
            </p>
            <p>
              Some fixed positive constant c, some threshold N<sub>0</sub>, and then the
              signed rough-complement sum ℒ(N) is negative by a definite multiple of the
              scale W(N) — for <em>every</em> even N past the threshold, no exceptions,
              no averaging. That uniformity is the whole difficulty.
            </p>
          </div>

          <h3 className="objective-h3">Definitions</h3>
          <div className="defs">
            <div><span className="mono">z = ⌊N<sup>1/3</sup>⌋</span><p>The roughness cutoff. The exponent 1/3 is chosen so a rough complement can have at most two prime factors.</p></div>
            <div><span className="mono">ρ<sub>N</sub>(m)</span><p>Rough indicator: 1 if no prime ℓ ≤ z divides m, else 0. Such an m is called z-rough.</p></div>
            <div><span className="mono">λ(m) = (−1)<sup>Ω(m)</sup></span><p>The Liouville function; Ω(m) counts prime factors with multiplicity. λ = −1 on primes, +1 on products of two primes.</p></div>
            <div><span className="mono">ℒ(N) = Σ<sub>p ≤ N/2, p prime</sub> ρ<sub>N</sub>(N−p)·λ(N−p)</span><p>The signed sum: over primes p in the lower half, keep only rough complements N−p, weighted by their parity λ.</p></div>
            <div><span className="mono">R(N)</span><p>Rough count: #{'{'}p ≤ N/2 prime : ρ<sub>N</sub>(N−p) = 1{'}'} — the same sum without the sign.</p></div>
            <div><span className="mono">G(N)</span><p>Goldbach count: #{'{'}p ≤ N/2 prime : N−p prime{'}'} — the unordered pair count r(N) plotted in the comet above.</p></div>
            <div><span className="mono">S(N)</span><p>Auxiliary count: rough complements that are a product of two primes (semiprime complements). Needed for the identity below.</p></div>
            <div><span className="mono">W(N) = (N / log²N) · ∏<sub>odd ℓ | N</sub> (ℓ−1)/(ℓ−2)</span><p>The scale. The product over odd prime divisors of N is the Hardy–Littlewood local factor; W(N) &gt; 0 always.</p></div>
          </div>
          <p>
            Why the sign works: for p ≤ N/2 the complement m = N−p lies in [N/2, N−2],
            and if it is z-rough with z = ⌊N<sup>1/3</sup>⌋ it cannot have three prime
            factors (each would exceed z, so their product would exceed N). So Ω(m) ≤ 2:
            a rough complement is either prime (λ = −1, counted in G) or semiprime
            (λ = +1, counted in S). Nothing else survives the roughness filter.
          </p>

          <h3 className="objective-h3">Why it implies Goldbach, step by step</h3>
          <ol className="chain">
            <li><strong>Exact identities.</strong> R(N) = G(N) + S(N) and ℒ(N) = S(N) − G(N) — every rough complement is prime or semiprime, and λ records which. (In the earlier research notes the rough count R is written L, so the first identity appears there as L = G + S.)</li>
            <li><strong>Subtract.</strong> R(N) − ℒ(N) = 2G(N), i.e. 2G(N) = R(N) − ℒ(N).</li>
            <li><strong>Drop the semiprimes.</strong> −ℒ(N) = G(N) − S(N) ≤ G(N), since S(N) ≥ 0. So G(N) ≥ −ℒ(N): the Goldbach count is at least minus the signed sum.</li>
            <li><strong>Apply the objective.</strong> If ℒ(N) ≤ −c·W(N), then −ℒ(N) ≥ c·W(N).</li>
            <li><strong>Conclude.</strong> G(N) ≥ −ℒ(N) ≥ c·W(N) &gt; 0 — a quantitative Goldbach statement: not just one pair, but at least c·W(N) unordered pairs, for every even N ≥ N<sub>0</sub>. The finitely many even N below N<sub>0</sub> are a finite check, of the kind the computation above already performs.</li>
          </ol>
          <div className="stmt chain-stmt">G(N) ≥ −ℒ(N) ≥ c·W(N) &gt; 0</div>

          <h3 className="objective-h3">Status, labelled exactly</h3>
          <div className="table-scroll">
            <table className="account">
              <thead><tr><th>Claim</th><th>Status</th></tr></thead>
              <tbody>
                <tr>
                  <td>Minimum theorem: ∃ c &gt; 0, N<sub>0</sub> with ℒ(N) ≤ −c·W(N) for all even N ≥ N<sub>0</sub></td>
                  <td><Badge kind="OPEN" /> pointwise</td>
                </tr>
                <tr>
                  <td>Heuristic limit ℒ(N)/W(N) → C<sub>2</sub>(ln 2 − 1) = −0.20257, with C<sub>2</sub> ≈ 0.66016 the twin-prime constant; ln 2 &lt; 1 is the source of the negative sign</td>
                  <td><Badge kind="HEURISTIC" /></td>
                </tr>
                <tr>
                  <td>Averaged version: Σ<sub>even N ≤ x</sub> ℒ(N) ~ (ln 2 − 1)·x²/(4 log²x), with almost-all results and exceptional set E(x) &lt; x<sup>0.72</sup> (Pintz)</td>
                  <td><Badge kind="PROVED" /> — averaged version PROVED, wrong quantifier for pointwise Goldbach</td>
                </tr>
                <tr>
                  <td>Provable pointwise |ℒ(N)| ≤ 2.6406·W(N), sign unknown — the best unconditional pointwise bound; it does not even determine the sign of ℒ(N)</td>
                  <td><Badge kind="PROVED" /> bound</td>
                </tr>
                <tr>
                  <td>Compute ℒ/W = −0.24546 sampled at 10⁹ (sampled mean, sd 0.00064), still about 21% from the heuristic limit −0.20257 — the approach is slow, with drift −0.70900/log N from below</td>
                  <td><Badge kind="VERIFIED-TO-BOUND" /></td>
                </tr>
              </tbody>
            </table>
          </div>

          <h3 className="objective-h3">What the research found</h3>
          <p>
            Four findings from the DYAS research programme (13 December 2026) frame the
            objective. Each is labelled; none of them proves the minimum theorem, and
            Goldbach is <strong>NOT proved</strong>.
          </p>
          <div className="cols">
            <div>
              <h3>The identities are exact <Badge kind="PROVED" /></h3>
              <p>
                R = G + S (written L = G + S in the rough-complement notes) and
                2G = R − ℒ are elementary and kernel-checked in Lean 4
                (<span className="mono">research/lean/RoughComplement.lean</span>,{' '}
                <span className="mono">research/lean/LiouvilleLimit.lean</span>),
                including the conditional implication: <em>if</em> the objective bound
                holds, <em>then</em> quantitative Goldbach follows. The inputs are
                hypotheses in Lean, not theorems — the formalisation certifies the
                implication chain above, not its premise.
              </p>
            </div>
            <div>
              <h3>Separation: heuristic point vs provable interval <Badge kind="HEURISTIC" /></h3>
              <p>
                Heuristically R/W → 1.1178 and S/W → 0.4576 — a wide separation,
                margin exactly C<sub>2</sub>, ratio 2.44, which is another way to see
                ℒ/W → −0.20257. Provably today only liminf R/W ≥ 0 and
                limsup S/W ≤ 2.6406: the provable interval (0, 2.6406) swallows the
                heuristic point (1.1178, 0.4576) whole. The identity is cleanest
                exactly where the sieve is weakest — roughness 1/3 forces the
                linear-sieve parameter s = 1.5, where the lower-bound sieve function
                is exactly 0.
              </p>
            </div>
            <div>
              <h3>The Type-I ceiling: 0.9152 <Badge kind="PROVED" /></h3>
              <p>
                Sieve (Type-I) data at any level of distribution θ ≤ 1 cannot prove
                separation at all: a parity-twisted extremal sequence caps the
                lower constant at 2C<sub>2</sub> ln 2 = 0.9152, at or below any
                provable upper constant. Even Elliott–Halberstam (θ → 1) would give
                0.9152 vs 1.3203 — still unseparated. No θ-only hypothesis suffices;
                the missing input must be pointwise and parity-sensitive.
              </p>
            </div>
            <div>
              <h3>The spectral route: non-circular in principle, MISS-SPEC <Badge kind="OPEN" /></h3>
              <p>
                The one identified non-circular angle is spectral: a
                Heath–Brown / δ-method / Voronoi / Kuznetsov decomposition whose
                dual side is external automorphic data, not the original sum in
                disguise. It stops at a named missing estimate,{' '}
                <strong>MISS-SPEC</strong>: the spectral sum must be o(N/log N) in
                Λ-normalisation (o(W) unweighted), uniformly in even N with phases
                intact. That estimate is OPEN and, at known strength, equivalent to
                the minor-arc / breakthrough-lemma input it was meant to supply.
                Non-circular in principle is not close.
              </p>
            </div>
          </div>
          <p className="rule-line">
            Sources: DYAS research reports, 13 December 2026 —{' '}
            <span className="mono">research/liouville-limit.md</span> (synthesis),{' '}
            <span className="mono">research/rough-complement.md</span>,{' '}
            <span className="mono">research/separation-attempt.md</span>,{' '}
            <span className="mono">research/liouville-limit-obstruction-spectral.md</span>,{' '}
            <span className="mono">research/alternatives.md</span>. Every claim in them
            is labelled PROVED / HEURISTIC / OPEN / VERIFIED-TO-BOUND, and the labels
            above are theirs.
          </p>
          <div className="not-proved">
            <h3>Goldbach is NOT proved</h3>
            <p style={{ margin: 0 }}>
              The minimum theorem is OPEN pointwise. The averaged version is PROVED but
              has the wrong quantifier; the computation is VERIFIED-TO-BOUND and
              sampled; the limit −0.20257 is HEURISTIC. No engine in the research
              programme produced new unconditional pointwise cancellation, and nothing
              in this section upgrades any label into another.
            </p>
          </div>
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
