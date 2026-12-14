import generated from '../data/generated.json';
import Blackboard, { Formula, Stamp } from '../components/Blackboard.js';
import Calculator from '../components/Calculator.js';
import Comet from '../components/Comet.js';
import Search from '../components/Search.js';
import { fmt } from '../lib/goldbach.js';

const { summary, comet, records, leanStatus, isFallback } = generated;
const bound = summary?.bound || 1000000000;
const theorems = leanStatus?.theorems || [];

const LEDGER = [
  ['R = G + S and ℒ = S − G; 2G = R − ℒ', 'PROVED', 'Exact identities; kernel-checked in Lean 4.'],
  ['MIN ⟹ G(N) ≥ c·W(N) > 0', 'PROVED', 'The implication, with MIN as hypothesis. Not MIN itself.'],
  ['BIL-MAIN + BIL-TAIL ⟹ MIN', 'PROVED', 'Conditional architecture formally closed; inputs are hypotheses.'],
  ['Type-I ceiling: twist at ℒ/W = +0.9152', 'PROVED', 'For the method class, any θ ≤ 1. Sieve data cannot sign ℒ.'],
  ['|ℒ(N)| ≤ 2.6406·W(N), sign unknown', 'PROVED', 'Best unconditional pointwise bound. Does not determine the sign.'],
  ['Averaged ℒ: main term (ln 2 − 1)·x²/(4 log²x); E(x) < x^0.72', 'PROVED', 'Averaged version (Pintz). Wrong quantifier for pointwise Goldbach.'],
  ['AVG-MAIN: averaged S_main/W → −C₂(1 − ln 2)', 'CONDITIONAL', 'On US2″ + LAYER — derivable, unexecuted. Not proved unconditionally.'],
  ['ℒ(N)/W(N) → C₂(ln 2 − 1) ≈ −0.20257', 'HEURISTIC', 'Hardy–Littlewood prediction. Sampled −0.24546 at 10⁹, drifting slowly.'],
  ['MIN: ∃c > 0, N₀, ℒ(N) ≤ −c·W(N) ∀ even N ≥ N₀', 'OPEN', 'Pointwise. The objective.'],
  ['BIL-MAIN, BIL-TAIL at fixed N', 'OPEN', 'The missing joint prime–complement cancellation.'],
  ['Fixed-constant POS: P ≥ p₀W, E ≤ e₀W, p₀ > e₀', 'FALSIFIED', 'Heuristically false: P/W, E/W ~ 0.4407·log log N, cancelling. p₀ = 0 quotable.'],
  ['Gaussian / Eisenstein / spectral-graph geometry as MIN mechanism', 'FALSIFIED', 'Twist-matched, blind, or erasive. Function-field geometry works; no transfer.'],
  ['Literal NEG-MOLL (per-piece s_r ≪ T_r^(2−δ) + tail)', 'FALSIFIED', 'RETIRED, Directive 17: insufficient and incomparable with MIN — a twist decomposition satisfies it while MIN fails. Do not rename.'],
  ['Repaired NEG-MOLL*: joint short margin + one-sided tail', 'OPEN', 'Strictly stronger than MIN, not weaker: it forbids short/tail cancellation MISS-SPEC permits. Ratio 1 vs 1/4; factor 14.04; no Motohashi identity for λ.'],
  ['MISS-SPEC ⇔ MIN (margin form)', 'CONDITIONAL', 'Modulo a fixed side-input package (exact assembly, main identification, unsmoothing). Meta-result scoped: MIN-implying, fixed side-input package — NOT “no weaker target”.'],
  ['QG: G(N) ≥ c·W(N) for all large even N', 'OPEN', 'Logically weaker than MIN — the qualifier on every minimal-target claim. Attacking QG directly is not ruled out by Directive 17.'],
  ['μ₄⁺(f₀) = o(1/M) ⟹ MIN, every c < C₂(1 − ln 2)', 'CONDITIONAL', 'Strongest formal asset: implication proved, statement OPEN. Signed four-point HL–Chowla (relative o(1/x)) + mean ⟹ MIN, conditional, stronger than Chowla+HL. Two-sided form heuristically false by drift.'],
  ['Friedlander–Iwaniec axiom (B) for the Goldbach sequence', 'OPEN', 'Calibration only. Literal G ~ C₂W alone would not give MIN — provable S bounds exceed prime mass.'],
  ['U³ statistic on rough complements distinguishes prime from twist', 'FALSIFIED', 'Computed vs twist and shuffle null: parity-blind, sparsity artefact. Closed.'],
  ['Estimate ⟹ MIN ⟹ QG ⟹ GoldbachEventual (Lean front door)', 'PROVED', 'The conditional chain, kernel-checked. Estimate is an explicit open hypothesis, never an axiom.'],
  ['Binary Goldbach', 'OPEN', 'Conjectured since 1742. NOT proved — here or anywhere.'],
];

