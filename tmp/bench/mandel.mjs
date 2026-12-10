import { readFileSync } from 'node:fs';
import { run } from 'file:///C:/Users/konar/code/brinelang-site/site/public/demos/brine.js';
const t0 = performance.now();
const mod = await WebAssembly.compile(readFileSync(process.argv[2]));
console.log('compile', (performance.now() - t0).toFixed(1), 'ms');
const go = async (args) => { let out = ''; const t = performance.now(); await run(mod, { args, stdout: (s) => (out += s) }); return [performance.now() - t, out]; };
for (let i = 0; i < 3; i++) console.log('empty band run', (await go(['-0.5', '0', '3.4', '960', '600', '250', '0', '0']))[0].toFixed(2), 'ms');
// whole picture single thread, then parse cost
const views = { whole: ['-0.6', '0', '3.4'], seahorse: ['-0.7453', '0.1127', '0.0065'], deep: ['-0.743643887037151', '0.131825904205330', '0.000003'], deeper: ['-0.743643887037151', '0.131825904205330', '1e-9'] };
for (const [name, v] of Object.entries(views)) {
  const limit = Math.round(Math.min(5000, 250 + 140 * Math.max(0, Math.log2(3.4 / +v[2]))));
  const [ms, out] = await go([...v, '960', '600', String(limit), '0', '600']);
  const t = performance.now();
  const vals = new Uint32Array(960 * 600); let i = 0;
  for (const row of out.trimEnd().split('\n')) for (const x of row.split(' ')) vals[i++] = +x;
  console.log(name, 'limit', limit, 'run', ms.toFixed(0), 'ms; output', (out.length / 1e6).toFixed(2), 'MB; parse', (performance.now() - t).toFixed(1), 'ms');
}
