#!/usr/bin/env bash
# Exports shelf_support.scad for several parameter sets and checks the size of each
# result (bounding box, in mm). Exits non-zero if any case fails.
# Usage: tools/check_models.sh
set -u

cd "$(dirname "$0")/.."
SCAD=shelf_support.scad
OUT=$(mktemp -d)
FAILS=0

# bbox <stl> -> "x y z" size of the bounding box
bbox() {
  python3 -I - "$1" <<'PY'
import sys
lo = [1e9] * 3
hi = [-1e9] * 3
for line in open(sys.argv[1]):
    p = line.split()
    if p and p[0] == "vertex":
        for i in range(3):
            v = float(p[i + 1])
            lo[i] = min(lo[i], v)
            hi[i] = max(hi[i], v)
print(" ".join("%.3f" % (hi[i] - lo[i]) for i in range(3)))
PY
}

# check <name> <expected "x y z"> <openscad -D args...>
check() {
  local name=$1 expected=$2
  shift 2
  local stl="$OUT/case.stl"
  if ! openscad -o "$stl" --export-format asciistl "$@" "$SCAD" >"$OUT/log.txt" 2>&1; then
    echo "FAIL $name: openscad failed"; tail -5 "$OUT/log.txt"; FAILS=$((FAILS + 1)); return
  fi
  local got
  got=$(bbox "$stl")
  if python3 -I - "$expected" "$got" <<'PY'
import sys
e = [float(v) for v in sys.argv[1].split()]
g = [float(v) for v in sys.argv[2].split()]
sys.exit(0 if all(abs(a - b) <= 0.05 for a, b in zip(e, g)) else 1)
PY
  then
    echo "PASS $name ($got)"
  else
    echo "FAIL $name: expected $expected, got $got"; FAILS=$((FAILS + 1))
  fi
}

# must_fail <name> <openscad -D args...>: openscad has to stop with an error
must_fail() {
  local name=$1
  shift
  if openscad -o "$OUT/case.stl" --export-format asciistl "$@" "$SCAD" >"$OUT/log.txt" 2>&1; then
    echo "FAIL $name: expected an error, but it exported"; FAILS=$((FAILS + 1))
  else
    echo "PASS $name (stopped: $(grep -m1 -o 'ERROR.*' "$OUT/log.txt"))"
  fi
}

check "round 4x14"              "15 15 7"   -D 'part="cup"' -D 'shape="round"' -D 'screw="4x14"'
check "round 3x14"              "13 13 7"   -D 'part="cup"' -D 'shape="round"' -D 'screw="3x14"'
check "rect 4x14, 2 screws"     "31 15 7"   -D 'part="cup"' -D 'shape="rectangular"' -D 'screw="4x14"' -D screws=2
check "rect 4x14, 1 screw"      "15 15 7"   -D 'part="cup"' -D 'shape="rectangular"' -D 'screw="4x14"' -D screws=1
check "rect 3x14, 2 screws"     "29 13 7"   -D 'part="cup"' -D 'shape="rectangular"' -D 'screw="3x14"' -D screws=2
check "cap 4x14"                "9.95 9.95 1.5" -D 'part="cap"' -D 'shape="round"' -D 'screw="4x14"'
check "cap 3x14"                "7.95 7.95 1.5" -D 'part="cap"' -D 'shape="round"' -D 'screw="3x14"'
check "cap, zero clearance"     "10 10 1.5" -D 'part="cap"' -D 'screw="4x14"' -D fit_clearance=0
check "caps for 2 screws"       "25.95 9.95 1.5" -D 'part="cap"' -D 'shape="rectangular"' -D 'screw="4x14"' -D screws=2
check "all, round"              "15 28.95 7" -D 'part="all"' -D 'shape="round"' -D 'screw="4x14"'
check "round, countersink +0"   "14 14 7"   -D 'part="cup"' -D 'shape="round"' -D 'screw="4x14"' -D head_clearance=0
check "round, countersink +2"   "16 16 7"   -D 'part="cup"' -D 'shape="round"' -D 'screw="4x14"' -D head_clearance=2
check "cap, countersink +2"     "10.95 10.95 1.5" -D 'part="cap"' -D 'screw="4x14"' -D head_clearance=2
must_fail "countersink too deep" -D 'part="cup"' -D head_clearance=4
SCAD=cap_fit_test.scad check "cap fit test 4x14"  "65.9 10 1.5" -D 'screw="4x14"'
SCAD=shelf_support.scad
must_fail "cup too tall"        -D 'part="cup"' -D cup_height=14

rm -rf "$OUT"
if [ "$FAILS" -ne 0 ]; then
  echo "$FAILS case(s) failed"
  exit 1
fi
echo "all cases passed"
