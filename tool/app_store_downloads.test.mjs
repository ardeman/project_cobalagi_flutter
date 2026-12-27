// Run with: node --test tool/*.test.mjs
import assert from 'node:assert/strict';
import { test } from 'node:test';
import { countAll, countReport } from './app_store_downloads.mjs';

const HEAD = 'Provider\tProduct Type Identifier\tUnits\tDeveloper Proceeds\tApple Identifier\tDevice';
const row = (type, units, device, app = '6823508005') => `APPLE\t${type}\t${units}\t0\t${app}\t${device}`;
const report = (...rows) => [HEAD, ...rows].join('\n') + '\n';

test('counts first downloads of Coba Lagi only', () => {
  assert.deepEqual(countReport(report(
    row('1F', 5, 'iPhone'), row('1F', 2, 'iPad'), row('F1', 3, 'Desktop'), row('1', 1, 'iPod touch'),
    row('7F', 50, 'iPhone'), row('3F', 40, 'iPhone'), row('IA1', 9, 'iPhone'),
    row('1F', 99, 'iPhone', '6824662589'),
  )), { iphone: 5, ipad: 2, mac: 3, other: 1 });
});

test('uses whole months, and days where a month has no report', async () => {
  const asked = [];
  const reports = {
    'MONTHLY 2026-10': report(row('1F', 10, 'iPhone')),
    'DAILY 2026-11-30': report(row('1F', 4, 'iPad')),
    'DAILY 2026-12-02': report(row('F1', 2, 'Desktop')),
  };
  const counts = await countAll(async (f, d) => {
    asked.push(`${f} ${d}`);
    return reports[`${f} ${d}`] ?? null;
  }, '2026-12-03');
  assert.deepEqual(counts, { iphone: 10, ipad: 4, mac: 2, other: 0 });
  assert.ok(!asked.some((a) => a.startsWith('DAILY 2026-10')));
  assert.equal(asked.at(-1), 'DAILY 2026-12-02');
  assert.equal(asked.length, 2 + 30 + 2);
});

test('uses the yearly report for past years', async () => {
  const asked = [];
  const counts = await countAll(async (f, d) => {
    asked.push(`${f} ${d}`);
    return f === 'YEARLY' ? report(row('1F', 70, 'iPhone')) : null;
  }, '2027-01-02');
  assert.deepEqual([counts.iphone, asked], [70, ['YEARLY 2026', 'DAILY 2027-01-01']]);
});
