// Writes website/app_store.json: how many people downloaded Coba Lagi from the
// App Store, per device and per day, for the statistics page (website/stats.html).
// .github/workflows/pages.yml runs it each time it publishes the website, with
// a key that may only read sales reports. Those reports cover every app of the
// account, money included: write and print nothing but Coba Lagi's downloads.
//
//   ASC_SALES_KEY         the key itself (the .p8 file's text)
//   ASC_SALES_KEY_ID      its key id
//   ASC_ISSUER_ID         App Store Connect → Users and Access → Integrations
//   ASC_VENDOR_NUMBER     App Store Connect → Reports
import { sign } from 'node:crypto';
import { writeFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';
import { gunzipSync } from 'node:zlib';

const APP = '6823508005';
const FIRST_MONTH = '2026-10';
const LIVE = 'https://cobalagi.ardeman.com/app_store.json';
// Apple's codes for a first download; updates and downloading again have others.
const DOWNLOADS = new Set(['1', '1F', '1T', 'F1']);
const DEVICES = { iPhone: 'iphone', iPad: 'ipad', Desktop: 'mac' };

// Adds up a report's downloads of Coba Lagi per device.
export function countReport(text) {
  const [head, ...rows] = text.trim().split('\n').map((line) => line.split('\t').map((c) => c.trim()));
  const at = (name) => {
    const i = head.indexOf(name);
    if (i < 0) throw new Error(`the report has no "${name}"`);
    return i;
  };
  const [app, type, units, device] =
    ['Apple Identifier', 'Product Type Identifier', 'Units', 'Device'].map(at);
  const counts = { iphone: 0, ipad: 0, mac: 0, other: 0 };
  for (const row of rows) {
    if (row[app] !== APP || !DOWNLOADS.has(row[type])) continue;
    counts[DEVICES[row[device]] ?? 'other'] += Number(row[units]);
  }
  return counts;
}

// Every download up to yesterday. [report] gives a report's text, or null when
// Apple has none: nothing sold then, or not ready yet. So a year without a
// report is added up from its months, and a month from its days.
export async function countAll(report, today) {
  const total = { iphone: 0, ipad: 0, mac: 0, other: 0 };
  const add = async (frequency, date) => {
    const text = await report(frequency, date);
    if (text === null) return false;
    for (const [device, n] of Object.entries(countReport(text))) total[device] += n;
    return true;
  };
  const thisMonth = today.slice(0, 7);
  const thisYear = today.slice(0, 4);
  for (let year = Number(FIRST_MONTH.slice(0, 4)); year <= Number(thisYear); year++) {
    if (String(year) < thisYear && await add('YEARLY', String(year))) continue;
    for (let m = 1; m <= 12; m++) {
      const month = `${year}-${String(m).padStart(2, '0')}`;
      if (month < FIRST_MONTH || month > thisMonth) continue;
      if (month < thisMonth && await add('MONTHLY', month)) continue;
      const days = new Date(Date.UTC(year, m, 0)).getUTCDate();
      for (let d = 1; d <= days; d++) {
        const day = `${month}-${String(d).padStart(2, '0')}`;
        if (day < today) await add('DAILY', day);
      }
    }
  }
  return total;
}

// Downloads per day up to yesterday, for the history chart. [known] holds the
// days the website already has: only new days and the last week, whose reports
// may have come late, are asked again. Apple keeps daily reports for a year,
// so older days live on in the website's own file.
export async function countDays(report, today, known = {}) {
  const before = (n) => new Date(Date.parse(today) - n * 864e5).toISOString().slice(0, 10);
  const days = { ...known };
  for (let n = 360; n >= 1; n--) {
    const day = before(n);
    if (day < `${FIRST_MONTH}-01` || (n > 7 && day in known)) continue;
    const text = await report('DAILY', day);
    days[day] = text === null ? 0 : Object.values(countReport(text)).reduce((a, b) => a + b, 0);
  }
  return days;
}

// The numbers the website shows now. When they can't be read this fails and
// nothing is published, since publishing without them would lose old days.
async function readLive() {
  const response = await fetch(`${LIVE}?${Date.now()}`);
  if (response.status === 404) return null;
  if (!response.ok) throw new Error(`the website answered ${response.status}`);
  return response.json();
}

function token({ ASC_SALES_KEY, ASC_SALES_KEY_ID, ASC_ISSUER_ID }) {
  const part = (o) => Buffer.from(JSON.stringify(o)).toString('base64url');
  const now = Math.floor(Date.now() / 1000);
  const text = part({ alg: 'ES256', kid: ASC_SALES_KEY_ID, typ: 'JWT' }) + '.' +
    part({ iss: ASC_ISSUER_ID, iat: now, exp: now + 900, aud: 'appstoreconnect-v1' });
  const signature = sign('sha256', Buffer.from(text), { key: ASC_SALES_KEY, dsaEncoding: 'ieee-p1363' });
  return `${text}.${signature.toString('base64url')}`;
}

async function main() {
  const env = process.env;
  const file = new URL('../website/app_store.json', import.meta.url);
  if (!env.ASC_SALES_KEY) {
    console.log('No App Store key: the statistics page leaves the App Store out.');
    return;
  }
  const live = await readLive();
  try {
    const authorization = `Bearer ${token(env)}`;
    const ask = async (frequency, date) => {
      const query = new URLSearchParams({
        'filter[frequency]': frequency,
        'filter[reportDate]': date,
        'filter[reportType]': 'SALES',
        'filter[reportSubType]': 'SUMMARY',
        'filter[vendorNumber]': env.ASC_VENDOR_NUMBER,
      });
      const response = await fetch(`https://api.appstoreconnect.apple.com/v1/salesReports?${query}`, {
        headers: { Authorization: authorization, Accept: 'application/a-gzip, application/json' },
      });
      if (response.status === 404) return null;
      if (!response.ok) throw new Error(`Apple answered ${response.status} for ${frequency} ${date}`);
      return gunzipSync(Buffer.from(await response.arrayBuffer())).toString();
    };
    const answers = new Map();
    const report = async (frequency, date) => {
      const key = `${frequency} ${date}`;
      if (!answers.has(key)) answers.set(key, await ask(frequency, date));
      return answers.get(key);
    };
    // Apple's days are Pacific time.
    const today = new Intl.DateTimeFormat('en-CA', { timeZone: 'America/Los_Angeles' }).format(new Date());
    const counts = await countAll(report, today);
    const days = await countDays(report, today, live?.days);
    writeFileSync(file, JSON.stringify({ ...counts, days }) + '\n');
    console.log('App Store downloads:', counts);
  } catch (error) {
    // Keep publishing, with the numbers the site shows now.
    console.log(`::warning::App Store downloads not refreshed: ${error.message}`);
    if (live) writeFileSync(file, JSON.stringify(live) + '\n');
  }
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? '').href) await main();
