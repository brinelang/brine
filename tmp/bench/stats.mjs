const [cx, cy, span] = process.argv.slice(2).map(Number);
const w = 960, h = 600, limit = Math.round(Math.min(5000, 250 + 140 * Math.max(0, Math.log2(3.4 / span))));
const step = span / w, left = cx - span / 2, top = cy - step * h / 2;
let inIt = 0, outIt = 0, nin = 0, nout = 0, maxed = 0, t = performance.now();
for (let py = 0; py < h; py++) for (let px = 0; px < w; px++) {
  const ci = top + py * step, cr = left + px * step;
  let x = 0, y = 0, ox = 0, oy = 0, i = 0, nc = 8, res = -1;
  while (i < limit) {
    const x2 = x * x, y2 = y * y;
    if (x2 + y2 > 256) { res = 1; break; }
    y = 2 * x * y + ci; x = x2 - y2 + cr; i++;
    if (x === ox && y === oy) { res = 0; break; }
    if (i === nc) { ox = x; oy = y; nc *= 2; }
  }
  if (res === 1) { outIt += i; nout++; } else { inIt += i; nin++; if (res === -1) maxed++; }
}
console.log({ limit, nin, nout, maxed, inIt: (inIt / 1e6).toFixed(1) + 'M', outIt: (outIt / 1e6).toFixed(1) + 'M', jsMs: Math.round(performance.now() - t) });
