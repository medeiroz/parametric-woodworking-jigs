// Corner Panel Bracket with hinged drill guides
// Temporary jig: holds two panels in a corner (L) joint and guides the drill through
// one panel into the edge of the other.
// Corner version of the T panel bracket; dimensions follow Giovanni's "T-panel
// assembly bracket" (MakerWorld 3302665).
//
// Drill the panel that reaches the outer corner. With side = "both" there is a guide
// on each outer face, so the same bracket fits both ends of a joint. "right" and
// "left" have the same size with only one guide; the face without it keeps the thick
// lower part, with no hinge above the wall.
//
// Assembly: put a pin in each front slot, flat face towards the panel, and drive a
// 4 x 30 mm pointed countersunk screw through the countersunk side into the other
// side. The screw turns freely in the pin and in the bracket and only cuts its thread
// in the small pilot hole at the end. Press a metal tube (5 mm outside, 3 mm inside)
// into every guide hole.
// All dimensions in mm.

/* [Main] */
// Which part to generate
part = "all"; // [all:Full set - bracket + pins, bracket:Bracket, pin:Drill guide pin]
// Outer faces with a drill guide, seen from outside the corner
side = "both"; // [both:Both sides, right:Right side, left:Left side]
// Thickness of both panels ("Both sides" needs 14 or more)
board_thickness = 18; // [8:0.1:30]
// Length of both legs, measured from the guide hole
leg_length = 50; // [40:1:200]
// Number of drill holes in each pin
guide_holes = 3; // [1:1:8]
// Distance between drill holes
hole_spacing = 12; // [8:0.5:64]

/* [Advanced] */
// Total clearance added to the board thickness (channel = board + clearance)
clearance = 0.35; // [0:0.05:2]
// Drill guide holes in the pin (outside diameter of the metal tube, plus fit)
guide_hole_diameter = 5.2; // [2:0.1:8]
// Hinge screw holes in the bracket and in the pin (screw diameter plus clearance, so it turns freely)
screw_hole_diameter = 4.5; // [3:0.1:6]
// Blind pilot hole where the screw cuts its thread (a little under the screw diameter)
pilot_hole_diameter = 3.4; // [2:0.1:5]

/* [Hidden] */
// Bracket
wall = 4;
base = 3;
wall_height = 20;       // above the base
inner_fillet = 15;      // between the two inner walls
window_max_width = 10;  // inspection window in the base
window_reach = 10.8;    // how far the window goes past the joint

// Pin and hinge (same hinge end as the T panel bracket, so pins are interchangeable)
pin_width = 13.6;
pin_thickness = 8;
pin_tip_length = 10;    // from the last guide hole to the end of the pin
pin_side_gap = 0.4;     // between the pin and each lug
pin_chamfer = 1.5;
hinge_to_guide = 16;    // hinge axis to the first guide hole axis
hinge_above_wall = 5;
hole_wall = 2.8;        // minimum material between two guide holes

// Boss that carries a hinge
boss_half_width = 14.2;
boss_height = 10;       // above the walls
boss_fillet = 5;
screw_head_diameter = 7; // countersink opening: the wall of the 8 mm boss limits it
screw_length = 30;      // under the head
screw_tip_gap = 1;      // from a screw tip to the axis of the other screw
both_min_thickness = 14; // thinnest board that can take two guides
thread_engagement = 3.6; // how far the screw tip goes past the slot, into the pilot
pilot_extra = 0.4;      // pilot hole depth beyond the screw tip
min_engagement = 2.5;   // shortest hold accepted for the screw thread

// Label
text_depth = 0.9;
letter_height = 4.5;
text_margin = 1;
text_center_z = 11;
text_font = "Liberation Sans:style=Bold"; // bold sans-serif: easy to print and read

set_spacing = 6;
$fn = 64;
eps = 0.01;

// Derived
both = side == "both";
channel = board_thickness + clearance;
guide_x = channel / 2;  // guide axis, from the outer face of the other panel
wall_top = base + wall_height;
boss_top = wall_top + boss_height;
slot_half_width = pin_width / 2 + pin_side_gap;
hinge_y = -pin_thickness / 2;
hinge_z = wall_top + hinge_above_wall;
sink_depth = (screw_head_diameter - screw_hole_diameter) / 2; // 90 degree countersink

// The screw tip has to stop inside the bracket, so the screw head side of the boss is
// placed from the screw length: the tip goes thread_engagement past the slot. Where
// two guides fit, their screws would meet inside the corner, so there the tip also
// stops screw_tip_gap short of the other screw's axis. The heads move outwards by
// head_push when the screw is long. It also applies to one-sided brackets, so "side"
// never changes the size.
slot_start = guide_x - slot_half_width; // slot edge on the corner side
tip_wanted = slot_start - thread_engagement;
tip_x = board_thickness >= both_min_thickness
    ? max(tip_wanted, -pin_thickness / 2 + screw_tip_gap)
    : tip_wanted;
