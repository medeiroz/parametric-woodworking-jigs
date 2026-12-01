# corner-panel-bracket

Parametric corner (L) joint assembly bracket with hinged drill guides, written in
OpenSCAD. This temporary jig holds two panels at a corner and guides the drill
through one panel into the edge of the other. It is the corner version of the
[T panel bracket](../t-panel-bracket/).
Single self-contained file, no external libraries. All dimensions in millimetres.

**[Get it on MakerWorld](https://makerworld.com/en/models/3725275-customizable-corner-joint-jig-with-drill-guide)**
and use the *Customize* button to generate your own sizes in the browser.

![Printed corner bracket and its two 3-hole pins, for 15 mm boards](photos/cover.jpg)

![Corner bracket holding two boards, with the drill going through a raised pin](makerworld/images/in_use.png)

The first image is a photo of a 15 mm print. The others are renders: boards, screws,
tubes and the drill bit are only illustrative.

## Pieces

| Piece | Description |
|---|---|
| Bracket | Two channels in an L, with an inspection window in the base to see the joint. The board thickness is engraved below each guide. |
| Pin | Drill guide that swings on a hinge in a front slot of the bracket, with 1 to 8 holes in line along the joint. It is the same for every board thickness. |

Both panels must have the same thickness.

![The bracket seen from four angles](makerworld/images/angles.png)

## Sides

Drill the panel that reaches the outer corner, using the guide on its face. `side`
only chooses which guides the bracket has: the size is the same for all three. On a
one-sided bracket the face without a guide keeps the same thick lower part, with no
hinge above the wall.

![Bracket with side both, right and left](makerworld/images/sides.png)

| `side` | Guides | Board thickness |
|---|---|---|
| `both` | one on each outer face, so one bracket fits either end of a joint | 14 to 30 |
| `right` | right-hand face, seen from outside the corner | 8 to 30 |
| `left` | left-hand face, seen from outside the corner | 8 to 30 |

With `both`, only one guide is used at a time: swing the other pin out of the way.

## Assembly

![Bracket with pins, hinge screws and metal tubes apart](makerworld/images/exploded.png)

For each guide you also need:

- one 4 x 30 mm countersunk screw with a sharp point, used as the hinge axis
- one metal tube per guide hole, 5 mm outside and 3 mm inside, used as the drill
  bushing

1. Put the pin in the front slot, flat face towards the panel.
2. Drive the screw through the countersunk side into the other side.
3. Press a metal tube into each guide hole.

The screw turns freely in the pin and in the bracket (4.5 mm holes) and only cuts its
thread in a 3.4 mm blind pilot hole at the corner end. The bracket is sized for the
30 mm screw: the head side of the boss moves outwards as the screw gets longer, so
the tip stops inside the bracket. With `both`, the two screws end close to each other
inside the corner, with the sharp tips about 1 mm apart. A longer or blunt-ended
screw would touch the other one, so keep to 4 x 30 mm with a sharp point. For another
screw size, change `screw_hole_diameter` and `pilot_hole_diameter` and, in the
`.scad` file, `screw_length`; the bracket follows it.

## Usage

Open `corner_panel_bracket.scad` in OpenSCAD, pick one of the presets from 14 to
22 mm or set your own thickness in `Window > Customizer`, render with F6
and export the STL.

Command line:

```bash
openscad -o bracket.stl --export-format binstl \
  -D 'part="all"' -D 'side="both"' -D board_thickness=18 \
  corner_panel_bracket.scad
```

![Presets for boards from 14 to 22 mm](makerworld/images/presets.png)

## Leg length

Both legs always have the same length. The bracket is
`leg_length + (board_thickness + clearance) / 2 + 8` mm on each side:
67.2 mm for 18 mm boards and the default length, 217.2 mm at 200. Check that long legs
fit your printer; OpenSCAD prints the size in the console.

![Leg lengths of 40, 50 and 100 mm](makerworld/images/leg_length.png)

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `part` | `"all"` | `all` (bracket + one pin per guide), `bracket` or `pin` |
| `side` | `"both"` | `both`, `right` or `left` |
| `board_thickness` | 18 | thickness of both panels, from 8 to 30 (`both`: from 14) |
| `leg_length` | 50 | length of both legs, measured from the guide hole, from 40 to 200 |
| `guide_holes` | 3 | drill holes in each pin, from 1 to 8 |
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

The T panel bracket makes a similar pin: equal `guide_holes` and `hole_spacing` give
the same size. The hinge hole is bigger here (4.5 mm, for the 4 mm screw), so a pin
from this bracket also fits the T bracket, but a T pin needs its hinge hole drilled
out to 4.5 mm to fit this one.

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
