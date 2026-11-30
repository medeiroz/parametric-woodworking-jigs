#!/usr/bin/env bash
# Renders the MakerWorld listing images into makerworld/images/.
# 4:3 is the web cover ratio and 3:4 the app cover ratio.
#
#   tools/promo.sh
#
# Requires: openscad (manifold backend, which honours color()) and magick.
set -euo pipefail

OPENSCAD="${OPENSCAD:-openscad}"
FONT="${FONT:-/System/Library/Fonts/Supplemental/Arial Bold.ttf}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODEL="$ROOT/t_panel_bracket.scad"
SCENE="$ROOT/tools/promo_scene.scad"
OUT="$ROOT/makerworld/images"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT/profiles"

FONT_ARGS=()
[ -f "$FONT" ] && FONT_ARGS=(-font "$FONT")

# a blank render fails silently; a standard deviation near 0 gives it away
check_blank() {
  local sd
  sd="$(magick identify -format "%[standard-deviation]" "$1")"
  if awk -v v="$sd" 'BEGIN{exit !(v<100)}'; then
    echo "render is practically empty: $1" >&2
    exit 1
  fi
}

# export_stl <name> [openscad args]
export_stl() {
  "$OPENSCAD" -o "$TMP/$1.stl" --backend=manifold --export-format binstl \
    "${@:2}" "$MODEL" >/dev/null 2>&1
}

# render <file> <width,height> <camera rotation> [openscad args]
render() {
  "$OPENSCAD" -o "$1" --backend=manifold --render=true "--imgsize=$2" \
    --colorscheme=Tomorrow --projection=p "--camera=0,0,0,$3,0" --viewall --autocenter \
    "${@:4}" "$SCENE" >/dev/null 2>&1
  check_blank "$1"
}

# fixed <file> <width,height> <full camera> [openscad args]: same scale for every image
fixed() {
  "$OPENSCAD" -o "$1" --backend=manifold --render=true "--imgsize=$2" \
    --colorscheme=Tomorrow --projection=o "--camera=$3" "${@:4}" "$SCENE" >/dev/null 2>&1
  check_blank "$1"
}

# sheet <file> <columns> <label> <image> [<label> <image> ...]
sheet() {
  local out="$1" cols="$2" args=()
  shift 2
  while [ $# -ge 2 ]; do
    args+=(-label "$1" "$2")
    shift 2
  done
  magick montage -background "#f8f8f8" -fill "#222222" -pointsize 40 \
    ${FONT_ARGS[@]+"${FONT_ARGS[@]}"} "${args[@]}" -tile "${cols}x" -geometry +12+12 "$out"
}

# cover_3x4 <4:3 image> <file>
# --viewall crops the parts in portrait renders, so the 3:4 cover is built from
# the 4:3 one: trim the background and center it on a 1200x1600 canvas.
cover_3x4() {
  local bg
  bg="$(magick "$1" -format "%[pixel:p{0,0}]" info:)"
  magick "$1" -trim +repage -resize 1120x1520 \
    -background "$bg" -gravity center -extent 1200x1600 "$2"
}

# profile <thickness> <caption> <stl> <camera rotation>: the plate of one preset, as
# exported. The caption goes in its own band, below the render.
profile() {
  local raw="$TMP/raw_$1.png" bg
  render "$raw" 1600,1080 "$4" -D 'view="stl"' -D "stl=\"$3\""
  bg="$(magick "$raw" -format "%[pixel:p{0,0}]" info:)"
  magick "$raw" -background "$bg" -gravity south -splice 0x120 -fill "#222222" \
    -pointsize 56 ${FONT_ARGS[@]+"${FONT_ARGS[@]}"} -annotate +0+36 "$2" \
    "$OUT/profiles/profile_$1mm.png"
}

# parts <tag> <thickness> <leg length> <holes>: export bracket and pin
parts() {
  local args=(-D "board_thickness=$2" -D "leg_length=$3" -D "guide_holes=$4")
  export_stl "$1_bracket" "${args[@]}" -D 'part="bracket"'
  export_stl "$1_pin" "${args[@]}" -D 'part="pin"'
  PARTS=(-D "bracket_stl=\"$TMP/$1_bracket.stl\"" -D "pin_stl=\"$TMP/$1_pin.stl\""
         -D "t=$2" -D "leg_length=$3" -D "guide_holes=$4")
}

parts main 18 50 3
render "$OUT/cover_4x3.png" 1600,1200 45,0,25 "${PARTS[@]}" -D 'view="plate"'
cover_3x4 "$OUT/cover_4x3.png" "$OUT/cover_3x4.png"
render "$OUT/in_use.png"    1600,1200 55,0,328 "${PARTS[@]}" -D 'view="inuse"'
render "$OUT/exploded.png"  1600,1200 58,0,330 "${PARTS[@]}" -D 'view="exploded"'
fixed  "$OUT/detail.png"    1600,1200 0,-2,22,68,0,335,150 "${PARTS[@]}" -D 'view="bracket"'

render "$TMP/front.png" 900,700 60,0,330 "${PARTS[@]}" -D 'view="bracket"'
render "$TMP/back.png"  900,700 55,0,150 "${PARTS[@]}" -D 'view="bracket"'
render "$TMP/top.png"   900,700 0,0,0    "${PARTS[@]}" -D 'view="bracket"'
render "$TMP/face.png"  900,700 70,0,345 "${PARTS[@]}" -D 'view="bracket"'
sheet "$OUT/angles.png" 2 "Guide side" "$TMP/front.png" "Shelf side" "$TMP/back.png" \
  "Top" "$TMP/top.png" "Front" "$TMP/face.png"

for holes in 1 3 5 8; do
  parts "holes_$holes" 18 50 "$holes"
  fixed "$TMP/holes_$holes.png" 420,1100 0,57,0,0,0,0,340 "${PARTS[@]}" -D 'view="pin"'
done
sheet "$OUT/pin_options.png" 4 "1 hole" "$TMP/holes_1.png" "3 (default)" "$TMP/holes_3.png" \
  "5 holes" "$TMP/holes_5.png" "8 holes" "$TMP/holes_8.png"

for leg in 40 50 80; do
  parts "leg_$leg" 18 "$leg" 3
  fixed "$TMP/leg_$leg.png" 900,700 0,40,0,0,0,0,370 "${PARTS[@]}" -D 'view="bracket"'
done
sheet "$OUT/leg_length.png" 3 "40 mm: 80 x 57" "$TMP/leg_40.png" \
  "50 mm: 100 x 67" "$TMP/leg_50.png" "80 mm: 160 x 97" "$TMP/leg_80.png"

# one image per preset (14 to 22 mm), plus a sheet with all of them
PRESET_SHEET=()
for t in 14 15 16 17 18 19 20 21 22; do
  export_stl "preset_$t" -p "$ROOT/t_panel_bracket.json" -P "$t mm"
  profile "$t" "$t mm boards" "$TMP/preset_$t.stl" 45,0,25
  PRESET_SHEET+=("$t mm" "$TMP/raw_$t.png[560x378]")
done
sheet "$OUT/presets.png" 3 "${PRESET_SHEET[@]}"

for f in "$OUT"/*.png "$OUT"/profiles/*.png; do
  magick identify -format "%f %wx%h\n" "$f"
done
