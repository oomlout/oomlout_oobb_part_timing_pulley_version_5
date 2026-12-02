"""Exercise the actual populate/OOMP/draw route and the resulting solids."""

import copy
from pathlib import Path

import oobb
import numpy as np
import pytest
import trimesh
import yaml

import scad_help
import working
import working_scad
from oobb_components import timing_belt_coupler as buckle
from working_oomp_populate import get_belt_coupler_options, get_options


ALL_OPTIONS = get_belt_coupler_options()
OPTIONS = [o for o in ALL_OPTIONS if o["style"] != "draw_tensioner"]


def test_profiles_widths_and_future_profile():
    assert {(o["belt_profile"], o["depth"]) for o in OPTIONS} == {("gt2", 6), ("gt2", 9), ("htd5m", 15)}
    all_options = get_options()
    assert len(all_options) == len({o["id"] for o in all_options}) == 144
    assert buckle.dimensions(belt_profile="htd5", depth=25)["channel_width"] == 25.6
    custom = buckle.dimensions(belt_profile="future3m", depth=12,
                              belt_dimensions={"pitch": 3, "belt_thickness": 2.4, "tooth_height": 1.1, "bend_radius": 3})
    assert custom["clamp_length"] == 15
    assert custom["stack_height"] == pytest.approx(3.7)
    assert buckle.dimensions(belt_dimensions={"belt_thickness": 1.38})["stack_height"] == pytest.approx(2)
    # Closing travel remains configurable.
    assert buckle.dimensions(compression_gap=1)["compression_gap"] == 1


@pytest.mark.parametrize("parameters", [
    {"belt_profile": "unknown"}, {"belt_profile": []}, {"belt_dimensions": []},
    {"tooth_height": 2}, {"compression_gap": 3}, {"compression_gap": 0},
    {"depth": -1}, {"overlap_teeth": 3.5}, {"overlap_teeth": 2},
    {"pitch": float("nan")}, {"screw_size": "m2"},
    {"central_web": 1}, {"base_thickness": 1}, {"slide_clearance": 2}, {"style": "unknown"}, {"channel_depth": 2},
])
def test_rejects_unusable_dimensions(parameters):
    with pytest.raises(ValueError):
        buckle.dimensions(**parameters)


def test_uses_oobb_countersunk_screw_with_matching_nut(monkeypatch):
    calls = []
    original = oobb.oobb_easy

    def capture(**kwargs):
        if kwargs.get("shape") == "screw_countersunk":
            calls.append(copy.deepcopy(kwargs))
        return original(**kwargs)

    monkeypatch.setattr(oobb, "oobb_easy", capture)
    thing = oobb.get_default_thing(type="test_buckle")
    working_scad.get_timing_belt_coupler(thing, belt_profile="htd5m", depth=15)
    assert len(calls) == 2  # One shared assembly cut, isolated per mode.
    assert all(c["radius_name"] == "m4" and c["nut"] and c["type"] == "negative" and c["overhang"] is True for c in calls)


