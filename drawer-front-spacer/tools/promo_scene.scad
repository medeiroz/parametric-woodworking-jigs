// Scenes used only by the MakerWorld listing images (see tools/promo.sh).
use <../drawer_front_spacer.scad>

view = "set"; // set | side | center | inuse | stl
stl = "";

/* [Hidden] */
// Must match the defaults of the model (used by the "inuse" view)
t = 18;
gap = 4;
base = 3;
center_height = 40;
front_width = 150; // width of the drawer fronts in the "inuse" view

orange = "#e8a33d";
wood = "#d8bd93";

module piece(type) color(orange) spacer(type);

// Two drawer fronts held by a side piece at each end and a center piece.
// The spacer X axis is the vertical axis in use.
module in_use() rotate([0, -90, 0]) {
    color(wood) for (x = [-gap / 2 - 75, gap / 2])
        translate([x, -t / 2, base + 0.05])
            cube([75, t, front_width - 2 * base - 0.1]);
    piece("side");
    // the same part, turned around the vertical axis (never mirrored: it is one STL)
    translate([0, 0, front_width]) rotate([180, 0, 0]) piece("side");
    translate([0, 0, (front_width - center_height) / 2]) piece("center");
}

// Center piece behind, side pieces in front, so every labelled wall is visible.
if (view == "set") {
    translate([-30, -22, 0]) piece("side");
    translate([ 30, -22, 0]) piece("side");
    translate([  0,  30, 0]) piece("center");
} else if (view == "inuse") {
    in_use();
} else if (view == "stl") {
    color(orange) import(stl);
} else {
    piece(view);
}
