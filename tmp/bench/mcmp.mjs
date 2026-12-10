import { readFileSync } from 'node:fs';
import { run } from 'file:///C:/Users/konar/code/brinelang-site/site/public/demos/brine.js';
const oldM = await WebAssembly.compile(readFileSync('m.wasm'));
const newM = await WebAssembly.compile(readFileSync('mnew.wasm'));
const go = async (mod, args) => { let out = ''; await run(mod, { args, stdout: (s) => (out += s) }); return out; };
const nums = (s) => s.trim().split(/\s+/).map(Number);
const views = { whole: [-0.6, 0, 3.4], seahorse: [-0.7453, 0.1127, 0.0065], elephant: [0.2925, 0.0149, 0.0105], spiral: [-0.761574, -0.0847596, 0.00012], mini: [-1.7497, 0, 0.0025], deep: [-0.743643887037151, 0.13182590420533, 0.000003], deeper: [-0.743643887037151, 0.13182590420533, 1e-9], bulbedge: [-0.75, 0.002, 1e-6], tail: [-1.99999, 0, 1e-5] };
const [w, h, T] = [960, 600, 64];
for (const [name, v] of Object.entries(views)) {
  const limit = Math.round(Math.min(5000, 250 + 140 * Math.max(0, Math.log2(3.4 / v[2]))));
  const base = [...v.map(String), String(w), String(h), String(limit)];
  let t = performance.now();
  const old = nums(await go(oldM, [...base, '0', String(h)]));
  const tOld = performance.now() - t;
  t = performance.now();
  const img = new Int32Array(w * h);
  for (let y0 = 0; y0 < h; y0 += T) for (let x0 = 0; x0 < w; x0 += T) {
    const tw = Math.min(T, w - x0), th = Math.min(T, h - y0);
    const vals = nums(await go(newM, [...base, String(x0), String(y0), String(tw), String(th)]));
    for (let y = 0; y < th; y++) for (let x = 0; x < tw; x++) img[(y0 + y) * w + x0 + x] = vals[y * tw + x];
  }
  const tNew = performance.now() - t;
  let diff = 0, flips = 0;
  for (let i = 0; i < w * h; i++) if (img[i] !== old[i]) { diff++; if ((img[i] === 0) !== (old[i] === 0)) flips++; }
  console.log(name.padEnd(9), 'old', tOld.toFixed(0).padStart(5), 'ms  new', tNew.toFixed(0).padStart(5), 'ms   pixels different', diff, 'inside/outside flips', flips);
}
