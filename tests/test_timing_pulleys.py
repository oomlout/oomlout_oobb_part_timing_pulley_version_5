"""Catalogue contracts and real rendered geometry, including tool access."""

import copy
import math
from pathlib import Path
import shutil
import subprocess

import numpy as np
import oobb
import pytest
import trimesh
import yaml

import working
import working_populate
import working_scad
from oobb_components import load, timing_pulley


OPTIONS = [item for item in working_populate.get_options() if item["taxonomy_3"] == "timing_pulley"]
GT2_OPTIONS = [item for item in OPTIONS if item.get("belt_profile", "gt2") == "gt2"]
HTD5M_OPTIONS = [item for item in OPTIONS if item.get("belt_profile") == "htd5m"]
OPENSCAD = shutil.which("openscad.com") or shutil.which("openscad")


def test_production_size_coverage_and_hardware_keepouts():
    review = working_populate.get_options()
    assert len(review) == len({o["id"] for o in review})
    sizes = {(o["belt_profile"], o["diameter"]) for o in review if o["style"] == "basic"}
    assert {("gt2", 4), ("gt2", 6)} | {("htd5m", d) for d in range(1, 7)} <= sizes
    locks = [o for o in review if "shaft_bore" in o]
    assert {(o["style"], o["shaft_bore"]) for o in locks} == {
        (s, b) for s in ("split_grub", "extended_hub") for b in (5, 6)}
    basic_sizes = [(o["belt_profile"], o["number_of_teeth"], o["depth"]) for o in OPTIONS if o["style"] == "basic"]
    actual = {(o["belt_profile"], o["number_of_teeth"], o["depth"], o["style"], o["shaft_bore"]) for o in locks}
    assert {(p, t, d, b) for p, t, d, s, b in actual if s == "extended_hub"} == {
        (p, t, d, b) for p, t, d in basic_sizes for b in (5, 6)}
    for profile, teeth, depth in basic_sizes:
        for style in ("split_grub", "extended_hub"):
            for bore in (5, 6):
                try:
                    timing_pulley.dimensions(belt_profile=profile, number_of_teeth=teeth, depth=depth,
                                             style=style, shaft_bore=bore)
                except ValueError:
                    fits = False
                else:
                    fits = True
                assert ((profile, teeth, depth, style, bore) in actual) == fits
    for o in locks:
        v = o["assembled_dimensions"]
        assert v["shaft_diameter"] == o["shaft_bore"] + 0.25
        assert v["nut_x"] - v["nut_depth"] / 2 > v["shaft_diameter"] / 2 + v["minimum_web"]
        if o["style"] == "split_grub":
            assert v["split"] and v["allen_key_access_z"] == v["split_z"]
            for h in v["oobb_hole_positions"]:
                x, y = h["position"]
                assert x < 0 or abs(y) >= h["radius"] + v["allen_key_access_diameter"] / 2 + v["oobb_hole_minimum_web"]
        else:
            assert v["assembled_depth"] == v["belt_depth"] + 2 * v["flange_depth"] + v["hub_height"]
        assert v["root_radius"] - v["shaft_diameter"] / 2 >= v["minimum_web"]
    with pytest.raises(ValueError, match="insufficient material"):
        timing_pulley.dimensions(style="extended_hub", shaft_bore=6, number_of_teeth=16, minimum_web=1)
    with pytest.raises(ValueError):
        timing_pulley.dimensions(style="split_grub", shaft_bore=5, belt_profile="htd5m", number_of_teeth=10)


def option(style="basic", teeth=60, depth=6, bore=5):
    for candidate in OPTIONS:
        if candidate["style"] == style and candidate["number_of_teeth"] == teeth and candidate["depth"] == depth:
            if "coupler_bore" not in candidate or candidate["coupler_bore"] == bore:
                return copy.deepcopy(candidate["oobb_details"])
    raise AssertionError("Missing test option")


def material_at(mesh, x, y, z):
    # Test the watertight 3-D solid directly. Large perforated sections may
    # stitch into self-crossing planar paths, for which contour parity is wrong.
    return bool(mesh.contains([[x, y, z]])[0])


@pytest.fixture
def render(tmp_path):
    if not OPENSCAD:
        pytest.skip("OpenSCAD required for rendered mesh tests")
    count = 0

    def build(parameters, mode="3dpr", profile=False, hardware=False):
        nonlocal count
        count += 1
        path = tmp_path / f"mesh_{count}.scad"
        thing = oobb.get_default_thing(type="test_timing_pulley")
        if profile:
            thing["components"] = load("pulley_" + (profile if isinstance(profile, str) else "gt2")).action(**parameters)
        elif hardware:
            thing["components"] = timing_pulley.coupler_reference(**parameters)
        else:
            working_scad.get_timing_pulley(thing, **parameters)
        oobb.opsc_make_object(str(path), thing["components"], mode=mode, save_type="none")
        result = subprocess.run([OPENSCAD, "--backend=Manifold", "--hardwarnings", "-o", str(path.with_suffix(".stl")), str(path)], capture_output=True, text=True, timeout=120)
        output = result.stdout + result.stderr
        assert result.returncode == 0, output
        assert "WARNING:" not in output and "ERROR:" not in output, output
        mesh = trimesh.load_mesh(path.with_suffix(".stl"))
        assert mesh.is_watertight
        assert mesh.volume > 0
        return mesh

    return build


