"""Reproducible OOBB studio sheets from production meshes; see ../oomlout_oobb_version_5/RENDER_STYLE.md."""
import json
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parent


def render(job_path):
    import bpy
    from mathutils import Vector
    job=json.loads(Path(job_path).read_text(encoding='utf-8'))
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene=bpy.context.scene
    scene.render.engine='CYCLES'
    scene.cycles.samples=24
    scene.cycles.use_denoising=True
    try:
        prefs=bpy.context.preferences.addons['cycles'].preferences
        prefs.compute_device_type='OPTIX';prefs.refresh_devices()
        if any(d.type=='OPTIX' for d in prefs.devices):
            for d in prefs.devices:d.use=d.type=='OPTIX'
            scene.cycles.device='GPU'
    except (TypeError,RuntimeError):pass
    scene.render.film_transparent=True
    scene.world=bpy.data.worlds.new('Warm studio');scene.world.use_nodes=True
    scene.world.node_tree.nodes['Background'].inputs['Color'].default_value=(.86,.84,.8,1)
    scene.world.node_tree.nodes['Background'].inputs['Strength'].default_value=.65
    scene.view_settings.view_transform='AgX'
    def material(name,hexcode,metal=0,rough=.4):
        rgb=[int(hexcode[i:i+2],16)/255 for i in (0,2,4)]
        rgb=[c/12.92 if c<=.04045 else ((c+.055)/1.055)**2.4 for c in rgb]
        mat=bpy.data.materials.new(name);mat.use_nodes=True
        shader=mat.node_tree.nodes.get('Principled BSDF')
        shader.inputs['Base Color'].default_value=(*rgb,1)
        shader.inputs['Metallic'].default_value=metal;shader.inputs['Roughness'].default_value=rough
        return mat
    teal=material('PLA Basic Turquoise 10605','00B1B7')
    black=material('PLA Basic Black 10101','121212')
    # One material per printed mesh; integral guides share their base colour.
    rubber=material('Purchased rubber belt','222222',rough=.65)
    steel=material('Steel fasteners','A4ADB5',.8,.28)
    def light(pos,energy,size):
        d=bpy.data.lights.new('Softbox','AREA');d.energy=energy;d.shape='DISK';d.size=size
        o=bpy.data.objects.new('Softbox',d);scene.collection.objects.link(o);o.location=pos
        o.rotation_euler=(-Vector(pos)).to_track_quat('-Z','Y').to_euler()
    light((-100,-120,190),450000,145);light((100,100,150),350000,130);light((0,-40,90),65000,100)
    camera=bpy.data.objects.new('Orthographic',bpy.data.cameras.new('Orthographic'))
    scene.collection.objects.link(camera);camera.data.type='ORTHO';camera.data.clip_end=2000;scene.camera=camera
    objects=[]
    def import_item(item):
        bpy.ops.wm.stl_import(filepath=item['path']);o=bpy.context.object
        o.name=item['role'];o['role']=item['role'];o['print_offset']=item.get('print_offset',[0,0,0]);objects.append(o)
        o.data.materials.append({'base':teal,'jaw':black,'belt':rubber,'hardware':steel}[item['role']])
        # The production facets and clearances remain unchanged; lighting only.
    for item in job['items']:import_item(item)
    def image(name,direction,base_only=False,plastic_only=False,focus=False):
        # Refresh world matrices after restoring the separate print positions.
        bpy.context.view_layer.update()
        active=[]
        for o in objects:
            o.hide_render=(base_only and o['role']!='base') or (plastic_only and o['role'] not in ['base','jaw'])
            if not o.hide_render:active.append(o)
        direction=Vector(direction).normalized();rot=(-direction).to_track_quat('-Z','Y')
        right=rot@Vector((1,0,0));up=rot@Vector((0,1,0))
        coords=[o.matrix_world@v.co for o in active for v in o.data.vertices]
        us=[p.dot(right) for p in coords];vs=[p.dot(up) for p in coords]
        target=right*((max(us)+min(us))/2)+up*((max(vs)+min(vs))/2)
        camera.location=target+direction*400;camera.rotation_euler=rot.to_euler()
        w,h=1500,650
        camera.data.ortho_scale=max(max(us)-min(us),(max(vs)-min(vs))*w/h)*1.12
        if focus:
            target=Vector((0,0,job['dimensions']['screw_z']/2))
            camera.location=target+direction*400
            camera.data.ortho_scale=max(job['dimensions']['body_length']+14,job['dimensions']['body_width']*2.4)
        scene.render.resolution_x=w;scene.render.resolution_y=h;scene.render.resolution_percentage=100
        scene.render.filepath=str(Path(job['work'])/(name+'.png'))
        bpy.ops.render.render(write_still=True)
    if job.get('views')!='print':
        image('assembly',(.30, -1, 1.8))
        image('channel',(.12,-.3,2.6),True)
        image('plastic',(.30,-1,1.8),plastic_only=True)
    for o in objects:
        o.location=o['print_offset']
    image('print',(.30,-1,1.8),plastic_only=True)
    if job.get('views')=='print':return
    for state,items in job.get('states',{}).items():
        for o in objects:bpy.data.objects.remove(o,do_unlink=True)
        objects.clear()
        for item in items:import_item(item)
        image(state,(0,0,1) if state=='section' else (0,-1,1.8),focus=state!='section')


