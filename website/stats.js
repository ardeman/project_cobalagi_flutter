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
  var PLATFORMS = { android: 'Android', windows: 'Windows', linux: 'Linux', macos: 'Mac' };
  var SOURCES = ['Google Play', 'App Store', 'GitHub'];
  var WORDS = {
    id: { day: 'Hari', clicks: 'Klik', release: 'Rilis', total: 'Total', device: 'Perangkat', other: 'Lainnya' },
    en: { day: 'Day', clicks: 'Clicks', release: 'Release', total: 'Total', device: 'Device', other: 'Other' }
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

  function sum(numbers) { return numbers.reduce(function (a, b) { return a + b; }, 0); }

  // Bars from the most to the least, each with its number. A bar is one or more
  // parts, [source, number]; a source has its own colour, named in the tiles.
  function bars(rows) {
    rows = rows.map(function (r) {
      return { name: r[0], parts: r[1], total: sum(r[1].map(function (p) { return p[1]; })) };
    }).sort(function (a, b) { return b.total - a.total; });
    var most = Math.max(1, rows[0].total);
    var box = el('div', undefined, 'stats-bars');
    rows.forEach(function (r) {
      var track = el('div', undefined, 'track');
      var bar = track.appendChild(el('div', undefined, 'parts'));
      bar.style.width = r.total / most * 100 + '%';
      var parts = r.parts.filter(function (p) { return p[1]; });
      parts.forEach(function (p) {
        var part = bar.appendChild(el('i', undefined, SOURCES.indexOf(p[0]) < 0 ? '' : 'source-' + SOURCES.indexOf(p[0])));
        part.style.flexGrow = p[1];
      });
      track.append(el('span', number(r.total)));
      if (parts.length && parts[0][0]) {
        track.append(el('em', parts.map(function (p) { return p[0] + ': ' + number(p[1]); }).join(' · ')));
      }
      box.append(el('span', r.name), track);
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

  // Google Play, the App Store and GitHub together; a source that isn't there
  // is left out, and the tiles say which ones the total holds.
  function renderDownloads() {
    if (!releases && !appStore && !googlePlay) return;
    var words = WORDS[lang()];
    var keys = Object.keys(PLATFORMS);
    var devices = {};
    function add(device, source, n) {
      devices[device] = devices[device] || {};
      devices[device][source] = (devices[device][source] || 0) + n;
    }
    if (googlePlay) add('Android', 'Google Play', googlePlay.downloads);
    if (appStore) {
      add('iPhone', 'App Store', appStore.iphone);
      add('iPad', 'App Store', appStore.ipad);
      add('Mac', 'App Store', appStore.mac);
      if (appStore.other) add(words.other, 'App Store', appStore.other);
    }
    if (releases) {
      releases.forEach(function (r) { keys.forEach(function (k) { add(PLATFORMS[k], 'GitHub', r[k]); }); });
      show('github-releases', table(
        [words.release, words.total].concat(keys.map(function (k) { return PLATFORMS[k]; })),
        releases.map(function (r) {
          var counts = keys.map(function (k) { return r[k]; });
          return [r.tag.replace(/^v(.+)\+(\d+)$/, '$1 ($2)'), sum(counts)].concat(counts);
        })));
    }
    $('release-details').hidden = !releases;

    var names = Object.keys(devices);
    var sources = SOURCES.filter(function (s) { return names.some(function (d) { return s in devices[d]; }); });
    function from(source) { return sum(names.map(function (d) { return devices[d][source] || 0; })); }
    var tiles = document.createDocumentFragment();
    sources.forEach(function (s) {
      var tile = tiles.appendChild(el('div'));
      tile.append(el('span', s, 'source-' + SOURCES.indexOf(s)), el('b', number(from(s))));
    });
    $('download-total').textContent = number(sum(sources.map(from)));
    show('download-sources', tiles);
    show('download-devices', bars(names.map(function (d) {
      return [d, sources.map(function (s) { return [s, devices[d][s] || 0]; })];
    })));
    show('download-table', table([words.device, words.total].concat(sources), names.map(function (d) {
      var counts = sources.map(function (s) { return devices[d][s] || 0; });
      return [d, sum(counts)].concat(counts);
    }).sort(function (a, b) { return b[1] - a[1]; })));
  }

  function renderClicks() {
    if (!data) return;
    var words = WORDS[lang()];
    var from = addDays(data.today, 1 - DAYS);
    if (from < FIRST_DAY) from = FIRST_DAY;
    var clicks = {};
    Object.keys(BUTTONS).forEach(function (b) { clicks[BUTTONS[b]] = 0; });
    var perDay = {};
    var all = 0;
    data.clicks.forEach(function (c) {
      if (c.day < from || !BUTTONS[c.button]) return;
      clicks[BUTTONS[c.button]] += c.count;
      perDay[c.day] = (perDay[c.day] || 0) + c.count;
      all += c.count;
    });
    var days = [];
    for (var day = from; day <= data.today; day = addDays(day, 1)) days.push([day, perDay[day] || 0]);
    $('click-total').textContent = number(all);
    $('click-none').hidden = all > 0;
    $('click-charts').hidden = !all;
    if (!all) return;
    show('click-platforms', bars(Object.keys(clicks).map(function (b) { return [b, [['', clicks[b]]]]; })));
    show('click-days', columns(days));
    show('click-table', table([words.day, words.clicks],
      days.slice().reverse().map(function (d) { return [dayName(d[0], true), d[1]]; })));
  }

  // The file's numbers, or null. A missing file that must be there says so.
  function load(url, optional) {
    return fetch(url)
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.json(); })
      .catch(function () { if (!optional) $('stats-failed').hidden = false; return null; });
  }

  function render() { renderDownloads(); renderClicks(); }
  document.addEventListener('langchange', render);
  addEventListener('resize', render);
  // Together, so the total doesn't jump. The stores' numbers aren't there until
  // the website is published with access to them.
  Promise.all([load('github.json'), load('google_play.json', true), load('app_store.json', true)])
    .then(function (d) {
      releases = d[0];
      googlePlay = d[1];
      appStore = d[2];
      renderDownloads();
      $('stats-downloads').hidden = !(releases || googlePlay || appStore);
    });
  load('https://cobalagi-count.ardeman.com/stats.json').then(function (d) {
    data = d;
    renderClicks();
    $('stats-clicks').hidden = !data;
  });
})();
