#!/usr/bin/env bash
# Prints the home page to resume.pdf using the site's own print stylesheet.
#
# There is one source of truth for the content, which is index.html. The PDF
# is a rendering of it, so it cannot drift as long as this is re-run after a
# change. Needs Google Chrome and a network connection for the fonts.
set -euo pipefail

cd "$(dirname "$0")/.."
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[ -x "$chrome" ] || { echo "Google Chrome not found at $chrome" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"; [ -n "${server:-}" ] && kill "$server" 2>/dev/null || true' EXIT

# Print from a served copy, not file://, so the stylesheet and the relative
# links resolve the way they will in a browser.
python3 -m http.server 4399 --bind 127.0.0.1 >/dev/null 2>&1 &
server=$!
sleep 1

"$chrome" --headless=new --disable-gpu --no-first-run \
  --user-data-dir="$tmp/profile" --no-pdf-header-footer \
  --virtual-time-budget=9000 \
  --print-to-pdf="ashesh-patel-resume.pdf" \
  "http://127.0.0.1:4399/" >/dev/null 2>&1

python3 - <<'PY'
data = open("ashesh-patel-resume.pdf", "rb").read()
pages = data.count(b"/Type /Page") - data.count(b"/Type /Pages")
print(f"ashesh-patel-resume.pdf  {pages} pages, {len(data) // 1024} KB")
PY
