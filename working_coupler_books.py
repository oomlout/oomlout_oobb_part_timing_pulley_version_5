"""Build illustrated open-belt coupler books from the project's real print layouts."""
import argparse
from collections import Counter
import csv
import hashlib
import json
import math
from pathlib import Path
import shutil
import subprocess
import sys

import numpy as np
import trimesh
import working_3mf

ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'components'))
from pulley_book import assembly_booklet, assembly_viewer
TOOLS=ROOT/'components/pulley_book'
REPO='https://github.com/oomlout/oomlout_oobb_part_timing_pulley_version_5'


def placed_parts(folder,part):
    v=part['assembled_dimensions'];named=working_3mf.named_pieces(part,list(trimesh.load_mesh(folder/'3dpr.stl').split(only_watertight=False)))
    result=[]
    for label,original in named:
        mesh=original.copy();jaw='jaw' in label.lower()
        if v['style']=='draw_tensioner':
            sign=-1 if label.startswith('Left') else 1
            mesh.apply_translation([-sign*v['print_spacing']/2,0,0])
            if sign<0:mesh.apply_transform(trimesh.transformations.rotation_matrix(math.pi,[0,0,1]))
            if jaw:mesh.apply_translation([0,-v['body_width']-v['print_spacing'],v['base_thickness']+v['slide_clearance']])
            if sign<0:mesh.apply_transform(trimesh.transformations.rotation_matrix(math.pi,[0,0,1]))
            mesh.apply_translation([sign*v['end_offset'],0,0])
        elif jaw:
            dx=0
            if v['style']=='fold_back_independent':dx=(-1 if label.startswith('Left') else 1)*v['print_spacing']/2
            mesh.apply_translation([-dx,-v['body_width']-v['print_spacing'],v['base_thickness']+v['slide_clearance']])
        result.append(('jaw' if jaw else 'body',mesh))
    actual=trimesh.load_mesh(folder/'true.stl')
    if np.max(np.abs(trimesh.util.concatenate([m for _,m in result]).bounds-actual.bounds))>.1:
        raise ValueError('Restored print pieces do not match assembly bounds: '+part['id'])
    return result


def countersunk(diameter,length):
    head,depth=(2.9,1.7) if diameter==3 else (4.1,2.3)
    return trimesh.creation.revolve([[0,-length],[diameter/2,-length],[diameter/2,-depth],[head,0],[0,0]],sections=36)


def socket_screw(length):
    shaft=trimesh.creation.cylinder(radius=1.5,height=length,sections=32);shaft.apply_translation([0,0,-length/2])
    head=trimesh.creation.cylinder(radius=2.9,height=3,sections=32);head.apply_translation([0,0,1.5])
    return trimesh.util.concatenate([shaft,head])


def nut(diameter):
    radius,height=(3.1735,2.5) if diameter==3 else (4.039,3.2)
    return trimesh.creation.annulus(r_min=diameter/2,r_max=radius,height=height,sections=6)


def place(mesh,position,axis,angle):
    result=mesh.copy();result.apply_transform(trimesh.transformations.rotation_matrix(angle,axis));result.apply_translation(position);return result


def main(**kwargs):
    selected=kwargs.get('filter_text','')
    designs=[(f,p) for f,p in working_3mf.records(ROOT) if selected in p['id'] and p.get('oobb_details',{}).get('oobb_name')=='timing_belt_coupler']
    if not designs:raise ValueError('No belt couplers match filter')
    for folder,part in designs:build(folder,part)