head_push = max(0, tip_x + screw_length - guide_x - boss_half_width);
head_end = guide_x + boss_half_width + head_push; // boss face on the screw head side
engagement = slot_start - (head_end - screw_length); // screw tip past the slot edge
corner_end = -pin_thickness; // how far the bosses reach past the panels at the corner
leg_end = guide_x + leg_length;

pin_length = pin_thickness / 2 + hinge_to_guide
             + (guide_holes - 1) * hole_spacing + pin_tip_length;
pin_count = both ? 2 : 1;

assert(both || side == "right" || side == "left",
       "side must be \"both\", \"right\" or \"left\"");
assert(board_thickness >= 8 && board_thickness <= 30,
       "board_thickness must be between 8 and 30 mm");
assert(leg_length >= 40 && leg_length <= 200,
       "leg_length must be between 40 and 200 mm");
assert(part == "pin" || !both || board_thickness >= both_min_thickness,
       "side \"both\" needs boards of 14 mm or more: use \"right\" or \"left\"");
assert(engagement >= min_engagement,
       str("screw_length ", screw_length, " mm is too short for this bracket"));
assert(screw_hole_diameter > pilot_hole_diameter,
       "screw_hole_diameter must be larger than pilot_hole_diameter");
assert(guide_holes >= 1 && guide_holes <= 8 && guide_holes == floor(guide_holes),
       "guide_holes must be a whole number from 1 to 8");
assert(guide_holes == 1 || hole_spacing >= guide_hole_diameter + hole_wall - eps,
       str("hole_spacing must be at least ", guide_hole_diameter + hole_wall, " mm"));

echo(str("Channel width: ", channel, " mm"));
echo(str("Guide holes: ",
         [for (i = [0 : guide_holes - 1])
             hinge_z + hinge_to_guide + i * hole_spacing - base],
         " mm from the panel edge, centred on the other panel"));
echo(str("Pin length: ", pin_length, " mm"));
echo(str("Bracket legs end ", leg_end, " mm from the corner, ",
         leg_end - corner_end, " mm overall"));

// ---------- Helpers ----------

// Concave corner of radius r at the origin, filling towards +X +Y.
module fillet_2d(r) {
    difference() {
        translate([-eps, -eps]) square(r + eps);
        translate([r, r]) circle(r);
    }
}

module stadium(a, b, d) {
    hull() {
        translate(a) circle(d = d);
        translate(b) circle(d = d);
    }
}

// Swap X and Y: moves a feature of one outer face to the other one.
module swapped() {
    mirror([1, -1, 0]) children();
}

// ---------- Bracket ----------
// Modelled with the drilled panel along +X (face Y = 0). The corner is at the origin.

// Outline of the two channels and their walls, seen from above (without the bosses).
module channels_outline() {
    translate([-wall, -wall])
        square([leg_end + wall, channel + 2 * wall]);

    translate([-wall, -wall])
        square([channel + 2 * wall, leg_end + wall]);

    translate([channel + wall, channel + wall])
        fillet_2d(inner_fillet);
}

// Front wall plus boss, seen from above.
module front_outline() {
    translate([corner_end, -wall])
        square([leg_end - corner_end, wall]);

    translate([corner_end, -pin_thickness])
        square([head_end - corner_end, pin_thickness]);

    intersection() {
        translate([head_end, -wall]) scale([1, -1]) fillet_2d(boss_fillet);
        translate([corner_end, -pin_thickness])
            square([leg_end - corner_end, pin_thickness]);
    }
}

// Front wall, boss and brace, seen from the front (X, Z).
module front_elevation() {
    translate([corner_end, 0]) square([leg_end - corner_end, wall_top]);

    translate([corner_end, 0]) square([head_end - corner_end, boss_top]);

    // brace on the screw head side
    translate([head_end, wall_top]) fillet_2d(hinge_above_wall);
}

module front() {
    intersection() {
        linear_extrude(boss_top) front_outline();
        rotate([90, 0, 0]) linear_extrude(pin_thickness) front_elevation();
    }
}

module screw_holes() {
    pilot = engagement + pilot_extra;

    // blind pilot on the corner side: the screw cuts its thread here
    translate([slot_start - pilot, hinge_y, hinge_z])
        rotate([0, 90, 0])
            cylinder(d = pilot_hole_diameter, h = pilot + eps);

    // through hole and countersink on the screw head side
    translate([guide_x + slot_half_width - eps, hinge_y, hinge_z])
        rotate([0, 90, 0])
            cylinder(d = screw_hole_diameter,
                     h = head_end - guide_x - slot_half_width + eps);
    translate([head_end - sink_depth, hinge_y, hinge_z])
        rotate([0, 90, 0]) {
            cylinder(d1 = screw_hole_diameter, d2 = screw_head_diameter,
                     h = sink_depth + eps);
            translate([0, 0, sink_depth])
                cylinder(d = screw_head_diameter, h = 10);
        }
}

