# Shelf support Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans (native, one session) to implement this plan task-by-task.

**Goal:** A parametric OpenSCAD shelf support (round or rectangular cup, 3x14 or 4x14 countersunk screw) with a press-fit cap.

**Architecture:** One `shelf_support.scad` with Customizer parameters, a head-size table keyed by the screw choice, and modules `cup()` and `caps()`. A shell script exports every combination and checks bounding boxes and assertion failures.

**Tech Stack:** OpenSCAD (`/opt/homebrew/bin/openscad`), bash, python3 (stdlib only).

**Spec:** `docs/superpowers/specs/2026-12-04-shelf-support-design.md`

## Global Constraints

- Project folder `shelf-support/`, same layout as the other projects (README, `.json` presets, `.scad`).
- Code, comments and README in English. All dimensions in mm.
- Screw choices: `3x14` (head 6, hole 3.5) and `4x14` (head 8, hole 4.5); screw length 14.
- Cup height 8 default; cap thickness 1.5; fit clearance 0.15 per side.
- Seat diameter = head + 2; outer diameter = head + 10; cap diameter = seat - 2 x clearance.
- Rectangle: width = outer diameter, length = (screws - 1) x spacing + outer diameter, spacing 16, 1 or 2 screws.
- `part` = `all` | `cup` | `cap`.
- No commits unless the user asks.

## Review Focus

- Cup height so tall the screw barely bites: must stop with an assert, not export a bad part.
- `shape = rectangular` with 1 screw: must still be valid (a rounded square).
- `part = cap` with 2 screws: one cap per screw.
- Switching the screw from 4x14 to 3x14 must shrink hole, seat and outside together.
- `fit_clearance = 0`: cap diameter equals the seat; still valid geometry.

---

### Task 1: Check script (fails first)

**Files:**
- Create: `shelf-support/tools/check_models.sh`

**Interfaces:**
- Produces: `check_models.sh` exits 0 when every case passes; prints one line per case.

- [ ] **Step 1: Write the script.** It exports `shelf_support.scad` to ASCII STL for each case with `-D` overrides and compares the bounding box (±0.05) computed by a small python parser. Cases (X × Y × Z):
  - `part=cup shape=round screw=4x14` → 18 × 18 × 8
  - `part=cup shape=round screw=3x14` → 16 × 16 × 8
  - `part=cup shape=rectangular screw=4x14 screws=2` → 34 × 18 × 8
  - `part=cup shape=rectangular screw=4x14 screws=1` → 18 × 18 × 8
  - `part=cap screw=4x14 shape=round` → 9.7 × 9.7 × 1.5
  - `part=cap screw=4x14 shape=rectangular screws=2` → two caps, Z = 1.5, X > 19
  - `part=cap fit_clearance=0` → 10 × 10 × 1.5
  - `part=all` exports without error
  - `cup_height=14` must make openscad exit non-zero (assert).
- [ ] **Step 2: Run** `bash shelf-support/tools/check_models.sh`. Expected: FAIL (the `.scad` does not exist).

### Task 2: The model

**Files:**
- Create: `shelf-support/shelf_support.scad`

**Interfaces:**
- Consumes: parameters `part`, `shape`, `screw`, `screws`, `screw_spacing`, `cup_height`, `cap_thickness`, `fit_clearance`.
- Produces: `module cup()`, `module caps()`, derived `head_d`, `hole_d`, `seat_d`, `outer_d`, `cone_depth`, `bite`.

- [ ] **Step 1: Customizer parameters** as in Global Constraints, with `// [..]` option lists. Hidden section holds the head table (`head_d = screw == "3x14" ? 6 : 8`, `hole_d = head_d == 6 ? 3.5 : 4.5`), `screw_length = 14`, `rim_extra = 10`.
- [ ] **Step 2: Derived values and asserts.** `cone_depth = (head_d - hole_d) / 2` (90° countersink). `bite = screw_length - (cup_height - cap_thickness)`. `assert(bite >= 3, ...)` and `assert(cup_height - cap_thickness - cone_depth >= 2, ...)`. `echo` the bite length.
- [ ] **Step 3: `module cup()`.** Body: cylinder (round) or rounded rectangle (rectangular, corner radius = outer_d / 3). For each screw position: subtract the cap seat (cylinder `seat_d`, from `cup_height - cap_thickness` up), the cone (`cylinder(d1=hole_d, d2=head_d, h=cone_depth)` ending at `cup_height - cap_thickness`) and the through hole.
- [ ] **Step 4: `module caps()`.** One flat disc `cap_thickness` high, diameter `seat_d - 2 * fit_clearance`, per screw, in a row.
- [ ] **Step 5: Part selection.** `cup` alone, `cap` alone, or `all` (caps placed beside the cup, flat down, 4 mm gap).
- [ ] **Step 6: Run** `bash shelf-support/tools/check_models.sh`. Expected: every case prints PASS and the script exits 0.

### Task 3: Presets and README

**Files:**
- Create: `shelf-support/shelf_support.json`, `shelf-support/README.md`
- Modify: `README.md` (project list, if it lists projects)

- [ ] **Step 1: Presets** for the two screws × round and rectangular (four sets, same JSON format as `drawer-front-spacer/drawer_front_spacer.json`).
- [ ] **Step 2: README** in English: what it is, the parameters, how to choose the screw, the bite formula, the "print one and load-test it" warning, print settings (opening up, 3 to 4 perimeters, PETG or ABS; cap flat side down).
- [ ] **Step 3: Re-run the check script** and render one preview PNG with `openscad -o /tmp/x.png` to look at it.
