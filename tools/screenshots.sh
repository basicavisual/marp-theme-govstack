#!/usr/bin/env bash
# Render demo.md to PNG screenshots in docs/screenshots/ for the README.
set -euo pipefail
cd "$(dirname "$0")/.."
names=(title type-scale body-text tables code illustration dark-blue section)
out=docs/screenshots
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
npx -y @marp-team/marp-cli@4 demo.md --theme-set govstack.css --html --images png -o "$tmp/slide.png" --no-stdin >/dev/null 2>&1
count=$(ls "$tmp"/slide.*.png | wc -l)
if [ "$count" -ne "${#names[@]}" ]; then
  echo "demo.md has $count slides but ${#names[@]} names are listed in $0" >&2
  exit 1
fi
mkdir -p "$out"
rm -f "$out"/*.png
for i in "${!names[@]}"; do
  n=$(printf '%02d' $((i + 1)))
  cp "$tmp/slide.$(printf '%03d' $((i + 1))).png" "$out/$n-${names[$i]}.png"
done
ls "$out"
