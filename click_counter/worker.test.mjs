// Run with: node --test click_counter/*.test.mjs
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import vm from 'node:vm';
import worker, { BUTTONS, releaseRow } from './worker.js';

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

test('adds up a release per platform, without checksums or the Steam installer', () => {
  const asset = (name, download_count) => ({ name, download_count });
  assert.deepEqual(releaseRow({
    tag_name: 'v1.0.0+1',
    published_at: '2026-12-01T10:00:00Z',
    assets: [
      asset('cobalagi-arm64-v8a.apk', 3), asset('cobalagi-universal.apk', 2),
      asset('CobaLagi-Windows-x64.zip', 4), asset('CobaLagi-x86_64.AppImage', 5),
      asset('CobaLagi-macOS.zip', 6), asset('CobaLagi-Steam-Installer.desktop', 7),
      asset('SHA256SUMS.txt', 8),
    ],
  }), { tag: 'v1.0.0+1', published: '2026-12-01', android: 5, windows: 4, linux: 5, macos: 6 });
});
