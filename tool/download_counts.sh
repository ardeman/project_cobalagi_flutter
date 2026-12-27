#!/usr/bin/env bash
# Shows how often each GitHub Release was downloaded, per platform, from
# GitHub's own counts (needs `gh`, signed in). It counts every download of a
# file, from the website or not, bots included; Google Play and the App Store
# count their installs in their own consoles. Checksums are left out, and so is
# the Steam installer from the total, since it downloads the AppImage itself.
#
#   tool/download_counts.sh
set -euo pipefail
cd "$(dirname "$0")/.."

gh api --paginate 'repos/{owner}/{repo}/releases?per_page=100' --jq '
  .[] | .tag_name as $tag | .assets[] | [$tag, .name, .download_count] | @tsv' |
  awk -F '\t' '
    function row(name, c) {
      printf "%-14s %8d %8d %8d %8d %8d %8d\n", name, c["android"], c["windows"],
        c["linux"], c["macos"], c["android"] + c["windows"] + c["linux"] + c["macos"], c["steam"]
    }
    BEGIN {
      printf "%-14s %8s %8s %8s %8s %8s %8s\n", "Release", "Android",
        "Windows", "Linux", "macOS", "Total", "(Steam)"
    }
    $1 != tag { if (tag != "") row(tag, one); split("", one); tag = $1 }
    {
      kind = ""
      if ($2 ~ /\.apk$/) kind = "android"
      else if ($2 ~ /Windows/) kind = "windows"
      else if ($2 ~ /\.AppImage$/) kind = "linux"
      else if ($2 ~ /macOS/) kind = "macos"
      else if ($2 ~ /Steam-Installer/) kind = "steam"
      if (kind != "") { one[kind] += $3; all[kind] += $3 }
    }
    END { if (tag != "") row(tag, one); row("All", all) }'
