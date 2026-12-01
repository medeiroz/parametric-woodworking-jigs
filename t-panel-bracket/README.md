# t-panel-bracket

Parametric T joint assembly bracket with a hinged drill guide, written in
OpenSCAD. This temporary jig holds one panel (a shelf) against the middle of
another panel and guides the drill through the outer panel into the shelf edge.
Single self-contained file, no external libraries. All dimensions in millimetres.

**[Get it on MakerWorld](https://makerworld.com/en/models/3725328-customizable-t-panel-joint-jig-with-drill-guide)**
and use the *Customize* button to generate your own sizes in the browser.

![Printed T bracket and its 3-hole pin, for 15 mm boards](photos/cover.jpg)

![T bracket holding a shelf against a panel, with the drill going through the raised pin](makerworld/images/in_use.png)

The first image is a photo of a 15 mm print. The others are renders: boards, screws,
tubes and the drill bit are only illustrative.

## Pieces

| Piece | Description |
|---|---|
| Bracket | Two channels in a T, with an inspection window in the base to see the joint. The board thickness is engraved on the front. |
| Pin | Drill guide that swings on a hinge in the front slot of the bracket, with 1 to 8 holes in line along the joint. It is the same for every board thickness, so pins are interchangeable. |

Both panels must have the same thickness.

![The bracket seen from four angles](makerworld/images/angles.png)

## Assembly

![Bracket with pin, hinge screw and metal tubes apart](makerworld/images/exploded.png)

You also need:

- one 4 x 25 mm countersunk screw, used as the hinge axis (a 4 x 30 mm screw also fits:
  its tip ends in solid plastic)
- one metal tube per guide hole, 5 mm outside and 3 mm inside, used as the drill
  bushing

1. Put the pin in the front slot, flat face towards the panel.
2. Drive the screw through the countersunk side into the other side.
3. Press a metal tube into each guide hole.

## Usage

Open `t_panel_bracket.scad` in OpenSCAD, pick one of the presets from 14 to
22 mm or set your own thickness in `Window > Customizer`, render with F6 and
export the STL.

Command line:

```bash
openscad -o bracket.stl --export-format binstl \
  -D 'part="all"' -D board_thickness=18 \
  t_panel_bracket.scad
```

![Presets for boards from 14 to 22 mm](makerworld/images/presets.png)

## Leg length

The three legs always have the same length. The bracket is `2 * leg_length` wide and
`leg_length + (board_thickness + clearance) / 2 + 8` mm deep:
100 x 67.2 mm for 18 mm boards and the default length. Above 128 mm it is wider than
a 256 mm print bed; OpenSCAD prints the size in the console.

![Leg lengths of 40, 50 and 80 mm](makerworld/images/leg_length.png)

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `part` | `"all"` | `all` (bracket + pin), `bracket` or `pin` |
| `board_thickness` | 18 | thickness of both panels, from 8 to 30 |
| `leg_length` | 50 | length of the three legs, measured from the guide hole, from 40 to 200 |
| `guide_holes` | 3 | drill holes in the pin, from 1 to 8 |
| `hole_spacing` | 12 | distance between holes, at least `guide_hole_diameter` + 2.8 |
| `clearance` | 0.35 | total clearance added to the board thickness |
| `guide_hole_diameter` | 5.2 | drill guide holes in the pin (tube outside diameter plus fit) |
| `screw_hole_diameter` | 4.5 | hinge screw holes in the bracket and in the pin (screw diameter plus clearance) |
| `pilot_hole_diameter` | 3.4 | blind pilot hole where the screw cuts its thread |

With the default pin (3 holes, 12 mm apart) the holes are 41, 53 and 65 mm from
the panel edge. Drill through the middle hole for one screw, or through the first and
third (24 mm apart) for two. Neighbouring holes are too close for two screws.
With 8 holes the last one is at 125 mm. The farther a hole is from the hinge, the more
the play of the pin affects it.

The pin is `30 + (guide_holes - 1) * hole_spacing` mm long: 54 mm by default and
114 mm with 8 holes at 12 mm. Check that it fits your printer (OpenSCAD prints the
length in the console).
The [corner panel bracket](../corner-panel-bracket/) makes the same pin, and it fits
either bracket.

![Pins with 1, 3, 5 and 8 holes](makerworld/images/pin_options.png)

## Listing images

```bash
tools/promo.sh
```

Renders the images into `makerworld/images/`. Requires `openscad` (manifold backend)
and ImageMagick (`magick`).

To add photos of the printed parts, copy the originals into `photos/raw/` and run
`tools/clean_photos.sh`, which writes resized copies without metadata into `photos/`.

## Credits

Dimensions follow Giovanni's
[T-panel assembly bracket](https://makerworld.com/en/models/3302665)
on MakerWorld.
