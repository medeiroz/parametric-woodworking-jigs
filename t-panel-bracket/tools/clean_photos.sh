#!/usr/bin/env bash
# Prepares photos of the printed parts: photos/raw/* -> photos/*.jpg
# Converts HEIC, applies the rotation, resizes and removes ALL metadata (GPS included).
# photos/raw/ is ignored by git; the originals stay there untouched.
#
#   tools/clean_photos.sh              # longest side 1024 px
#   MAX=2048 tools/clean_photos.sh     # larger copies
#
# Requires: magick (with HEIC support for iPhone originals).
set -euo pipefail

MAX="${MAX:-1024}"
# iPhone photos are Display P3: convert to sRGB before the profile is stripped
SRGB="${SRGB:-/System/Library/ColorSync/Profiles/sRGB Profile.icc}"
[ -f "$SRGB" ] || { echo "sRGB profile not found: set SRGB=/path/to/sRGB.icc" >&2; exit 1; }
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW="$ROOT/photos/raw"
OUT="$ROOT/photos"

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
    echo "skipped, already exists: photos/$name.jpg"
    continue
  fi
  magick "$f[0]" -auto-orient -profile "$SRGB" -resize "${MAX}x${MAX}>" -strip \
    -quality 88 "$out"
  # never leave a file with metadata behind
  if magick identify -verbose "$out" | grep -qiE '^ +(exif|xmp|iptc|gps)[:-]|^ +Profile-'; then
    rm -f "$out"
    echo "metadata still present, removed: photos/$name.jpg" >&2
    exit 1
  fi
  magick identify -format "photos/%f %wx%h\n" "$out"
done
