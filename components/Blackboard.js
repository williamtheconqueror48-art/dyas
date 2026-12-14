'use client';
import { useEffect, useRef, useState } from 'react';

/* The blackboard: the derivation, written in chalk, one board at a time.
   Every formula carries a plain-text aria-label; the typeset glyphs are
   aria-hidden so screen readers get the mathematics, not the decoration.
   Steps are always in the DOM (dimmed until revealed) — nothing is hidden
   from assistive tech, search, or a no-JS render. */

export function Frac({ n, d }) {
  return (
    <span className="frac">
      <span className="frac-n">{n}</span>
      <span className="frac-d">{d}</span>
    </span>
  );
}

export function Formula({ label, children, size = '' }) {
  return (
    <div className={`formula ${size}`} role="math" aria-label={label}>
      <span aria-hidden="true">{children}</span>
    </div>
  );
}

export function Stamp({ kind }) {
  const cls = {
    PROVED: 'stamp proved',
    CONDITIONAL: 'stamp conditional',
    OPEN: 'stamp open',
    FALSIFIED: 'stamp falsified',
    HEURISTIC: 'stamp heuristic',
    'VERIFIED-TO-BOUND': 'stamp verified',
    PREDICTED: 'stamp heuristic',
    CONJECTURED: 'stamp open',
  }[kind] || 'stamp';
  return <span className={cls}>{kind}</span>;
}

