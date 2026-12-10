import { readFileSync } from 'node:fs';
import { run } from 'file:///C:/Users/konar/code/brinelang-site/site/public/demos/brine.js';
const mod = await WebAssembly.compile(readFileSync(process.argv[2]));
const exprs = process.argv.slice(3);
for (const e of exprs) {
  let best = 1e9, out = '';
  for (let i = 0; i < 5; i++) {
    out = '';
    const t = performance.now();
    await run(mod, { args: [e], stdout: (s) => (out += s), stderr: () => {} });
    best = Math.min(best, performance.now() - t);
  }
  const v = (out.match(/^(value|error): (.*)$/m) || [, '', ''])[2];
  console.log(`${best.toFixed(1).padStart(7)} ms  ${e.padEnd(28)} ${v.length > 30 ? v.slice(0, 12) + '…(' + v.length + ')' : v}`);
}
