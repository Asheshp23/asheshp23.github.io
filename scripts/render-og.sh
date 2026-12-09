#!/usr/bin/env bash
# Renders the share cards in share/ from src/og-card.html.
#
# The card is an ordinary web page, so headless Chrome is the renderer: it
# gets the real Fraunces, the real washes and the real leaf, which is the
# point. Needs Google Chrome installed and a network connection for the
# fonts. Run it after changing a card's words, then commit the PNGs.
set -euo pipefail

cd "$(dirname "$0")/.."
root="$(pwd)"
chrome="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[ -x "$chrome" ] || { echo "Google Chrome not found at $chrome" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p share

render() { # name, then key=value pairs of card content
  local out="$1"; shift
  local url
  url="$(python3 -c '
import sys, urllib.parse
base = sys.argv[1]
pairs = [a.split("=", 1) for a in sys.argv[2:]]
print("file://" + base + "?" + urllib.parse.urlencode(dict(pairs)))
' "$root/src/og-card.html" "$@")"

  "$chrome" --headless=new --disable-gpu --hide-scrollbars --no-first-run \
    --user-data-dir="$tmp/profile" --window-size=1200,630 \
    --virtual-time-budget=8000 --screenshot="share/$out" "$url" >/dev/null 2>&1
  echo "share/$out"
}

render home.png \
  'eyebrow=Ashesh Patel <b>· iOS developer · Toronto</b>' \
  'headline=iOS apps that think on the device <em>and stay out of the way.</em>' \
  'foot=Swift · SwiftUI · Foundation Models · ARKit'

render mindful-prism.png \
  'eyebrow=Case study <b>· Mindful Prism</b>' \
  'headline=A journal that reads you back, <em>then forgets.</em>' \
  'foot=On-device intelligence · tested prompts · nothing stored' \
  'small=1'
