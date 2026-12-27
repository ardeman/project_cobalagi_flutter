#!/usr/bin/env bash
# Shows clicks on the website's download buttons, from the click counter's
# database (click_counter/). Needs Node and a Cloudflare sign-in
# (`npx wrangler login`). "-top" is the button offered first on the home page.
#
#   tool/click_counts.sh      # the last 30 days
#   tool/click_counts.sh 7    # the last 7 days
set -euo pipefail
cd "$(dirname "$0")/../click_counter"

days="${1:-30}"
[[ "$days" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: tool/click_counts.sh [days]" >&2; exit 1; }
since="day > date('now', '+7 hours', '-$days days')"
npx --yes wrangler@4 d1 execute cobalagi-clicks "${WHERE:---remote}" --command \
  "SELECT button, SUM(count) AS clicks FROM clicks WHERE $since GROUP BY button ORDER BY clicks DESC;
   SELECT day, SUM(count) AS clicks FROM clicks WHERE $since GROUP BY day ORDER BY day DESC;"
