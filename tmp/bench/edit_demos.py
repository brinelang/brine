import io

p = r'C:\Users\konar\code\brinelang-site\site\src\components\Demos.astro'
s = io.open(p, encoding='utf-8', newline='').read()
nl = '\r\n' if '\r\n' in s else '\n'
s = s.replace('\r\n', '\n')


def sub(o, n):
    global s
    assert s.count(o) == 1, o[:70]
    s = s.replace(o, n)


a = s.index('  type Result = { code: number; out: string; err: string; ms: number };')
b = s.index('  // Runs one request at a time; while busy, only the newest request waits.')
s = s[:a] + '''  type Result = { code: number; out: string; err: string; ms: number; ints?: Int32Array };

  // Each program is downloaded and compiled once, here, and shared with every worker.
  const modules = new Map<string, Promise<WebAssembly.Module>>();
  function load(name: string): Promise<WebAssembly.Module> {
    let m = modules.get(name);
    if (!m) {
      const url = `/demos/${name}`;
      m = WebAssembly.compileStreaming(fetch(url)).catch(async () => {
        const res = await fetch(url); // served without application/wasm
        if (!res.ok) throw new Error(`${url}: ${res.status}`);
        return WebAssembly.compile(await res.arrayBuffer());
      });
      m.catch(() => modules.delete(name));
      modules.set(name, m);
    }
    return m;
  }

  // A Web Worker that runs demos one at a time; a run that hangs is stopped by restarting it.
  class Runner {
    worker: Worker | null = null;
    seq = 0;
    pending = new Map<number, { resolve: (r: Result) => void; timer: number }>();
    start(): Worker {
      if (!this.worker) {
        this.worker = new Worker('/demos/worker.js', { type: 'module' });
        this.worker.onmessage = ({ data }) => {
          const p = this.pending.get(data.id);
          if (!p) return;
          clearTimeout(p.timer);
          this.pending.delete(data.id);
          p.resolve(data);
        };
      }
      return this.worker;
    }
    async run(wasm: string, args: string[], timeout = 20000, ints = false): Promise<Result> {
      let module: WebAssembly.Module;
      try {
        module = await load(wasm);
      } catch (e) {
        return { code: -1, out: '', err: String(e instanceof Error ? e.message : e), ms: 0 };
      }
      const worker = this.start();
      const id = ++this.seq;
      return new Promise((resolve) => {
        const timer = window.setTimeout(() => {
          this.worker?.terminate();
          this.worker = null;
          for (const [, p] of this.pending) p.resolve({ code: -1, out: '', err: `stopped after ${timeout / 1000} s`, ms: timeout });
          this.pending.clear();
        }, timeout);
        this.pending.set(id, { resolve, timer });
        worker.postMessage({ id, module, args, ints });
      });
    }
  }

  // A few Runners, so runs that don't depend on each other (the Mandelbrot set's tiles) go in parallel.
  class Pool {
    size: number;
    idle: Runner[] = [];
    made = 0;
    waiting: ((r: Runner) => void)[] = [];
    constructor(size: number) {
      this.size = size;
    }
    async run(wasm: string, args: string[], timeout?: number, ints = false): Promise<Result> {
      const r = await this.take();
      try {
        return await r.run(wasm, args, timeout, ints);
      } finally {
        const next = this.waiting.shift();
        if (next) next(r);
        else this.idle.push(r);
      }
    }
    take(): Promise<Runner> {
      if (this.idle.length) return Promise.resolve(this.idle.pop()!);
      if (this.made < this.size) {
        this.made++;
        return Promise.resolve(new Runner());
      }
      return new Promise((resolve) => this.waiting.push(resolve));
    }
    // start every worker now, so the first run doesn't wait for them
    warm() {
      while (this.made < this.size) {
        this.made++;
        const r = new Runner();
        r.start();
        this.idle.push(r);
      }
    }
  }

''' + s[b:]

