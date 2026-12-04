# Shelf support (countersunk cup) with cap: design

Status: waiting for approval. Small change: one new project folder, one OpenSCAD file.

## Intent

A printable shelf support: a small cup screwed to the inside wall of a cabinet, with the
shelf resting on its rim. It copies the common white ABS "round shelf support with screw"
sold in 12-packs (Amazon listing B0HMDG87MW, 3.5 x 16 mm screws, about 2 g each).
The user picks the screw size, there are two shapes (round, rectangular), and every cup has
a cap that hides the screw.

## Goals

- Carries a loaded cabinet shelf. The load goes through the cup wall into the panel, never
  through the screw.
- Screw size is a Customizer choice: 3 x 14 or 4 x 14 mm countersunk. Clear hole, head
  recess and outer size follow from it.
- Shapes: round, and rectangular (1 or 2 screws).
- Cap: flat press-fit plug in the recess, flush with the rim, printed flat side down.
- Same conventions as the other projects: `part` selector (all / cup / cap), preset JSON,
  README, English comments.

## Non-goals

- Holes for other screw types (pan head, hex). Screws other than 3 x 14 and 4 x 14.
- A cap that covers the whole cup, or one that is also the bearing surface for the shelf.
- Shelf pins, clips, or any anti-slip feature on the rim.

## Anti-goals

- A cup that prints but crushes or splits under a shelf (thin walls, layers peeling).
- A screw so short that it barely bites into the panel.

## Approaches

Only one sensible way: a single parametric `.scad`, like the existing projects. A separate
file per shape or screw would multiply files and drift apart.

## Decisions (my calls, to be checked)

- Cup height default 8 mm. A 14 mm screw through a taller cup would barely reach the panel
  (a 12 mm cup leaves 3.5 mm). The head sits 1.5 mm below the rim (under the cap), so
  bite = screw length - (cup height - cap thickness) = 14 - 6.5 = 7.5 mm with 8 mm;
  `cup_height` is adjustable and the file prints the bite length.
- Round outer diameter = head diameter + 10 mm: 16 mm for 3 mm screws, 18 mm for 4 mm
  screws (4 mm wall at the rim around the cap seat).
- Rectangle: same width as the round diameter, rounded corners, 1 or 2 screws, spacing
  adjustable (default 16 mm, length 34 mm for 2 screws).
- Recess: 90 degree countersink sized to the chosen head, plus a short cylinder above it
  for the cap. Cap thickness 1.5 mm, fit clearance 0.15 mm, adjustable.
- Print with the opening up (cap flat side down), 3 to 4 perimeters, PETG or ABS.
  Printed strength is not verified: the user prints one and loads it.
- Test hardware is the user's own screws; head sizes follow DIN 7997 values.

## Left to the builder

Exact head and cone numbers, snap ridge on the cap (if needed), preview images and
MakerWorld files (not part of this change).
