// Scenes used only by the MakerWorld listing images (see tools/promo.sh).
// The printed parts are STL files exported by promo.sh, so any parameters can be
// shown; boards, screws, tubes and the drill bit are drawn here for context.

view = "inuse"; // inuse | exploded | plate | bracket | pin | stl
bracket_stl = "";
pin_stl = "";
stl = "";
sides = "both";
t = 18;
clearance = 0.35;
leg_length = 50;
guide_holes = 3;
hole_spacing = 12;

/* [Hidden] */
$fn = 64;
c = t + clearance;
gx = c / 2;                       // guide axis
leg_end = gx + leg_length;
// same rule as corner_panel_bracket.scad: 4 x 30 screw, tip 3.6 mm past the slot, and
// no closer than 1 mm to the other screw's axis where both guides fit
screw_len = 30;
tip_x = t >= 14 ? max(gx - 7.2 - 3.6, -3) : gx - 7.2 - 3.6;
head_end = max(gx + 14.2, tip_x + screw_len);
first_hole = 44;                  // height of the first guide hole in use
board_top = 85;

orange = "#e8a33d";
blue = "#33698f";
wood = "#d8bd93";
steel = "#8d939c";
brass = "#c8a13a";

module bracket_part() color(orange) import(bracket_stl);
module pin_part() color(blue) import(pin_stl);

// pin standing against the face Y = 0, and swung out of the way
module upright() translate([gx, -4, 28]) rotate([90, 0, 0]) translate([0, -4, -4]) children();
module swung() translate([0, -4, 28]) rotate([90, 0, 0]) translate([0, 4, -28])
    upright() children();
module other_face() mirror([1, -1, 0]) children();

module screw() color(steel) translate([head_end - screw_len, -4, 28]) rotate([0, 90, 0])
    difference() {
        union() {
            cylinder(d1 = 0.2, d2 = 4, h = 3.5);
            translate([0, 0, 3.5]) cylinder(d = 4, h = screw_len - 3.5 - 1.75);
            translate([0, 0, screw_len - 1.75]) cylinder(d1 = 4, d2 = 7.4, h = 1.76);
        }
        for (a = [0, 90]) rotate([0, 0, a])
            translate([-2, -0.45, screw_len - 1]) cube([4, 0.9, 2]);
    }

module tubes() color(brass)
    for (i = [0 : guide_holes - 1])
        translate([gx, 0, first_hole + i * hole_spacing]) rotate([90, 0, 0])
            difference() {
                cylinder(d = 5.1, h = 8);
                translate([0, 0, -1]) cylinder(d = 3, h = 10);
            }

module drill_bit() {
    z = first_hole + floor((guide_holes - 1) / 2) * hole_spacing;
    translate([gx, -9.5, z]) rotate([90, 0, 0]) {
        color(steel) cylinder(d = 2.9, h = 30);
        color("#4a4f57") translate([0, 0, 30]) cylinder(d1 = 7, d2 = 11, h = 14);
    }
}

// panel A reaches the corner, panel B butts against it
module boards() color(wood) {
    translate([clearance / 2, clearance / 2, 3.05])
        cube([leg_end + 22, t, board_top]);
    translate([clearance / 2, c + 0.05, 3.05])
        cube([t, leg_end + 22 - c, board_top]);
}

has_a = sides != "left";
has_b = sides != "right";

if (view == "inuse") {
    bracket_part();
    boards();
    if (has_a) {
        upright() pin_part();
        screw();
        tubes();
        drill_bit();
    }
    if (has_b) other_face() {
        if (has_a) swung() pin_part();
        else { upright() pin_part(); tubes(); drill_bit(); }
        screw();
    }
} else if (view == "exploded") {
    bracket_part();
    if (has_a) {
        translate([0, 0, 38]) upright() pin_part();
        translate([34, 0, 0]) screw();
        translate([0, -28, 38]) tubes();
    }
    if (has_b) other_face() {
        translate([0, 0, 38]) upright() pin_part();
        translate([34, 0, 0]) screw();
        translate([0, -28, 38]) tubes();
    }
} else if (view == "plate") {
    bracket_part();
    for (i = [0 : (sides == "both" ? 1 : 0)])
        translate([leg_end + 6 + 6.8 + i * 19.6, -8, 0]) pin_part();
} else if (view == "bracket") {
    bracket_part();
} else if (view == "pin") {
    pin_part();
} else {
    color(orange) import(stl);
}