@pytest.mark.mesh
@pytest.mark.parametrize("profile,teeth,depth,bore,hub_down", [
    ("gt2", 16, 6, 6, True), ("gt2", 60, 9, 5, False), ("htd5m", 10, 15, 5, True),
])
def test_one_piece_hub_print_orientation_and_root_wall(render, profile, teeth, depth, bore, hub_down):
    from validate_catalogue import check_lock

    opts = dict(style="extended_hub", belt_profile=profile, number_of_teeth=teeth, depth=depth, shaft_bore=bore)
    values = timing_pulley.dimensions(**opts)
    mesh = render(opts)
    assert not values["split"] and not values["joining_positions"]
    assert values.get("print_hub_down", False) == hub_down
    assert len(mesh.split()) == 1
    assert mesh.bounds[:, 2] == pytest.approx([0, values["assembled_depth"]], abs=1e-5)
    bed = mesh.vertices[np.isclose(mesh.vertices[:, 2], 0)]
    assert np.linalg.norm(bed[:, :2], axis=1).max() == pytest.approx(
        max(values["flange_radius"], values["hub_radius"]), abs=1e-4)
    if hub_down:
        mesh.apply_transform(trimesh.transformations.rotation_matrix(math.pi, [1, 0, 0]))
        mesh.apply_translation([0, 0, values["top"] + values["hub_height"]])
    else:
        mesh.apply_translation([0, 0, values["bottom"]])
    check_lock([mesh], values)
    angles = np.arange(360) * math.pi / 180
    r = values["shaft_diameter"] / 2 + values["minimum_web"] - 0.01
    assert mesh.contains(np.column_stack((r*np.cos(angles), r*np.sin(angles), np.zeros(360)))).all()


def test_catalogue_size_coverage_and_verbose_taxonomy():
    assert len(OPTIONS) == 135
    assert len(GT2_OPTIONS) == 96
    assert len(HTD5M_OPTIONS) == 39
    assert len({item["id"] for item in OPTIONS}) == 135
    basic = [item for item in GT2_OPTIONS if item["style"] == "basic"]
    assert {item["number_of_teeth"] for item in basic} == {16, 20, 24, 30, 36, 40, 48, 60, 72, 96, 144}
    assert {item["depth"] for item in basic} == {6, 9}
    for item in OPTIONS:
        assert [item["taxonomy_1"], item["taxonomy_2"], item["taxonomy_3"]] == ["oobb", "part", "timing_pulley"]
        assert item["taxonomy_4"].endswith("_diameter")
        assert item["taxonomy_5"] == f"{item['number_of_teeth']}_number_of_teeth"
        assert item["taxonomy_6"] == item["style"]
        assert item["taxonomy_7"] == f"{item['depth']}_depth"
        assert item["taxonomy_9"] == item["belt_profile"]
        assert item["id"].endswith("_" + item["belt_profile"])
        assert item["oobb_details"]["belt_profile"] == item["belt_profile"]
        values = timing_pulley.dimensions(**item["oobb_details"])
        assert values["number_of_teeth"] == item["number_of_teeth"]
        for position in values["joining_positions"]:
            radius = np.linalg.norm(position)
            assert radius + oobb.gv("screw_countersunk_radius_m3", "3dpr") + values["minimum_web"] <= values["root_radius"] + 1e-8
        if "coupler" in item:
            assert item["coupler"] == next(c for c in working_populate.get_couplers() if c["bore"] == item["coupler_bore"])
        if item["style"] == "idler_bearing_606":
            assert values["bearing_depth"] == item["bearing_depth"] == 6
            assert values["bearing_outer_diameter"] == 17


def test_only_recessed_5_mm_bore_metal_couplers_are_populated():
    couplers = [item for item in GT2_OPTIONS if "coupler" in item]
    assert len(couplers) == 6
    assert {item["coupler_bore"] for item in couplers} == {5}
    assert {item["style"] for item in couplers} == {"mechanical_coupling_recessed"}
    assert {(item["number_of_teeth"], item["depth"]) for item in couplers} == {(t, d) for t in (72, 96, 144) for d in (6, 9)}
    for item in couplers:
        values = item["assembled_dimensions"]
        assert values["centre_hole_diameter"] == pytest.approx(10.4)
        assert values["coupler_bottom"] == values["bottom"] + 3
        assert values["coupler_top"] == values["bottom"] + 15
        assert values["coupler_grub_screw_from_flange"] == 5
        assert values["coupler_flange_top"] + values["coupler_grub_screw_from_flange"] == values["allen_key_access_z"]
        assert values["allen_key_access_z"] == values["bottom"] + 10
        assert values["split_z"] == values["coupler_flange_top"]
        assert values["allen_key_access_open_top"] is True
        assert values["coupler_fastener_nut_bottom"] == values["bottom"]
        assert values["shared_joining_fasteners"] is False
        assert len(values["joining_positions"]) == 4
        assert values["joining_positions"] != values["mounting_positions"]
        assert len(values["mounting_positions"]) == 4
        assert values["mounting_radius_name"] == "m3"
        assert values["coupler_mount_rotation"] == 45
        # Model the installed vertical bolt shafts as well as the empty holes:
        # no bolt may cross either straight Allen-key path from the rim.
        clearance = oobb.gv("hole_radius_m3", "3dpr") + values["allen_key_access_diameter"] / 2 + values["oobb_hole_minimum_web"]
        for x, y in values["mounting_positions"]:
            assert abs(x) == pytest.approx(abs(y))
            if x > 0:
                assert abs(y) > clearance
            if y > 0:
                assert abs(x) > clearance


def test_every_catalogue_depth_is_belt_width_with_consistent_outer_thickness():
    for item in OPTIONS:
        values = item["assembled_dimensions"]
        assert values["belt_depth"] == item["depth"] + 0.5
        assert values["belt_top"] - values["belt_bottom"] == item["depth"] + 0.5
        assert values["assembled_depth"] == item["depth"] + 2.5 + values.get("hub_height", 0)
        assert values["flange_depth"] == 1


