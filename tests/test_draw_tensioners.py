"""Kinematic, assembly access, hardware and production-mesh regression checks."""
import shutil
import subprocess

import numpy as np
import oobb
import pytest
from scipy.spatial import cKDTree
import trimesh

import scad_help
import working_scad
from action_belt_coupler_layouts import assembly_references
from oobb_components import timing_belt_coupler as buckle
from working_oomp_populate import get_belt_coupler_options

OPTIONS=[o for o in get_belt_coupler_options() if o["style"]=="draw_tensioner"]


def export(tmp_path, settings, name="part", mode="true"):
    path=tmp_path/(name+".scad")
    thing=oobb.get_default_thing(type="test_draw_tensioner")
    working_scad.get_timing_belt_coupler(thing,**settings)
    oobb.opsc_make_object(str(path),thing["components"],mode=mode,save_type="none")
    return path,trimesh.load_mesh(scad_help.export(path,"stl"))


def intersection_volume(tmp_path,production,reference,name):
    path=tmp_path/(name+".scad")
    path.write_text('intersection(){ union(){'+production.read_text(encoding="utf-8")+'} union(){'+reference+'}}',encoding="utf-8")
    target=path.with_suffix('.stl')
    result=subprocess.run([shutil.which('openscad.com') or shutil.which('openscad'),'--backend=Manifold','--hardwarnings','--export-format=binstl','-o',str(target),str(path)],capture_output=True,text=True,timeout=120)
    output=result.stdout+result.stderr
    assert 'ERROR:' not in output and 'WARNING:' not in output,output
    if target.exists():
        intersection=trimesh.load_mesh(target)
        # Coplanar bearing contacts can export zero-volume triangles. The
        # signed tetrahedral sum avoids undefined centre-of-mass warnings.
        triangles=intersection.triangles
        volume=np.einsum('ij,ij->i',triangles[:,0],np.cross(triangles[:,1],triangles[:,2])).sum()/6
        return abs(volume)
    else:
        assert 'Current top level object is empty' in output,output
        return 0


def assert_no_intersection(tmp_path,production,reference,name):
    volume=intersection_volume(tmp_path,production,reference,name)
    assert volume<1e-4,(name,volume)


def key_reference(v,sign):
    # Straight 2.5 mm driver entry along the outside of each loop.
    x=sign*(v['end_offset']+v['draw_x']+2)
    return f"translate([{x},{sign*v['draw_y']},{v['draw_z']}]) rotate([0,{90*sign},0]) cylinder(r=1.444,h=45,$fn=24);"


@pytest.mark.parametrize('parameters',[{'adjustment_gap':1.9},{'adjustment_gap':10.1},{'adjustment_gap':float('nan')},{'screw_size':'m4'}])
def test_invalid_travel_and_hardware(parameters):
    with pytest.raises(ValueError):
        buckle.dimensions(style='draw_tensioner',**parameters)


def test_draw_options_and_profile_extension():
    assert len(OPTIONS)==3
    for o in OPTIONS:
        v=o['assembled_dimensions']
        assert v['piece_count']==4 and v['screw_size']=='m3'
        assert v['draw_screw_count']==2 and 'key_length' not in v
        assert np.dot(v['clamp_axis'],v['draw_axis'])==0
        assert v['draw_screw_length']-(v['adjustment_max']+2*v['draw_x'])>=3+1
        assert abs(v['draw_x']-v['loop_centre'])<v['loop_radius']
        assert v['draw_y']>v['end_dimensions']['body_width']/2+4
    future=buckle.dimensions(style='draw_tensioner',belt_profile='future3m',depth=12,
            belt_dimensions={'pitch':3,'belt_thickness':2.4,'tooth_height':1.1,'bend_radius':3})
    assert future['guide_extension']==3


@pytest.mark.parametrize('profile',['gt2','htd5m'])
def test_guides_are_one_pitch_longer_without_reducing_channel(profile):
    before=buckle.dimensions(belt_profile=profile,guide_extension=0)
    after=buckle.dimensions(belt_profile=profile)
    assert after['island_tip']-before['island_tip']==pytest.approx(after['pitch'])
    assert after['transition_x']-before['transition_x']==pytest.approx(after['pitch'])
    assert after['clamp_length']==before['clamp_length']


