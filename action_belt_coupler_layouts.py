"""Generate non-printing belt-threading references beside production files.

The coloured belts have schematic teeth and bend paths, not manufacturing
profiles. Production geometry still comes only through working_scad/OOBB.
"""

import argparse
import json
import math
from pathlib import Path

import oobb

import scad_help
from working_oomp_populate import get_belt_coupler_options


def belt_reference(v, colour):
    """Schematic tooth-to-tooth fold in the XY plane, belt width along Z."""
    back=v["belt_thickness"]-v["tooth_height"]
    r=v["loop_radius"]-back/2-0.15
    a=v["loop_centre"]
    neck=(v["stack_height"]-back)/2
    z=v["channel_floor"]+0.1
    points=[[v["body_length"]/2+12,-neck],[v["transition_x"],-neck],[a,-r]]
    points.extend([[a-r*math.cos(math.radians(t)),r*math.sin(math.radians(t))] for t in range(-85,91,5)])
    points.extend([[v["transition_x"],neck],[v["body_length"]/2+5,neck]])
    source=[f"color({json.dumps(colour)}) {{"]
    for start,end in zip(points,points[1:]):
        source.append("hull() {")
        for x,y in [start,end]:
            source.append(f"translate([{x},{y},{z}]) cylinder(r={back/2},h={v['belt_width']},$fn=24);")
        source.append("}")
    for upper in [False,True]:
        for i in range(v["overlap_teeth"]):
            x=v["transition_x"]+v["pitch"]*(i+(0.25 if upper else 0.75))
            y=(neck-back/2)*(1 if upper else -1)
            tip=y+v["tooth_height"]*(-1 if upper else 1)
            tri=[[x-v["pitch"]*.22,y],[x+v["pitch"]*.22,y],[x,tip]]
            source.append(f"translate([0,0,{z}]) linear_extrude(height={v['belt_width']}) polygon(points={json.dumps(tri)});")
    source.append("}")
    return "\n".join(source)


def hardware_components(v):
    """All reference fasteners use the same OOBB screw/nut primitives as CAD."""
    from oobb_components import timing_belt_coupler as buckle
    group=buckle._group
    objects=[]
    def screw(size,length,pos,rot,style='countersunk'):
        obj=oobb.oobb_easy(shape='oobb_screw_'+style,type='positive',radius_name=size,
                          depth=length,overhang=False,mode='true')
        # Drive recess is presentation detail; the screw envelope is OOBB.
        if style=='socket_cap':
            obj += oobb.oobb_easy(shape='polyg',type='negative',sides=6,r=1.443,
                                 height=1.6,pos=[0,0,1.5])
        else:
            obj += oobb.oobb_easy(shape='polyg',type='negative',sides=6,r=1.15,
                                 height=.9,pos=[0,0,-.8])
        return group(obj,pos=pos,rot=rot)
    def nut(size,pos,rot):
        obj=oobb.oobb_easy(shape='oobb_nut',type='positive',radius_name=size,mode='true')
        obj += oobb.oobb_easy(shape='oobb_hole',type='negative',radius_name=size,
                             depth=10,mode='true',pos=[0,0,-1])
        return group(obj,pos=pos,rot=rot)
    def clamp(dim,x):
        w=dim['bridge_width']/2;z=dim['screw_z'];size=dim['screw_size']
        return [screw(size,dim['clamp_screw_length'],[x,w,z],[-90,0,0]),
                nut(size,[x,-w,z],[-90,0,0])]
    if v['style']!='draw_tensioner':
        for x in v['screw_positions']:objects.extend(clamp(v,x))
    else:
        end=v['end_dimensions']
        for sign in [-1,1]:
            rot=[0,0,180 if sign<0 else 0]
            objects.append(group(clamp(end,end['central_web']/4),pos=[sign*v['end_offset'],0,0],rot=rot))
            # Opposed screws: each identical end supplies one head and one nut.
            head=[sign*(v['end_offset']+v['draw_x']),sign*v['draw_y'],v['draw_z']]
            objects.append(screw('m3',v['draw_screw_length'],head,[0,90*sign,0],style='socket_cap'))
            objects.append(nut('m3',[-head[0],head[1],head[2]],[0,-90*sign,0]))
    return objects


def assembly_references(v):
    """Separate schematic belts and OOBB hardware; never printable parts."""
    import opsc
    from solid2 import scad_render
    if v['style']!='draw_tensioner':
        belts=belt_reference(v,'Black')+'\nmirror([1,0,0]){'+belt_reference(v,'Black')+'}'
    else:
        end=v['end_dimensions'];belts=''
        for sign in [-1,1]:
            belts+=f"translate([{sign*v['end_offset']},0,0]) rotate([0,0,{180 if sign<0 else 0}]) {{"+belt_reference(end,'Black')+'}'
    hardware='$fn=50;\ncolor("Silver") '+scad_render(opsc.opsc_get_object(hardware_components(v),mode='true'))
    return belts,hardware


def main(render=False):
    paths = []
    for option in get_belt_coupler_options():
        folder = Path("parts") / option["id"]
        production = folder / "true.scad"
        if not production.is_file():
            raise RuntimeError("Run python working.py --filter timing_belt_coupler first")
        v = option["assembled_dimensions"]
        reference = "\n// Coloured belt routing and metal are references only.\n"
        reference += '\n'.join(assembly_references(v))
        for name, section in [("assembly_with_belts", False), ("threading_section", True)]:
            path = folder / (name + ".scad")
            content = production.read_text(encoding="utf-8") + reference
            if section:
                content = "difference() { union() {\n" + content + "\n}\n"
                content += f"translate([{-v['body_length']}, {-v['body_width']}, {v['screw_z']}]) cube([{2*v['body_length']}, {2*v['body_width']}, {v['assembled_depth']+20}]);\n}}\n"
            path.write_text(content, encoding="utf-8")
            if render:
                scad_help.export(path, "png", camera="0,0,0,35,0,20,160" if not section else "0,0,0,0,0,0,160")
            paths.append(path)
        if v["style"] == "draw_tensioner":
            import working_scad
            from oobb_components import timing_belt_coupler
            for name,settings,mode in [
                ("one_end_print",dict(option["oobb_details"],layout="end_print"),"3dpr"),
                ("adjustment_closed",dict(option["oobb_details"],layout="assembled",adjustment_gap=2),"true"),
                ("adjustment_open",dict(option["oobb_details"],layout="assembled",adjustment_gap=10),"true"),
            ]:
                thing=oobb.get_default_thing(type="timing_belt_coupler")
                working_scad.get_timing_belt_coupler(thing,**settings)
                path=folder/(name+'.scad')
                oobb.opsc_make_object(str(path),thing['components'],mode=mode,save_type='none')
                scad_help.export(path,'stl')
                if name.startswith('adjustment_'):
                    state=timing_belt_coupler.dimensions(**settings)
                    reference_path=folder/(name+'_with_hardware.scad')
                    reference_path.write_text(path.read_text(encoding='utf-8')+'\n'+'\n'.join(assembly_references(state)),encoding='utf-8')
        print(f"Created belt routing references for {option['id']}")
    if render:
        from render_belt_couplers import main as render_studio
        render_studio()
    return paths


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--render", action="store_true")
    main(**vars(parser.parse_args()))
