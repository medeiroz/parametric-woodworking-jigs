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
MODEL="$ROOT/drawer_front_spacer.scad"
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

render "$OUT/cover_4x3.png" 1600,1200 62,0,20 -D 'view="set"'
cover_3x4 "$OUT/cover_4x3.png" "$OUT/cover_3x4.png"
render "$TMP/side.png"      1200,900  62,0,28 -D 'view="side"'
render "$TMP/center.png"    1200,900  62,0,28 -D 'view="center"'
sheet "$OUT/pieces.png" 2 "Side piece" "$TMP/side.png" "Center piece" "$TMP/center.png"

render "$OUT/in_use.png"    1600,1200 68,0,32 -D 'view="inuse"'

render "$TMP/iso.png"   900,700 55,0,35  -D 'view="set"'
render "$TMP/back.png"  900,700 55,0,215 -D 'view="set"'
render "$TMP/top.png"   900,700 0,0,0    -D 'view="set"'
render "$TMP/low.png"   900,700 76,0,12  -D 'view="set"'
sheet "$OUT/angles.png" 2 "Angled" "$TMP/iso.png" "Other side" "$TMP/back.png" \
  "Top" "$TMP/top.png" "Low angle" "$TMP/low.png"

for gap in 3 4 6; do
  # the center piece has no base, so a top view shows the divider the gap changes
  export_stl "gap_$gap" -D 'part="center"' -D "front_gap=$gap"
  fixed "$TMP/gap_$gap.png" 800,700 0,0,10,0,0,0,130 -D 'view="stl"' -D "stl=\"$TMP/gap_$gap.stl\""
done
sheet "$OUT/front_gap.png" 3 "3 mm gap" "$TMP/gap_3.png" "4 mm (default)" "$TMP/gap_4.png" \
  "6 mm gap" "$TMP/gap_6.png"

# one image per board thickness (14 to 22 mm, 3 mm gap, as the exported STL files)
PRESET_SHEET=()
for t in 14 15 16 17 18 19 20 21 22; do
  export_stl "preset_$t" -D "board_thickness=$t" -D front_gap=3
  profile "$t" "$t mm boards, 3 mm gap" "$TMP/preset_$t.stl" 55,0,35
  PRESET_SHEET+=("$t mm" "$TMP/raw_$t.png[560x378]")
done
sheet "$OUT/presets.png" 3 "${PRESET_SHEET[@]}"

for f in "$OUT"/*.png "$OUT"/profiles/*.png; do
  magick identify -format "%f %wx%h\n" "$f"
done
