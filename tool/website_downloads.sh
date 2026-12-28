#!/usr/bin/env bash
# Writes website/github.json: GitHub's download counts, one row per release,
# for the statistics page (website/stats.html), and website/github_days.json:
# the total at the end of each day, for its history chart. GitHub only gives
# totals, so the days before today come from the live website.
# The files aren't committed; .github/workflows/pages.yml writes them each time it publishes the website.
# The Steam installer isn't counted, since it downloads the AppImage itself.
# To preview the page locally, run this first (needs `gh`, signed in).
set -euo pipefail
cd "$(dirname "$0")/.."

rows="$(gh api --paginate 'repos/{owner}/{repo}/releases?per_page=100' --jq '
  def count(name): [.assets[] | select(.name | test(name)) | .download_count] | add // 0;
  .[] | select(.draft | not) | {
    tag: .tag_name,
    android: count("\\.apk$"),
    windows: count("Windows"),
    linux: count("\\.AppImage$"),
    macos: count("macOS")
  }')"
# An empty answer must not replace good numbers with none.
[[ -n "$rows" ]] || { echo "GitHub listed no releases" >&2; exit 1; }
printf '[%s]\n' "$(paste -sd, - <<<"$rows")" > website/github.json

# Without the days so far, stop: publishing would lose them for good. (404 is
# the first time.) The query skips the CDN's cached copy.
days="$(mktemp)"
trap 'rm -f "$days"' EXIT
status="$(curl -sS -o "$days" -w '%{http_code}' "https://cobalagi.ardeman.com/github_days.json?$(date +%s)")"
case "$status" in
  200) ;;
  404) echo '{}' > "$days" ;;
  *) echo "The website answered $status for github_days.json" >&2; exit 1 ;;
esac
# Days are Jakarta's (UTC+7), like the click counter's.
jq -c --arg day "$(TZ=UTC-7 date +%F)" --slurpfile releases website/github.json '
  if type != "object" then error("github_days.json is not an object") else . end
  | .[$day] = ([$releases[0][] | .android + .windows + .linux + .macos] | add)
' "$days" > website/github_days.json
