// node bench.mjs file.wasm reps args...  -> time per run (best), output size
import { readFile } from "node:fs/promises";
import { WASI } from "node:wasi";
import { writeSync, openSync, closeSync } from "node:fs";
const [file, reps, ...args] = process.argv.slice(2);
const module = await WebAssembly.compile(await readFile(file));
let best = 1e9, size = 0;
for (let r = 0; r < +reps; r++) {
  const fd = openSync("out.txt", "w");
  const wasi = new WASI({ version: "preview1", args: [file, ...args], env: {}, stdout: fd, returnOnExit: true });
  const inst = await WebAssembly.instantiate(module, wasi.getImportObject());
  const t = performance.now();
  const code = wasi.start(inst);
  const dt = performance.now() - t;
  closeSync(fd);
  if (code !== 0) console.log("exit", code);
  best = Math.min(best, dt);
}
const out = await readFile("out.txt");
console.log(`${file}: best ${best.toFixed(1)} ms, out ${out.length} bytes`);
