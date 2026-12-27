# Timing pulleys and couplers

<!-- workshop:start -->
## Recreate the featured design

[Design](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/README.md) · [Part notes](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/README_AI.md) · [Edit inputs](config/part_details/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/working.yaml) · [Resolved record](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/working.yaml) · [Populated record](parts_source/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/working.yaml)

Full ID `oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2`

Input | Value
---|---
`component` | `timing_pulley`
`design.number_of_teeth` | `72`
`design.depth` | `9`
`design.style` | `basic`
`design.shaft_diameter` | `6.5`
`design.belt_clearance` | `0.5`
`design.flange_depth` | `1`
`design.flange_extension` | `1`
`design.minimum_web` | `1`
`design.additional_tooth_width` | `0.2`
`design.additional_tooth_depth` | `0`
`design.oobb_holes` | `True`
`design.oobb_hole_minimum_web` | `0.3`
`design.joining_rotation` | `45`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — For a pulley, count the teeth and check belt clearance and the joining pattern. For a coupler, check the return path and fastener reach. The example takes a 9 mm GT2 belt. Check that the belt runs in one plane and the flanges clear the support.

[Layout SCAD](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/3dpr.scad) · [Layout STL](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/3dpr.stl) · [Printer project](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/working.3mf) · [Plate assignments](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/plates.yaml) · [First of 2 indexed pieces](parts/oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2/part_1/)

## Rebuild the documentation

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy.

Edit [working_ai.yaml](working_ai.yaml) for descriptions, links and individual design notes. The [templates](showcase/templates/) control the layout. Install the documentation dependencies with `python -m pip install -r showcase/requirements.txt`.

Each design has its own `parts/<full-id>/README_AI.md`. Run `python working_showcase.py` to refresh the workshop sections and `python working_showcase.py --check` to detect drift. Run `python working_showcase.py --render` to rebuild the [Blender scene](showcase/workshop.blend).
<!-- workshop:end -->

Edit a [part definition](config/part_details/) and preserve its full ID. For a new design, give it a new folder, matching ID and unique order. Use the [local flange dimensions](source_file/dimension/flange/dimension.csv). Run `python make_all.py --slice` for the complete catalogue. See the [rebuild guide](CATALOGUE_BUILD.md).
