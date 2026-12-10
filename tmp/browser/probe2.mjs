import http from 'node:http';
import { readFile } from 'node:fs/promises';
import { join, extname } from 'node:path';
import puppeteer from 'puppeteer-core';
import { brotliCompressSync } from 'node:zlib';
const [dist, hc] = process.argv.slice(2);
const types = { '.html': 'text/html', '.js': 'text/javascript', '.css': 'text/css', '.wasm': 'application/wasm', '.svg': 'image/svg+xml', '.png': 'image/png', '.woff2': 'font/woff2' };
const server = http.createServer(async (req, res) => {
  let p = decodeURIComponent(new URL(req.url, 'http://x').pathname);
  if (p.endsWith('/')) p += 'index.html';
  try { const b = await readFile(join(dist, p)); const z = /\.(html|js|css|wasm|svg)$/.test(p) ? brotliCompressSync(b) : b; res.writeHead(200, { 'content-type': types[extname(p)] || 'application/octet-stream', 'cache-control': 'public, max-age=3600', ...(z !== b ? { 'content-encoding': 'br' } : {}) }); res.end(z); } catch { res.writeHead(404); res.end(); }
}).listen(0);
const browser = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, args: ['--no-sandbox'] });
const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 1000 });
await page.evaluateOnNewDocument((hc) => {
  Object.defineProperty(navigator, 'hardwareConcurrency', { get: () => hc });
  const log = (window.__log = []);
  const W = window.Worker;
  let n = 0;
  window.Worker = function (...a) {
    const w = new W(...a); const k = n++;
    log.push([performance.now(), 'new worker', k]);
    let first = true;
    w.addEventListener('message', (e) => { if (first) { first = false; log.push([performance.now(), 'first reply', k, Math.round(e.data.ms * 10) / 10]); } });
    const pm = w.postMessage.bind(w);
    let firstPost = true;
    w.postMessage = (m, t) => { if (firstPost) { firstPost = false; log.push([performance.now(), 'first post', k]); } return pm(m, t); };
    return w;
  };
}, +hc);
const cdp = await page.createCDPSession();
await cdp.send('Network.emulateNetworkConditions', { offline: false, latency: 40, downloadThroughput: 20e6 / 8, uploadThroughput: 5e6 / 8 });
await page.goto(`http://localhost:${server.address().port}/`, { waitUntil: 'load' });
await new Promise((r) => setTimeout(r, 1500));
await page.evaluate(() => { window.__log.push([performance.now(), 'scroll']); document.querySelector('#demos').scrollIntoView(); });
await page.waitForFunction(() => { const s = document.querySelector('[data-pane="mandel"] [data-status]'); return s.dataset.kind && s.dataset.kind !== 'busy'; }, { timeout: 30000 });
const log = await page.evaluate(() => { window.__log.push([performance.now(), 'done', document.querySelector('[data-pane="mandel"] [data-status]').textContent]); return window.__log; });
for (const [t, ...r] of log) console.log(String(Math.round(t)).padStart(6), ...r);
await browser.close(); server.close();