def main():
    import subprocess,shutil
    import trimesh
    from PIL import Image,ImageDraw,ImageFont
    import scad_help
    from action_belt_coupler_layouts import assembly_references
    from working_oomp_populate import get_belt_coupler_options
    blender=shutil.which('blender')
    if not blender:raise RuntimeError('Blender required for OOBB studio rendering')
    options=get_belt_coupler_options()
    if '--filter' in sys.argv:
        selected=sys.argv[sys.argv.index('--filter')+1]
        options=[o for o in options if selected in o['id']]
    for option in options:
        folder=ROOT/'parts'/option['id'];v=option['assembled_dimensions']
        work=ROOT/'temporary'/'studio_belt_couplers'/option['id'];work.mkdir(parents=True,exist_ok=True)
        mesh=trimesh.load_mesh(folder/'true.stl')
        parts=sorted(mesh.split(),key=lambda p:(p.bounds[0,2],p.centroid[0]))
        items=[]
        for i,part in enumerate(parts):
            path=work/f'part_{i}.stl';part.export(path)
            role='base' if part.bounds[0,2]<.1 else 'jaw'
            offset=[0,0,0]
            if v['style']=='draw_tensioner':
                sign=1 if part.centroid[0]>0 else -1
                offset[0]=sign*(v['print_spacing']/2-v['adjustment_gap']/2)
                if role=='jaw':
                    offset[1]=sign*(v['body_width']+v['print_spacing'])
                    offset[2]=-v['base_thickness']-v['slide_clearance']
            elif role=='jaw':
                offset=[(1 if part.centroid[0]>0 else -1)*v['print_spacing']/2 if v['piece_count']==3 else 0,
                        v['body_width']+v['print_spacing'],-v['base_thickness']-v['slide_clearance']]
            items.append({'path':str(path),'role':role,'print_offset':offset})
        for role,source in zip(['belt','hardware'],assembly_references(v)):
            path=work/(role+'.scad');path.write_text(source,encoding='utf-8')
            items.append({'path':str(scad_help.export(path,'stl')),'role':role})
        job={'items':items,'dimensions':v,'work':str(work),'states':{}}
        # A print-only refresh reuses the other views from the preceding full run.
        if '--print-only' in sys.argv:
            required=['assembly','channel','plastic','section']+(['open','closed'] if v['style']=='draw_tensioner' else [])
            if not all((work/(name+'.png')).is_file() for name in required):
                raise RuntimeError('Run the full renderer before --print-only')
            job['views']='print'
        section_items=[]
        for i,item in enumerate(items):
            path=work/f'section_{i}.scad'
            mesh_path=Path(item['path']).as_posix()
            path.write_text(f'intersection() {{ import({json.dumps(mesh_path)}); translate([-500,-500,-1]) cube([1000,1000,{v["screw_z"]+1}]); }}',encoding='utf-8')
            section_items.append({'path':str(scad_help.export(path,'stl')),'role':item['role']})
        job['states']['section']=section_items
        if v['style']=='draw_tensioner':
            from oobb_components import timing_belt_coupler
            for state,gap in [('open',10),('closed',2)]:
                state_items=[]
                state_mesh=trimesh.load_mesh(folder/f'adjustment_{state}.stl')
                for i,part in enumerate(state_mesh.split()):
                    path=work/f'{state}_{i}.stl';part.export(path)
                    state_items.append({'path':str(path),'role':'base' if part.bounds[0,2]<.1 else 'jaw'})
                state_v=timing_belt_coupler.dimensions(**dict(option['oobb_details'],adjustment_gap=gap))
                path=work/f'{state}_hardware.scad';path.write_text(assembly_references(state_v)[1],encoding='utf-8')
                state_items.append({'path':str(scad_help.export(path,'stl')),'role':'hardware'})
                job['states'][state]=state_items
        (work/'job.json').write_text(json.dumps(job),encoding='utf-8')
        with (work/'blender.log').open('w',encoding='utf-8') as log:
            subprocess.run([blender,'--background','--python',str(Path(__file__).resolve()),'--','--job',str(work/'job.json')],stdout=log,stderr=subprocess.STDOUT,check=True,timeout=240)
        canvas=Image.new('RGB',(1600,1510),'#F7F5F0');d=ImageDraw.Draw(canvas)
        def font(size):return ImageFont.truetype('C:/Windows/Fonts/arial.ttf',size)
        title=f"{option['belt_profile'].upper()} / {option['depth']} mm  |  "+('M3 draw tensioner' if v['style']=='draw_tensioner' else ('Independent clamps' if len(v['screw_positions'])==2 else 'Shared clamp'))
        d.text((50,28),title,font=font(38),fill='#192C30')
        d.text((50,82),'Chunky mounts - head mount integral to the black jaw - no flared feet' if v['style']=='draw_tensioner' else 'Solid full-width middle - longer guides - recessed belt track',font=font(23),fill='#425453')
        for name,y in [('assembly',120),('channel',760)]:
            im=Image.open(work/(name+'.png')).convert('RGBA');canvas.paste(im,(50,y),im)
        d.text((50,720),(f"2 x M3 x {v['draw_screw_length']} draw screws | 2 x M3 x {v['clamp_screw_length']} clamp screws | 4 nuts" if v['style']=='draw_tensioner' else f"{len(v['screw_positions'])} x {v['screw_size'].upper()} x {v['clamp_screw_length']} mm screw  |  captive nuts on front (-Y) face  |  schematic belts"),font=font(22),fill='#192C30')
        d.text((50,1360),'Black jaws and their head mounts removed; nut mounts remain on the teal bases' if v['style']=='draw_tensioner' else f"Clamps removed: {v['channel_depth']:g} mm deep track; {v['channel_floor']:g} mm floor; {v['base_thickness']:g} mm screw bridge",font=font(23),fill='#192C30')
        labels=[('#00B1B7','Bases + integral guides'),('#121212','Whole clamp jaws'),('#A4ADB5','Metal hardware')]
        for i,(col,label) in enumerate(labels):
            x=50+i*490;d.rectangle((x,1425,x+26,1451),fill=col);d.text((x+38,1424),label,font=font(22),fill='#192C30')
        canvas.save(folder/'presentation.png')
        if v['style']=='draw_tensioner':
            motion=Image.new('RGB',(1600,1530),'#F7F5F0');draw=ImageDraw.Draw(motion)
            draw.text((50,28),f"{option['belt_profile'].upper()} / {option['depth']} mm  |  M3 screw adjustment",font=font(38),fill='#192C30')
            draw.text((50,83),'Fixed camera scale. Tighten both side screws evenly to bring the ends closer.',font=font(23),fill='#425453')
            for state,y,label in [('open',140,'10 mm end gap: both M3 nuts remain fully engaged'),('closed',800,'2 mm end gap: 8 mm shorter after 16 turns of EACH screw')]:
                im=Image.open(work/(state+'.png')).convert('RGBA');motion.paste(im,(50,y),im)
                draw.text((50,y-28),label,font=font(24),fill='#192C30')
            draw.text((50,1450),f"2 x M3 x {v['draw_screw_length']} socket screws | Side access | Standard OOBB screw and nut cutouts",font=font(24),fill='#192C30')
            motion.save(folder/'adjustment.png')
        # Single-view image retains the same studio palette as the sheet.
        hero=Image.new('RGB',(1500,650),'#F7F5F0');im=Image.open(work/'assembly.png').convert('RGBA');hero.paste(im,(0,0),im);hero.save(folder/'assembly_with_belts.png')
        for source,target in [('plastic','true'),('print','3dpr'),('section','threading_section')]:
            view=Image.new('RGB',(1500,650),'#F7F5F0')
            im=Image.open(work/(source+'.png')).convert('RGBA');view.paste(im,(0,0),im)
            view.save(folder/(target+'.png'))
        print('Studio render:',option['id'],flush=True)


if __name__=='__main__':
    if '--job' in sys.argv:render(sys.argv[sys.argv.index('--job')+1])
    else:main()
