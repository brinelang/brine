import { readFileSync } from 'node:fs';
import { run } from 'file:///C:/Users/konar/code/brinelang-site/site/public/demos/brine.js';
const mod = await WebAssembly.compile(readFileSync(process.argv[2]));
for (const v of process.argv.slice(3)) {
  let best = 1e9, out = '';
  for (let i = 0; i < 5; i++) { out = ''; const t = performance.now(); await run(mod, { args: v.split(' '), stdout: (s) => (out += s) }); best = Math.min(best, performance.now() - t); }
  console.log(v.padEnd(10), best.toFixed(1).padStart(7), 'ms', out.trim().slice(0, 80));
}
