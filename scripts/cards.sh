#!/bin/bash
# Draw the share card for every year in data/years.yaml.
set -euo pipefail
cd "$(dirname "$0")/.."
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
port="${PORT:-1398}"
out=static/images/year-in-review
tmp=$(mktemp -d)
hugo --quiet -e cards -b "http://localhost:$port/" -d "$tmp/site"
python3 -m http.server "$port" --bind 127.0.0.1 -d "$tmp/site" >/dev/null 2>&1 &
server=$!
trap 'kill "$server" 2>/dev/null; wait "$server" 2>/dev/null || true; rm -rf "$tmp"' EXIT
curl -s --retry 20 --retry-connrefused --retry-delay 1 -o /dev/null "http://localhost:$port/"
mkdir -p "$out"

draw() {
  perl -e 'alarm 40; exec @ARGV' "$chrome" --headless=new --user-data-dir="$tmp/chrome-$1" \
    --hide-scrollbars --force-device-scale-factor=1 --window-size=1200,630 --virtual-time-budget=8000 \
    --screenshot="$tmp/$1.png" "http://localhost:$port/year-in-review/card-$1/" >/dev/null 2>&1 || true
  [ -s "$tmp/$1.png" ] || { echo "No card drawn for $1" >&2; return 1; }
  mv "$tmp/$1.png" "$out/$1.png"
  echo "$out/$1.png"
}

# A few at a time: each one starts its own Chrome.
failed=0
pids=()
for dir in "$tmp"/site/year-in-review/card-*/; do
  year=$(basename "$dir"); year=${year#card-}
  draw "$year" & pids+=($!)
  if [ "${#pids[@]}" -eq 3 ]; then
    for pid in "${pids[@]}"; do wait "$pid" || failed=1; done
    pids=()
  fi
done
for pid in ${pids[@]+"${pids[@]}"}; do wait "$pid" || failed=1; done
exit "$failed"
