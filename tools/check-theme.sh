#!/usr/bin/env bash
# Check that govstack.css parses as a Marp theme.
# Marp silently falls back to the default theme on any CSS syntax error; this prints the error instead.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp --suffix=.html)
trap 'rm -f "$out"' EXIT
log=$(printf -- '---\nmarp: true\ntheme: govstack\n---\n\n# check\n' \
  | npx -y @marp-team/marp-cli@4 --theme-set govstack.css -o "$out" 2>&1 || true)
if grep -q 'Cannot register theme' <<<"$log"; then
  grep -A2 'Cannot register theme' <<<"$log"
  exit 1
fi
echo "govstack.css OK"
