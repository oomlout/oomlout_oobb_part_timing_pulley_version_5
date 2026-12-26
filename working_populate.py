"""Define options first; map their details to verbose taxonomy in one final loop."""

import copy
import csv
import math
from pathlib import Path
import json
import shutil

from oomp_populate_helper import build_oomp_id, write_extras

from oobb_components import timing_pulley, timing_belt_coupler


GT2_TEETH = (16, 20, 24, 30, 36, 40, 48, 60, 72, 96, 144)
HTD5M_TEETH = (10, 20, 24, 28, 36, 48, 56)


def get_couplers():
    path = Path(__file__).parent / "source_file" / "dimension" / "flange" / "dimension.csv"
    couplers = []
    with path.open(encoding="utf-8-sig", newline="") as handle:
        for row in csv.DictReader(handle):
            coupler = {}
            for key, value in row.items():
                coupler[key] = float(value)
            couplers.append(coupler)
    return couplers



import yaml
ROOT = Path(__file__).resolve().parent


def definition(ident):
    row = yaml.safe_load((ROOT/"config/part_details"/ident/"working.yaml").read_bytes())
    if row["id"] != ident:
        raise ValueError(f"Inconsistent taxonomy in {ident}")
    return row


def entries():
    rows = []
    for path in (ROOT/"config/part_details").glob("*/working.yaml"):
        row = definition(path.parent.name)
        if row["component"] not in ("timing_pulley","timing_belt_coupler"):
            raise ValueError(f"Unknown component in {path}")
        rows.append(row)
    if not rows or len({r["order"] for r in rows}) != len(rows):
        raise ValueError("Expected a unique order for each timing part")
    return sorted(rows, key=lambda row: row["order"])


def get_belt_coupler_options(**kwargs):
    rows = kwargs["rows"] if "rows" in kwargs else entries()
    options = []
    for record in rows:
        if record["component"] != "timing_belt_coupler":
            continue
        option = record["design"]
        values = timing_belt_coupler.dimensions(**option)
        option.update(taxonomy_1="oobb", taxonomy_2="part", taxonomy_3="timing_belt_coupler",
                      taxonomy_4=option["belt_profile"], taxonomy_5=f"{option['depth']}_depth",
                      taxonomy_6=option["style"], taxonomy_7=values["screw_size"])
        option["id"] = build_oomp_id(option)
        details = {key: copy.deepcopy(value) for key, value in option.items()
                   if not key.startswith("taxonomy_") and key != "id"}
        details["oobb_name"] = "timing_belt_coupler"
        option["oobb_details"] = details
        option["assembled_dimensions"] = values
        option["description"] = f"{option['belt_profile'].upper()} open belt coupler, {option['depth']} mm belt, solid base and upright wrap posts, {len(values['screw_positions'])} {values['screw_size'].upper()} countersunk screw(s), {option['style']}"
        if option["style"] == "draw_tensioner":
            option["description"] = f"{option['belt_profile'].upper()} {option['depth']} mm belt ends, identical bodies without interlock, two side M3x{values['draw_screw_length']} draw screws and perpendicular M3 clamp screws, 8 mm adjustment travel"
        if option["id"] != record["id"]:
            raise ValueError(f"Check coupler ID {record['id']}")
        options.append(option)
    return options


def pulley_review_options():
    """One example per review size and shaft lock. Width is the OOBB diameter class."""
    options = []
    for profile, width, teeth in [("gt2", 6, (96, 144)), ("htd5m", 15, (10, 20, 28, 36, 48, 56))]:
        for count in teeth:
            options.append(dict(belt_profile=profile, number_of_teeth=count, depth=width, style="basic"))
    for bore in (5, 6):
        options.append(dict(belt_profile="gt2", number_of_teeth=96, depth=6, style="split_grub", shaft_bore=bore))
        options.append(dict(belt_profile="htd5m", number_of_teeth=36, depth=15, style="extended_hub", shaft_bore=bore))
    return options



