// Cap fit test: one cap per clearance value, in a row, to find which one presses into the
// cup seat snugly on your printer. Print the plate flat, then try each cap in a printed cup.
// Each cap has as many engraved dots as its position in the list (1 dot = first value).
// The cap size follows shelf_support.scad: seat = head + head clearance + 1, cap = seat - 2 x clearance.
// All dimensions in mm.

/* [Main] */
// Countersunk screw the caps are for
screw = "4x14"; // [3x14:3 x 14 mm, 4x14:4 x 14 mm]

/* [Hidden] */
$fn = 96;
// Same values as shelf_support.scad
head_clearance = 1;
cap_thickness = 1.5;
// Clearance on each side; 1 dot = first value, 2 dots = second, and so on
clearances = [0, 0.025, 0.05, 0.075, 0.1];
head_d = screw == "3x14" ? 6 : 8;
seat_d = head_d + head_clearance + 1;
gap = 4;
dot_d = 0.8;
dot_depth = 0.4;
dot_pitch = 1.6;

module test_cap(i) {
    cap_d = seat_d - 2 * clearances[i];
    n = i + 1;
    difference() {
        cylinder(d = cap_d, h = cap_thickness);
        for (k = [0 : n - 1])
            translate([(k - (n - 1) / 2) * dot_pitch, 0, cap_thickness - dot_depth])
                cylinder(d = dot_d, h = dot_depth + 0.01, $fn = 24);
    }
}

for (i = [0 : len(clearances) - 1])
    translate([(i - (len(clearances) - 1) / 2) * (seat_d + gap), 0, 0])
        test_cap(i);
