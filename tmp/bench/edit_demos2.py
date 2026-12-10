import io

p = r'C:\Users\konar\code\brinelang-site\site\src\components\Demos.astro'
s = io.open(p, encoding='utf-8', newline='').read()
nl = '\r\n' if '\r\n' in s else '\n'
s = s.replace('\r\n', '\n')


def sub(o, n):
    global s
    assert s.count(o) == 1, o[:70]
    s = s.replace(o, n)


sub('''  // A Web Worker that runs demos one at a time; a run that hangs is stopped by restarting it.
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
''', '''  // The worker's script with brine.js in it, fetched once (both are preloaded) instead of by every worker.
  const workerUrl = (async () => {
    const text = (url: string) => fetch(url).then((r) => (r.ok ? r.text() : Promise.reject(new Error(url))));
    const js = (code: string) => URL.createObjectURL(new Blob([code], { type: 'text/javascript' }));
    try {
      const [worker, brine] = await Promise.all([text('/demos/worker.js'), text('/demos/brine.js')]);
      return js(worker.replace(`'./brine.js'`, JSON.stringify(js(brine))));
    } catch {
      return '/demos/worker.js';
    }
  })();

  // A Web Worker that runs demos one at a time; a run that hangs is stopped by restarting it.
  class Runner {
    worker: Promise<Worker> | null = null;
    seq = 0;
    pending = new Map<number, { resolve: (r: Result) => void; timer: number }>();
    start(): Promise<Worker> {
      if (!this.worker) {
        this.worker = workerUrl.then((url) => {
          const w = new Worker(url, { type: 'module' });
          w.onmessage = ({ data }) => {
            const p = this.pending.get(data.id);
            if (!p) return;
            clearTimeout(p.timer);
            this.pending.delete(data.id);
            p.resolve(data);
          };
          return w;
        });
      }
      return this.worker;
    }
''')
sub('''      const worker = this.start();
      const id = ++this.seq;
      return new Promise((resolve) => {
        const timer = window.setTimeout(() => {
          this.worker?.terminate();
          this.worker = null;''', '''      const worker = await this.start();
      const id = ++this.seq;
      return new Promise((resolve) => {
        const timer = window.setTimeout(() => {
          worker.terminate();
          this.worker = null;''')
sub('''<section''', '''<link rel="preload" href="/demos/mandelbrot.wasm" as="fetch" type="application/wasm" crossorigin />
<link rel="preload" href="/demos/worker.js" as="fetch" crossorigin />
<link rel="preload" href="/demos/brine.js" as="fetch" crossorigin />
<section''')
io.open(p, 'w', encoding='utf-8', newline='').write(s.replace('\n', nl))
print('ok')
