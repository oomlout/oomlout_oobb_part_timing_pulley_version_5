"""Build the size and shaft-lock review models. Run from the project root."""

from pathlib import Path

import oobb
import trimesh

from oobb_components import timing_pulley
from scad_help import make_portable, export
from validate_catalogue import assembly_parts, check_lock, check_oobb_through_holes
from working_oomp_populate import pulley_review_options


OUTPUT = Path(__file__).resolve().parent / "examples" / "pulley_size_review"


def model_name(option):
    bore = f"_{option['shaft_bore']}mm" if "shaft_bore" in option else ""
    return f"{option['belt_profile']}_{option['number_of_teeth']}t_{option['style']}{bore}"


def main():
    models = OUTPUT / "models"
    models.mkdir(parents=True, exist_ok=True)
    for option in pulley_review_options():
        name = model_name(option)
        v = timing_pulley.dimensions(**option)
        path = models / (name + ".scad")
        oobb.opsc_make_object(str(path), timing_pulley.action(**option), mode="3dpr",
                              save_type="none", overwrite=True)
        make_portable(path)
        stl = export(path, "stl")
        parts = assembly_parts(stl, v)
        check_oobb_through_holes(trimesh.load_mesh(stl), v)
        if "shaft_bore" in option:
            check_lock(parts, v)
        print(f"Verified {name}", flush=True)


if __name__ == "__main__":
    main()