def get_options(**kwargs):
    kwargs.setdefault("filter", "")
    rows = entries()
    flanges = {item["bore"]:item for item in get_couplers()}
    options = []
    for record in rows:
        if record["component"] != "timing_pulley":
            continue
        option = record["design"]
        if "coupler_bore" in option:
            option["coupler"] = copy.deepcopy(flanges[option["coupler_bore"]])
        option.setdefault("belt_profile", "gt2")
        values = timing_pulley.dimensions(**option)
        option["diameter"] = max(1, math.ceil((values["pitch_diameter"] - 10) / 15))
        option["taxonomy_1"] = "oobb"
        option["taxonomy_2"] = "part"
        option["taxonomy_3"] = "timing_pulley"
        option["taxonomy_4"] = f"{option['diameter']}_diameter"
        option["taxonomy_5"] = f"{option['number_of_teeth']}_number_of_teeth"
        option["taxonomy_6"] = option["style"]
        option["taxonomy_7"] = f"{option['depth']}_depth"
        if "coupler_bore" in option or "shaft_bore" in option:
            bore_name = f"{option.get('coupler_bore', option.get('shaft_bore')):g}".replace(".", "_")
            option["taxonomy_8"] = f"{bore_name}_mm_bore"
        option["taxonomy_9"] = option["belt_profile"]
        option["id"] = build_oomp_id(option)

        oobb_details = copy.deepcopy(option)
        for key in list(oobb_details):
            if key.startswith("taxonomy_") or key in ["id", "legacy_source", "coupler_source"]:
                oobb_details.pop(key)
        oobb_details["oobb_name"] = "timing_pulley"
        option["oobb_details"] = oobb_details
        option["assembled_dimensions"] = values
        profile_name = option.get("belt_profile", "gt2").upper()
        option["description"] = f"{profile_name} {option['number_of_teeth']} teeth, {option['depth']} mm belt, {option['style'].replace('_', ' ')}"

        if "shaft_bore" in option:
            option["description"] += f", {option['shaft_bore']} mm shaft"


        if option["id"] != record["id"]:
            raise ValueError(f"Check pulley ID {record['id']}")
        options.append(option)
    options.extend(get_belt_coupler_options(rows=rows))
    return [option for option in options if kwargs["filter"] in option["id"]]


def retire_coupler_options(options):
    """Remove superseded generated couplers from the live catalogue safely.

    Keep their files in ignored temporary storage rather than discarding them.
    Basic/idler/custom entries are never selected by this cleanup.
    """
    root = Path.cwd().resolve()
    active_ids = {option["id"] for option in options}
    retired = []
    for family in ["parts_source", "parts"]:
        parent = (root / family).resolve()
        for path in sorted(parent.glob("*/working.yaml")):
            with path.open(encoding="utf-8") as handle:
                import yaml
                saved = yaml.safe_load(handle)
            if not isinstance(saved, dict) or saved.get("taxonomy_3") != "timing_pulley":
                continue
            if not saved.get("style", "").startswith("mechanical_coupling") or path.parent.name in active_ids:
                continue
            source = path.parent.resolve()
            destination = (root / "temporary" / "retired_couplers" / family / source.name).resolve()
            if source.parent != parent or not source.is_relative_to(root) or not destination.is_relative_to(root):
                raise ValueError("Retired coupler path is outside the project")
            if destination.exists():
                raise FileExistsError(f"Retired coupler backup already exists: {destination}")
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.move(str(source), str(destination))
            retired.append({"source": str(source.relative_to(root)), "archive": str(destination.relative_to(root))})
    if retired:
        manifest = root / "temporary" / "retired_couplers" / "manifest.json"
        previous = json.loads(manifest.read_text(encoding="utf-8")) if manifest.exists() else []
        manifest.write_text(json.dumps(previous + retired, indent=2) + "\n", encoding="utf-8")
        print(f"Retired {len(retired)} superseded coupler folders from the active catalogue")
    return retired


def main(**kwargs):
    kwargs.setdefault("filter", "")
    options = get_options(**kwargs)
    if not options:
        raise ValueError("No timing designs matched")
    write_extras(options)
    print(f"Populated {len(options)} timing pulley and belt coupler options")
    return options


if __name__ == "__main__":
    main()