const STEPS = [
  {
    id: 'count',
    no: '01',
    kicker: 'The conjecture, counted',
    title: 'Count the pairs. Ask if the count can be zero.',
    status: 'OPEN',
    formulaLabel: 'G of N equals the number of primes p at most N over 2 such that N minus p is prime. Goldbach says G of N is at least 1 for every even N at least 4.',
    formula: (
      <>
        <i>G</i>(<i>N</i>) = #{'{'}<i>p</i> ≤ <i>N</i>/2 prime : <i>N</i> − <i>p</i> prime{'}'}
        <span className="f-gap" />
        <span className="f-ask">Goldbach: <i>G</i>(<i>N</i>) ≥ 1&nbsp; ∀ even <i>N</i> ≥ 4&nbsp;?</span>
      </>
    ),
    note: (
      <>Unordered pairs <i>p</i> ≤ <i>q</i>, <i>p</i> + <i>q</i> = <i>N</i>. Open since 1742.
      Computation has checked every even <i>N</i> ≤ 10<sup>9</sup> here, and to 4×10<sup>18</sup> in
      the literature — a finite fact about a finite range, never a proof.</>
    ),
    chalk: 'one pair is enough. can we force one?',
  },
  {
    id: 'rough',
    no: '02',
    kicker: 'The rough complement',
    title: 'Filter the complement. Only two shapes survive.',
    status: 'PROVED',
    formulaLabel: 'z equals floor of N to the one third. rho sub N of m is 1 if no prime at most z divides m. Then R of N equals G of N plus S of N.',
    formula: (
      <>
        <i>z</i> = ⌊<i>N</i><sup>1/3</sup>⌋,{'  '}
        <i>ρ<sub>N</sub></i>(<i>m</i>) = 1 ⇔ no prime ℓ ≤ <i>z</i> divides <i>m</i>
        <span className="f-line" />
        <i>R</i>(<i>N</i>) = #{'{'}<i>p</i> ≤ <i>N</i>/2 : <i>ρ<sub>N</sub></i>(<i>N</i>−<i>p</i>) = 1{'}'}
        {'  =  '}<i>G</i>(<i>N</i>) + <i>S</i>(<i>N</i>)
      </>
    ),
    note: (
      <>A rough complement <i>m</i> = <i>N</i> − <i>p</i> lies in [<i>N</i>/2, <i>N</i>−2] and every
      prime factor exceeds <i>z</i> = ⌊<i>N</i><sup>1/3</sup>⌋, so three factors would already exceed <i>N</i>.
      Hence Ω(<i>m</i>) ≤ 2: it is prime — counted in <i>G</i> — or a product of two primes —
      counted in <i>S</i>. The identity <i>R</i> = <i>G</i> + <i>S</i> is exact, and kernel-checked in Lean 4.</>
    ),
    chalk: 'rough ⇒ prime or semiprime. nothing else.',
  },
  {
    id: 'liouville',
    no: '03',
    kicker: 'The Liouville sign',
    title: 'Let parity do the subtraction.',
    status: 'PROVED',
    formulaLabel: 'Lambda of m equals minus 1 to the Omega of m. Script L of N equals the sum over primes p at most N over 2 of rho N of N minus p times lambda of N minus p, which equals S of N minus G of N. Therefore 2 G equals R minus script L.',
    formula: (
      <>
        <i>λ</i>(<i>m</i>) = (−1)<sup>Ω(<i>m</i>)</sup>
        <span className="f-line" />
        ℒ(<i>N</i>) = Σ<sub><i>p</i> ≤ <i>N</i>/2</sub> <i>ρ<sub>N</sub></i>(<i>N</i>−<i>p</i>)·<i>λ</i>(<i>N</i>−<i>p</i>)
        {'  =  '}<i>S</i>(<i>N</i>) − <i>G</i>(<i>N</i>)
        <span className="f-line" />
        <span className="f-box">2<i>G</i>(<i>N</i>) = <i>R</i>(<i>N</i>) − ℒ(<i>N</i>)</span>
      </>
    ),
    note: (
      <>λ = −1 on primes, +1 on semiprimes — exactly the two shapes the rough filter
      leaves. So the signed sum ℒ <em>is</em> the difference we need, and
      <i> G</i> ≥ −ℒ always, since <i>S</i> ≥ 0. A sufficiently negative ℒ forces pairs to exist.</>
    ),
    chalk: 'sign of ℒ = who wins, G or S',
  },
  {
    id: 'masses',
    no: '04',
    kicker: 'The expected masses',
    title: 'Heuristically, primes win by a constant.',
    status: 'HEURISTIC',
    formulaLabel: 'W of N equals N over log squared N times the product over odd primes ell dividing N of ell minus 1 over ell minus 2. G over W tends to C 2, S over W tends to C 2 log 2, so script L over W tends to C 2 times log 2 minus 1, about minus 0.20257.',
    formula: (
      <>
        <i>W</i>(<i>N</i>) = <Frac n={<i>N</i>} d={<>log<sup>2</sup><i>N</i></>} /> ∏<sub>odd ℓ | <i>N</i></sub>
        <Frac n="ℓ − 1" d="ℓ − 2" />
        <span className="f-line" />
        <Frac n={<><i>G</i>(<i>N</i>)</>} d={<><i>W</i>(<i>N</i>)</>} /> → <i>C</i><sub>2</sub> ≈ 0.66016,
        {'   '}
        <Frac n={<><i>S</i>(<i>N</i>)</>} d={<><i>W</i>(<i>N</i>)</>} /> → <i>C</i><sub>2</sub> ln 2 ≈ 0.45759
        <span className="f-line" />
        <span className="f-box"><Frac n={<>ℒ(<i>N</i>)</>} d={<><i>W</i>(<i>N</i>)</>} /> → <i>C</i><sub>2</sub>(ln 2 − 1) ≈ −0.20257</span>
      </>
    ),
    note: (
      <>The ln 2 is an integral, ∫<sub>1/3</sub><sup>1/2</sup> <i>du</i>/(<i>u</i>(1−<i>u</i>)) — the
      semiprime mass the roughness window admits. ln 2 &lt; 1 is the entire source of the
      negative sign. This is the Hardy–Littlewood heuristic: predicted, measured, not proved.
      Sampled ℒ/<i>W</i> at 10<sup>9</sup> is −0.24546, still drifting toward −0.20257.</>
    ),
    chalk: 'ln 2 < 1. that is the whole sign.',
  },
  {
    id: 'min',
    no: '05',
    kicker: 'The minimum theorem — MIN',
    title: 'One inequality would settle it.',
    status: 'OPEN',
    formulaLabel: 'There exist c greater than 0 and N nought such that for every even N at least N nought, script L of N is at most minus c W of N. Then G of N is at least c W of N, greater than 0.',
    formula: (
      <>
        <span className="f-box f-big">∃ <i>c</i> &gt; 0, ∃ <i>N</i><sub>0</sub> : ∀ even <i>N</i> ≥ <i>N</i><sub>0</sub>,{'  '}ℒ(<i>N</i>) ≤ −<i>c</i>·<i>W</i>(<i>N</i>)</span>
        <span className="f-line" />
        ⇒ <i>G</i>(<i>N</i>) ≥ −ℒ(<i>N</i>) ≥ <i>c</i>·<i>W</i>(<i>N</i>) &gt; 0
      </>
    ),
    note: (
      <>Not the full asymptotic — the weakest uniform statement of this shape that still
      forces a pair for <em>every</em> large even <i>N</i>, no exceptions, no averaging.
      The implication is <Stamp kind="PROVED" /> and kernel-checked with MIN as a hypothesis.
      MIN itself is <Stamp kind="OPEN" /> pointwise. Provably today only
      |ℒ(<i>N</i>)| ≤ 2.6406·<i>W</i>(<i>N</i>) — the sign is not even known.</>
    ),
    chalk: 'the objective. every N. no averaging.',
  },
  {
    id: 'pos',
    no: '06',
    kicker: 'POS — the main-range masses',
    title: 'Split the main range. The masses cancel.',
    status: 'FALSIFIED',
    formulaLabel: 'S main equals minus P plus E exactly. But P over W and E over W both grow like 0.4407 log log N, cancelling to 0.20257. Fixed constants p nought greater than e nought bounding them are heuristically false.',
    formula: (
      <>
        <i>S</i><sub>main</sub> = −<i>P</i> + <i>E</i>
        <span className="f-note-inline">exact</span>
        <span className="f-line" />
        <Frac n={<i>P</i>} d={<i>W</i>} />, <Frac n={<i>E</i>} d={<i>W</i>} /> ~ 0.4407·log log <i>N</i>
        {'   '}⟶{'   '}
        <Frac n={<><i>P</i> − <i>E</i></>} d={<i>W</i>} /> → 0.20257
        <span className="f-line" />
        <span className="f-struck"><i>P</i> ≥ <i>p</i><sub>0</sub><i>W</i>,{'  '}<i>E</i> ≤ <i>e</i><sub>0</sub><i>W</i>,{'  '}<i>p</i><sub>0</sub> &gt; <i>e</i><sub>0</sub> fixed</span>
      </>
    ),
    note: (
      <>The decomposition <i>S</i><sub>main</sub> = −<i>P</i> + <i>E</i> is <Stamp kind="PROVED" />.
      The hope was fixed-constant positivity: <i>P</i> bounded below, <i>E</i> bounded above,
      gap between them. Instead both masses grow like 0.4407·log log <i>N</i> and cancel —
      <i>P</i>/<i>E</i> → 1 heuristically. No fixed <i>e</i><sub>0</sub> exists; the strongest quotable
      unconditional constant is <i>p</i><sub>0</sub> = 0. Separate bounds would need relative
      precision <i>o</i>(1/log log <i>N</i>) — MIN-strength in aggregate.</>
    ),
    chalk: 'both sides grow. the gap was an artefact of 10⁷.',
  },
  {
    id: 'bilinear',
    no: '07',
    kicker: 'The bilinear form',
    title: 'Dualise exactly. The sign lands in one place.',
    status: 'CONDITIONAL',
    formulaLabel: 'Script L equals a sum over a, d 1, b prime of mu of b prime, over terms where d 1 is z-smooth squarefree, coprime to b prime, a squared d 1 b prime in N over 2 to N minus 2, and N minus that is prime. BIL-MAIN and BIL-TAIL are open hypotheses; conditional on them, MIN follows.',
    formula: (
      <>
        ℒ = Σ<sub><i>a, d</i><sub>1</sub>, <i>b</i>′</sub> <i>μ</i>(<i>b</i>′) ·
        𝟙[<i>d</i><sub>1</sub> <i>z</i>-smooth sqfree, (<i>d</i><sub>1</sub>,<i>b</i>′) = 1,
        <i> a</i><sup>2</sup><i>d</i><sub>1</sub><i>b</i>′ ∈ [<i>N</i>/2, <i>N</i>−2],
        <i> N</i> − <i>a</i><sup>2</sup><i>d</i><sub>1</sub><i>b</i>′ prime]
        <span className="f-line" />
        <span className="f-ask">BIL-MAIN + BIL-TAIL ⟹ MIN ⟹ <i>G</i>(<i>N</i>) ≥ <i>cW</i>(<i>N</i>)</span>
      </>
    ),
    note: (
      <>Möbius inversion of the rough filter and of λ concentrates the entire parity sign
      in <i>μ</i>(<i>b</i>′) against a shifted prime — the Friedlander–Iwaniec / Harman
      Type-II shape, the correct parity-breaking form. The block decomposition, tail
      aggregation and the conditional chain to MIN are <Stamp kind="PROVED" /> in Lean.
      The two analytical inputs, BIL-MAIN and BIL-TAIL, remain <Stamp kind="OPEN" /> —
      at fixed <i>N</i>, they are the missing estimate itself.</>
    ),
    chalk: 'architecture closed. inputs open.',
  },
  {
    id: 'twist',
    no: '08',
    kicker: 'The parity twist',
    title: 'Why sieve data alone can never sign ℒ.',
    status: 'PROVED',
    formulaLabel: 'A parity-twisted sequence compatible with all Type-I sieve data at any level of distribution theta at most 1 sits at script L over W equals plus 0.9152, on the wrong side of zero. Even Elliott-Halberstam gives 0.9152 versus 1.3203, still unseparated.',
    formula: (
      <>
        twist: <Frac n="ℒ" d={<i>W</i>} /> = +2<i>C</i><sub>2</sub> ln 2 = +0.9152
        {'   '}vs{'   '}truth (heuristic): −0.20257
        <span className="f-line" />
        Type-I ceiling, any <i>θ</i> ≤ 1: lower constant ≤ 0.9152
        <span className="f-note-inline">even Elliott–Halberstam: 0.9152 vs 1.3203</span>
      </>
    ),
    note: (
      <>A parity-twisted extremal sequence matches every Type-I (sieve) datum at any level
      of distribution <i>θ</i> ≤ 1, yet sits at ℒ/<i>W</i> = +0.9152 — the wrong side of
      −<i>c</i> for every <i>c</i> &gt; 0. The ceiling is <Stamp kind="PROVED" /> for the method
      class. No <i>θ</i>-only hypothesis suffices; the missing input must be pointwise
      and parity-sensitive. Weakening <i>c</i> does not cross the wall.</>
    ),
    chalk: 'the twist passes every sieve test. and lies.',
  },
  {
    id: 'averaged',
    no: '09',
    kicker: 'The averaged theorem',
    title: 'Average over N, and the sign appears — conditionally.',
    status: 'CONDITIONAL',
    formulaLabel: '2 over X times the sum over even N between X and 2X of S main of N over W of N equals minus C 2 times 1 minus log 2 plus big O of log log X over log X, conditional on US2 double prime and LAYER.',
    formula: (
      <>
        <Frac n="2" d={<i>X</i>} /> Σ<sub><i>X</i> ≤ <i>N</i> ≤ 2<i>X</i>, <i>N</i> even</sub>
        <Frac n={<><i>S</i><sub>main</sub>(<i>N</i>)</>} d={<><i>W</i>(<i>N</i>)</>} />
        {' = '}−<i>C</i><sub>2</sub>(1 − ln 2) + <i>O</i>(<Frac n="log log X" d="log X" />)
      </>
    ),
    note: (
      <>AVG-MAIN: the conditional implication is complete — <em>if</em> US2″ and LAYER hold,
      the averaged main range has exactly the heuristic sign and size, with no further
      input beyond standard theorems (Siegel–Walfisz; threshold ineffective). Both
      hypotheses are derivable but unexecuted, so AVG-MAIN is <Stamp kind="CONDITIONAL" />,
      not proved. And even proved, an average has the wrong quantifier for Goldbach:
      the exceptional set may contain any specified <i>N</i>.</>
    ),
    chalk: 'average ≠ every N. wrong quantifier.',
  },
  {
    id: 'geometry',
    no: '10',
    kicker: 'Geometry, scouted and killed',
    title: 'Extra geometry does not see the parity.',
    status: 'FALSIFIED',
    formulaLabel: 'Gaussian and Eisenstein angular geometry: twist-matched, killed. Spectral graph: blind or erasive, killed. Function fields: Frobenius geometry works there, with no transfer to the integers.',
    formula: (
      <>
        <span className="f-struck">ℤ[<i>i</i>] angles</span>{'  ·  '}
        <span className="f-struck">spectral graph</span>{'  ·  '}
        <span className="f-ask">𝔽<sub><i>q</i></sub>[<i>t</i>]: works — no transfer</span>
      </>
    ),
    note: (
      <>Gaussian/Eisenstein norm geometry: Ω, λ and roughness depend only on the norm;
      angles equidistribute for primes and semiprimes alike, and sector coherence is
      twist-matched — a coefficient change, killed. Spectral graphs: reflection depends
      only on residue distributions; mixing erases the prime–semiprime difference faster
      the better it works — killed. Function fields are the laboratory where geometry
      <em> does</em> distinguish prime from twist, via Frobenius/Weil — and Spec ℤ has no
      Frobenius, no second parameter <i>q</i>. Sufficient input identified; no integer lever.</>
    ),
    chalk: 'geometry tested. parity unseen. kills recorded.',
  },
  {
    id: 'live-routes',
    no: '11',
    kicker: 'The two live routes',
    title: 'Spectral reciprocity, and the one-sided fourth moment.',
    status: 'OPEN',
    formulaLabel: 'Literal NEG-MOLL is retired: insufficient, a twist decomposition satisfies it. Repaired NEG-MOLL star is strictly stronger than MIN and open. Mu 4 plus implies MIN, implication proved, statement open. U cubed parity-blind, closed.',
    formula: (
      <>
        <span className="f-struck">literal NEG-MOLL</span> retired · NEG-MOLL*: mollifier <i>T</i><sup>1/2</sup> vs family <i>T</i><sup>2</sup>
        {'  '}<span className="f-note-inline">ratio 1/4 needed; Heath–Brown gives ratio 1</span>
        <span className="f-line" />
        <i>μ</i><sub>4</sub><sup>+</sup>(<i>f</i><sub>0</sub>) = <i>o</i>(1/<i>M</i>),{'  '}<i>f</i> = ℒ/<i>W</i>
        {'   '}·{'   '}
        <span className="f-struck"><i>U</i><sup>3</sup> statistic</span>
      </>
    ),
    note: (
      <>Route one, spectral reciprocity: the spectrum is defined independently of Goldbach,
      so the angle is non-circular — but there is no Motohashi identity for λ
      (ζ(2<i>s</i>)/ζ(<i>s</i>) is not GL(2)), the mollifier/family ratio is 1 where
      BHKM-type theory needs ≈1/4, and the provable bound sits a factor 14.04 from the
      needed sign. Directive 17 then audited the target itself: literal NEG-MOLL
      (per-piece bound plus tail) is insufficient and incomparable with MIN — a twist
      decomposition satisfies it while MIN fails — so it is <Stamp kind="FALSIFIED" /> and
      retired, not renamed. The repaired NEG-MOLL* (joint short margin plus one-sided
      tail) is strictly stronger than MIN, forbidding cancellation MISS-SPEC permits,
      and remains <Stamp kind="OPEN" />. Route two, the
      one-sided fourth moment <i>μ</i><sub>4</sub><sup>+</sup> = <i>o</i>(1/<i>M</i>): the implication
      to MIN is <Stamp kind="PROVED" />, the two-sided form is heuristically false by drift,
      and sign-definite/Fejér majorants restate the problem rather than improve it —
      <Stamp kind="OPEN" />. Friedlander–Iwaniec axiom (B) is calibration only: literal
      <i> G</i> ~ <i>C</i><sub>2</sub><i>W</i> alone would not even give MIN, since provable
      semiprime bounds exceed the prime mass. And the <i>U</i><sup>3</sup> statistic on rough
      complements was computed against the parity twist and a shuffle null: parity-blind,
      closed <Stamp kind="FALSIFIED" /> as a lead.</>
    ),
    chalk: 'literal NEG-MOLL retired. NEG-MOLL* stronger. μ₄⁺ strongest asset.',
  },
  {
    id: 'front-door',
    no: '12',
    kicker: 'The Lean front door',
    title: 'One Estimate proposition. The chain is kernel-checked.',
    status: 'CONDITIONAL',
    formulaLabel: 'Estimate implies MIN implies quantitative Goldbach implies eventual Goldbach. The implication chain is kernel-checked in Lean; Estimate itself is an explicit hypothesis, open.',
    formula: (
      <>
        <span className="f-box f-big">Estimate ⟹ MIN ⟹ QG ⟹ GoldbachEventual</span>
        <span className="f-line" />
        <span className="f-note-inline">778 theorems · 343 definitions · 26 content modules · Lean 4.36, core only</span>
      </>
    ),
    note: (
      <>Every exact identity, conditional implication, twist/LP no-go and finite shadow in
      the research archive is consolidated behind a single <i>Estimate : Prop</i> in
      <i> FrontDoor.lean</i> — five equivalent-or-sufficient forms, equivalence only where
      true. A future analytic lemma proving Estimate drops in and immediately yields MIN,
      quantitative Goldbach, and eventual Goldbach. Estimate itself is an explicit
      hypothesis, never an axiom: the chain is <Stamp kind="PROVED" />, the input is
      <Stamp kind="OPEN" />. Goldbach, MIN, QG and unconditional AVG-MAIN remain NOT proved.</>
    ),
    chalk: 'the door is built. the estimate is not.',
  },
  {
    id: 'negative-logic',
    no: '13',
    kicker: 'Directive 17 · the negative logic',
    title: 'The minimal target, scoped precisely — QG caveat included.',
    status: 'PROVED',
    formulaLabel: 'MISS-SPEC is equivalent to MIN modulo a fixed side-input package. Literal NEG-MOLL does not imply MIN; a twist decomposition satisfies it. Repaired NEG-MOLL star and mu 4 plus are each strictly stronger than MIN and incomparable with each other. Quantitative Goldbach is logically weaker than MIN and open.',
    formula: (
      <>
        MISS-SPEC ⇔ MIN <span className="f-note-inline">mod fixed side-input package</span>
        <span className="f-line" />
        <span className="f-struck">literal NEG-MOLL</span> ⇏ MIN
        {'  ·  '}NEG-MOLL* &gt; MIN{'  ·  '}<i>μ</i><sub>4</sub><sup>+</sup> &gt; MIN
        {'  ·  '}QG &lt; MIN <span className="f-ask">open</span>
      </>
    ),
    note: (
      <>The meta-result, with its scope stated or a referee will state it for us:
      among <em>MIN-implying</em> targets under a <em>fixed side-input package</em>
      (exact assembly, main identification, unsmoothing), MISS-SPEC is equivalent
      to MIN — no strictly weaker sufficient target exists in that class, and any
      piece-wise sufficient form like NEG-MOLL* is strictly stronger because it
      forbids cancellation. That is <strong>not</strong> “no weaker target”:
      quantitative Goldbach QG, <i>G</i>(<i>N</i>) ≥ <i>c·W</i>(<i>N</i>), is logically
      weaker than MIN, remains <Stamp kind="OPEN" />, and attacking QG directly
      (sign-definite / anti-concentration, twist test applied) is not ruled out.
      The μ<sub>4</sub><sup>+</sup> conditional theorem is the strongest formal asset:
      implication to MIN <Stamp kind="PROVED" />, statement <Stamp kind="OPEN" />.
      Goldbach, MIN, QG and unconditional AVG-MAIN are NOT proved. Survey and
      formalization drafts: <i>docs/papers/</i> in the repo.</>
    ),
    chalk: 'scoped: MIN-implying, fixed side inputs. QG weaker, open.',
  },
];


