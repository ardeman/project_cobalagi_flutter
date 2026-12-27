// Counts clicks on the website's download buttons (website/site.js sends
// them). It keeps one total per button and day, and nothing about the visitor:
// never store or log an address, browser, page or time of day here.
//
// Anyone may read the totals at /stats.json, with GitHub's own download counts;
// the website's statistics page (website/stats.html) shows them.

const SITE = 'https://cobalagi.ardeman.com';

// Every button the website may report; "-top" is the one offered first.
export const BUTTONS = new Set([
  'apple', 'apple-top',
  'play', 'play-top',
  'windows', 'windows-top',
  'linux', 'linux-top',
  'steam',
  'apk-arm64',
  'apk-universal',
]);

const RELEASES = 'https://api.github.com/repos/ardeman/project_cobalagi_flutter/releases';
const FILES = {
  android: /\.apk$/,
  windows: /Windows/,
  linux: /\.AppImage$/,
  macos: /macOS/,
};

// One row of downloads per platform for a release from GitHub's API. The Steam
// installer isn't counted: it downloads the AppImage itself.
export function releaseRow(release) {
  const row = { tag: release.tag_name, published: release.published_at.slice(0, 10) };
  for (const [platform, file] of Object.entries(FILES)) {
    row[platform] = release.assets
      .filter((asset) => file.test(asset.name))
      .reduce((total, asset) => total + asset.download_count, 0);
  }
  return row;
}

async function refreshGitHub(env) {
  const releases = [];
  for (let page = 1; ; page++) {
    const response = await fetch(`${RELEASES}?per_page=100&page=${page}`, {
      headers: { Accept: 'application/vnd.github+json', 'User-Agent': 'cobalagi-clicks' },
    });
    // The last counts stay until GitHub answers again.
    if (!response.ok) throw new Error(`GitHub answered ${response.status}`);
    const batch = await response.json();
    releases.push(...batch.filter((release) => !release.draft));
    if (batch.length < 100) break;
  }
  if (!releases.length) return;
  const insert = env.DB.prepare('INSERT INTO github VALUES (?, ?, ?, ?, ?, ?)');
  await env.DB.batch([
    env.DB.prepare('DELETE FROM github'),
    ...releases.map(releaseRow).map((r) =>
      insert.bind(r.tag, r.published, r.android, r.windows, r.linux, r.macos)),
  ]);
}

async function stats(env) {
  const [today, clicks, releases] = await env.DB.batch([
    env.DB.prepare("SELECT date('now', '+7 hours') AS day"),
    env.DB.prepare('SELECT day, button, count FROM clicks ORDER BY day'),
    env.DB.prepare('SELECT * FROM github ORDER BY published DESC, tag DESC'),
  ]);
  return Response.json(
    { today: today.results[0].day, clicks: clicks.results, releases: releases.results },
    { headers: { 'Access-Control-Allow-Origin': '*', 'Cache-Control': 'public, max-age=300' } },
  );
}

export default {
  async scheduled(controller, env) {
    try {
      await refreshGitHub(env);
      console.log(JSON.stringify({ message: 'GitHub counts refreshed' }));
    } catch (error) {
      console.error(JSON.stringify({ message: 'GitHub counts kept', error: String(error) }));
    }
  },

  async fetch(request, env) {
    if (request.method === 'GET' && new URL(request.url).pathname === '/stats.json') {
      try {
        return await stats(env);
      } catch (error) {
        console.error(JSON.stringify({ message: 'stats not read', error: String(error) }));
        return new Response(null, { status: 500 });
      }
    }
    if (request.method !== 'POST') return new Response(null, { status: 405 });
    // Keeps out previews and other sites; a script can still fake it.
    if (request.headers.get('Origin') !== SITE) return new Response(null, { status: 403 });
    // The button is the path, so there is no body to read.
    const button = new URL(request.url).pathname.slice(1);
    if (!BUTTONS.has(button)) return new Response(null, { status: 404 });
    try {
      // Days are Jakarta's (UTC+7).
      await env.DB.prepare(
        "INSERT INTO clicks (day, button, count) VALUES (date('now', '+7 hours'), ?, 1) " +
        'ON CONFLICT (day, button) DO UPDATE SET count = count + 1',
      ).bind(button).run();
    } catch (error) {
      console.error(JSON.stringify({ message: 'click not counted', error: String(error) }));
      return new Response(null, { status: 500 });
    }
    return new Response(null, { status: 204 });
  },
};
