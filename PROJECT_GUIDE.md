# OOBB timing pulleys

GT2 and HTD5M timing pulleys and open-belt couplers for OOBB. Browse the generated [navigation_oobb files](navigation_oobb/) or [all 44 options](catalogue.md): 35 pulleys and nine belt couplers. Each option includes printable STL and editable SCAD files. For example: [72-tooth basic pulley](navigation_oobb/oobb_name_timing_pulley/belt_profile_gt2/number_of_teeth_72/style_basic/depth_6/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_6_depth_gt2/).

![Basic, idler and coupler examples](examples/style_comparison/working.png)

![Pulley tooth count examples](examples/all_tooth_counts/working.png)

This project makes heavy use of AI: the parts and code are AI generated, and the code is intended to be changed with AI rather than edited by hand. To add a feature, run the project on your own computer and ask an AI coding assistant to make the changes. Check fit and dimensions before printing.

Run `setup_and_run.bat` once. Then:

```bat
call .venv\Scripts\activate.bat
python make_all.py
```

HTD5M examples use 15 mm belts: 20-, 24-, and 36-tooth basic pulleys, a
36-tooth 606 bearing idler, and a 36-tooth recessed 5 mm bore flange coupler.
They share the GT2 flanges, OOBB mounting grid, and clamshell hardware.

![HTD5M pulleys for 15 mm belts](examples/htd5m_15_mm/working.png)

To add sizes, copy a multiline dictionary in
[`working_oomp_populate.py`](working_oomp_populate.py), set `belt_profile` to
`"htd5m"`, and change `number_of_teeth` and `depth` (nominal belt width).
Copy the corresponding style's dictionary to retain its bearing or coupler
settings. The profile selects the tooth geometry and pitch; `diameter` is
calculated for the catalogue. Belt profile is explicit in taxonomy level 9:
GT2 IDs end in `_gt2` and HTD5M IDs end in `_htd5m`. Nominal belt width stays
in taxonomy level 7 as `6_depth`, `9_depth`, or `15_depth`. Navigation groups
parts by belt profile before tooth count. `working_populate.py` remains a
compatible entry point.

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