export default function Page() {
  return (
    <main>
      {/* ---------- The board ---------- */}
      <section className="board-hero" id="board">
        <div className="board-inner">
          <p className="board-eyebrow">
            <span>δυάς — Greek for a pair</span>
            <span className="eyebrow-sep" aria-hidden="true">·</span>
            <span>Goldbach, written on the board</span>
          </p>
          <h1>Every even number,<br /><em>a pair of primes.</em></h1>

          <Formula
            size="hero-formula"
            label="For every even N at least 4, there exist primes p and q with p plus q equals N. This is open."
          >
            ∀ even <i>N</i> ≥ 4,{'  '}∃ <i>p</i>, <i>q</i> prime : <i>p</i> + <i>q</i> = <i>N</i>
          </Formula>

          <p className="board-lede">
            DYAS does not prove this. It writes the whole attack on one board — the rough
            complement, the Liouville sign, the minimum theorem, and every route that has
            been tried and honestly killed — with each line labelled
            {' '}<Stamp kind="PROVED" /> <Stamp kind="CONDITIONAL" /> <Stamp kind="OPEN" />{' '}
            <Stamp kind="FALSIFIED" />. Nothing upgrades one label into another.
          </p>

          <div className="hero-actions">
            <a className="chalk-btn solid" href="#derivation">Read the derivation ↓</a>
            <a className="chalk-btn" href="#calculator">Check any even number</a>
            <span className="hero-verified">
              Verified to 10<sup>9</sup> here <Stamp kind="VERIFIED-TO-BOUND" /> · 4×10<sup>18</sup> in the literature
            </span>
          </div>

          <p className="not-proved-line" role="note">
            <strong>Goldbach is NOT proved.</strong> MIN, QG and unconditional AVG-MAIN are not proved either. The minimum theorem below is open
            pointwise; the averaged version has the wrong quantifier; computation is a
            finite check. If this page ever says otherwise, a kernel-checked proof will be linked.
          </p>
        </div>
      </section>

      {/* ---------- Derivation ---------- */}
      <section className="board-section" id="derivation">
        <div className="board-inner">
          <span className="kicker">The derivation · thirteen boards</span>
          <h2>From a pair of primes to one inequality —<br />and where every route stops.</h2>
          <Blackboard />
        </div>
      </section>

      {/* ---------- Ledger ---------- */}
      <section className="board-section" id="status">
        <div className="board-inner">
          <span className="kicker">The ledger · status, labelled exactly</span>
          <h2>What stands, what is conditional,<br />what is open, what died.</h2>
          <div className="table-scroll">
            <table className="ledger">
              <thead><tr><th>Claim</th><th>Status</th><th>Note</th></tr></thead>
              <tbody>
                {LEDGER.map(([claim, status, note]) => (
                  <tr key={claim}>
                    <td className="ledger-claim">{claim}</td>
                    <td><Stamp kind={status} /></td>
                    <td className="ledger-note">{note}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <p className="board-footnote">
            Sources: DYAS research reports, 13–14 December 2026 — rough-complement,
            Liouville-limit, minimum-theorem, parity-duality, bilinear-closure,
            Directive 05 (POS), Directive 12 (geometry), Directive 13 (AVG-MAIN),
            Directive 15 (spectral reciprocity), Directive 16
            (μ₄⁺, FI calibration, U³ experiment, Lean front door), Directive 17
            (strength separation: literal NEG-MOLL retired, NEG-MOLL* strictly
            stronger than MIN, MISS-SPEC ⇔ MIN modulo fixed side-input package;
            QG weaker and open). Publication drafts in docs/papers/.
            Every claim in them is labelled; the labels above are theirs.
          </p>
        </div>
      </section>

      {/* ---------- Calculator ---------- */}
      <section className="board-section chalk-panel-section" id="calculator">
        <div className="board-inner">
          <span className="kicker">Calculator · arbitrary precision · runs in your browser</span>
          <h2>Type any even number.<br />Check the conjecture on it.</h2>
          <p className="section-lede">
            Any even integer, up to 5,000 digits. Odd primes <i>p</i> are searched upward
            from 3 with no ceiling (segmented sieve, progress shown, cancellable);
            <i> q</i> = <i>N</i> − <i>p</i> is tested with BigInt Miller–Rabin —
            deterministic and exact below 3.317×10<sup>24</sup>, Baillie–PSW plus recorded
            rounds beyond, labelled <strong>probable prime</strong>. You get the minimal
            prime, the search cost, the Hardy–Littlewood prediction, and a Lean 4
            certificate for that instance. <strong>Checking an instance is not proving
            the conjecture</strong> — one <i>N</i> is one case of infinitely many.
          </p>
          <Calculator />
        </div>
      </section>

      {/* ---------- Evidence, demoted ---------- */}
      <section className="board-section" id="evidence">
        <div className="board-inner">
          <span className="kicker">Evidence · finite, labelled</span>
          <h2>The frontier, measured.</h2>
          <div className="numbers">
            <div>
              <span className="bignum">10⁹</span>
              <p>every even n ≤ 1,000,000,000 checked here, 0 failures <Stamp kind="VERIFIED-TO-BOUND" />{isFallback ? ' — fallback sample data' : ''}</p>
            </div>
            <div>
              <span className="bignum">4×10¹⁸</span>
              <p>published verification frontier (Oliveira e Silva, Herzog &amp; Pardi, 2014)</p>
            </div>
            <div>
              <span className="bignum">{records?.maxMinimalPrime ? fmt(records.maxMinimalPrime.p) : '—'}</span>
              <p>{records?.maxMinimalPrime ? <>largest minimal prime needed, at n = {fmt(records.maxMinimalPrime.n)}</> : 'largest minimal prime — pending'}</p>
            </div>
            <div>
              <span className="bignum">{records?.sampledMaxR ? fmt(records.sampledMaxR.r) : '—'}</span>
              <p>{records?.sampledMaxR ? <>sampled r(n) at n = {fmt(records.sampledMaxR.n)}, ratio to prediction {records.sampledMaxR.ratio}</> : 'sampled r(n) — pending'}</p>
            </div>
          </div>
          <p className="board-footnote mono">
            Method: {summary?.method || 'pending integration'}
          </p>

          <details className="board-details" id="comet">
            <summary>The comet — r(n) plotted <span className="summary-note">(the old hero; demoted, still checkable)</span></summary>
            <p className="section-lede">
              For each even n, r(n) counts the ways to write n = p + q, p ≤ q prime.
              The bands are the singular series: multiples of 3 sit roughly twice as
              high, as Hardy–Littlewood predicts. Points are computed; dashed curves
              are <Stamp kind="PREDICTED" />.
            </p>
            <Comet comet={comet} bound={bound} />
          </details>

          <details className="board-details" id="search">
            <summary>Partition explorer — every pair for one n ≤ 10,000,000</summary>
            <p className="section-lede">
              A sieve runs locally; every unordered partition p + q = n is listed with
              the minimal prime and the Hardy–Littlewood prediction beside the true count.
            </p>
            <Search bound={bound} />
          </details>
        </div>
      </section>

      {/* ---------- Formalisation ---------- */}
      <section className="board-section" id="formalisation">
        <div className="board-inner">
          <span className="kicker">Formalisation · Lean 4</span>
          <h2>What is stated, what is proved,<br />what is not.</h2>
          <div className="stmt-grid">
            <div>
              <h3>Binary Goldbach <Stamp kind="OPEN" /></h3>
              <div className="stmt">∀ n : ℕ, Even n → 4 ≤ n → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = n</div>
              <p>Formalised as a statement, never as a theorem. Formalising is not proving.</p>
            </div>
            <div>
              <h3>Ternary Goldbach <Stamp kind="PROVED" /></h3>
              <div className="stmt">∀ n : ℕ, Odd n → 5 &lt; n → ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p + q + r = n</div>
              <p>Helfgott (2013), completing Vinogradov (1937). Implies every even n ≥ 4 is a sum of at most four primes — and stops there.</p>
            </div>
            <div>
              <h3>Chen&rsquo;s theorem <Stamp kind="PROVED" /></h3>
              <p>Chen Jingrun (1973): every sufficiently large even n is a prime plus a number with at most two prime factors — “1 + 2” where Goldbach wants “1 + 1”. The parity barrier is why sieves stop here.</p>
            </div>
            <div>
              <h3>Hardy–Littlewood <Stamp kind="HEURISTIC" /></h3>
              <div className="stmt">r(n) ~ C₂ · ∏{'{p | n, p > 2}'} (p−1)/(p−2) · n / (ln n)²,  C₂ ≈ 0.66016</div>
              <p>A conjectured asymptotic (1923). Agreement with the comet is evidence for the heuristic, not a proof.</p>
            </div>
          </div>

          {theorems.length > 0 && (
            <details className="board-details">
              <summary>Kernel-checked Lean lemmas ({theorems.length}) <span className="summary-note">— statements about finite ranges and equivalences, not the conjecture</span></summary>
              <div className="table-scroll">
                <table className="ledger">
                  <thead><tr><th>Statement</th><th>Lean name</th><th>Status</th></tr></thead>
                  <tbody>
                    {theorems.map((t, i) => (
                      <tr key={i}>
                        <td className="ledger-claim">{t.statement || t.title || t.name}</td>
                        <td className="mono">{t.name || '—'}</td>
                        <td><Stamp kind={(t.status || 'PROVED').toUpperCase()} /></td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
              <p className="board-footnote">
                Certificate checking, plainly: one explicit pair (p, q) per n, verified
                p + q = n and primality in the kernel, turns a program&rsquo;s say-so into
                a kernel-checked fact <em>about the finite range</em> — and nothing beyond it.
                Research Lean: 778 theorems and 343 definitions across 26 content
                modules (counted by grep '^theorem' / '^def' per module, Index/Audit
                excluded), plus 45 theorems in the formalisation leg. It certifies exact
                identities and implication chains on the board with analytic inputs as
                explicit hypotheses, never as axioms. The claim-by-claim index maps
                every report and site claim to a theorem, hypothesis, or text-only
                reason in <a href="https://github.com/williamtheconqueror48-art/dyas/blob/main/research/lean/INDEX.md">research/lean/INDEX.md</a>.
              </p>
            </details>
          )}
        </div>
      </section>

      {/* ---------- Known results ---------- */}
      <section className="board-section" id="known">
        <div className="board-inner">
          <span className="kicker">Known results · prior art, cited</span>
          <h2>283 years of frontier.</h2>
          <ol className="timeline">
            <li><span className="mono">1742</span><p>Goldbach writes to Euler; Euler replies with the modern form: every even number above 2 is a sum of two primes. <Stamp kind="OPEN" /></p></li>
            <li><span className="mono">1923</span><p>Hardy &amp; Littlewood conjecture the quantitative form — singular series times n/(ln n)², including the factor 2 for multiples of 3. <Stamp kind="HEURISTIC" /></p></li>
            <li><span className="mono">1937</span><p>Vinogradov, by the circle method: every sufficiently large odd number is a sum of three primes. <Stamp kind="PROVED" /></p></li>
            <li><span className="mono">1973</span><p>Chen Jingrun: prime plus at-most-two-prime-factors. Sieve methods&rsquo; closest approach. <Stamp kind="PROVED" /></p></li>
            <li><span className="mono">2013</span><p>Helfgott closes the ternary case: every odd n &gt; 5 is a sum of three primes. <Stamp kind="PROVED" /></p></li>
            <li><span className="mono">2014</span><p>Oliveira e Silva, Herzog &amp; Pardi verify binary Goldbach to 4×10¹⁸. <Stamp kind="VERIFIED-TO-BOUND" /></p></li>
          </ol>
          <p className="section-lede">
            Why the binary case resists: the circle method needs averaging room two
            primes do not give; sieves hit the parity barrier — they cannot distinguish
            a prime from a product of two primes, which is board 08 above. Computation,
            however far it runs, covers finitely many cases of an infinite claim.
          </p>
          <ol className="sources">
            <li>T. Oliveira e Silva, S. Herzog, S. Pardi, <em>Mathematics of Computation</em> 83 (2014), 2033–2060. doi:10.1090/S0025-5718-2013-02787-1.</li>
            <li>H. A. Helfgott, “The ternary Goldbach problem”, arXiv:1501.05438 (announced 2013).</li>
            <li>J. Chen, <em>Scientia Sinica</em> 16 (1973), 157–176.</li>
            <li>G. H. Hardy, J. E. Littlewood, <em>Acta Mathematica</em> 44 (1923), 1–70.</li>
          </ol>
        </div>
      </section>
    </main>
  );
}
