"""Generate editable P1S projects from the active timing pulley production layouts."""
import argparse
import json
from pathlib import Path
import sys
from zipfile import ZipFile

import numpy as np
import trimesh
from catalogue import ROOT, records

sys.path.insert(0,str(ROOT/'components/print_profiles'))
from print_projects import publish_print_projects, slice_print_projects
from project_summary import SummaryPlate, production_layout, xy


def named_pieces(part, meshes):
    """Follow the owning print-layout recipe; fail on an unfamiliar inventory."""
    detail=part['oobb_details'];style=detail.get('style');name=detail.get('oobb_name')
    if name=='timing_pulley':
        if len(meshes)==1:return [('Pulley',meshes[0])]
        if len(meshes)!=2:raise ValueError('Unexpected pulley body count')
        lower,upper=sorted(meshes,key=lambda m:m.bounds.mean(axis=0)[0])
        return [('Lower pulley half',lower),('Upper pulley half',upper)]
    if name!='timing_belt_coupler':raise ValueError('Unrecognised component '+str(name))
    if style=='fold_back' and len(meshes)==2:
        base,jaw=sorted(meshes,key=lambda m:m.bounds.mean(axis=0)[1])
        return [('Coupler body',base),('Clamp jaw',jaw)]
    if style=='fold_back_independent' and len(meshes)==3:
        base,*jaws=sorted(meshes,key=lambda m:m.bounds.mean(axis=0)[1])
        jaws=sorted(jaws,key=lambda m:m.bounds.mean(axis=0)[0])
        return [('Coupler body',base),('Left clamp jaw',jaws[0]),('Right clamp jaw',jaws[1])]
    if style=='draw_tensioner' and len(meshes)==4:
        bases=sorted(meshes,key=lambda m:abs(m.bounds.mean(axis=0)[1]))[:2]
        jaws=[m for m in meshes if all(m is not b for b in bases)]
        bases=sorted(bases,key=lambda m:m.bounds.mean(axis=0)[0]);jaws=sorted(jaws,key=lambda m:m.bounds.mean(axis=0)[0])
        return [('Left tensioner body',bases[0]),('Right tensioner body',bases[1]),('Left clamp jaw',jaws[0]),('Right clamp jaw',jaws[1])]
    raise ValueError(f'Unrecognised {style} print inventory: {len(meshes)} bodies')


def shelf(pieces):
    """Fallback only when the established layout cannot fit or hits the bed exclusion."""
    groups=[];remaining=list(pieces)
    while remaining:
        x,y,row=23.,3.,0.;placed=[];pending=[]
        for label,mesh in remaining:
            m=mesh.copy();w,h=m.extents[:2]
            if w>230 or h>250:raise ValueError(f'Custom layout required for {label}: {m.extents}')
            if x+w>253:x,y,row=23.,y+row+6,0.
            if y+h>253:pending.append((label,m));continue
            m.apply_translation([x-m.bounds[0,0],y-m.bounds[0,1],-m.bounds[0,2]])
            placed.append((label,m));x+=w+6;row=max(row,h)
        if not placed:raise ValueError('A physical piece cannot fit the P1S bed')
        groups.append(placed);remaining=pending
    return groups


def design_plates(folder, part, template):
    source=folder/'3dpr.stl';meshes=list(trimesh.load_mesh(source).split(only_watertight=False))
    if not meshes or any(not m.is_watertight or not m.is_volume for m in meshes):raise ValueError('Non-watertight production piece: '+part['id'])
    pieces=named_pieces(part,meshes)
    with ZipFile(template) as z:settings=json.loads(z.read('Metadata/project_settings.config'))
    bed=xy(settings['printable_area']).max(axis=0)
    excluded=[(x.min(axis=0),x.max(axis=0)) for x in xy(settings.get('bed_exclude_area',[])).reshape(-1,4,2)]
    try:
        production_layout(pieces,bed,excluded,float(settings['printable_height']))
        groups,center=[pieces],True
    except ValueError:
        groups,center=shelf(pieces),False
    title=part.get('name_proper') or part['id'].replace('_',' ').title()
    is_coupler=part['oobb_details'].get('oobb_name')=='timing_belt_coupler'
    notes=('Print in the supplied orientation. Load black PLA in slot 1 and teal in slot 2.'
           if is_coupler else 'Print in the supplied orientation. Load teal PLA in slot 2.')
    result=[]
    for number,group in enumerate(groups,1):
        suffix=f' — plate {number} of {len(groups)}' if len(groups)>1 else ''
        note=notes+(' Print every plate for this design.' if len(groups)>1 else '')
        result.append(SummaryPlate(part['id'],title+suffix,group,[source.relative_to(ROOT).as_posix()],note,
                                   filaments=[1 if is_coupler and 'jaw' in name.lower() else 2 for name,mesh in group],
                                   keep_layout=True,center_layout=center))
    return result


def main(**kwargs):
    selected=kwargs.get('filter','');do_slice=kwargs.get('slice_profiles',False)
    template=ROOT/'source_file/print_profiles/default.3mf';plates=[]
    for folder,part in records(ROOT):
        if selected in part['id'] and part.get('oobb_details'):plates.extend(design_plates(folder,part,template))
    indexes=publish_print_projects(plates=plates,template=template,repo_root=ROOT,title='OOBB timing pulleys and belt couplers',
                                   full_catalogue=not selected)
    if do_slice:slice_print_projects(indexes)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--filter',default='');p.add_argument('--slice',dest='slice_profiles',action='store_true');main(**vars(p.parse_args()))