def test_recessed_coupler_has_four_mounts_and_four_independent_clamshell_fasteners(monkeypatch):
    parameters = option("mechanical_coupling_recessed", 72)
    values = timing_pulley.dimensions(**parameters)
    calls = []
    original = oobb.oobb_easy

    def capture(**kwargs):
        if kwargs.get("shape") == "screw_countersunk":
            calls.append(copy.deepcopy(kwargs))
        return original(**kwargs)

    monkeypatch.setattr(oobb, "oobb_easy", capture)
    timing_pulley._assembled(values)
    assert len(calls) == 8
    assert {tuple(call["pos"][:2]) for call in calls} == {tuple(position) for position in values["mounting_positions"] + values["joining_positions"]}
    assert all(call["nut"] is True and call["overhang"] is True for call in calls)
    for call in calls:
        if call["pos"][0] > 0 and abs(call["pos"][1]) < 1e-6:
            assert call["pos"][2] == values["allen_key_access_z"] - values["allen_key_access_diameter"] / 2
            assert call["depth"] == call["pos"][2] - values["bottom"]
        else:
            assert call["depth"] == values["coupler_fastener_depth"]
    # Nut cavities finish below the metal flange, never within the metal.
    assert values["coupler_fastener_nut_bottom"] + oobb.gv("nut_depth_m3", "3dpr") == values["coupler_bottom"]


def test_deeper_coupler_can_share_mounting_screws_when_lower_half_has_a_roof():
    parameters = option("mechanical_coupling_recessed", 72)
    parameters["depth"] = 15
    values = timing_pulley.dimensions(**parameters)
    assert values["shared_joining_fasteners"] is True
    assert values["joining_positions"] == values["mounting_positions"]


