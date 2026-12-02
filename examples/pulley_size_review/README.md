# Timing pulley size and shaft-lock review

![Size comparison and shaft-lock sections](contact_sheet.png)

Full production contact sheets cover [GT2 for 6 mm belts](gt2_6mm_series.png), [GT2 for 9 mm belts](gt2_9mm_series.png) and [HTD5M for 15 mm belts](htd5m_15mm_series.png). The [catalogue](../../catalogue.md) links to each printable model.

The [models folder](models/) contains a printable STL and editable OpenSCAD file for each example. Keep the two profile libraries beside the SCAD files. The 10-tooth HTD5M prints in one piece. The other files contain both pulley halves with their mating faces on the bed.

| OOBB diameter class | GT2 teeth, 6 mm belt | HTD5M teeth, 15 mm belt |
| --- | --- | --- |
| 1-wide | | 10 |
| 2-wide | | 20 |
| 3-wide | | 28 |
| 4-wide | 96 | 36 |
| 5-wide | | 48 |
| 6-wide | 144 | 56 |

The basic pulleys have a central 6.50 mm M6 clearance hole. Both odd and even sizes use the same grid origin. M6 locations repeat every 15 mm, with M3 holes at intermediate 7.5 mm locations where material permits. The 144-tooth GT2 and 20- and 36-tooth basic HTD5M already appear in the catalogue.

### Grub screw at the split

Place a standard M3 hex nut on edge in the open half, with its thread pointing towards the rim. Close the halves with their four joining screws. Insert an M3 × 6 socket set screw through the rim and drive it into the nut with a straight 1.5 mm hex key. The 3.6 mm radial passage admits the screw as well as the key. Fit the straight leg from the exposed side of the pulley before wrapping the belt over the access port. The passage and the joining hardware have reserved space on the mounting grid.

[5 mm shaft STL](models/gt2_96t_split_grub_5mm.stl) · [6 mm shaft STL](models/gt2_96t_split_grub_6mm.stl)

### Top-loading hub

Every catalogue tooth count has a 12 mm extended hub. The smaller models print in one piece. On the larger, split models the hub is integral to the upper half. Drop an M3 hex nut on edge into the slot from the top, insert the shaft, then run an M3 × 10 countersunk hex-socket screw in from the side. Use a 90° head. The counterbore and cone let the tip reach the shaft before the head seats. The screw axis is 6 mm above the pulley face.

[5 mm shaft STL](models/htd5m_36t_extended_hub_5mm.stl) · [6 mm shaft STL](models/htd5m_36t_extended_hub_6mm.stl)

Both lock styles model 5.25 mm and 6.25 mm bores for nominal 5 and 6 mm shafts. The [production catalogue](../../catalogue.md) lists every supported size. Printed fit, tightening torque and belt performance still need physical testing.

To rebuild from the project root, install the reviewed component with `python install_oobb_components.py`, then run `python action_pulley_review.py` and `python render_pulley_review.py`. Use `python render_pulley_review.py --series` for the three production sheets. The sheet renderer uses VTK and Pillow. The standard catalogue build includes both shaft-lock styles by default.
