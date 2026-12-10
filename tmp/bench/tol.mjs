const views = { whole: [-0.6, 0, 3.4], seahorse: [-0.7453, 0.1127, 0.0065], elephant: [0.2925, 0.0149, 0.0105], spiral: [-0.761574, -0.0847596, 0.00012], mini: [-1.7497, 0, 0.0025], deep: [-0.743643887037151, 0.13182590420533, 0.000003], deeper: [-0.743643887037151, 0.13182590420533, 1e-9], edge1e12: [-0.743643887037151, 0.13182590420533, 1e-12], tail: [-1.99999, 0, 1e-5], bulbedge: [-0.75, 0.002, 1e-6] };
const K = +process.argv[2];
for (const [name, [cx, cy, span]] of Object.entries(views)) {
  const w = 480, h = 300, limit = Math.round(Math.min(5000, 250 + 140 * Math.max(0, Math.log2(3.4 / span))));
  const step = span / w, left = cx - span / 2, top = cy - step * h / 2;
  const eps = step * K;
  let it0 = 0, it1 = 0, diff = 0, valdiff = 0;
  for (let py = 0; py < h; py++) for (let px = 0; px < w; px++) {
    const ci = top + py * step, cr = left + px * step;
    const esc = (tol) => {
      let x = 0, y = 0, ox = 0, oy = 0, i = 0, nc = 8;
      while (i < limit) {
        const x2 = x * x, y2 = y * y;
        if (x2 + y2 > 256) return [i, i];
        y = 2 * x * y + ci; x = x2 - y2 + cr; i++;
        if (Math.abs(x - ox) <= tol && Math.abs(y - oy) <= tol) return [0, i];
        if (i === nc) { ox = x; oy = y; nc *= 2; }
      }
      return [0, i];
    };
    const [a, ia] = esc(0), [b, ib] = esc(eps);
    it0 += ia; it1 += ib;
    if ((a === 0) !== (b === 0)) diff++;
  }
  console.log(name.padEnd(9), 'limit', String(limit).padEnd(5), 'iters', (it0 / 1e6).toFixed(1).padStart(6), '->', (it1 / 1e6).toFixed(1).padStart(6), 'M; pixels changed', diff);
}
