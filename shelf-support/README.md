# shelf-support

Parametric shelf support written in OpenSCAD: a countersunk cup that you screw to the
inside wall of a cabinet, and that the shelf rests on. A press-fit cap hides the screw.
Single self-contained file, no external libraries. All dimensions in millimetres.

It follows the common white "round shelf support with screw" sold in 12-packs, with a
choice of screw, a rectangular version and a cap.

**[Get it on MakerWorld](https://makerworld.com/en/models/3751904-customizable-shelf-support-with-screw-cap)**
and use the *Customize* button to generate your own sizes in the browser.

![Round and rectangular cups with their caps, printed](photos/cover.jpg)

![Round and rectangular cups with their caps, rendered](makerworld/images/cover_4x3.png)

## Pieces

| Piece | Description |
|---|---|
| Cup | Round (one screw) or rectangular (one or two screws). The screw head sits in a 90° countersink below the rim. |
| Cap | Flat disc that presses into the seat above the screw head and ends flush with the rim. One per screw. |

The shelf rests on the rim of the cup. Its weight goes through the cup wall into the
panel; the screw only keeps the cup on the wall.

## Usage

Open `shelf_support.scad` in OpenSCAD, adjust the values in `Window > Customizer`,
render with F6 and export the STL.

Command line:

```bash
openscad -o shelf_support.stl --export-format binstl \
  -D 'part="all"' -D 'shape="rectangular"' -D 'screw="4x14"' -D screws=2 \
  shelf_support.scad
```

![The shelves rest on the cups](makerworld/images/in_use.png)

![Exploded: panel, cup, screw and cap](makerworld/images/exploded.png)

![Section: the screw sits in the countersink and the cap ends flush](makerworld/images/section.png)

## Parameters

Customizer shows these:

| Parameter | Default | Description |
|---|---|---|
| `part` | `"all"` | `all` (cup + caps), `cup` or `cap` |
| `shape` | `"round"` | `round` or `rectangular` |
| `screw` | `"4x14"` | Countersunk screw: `3x14` or `4x14` (diameter x length, mm) |

Under `Rectangular only` (ignored when the shape is round):

| Parameter | Default | Description |
|---|---|---|
| `screws` | `2` | Screws per cup (1 or 2) |
| `screw_spacing` | `16` | Distance between the two screws (e.g. 32 for the 32 mm furniture system) |

Under `Advanced`:

| Parameter | Default | Description |
|---|---|---|
| `fit_clearance` | `0.025` | Clearance between the cap and its seat, each side. Tuned on a 0.4 mm nozzle printer; raise it if the cap is tight |
| `wall` | `2.5` | Wall around the cap seat; sets the outside size |

Tuned values that are not in the Customizer (override them with `-D` if you need to):

| Parameter | Default | Description |
|---|---|---|
| `head_clearance` | `1` | Extra width of the countersink over the nominal screw head; the cap seat follows |
| `cup_height` | `7` | Height of the cup |
| `cap_thickness` | `1.5` | Cap thickness; the screw head sits this far below the rim |

The screw sets the other sizes (with the default `head_clearance` of 1):

| Screw | Head | Clear hole | Cap seat | Round cup |
|---|---|---|---|---|
| 3 x 14 | Ø6 | Ø3.5 | Ø8 | Ø13 |
| 4 x 14 | Ø8 | Ø4.5 | Ø10 | Ø15 |

The rectangular cup is as wide as the round one and
`(screws - 1) x screw_spacing + diameter` long (31 mm for two 4 x 14 screws).

![The four size combinations](makerworld/images/sizes.png)

## How far the screw bites

The head sits one cap thickness below the rim, so the screw goes into the panel by

```
bite = screw length - (cup height - cap thickness)   # 14 - (7 - 1.5) = 8.5 mm
```

A taller cup leaves less screw in the panel. The model stops with an error if the bite
would be under 3 mm, and it prints the bite in the OpenSCAD console.

## Printing

- Cup: opening up. Cap: flat side down. `part = all` is already laid out that way.
- 3 to 4 perimeters, PETG or ABS.
- The shelf touches a round cup along a line; a rectangular cup with its long side
  horizontal gives a flat bearing surface.
- If the cap is loose or tight, change `fit_clearance`. `cap_fit_test.scad` prints five
  caps with clearances 0, 0.025, 0.05, 0.075 and 0.1 mm, marked with 1 to 5 engraved
  dots in that order. Try each in a printed cup and keep the value of the one that
  presses in snugly.

Printed strength is not verified. Print one, screw it to a panel and load it before
trusting it with a full shelf.

## Checking the model

```bash
tools/check_models.sh
```

Exports several parameter sets and checks the size of each part, and that a cup too tall
for the screw is rejected.