def test_retirement_removes_only_obsolete_couplers_from_live_folders(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    live = next(item for item in OPTIONS if "coupler" in item)
    for family in ["parts", "parts_source"]:
        for name, settings in [
            (live["id"], live),
            ("obsolete_8_mm_coupler", {"taxonomy_3": "timing_pulley", "style": "mechanical_coupling_recessed", "coupler_bore": 8}),
            ("obsolete_underneath_5_mm_coupler", {"taxonomy_3": "timing_pulley", "style": "mechanical_coupling_underneath", "coupler_bore": 5}),
            ("custom_basic_pulley", {"taxonomy_3": "timing_pulley", "style": "basic"}),
        ]:
            folder = Path(family) / name
            folder.mkdir(parents=True)
            (folder / "working.yaml").write_text(yaml.safe_dump(settings), encoding="utf-8")
    retired = working_populate.retire_coupler_options(OPTIONS)
    assert len(retired) == 4
    for family in ["parts", "parts_source"]:
        assert (Path(family) / live["id"] / "working.yaml").exists()
        assert (Path(family) / "custom_basic_pulley" / "working.yaml").exists()
        assert not (Path(family) / "obsolete_8_mm_coupler").exists()
        assert (Path("temporary/retired_couplers") / family / "obsolete_8_mm_coupler/working.yaml").exists()
    assert working_populate.retire_coupler_options(OPTIONS) == []


@pytest.mark.parametrize("details", [
    {"number_of_teeth": 16.5}, {"number_of_teeth": True}, {"depth": float("nan")},
    {"depth": 0}, {"style": "typo"}, {"layout": "typo"},
    {"number_of_teeth": 24, "style": "idler_bearing_606"},
    {"style": "mechanical_coupling_recessed"}, {"bearing_radial_clearance": -1},
    {"additional_tooth_depth": 0.5}, {"shaft_diameter": 100},
])
def test_bad_geometry_is_rejected(details):
    with pytest.raises(ValueError):
        timing_pulley.dimensions(**details)


@pytest.mark.parametrize("profile", ["gt2", "htd5m"])
def test_profile_fit_keywords_survive_dispatch(profile):
    primitive = load("pulley_" + profile)
    geometry = primitive.action(number_of_teeth=24, depth=9, additional_tooth_width=0.35, additional_tooth_depth=0.1)
    assert geometry[0]["additional_tooth_width"] == 0.35
    assert geometry[0]["additional_tooth_depth"] == 0.1
    for teeth in [True, 7, 20.2, float("inf")]:
        with pytest.raises(ValueError):
            primitive.action(number_of_teeth=teeth)


def test_oobb_holes_cover_available_centred_lattice_without_hardware_collisions():
    for item in OPTIONS:
        values = timing_pulley.dimensions(**item["oobb_details"])
        assert item["oobb_details"]["oobb_holes"] is True
        expected_rotation = 0 if item["style"] == "mechanical_coupling_recessed" else 45
        assert item["oobb_details"]["joining_rotation"] == expected_rotation
        if values["shared_joining_fasteners"]:
            expected_rotation = values["coupler_mount_rotation"]
        assert values["joining_rotation"] == expected_rotation
        for x, y in values["joining_positions"]:
            if expected_rotation == 0:
                assert min(abs(x), abs(y)) == pytest.approx(0)
            else:
                assert abs(x) == pytest.approx(abs(y))
        locations = set()
        for hole in values["oobb_hole_positions"]:
            x, y = hole["position"]
            assert x / 7.5 == round(x / 7.5)
            assert y / 7.5 == round(y / 7.5)
            on_major_grid = x % 15 == 0 and y % 15 == 0
            expected_name = hole["radius_name"]
            assert expected_name in (["m6", "m3"] if on_major_grid else ["m3"])
            assert (x, y) not in locations
            locations.add((x, y))
            radius = max(oobb.gv("hole_radius_" + expected_name, mode) for mode in ["3dpr", "true", "laser"])
            web = values["oobb_hole_minimum_web"]
            assert math.hypot(x, y) + radius + web <= values["root_radius"]
            centre_radius = values["centre_keepout"]
            if values["style"].startswith("mechanical_coupling"):
                centre_radius = max(centre_radius, values["coupler"]["diameter_baseplate"] / 2)
            assert math.hypot(x, y) - radius - web >= centre_radius
            for joining in values["joining_positions"]:
                assert math.dist([x, y], joining) >= radius + values["joining_head_radius"] + web
            for mount in values["mounting_positions"]:
                assert math.dist([x, y], mount) >= radius + values["mounting_head_radius"] + web
            if on_major_grid and expected_name == "m3":
                # A fallback is justified only if the larger M6 cannot fit.
                m6 = max(oobb.gv("hole_radius_m6", mode) for mode in ["3dpr", "true", "laser"])
                assert (
                    math.hypot(x, y) + m6 + web > values["root_radius"]
                    or math.hypot(x, y) - m6 - web < centre_radius
                    or any(math.dist([x, y], p) < m6 + values["joining_head_radius"] + web for p in values["joining_positions"])
                    or any(math.dist([x, y], p) < m6 + values["mounting_head_radius"] + web for p in values["mounting_positions"])
                )
            if values["allen_key_access_diameter"] and expected_name != "m6":
                clearance = radius + values["allen_key_access_diameter"] / 2 + web
                assert not (x >= 0 and abs(y) < clearance)
        # Every lattice point in the root circle is either a real hole or has
        # a recorded physical exclusion. The centre remains the original bore.
        excluded = {tuple(hole["position"]) for hole in values["oobb_holes_excluded"]}
        assert not locations & excluded
        extent = math.floor(values["root_radius"] / 7.5)
        for i in range(-extent, extent + 1):
            for j in range(-extent, extent + 1):
                point = (i * 7.5, j * 7.5)
                if point != (0, 0) and math.hypot(*point) <= values["root_radius"]:
                    assert point in locations | excluded


@pytest.mark.parametrize("teeth,m3,m6", [(16, 0, 0), (30, 0, 0), (36, 4, 0), (40, 4, 0), (48, 4, 0), (60, 8, 0), (72, 12, 4), (144, 76, 20)])
def test_basic_pattern_counts(teeth, m3, m6):
    values = timing_pulley.dimensions(**option(teeth=teeth))
    assert sum(hole["radius_name"] == "m3" for hole in values["oobb_hole_positions"]) == m3
    assert sum(hole["radius_name"] == "m6" for hole in values["oobb_hole_positions"]) == m6


@pytest.mark.parametrize("style", ["basic", "idler_bearing_606"])
@pytest.mark.parametrize("depth", [6, 9])
def test_60_tooth_adds_four_axial_m3_holes_with_over_one_mm_root_wall(style, depth):
    values = timing_pulley.dimensions(**option(style, 60, depth))
    holes = {tuple(h["position"]): h for h in values["oobb_hole_positions"]}
    for point in [(-15, 0), (15, 0), (0, -15), (0, 15)]:
        assert holes[point]["radius_name"] == "m3"
        assert values["root_radius"] - 15 - holes[point]["radius"] > 1


def test_fallback_respects_custom_web_and_m3_key_access():
    values = timing_pulley.dimensions(number_of_teeth=60, oobb_hole_minimum_web=1.2)
    assert not any(h["position"] == [15, 0] for h in values["oobb_hole_positions"])
    parameters = option("mechanical_coupling_recessed", 72)
    parameters.update(number_of_teeth=60, depth=15)
    values = timing_pulley.dimensions(**parameters)
    holes = {tuple(h["position"]): h["radius_name"] for h in values["oobb_hole_positions"]}
    assert holes[(-15, 0)] == holes[(0, -15)] == holes[(0, 15)] == "m3"
    assert (15, 0) not in holes  # M3 cannot inherit M6's keyway exception.


@pytest.mark.mesh
@pytest.mark.parametrize("style", ["basic", "idler_bearing_606"])
@pytest.mark.parametrize("depth", [6, 9])
def test_new_60_tooth_holes_are_open_and_enclosed_in_both_printed_halves(render, style, depth):
    from validate_catalogue import check_oobb_through_holes

    parameters = option(style, 60, depth)
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    assert len(mesh.split()) == 2
    check_oobb_through_holes(mesh, values)
    # Probe across the actual M3 diameter and the surrounding wall, not only
    # the empty centre, at both faces and inside each half.
    for shift, height in [(0, values["lower_half_depth"]), (values["print_spacing"], values["upper_half_depth"])]:
        for z in [0.15, height / 2, height - 0.15]:
            for x, y in [(-15, 0), (15, 0), (0, -15), (0, 15)]:
                for angle in range(0, 360, 45):
                    dx, dy = math.cos(math.radians(angle)), math.sin(math.radians(angle))
                    assert not material_at(mesh, shift + x + 1.7 * dx, y + 1.7 * dy, z)
                    assert material_at(mesh, shift + x + 2.0 * dx, y + 2.0 * dy, z)


def test_grid_can_be_disabled_and_invalid_pattern_settings_are_rejected():
    parameters = option(teeth=72)
    parameters["oobb_holes"] = False
    assert timing_pulley.dimensions(**parameters)["oobb_hole_positions"] == []
    for invalid in [{"oobb_holes": "yes"}, {"joining_rotation": 0}, {"joining_rotation": float("nan")}, {"oobb_hole_minimum_web": -1}]:
        with pytest.raises(ValueError):
            timing_pulley.dimensions(**invalid)


def test_pipeline_round_trip(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    paths = working.main(filter="60_number_of_teeth_basic_6_depth", modes=["3dpr", "true"])
    assert len(list(Path("parts_source").glob("*/working.yaml"))) == 144
    assert len(list(Path("parts").glob("*/working.yaml"))) == 144
    assert len(paths) == 2
    for filename in paths:
        path = Path(filename)
        assert "use <pulley_gt2.scad>" in path.read_text()
        assert (path.parent / "pulley_gt2.scad").is_file()
        saved = yaml.safe_load((path.parent / "working.yaml").read_text())
        assert saved["oobb_details"]["style"] == "basic"
    stale_folder = Path("parts") / next(item["id"] for item in OPTIONS if item["style"] == "mechanical_coupling_recessed" and item["number_of_teeth"] == 72 and item["depth"] == 6)
    for extension in ["scad", "stl", "png"]:
        (stale_folder / f"coupler_spacers.{extension}").write_text("obsolete spacer")
    paths = working.main(filter="72_number_of_teeth_mechanical_coupling_recessed_6_depth_5_mm_bore", modes=["3dpr", "true"])
    assert len(paths) == 3
    assert not list(Path("parts").rglob("coupler_spacers.*"))
    metal_assembly = next(Path(path) for path in paths if Path(path).name == "assembly_with_coupler.scad")
    assert "Silver" in metal_assembly.read_text()
    assert "Silver" not in (metal_assembly.parent / "3dpr.scad").read_text()
    assert "Silver" not in (metal_assembly.parent / "true.scad").read_text()


@pytest.mark.mesh
@pytest.mark.parametrize("teeth", [16, 20, 24, 30, 36, 40, 48, 60, 72, 144])
def test_every_legacy_size_has_connected_print_parts(render, teeth):
    parameters = option(teeth=teeth)
    mesh = render(parameters)
    expected = 2 if teeth >= 40 else 1
    assert len(mesh.split()) == expected
    assert mesh.bounds[0, 2] == pytest.approx(0, abs=1e-5)
    assert not material_at(mesh, 0, 0, 1)


@pytest.mark.mesh
@pytest.mark.parametrize("style,teeth,bore", [
    ("idler_bearing_606", 60, 5),
    ("mechanical_coupling_recessed", 72, 5),
    ("mechanical_coupling_recessed", 144, 5),
])
@pytest.mark.parametrize("depth", [6, 9])
def test_style_prints_as_two_watertight_halves(render, style, teeth, bore, depth):
    parameters = option(style, teeth, depth, bore)
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    assert len(mesh.split()) == 2
    assert mesh.bounds[0, 2] == pytest.approx(0, abs=1e-5)
    assert mesh.bounds[1, 2] == pytest.approx(max(values["lower_half_depth"], values["upper_half_depth"]), abs=1e-5)
    halves = sorted(mesh.split(), key=lambda half: half.centroid[0])
    assert halves[1].bounds[0, 0] - halves[0].bounds[1, 0] >= 9.99


@pytest.mark.mesh
def test_bearing_pocket_and_retaining_lips(render):
    parameters = option("idler_bearing_606")
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    assert not material_at(mesh, 8, 0, 0.5)
    assert material_at(mesh, 9.2, 0, 0.5)
    assert material_at(mesh, 7, 0, values["top"] - 0.2)
    assert material_at(mesh, 7, 0, values["bottom"] + 0.2)
    assert not material_at(mesh, 5.5, 0, values["top"] - 0.2)


@pytest.mark.mesh
@pytest.mark.parametrize("teeth", [72, 144])
@pytest.mark.parametrize("depth", [6, 9])
def test_coupler_has_one_cylindrical_grub_clearance_and_crossing_m6_holes(render, teeth, depth):
    parameters = option("mechanical_coupling_recessed", teeth, depth)
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    for z in [values["bottom"] + 0.15, -0.25, 0.25, values["top"] - 0.15]:
        assert not material_at(mesh, -5.1, 0, z)
    access_z = values["allen_key_access_z"]
    access_radius = values["allen_key_access_diameter"] / 2
    slot_bottom = access_z - access_radius
    # Probe clear of the vertical grid holes and the flange pocket.
    for radius in [values["root_radius"] - 0.25]:
        for z in [slot_bottom + 0.4, values["top"] - 0.1]:
            half_width = math.sqrt(access_radius ** 2 - (z - access_z) ** 2)
            assert not material_at(mesh, radius, half_width - 0.15, z)
            assert material_at(mesh, radius, half_width + 0.15, z)
            assert material_at(mesh, 0, radius, z)  # No second keyway.
        # A box would remove this corner outside the circular envelope.
        assert material_at(mesh, radius, access_radius - 0.1, slot_bottom + 0.1)
        assert material_at(mesh, radius, 0, slot_bottom - 0.1)
    holes = {tuple(hole["position"]): hole["radius_name"] for hole in values["oobb_hole_positions"]}
    # Joining screws now own the innermost axial grid positions; on the
    # larger pulley the next M6 hole still passes through the keyway.
    assert (15, 0) not in holes
    if teeth == 144:
        assert holes[(30, 0)] == "m6"
        for z in [values["bottom"] + 0.1, 0, values["top"] - 0.1]:
            assert not material_at(mesh, 30, 0, z)
    # The joining screw head sits below the slot floor; its access well is
    # open through the top, so an installed flush head cannot block the key.
    join_x = max(x for x, y in values["joining_positions"])
    for z in [slot_bottom + 0.1, values["top"] - 0.1]:
        assert not material_at(mesh, join_x, 0, z)
    for x, y in values["mounting_positions"]:
        assert not material_at(mesh, x, y, -2)
        assert not material_at(mesh, x, y, 2)


@pytest.mark.mesh
@pytest.mark.parametrize("depth", [6, 9])
def test_coupler_body_has_the_same_envelope_as_the_basic_pulley(render, depth):
    parameters = option("mechanical_coupling_recessed", 72, depth)
    parameters["layout"] = "assembled"
    basic = option("basic", 72, depth)
    basic["layout"] = "assembled"
    mesh = render(parameters)
    basic_mesh = render(basic)
    values = timing_pulley.dimensions(**parameters)
    assert mesh.bounds == pytest.approx(basic_mesh.bounds, abs=1e-5)
    assert values["belt_center"] == 0
    assert values["bottom"] == -values["top"]
    assert values["assembled_depth"] == depth + 2.5


@pytest.mark.mesh
@pytest.mark.parametrize("depth", [6, 9])
def test_actual_metal_reference_fits_recess_without_intersecting_the_pulley(render, tmp_path, depth):
    parameters = option("mechanical_coupling_recessed", 72, depth)
    parameters["layout"] = "assembled"
    plastic = render(parameters)
    metal = render(parameters, hardware=True)
    values = timing_pulley.dimensions(**parameters)
    assert metal.bounds[0, 2] == pytest.approx(values["bottom"] + 3)
    assert metal.bounds[1, 2] == pytest.approx(values["bottom"] + 15)
    assert metal.bounds[0, 2] > plastic.bounds[0, 2]
    assert metal.bounds[1, 2] > values["top"]
    assert values["coupler_flange_top"] == values["bottom"] + 5
    assert values["coupler_flange_top"] + values["coupler"]["height_cylindrical"] / 2 == values["allen_key_access_z"]
    plastic.export(tmp_path / "plastic.stl")
    metal.export(tmp_path / "metal.stl")
    source = tmp_path / "interference.scad"
    source.write_text('intersection() { import("plastic.stl"); import("metal.stl"); }', encoding="utf-8")
    result = subprocess.run([OPENSCAD, "--backend=Manifold", "-o", str(tmp_path / "interference.stl"), str(source)], capture_output=True, text=True, timeout=120)
    output = result.stdout + result.stderr
    assert "ERROR:" not in output and "WARNING:" not in output, output
    # Flush seating deliberately shares a plane. Manifold can export that
    # contact as a zero-thickness surface instead of an empty intersection.
    intersection = tmp_path / "interference.stl"
    if intersection.exists():
        contact = trimesh.load_mesh(intersection)
        assert contact.bounds[:, 2] == pytest.approx([values["coupler_flange_top"]] * 2, abs=1e-6)
        # The mass centre of an intentionally flat contact has zero-volume
        # division; only its volume is relevant here.
        with np.errstate(divide="ignore", invalid="ignore"):
            assert abs(contact.volume) < 1e-8
    else:
        assert "top level object is empty" in output.lower(), output


@pytest.mark.mesh
@pytest.mark.parametrize("teeth", [72, 144])
@pytest.mark.parametrize("depth,split_z", [(6, 0.75), (9, -0.75)])
def test_recessed_coupler_split_matches_flange_seat_and_both_halves_rest_on_bed(render, teeth, depth, split_z):
    parameters = option("mechanical_coupling_recessed", teeth, depth)
    values = timing_pulley.dimensions(**parameters)
    assert values["coupler_flange_top"] == values["bottom"] + 5
    assert values["coupler_flange_recess_depth"] == 5
    assert values["split_z"] == split_z == values["coupler_flange_top"]
    mesh = render(parameters)
    halves = sorted(mesh.split(), key=lambda half: half.centroid[0])
    for half, height in zip(halves, [values["lower_half_depth"], values["upper_half_depth"]]):
        assert half.bounds[:, 2] == pytest.approx([0, height], abs=1e-5)
        x = values["root_radius"] - 0.25 + (values["print_spacing"] if half is halves[1] else 0)
        assert material_at(half, x, 0, 0.25)
    # The whole annular flange seat starts on the upper half's print bed;
    # the lower half remains open through the flange recess up to the seam.
    seat_radius = (values["shaft_diameter"] / 2 + values["coupler"]["diameter_baseplate"] / 2) / 2
    assert not material_at(halves[0], -seat_radius, 0, 0.15)
    assert material_at(halves[1], values["print_spacing"] - seat_radius, 0, 0.15)


@pytest.mark.mesh
def test_thicker_coupler_keeps_one_round_access_when_roof_has_enough_material(render):
    parameters = option("mechanical_coupling_recessed", 72)
    parameters.update(depth=15, layout="assembled")
    values = timing_pulley.dimensions(**parameters)
    assert values["split_z"] == 0
    assert values["allen_key_access_open_top"] is False
    mesh = render(parameters)
    z = values["allen_key_access_z"]
    assert not material_at(mesh, 19, 0, z)
    assert material_at(mesh, 0, 19, z)
    assert material_at(mesh, 19, 0, z + 2.25)


@pytest.mark.mesh
@pytest.mark.parametrize("depth", [6, 9])
def test_recessed_flange_preserves_countersunk_seats(render, depth):
    parameters = option("mechanical_coupling_recessed", 72, depth)
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    # Between the shaft and head radii: clear near the top, solid below the cone.
    for x, y in values["mounting_positions"]:
        assert not material_at(mesh, x + 2.7, y, values["top"] - 0.1)
        assert material_at(mesh, x + 2.7, y, values["top"] - 2.1)


@pytest.mark.mesh
@pytest.mark.parametrize("depth", [6, 9])
def test_each_half_has_material_around_its_clamshell_fasteners(render, depth):
    parameters = option("mechanical_coupling_recessed", 72, depth)
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    for x, y in values["joining_positions"]:
        # These fasteners must pass through real plastic in both halves,
        # rather than disappearing into the flange pocket in the lower half.
        for z in [-0.5, 0.5]:
            assert not material_at(mesh, x, y, z)
            assert material_at(mesh, x + 2.5, y, z)


@pytest.mark.mesh
@pytest.mark.parametrize("teeth", [72, 144])
@pytest.mark.parametrize("depth", [6, 9])
def test_axial_coupler_joins_restore_eight_m3_grid_holes(render, teeth, depth):
    parameters = option("mechanical_coupling_recessed", teeth, depth)
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    old = timing_pulley.dimensions(**dict(parameters, joining_rotation=45))
    m3 = {tuple(h["position"]) for h in values["oobb_hole_positions"] if h["radius_name"] == "m3"}
    old_m3 = {tuple(h["position"]) for h in old["oobb_hole_positions"] if h["radius_name"] == "m3"}
    restored = {(sx * x, sy * y) for x, y in [(15, 7.5), (7.5, 15)] for sx in [-1, 1] for sy in [-1, 1]}
    assert restored == m3 - old_m3
    assert old_m3 <= m3
    mesh = render(parameters)
    for x, y in restored:
        for z in [values["bottom"] + 0.1, -0.5, 0.5, values["top"] - 0.1]:
            assert not material_at(mesh, x, y, z)
    join_x = max(x for x, y in values["joining_positions"])
    floor = values["allen_key_access_z"] - values["allen_key_access_diameter"] / 2
    assert not material_at(mesh, join_x + 2.7, 0, floor - 0.1)
    assert material_at(mesh, join_x + 2.7, 0, floor - 2.1)


@pytest.mark.mesh
@pytest.mark.parametrize("style,teeth", [("basic", 36), ("idler_bearing_606", 60), ("mechanical_coupling_recessed", 72)])
@pytest.mark.parametrize("depth", [6, 9])
def test_rendered_flange_spacing_fits_the_nominal_belt_width(render, style, teeth, depth):
    parameters = option(style, teeth, depth)
    parameters["layout"] = "assembled"
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    radius = values["outside_radius"] + 0.5
    x = -radius / np.sqrt(2)
    y = -radius / np.sqrt(2)
    assert not material_at(mesh, x, y, depth / 2 + 0.1)
    assert not material_at(mesh, x, y, -depth / 2 - 0.1)
    assert material_at(mesh, x, y, values["belt_top"] + 0.5)
    assert material_at(mesh, x, y, values["belt_bottom"] - 0.5)


@pytest.mark.mesh
def test_mode_dimensions_and_whole_part_transform(render):
    parameters = option()
    parameters["layout"] = "assembled"
    parameters["pos"] = [13, -7, 20]
    parameters["rot"] = [0, 0, 30]
    mesh = render(parameters, "true")
    values = timing_pulley.dimensions(**parameters)
    assert mesh.bounds[0, 2] == pytest.approx(20 + values["bottom"], abs=1e-5)
    assert mesh.bounds[1, 2] == pytest.approx(20 + values["top"], abs=1e-5)
    assert len(mesh.split()) == 1


@pytest.mark.mesh
@pytest.mark.parametrize("teeth", [16, 60, 144])
@pytest.mark.parametrize("profile,pitch,offset", [("gt2", 2, 0.254), ("htd5m", 5, 0.5715)])
def test_actual_tooth_count_diameter_and_solid_core(render, teeth, profile, pitch, offset):
    mesh = render({"number_of_teeth": teeth, "depth": 6}, profile=profile)
    assert material_at(mesh, 0, 0, 3)  # No hidden 0.2 mm bore.
    outside_radius = teeth * pitch / (2 * np.pi) - offset
    radius = outside_radius - 0.35
    angles = np.linspace(0, 2 * np.pi, teeth * 100, endpoint=False)
    x = radius * np.cos(angles)
    y = radius * np.sin(angles)
    inside = np.zeros(len(angles), dtype=bool)
    section = mesh.section(plane_origin=[0, 0, 3], plane_normal=[0, 0, 1])
    for contour in section.discrete:
        for start, end in zip(contour[:-1], contour[1:]):
            if abs(end[1] - start[1]) < 1e-12:
                continue
            crosses = (start[1] > y) != (end[1] > y)
            edge_x = start[0] + (y - start[1]) * (end[0] - start[0]) / (end[1] - start[1])
            inside ^= crosses & (edge_x > x)
    assert np.count_nonzero(inside & ~np.roll(inside, 1)) == teeth
    radial_vertices = np.linalg.norm(mesh.vertices[:, :2], axis=1)
    assert radial_vertices.max() == pytest.approx(outside_radius, abs=2e-5)


@pytest.mark.mesh
@pytest.mark.parametrize("profile", ["gt2", "htd5m"])
def test_fit_allowances_change_real_tooth_geometry(render, profile):
    nominal = render({"number_of_teeth": 24, "depth": 6, "additional_tooth_width": 0, "additional_tooth_depth": 0}, profile=profile)
    wider = render({"number_of_teeth": 24, "depth": 6, "additional_tooth_width": 0.35, "additional_tooth_depth": 0.1}, profile=profile)
    assert wider.volume < nominal.volume
    assert wider.bounds[:, 2] == pytest.approx([0, 6])


@pytest.mark.mesh
@pytest.mark.parametrize("mode", ["3dpr", "true"])
def test_m3_and_m6_holes_are_real_through_holes_with_mode_aware_radii(render, mode):
    parameters = option(teeth=72)
    parameters["layout"] = "assembled"
    mesh = render(parameters, mode)
    values = timing_pulley.dimensions(**parameters)
    for x, y, name in [(7.5, 0, "m3"), (15, 0, "m6")]:
        radius = oobb.gv("hole_radius_" + name, mode)
        for z in [values["bottom"] + 0.15, -0.25, 0.25, values["top"] - 0.15]:
            assert not material_at(mesh, x, y, z)
        assert not material_at(mesh, x + radius - 0.15, y, 0.5)
        assert material_at(mesh, x + radius + 0.15, y, 0.5)
    for x, y in values["joining_positions"]:
        assert not material_at(mesh, x, y, 0.5)
        # A web separates the nearest axis hole from each diagonal join.
        closest = min(values["oobb_hole_positions"], key=lambda hole: math.dist([x, y], hole["position"]))
        direction = np.array(closest["position"]) - [x, y]
        distance = np.linalg.norm(direction)
        direction /= distance
        edge = np.array(closest["position"]) - direction * (closest["radius"] + 0.15)
        assert material_at(mesh, edge[0], edge[1], 0.5)


@pytest.mark.mesh
def test_print_pairs_keep_the_same_grid_after_flipping_the_lower_half(render):
    parameters = option(teeth=72)
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    for hole in values["oobb_hole_positions"]:
        x, y = hole["position"]
        assert not material_at(mesh, x, -y, 1)
        assert not material_at(mesh, values["print_spacing"] + x, y, 1)


@pytest.mark.mesh
def test_catalogue_validator_rejects_a_mesh_with_missing_grid_holes(render):
    from validate_catalogue import check_oobb_through_holes

    parameters = option(teeth=72)
    declared_dimensions = timing_pulley.dimensions(**parameters)
    parameters["oobb_holes"] = False
    mesh = render(parameters)
    with pytest.raises(RuntimeError, match="Blocked OOBB grid holes"):
        check_oobb_through_holes(mesh, declared_dimensions)


def test_htd5m_profiles_and_future_sizes():
    for style, teeth in {
        "basic": {10, 20, 24, 28, 36, 48, 56},
        "idler_bearing_606": {28, 36, 48, 56},
        "mechanical_coupling_recessed": {20, 24, 28, 36, 48, 56},
        "split_grub": {28, 36, 48, 56},
        "extended_hub": {10, 20, 24, 28, 36, 48, 56},
    }.items():
        assert {o["number_of_teeth"] for o in HTD5M_OPTIONS if o["style"] == style} == teeth
    for item in HTD5M_OPTIONS:
        assert item["depth"] == 15
        assert item["id"].endswith("_htd5m")
        assert item["description"].startswith("HTD5M ")
        values = item["assembled_dimensions"]
        assert values["pitch_diameter"] == pytest.approx(item["number_of_teeth"] * 5 / math.pi)
        assert values["outside_radius"] == pytest.approx(values["pitch_diameter"] / 2 - 0.5715)
        assert values["belt_depth"] == 15.5
        assert values["assembled_depth"] == 17.5 + values.get("hub_height", 0)
    # Neither width nor tooth count depends on the initial populated examples.
    values = timing_pulley.dimensions(belt_profile="htd5m", number_of_teeth=48, depth=25)
    assert values["belt_depth"] == 25.5
    assert values["pitch_diameter"] == pytest.approx(240 / math.pi)
    assert timing_pulley.dimensions(belt_profile="htd5m", number_of_teeth=16)["split"] is False
    for invalid in ["htd3m", "GT2", None, {}, []]:
        with pytest.raises(ValueError, match="belt profile"):
            timing_pulley.dimensions(belt_profile=invalid)


def test_htd5m_portable_pipeline(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    paths = working.main(filter="htd5m", modes=["3dpr", "true"])
    assert len(paths) == 90  # 39 pulley pairs, six metal references and three buckle pairs.
    for filename in paths:
        path = Path(filename)
        contents = path.read_text()
        if "timing_belt_coupler" not in str(path):
            assert "use <pulley_htd5m.scad>;" in contents
            assert (path.parent / "pulley_htd5m.scad").is_file()
        assert "pulley_gt2" not in contents
        saved = yaml.safe_load((path.parent / "working.yaml").read_text())
        assert saved["oobb_details"]["belt_profile"] == "htd5m"


@pytest.mark.mesh
@pytest.mark.parametrize("item", HTD5M_OPTIONS, ids=lambda item: item["id"])
def test_htd5m_prints_and_assembled_belt_channel(render, item):
    from validate_catalogue import check_oobb_through_holes

    parameters = copy.deepcopy(item["oobb_details"])
    values = timing_pulley.dimensions(**parameters)
    mesh = render(parameters)
    assert len(mesh.split()) == (2 if values["split"] else 1)
    height = values["upper_half_depth"] if values["split"] else values["assembled_depth"]
    assert mesh.bounds[:, 2] == pytest.approx([0, height], abs=1e-5)
    check_oobb_through_holes(mesh, values)
    parameters["layout"] = "assembled"
    assembled = render(parameters, "true")
    assert len(assembled.split()) == 1
    assert assembled.bounds[:, 2] == pytest.approx([-8.75, 8.75 + values.get("hub_height", 0)], abs=1e-5)
    radius = values["outside_radius"] + 0.5
    x = y = -radius / math.sqrt(2)
    for z in [-7.6, 0, 7.6]:
        assert not material_at(assembled, x, y, z)
    for z in [-8.25, 8.25]:
        assert material_at(assembled, x, y, z)
    if item["style"] == "idler_bearing_606":
        assert not material_at(assembled, -8, 0, 0)
        assert material_at(assembled, -8, 0, 4)
    if item["style"] == "mechanical_coupling_recessed":
        assert values["shared_joining_fasteners"]
        assert not values["allen_key_access_open_top"]
        x = values["root_radius"] - 0.25
        assert not material_at(assembled, x, 0, values["allen_key_access_z"])
        assert material_at(assembled, x, 0, values["allen_key_access_z"] + 2.25)
