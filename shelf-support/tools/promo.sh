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
MODEL="$ROOT/shelf_support.scad"
FIT_TEST="$ROOT/cap_fit_test.scad"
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
# export_stl <name> <model> [openscad args]
export_stl() {
  "$OPENSCAD" -o "$TMP/$1.stl" --backend=manifold --export-format binstl \
    "${@:3}" "$2" >/dev/null 2>&1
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
# captioned <raw> <caption> <file>: the caption goes in its own band, below the render
captioned() {
  local bg
  bg="$(magick "$1" -format "%[pixel:p{0,0}]" info:)"
  magick "$1" -background "$bg" -gravity south -splice 0x120 -fill "#222222" \
    -pointsize 56 ${FONT_ARGS[@]+"${FONT_ARGS[@]}"} -annotate +0+36 "$2" "$3"
}
# sizes of the parts, from shelf_support.scad: outer width (seat + 2 x wall) and cap diameter
outer_of() { [ "$1" = "3x14" ] && echo 13 || echo 15; }
cap_of()   { [ "$1" = "3x14" ] && echo 7.95 || echo 9.95; }
# parts <tag> <shape> <screw> <screws>: export the cup and the cap(s) of one shape
parts() {
  local args=(-D "shape=\"$2\"" -D "screw=\"$3\"" -D "screws=$4")
  export_stl "$1_cup" "$MODEL" "${args[@]}" -D 'part="cup"'
  export_stl "$1_cap" "$MODEL" "${args[@]}" -D 'part="cap"'
}
parts r4 round 4x14 1
parts c4 rectangular 4x14 2
parts r3 round 3x14 1
parts c3 rectangular 3x14 2

# ---- covers: both shapes on the plate ----
SETS4="[[\"$TMP/r4_cup.stl\",\"$TMP/r4_cap.stl\",15,9.95,1,-20],[\"$TMP/c4_cup.stl\",\"$TMP/c4_cap.stl\",15,9.95,2,12]]"
render "$OUT/cover_4x3.png" 1600,1200 50,0,335 -D 'view="plate"' -D "sets=$SETS4"
cover_3x4 "$OUT/cover_4x3.png" "$OUT/cover_3x4.png"

# ---- in use: two shelves on a cabinet side, round cups below, rectangular above ----
render "$TMP/in_use_raw.png" 1600,1200 82,0,28 -D 'view="inuse"' \
  -D "cup_stl=\"$TMP/r4_cup.stl\"" -D "cap_stl=\"$TMP/r4_cap.stl\"" \
  -D "cup2_stl=\"$TMP/c4_cup.stl\"" -D "cap2_stl=\"$TMP/c4_cap.stl\""
# the scene is tall and narrow: trim it and fill the 4:3 frame
magick "$TMP/in_use_raw.png" -trim +repage -resize 1400x1000 \
  -background "#f8f8f8" -gravity center -extent 1600x1200 "$OUT/in_use.png"

# ---- exploded: panel, cup, screw, cap ----
render "$OUT/exploded.png" 1600,1200 60,0,320 -D 'view="exploded"' \
  -D "cup_stl=\"$TMP/r4_cup.stl\"" -D "cap_stl=\"$TMP/r4_cap.stl\""

# ---- section: the screw, the countersink and the flush cap ----
fixed "$TMP/section_round.png" 1000,800 0,0,-3,90,0,180,60 -D 'view="section"' -D 'screws=1' \
  -D "cup_stl=\"$TMP/r4_cup.stl\"" -D "cap_stl=\"$TMP/r4_cap.stl\""
fixed "$TMP/section_rect.png" 1600,800 0,0,-3,90,0,180,60 -D 'view="section"' -D 'screws=2' \
  -D "cup_stl=\"$TMP/c4_cup.stl\"" -D "cap_stl=\"$TMP/r4_cap.stl\""
magick "$TMP/section_rect.png" -trim +repage "$TMP/section_rect_t.png"
magick "$TMP/section_round.png" -trim +repage "$TMP/section_round_t.png"
sheet "$OUT/section.png" 2 "Round, 1 screw" "$TMP/section_round_t.png" \
  "Rectangular, 2 screws" "$TMP/section_rect_t.png"

# ---- sizes: the four combinations ----
for t in r4 c4 r3 c3; do
  case "$t" in
    r4) shape=round; scr=4x14; n=1;;
    c4) shape=rectangular; scr=4x14; n=2;;
    r3) shape=round; scr=3x14; n=1;;
    c3) shape=rectangular; scr=3x14; n=2;;
  esac
  o="$(outer_of "$scr")"; c="$(cap_of "$scr")"
  fixed "$TMP/size_$t.png" 800,600 0,0,0,55,0,330,150 -D 'view="plate"' \
    -D "sets=[[\"$TMP/${t}_cup.stl\",\"$TMP/${t}_cap.stl\",$o,$c,$n,0]]"
done
sheet "$OUT/sizes.png" 2 \
  "Round, 3x14: 13 x 13 x 7" "$TMP/size_r3.png" "Round, 4x14: 15 x 15 x 7" "$TMP/size_r4.png" \
  "Rectangular, 3x14: 29 x 13 x 7" "$TMP/size_c3.png" "Rectangular, 4x14: 31 x 15 x 7" "$TMP/size_c4.png"

# ---- cap fit test plate ----
export_stl fit "$FIT_TEST" -D 'screw="4x14"'
render "$TMP/fit_raw.png" 1600,800 40,0,0 -D 'view="stl"' -D "stl=\"$TMP/fit.stl\""
captioned "$TMP/fit_raw.png" "1 to 5 dots: clearance 0, 0.025, 0.05, 0.075, 0.1 mm" "$OUT/cap_fit_test.png"

# ---- one image per preset, as exported ----
python3 -I - "$ROOT/shelf_support.json" > "$TMP/presets.txt" <<'PY'
import json, sys
for name in json.load(open(sys.argv[1]))["parameterSets"]:
    print(name)
PY
PRESET_SHEET=()
while IFS= read -r name; do
  slug="$(echo "$name" | tr 'A-Z' 'a-z' | sed -e 's/, / /g' -e 's/ screws//' | tr -c 'a-z0-9\n' '_' | sed 's/_*$//')"
  export_stl "p_cup" "$MODEL" -p "$ROOT/shelf_support.json" -P "$name" -D 'part="cup"'
  export_stl "p_cap" "$MODEL" -p "$ROOT/shelf_support.json" -P "$name" -D 'part="cap"'
  scr="4x14"; case "$name" in *3x14*) scr=3x14;; esac
  n=1; case "$name" in Rectangular*) n=2;; esac
  o="$(outer_of "$scr")"; c="$(cap_of "$scr")"
  raw="$TMP/raw_$slug.png"
  cp "$TMP/p_cup.stl" "$TMP/pc_$slug.stl"; cp "$TMP/p_cap.stl" "$TMP/pp_$slug.stl"
  render "$raw" 1600,1080 50,0,335 -D 'view="plate"' \
    -D "sets=[[\"$TMP/pc_$slug.stl\",\"$TMP/pp_$slug.stl\",$o,$c,$n,0]]"
  captioned "$raw" "$name" "$OUT/profiles/profile_$slug.png"
  PRESET_SHEET+=("$name" "$raw[560x378]")
done < "$TMP/presets.txt"
sheet "$OUT/presets.png" 2 "${PRESET_SHEET[@]}"

for f in "$OUT"/*.png "$OUT"/profiles/*.png; do
  magick identify -format "%f %wx%h\n" "$f"
done
