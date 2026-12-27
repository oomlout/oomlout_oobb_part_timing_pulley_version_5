# oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m`

Input | Value
---|---
`component` | `timing_pulley`
`design.number_of_teeth` | `20`
`design.depth` | `15`
`design.style` | `mechanical_coupling_recessed`
`design.coupler_bore` | `5`
`design.coupler_oomp_id` | `mechanical_coupler_flange_name_5_mm_bore`
`design.coupler_source` | `C:/od/OneDrive/docs/oomp_mechanical_coupler/source_file/dimension/flange/dimension.csv`
`design.coupler_radial_clearance` | `0.2`
`design.coupler_axial_clearance` | `0.2`
`design.coupler_grub_screw_from_flange` | `5`
`design.coupler_mount_rotation` | `45`
`design.joining_rotation` | `0`
`design.allen_key_access_diameter` | `4`
`design.belt_clearance` | `0.5`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m"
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

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — For a pulley, count the teeth and check belt clearance and the joining pattern. For a coupler, check the return path and fastener reach.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [First of 2 indexed pieces](part_1/)
<!-- workshop:end -->

[Definition](../../config/part_details/oobb_part_timing_pulley_2_diameter_20_number_of_teeth_mechanical_coupling_recessed_15_depth_5_mm_bore_htd5m/working.yaml) · [Materialised design](working.yaml) · [Print plates](plates.yaml) · [Fitting instructions](README.md)

Depth gives the nominal belt width. Check the selected belt profile, hardware and orientation before printing. Use the [catalogue workflow](../../README_AI.md). Physical fit and load capacity need separate tests.
