// Shelf support: a countersunk cup that a shelf rests on, with a press-fit cap.
// Screw the cup to the inside wall of a cabinet with a countersunk screw, then push the
// cap into the seat to hide the screw head. The shelf rests on the rim of the cup; its
// weight goes through the cup wall into the panel, and the screw only holds the cup.
//
// Print the cup with the opening up and the cap flat side down (both are laid out that
// way). Use 3 to 4 perimeters, PETG or ABS. Print one and load-test it before trusting
// it with a full shelf.
// All dimensions in mm.

/* [Main] */
// Which part to generate
part = "all"; // [all:Cup + cap(s), cup:Cup, cap:Cap(s)]
// Outline of the cup
shape = "round"; // [round:Round, rectangular:Rectangular]
// Countersunk screw (diameter x length, in mm)
screw = "4x14"; // [3x14:3 x 14 mm, 4x14:4 x 14 mm]

/* [Advanced] */
// Clearance between the cap and its seat, on each side. Tuned on a 0.4 mm nozzle printer; raise it if the cap is tight
fit_clearance = 0.025; // [0:0.025:0.5]
// Wall around the cap seat; sets the outside size
wall = 2.5; // [1.5:0.1:5]

/* [Rectangular only] */
// Screws per cup. Ignored when the shape is round
screws = 2; // [1:1:2]
// Distance between the two screws, e.g. 32 for the 32 mm furniture system. Ignored when round or with 1 screw
screw_spacing = 16; // [12:0.5:40]

/* [Hidden] */
$fn = 96;
eps = 0.01;

// Tuned values, kept out of the Customizer on purpose (override them with -D if needed):
// Extra width of the countersink over the nominal screw head
head_clearance = 1;
// Height of the cup. The screw bites (screw length - height + cap thickness) into the panel
cup_height = 7;
// Thickness of the cap; the screw head sits this far below the rim
cap_thickness = 1.5;

// Screw table: countersunk head diameter and clear hole diameter
screw_length = 14;
head_d = screw == "3x14" ? 6 : 8;
hole_d = screw == "3x14" ? 3.5 : 4.5;

sink_d = head_d + head_clearance;      // countersink width at the cap plane
seat_d = sink_d + 1;                 // cap seat
outer_d = seat_d + 2 * wall;         // wall around the seat
cap_d = seat_d - 2 * fit_clearance;
cone_depth = (sink_d - hole_d) / 2;  // 90 degree countersink
corner_r = outer_d / 3;
gap_to_cap = 4;                      // between cup and cap in "all"

count = shape == "rectangular" ? screws : 1;
cup_length = (count - 1) * screw_spacing + outer_d;
xs = [for (i = [0 : count - 1]) (i - (count - 1) / 2) * screw_spacing];

bite = screw_length - (cup_height - cap_thickness);
floor_thickness = cup_height - cap_thickness - cone_depth;
echo(str("Screw bite into the panel: ", bite, " mm"));
assert(cap_thickness < cup_height, "cap_thickness must be less than cup_height");
assert(bite >= 3, str("The screw would bite only ", bite, " mm into the panel; lower cup_height"));
assert(floor_thickness >= 2, "The floor under the screw head is under 2 mm; raise cup_height");

module body() {
    if (shape == "rectangular") {
        hull()
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx * (cup_length / 2 - corner_r), sy * (outer_d / 2 - corner_r), 0])
                    cylinder(r = corner_r, h = cup_height);
    } else {
        cylinder(d = outer_d, h = cup_height);
    }
}

module cup() {
    difference() {
        body();
        for (x = xs) translate([x, 0, 0]) {
            // through hole
            translate([0, 0, -eps]) cylinder(d = hole_d, h = cup_height + 2 * eps);
            // countersink for the screw head
            translate([0, 0, cup_height - cap_thickness - cone_depth])
                cylinder(d1 = hole_d, d2 = sink_d, h = cone_depth);
            // seat for the cap
            translate([0, 0, cup_height - cap_thickness - eps])
                cylinder(d = seat_d, h = cap_thickness + 2 * eps);
        }
    }
}

module caps() {
    for (x = xs) translate([x, 0, 0]) cylinder(d = cap_d, h = cap_thickness);
}

if (part == "cup") {
    cup();
} else if (part == "cap") {
    caps();
} else {
    cup();
    translate([0, outer_d / 2 + gap_to_cap + cap_d / 2, 0]) caps();
}