// Pin slot and hinge holes of one guide.
module guide_cuts() {
    translate([guide_x - slot_half_width, -pin_thickness - eps, wall_top])
        cube([2 * slot_half_width, pin_thickness + eps, boss_height + eps]);

    screw_holes();
}

// Opening in the base to see the joint, whichever panel goes through the corner.
module window() {
    w = min(window_max_width, channel - 4);
    far = channel + window_reach - w / 2;

    translate([0, 0, -eps])
        linear_extrude(base + 2 * eps) {
            stadium([guide_x, guide_x], [far, guide_x], w);
            stadium([guide_x, guide_x], [guide_x, far], w);
        }
}

module corner_body() {
    difference() {
        union() {
            linear_extrude(wall_top) channels_outline();
            front();
            swapped()
                if (both) front();
                else linear_extrude(wall_top) front_outline(); // same, without the hinge
        }

        // the two channels
        translate([0, 0, base])
            cube([leg_end + eps, channel, boss_top]);
        translate([0, 0, base])
            cube([channel, leg_end + eps, boss_top]);

        guide_cuts();
        if (both) swapped() guide_cuts();
        window();
    }
}

// ---------- Text ----------

// Approximate width of each character, as a multiple of the letter height
// (only used to know when a label has to shrink)
function char_width(c) =
    c == "M" ? 1.22 :
    c == " " || c == "." || c == "," ? 0.41 :
    0.81;

function label_width(t, i = 0) =
    i >= len(t) ? 0 : char_width(t[i]) + label_width(t, i + 1);

// Board thickness, drawn flat and then extruded to the engraving depth.
module label() {
    t = str(board_thickness, " MM");
    room = 2 * (boss_half_width - text_margin);
    k = min(1, room / (label_width(t) * letter_height));

    linear_extrude(text_depth + eps)
        // 0.955 = ratio between capital letter height and the text() "size"
        text(t, size = k * letter_height / 0.955, font = text_font,
             halign = "center", valign = "center");
}

// Engraved after any mirroring, so it always reads correctly.
module engraving(on_side_face) {
    if (on_side_face)
        translate([-pin_thickness + text_depth, guide_x, text_center_z])
            rotate([90, 0, -90]) label();
    else
        translate([guide_x, -pin_thickness + text_depth, text_center_z])
            rotate([90, 0, 0]) label();
}

module bracket() {
    difference() {
        if (side == "left") swapped() corner_body();
        else corner_body();

        if (side != "left") engraving(false);
        if (side != "right") engraving(true);
    }
}

// ---------- Drill guide pin ----------

// Printed lying on the face that touches the panel, hinge end at Y = 0.
module pin_outline() {
    r_end = pin_thickness / 2;
    r_tip = pin_width / 2;

    hull() {
        for (s = [-1, 1])
            translate([s * (pin_width / 2 - r_end), r_end]) circle(r_end);
        translate([0, pin_length - r_tip]) circle(r_tip);
    }
}

module pin() {
    axis = pin_thickness / 2; // hinge axis: same distance from both faces and the end

    difference() {
        intersection() {
            // chamfered outer face
            hull() {
                linear_extrude(pin_thickness - pin_chamfer) pin_outline();
                translate([0, 0, pin_thickness - eps])
                    linear_extrude(eps) offset(r = -pin_chamfer) pin_outline();
            }
            // rounded hinge end, so the pin can swing in the slot
            union() {
                translate([-pin_width / 2, axis, axis])
                    rotate([0, 90, 0]) cylinder(r = axis, h = pin_width);
                translate([-pin_width / 2, axis, 0])
                    cube([pin_width, pin_length, pin_thickness]);
            }
        }

        // drill guides, in line along the joint
        for (i = [0 : guide_holes - 1])
            translate([0, axis + hinge_to_guide + i * hole_spacing, -eps])
                cylinder(d = guide_hole_diameter, h = pin_thickness + 2 * eps);
        // hinge
        translate([-pin_width / 2 - eps, axis, axis])
            rotate([0, 90, 0])
                cylinder(d = screw_hole_diameter, h = pin_width + 2 * eps);
    }
}

// ---------- Output ----------

if (part == "bracket") {
    bracket();
} else if (part == "pin") {
    pin();
} else {
    bracket();
    // pins beside the bracket, so long pins still fit on the print bed
    for (i = [0 : pin_count - 1])
        translate([leg_end + set_spacing + pin_width / 2
                       + i * (pin_width + set_spacing),
                   -pin_thickness,
                   0])
            pin();
}
