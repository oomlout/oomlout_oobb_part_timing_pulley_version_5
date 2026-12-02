# OOBB timing pulleys

The [catalogue](catalogue.md) contains 135 pulleys and nine open-belt couplers. Each pulley folder includes a printable STL, an assembled STL and editable OpenSCAD files. [Browse by OOBB diameter](navigation_oobb/oobb/part/timing_pulley/).

![Basic, idler and coupler examples](examples/style_comparison/working.png)

![Pulley tooth count examples](examples/all_tooth_counts/working.png)

This project makes heavy use of AI: the parts and code are AI generated, and the code is intended to be changed with AI rather than edited by hand. To add a feature, run the project on your own computer and ask an AI coding assistant to make the changes. Check fit and dimensions before printing.

Run `setup_and_run.bat` once. Then:

```bat
call .venv\Scripts\activate.bat
python make_all.py
```

## Pulley sizes and hardware

GT2 uses 6 or 9 mm belts. HTD5M uses 15 mm belts. The approved GT2 4-wide and 6-wide sizes are 96T and 144T. The HTD5M 1–6 series is 10T, 20T, 28T, 36T, 48T and 56T. The earlier 24T HTD5M option is also available.

| Style | GT2 tooth counts | HTD5M tooth counts |
| --- | --- | --- |
| Basic, central M6 clearance | 16, 20, 24, 30, 36, 40, 48, 60, 72, 96, 144 | 10, 20, 24, 28, 36, 48, 56 |
| 606 bearing idler | 60, 72, 96, 144 | 28, 36, 48, 56 |
| Recessed 5 mm metal flange coupler | 72, 96, 144 | 20, 24, 28, 36, 48, 56 |
| M3 × 6 split grub screw, 5 or 6 mm shaft | 60, 72, 96, 144 | 28, 36, 48, 56 |
| M3 × 10 countersunk screw in a 12 mm extended hub, 5 or 6 mm shaft | 16, 20, 24, 30, 36, 40, 48, 60, 72, 96, 144 | 10, 20, 24, 28, 36, 48, 56 |

The smaller extended-hub pulleys print as one piece. GT2 96T and 144T, and HTD5M 36T, 48T and 56T, retain their screw-together halves. The integral hub is Ø27 mm for a 5 mm shaft and Ø28 mm for a 6 mm shaft. Allow that space beside the pulley. When the hub projects beyond the flange, the print file places its wide face on the bed. The 16T GT2 with a 6 mm shaft has a design minimum of 0.8 mm between the bore and tooth roots.

Even-diameter basic pulleys keep the central Ø6.50 mm hole and the same centred 15 mm mounting grid as odd diameters. On the shaft-lock versions the central bore is Ø5.25 or Ø6.25 mm. Load the split nut before closing the pulley, or drop the nut into the extended hub from above. [Hardware, driver access and section views](examples/pulley_size_review/README.md).

![Pulley diameters and shaft-lock sections](examples/pulley_size_review/contact_sheet.png)

To add a size, update the tooth counts for its profile and style in [the catalogue definition](working_oomp_populate.py). The component checks the room for the shaft feature, joining screws and mounting grid. The catalogue diameter derives from pitch diameter. The depth field gives nominal belt width.

After changing component code, install it into the active OOBB v5 checkout.
To build just the HTD5M files and export their printable and assembled STLs:

```bat
python install_oobb_components.py
python working.py --filter htd5m --generate-stl
python action_documentation.py
```

## Open-belt couplers

Three versions are populated for GT2 6/9 mm and HTD5M 15 mm:

- `fold_back`: one full-width base, one shared jaw and one countersunk clamp screw.
- `fold_back_independent`: one full-width base and separate left/right jaws with their own screws.
- `draw_tensioner`: two identical belt-end bodies and jaws, two side M3 draw screws and perpendicular clamp screws. No printed interlock.

The regular buckles have a solid middle with straight sides between the loop
chambers. All variants retain the 1 mm recessed belt track, 2 mm floor and
longer internal guides (2 mm extension for GT2, 5 mm for HTD5M). Each printed
piece is one colour: teal bases including their guides, black jaws.

![Two side screws and perpendicular clamps](parts/oobb_part_timing_belt_coupler_gt2_6_depth_draw_tensioner_m3/assembly_with_belts.png)

All screw and nut seats use OOBB fastener primitives, including the metal
reference meshes. Production screw and nut cutouts enable `overhang=True`,
using OOBB's standard print features without custom teardrop reliefs. The
printed STLs are checked for watertightness, separate parts and flat bed faces;
round horizontal holes require checking the slicer's bridge/support handling.
These CAD checks do not establish physical fit, print quality or load capacity.

| Version | Profile | Clamp screws | Draw screws | Nuts |
| --- | --- | --- | --- | --- |
| Shared / independent | GT2 | 1 / 2 x M3x16 countersunk | none | 1 / 2 x M3 |
| Shared / independent | HTD5M | 1 / 2 x M4x25 countersunk | none | 1 / 2 x M4 |
| Draw tensioner | GT2 | 2 x M3x16 countersunk | 2 x M3x50 socket cap | 4 x M3 |
| Draw tensioner | HTD5M | 2 x M3x25 countersunk | 2 x M3x55 socket cap | 4 x M3 |

The draw screws run along X beside the loops; clamp screws run along Y,
90 degrees to them. Each end has a head seat on one side and a nut pocket
on the other, making identical bodies pair after a 180-degree rotation.
Tighten the two draw screws evenly, keeping both end gaps equal within
2 to 10 mm. Eight millimetres of closure requires 16 turns of each screw.
Use a 2.5 mm hex driver from the outside along the sides of the loops.

The draw-screw mounts are chunky rectangular blocks without flared feet.
The head mount is integral to the black jaw; the nut mount is integral to
the teal base. Leave draw screws loose while adjusting the belt clamps,
then tension the pair evenly. Both parts retain flat print faces.

`3dpr.stl` contains a complete assembly's printed parts. For the tensioner,
`one_end_print.stl` contains one base and jaw: print it twice. Assembly,
section and open/closed views live beside the STL in each part folder.
See [design, assembly and physical test procedure](source_file/oobb_components/oobb_timing_belt_coupler/DRAW_TENSIONER.md).

```bat
python install_oobb_components.py
python working.py --filter timing_belt_coupler --generate-stl
python action_belt_coupler_layouts.py
python render_belt_couplers.py
python action_documentation.py
```

Generation follows `working_oomp_populate` -> `working_oomp` ->
`working_scad.get_timing_belt_coupler` -> installed OOBB primitive.
Add widths in `get_belt_coupler_options()`, profiles in `BELT_PROFILES`, or
provide explicit `belt_dimensions`. `guide_extension` tunes guide length.
Presentation renders follow the OOBB repository's `RENDER_STYLE.md` using
production meshes, one material per printed piece and metallic hardware.
Blender and Pillow are required to regenerate the studio sheets.
