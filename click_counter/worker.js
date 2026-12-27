// Counts clicks on the website's download buttons (website/site.js sends
// them). It keeps one total per button and day, and nothing about the visitor:
// never store or log an address, browser, page or time of day here.
//
// Anyone may read the totals at /stats.json; the website's statistics page (website/stats.html) shows them.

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

async function stats(env) {
  const [today, clicks] = await env.DB.batch([
    env.DB.prepare("SELECT date('now', '+7 hours') AS day"),
    env.DB.prepare('SELECT day, button, count FROM clicks ORDER BY day'),
  ]);
  return Response.json(
    { today: today.results[0].day, clicks: clicks.results },
    { headers: { 'Access-Control-Allow-Origin': '*', 'Cache-Control': 'public, max-age=300' } },
  );
}

export default {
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
