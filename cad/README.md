# 3D-printable parts

All parts are in one parametric OpenSCAD file, [`follow_the_sun.scad`](follow_the_sun.scad). Ready-made STLs are in [`../stl/`](../stl/). Every part fits a 220 × 220 mm print bed.

![All printable parts](../images/parts_sheet.png)

| Part | Print | What it does |
| --- | --- | --- |
| `tilt_bracket` | 2 (mirror one) | 190 mm foot, M6 pivot, detent holes every 5° from 0 to 45°, engraved angles |
| `tilt_arm` | 2 | L-section arm that carries the panel; pivot and lock-pin holes, slots for the frame bolts |
| `electronics_tray` | 1 | 196 × 146 mm tray with labelled spots and M2.5 standoffs for every module; drops into an IP65 box |
| `battery_cradle` | 1 | Holds the battery with strap slots and vents |
| `temp_clip` | 2 | Holds a 6 mm temperature probe on the back of the panel |
| `light_housing`, `light_lid` | 1 each | Light sensor housing that bolts to the arm, so it tilts with the panel |
| `shade_cell`, `shade_corner`, `shade_row` | 1 each | Shade cards that hook over the panel frame for fault tests |

![Tilt bracket](../images/tilt_bracket.png)

![Electronics tray](../images/electronics_tray.png)

## Before you print

The sizes in the file are **assumptions**. Measure your real parts first and change the parameters at the top of the file:

- panel: 450 × 350 × 25 mm (a typical 20 W panel);
- battery: 151 × 65 × 94 mm;
- module footprints: typical hobby boards;
- pivots and lock pins: M6.

Print the tilt bracket and one arm first, and test them with your panel, before printing the rest.

## Print settings

- **PETG or ASA, not PLA.** PLA softens at around 55–60 °C, and a roof gets hotter than that.
- 0.2 mm layers, 4 walls, 30–40% infill for brackets and arms.

## Export a part yourself

```
openscad -D 'part="tilt_bracket"' -o tilt_bracket.stl follow_the_sun.scad
```

Parts: `tilt_bracket`, `tilt_arm`, `electronics_tray`, `battery_cradle`, `temp_clip`, `light_housing`, `light_lid`, `shade_cell`, `shade_row`, `shade_corner`, plus the views `assembly` and `parts_sheet`.
