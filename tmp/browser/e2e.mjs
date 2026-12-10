// node e2e.mjs <url> [cpuSlowdown]
import puppeteer from 'puppeteer-core';
const [url, slow = '1'] = process.argv.slice(2);
const browser = await puppeteer.launch({ executablePath: 'C:/Program Files/Google/Chrome/Application/chrome.exe', headless: true, args: ['--no-sandbox'] });
const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 1000 });
const cdp = await page.createCDPSession();
await cdp.send('Network.setCacheDisabled', { cacheDisabled: true });
if (+slow > 1) await cdp.send('Emulation.setCPUThrottlingRate', { rate: +slow });
await page.goto(url, { waitUntil: 'load' });
// time from an action to the status settling, plus one painted frame
const timed = (id, action) => page.evaluate(async (id, action) => {
  const s = document.querySelector(`[data-pane="${id}"] [data-status]`);
  const t = performance.now();
  if (action === 'scroll') document.querySelector('#demos').scrollIntoView();
  else if (action.startsWith('tab:')) document.querySelector(`[data-tab="${action.slice(4)}"]`).click();
  else [...document.querySelectorAll('[data-place],[data-example]')].find((b) => b.textContent === action).click();
  await new Promise((r) => setTimeout(r, 0));
  while (!(s.dataset.kind && s.dataset.kind !== 'busy')) await new Promise((r) => requestAnimationFrame(r));
  await new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
  return [Math.round(performance.now() - t), s.textContent];
}, id, action);
const log = (...a) => console.log(...a);
log('scroll to demos (cold)', await timed('mandel', 'scroll'));
for (const n of ['Seahorse valley', 'Spiral', 'Mini Mandelbrot', 'Whole set', 'Seahorse valley']) log('mandel', n, await timed('mandel', n));
log('calc tab (cold)', await timed('calc', 'tab:calc'));
for (const e of ['2 ^ 64', '100!', '52! / (5! * 47!)', '9000!', '2 ^ 200000', '-7 / 2']) log('calc', e, await timed('calc', e));
log('bank tab (cold)', await timed('bank', 'tab:bank'));
log('sudoku tab (cold)', await timed('sudoku', 'tab:sudoku'));
await browser.close();
