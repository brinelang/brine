// Serves site/dist and drives the demos in headless Chrome.
// node drive.mjs <dist dir> <screenshot dir>
import http from 'node:http';
import { readFile } from 'node:fs/promises';
import { join, extname } from 'node:path';
import puppeteer from 'puppeteer-core';

const [dist, shots] = process.argv.slice(2);
const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.css': 'text/css', '.wasm': 'application/wasm', '.png': 'image/png', '.svg': 'image/svg+xml', '.json': 'application/json', '.woff2': 'font/woff2', '.webmanifest': 'application/manifest+json', '.ico': 'image/x-icon' };
const server = http.createServer(async (req, res) => {
  let p = decodeURIComponent(new URL(req.url, 'http://x').pathname);
  if (p.endsWith('/')) p += 'index.html';
  try {
    const body = await readFile(join(dist, p));
    res.writeHead(200, { 'content-type': types[extname(p)] || 'application/octet-stream' });
    res.end(body);
  } catch {
    res.writeHead(404);
    res.end();
  }
}).listen(0);
const port = server.address().port;

const browser = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, args: ['--no-sandbox'] });
const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 1000, deviceScaleFactor: 1 });
const errors = [];
page.on('pageerror', (e) => errors.push(String(e)));
page.on('console', (m) => m.type() === 'error' && errors.push(m.text()));
await page.goto(`http://localhost:${port}/`, { waitUntil: 'networkidle0' });
await page.evaluate(() => document.querySelector('#demos').scrollIntoView());

const status = (id) => page.$eval(`[data-pane="${id}"] [data-status]`, (e) => [e.textContent, e.dataset.kind]);
const waitDone = async (id) => {
  await page.waitForFunction((id) => { const s = document.querySelector(`[data-pane="${id}"] [data-status]`); return s && s.dataset.kind && s.dataset.kind !== 'busy'; }, { timeout: 60000 }, id);
  return status(id);
};
const tab = async (id) => { await page.click(`[data-tab="${id}"]`); await new Promise((r) => setTimeout(r, 200)); };
const shot = (name) => page.$eval('#demos', (e) => e.scrollIntoView()).then(() => page.screenshot({ path: join(shots, name + '.png') }));
const log = (...a) => console.log(...a);

// Mandelbrot: each place, timed
log('workers', await page.evaluate(() => navigator.hardwareConcurrency));
log('mandel', await waitDone('mandel'));
for (const name of ['Seahorse valley', 'Elephant valley', 'Spiral', 'Mini Mandelbrot', 'Whole set']) {
  await page.evaluate((n) => [...document.querySelectorAll('[data-place]')].find((b) => b.textContent === n).click(), name);
  await new Promise((r) => setTimeout(r, 50));
  log('mandel', name, await waitDone('mandel'));
}
await shot('mandel');

// Break the bank
await tab('bank');
log('bank', await waitDone('bank'));
const cmds = ['send ann bob 50', 'send dee ann 500', 'send bob cy -100', 'split dee', 'split dee', 'send ann zed 10', 'send cy cy 200', 'send bob ann 99999999999999999999', 'SEND ann bob 1e3', 'send ann bob 350', '   ', 'split', 'send ann bob 0', 'send bob ann 9223372036854775807'];
for (const c of cmds) {
  await page.$eval('[data-bank-in]', (e, c) => { e.value = c; }, c);
  await page.click('[data-bank-form] button');
  await new Promise((r) => setTimeout(r, 30));
  await waitDone('bank');
}
await page.waitForFunction(() => +document.querySelector('[data-tries]').textContent >= 13, { timeout: 30000 });
log('bank log', await page.$$eval('[data-log] li', (ls) => ls.map((l) => l.textContent).reverse()));
log('bank score', await page.$eval('.score', (e) => e.textContent.replace(/\s+/g, ' ').trim()));
log('bank balances', await page.$$eval('[data-acct] [data-bal]', (b) => b.map((x) => x.textContent)));
await page.click('[data-rule="1"] [data-proof]');
await page.hover('[data-rule="2"]');
log('bank highlighted lines', await page.$$eval('[data-pane="bank"] .line.rule', (l) => l.map((x) => x.textContent.trim())));
await shot('bank');
await page.click('[data-reset]');
await waitDone('bank');
log('bank after reset', await page.$$eval('[data-acct] [data-bal]', (b) => b.map((x) => x.textContent)), await page.$eval('[data-tries]', (e) => e.textContent));

// Calculator
await tab('calc');
log('calc', await waitDone('calc'));
for (const e of ['2 ^ 64', '100!', '52! / (5! * 47!)', '-7 / 2', '9000!', '2 ^ 200000', '7 / (3 - 3)', '(1 + 2']) {
  await page.evaluate((e) => [...document.querySelectorAll('[data-example]')].find((b) => b.textContent === e).click(), e);
  await new Promise((r) => setTimeout(r, 50));
  const st = await waitDone('calc');
  const out = await page.$eval('[data-calc-out]', (o) => [...o.querySelectorAll('.msg')].map((m) => m.textContent.slice(0, 90)).join(' | '));
  log('calc', e, st[0], '=>', out);
}
await page.evaluate(() => [...document.querySelectorAll('[data-example]')].find((b) => b.textContent === '100!').click());
await waitDone('calc');
await shot('calc');

// Sudoku
await tab('sudoku');
log('sudoku', await waitDone('sudoku'), await page.$eval('[data-sudoku-out]', (o) => o.textContent));
for (const name of ['Easy', '17 clues', 'Empty', 'Impossible', "World's hardest"]) {
  await page.evaluate((n) => [...document.querySelectorAll('[data-puzzle]')].find((b) => b.textContent === n).click(), name);
  await new Promise((r) => setTimeout(r, 50));
  log('sudoku', name, await waitDone('sudoku'), await page.$eval('[data-sudoku-out]', (o) => o.textContent));
}
await shot('sudoku');
// type a conflicting digit into the first empty square of row 1
await page.focus('[data-cell="1"]');
await page.keyboard.type('8');
await new Promise((r) => setTimeout(r, 50));
log('sudoku typed 8', await waitDone('sudoku'), await page.$eval('[data-sudoku-out]', (o) => o.textContent));

// Same bits
await tab('sum');
log('sum', await waitDone('sum'));

// phone width
await page.setViewport({ width: 390, height: 900, deviceScaleFactor: 2 });
await tab('bank');
await shot('bank-phone');
await tab('sudoku');
await shot('sudoku-phone');

log('page errors', errors);
await browser.close();
server.close();
