#!/usr/bin/env bash
# Prepares photos of the printed parts: photos/raw/* -> photos/*.jpg
# Converts HEIC, applies the rotation, resizes and removes ALL metadata (GPS included).
# photos/raw/ is ignored by git; the originals stay there untouched.
#
#   tools/clean_photos.sh              # longest side 2048 px, quality 78 (for git)
#   FULL=1 tools/clean_photos.sh       # 4096 px, quality 88, into photos/raw/full/
#                                        (for MakerWorld; stays out of git)
#
# Requires: magick (with HEIC support for iPhone originals).
set -euo pipefail

# iPhone photos are Display P3: convert to sRGB before the profile is stripped
SRGB="${SRGB:-/System/Library/ColorSync/Profiles/sRGB Profile.icc}"
[ -f "$SRGB" ] || { echo "sRGB profile not found: set SRGB=/path/to/sRGB.icc" >&2; exit 1; }
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW="$ROOT/photos/raw"
if [ -n "${FULL:-}" ]; then
  MAX="${MAX:-4096}"; QUALITY="${QUALITY:-88}"; OUT="$RAW/full"
else
  MAX="${MAX:-2048}"; QUALITY="${QUALITY:-78}"; OUT="$ROOT/photos"
fi
mkdir -p "$OUT"

shopt -s nullglob nocaseglob
files=("$RAW"/*.{jpg,jpeg,png,heic})
if [ ${#files[@]} -eq 0 ]; then
  echo "no photos in $RAW"
  exit 0
fi

for f in "${files[@]}"; do
  name="$(basename "${f%.*}")"
  out="$OUT/$name.jpg"
  if [ -e "$out" ]; then
    echo "skipped, already exists: ${out#"$ROOT/"}"
    continue
  fi
  magick "$f[0]" -auto-orient -profile "$SRGB" -resize "${MAX}x${MAX}>" -strip \
    -interlace Plane -quality "$QUALITY" "$out"
  # never leave a file with metadata behind
  if magick identify -verbose "$out" | grep -qiE '^ +(exif|xmp|iptc|gps)[:-]|^ +Profile-'; then
    rm -f "$out"
    echo "metadata still present, removed: ${out#"$ROOT/"}" >&2
    exit 1
  fi
  magick identify -format "${out#"$ROOT/"} %wx%h\n" "$out"
done
