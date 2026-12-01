// T-Panel Assembly Bracket with hinged drill guide
// Temporary jig: holds one panel (shelf) against the middle of another panel in a
// T joint and guides the drill through the outer panel into the shelf edge.
// Dimensions follow Giovanni's "T-panel assembly bracket" (MakerWorld 3302665).
//
// Assembly: put the pin in the front slot, flat face towards the panel, and drive a
// 4 x 25 mm countersunk screw through the countersunk side into the other side. The
// screw turns freely in the pin and in the bracket and only cuts its thread in the
// small pilot hole at the end.
// Press a metal tube (5 mm outside, 3 mm inside) into every guide hole.
// All dimensions in mm.

/* [Main] */
// Which part to generate
part = "all"; // [all:Full set - bracket + pin, bracket:Bracket, pin:Drill guide pin]
// Thickness of both panels
board_thickness = 18; // [8:0.1:30]
// Length of the three legs, measured from the guide hole
leg_length = 50; // [40:1:200]
// Number of drill holes in the pin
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
stem_fillet = 15;       // between the shelf walls and the back wall
window_max_width = 10;  // inspection window in the base
window_half_length = 20;
window_stem_reach = 10.8; // how far the window goes under the shelf

// Pin and hinge (the same for every board thickness, so pins are interchangeable)
pin_width = 13.6;
pin_thickness = 8;
pin_tip_length = 10;    // from the last guide hole to the end of the pin
pin_side_gap = 0.4;     // between the pin and each lug
pin_chamfer = 1.5;
hinge_to_guide = 16;    // hinge axis to the first guide hole axis
hinge_above_wall = 5;
hole_wall = 2.8;        // minimum material between two guide holes

// Front boss that carries the hinge
boss_half_width = 14.2;
boss_height = 10;       // above the walls
boss_fillet = 5;
brace_run = 16.8;       // long brace on the side opposite the screw head
screw_head_diameter = 7;
pilot_depth = 4;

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
channel = board_thickness + clearance;
through_length = 2 * leg_length;        // channel for the outer panel
stem_length = leg_length - channel / 2; // shelf channel, from the outer panel channel
wall_top = base + wall_height;
boss_top = wall_top + boss_height;
slot_half_width = pin_width / 2 + pin_side_gap;
hinge_y = -pin_thickness / 2;
hinge_z = wall_top + hinge_above_wall;
sink_depth = (screw_head_diameter - screw_hole_diameter) / 2; // 90 degree countersink
pin_length = pin_thickness / 2 + hinge_to_guide
             + (guide_holes - 1) * hole_spacing + pin_tip_length;

assert(board_thickness >= 8 && board_thickness <= 30,
       "board_thickness must be between 8 and 30 mm");
assert(leg_length >= 40 && leg_length <= 200,
       "leg_length must be between 40 and 200 mm");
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
         " mm from the panel edge, centred on the shelf"));
echo(str("Pin length: ", pin_length, " mm"));
echo(str("Bracket size: ", through_length, " x ",
         pin_thickness + channel / 2 + leg_length, " mm"));

// ---------- 2D helpers ----------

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

// ---------- Bracket ----------

// Outline of the two channels and their walls, seen from above (without the boss).
module channels_outline() {
    translate([-through_length / 2, -wall])
        square([through_length, channel + 2 * wall]);

    translate([-channel / 2 - wall, channel])
        square([channel + 2 * wall, stem_length]);

    for (s = [-1, 1])
        scale([s, 1])
            translate([channel / 2 + wall, channel + wall])
                fillet_2d(stem_fillet);
}

// Front wall plus boss, seen from above.
module front_outline() {
    translate([-through_length / 2, -wall]) square([through_length, wall]);

    translate([-boss_half_width, -pin_thickness])
        square([2 * boss_half_width, pin_thickness]);

    intersection() {
        for (s = [-1, 1])
            scale([s, 1])
                translate([boss_half_width, -wall])
                    scale([1, -1]) fillet_2d(boss_fillet);
        translate([-through_length / 2, -pin_thickness])
            square([through_length, pin_thickness]);
    }
}

// Front wall, boss and braces, seen from the front (X, Z).
module front_elevation() {
    translate([-through_length / 2, 0]) square([through_length, wall_top]);

    translate([-boss_half_width, 0]) square([2 * boss_half_width, boss_top]);

    // short brace on the screw head side (+X)
    translate([boss_half_width, wall_top]) fillet_2d(hinge_above_wall);

    // long brace on the other side (-X): arc tangent to the top of the wall
    brace_radius = (brace_run * brace_run + boss_height * boss_height)
                   / (2 * boss_height);
    difference() {
        translate([-boss_half_width - brace_run, wall_top - eps])
            square([brace_run + eps, boss_height + eps]);
        translate([-boss_half_width - brace_run, wall_top + brace_radius])
            circle(brace_radius, $fn = 128);
    }
}

module front() {
    intersection() {
        linear_extrude(boss_top) front_outline();
        rotate([90, 0, 0]) linear_extrude(pin_thickness) front_elevation();
    }
}

module screw_holes() {
    // blind pilot: the screw cuts its thread here
    translate([-slot_half_width - pilot_depth, hinge_y, hinge_z])
        rotate([0, 90, 0])
            cylinder(d = pilot_hole_diameter, h = pilot_depth + eps);

    // through hole and countersink on the screw head side
    translate([slot_half_width - eps, hinge_y, hinge_z])
        rotate([0, 90, 0])
            cylinder(d = screw_hole_diameter,
                     h = boss_half_width - slot_half_width + eps);
    translate([boss_half_width - sink_depth, hinge_y, hinge_z])
        rotate([0, 90, 0]) {
            cylinder(d1 = screw_hole_diameter, d2 = screw_head_diameter,
                     h = sink_depth + eps);
            translate([0, 0, sink_depth])
                cylinder(d = screw_head_diameter, h = 10);
        }
}

// Opening in the base to see the joint.
module window() {
    w = min(window_max_width, channel - 4);
    end = window_half_length - w / 2;

    translate([0, 0, -eps])
        linear_extrude(base + 2 * eps) {
            stadium([-end, channel / 2], [end, channel / 2], w);
            stadium([0, channel / 2], [0, channel + window_stem_reach - w / 2], w);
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

// Board thickness engraved on the front face of the boss.
module engraving() {
    t = str(board_thickness, " MM");
    room = 2 * (boss_half_width - text_margin);
    k = min(1, room / (label_width(t) * letter_height));

    translate([0, -pin_thickness + text_depth, text_center_z])
        rotate([90, 0, 0])
            linear_extrude(text_depth + eps)
                // 0.955 = ratio between capital letter height and the text() "size"
                text(t, size = k * letter_height / 0.955, font = text_font,
                     halign = "center", valign = "center");
}

module bracket() {
    difference() {
        union() {
            linear_extrude(wall_top) channels_outline();
            front();
        }

        // outer panel channel
        translate([-through_length / 2 - eps, 0, base])
            cube([through_length + 2 * eps, channel, boss_top]);
        // shelf channel
        translate([-channel / 2, channel - eps, base])
            cube([channel, stem_length + 2 * eps, boss_top]);

        // pin slot
        translate([-slot_half_width, -pin_thickness - eps, wall_top])
            cube([2 * slot_half_width, pin_thickness + eps, boss_height + eps]);

        screw_holes();
        window();
        engraving();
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
    // pin in front of the boss
    translate([0, -pin_thickness - set_spacing - pin_length, 0]) pin();
}
