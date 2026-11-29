#!/usr/bin/env bash
# Download SilverBullet's core CSS from a running instance, to check what a rule overrides.
#
#   fetch-core.sh <base-url> [out-dir]      e.g. fetch-core.sh http://127.0.0.1:3399/notes ./sb-core
#
# /.client/* is served without auth, so this works even on instances you can't log into.
# Writes: main.css, main.pretty.css, variables.txt (every custom property core sets)
set -euo pipefail

base=${1:?usage: fetch-core.sh <base-url> [out-dir]}
base=${base%/}
out=${2:-./sb-core}
mkdir -p "$out"

curl -fsS "$base/.client/main.css" -o "$out/main.css"
npx --yes prettier@3.3.3 --parser css "$out/main.css" >"$out/main.pretty.css"
grep -oE '^[[:space:]]*--[a-z0-9-]+:' "$out/main.pretty.css" | tr -d ' :' | sort -u >"$out/variables.txt"

wc -l "$out/main.pretty.css" "$out/variables.txt"