sub('''    const runner = new Pool(Math.max(2, Math.min(navigator.hardwareConcurrency || 4, 16)));
''', '''    const runner = new Pool(Math.max(2, Math.min(navigator.hardwareConcurrency || 4, 16)));
    // get the workers and programs ready while the page is idle
    const warm = () => {
      runner.warm();
      for (const f of ['mandelbrot.wasm', 'bank.wasm', 'calc.wasm', 'sudoku.wasm', 'samebits.wasm']) load(f).catch(() => {});
    };
    if ('requestIdleCallback' in window) requestIdleCallback(warm, { timeout: 2000 });
    else setTimeout(warm, 300);
''')

sub('''      const paint = (text: string, w: number, h: number) => {
        const vals = new Uint32Array(w * h);
        let i = 0;
        let max = 0;
        for (const row of text.trimEnd().split('\\n')) {
          for (const v of row.split(' ')) {
            const n = +v;
            vals[i++] = n;
            if (n > max) max = n;
          }
        }
''', '''      const paint = (vals: Int32Array, w: number, h: number) => {
        let max = 0;
        for (const v of vals) if (v > max) max = v;
''')

sub('''        // more bands than workers, so one slow band doesn't hold up the rest
        const bands = Math.min(h, runner.size * 4);
        const edge = (i: number) => String(Math.round((i * h) / bands));
        argv.textContent = `${args.join(' ')} 0 ${h}`;
        status('mandel', 'rendering…', 'busy');
        const t = performance.now();
        const rs = await Promise.all(Array.from({ length: bands }, (_, i) => runner.run('mandelbrot.wasm', [...args, edge(i), edge(i + 1)])));
        const ms = performance.now() - t;
        const bad = rs.find((r) => r.code !== 0);
        if (bad) return status('mandel', bad.err.trim().split('\\n').pop() || `exit ${bad.code}`, 'bad');
        paint(rs.map((r) => r.out.trimEnd()).join('\\n'), w, h);
        status('mandel', `${w}×${h}, ${limit} steps, ${fmtMs(ms)} on ${runner.size} workers`, 'ok');''', '''        // small tiles, handed to whichever worker is free, so no worker sits idle
        const T = 64;
        const tiles: number[][] = [];
        for (let y0 = 0; y0 < h; y0 += T) for (let x0 = 0; x0 < w; x0 += T) tiles.push([x0, y0, Math.min(T, w - x0), Math.min(T, h - y0)]);
        argv.textContent = `${args.join(' ')} 0 0 ${T} ${T}`;
        status('mandel', 'rendering…', 'busy');
        const t = performance.now();
        const vals = new Int32Array(w * h);
        const rs = await Promise.all(
          tiles.map(([x0, y0, tw, th]) =>
            runner.run('mandelbrot.wasm', [...args, String(x0), String(y0), String(tw), String(th)], 20000, true).then((r) => {
              const ok = r.code === 0 && r.ints?.length === tw * th;
              if (ok) for (let y = 0; y < th; y++) vals.set(r.ints!.subarray(y * tw, (y + 1) * tw), (y0 + y) * w + x0);
              return ok ? null : r;
            }),
          ),
        );
        const bad = rs.find((r) => r !== null);
        if (bad) return status('mandel', bad.err.trim().split('\\n').pop() || `exit ${bad.code}`, 'bad');
        paint(vals, w, h);
        status('mandel', `${w}×${h}, ${limit} steps, ${fmtMs(performance.now() - t)} on ${runner.size} workers`, 'ok');''')

sub('''The Mandelbrot set gets its cores the
        browser's way: a copy of the program draws each band of rows, in its own Web Worker.''', '''The Mandelbrot set gets its cores the
        browser's way: copies of the program draw its tiles, each in its own Web Worker.''')

io.open(p, 'w', encoding='utf-8', newline='').write(s.replace('\n', nl))
print('ok')
