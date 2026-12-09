#!/usr/bin/env bash
# Rebuilds fonts/ from Google Fonts: latin only, variable axes clamped to
# what the stylesheet actually uses.
#
# Only run this to take a new upstream version or to widen an axis. The
# clamps below must stay in step with src/input.css: if a page starts
# asking for a weight, an optical size or a SOFT value outside these
# ranges, the browser silently clamps it to the nearest end and the type
# quietly stops matching the design.
#
#   Fraunces   WONK pinned to 1, SOFT 60..80, opsz 48..144, wght 300..400
#   Instrument Sans   wght 400..500
#   Fragment Mono     single weight, nothing to clamp
#
# Needs python3. It builds its own throwaway virtualenv for fonttools.
set -euo pipefail

cd "$(dirname "$0")/.."
out="fonts"
mkdir -p "$out"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

python3 -m venv "$tmp/venv" >/dev/null
"$tmp/venv/bin/pip" install -q fonttools brotli

# A desktop user agent is what makes Google serve woff2 rather than ttf.
ua="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
api="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght,SOFT,WONK@0,9..144,300..700,0..100,0..1;1,9..144,300..700,0..100,0..1&family=Instrument+Sans:wght@400;500&family=Fragment+Mono&display=swap"
curl -sS -A "$ua" "$api" -o "$tmp/google.css"

# The latin subset only: the block whose unicode-range starts at U+0000.
grab() { # family, style, destination
  python3 - "$tmp/google.css" "$1" "$2" <<'PY'
import re, sys
css, family, style = open(sys.argv[1]).read(), sys.argv[2], sys.argv[3]
for block in css.split("@font-face")[1:]:
    if f"font-family: '{family}'" not in block: continue
    if f"font-style: {style};" not in block: continue
    if "U+0000-00FF" not in block: continue
    print(re.search(r"url\((https://[^)]+)\)", block).group(1)); break
PY
}

latin='U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD'
features='kern,liga,calt,ccmp,mark,mkmk,locl,rlig'

build() { # name, family, style, then axis limits
  local name=$1 family=$2 style=$3; shift 3
  local url; url="$(grab "$family" "$style")"
  [ -n "$url" ] || { echo "no latin subset found for $family $style" >&2; exit 1; }
  curl -sS -o "$tmp/$name.src.woff2" "$url"
  local src="$tmp/$name.src.woff2"
  if [ "$#" -gt 0 ]; then
    "$tmp/venv/bin/fonttools" varLib.instancer "$src" "$@" -o "$tmp/$name.inst.ttf" >/dev/null
    src="$tmp/$name.inst.ttf"
  fi
  "$tmp/venv/bin/pyftsubset" "$src" --unicodes="$latin" --flavor=woff2 \
    --layout-features="$features" --output-file="$out/$name.woff2" >/dev/null
  printf '%-24s %6s KB\n' "$name.woff2" "$(( $(stat -f%z "$out/$name.woff2") / 1024 ))"
}

build fraunces        Fraunces          normal  WONK=1 SOFT=60:80 opsz=48:144 wght=300:400
build fraunces-italic Fraunces          italic  WONK=1 SOFT=60:80 opsz=48:144 wght=300:400
build instrument-sans "Instrument Sans" normal  wght=400:500
build fragment-mono   "Fragment Mono"   normal

# All three are OFL, so the licence travels with the files.
curl -sS -o "$out/Fraunces-OFL.txt"      https://raw.githubusercontent.com/google/fonts/main/ofl/fraunces/OFL.txt
curl -sS -o "$out/InstrumentSans-OFL.txt" https://raw.githubusercontent.com/google/fonts/main/ofl/instrumentsans/OFL.txt
curl -sS -o "$out/FragmentMono-OFL.txt"  https://raw.githubusercontent.com/google/fonts/main/ofl/fragmentmono/OFL.txt
