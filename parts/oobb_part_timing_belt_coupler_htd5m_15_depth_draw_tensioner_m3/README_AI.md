# oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3`

Input | Value
---|---
`component` | `timing_belt_coupler`
`design.belt_profile` | `htd5m`
`design.depth` | `15`
`design.style` | `draw_tensioner`
`design.overlap_teeth` | `5`
`design.compression_gap` | `0.5`
`design.layout` | `print`
`design.screw_size` | `m3`
`design.adjustment_gap` | `6`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = ['3dpr.scad', 'part_1/3dpr.scad', 'part_2/3dpr.scad', 'part_3/3dpr.scad', 'part_4/3dpr.scad']
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

To rebuild from the editable definition, run `python action_make_all.py --filter oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3` from the repository root. This updates published files and can also refresh shared indexes.

**Check the result** — For a pulley, count the teeth and check belt clearance and the joining pattern. For a coupler, check the return path and fastener reach.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 4 indexed pieces](part_1/)
<!-- workshop:end -->

[Definition](../../config/part_details/oobb_part_timing_belt_coupler_htd5m_15_depth_draw_tensioner_m3/working.yaml) · [Materialised design](working.yaml) · [Print plates](plates.yaml) · [Fitting instructions](README.md)

Depth gives the nominal belt width. Check the selected belt profile, hardware and orientation before printing. Use the [catalogue workflow](../../README_AI.md). Physical fit and load capacity need separate tests.
