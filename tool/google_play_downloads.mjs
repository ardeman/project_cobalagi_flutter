// Writes website/google_play.json: how many people installed Coba Lagi from
// Google Play, in all and per day, for the statistics page (website/stats.html).
// .github/workflows/pages.yml runs it each time it publishes the website, as a
// service account that may only read Play Console's reports. They cover every
// app of the account: read, write and print nothing but Coba Lagi's installs.
//
//   GOOGLE_PLAY_TOKEN    an access token (scope devstorage.read_only)
//   GOOGLE_PLAY_BUCKET   Play Console → Download reports → Statistics →
//                        Copy Cloud Storage URI, without gs:// and the folder
import { writeFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';

const PREFIX = 'stats/installs/installs_com.ardeman.cobalagi_';
const LIVE = 'https://cobalagi.ardeman.com/google_play.json';

// A monthly overview report's people who installed the app: { day: number }.
export function countReport(text) {
  const [head, ...rows] = text.trim().split(/\r?\n/).map((line) => line.split(','));
  const date = head.indexOf('Date');
  const at = head.indexOf('Daily User Installs');
  if (date < 0 || at < 0) throw new Error('the report has no "Date" or "Daily User Installs"');
  const days = {};
  for (const row of rows) {
    const n = Number(row[at]);
    if (!Number.isInteger(n)) throw new Error('the report has a row without a number');
    if (!/^\d{4}-\d\d-\d\d$/.test(row[date])) throw new Error('the report has a row without a day');
    days[row[date]] = (days[row[date]] ?? 0) + n;
  }
  return days;
}

// The monthly overview reports among the bucket's files.
export const overviews = (names) =>
  names.filter((name) => name.startsWith(PREFIX) && /^\d{6}_overview\.csv$/.test(name.slice(PREFIX.length)));

async function main() {
  const { GOOGLE_PLAY_TOKEN, GOOGLE_PLAY_BUCKET } = process.env;
  if (!GOOGLE_PLAY_BUCKET) {
    console.log('No Google Play access: the statistics page leaves Google Play out.');
    return;
  }
  const file = new URL('../website/google_play.json', import.meta.url);
  try {
    if (!GOOGLE_PLAY_TOKEN) throw new Error('signing in to Google failed');
    const get = async (path) => {
      const response = await fetch(`https://storage.googleapis.com/storage/v1/b/${GOOGLE_PLAY_BUCKET}/o${path}`, {
        headers: { Authorization: `Bearer ${GOOGLE_PLAY_TOKEN}` },
      });
      if (!response.ok) throw new Error(`Google answered ${response.status}`);
      return response;
    };
    const list = await (await get(`?prefix=${encodeURIComponent(PREFIX)}&fields=items(name)&maxResults=1000`)).json();
    const names = overviews((list.items ?? []).map((item) => item.name));
    if (!names.length) throw new Error('Google has no install reports');
    const months = await Promise.all(names.map(async (name) => {
      const bytes = await (await get(`/${encodeURIComponent(name)}?alt=media`)).arrayBuffer();
      return countReport(new TextDecoder('utf-16le').decode(bytes));
    }));
    const days = Object.assign({}, ...months);
    const downloads = Object.values(days).reduce((a, b) => a + b, 0);
    writeFileSync(file, JSON.stringify({ downloads, days }) + '\n');
    console.log('Google Play downloads:', downloads);
  } catch (error) {
    // Keep publishing, with the number the site shows now.
    console.log(`::warning::Google Play downloads not refreshed: ${error.message}`);
    const live = await fetch(LIVE).catch(() => null);
    if (live?.ok) writeFileSync(file, JSON.stringify(await live.json()) + '\n');
  }
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? '').href) await main();
