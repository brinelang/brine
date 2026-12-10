// node e2e2.mjs <url or dist dir> <workers>
import http from 'node:http';
import { readFile } from 'node:fs/promises';
import { join, extname } from 'node:path';
import puppeteer from 'puppeteer-core';
import { brotliCompressSync } from 'node:zlib';
let [target, hc = '4'] = process.argv.slice(2);
let server;
if (!target.startsWith('http')) {
  const types = { '.html': 'text/html', '.js': 'text/javascript', '.css': 'text/css', '.wasm': 'application/wasm', '.svg': 'image/svg+xml', '.png': 'image/png', '.woff2': 'font/woff2', '.json': 'application/json' };
  const dist = target;
  server = http.createServer(async (req, res) => {
    let p = decodeURIComponent(new URL(req.url, 'http://x').pathname);
    if (p.endsWith('/')) p += 'index.html';
    try { const b = await readFile(join(dist, p)); const z = /\.(html|js|css|wasm|svg)$/.test(p) ? brotliCompressSync(b) : b; res.writeHead(200, { 'content-type': types[extname(p)] || 'application/octet-stream', 'cache-control': 'public, max-age=3600', ...(z !== b ? { 'content-encoding': 'br' } : {}) }); res.end(z); } catch { res.writeHead(404); res.end(); }
  }).listen(0);
  target = `http://localhost:${server.address().port}/`;
}
const browser = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, args: ['--no-sandbox', ...(process.env.JSFLAGS ? ['--js-flags=' + process.env.JSFLAGS] : [])] });
const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 1000 });
await page.evaluateOnNewDocument((hc) => Object.defineProperty(navigator, 'hardwareConcurrency', { get: () => hc }), +hc);
const cdp = await page.createCDPSession();
await cdp.send('Network.enable');
if (process.env.NOCACHE) await cdp.send('Network.setCacheDisabled', { cacheDisabled: true });
if (!process.env.FASTNET) await cdp.send('Network.emulateNetworkConditions', { offline: false, latency: 40, downloadThroughput: 20e6 / 8, uploadThroughput: 5e6 / 8 });
const errors = [];
page.on('pageerror', (e) => errors.push(String(e)));
await page.goto(target, { waitUntil: 'load' });
await new Promise((r) => setTimeout(r, 1500)); // a reader's first look at the top of the page
const timed = (id, action) => page.evaluate(async (id, action) => {
  const s = document.querySelector(`[data-pane="${id}"] [data-status]`);
  const t = performance.now();
  if (action === 'scroll') document.querySelector('#demos').scrollIntoView();
  else if (action === 'zoom') document.querySelector('[data-canvas]').dispatchEvent(new MouseEvent('click', { clientX: document.querySelector('[data-canvas]').getBoundingClientRect().left + document.querySelector('[data-canvas]').getBoundingClientRect().width / 2, clientY: document.querySelector('[data-canvas]').getBoundingClientRect().top + document.querySelector('[data-canvas]').getBoundingClientRect().height / 2, bubbles: true }));
  else if (action.startsWith('tab:')) document.querySelector(`[data-tab="${action.slice(4)}"]`).click();
  else [...document.querySelectorAll('[data-place],[data-example]')].find((b) => b.textContent === action).click();
  await new Promise((r) => setTimeout(r, 0));
  while (!(s.dataset.kind && s.dataset.kind !== 'busy')) await new Promise((r) => setTimeout(r, 1));
  return [Math.round(performance.now() - t), s.textContent];
}, id, action);
const log = (...a) => console.log(...a);
log('scroll to demos', await timed('mandel', 'scroll'));
for (const n of ['Seahorse valley', 'Spiral', 'Mini Mandelbrot', 'Whole set', 'Seahorse valley']) log('mandel', n, await timed('mandel', n));
for (let i = 1; i <= 6; i++) log('zoom in x' + 3 ** i, await timed('mandel', 'zoom'));
log('calc tab', await timed('calc', 'tab:calc'));
for (const e of ['2 ^ 64', '100!', '52! / (5! * 47!)', '9000!', '2 ^ 200000']) log('calc', e, await timed('calc', e));
log('bank tab', await timed('bank', 'tab:bank'));
log('sudoku tab', await timed('sudoku', 'tab:sudoku'));
log('page errors', errors);
await browser.close();
server?.close();
