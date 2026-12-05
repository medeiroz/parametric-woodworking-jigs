// Scenes used only by the MakerWorld listing images (see tools/promo.sh).
// The printed parts are STL files exported by promo.sh; the panels, shelves and screws
// are drawn here for context and are illustrative.
// Model frame: the cup's back face is on z = 0, the opening faces +z, and the panel it is
// screwed to lies below z = 0.
view = "plate"; // plate | inuse | exploded | section | cup | stl
// one entry per shape: [cup stl, cap stl, outer width, cap diameter, screws, x offset]
sets = [];
stl = "";
screw = "4x14";
screws = 2;
spacing = 16;
cup_stl = "";
cap_stl = "";
// second shape (rectangular) for the "inuse" view
cup2_stl = "";
cap2_stl = "";
/* [Hidden] */
$fn = 64;
cup_h = 7;
cap_t = 1.5;
head_clearance = 1;
screw_len = 14;
head_d = screw == "3x14" ? 6 : 8;
shank_d = screw == "3x14" ? 3 : 4;
xs = [for (i = [0 : screws - 1]) (i - (screws - 1) / 2) * spacing];
orange = "#e8a33d";
blue = "#33698f";
wood = "#d8bd93";
wood_edge = "#c4a577";
steel = "#8d939c";
module cup_part() color(orange) import(cup_stl);
module cap_part() color(blue) import(cap_stl);
// head top sits half the countersink clearance below the cap plane
z_head = cup_h - cap_t - head_clearance / 2;
// countersunk screw pointing down -z, head top at z = 0 of its own frame
module screw_part() color(steel) difference() {
    mirror([0, 0, 1]) union() {
        cylinder(d1 = head_d, d2 = shank_d, h = (head_d - shank_d) / 2);
        translate([0, 0, (head_d - shank_d) / 2])
            cylinder(d = shank_d, h = screw_len - (head_d - shank_d) / 2 - 2.5);
        translate([0, 0, screw_len - 2.5]) cylinder(d1 = shank_d, d2 = 0.3, h = 2.5);
    }
    for (a = [0, 90]) rotate([0, 0, a]) translate([-head_d / 3, -0.4, -1.2]) cube([2 * head_d / 3, 0.8, 2]);
}
module screws_in_cup() for (x = xs) translate([x, 0, z_head]) screw_part();
module caps_in_cup() for (x = xs) translate([x, 0, cup_h - cap_t]) cap_part();
module panel(w = 44, h = 44, d = 18) color(wood) translate([-w / 2, -h / 2, -d]) cube([w, h, d]);

// keeps y <= 0 of its children; the faces made by the cut take the colour c
module cut(c) difference() {
    children();
    color(c) translate([-100, 0, -100]) cube([200, 100, 200]);
}

// a cup with its caps laid out as exported in "part = all"
module plate_set(s) translate([s[5], 0, 0]) {
    color(orange) import(s[0]);
    translate([0, s[2] / 2 + 4 + s[3] / 2, 0]) color(blue) import(s[1]);
}

if (view == "plate") {
    for (s = sets) plate_set(s);
} else if (view == "stl") {
    color(blue) import(stl);
} else if (view == "cup") {
    cup_part();
} else if (view == "exploded") {
    // pieces pulled apart along the cup axis
    panel();
    translate([0, 0, 8]) cup_part();
    translate([0, 0, 38]) screw_part();
    translate([0, 0, 54]) cap_part();
} else if (view == "section") {
    // half of the installed part, cut through the screw axes
    cut(wood) difference() {
        panel(w = 30 + (screws - 1) * spacing, h = 40, d = 14);
        for (x = xs) translate([x, 0, -9.5]) cylinder(d = shank_d, h = 9.51);
    }
    cut(orange) cup_part();
    for (x = xs) translate([x, 0, z_head]) cut(steel) screw_part();
    for (x = xs) translate([x, 0, cup_h - cap_t]) cut(blue) cap_part();
} else if (view == "inuse") {
    // built with y up, then turned so z is up as in the other views
    rotate([90, 0, 0]) sets_in_use();
}

// ---- in use ----
// round cups under the lower shelf, rectangular cups under the upper one
module sets_in_use() {
    t = 18; width = 100;
    // side panel: the +x face at x = 0
    color(wood) translate([-t, -34, -width / 2]) cube([t, 140, width]);
    // lower shelf on round cups, upper shelf on rectangular cups
    shelf(y = round_cy + 7.5);
    shelf(y = rect_cy + 7.5);
    for (zc = [-30, 30]) translate([0, round_cy, zc]) rotate([0, 90, 0]) {
        color(orange) import(round_cup);
        translate([0, 0, cup_h - cap_t]) color(blue) import(round_cap);
    }
    for (zc = [-30, 30]) translate([0, rect_cy, zc]) rotate([0, 90, 0]) {
        color(orange) import(rect_cup);
        translate([0, 0, cup_h - cap_t]) color(blue) import(rect_cap);
    }
}
round_cup = cup_stl; round_cap = cap_stl;
rect_cup = cup2_stl; rect_cap = cap2_stl;
round_cy = 0;
rect_cy = 64;
module shelf(y) color("#ecd9b4") translate([0.3, y, -45]) cube([75, 18, 90]);
