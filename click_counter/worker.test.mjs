// Run with: node --test click_counter/*.test.mjs
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import vm from 'node:vm';
import worker, { BUTTONS } from './worker.js';

const read = (path) => readFileSync(new URL(path, import.meta.url), 'utf8');

async function send(path, { method = 'POST', origin = 'https://cobalagi.ardeman.com' } = {}) {
  const counted = [];
  const DB = { prepare: () => ({ bind: (b) => ({ run: async () => counted.push(b) }) }) };
  const request = new Request(`https://count.test/${path}`, { method, headers: { Origin: origin } });
  return { status: (await worker.fetch(request, { DB })).status, counted };
}

test('counts a known button', async () => {
  assert.deepEqual(await send('windows-top'), { status: 204, counted: ['windows-top'] });
});

test('refuses anything else', async () => {
  assert.deepEqual(await send('other'), { status: 404, counted: [] });
  assert.deepEqual(await send('apple', { method: 'GET' }), { status: 405, counted: [] });
  assert.deepEqual(await send('apple', { origin: 'https://example.com' }), { status: 403, counted: [] });
});

test('every download link on the home page has a button the counter knows', () => {
  const source = read('../website/site.js').match(/function downloadButton[\s\S]*?\n {2}}\n/)[0];
  const downloadButton = vm.runInNewContext(`(${source})`);
  const found = new Set();
  for (const [tag, href] of read('../website/index.html').matchAll(/<a [^>]*?href="([^"]+)"[^>]*>/g)) {
    if (!/releases\/download|apps\.apple|play\.google\.com\/store/.test(href)) continue;
    const button = downloadButton(href, tag.includes('for-device'));
    assert.ok(BUTTONS.has(button), `${href} → ${button}`);
    found.add(button);
  }
  assert.deepEqual([...found].sort(), [...BUTTONS].sort());
});

test('the statistics page places every button', () => {
  const source = read('../website/stats.js').match(/var BUTTONS = ({[\s\S]*?});/)[1];
  assert.deepEqual(Object.keys(vm.runInNewContext(`(${source})`)).sort(), [...BUTTONS].sort());
});

test('shares the totals with everyone', async () => {
  const rows = [{ day: '2026-12-27', button: 'apple', count: 2 }];
  const DB = { prepare: () => ({}), batch: async () => [{ results: [{ day: '2026-12-28' }] }, { results: rows }] };
  const response = await worker.fetch(new Request('https://count.test/stats.json'), { DB });
  assert.equal(response.headers.get('Access-Control-Allow-Origin'), '*');
  assert.deepEqual(await response.json(), { today: '2026-12-28', clicks: rows });
});
