import { readFileSync } from 'node:fs';
import { run } from 'file:///C:/Users/konar/code/brinelang-site/site/public/demos/brine.js';
const mod = await WebAssembly.compile(readFileSync(process.argv[2]));
const cases = JSON.parse(readFileSync('cases.json', 'utf8'));
let bad = 0;
for (const [e, want] of cases) {
  let out = '';
  await run(mod, { args: [e], stdout: (s) => (out += s), stderr: (s) => (out += s) });
  const got = (out.match(/^value: (.*)$/m) || [])[1];
  if (got !== want) { bad++; if (bad < 5) console.log('MISMATCH', e.slice(0, 80), '\n got', (got || out).slice(0, 80), '\n want', want.slice(0, 80)); }
}
console.log(cases.length, 'cases,', bad, 'wrong');
