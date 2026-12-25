#!/bin/sh
set -eu

# Regenerate all PNG and ICO assets from the master vector logo (logos/n2flowjs.svg).
# Requires: rsvg-convert (librsvg2-bin) and ffmpeg.

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
src="$root/logos/n2flowjs.svg"
out="$root/logos"

rsvg-convert -w 512 -h 512 "$src" -o "$out/n2flowjs-512.png"
rsvg-convert -w 460 -h 460 "$src" -o "$out/n2flowjs.png"
rsvg-convert -w 256 -h 256 "$src" -o "$out/n2flowjs-256.png"
rsvg-convert -w 128 -h 128 "$src" -o "$out/n2flowjs-128.png"
rsvg-convert -w 64  -h 64  "$src" -o "$out/n2flowjs-64.png"

ffmpeg -y -i "$out/n2flowjs-256.png" "$out/n2flowjs.ico" -loglevel error

echo "Regenerated all PNG and ICO assets from logos/n2flowjs.svg"