def build(folder,part):
    ident=part['id'];v=part['assembled_dimensions'];style=v['style'];draw=style=='draw_tensioner';unresolved=draw and v['draw_screw_length']==55
    output=(ROOT/'build/draft_books'/ident) if unresolved else folder/'assembly';raw=output/'render/raw';cache=ROOT/'build/coupler_books'/ident
    cache.mkdir(parents=True,exist_ok=True);raw.mkdir(parents=True,exist_ok=True)
    checks=json.loads((ROOT/'source_file/coupler_assembly_oomp_checks.json').read_bytes())
    size=v['screw_size'];diameter=int(size[1:]);clamp_length=int(v['clamp_screw_length']);count=2 if style in ('draw_tensioner','fold_back_independent') else 1
    definitions={'body':('Coupler body',2 if draw else 1,ident+'/body',True),
                 'jaw':('Clamp jaw',count,ident+'/jaw',True),
                 'nut':(size.upper()+' nut',4 if draw else count,'hardware_nut_'+size,False),
                 'clamp_screw':(f'{size.upper()} × {clamp_length} countersunk',count,f'hardware_screw_countersunk_hex_head_black_{size}_diameter_{clamp_length}_mm_length',False)}
    if draw:definitions['draw_screw']=(f"M3 × {int(v['draw_screw_length'])} socket",2,
                                      'unresolved_m3_socket_55_mm' if unresolved else 'hardware_screw_socket_cap_hex_head_black_m3_diameter_50_mm_length',False)
    parts={}
    for key,(name,quantity,pid,printed) in definitions.items():
        item=dict(key=key,id=pid,name=name,quantity=quantity)
        if key=='draw_screw' and unresolved:item['unresolved']='No verified OOMP record found for the specified M3 × 55 socket screw.'
        elif not printed:
            c=checks[pid]
            if not c['short_verified']:raise ValueError('Unverified hardware '+pid)
            item.update(identity_source=c['github'],md5=hashlib.md5(pid.encode()).hexdigest(),md5_6_alpha=c['short_code'],short_url='https://oom.lt/a/'+c['short_code'])
        parts[key]=item
    objects=[]
    def add(key,mesh,role,explode=(0,0,16)):
        path=cache/f'object_{len(objects):03}.stl';mesh.export(path);objects.append(dict(key=key,path=path,role=role,explode=list(explode)));return len(objects)-1
    indices={'body':[],'jaw':[],'nut':[],'clamp_screw':[],'draw_screw':[]}
    for key,mesh in placed_parts(folder,part):
        side=-1 if draw and mesh.centroid[0]<0 else 1
        indices[key].append(add(key,mesh,'black' if key=='jaw' else 'teal',explode=(0,side*16,0) if key=='jaw' else (0,0,16)))
    screw_mesh=countersunk(diameter,clamp_length);nut_mesh=nut(diameter)
    if draw:
        end=v['end_dimensions'];half=end['bridge_width']/2;z=end['screw_z']
        for sign in (-1,1):
            x=sign*(v['end_offset']+end['central_web']/4)
            indices['clamp_screw'].append(add('clamp_screw',place(screw_mesh,[x,sign*half,z],[1,0,0],-sign*math.pi/2),'steel',explode=(0,sign*16,0)))
            indices['nut'].append(add('nut',place(nut_mesh,[x,-sign*half,z],[1,0,0],-sign*math.pi/2),'steel',explode=(0,-sign*16,0)))
        for sign in (-1,1):
            head=[sign*(v['end_offset']+v['draw_x']),sign*v['draw_y'],v['draw_z']]
            indices['draw_screw'].append(add('draw_screw',place(socket_screw(v['draw_screw_length']),head,[0,1,0],sign*math.pi/2),'steel',explode=(sign*16,0,0)))
            indices['nut'].append(add('nut',place(nut_mesh,[-head[0],head[1],head[2]],[0,1,0],-sign*math.pi/2),'steel',explode=(-sign*16,0,0)))
        groups=[
          ('Prepare the ends','Place the two bodies and load one draw-screw nut in each side pocket.',indices['body']+indices['nut'][2:4]),
          ('Start the draw screws','Start the two opposed draw screws and set the gaps evenly; leave them loose.',indices['draw_screw']),
          ('Fit the belt jaws','Route each belt end around its guide, teeth inward, then fit the two jaws and clamp nuts.',indices['jaw']+indices['nut'][:2]),
          ('Clamp and tension','Fit the two transverse clamp screws. Tighten the draw screws alternately and keep the gaps equal.',indices['clamp_screw']),
        ]
    else:
        for x in v['screw_positions']:
            half=v['bridge_width']/2;z=v['screw_z']
            indices['clamp_screw'].append(add('clamp_screw',place(screw_mesh,[x,half,z],[1,0,0],-math.pi/2),'steel',explode=(0,16,0)))
            indices['nut'].append(add('nut',place(nut_mesh,[x,-half,z],[1,0,0],-math.pi/2),'steel',explode=(0,-16,0)))
        groups=[
          ('Prepare the body','Place the coupler body with its belt channels facing up.',indices['body']),
          ('Fit the belt and jaw','Route the belt ends around the guides, teeth inward, and position the clamp jaw or jaws.',indices['jaw']),
          ('Fit the fasteners','Seat the nuts and fit the countersunk clamp screws. Tighten evenly and check belt engagement.',indices['nut']+indices['clamp_screw']),
        ]
    steps=[];jobs=[];acc=[]
    def job(name,used,introduced=()):
        scene=[]
        for i in used:
            obj=objects[i];shift=obj['explode'] if i in introduced else [0,0,0]
            scene.append([str(obj['path'].resolve()),obj['role'],shift,[0,0,0]])
        jobs.append(dict(target=str((raw/(name+'.png')).resolve()),objects=scene,eye=[1.15,-1.55,1.35],size=820))
    for n,(title,action,group) in enumerate(groups,1):
        acc.extend(group);counts=dict(Counter(objects[i]['key'] for i in group))
        steps.append(dict(key=f'step_{n:02}',title=title,action=action,loose_parts=counts));job(f'step_{n:02}',acc,group if n>1 else ())
    if sorted(acc)!=list(range(len(objects))):raise ValueError('Physical items do not match steps')
    for key,item in parts.items():
        if sum(x['loose_parts'].get(key,0) for x in steps)!=item['quantity']:raise ValueError('Quantity mismatch '+key)
        job('part_'+key,[indices[key][0]])
    job('book_cover',acc)
    title=('Draw tensioner' if draw else 'Independent jaw coupler' if style=='fold_back_independent' else 'Belt coupler')
    details=['Print the teal body and black jaw pieces in their supplied orientations.',
             f"For {v['belt_profile'].upper()} belt, nominal width {v['belt_width']:g} mm.",
             'The belts are omitted from these simplified illustrations; see the linked threading diagrams in the part README.',
             'Check belt fit, fastener clearances and grip before applying load.',
             'Physical strength and long-term tension are untested.', 'AI-generated CAD images and instructions. Errors possible.']
    if draw:details.insert(3,'Adjust both draw screws in equal increments; keep the gap within 2–10 mm.')
    if unresolved:details.insert(3,'Draft: the specified M3 × 55 socket screw has no verified OOMP record.')
    book=dict(cover_title=title,cover_subtitle=f"{v['belt_profile'].upper()} / {v['belt_width']:g} mm belt",logo_svg='source_file/assembly/oomlout-logo.svg',logo_symbol_subpaths=3,
              project_url=REPO,project_name=ident,details_title='Print and assembly',details=details,summary_title='Printed pieces',hardware_title='Fasteners',
              summary_step=True,summary_view='book_cover',signature_pages=4,viewer_layout='a4-landscape-four-step',viewer_start='page-01')
    deps=[folder/'working.yaml',folder/'3dpr.stl',folder/'true.stl',ROOT/'working_coupler_books.py',ROOT/'working_3mf.py',ROOT/'action_belt_coupler_layouts.py',ROOT/'PROJECT_GUIDE.md',ROOT/'source_file/oobb_components/oobb_timing_belt_coupler/working.py',ROOT/'source_file/coupler_assembly_oomp_checks.json',ROOT/'source_file/assembly/oomlout-logo.svg']
    deps += [TOOLS/x for x in ('render.py','style.json','assembly_booklet.py','assembly_book_sheets.py','assembly_book_pages.py','assembly_viewer.py','assembly_viewer.html','layout.py')]
    hashes={p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in deps}
    data=dict(style=json.loads((TOOLS/'style.json').read_bytes()),parts=parts,source_hashes=hashes,printed_keys=['body','jaw'],configuration_title=title,
              steps=steps,physical_item_count=len(objects),source_sha256=hashes[f'parts/{ident}/3dpr.stl'],book=book)
    exe=shutil.which('blender')
    if not exe:raise FileNotFoundError('Blender is required')
    cachefile=cache/'render_hashes.json';prior=json.loads(cachefile.read_bytes()) if cachefile.is_file() else {};worker=hashlib.sha256((TOOLS/'render.py').read_bytes()).hexdigest()
    def digest(j):return hashlib.sha256((worker+json.dumps(j,sort_keys=True)+''.join(hashlib.sha256(Path(x[0]).read_bytes()).hexdigest() for x in j['objects'])).encode()).hexdigest()
    current={j['target']:digest(j) for j in jobs};pending=[j for j in jobs if prior.get(j['target'])!=current[j['target']] or not Path(j['target']).is_file()]
    if pending:
        spec=cache/'jobs.json';spec.write_text(json.dumps(pending),encoding='utf-8')
        with (cache/'render.log').open('w',encoding='utf-8') as log:subprocess.run([exe,'--background','--python-exit-code','1','--python',str(TOOLS/'render.py'),'--',str(spec)],stdout=log,stderr=subprocess.STDOUT,check=True)
    cachefile.write_text(json.dumps(current,indent=2),encoding='utf-8')
    assembly_booklet.publish(output=output,data=data);assembly_booklet.review_outputs(output=output,data=data);assembly_viewer.publish(output=output,data=data)
    with (output/'parts.csv').open('w',newline='',encoding='utf-8') as stream:
        writer=csv.writer(stream);writer.writerow(['part','quantity','id','md5','md5_6_alpha','short_url','identity_source'])
        for p in parts.values():writer.writerow([p['name'],p['quantity'],p['id'],p.get('md5',''),p.get('md5_6_alpha',''),p.get('short_url',''),p.get('identity_source','')])
    from PIL import Image
    thumbs=output/'thumbnails';thumbs.mkdir(exist_ok=True)
    for n in range(1,len(steps)+1):
        with Image.open(output/'cards'/f'step_{n:02}.png') as im:
            im=im.convert('RGB');im.thumbnail((480,480),Image.Resampling.LANCZOS);im.save(thumbs/f'step_{n:02}.png')
    print('Built',ident,'with',len(steps),'steps and',len(objects),'physical items', 'DRAFT' if unresolved else '',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--filter',dest='filter_text',default='');main(**vars(p.parse_args()))