export default function Blackboard() {
  const [revealed, setRevealed] = useState(() => new Set([STEPS[0].id]));
  const [armed, setArmed] = useState(false);
  const refs = useRef({});

  useEffect(() => {
    setArmed(true);
    const io = new IntersectionObserver(
      (entries) => {
        setRevealed((prev) => {
          const next = new Set(prev);
          let changed = false;
          for (const e of entries) {
            if (e.isIntersecting && !next.has(e.target.dataset.step)) {
              next.add(e.target.dataset.step);
              changed = true;
            }
          }
          return changed ? next : prev;
        });
      },
      { threshold: 0.25, rootMargin: '0px 0px -8% 0px' }
    );
    Object.values(refs.current).forEach((el) => el && io.observe(el));
    return () => io.disconnect();
  }, []);

  const revealAll = () => setRevealed(new Set(STEPS.map((s) => s.id)));
  const nextHidden = STEPS.find((s) => !revealed.has(s.id));
  const goNext = () => {
    if (!nextHidden) return;
    setRevealed((prev) => new Set(prev).add(nextHidden.id));
    refs.current[nextHidden.id]?.scrollIntoView({ behavior: 'smooth', block: 'center' });
  };

  return (
    <div className={`board-flow ${armed ? 'armed' : ''}`}>
      <div className="board-controls">
        <span className="board-progress" role="status">
          Board {Math.min(revealed.size, STEPS.length)} of {STEPS.length} written
        </span>
        <span className="board-progress-track" aria-hidden="true">
          <span style={{ width: `${(revealed.size / STEPS.length) * 100}%` }} />
        </span>
        {nextHidden ? (
          <>
            <button type="button" className="chalk-btn" onClick={goNext}>
              Write the next board ↓
            </button>
            <button type="button" className="chalk-btn ghost" onClick={revealAll}>
              Reveal all
            </button>
          </>
        ) : (
          <span className="board-done">The whole board, written. ↓ the ledger</span>
        )}
      </div>

      <ol className="steps">
        {STEPS.map((s) => (
          <li
            key={s.id}
            id={`step-${s.id}`}
            data-step={s.id}
            ref={(el) => { refs.current[s.id] = el; }}
            className={`step ${revealed.has(s.id) ? 'revealed' : 'pending'}`}
          >
            <div className="step-head">
              <span className="step-no" aria-hidden="true">{s.no}</span>
              <div>
                <span className="kicker">{s.kicker}</span>
                <h3>{s.title}</h3>
              </div>
              <Stamp kind={s.status} />
            </div>
            <Formula label={s.formulaLabel}>{s.formula}</Formula>
            <p className="step-note">{s.note}</p>
            <p className="chalk-note" aria-hidden="true">{s.chalk}</p>
          </li>
        ))}
      </ol>
    </div>
  );
}
