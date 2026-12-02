"""Export and inspect every populated print layout; keep a reviewable report."""

import argparse
from concurrent.futures import ProcessPoolExecutor
import json
import math
from itertools import repeat
from pathlib import Path

import numpy as np
import trimesh
import yaml


def check_oobb_through_holes(mesh, dimensions):
    """Inspect the exported STL, including the lower half's print flip."""
    holes = dimensions["oobb_hole_positions"]
    if not holes:
        return
    positions = np.array([hole["position"] for hole in holes], dtype=float)
    if dimensions["split"]:
        checks = [
            (positions * [1, -1], dimensions["lower_half_depth"]),
            (positions + [dimensions["print_spacing"], 0], dimensions["top"] - dimensions["split_z"]),
        ]
    else:
        checks = [(positions, dimensions["top"] - dimensions["bottom"])]
    # Inspect each half at its actual thickness in print orientation.
    for positions, height in checks:
        for z in [0.15, height / 2, height - 0.15]:
            points = np.column_stack([positions, np.full(len(positions), z)])
            inside = mesh.contains(points)
            if inside.any():
                raise RuntimeError(f"Blocked OOBB grid holes at Z={z}: {positions[inside].tolist()}")


def assembly_parts(path, values):
    mesh = trimesh.load_mesh(path)
    parts = sorted(mesh.split(only_watertight=False), key=lambda m: m.bounds[0, 0])
    if len(parts) != (2 if values["split"] else 1) or not all(m.is_volume for m in parts):
        raise ValueError(f"Invalid print solids in {path}")
    for part in parts:
        if abs(part.bounds[0, 2]) > 0.001:
            raise ValueError(f"Part above or below the print bed in {path}")
    if values["split"]:
        parts[0].apply_transform(trimesh.transformations.rotation_matrix(math.pi, [1, 0, 0]))
        parts[0].apply_translation([0, 0, values["split_z"]])
        parts[1].apply_translation([-values["print_spacing"], 0, values["split_z"]])
    elif values.get("print_hub_down"):
        parts[0].apply_transform(trimesh.transformations.rotation_matrix(math.pi, [1, 0, 0]))
        parts[0].apply_translation([0, 0, values["top"] + values["hub_height"]])
    else:
        parts[0].apply_translation([0, 0, values["bottom"]])
    return parts


def check_lock(parts, v):
    # Sample the real printed walls in assembled coordinates. Offset from the
    # seam so a coincident pair of faces cannot hide a blocked tool tunnel.
    z = v.get("screw_z", 0)
    outside = v.get("hub_radius", v["flange_radius"])
    xs = np.arange(v["shaft_bore"] / 2, outside + 0.2, 0.3)
    def empty(points):
        for part in parts:
            if part.contains(points).any():
                raise ValueError(f"Obstructed shaft-lock clearance for {v['style']}")
    def solid(points):
        if not np.any([part.contains(points) for part in parts], axis=0).all():
            raise ValueError(f"Missing shaft-lock retaining wall for {v['style']}")
    for y, dz in [(0, 1.45), (0, -1.45), (1.45, 0.1), (-1.45, -0.1)]:
        empty([[x, y, z + dz] for x in xs])
    heights = np.arange(v["bottom"] + 0.1, v["bottom"] + v["assembled_depth"], 0.4)
    for a in range(0, 360, 45):
        r = v["shaft_bore"] / 2
        empty([[r * math.cos(math.radians(a)), r * math.sin(math.radians(a)), h] for h in heights])
    if v["style"] == "extended_hub":
        # An upright 5.5 mm across-flats nut, 2.4 mm thick, lowered from above.
        for x in [v["nut_x"] - 1.19, v["nut_x"] + 1.19]:
            for y in [-2.74, 2.74]:
                empty([[x, y, h] for h in np.arange(z - 1.55, z + 6.5, 0.25)])
        # Head envelope of the M3 x 10, 90-degree screw at first shaft contact.
        face = v["shaft_bore"] / 2 + 10
        for r in np.linspace(1.5, 3.0, 8):
            empty([[face - 3 + r, r, z], [face - 3 + r, 0, z + r]])
        solid([[v["nut_x"], 3.3, z + 3], [v["nut_x"], -3.3, z + 3],
               [v["nut_x"], 0, z - 3.75], [v["head_seat_x"] - 1, 3.1, z]])
    else:
        # Nut can drop into the exposed lower pocket and the upper closes on it.
        for x in [v["nut_x"] - 1.19, v["nut_x"] + 1.19]:
            for y, dz in [(0, 2.74), (1.57, 2.74), (3.16, 0.02)]:
                empty([[x, y, dz], [x, y, -dz]])
        solid([[v["nut_x"], 0, 3.4], [v["nut_x"], 0, -3.4],
               [v["nut_x"] - 1.8, 0, 2.4], [v["nut_x"] + 1.8, 0, -2.4]])
        if any(h["position"][0] > 0 and abs(h["position"][1]) < h["radius"] + 1.8
               for h in v["oobb_hole_positions"]):
            raise ValueError("An installed grid bolt can block the driver")


