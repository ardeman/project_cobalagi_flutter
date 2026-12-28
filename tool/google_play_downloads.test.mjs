// Run with: node --test tool/*.test.mjs
import assert from 'node:assert/strict';
import { test } from 'node:test';
import { countReport, overviews } from './google_play_downloads.mjs';

test('counts the people who installed the app per day', () => {
  assert.deepEqual(countReport(
    'Date,Package name,Daily Device Installs,Daily User Installs,Update events\r\n' +
    '2026-12-01,com.ardeman.cobalagi,9,2,50\r\n2026-12-02,com.ardeman.cobalagi,9,3,50\r\n'),
  { '2026-12-01': 2, '2026-12-02': 3 });
});

test('refuses a report it does not understand', () => {
  assert.throws(() => countReport('Date,Installs\n2026-12-01,3\n'));
  assert.throws(() => countReport('Date,Daily User Installs\n2026-12-01\n'));
  assert.throws(() => countReport('Date,Daily User Installs\nDec 1,3\n'));
});

test('reads only the monthly overviews of Coba Lagi', () => {
  const at = 'stats/installs/installs_';
  assert.deepEqual(overviews([
    `${at}com.ardeman.cobalagi_202612_overview.csv`,
    `${at}com.ardeman.cobalagi_202612_country.csv`,
    `${at}com.ardeman.cobalagi_two_202612_overview.csv`,
    `${at}com.ardeman.other_202612_overview.csv`,
  ]), [`${at}com.ardeman.cobalagi_202612_overview.csv`]);
});
