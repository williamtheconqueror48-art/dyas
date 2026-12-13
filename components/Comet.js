'use client';
import { useEffect, useRef, useState } from 'react';
import { sieve, hlPrediction, fmt } from '../lib/goldbach.js';

// Interactive Goldbach comet: r(n) vs even n, drawn on canvas.
// Controls: range slider (max n shown), Hardy–Littlewood overlay toggle
// (PREDICTED), mod-3 colouring toggle. Hover reads out the nearest point.
export default function Comet({ comet, bound }) {
  const canvasRef = useRef(null);
  const wrapRef = useRef(null);
  const [maxN, setMaxN] = useState(Math.min(bound, 1000000));
  const [showHL, setShowHL] = useState(true);
  const [mod3, setMod3] = useState(true);
  const [hover, setHover] = useState(null);

  useEffect(() => { setMaxN(Math.min(bound, 1000000)); }, [bound]);

  useEffect(() => {
    const canvas = canvasRef.current, wrap = wrapRef.current;
    if (!canvas || !comet) return;
    const draw = () => {
      const W = wrap.clientWidth, H = Math.max(320, Math.min(520, W * 0.52));
      const dpr = window.devicePixelRatio || 1;
      canvas.width = W * dpr; canvas.height = H * dpr;
      canvas.style.width = W + 'px'; canvas.style.height = H + 'px';
      const ctx = canvas.getContext('2d');
      ctx.scale(dpr, dpr);
      const padL = 58, padR = 16, padT = 18, padB = 38;
      const iw = W - padL - padR, ih = H - padT - padB;
      const { n, r } = comet;
      let rMax = 0;
      for (let i = 0; i < n.length; i++) if (n[i] <= maxN && r[i] > rMax) rMax = r[i];
      rMax = Math.ceil(rMax * 1.08);
      const X = (v) => padL + (v / maxN) * iw;
      const Y = (v) => padT + ih - (v / rMax) * ih;
      // blackboard
      ctx.fillStyle = '#0b1226'; ctx.fillRect(0, 0, W, H);
      ctx.strokeStyle = 'rgba(242,234,216,0.07)'; ctx.lineWidth = 1;
      for (let gx = 0; gx <= 10; gx++) { const x = padL + iw * gx / 10; ctx.beginPath(); ctx.moveTo(x, padT); ctx.lineTo(x, padT + ih); ctx.stroke(); }
      for (let gy = 0; gy <= 5; gy++) { const y = padT + ih * gy / 5; ctx.beginPath(); ctx.moveTo(padL, y); ctx.lineTo(padL + iw, y); ctx.stroke(); }
      // axes + labels
      ctx.strokeStyle = 'rgba(242,234,216,0.45)';
      ctx.beginPath(); ctx.moveTo(padL, padT); ctx.lineTo(padL, padT + ih); ctx.lineTo(padL + iw, padT + ih); ctx.stroke();
      ctx.fillStyle = 'rgba(242,234,216,0.75)';
      ctx.font = '12px "Fira Code", monospace';
      for (let gy = 0; gy <= 5; gy++) {
        const v = Math.round(rMax * (1 - gy / 5));
        ctx.fillText(String(v), 10, padT + ih * gy / 5 + 4);
      }
      for (let gx = 0; gx <= 5; gx++) {
        const v = Math.round(maxN * gx / 5);
        const label = fmt(v);
        ctx.fillText(label, Math.min(padL + iw * gx / 5 - ctx.measureText(label).width / 2, W - 70), H - 14);
      }
      ctx.fillText('r(n)', 10, 14);
      // Hardy–Littlewood prediction curves (two bands: mult of 3 / not)
      if (showHL && maxN <= 2000000) {
        const { primes } = sieve(Math.min(maxN, 2000000));
        for (const [test, colour] of [[(v) => v % 3 === 0, 'rgba(232,197,71,0.85)'], [(v) => v % 3 !== 0, 'rgba(125,211,252,0.7)']]) {
          ctx.strokeStyle = colour; ctx.lineWidth = 1.6; ctx.setLineDash([5, 4]);
          ctx.beginPath();
          let started = false;
          for (let v = 100; v <= maxN; v += Math.max(2, Math.floor(maxN / 400) * 2)) {
            if (!test(v)) continue;
            const x = X(v), y = Y(hlPrediction(v, primes));
            if (!started) { ctx.moveTo(x, y); started = true; } else ctx.lineTo(x, y);
          }
          ctx.stroke(); ctx.setLineDash([]);
        }
      }
      // points
      for (let i = 0; i < n.length; i++) {
        if (n[i] > maxN) break;
        ctx.fillStyle = mod3
          ? (n[i] % 3 === 0 ? 'rgba(232,197,71,0.75)' : 'rgba(125,211,252,0.55)')
          : 'rgba(242,234,216,0.6)';
        ctx.fillRect(X(n[i]) - 1, Y(r[i]) - 1, 2, 2);
      }
      if (hover && hover.n <= maxN) {
        ctx.strokeStyle = '#f2ead8'; ctx.lineWidth = 1.4;
        ctx.beginPath(); ctx.arc(X(hover.n), Y(hover.r), 7, 0, Math.PI * 2); ctx.stroke();
      }
    };
    draw();
    const t = setTimeout(draw, 300);
    const ro = new ResizeObserver(draw);
    ro.observe(wrap);
    return () => { clearTimeout(t); ro.disconnect(); };
  }, [comet, maxN, showHL, mod3, hover]);

  const onMove = (e) => {
    if (!comet) return;
    const rect = canvasRef.current.getBoundingClientRect();
    const padL = 58, padR = 16;
    const frac = (e.clientX - rect.left - padL) / (rect.width - padL - padR);
    const target = Math.max(4, Math.min(maxN, Math.round(frac * maxN / 2) * 2));
    // nearest plotted point
    const { n, r } = comet;
    let lo = 0, hi = n.length - 1;
    while (lo < hi) { const mid = (lo + hi) >> 1; if (n[mid] < target) lo = mid + 1; else hi = mid; }
    const cand = [lo - 1, lo].filter((i) => i >= 0 && i < n.length)
      .sort((a, b) => Math.abs(n[a] - target) - Math.abs(n[b] - target))[0];
    if (cand != null) setHover({ n: n[cand], r: r[cand] });
  };

  if (!comet) return <div className="board pending"><p>Comet data pending integration — run <span className="mono">npm run ingest</span> after the compute leg lands.</p></div>;

  return (
    <div>
      <div className="board" ref={wrapRef}>
        <canvas ref={canvasRef} onMouseMove={onMove} onMouseLeave={() => setHover(null)}
          aria-label={`Goldbach comet scatter: r(n) against even n up to ${fmt(maxN)}`} />
      </div>
      <div className="comet-controls">
        <label className="slider-label">
          <span className="label">Show n up to <span className="mono">{fmt(maxN)}</span></span>
          <input type="range" min={1000} max={bound} step={Math.max(2, Math.floor(bound / 500) * 2)}
            value={maxN} onChange={(e) => setMaxN(Number(e.target.value))} />
        </label>
        <button aria-pressed={showHL} onClick={() => setShowHL(!showHL)}>Hardy–Littlewood prediction</button>
        <button aria-pressed={mod3} onClick={() => setMod3(!mod3)}>Colour by n mod 3</button>
      </div>
      <p className="hover-readout mono" aria-live="polite">
        {hover
          ? `n = ${fmt(hover.n)} · r(n) = ${fmt(hover.r)} unordered prime pairs${hover.n % 3 === 0 ? ' · multiple of 3 (upper band)' : ''}`
          : 'Hover the board to read a point. Gold = multiples of 3; blue = the rest. Dashed = PREDICTED (Hardy–Littlewood), points = computed.'}
      </p>
    </div>
  );
}
