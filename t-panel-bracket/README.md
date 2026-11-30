# t-panel-bracket

Parametric T joint assembly bracket with a hinged drill guide, written in
OpenSCAD. This temporary jig holds one panel (a shelf) against the middle of
another panel and guides the drill through the outer panel into the shelf edge.
Single self-contained file, no external libraries. All dimensions in millimetres.

## Pieces

| Piece | Description |
|---|---|
| Bracket | Two channels in a T, with an inspection window in the base to see the joint. The board thickness is engraved on the front. |
| Pin | Drill guide that swings on a hinge in the front slot of the bracket. It is the same for every board thickness, so pins are interchangeable. |

Both panels must have the same thickness.

## Assembly

You also need:

- one 3.5 x 25 mm countersunk screw, used as the hinge axis
- a metal tube, 5 mm outside and 3 mm inside, used as the drill bushing

1. Put the pin in the front slot, flat face towards the panel.
2. Drive the screw through the countersunk side into the other side.
3. Press the metal tube into the guide hole.

## Usage

Open `t_panel_bracket.scad` in OpenSCAD, pick one of the 14, 15, 16, 19 or 22 mm
presets or set your own thickness in `Window > Customizer`, render with F6 and
export the STL.

Command line:

```bash
openscad -o bracket.stl --export-format binstl \
  -D 'part="all"' -D board_thickness=18 \
  t_panel_bracket.scad
```

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `part` | `"all"` | `all` (bracket + pin), `bracket` or `pin` |
| `board_thickness` | 18 | thickness of both panels, from 8 to 30 |
| `clearance` | 0.40 | total clearance added to the board thickness |
| `guide_hole_diameter` | 5.2 | drill guide hole in the pin (tube outside diameter plus fit) |
| `screw_hole_diameter` | 3 | hinge screw holes in the bracket and in the pin |

## Credits

Dimensions follow Giovanni's
[T-panel assembly bracket](https://makerworld.com/en/models/3302665)
on MakerWorld.