def validate(path, existing=False):
    settings = yaml.safe_load((path.parent / "working.yaml").read_text(encoding="utf-8"))
    dimensions = settings["assembled_dimensions"]
    destination = path.with_suffix(".stl")
    if not existing:
        from scad_help import export
        export(path, "stl")
        if settings.get("taxonomy_3") == "timing_pulley":
            export(path.with_name("true.scad"), "stl")
    mesh = trimesh.load_mesh(destination)
    count = len(mesh.split())
    expected = dimensions.get("piece_count", 2 if dimensions["split"] else 1)
    if not mesh.is_watertight or mesh.volume <= 0 or count != expected:
        raise RuntimeError(f"Invalid mesh {settings['id']}: watertight={mesh.is_watertight}, shells={count}, expected={expected}")
    if abs(mesh.bounds[0, 2]) > 1e-4:
        raise RuntimeError(f"Part is not on the print bed: {settings['id']}")
    if settings.get("taxonomy_3") == "timing_belt_coupler":
        for piece in mesh.split():
            if abs(piece.bounds[0, 2]) > 1e-4:
                raise RuntimeError(f"Belt coupler piece floats above the bed: {settings['id']}")
        return {"id": settings["id"], "watertight": True, "connected_parts": count,
                "nominal_belt_width_mm": settings["depth"], "screw_size": dimensions["screw_size"],
                "closing_travel_mm": dimensions["compression_gap"],
                "volume_mm3": round(float(mesh.volume), 3), "bounds_mm": mesh.bounds.round(5).tolist()}
    expected_depth = settings["depth"] + settings.get("belt_clearance", 0.5) + 2 * settings.get("flange_depth", 1)
    hub_height = dimensions.get("hub_height", 0)
    if abs(dimensions["assembled_depth"] - hub_height - expected_depth) > 1e-6:
        raise RuntimeError(f"Pulley body was thickened independently of belt width: {settings['id']}")
    nominal = trimesh.load_mesh(path.with_name("true.stl"))
    if not nominal.is_volume or len(nominal.split(only_watertight=False)) != 1:
        raise RuntimeError(f"Invalid assembled mesh {settings['id']}")
    if abs(nominal.extents[2] - dimensions["assembled_depth"]) > 1e-4:
        raise RuntimeError(f"Assembled mesh depth mismatch {settings['id']}")
    if "shaft_bore" in settings:
        check_lock(assembly_parts(destination, dimensions), dimensions)
    check_oobb_through_holes(mesh, dimensions)
    hole_counts = {}
    for name in ["m3", "m6"]:
        hole_counts[name] = sum(hole["radius_name"] == name for hole in dimensions["oobb_hole_positions"])
    return {"id": settings["id"], "watertight": True, "connected_parts": count, "nominal_belt_width_mm": settings["depth"], "belt_channel_width_mm": dimensions["belt_depth"], "assembled_body_depth_mm": expected_depth, "hub_height_mm": hub_height, "shared_coupler_joining_screws": dimensions["shared_joining_fasteners"], "split_z_mm": dimensions["split_z"], "lower_half_depth_mm": dimensions["lower_half_depth"], "upper_half_depth_mm": dimensions["upper_half_depth"], "oobb_holes_per_pulley": hole_counts, "joining_rotation_degrees": dimensions["joining_rotation"], "volume_mm3": round(float(mesh.volume), 3), "bounds_mm": mesh.bounds.round(5).tolist()}


def main(jobs=4, existing=False):
    paths = sorted(Path("parts").glob("*/3dpr.scad"))
    if not paths:
        raise RuntimeError("Run python working.py before validating the catalogue")
    # trimesh.contains uses libspatialindex, which is not thread-safe. Keep
    # each worker's spatial indexes in its own process while exporting in parallel.
    with ProcessPoolExecutor(max_workers=jobs) as executor:
        results = list(executor.map(validate, paths, repeat(existing)))
    report = {"part_count": len(results), "checks": ["watertight", "positive volume", "expected connected parts", "print bed Z=0", "OOBB grid holes open at both faces and through the interior", "assembled pulley mesh and height", "shaft-lock nut, screw, bore and driver clearance on print meshes"], "parts": results}
    destination = Path("examples") / "catalogue_validation.json"
    destination.parent.mkdir(exist_ok=True)
    destination.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    htd = [row for row in results if row["id"].startswith("oobb_part_timing_pulley_") and row["id"].endswith("_htd5m")]
    htd_report = dict(report, part_count=len(htd), parts=htd)
    destination.with_name("htd5m_validation.json").write_text(json.dumps(htd_report, indent=2) + "\n", encoding="utf-8")
    print(f"Validated {len(results)} printable STL layouts; report: {destination}")
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--existing", action="store_true", help="Validate existing STL exports without regenerating them")
    main(**vars(parser.parse_args()))
