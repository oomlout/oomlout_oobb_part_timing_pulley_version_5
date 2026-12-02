"""Checks for pulley and belt-coupler editable printer projects."""
from pathlib import Path
import unittest
import trimesh
import working_3mf as prints


class PrintProjects(unittest.TestCase):
    def test_all_active_designs_keep_each_physical_piece(self):
        rows=prints.records(prints.ROOT)
        self.assertEqual(len(rows),144)
        for folder,part in rows:
            with self.subTest(part=folder.name):
                source=list(trimesh.load_mesh(folder/'3dpr.stl').split(only_watertight=False))
                plates=prints.design_plates(folder,part,prints.ROOT/'source_file/print_profiles/default.3mf')
                self.assertEqual(sum(len(p.pieces) for p in plates),len(source))
                self.assertEqual(len({p.name for p in plates}),len(plates))
                self.assertTrue(all(m.is_watertight for plate in plates for _,m in plate.pieces))

    def test_draw_tensioner_uses_black_jaws_and_teal_bodies(self):
        ident='oobb_part_timing_belt_coupler_gt2_6_depth_draw_tensioner_m3'
        folder,part=next((folder,part) for folder,part in prints.records(prints.ROOT) if part['id']==ident)
        plate=prints.design_plates(folder,part,prints.ROOT/'source_file/print_profiles/default.3mf')[0]
        mapping={name:slot for (name,mesh),slot in zip(plate.pieces,plate.slots(),strict=True)}
        self.assertEqual(mapping,{'Left tensioner body':2,'Right tensioner body':2,'Left clamp jaw':1,'Right clamp jaw':1})

    def test_pulley_halves_follow_print_position(self):
        ident='oobb_part_timing_pulley_2_diameter_60_number_of_teeth_split_grub_6_depth_5_mm_bore_gt2'
        folder,part=next((folder,part) for folder,part in prints.records(prints.ROOT) if part['id']==ident)
        meshes=list(trimesh.load_mesh(folder/'3dpr.stl').split(only_watertight=False))
        pieces=prints.named_pieces(part,meshes)
        self.assertEqual([name for name,mesh in pieces],['Lower pulley half','Upper pulley half'])
        self.assertLess(pieces[0][1].centroid[0],pieces[1][1].centroid[0])


if __name__=='__main__':unittest.main()