@pytest.mark.mesh
@pytest.mark.parametrize('option',OPTIONS,ids=lambda o:o['id'])
def test_identical_ends_print_flat_and_hardware_fits(tmp_path,option):
    settings=dict(option['oobb_details'],layout='assembled')
    path,mesh=export(tmp_path,settings)
    v=buckle.dimensions(**settings)
    pieces=mesh.split()
    assert mesh.is_watertight and len(pieces)==4
    for parts in [[p for p in pieces if p.bounds[0,2]<.1],[p for p in pieces if p.bounds[0,2]>.1]]:
        assert len(parts)==2
        a,b=parts
        rotated=b.vertices*np.array([-1,-1,1])
        assert cKDTree(a.vertices).query(rotated)[0].max()<1e-4
        assert a.volume==pytest.approx(b.volume,rel=1e-6)
    _,printed=export(tmp_path,dict(settings,layout='print'),'print','3dpr')
    assert printed.is_watertight and len(printed.split())==4
    assert all(abs(p.bounds[0,2])<1e-5 for p in printed.split())
    right_base=next(p for p in pieces if p.bounds[0,2]<.1 and p.centroid[0]>0)
    right_jaw=next(p for p in pieces if p.bounds[0,2]>.1 and p.centroid[0]>0)
    # Rectangular bosses belong to the corresponding printed pieces, with
    # constant outside walls from bottom to top and no flared skirt.
    x=v['end_offset']+v['draw_x'];outer=v['lug_outer']
    jaw_bottom=v['base_thickness']+v['slide_clearance']
    for part,side,bottom in [(right_base,-1,0),(right_jaw,1,jaw_bottom)]:
        assert part.contains([[x,side*(outer-.4),h] for h in
                              [bottom+.2,(bottom+v['lug_height'])/2,v['lug_height']-.2]]).all()
        assert not part.contains([[x,side*(outer+.2),h] for h in
                                  [bottom+.2,v['lug_height']-.2]]).any()
    assert not right_base.contains([[x,outer-.4,1],[x,outer-.4,jaw_bottom+.2]]).any()
    assert not right_jaw.contains([[x,outer-.4,jaw_bottom-.1]])[0]
    # In the enlarged print pocket, a nominal nut still cannot rotate freely.
    print_assembly,_=export(tmp_path,settings,'print_assembly','3dpr')
    seat=v['end_offset']+v['draw_x']
    for angle in [0,30]:
        nut=f'''translate([{-seat-.05},{v['draw_y']},{v['draw_z']}]) rotate([0,-90,0]) rotate([0,0,{angle}])
            difference() {{ cylinder(r=3.175,h=2.4,$fn=6);
            translate([0,0,-.1]) cylinder(r=1.5,h=3,$fn=32); }}'''
        volume=intersection_volume(tmp_path,print_assembly,nut,f'nut_rotation_{angle}')
        if angle==0:assert volume<1e-4
        else:assert volume>.01
    belts,hardware=assembly_references(v)
    assert_no_intersection(tmp_path,path,belts,'belts')
    assert_no_intersection(tmp_path,path,hardware,'hardware')
    for sign in [-1,1]:
        assert_no_intersection(tmp_path,path,key_reference(v,sign),f'key_{sign}')
    # A single-end print contains one base and one jaw; pair review layouts
    # also keep the two identical bases and their jaws separate.
    for layout,count in [('lower',2),('upper',2),('exploded',4),('section',4),('end_print',2),('end_assembled',2)]:
        _,review=export(tmp_path,dict(settings,layout=layout),layout)
        assert review.is_watertight and len(review.split())==count


@pytest.mark.mesh
@pytest.mark.parametrize('option',OPTIONS,ids=lambda o:o['id'])
def test_full_adjustment_sweep_and_thread_engagement(tmp_path,option):
    previous_length=None; previous_volume=None
    for gap in [2,4,6,8,10]:
        settings=dict(option['oobb_details'],layout='assembled',adjustment_gap=gap)
        v=buckle.dimensions(**settings)
        path,mesh=export(tmp_path,settings,f'gap_{gap}')
        assert mesh.is_watertight and len(mesh.split())==4
        length=mesh.extents[0]
        if previous_length is not None:
            assert length-previous_length==pytest.approx(2,abs=1e-4)
            assert mesh.volume==pytest.approx(previous_volume,abs=.01)
        previous_length,previous_volume=length,mesh.volume
        # No printed interlock or extension crosses the adjustable gap.
        for part in mesh.split():
            assert part.bounds[0,0]>=gap/2-1e-5 or part.bounds[1,0]<=-gap/2+1e-5
        seat=gap/2+v['draw_x']
        tip=seat-v['draw_screw_length']
        for sign in [-1,1]:
            assert not mesh.contains([[sign*x,sign*v['draw_y'],v['draw_z']] for x in np.linspace(tip,seat,80)]).any()
            assert mesh.contains([[sign*(seat-1),sign*v['draw_y']+2.2,v['draw_z']]])[0]
        assert v['draw_screw_length']-2*seat>=3+1
        _,hardware=assembly_references(v)
        assert_no_intersection(tmp_path,path,hardware,f'hardware_gap_{gap}')
    # M3 coarse pitch draws the ends together by 0.5 mm per revolution.
    assert v['adjustment_travel']/v['adjustment_pitch']==16


