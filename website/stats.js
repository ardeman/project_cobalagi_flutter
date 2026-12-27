// The statistics page: download counts saved with the website when it is
// published, from GitHub (tool/website_downloads.sh), Google Play
// (tool/google_play_downloads.mjs) and the App Store
// (tool/app_store_downloads.mjs), and clicks from our own counter
// (click_counter/). One can fail without hiding the others.
(function () {
  var FIRST_DAY = '2026-12-27';
  var DAYS = 30;
  // Every download button and the platform it counts for.
  var BUTTONS = {
    'apple': 'App Store', 'apple-top': 'App Store',
    'play': 'Google Play', 'play-top': 'Google Play',
    'windows': 'Windows', 'windows-top': 'Windows',
    'linux': 'Linux', 'linux-top': 'Linux',
    'steam': 'Steam',
    'apk-arm64': 'Android (APK)', 'apk-universal': 'Android (APK)'
  };
  var PLATFORMS = { android: 'Android', windows: 'Windows', linux: 'Linux', macos: 'macOS' };
  var DEVICES = { iphone: 'iPhone', ipad: 'iPad', mac: 'Mac' };
  var WORDS = {
    id: { day: 'Hari', clicks: 'Klik', release: 'Rilis', total: 'Total', other: 'Lainnya' },
    en: { day: 'Day', clicks: 'Clicks', release: 'Release', total: 'Total', other: 'Other' }
  };
  var releases = null;
  var appStore = null;
  var googlePlay = null;
  var data = null;

  function $(id) { return document.getElementById(id); }
  function lang() { return document.documentElement.lang === 'en' ? 'en' : 'id'; }
  function number(n) { return n.toLocaleString(lang() === 'en' ? 'en' : 'id-ID'); }
  function dayName(day, year) {
    var options = { day: 'numeric', month: 'short', timeZone: 'UTC' };
    if (year) options.year = 'numeric';
    return new Date(day + 'T00:00Z').toLocaleDateString(lang() === 'en' ? 'en-GB' : 'id-ID', options);
  }
  function addDays(day, n) {
    return new Date(Date.parse(day) + n * 864e5).toISOString().slice(0, 10);
  }
  function el(tag, text, className) {
    var node = document.createElement(tag);
    if (text !== undefined) node.textContent = text;
    if (className) node.className = className;
    return node;
  }
  function show(id, node) { $(id).replaceChildren(node); }

  function table(head, rows) {
    var t = el('table');
    function add(cells, tag) {
      var row = t.appendChild(el('tr'));
      cells.forEach(function (c) { row.append(el(tag, typeof c === 'number' ? number(c) : c)); });
    }
    add(head, 'th');
    rows.forEach(function (r) { add(r, 'td'); });
    return t;
  }

  // Bars from the most to the least, each with its number.
  function bars(totals) {
    var names = Object.keys(totals).sort(function (a, b) { return totals[b] - totals[a]; });
    var most = Math.max(1, totals[names[0]]);
    var box = el('div', undefined, 'stats-bars');
    names.forEach(function (name) {
      var track = el('div', undefined, 'track');
      var bar = track.appendChild(el('i'));
      bar.style.width = totals[name] / most * 100 + '%';
      track.append(el('span', number(totals[name])));
      box.append(el('span', name), track);
    });
    return box;
  }

  // The smallest of 1, 2, 5, 10, 20… that four steps of cover the most.
  function stepFor(most) {
    for (var unit = 1; ; unit *= 10) {
      for (var i = 0; i < 3; i++) {
        var step = [1, 2, 5][i] * unit;
        if (step * 4 >= most) return step;
      }
    }
  }

  function columns(days) {
    var step = stepFor(Math.max.apply(null, days.map(function (d) { return d[1]; })));
    var plot = el('div', undefined, 'stats-plot');
    for (var i = 1; i <= 4; i++) {
      var line = plot.appendChild(el('div', undefined, 'line'));
      line.style.bottom = i * 25 + '%';
      line.append(el('span', number(i * step)));
    }
    var cols = plot.appendChild(el('div', undefined, 'cols'));
    var every = Math.ceil(days.length / (innerWidth < 600 ? 4 : 8));
    days.forEach(function (d, i) {
      var col = cols.appendChild(el('div', undefined, 'col'));
      col.append(el('i'), el('em', dayName(d[0]) + ': ' + number(d[1])));
      col.firstChild.style.height = d[1] / (step * 4) * 100 + '%';
      if (i < days.length / 2) col.classList.add('early');
      if ((days.length - 1 - i) % every === 0) col.append(el('b', dayName(d[0])));
    });
    return plot;
  }

  function renderGitHub() {
    if (!releases) return;
    var words = WORDS[lang()];
    var keys = Object.keys(PLATFORMS);
    var github = {};
    var all = 0;
    keys.forEach(function (k) { github[PLATFORMS[k]] = 0; });
    var rows = releases.map(function (r) {
      var total = 0;
      keys.forEach(function (k) { github[PLATFORMS[k]] += r[k]; total += r[k]; });
      all += total;
      return [r.tag.replace(/^v(.+)\+(\d+)$/, '$1 ($2)'), total].concat(keys.map(function (k) { return r[k]; }));
    });
    $('github-total').textContent = number(all);
    show('github-platforms', bars(github));
    show('github-releases', table(
      [words.release, words.total].concat(keys.map(function (k) { return PLATFORMS[k]; })), rows));
  }

  function renderGooglePlay() {
    if (googlePlay) $('google-play-total').textContent = number(googlePlay.downloads);
  }

  function renderAppStore() {
    if (!appStore) return;
    var devices = {};
    var all = appStore.other;
    Object.keys(DEVICES).forEach(function (d) { devices[DEVICES[d]] = appStore[d]; all += appStore[d]; });
    if (appStore.other) devices[WORDS[lang()].other] = appStore.other;
    $('app-store-total').textContent = number(all);
    show('app-store-devices', bars(devices));
  }

  function renderClicks() {
    if (!data) return;
    var words = WORDS[lang()];
    var from = addDays(data.today, 1 - DAYS);
    if (from < FIRST_DAY) from = FIRST_DAY;
    var clicks = {};
    Object.keys(BUTTONS).forEach(function (b) { clicks[BUTTONS[b]] = 0; });
    var perDay = {};
    var sum = 0;
    data.clicks.forEach(function (c) {
      if (c.day < from || !BUTTONS[c.button]) return;
      clicks[BUTTONS[c.button]] += c.count;
      perDay[c.day] = (perDay[c.day] || 0) + c.count;
      sum += c.count;
    });
    var days = [];
    for (var day = from; day <= data.today; day = addDays(day, 1)) days.push([day, perDay[day] || 0]);
    $('click-total').textContent = number(sum);
    show('click-platforms', bars(clicks));
    show('click-days', columns(days));
    show('click-table', table([words.day, words.clicks],
      days.slice().reverse().map(function (d) { return [dayName(d[0], true), d[1]]; })));
  }

  function load(url, section, use, optional) {
    fetch(url)
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .then(function (d) { use(d); $(section).hidden = false; })
      .catch(function () { $(section).hidden = true; if (!optional) $('stats-failed').hidden = false; });
  }

  function render() { renderGitHub(); renderGooglePlay(); renderAppStore(); renderClicks(); }
  document.addEventListener('langchange', render);
  addEventListener('resize', render);
  load('github.json', 'stats-github', function (d) { releases = d; renderGitHub(); });
  // These two aren't there until the website is published with access to them.
  load('google_play.json', 'stats-google-play', function (d) { googlePlay = d; renderGooglePlay(); }, true);
  load('app_store.json', 'stats-app-store', function (d) { appStore = d; renderAppStore(); }, true);
  load('https://cobalagi-count.ardeman.com/stats.json', 'stats-clicks', function (d) {
    data = d;
    renderClicks();
  });
})();
