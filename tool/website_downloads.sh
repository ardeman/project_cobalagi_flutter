#!/usr/bin/env bash
# Writes website/github.json: GitHub's download counts, one row per release,
# for the statistics page (website/stats.html). The file isn't committed;
# .github/workflows/pages.yml writes it each time it publishes the website.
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