def test_full_buckle_pipeline(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    paths = working.main(filter="timing_belt_coupler", modes=["3dpr", "true"])
    assert len(paths) == 18
    for filename in paths:
        path = Path(filename)
        saved = yaml.safe_load((path.parent / "working.yaml").read_text())
        assert saved["oobb_details"]["oobb_name"] == "timing_belt_coupler"
        assert saved["taxonomy_3"] == "timing_belt_coupler"
        assert (Path("parts_source") / path.parent.name / "working.yaml").is_file()
        assert "pulley_gt2" not in path.read_text()


@pytest.mark.mesh
@pytest.mark.parametrize("option", OPTIONS, ids=lambda o: o["id"])
def test_bed_faces_opposed_entries_windows_and_fastener(tmp_path, option):
    v = option["assembled_dimensions"]
    meshes = {}
    for mode, layout in [("3dpr", "print"), ("true", "assembled")]:
        path = tmp_path / f"{mode}.scad"
        thing = oobb.get_default_thing(type="test_buckle")
        working_scad.get_timing_belt_coupler(thing, **dict(option["oobb_details"], layout=layout))
        oobb.opsc_make_object(str(path), thing["components"], mode=mode, save_type="none")
        mesh = trimesh.load_mesh(scad_help.export(path, "stl"))
        assert mesh.is_watertight and mesh.volume > 0
        assert len(mesh.split()) == v["piece_count"]
        meshes[mode] = mesh
    for cheek in meshes["3dpr"].split():
        assert cheek.bounds[0,2] == pytest.approx(0,abs=1e-5)
    mesh=meshes["true"]
    z=v["screw_z"]
    # The round pocket, taper and narrow straight throats are clear through Z.
    for sign in [-1,1]:
        for h in [v["base_thickness"]+1,z,v["assembled_depth"]-0.1]:
            assert not mesh.contains([[sign*v["loop_centre"],v["loop_radius"]*.8,h]])[0]
            for x in np.linspace(v["transition_x"]+1,v["body_length"]/2-.1,9):
                assert not mesh.contains([[sign*x,v["stack_height"]/2-.1,h]])[0]
                assert mesh.contains([[sign*x,v["stack_height"]/2+.2,h]])[0]
    # Continuous floor under the belt chambers and fixed upright wrap posts.
    xs=np.linspace(-v["body_length"]/2+.2,v["body_length"]/2-.2,31)
    assert mesh.contains([[x,0,v["base_thickness"]/2] for x in xs]).all()
    for sign in [-1,1]:
        assert mesh.contains([[sign*v["loop_centre"],0,z]])[0]
        assert not mesh.contains([[sign*v["loop_centre"],v["post_radius"]+.1,z]])[0]
    # Recessed route is present in the base with a solid floor below it.
    for sign in [-1,1]:
        x=sign*v["loop_centre"]
        y=(v["post_radius"]+v["loop_radius"])/2
        assert not mesh.contains([[x,y,v["base_thickness"]-.2]])[0]
        assert mesh.contains([[x,y,v["channel_floor"]-.2]])[0]
        # Rounded outer perimeter follows the wall; no rectangular flange.
        assert not mesh.contains([[x,v["loop_radius"]+v["wall"]+.25,1]])[0]
    for sign in [-1,1]:
        x=sign*(v["transition_x"]+v["clamp_length"]/2)
        assert not mesh.contains([[x,0,v["base_thickness"]-.2]])[0]
        assert mesh.contains([[x,0,v["channel_floor"]-.2]])[0]
    # Straight full-width middle has no inward waist, including the base.
    assert v['bridge_width']==pytest.approx(v['body_width'])
    for side in [-1,1]:
        y=side*(v['body_width']/2-.2)
        assert mesh.contains([[1,y,1],[1,y,v['base_thickness']+.5]]).all()
    # Full-thickness middle remains beneath all screw bosses.
    for x in v["screw_positions"]:
        assert mesh.contains([[x,0,v["base_thickness"]-.2]])[0]
    # Each transverse screw has an accessible head and captive nut on the base.
    for x in v["screw_positions"]:
        ys=np.linspace(-v["bridge_width"]/2+.1,v["bridge_width"]/2-.1,21)
        assert not mesh.contains([[x,y,z] for y in ys]).any()
        hole=oobb.gv("hole_radius_"+v["screw_size"],"true")
        head=oobb.gv("screw_countersunk_radius_"+v["screw_size"],"true")
        r=(hole+head)/2
        assert not mesh.contains([[x+r,v["bridge_width"]/2-.1,z]])[0]
        assert mesh.contains([[x+r,v["compression_gap"]*.5+.2,z]])[0]
        assert not mesh.contains([[x+hole+.2,-v["bridge_width"]/2+.1,z]])[0]
    # Movable jaw has floor clearance, but the fixed side is integrated.
    x=v["transition_x"]+v["clamp_length"]/2
    y=v["stack_height"]/2+1
    assert not mesh.contains([[x,y,v["base_thickness"]+v["slide_clearance"]/2]])[0]
    assert mesh.contains([[x,-y,v["base_thickness"]+v["slide_clearance"]/2]])[0]
    from action_belt_coupler_layouts import assembly_references
    from test_draw_tensioners import assert_no_intersection
    belts,hardware=assembly_references(v)
    assert_no_intersection(tmp_path,tmp_path/'true.scad',belts,'belt_fit')
    assert_no_intersection(tmp_path,tmp_path/'true.scad',hardware,'hardware_fit')


@pytest.mark.mesh
@pytest.mark.parametrize("layout,parts", [("lower", 1), ("upper", 1), ("exploded", 2), ("section", 2)])
def test_review_layouts_and_whole_part_transform(tmp_path, layout, parts):
    thing = oobb.get_default_thing(type="test_buckle")
    working_scad.get_timing_belt_coupler(thing, layout=layout, pos=[12, -4, 7], rot=[0, 0, 30])
    path = tmp_path / "layout.scad"
    oobb.opsc_make_object(str(path), thing["components"], mode="true", save_type="none")
    mesh = trimesh.load_mesh(scad_help.export(path, "stl"))
    assert mesh.is_watertight and len(mesh.split()) == parts
    assert mesh.bounds[0, 2] == pytest.approx(7, abs=1e-5)


def test_independent_version_has_two_screws_and_three_printed_parts():
    for option in OPTIONS:
        v=option["assembled_dimensions"]
        independent=option["style"]=="fold_back_independent"
        assert len(v["screw_positions"]) == (2 if independent else 1)
        assert v["piece_count"] == (3 if independent else 2)