@pytest.mark.parametrize('option',get_belt_coupler_options(),ids=lambda o:o['id'])
@pytest.mark.mesh
def test_standard_round_bores_without_custom_teardrops(tmp_path,option):
    v=option['assembled_dimensions']
    _,mesh=export(tmp_path,dict(option['oobb_details'],layout='assembled'),'standard_bores','true')
    assert mesh.is_watertight
    # Material immediately above a standard round shaft bore must remain;
    # the former custom triangular roof removed these sample points.
    radius=oobb.gv('hole_radius_'+v['screw_size'],'true')
    for x in v['screw_positions']:
        assert mesh.contains([[x,v['compression_gap']/2+.3,v['screw_z']+radius+.15]])[0]
    if v['style']=='draw_tensioner':
        x=v['end_offset']+v['draw_x']-2
        assert mesh.contains([[x,v['draw_y'],v['draw_z']+oobb.gv('hole_radius_m3','true')+.15]])[0]


def test_fastener_cutouts_and_references_use_oobb_primitives(monkeypatch):
    from action_belt_coupler_layouts import hardware_components
    calls=[];original=oobb.oobb_easy
    def capture(**kwargs):
        calls.append(kwargs.copy())
        return original(**kwargs)
    monkeypatch.setattr(oobb,'oobb_easy',capture)
    buckle.action(style='draw_tensioner')
    fastener_cuts=[c for c in calls if c.get('shape') in ['oobb_screw_socket_cap','oobb_nut','screw_countersunk'] and c.get('type')=='negative']
    assert fastener_cuts and all(c.get('overhang') is True for c in fastener_cuts)
    assert any(c.get('shape')=='oobb_screw_socket_cap' and c.get('type')=='negative' for c in calls)
    assert any(c.get('shape')=='oobb_nut' and c.get('type')=='negative' for c in calls)
    assert any(c.get('shape')=='screw_countersunk' and c.get('nut') for c in calls)
    calls.clear()
    hardware_components(buckle.dimensions(style='draw_tensioner'))
    assert sum(c.get('shape')=='oobb_screw_socket_cap' and c.get('type')=='positive' for c in calls)==2
    assert sum(c.get('shape')=='oobb_screw_countersunk' and c.get('type')=='positive' for c in calls)==2
    assert sum(c.get('shape')=='oobb_nut' and c.get('type')=='positive' for c in calls)==4


@pytest.mark.mesh
@pytest.mark.parametrize('option',OPTIONS,ids=lambda o:o['id'])
def test_jaw_boss_movement_and_draw_fastener_clearance(tmp_path,option):
    import copy
    import math
    import opsc
    from solid2 import scad_render
    from action_belt_coupler_layouts import hardware_components
    for gap in [2,10]:
        settings=dict(option['oobb_details'],layout='assembled',adjustment_gap=gap)
        v=buckle.dimensions(**settings)
        _,mesh=export(tmp_path,settings,f'loose_{gap}','3dpr')
        bases=[];jaws=[]
        for part in mesh.split():
            if part.bounds[0,2]<.1:
                bases.append(part)
            else:
                sign=1 if part.centroid[0]>0 else -1
                part.apply_translation([0,-sign*v['compression_gap'],0])
                jaws.append(part)
        base_path=tmp_path/f'bases_{gap}.stl';trimesh.util.concatenate(bases).export(base_path)
        jaw_path=tmp_path/f'jaws_{gap}.stl';trimesh.util.concatenate(jaws).export(jaw_path)
        production=tmp_path/f'closed_{gap}.scad'
        production.write_text(f'import("{base_path.as_posix()}"); import("{jaw_path.as_posix()}");',encoding='utf-8')
        base_scad=tmp_path/f'base_only_{gap}.scad'
        base_scad.write_text(f'import("{base_path.as_posix()}");',encoding='utf-8')
        assert_no_intersection(tmp_path,base_scad,f'import("{jaw_path.as_posix()}");',f'jaw_slide_{gap}')
        # The head boss moves with the jaw. A small screw angle uses the
        # existing OOBB print clearance; 0.1 mm axial seating allowance permits
        # the metal head/nut to rock without intersecting a flat printed seat.
        source=hardware_components(v);hardware=[]
        seat=v['end_offset']+v['draw_x']
        angle=-math.degrees(math.atan2(v['compression_gap'],2*seat+.2))
        for index,sign in [(0,-1),(3,1)]:
            for offset,is_head in [(1,True),(2,False)]:
                obj=copy.deepcopy(source[index+offset]);pos=obj.pop('pos')
                if is_head:
                    pos[0]+=sign*.1;pos[1]-=sign*v['compression_gap']
                else:
                    pos[0]-=sign*.1
                hardware.append(buckle._group([obj],pos=pos,rot=[0,0,angle]))
        rendered='$fn=50;'+scad_render(opsc.opsc_get_object(hardware,mode='true'))
        assert_no_intersection(tmp_path,production,rendered,f'tilted_fasteners_{gap}')
