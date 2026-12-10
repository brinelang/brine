import http from 'node:http';
import { readFile } from 'node:fs/promises';
import { join, extname } from 'node:path';
import puppeteer from 'puppeteer-core';
const dist = process.argv[2];
const types = { '.html': 'text/html', '.js': 'text/javascript', '.css': 'text/css', '.wasm': 'application/wasm', '.svg': 'image/svg+xml', '.png': 'image/png', '.woff2': 'font/woff2' };
const server = http.createServer(async (req, res) => {
  let p = decodeURIComponent(new URL(req.url, 'http://x').pathname);
  if (p.endsWith('/')) p += 'index.html';
  try { const b = await readFile(join(dist, p)); res.writeHead(200, { 'content-type': types[extname(p)] || 'application/octet-stream' }); res.end(b); } catch { res.writeHead(404); res.end(); }
}).listen(0);
const browser = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, args: ['--no-sandbox'] });
const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 1000 });
const cdp = await page.createCDPSession();
await cdp.send('Network.enable');
await cdp.send('Network.setCacheDisabled', { cacheDisabled: true });
await cdp.send('Network.emulateNetworkConditions', { offline: false, latency: 40, downloadThroughput: 20e6 / 8, uploadThroughput: 5e6 / 8 });
const t0 = Date.now();
const reqs = [];
cdp.on('Network.requestWillBeSent', (e) => reqs.push({ id: e.requestId, url: e.request.url.replace(/^http:\/\/localhost:\d+/, ''), start: Date.now() - t0 }));
cdp.on('Network.loadingFinished', (e) => { const r = reqs.find((x) => x.id === e.requestId); if (r) { r.end = Date.now() - t0; r.kb = Math.round(e.encodedDataLength / 1024); } });
await page.goto(`http://localhost:${server.address().port}/`, { waitUntil: 'load' });
console.log('load event at', Date.now() - t0, 'ms');
await new Promise((r) => setTimeout(r, 1500));
const big = reqs.filter((r) => r.kb > 30 || r.url.includes('/demos/')).sort((a, b) => a.start - b.start);
for (const r of big.slice(0, 40)) console.log(String(r.start).padStart(6), String(r.end ?? '-').padStart(6), String(r.kb ?? '').padStart(5), 'KB', r.url.slice(0, 70));
console.log('total KB', reqs.reduce((n, r) => n + (r.kb || 0), 0), 'requests', reqs.length);
await browser.close(); server.close();
