"""Check published files without rerunning any CAD jobs."""
import csv
import hashlib
import json
from pathlib import Path
import unittest

import fitz
import yaml
import working_populate

ROOT = Path(__file__).resolve().parent


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


class Catalogue(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.designs = {o['id']:o for o in working_populate.get_options()}

    def test_plates(self):
        combined = {}
        indexed = 0
        for ident in [None, *self.designs]:
            folder = ROOT / "parts" / ident if ident else ROOT / "output/main"
            index = yaml.safe_load((folder/"plates.yaml").read_bytes())
            names = []
            for volume, sliced in zip(index["files"], index["slice_validation"], strict=True):
                self.assertEqual(digest(folder/volume["file"]), volume["sha256"])
                self.assertEqual(volume["sha256"], sliced["sha256"])
                for plate, report in zip(volume["plates"], sliced["plates"], strict=True):
                    self.assertFalse(report["warnings"])
                    self.assertGreater(report["gcode_bytes"], 0)
                    self.assertEqual([digest(ROOT/p) for p in plate["source_stls"]], plate["source_sha256"])
                    key = plate["part_id"]
                    labels = [obj["name"] for obj in plate["objects"]]
                    if not ident:
                        combined.setdefault(key, []).extend(labels)
                    else:
                        self.assertEqual(key,ident)
                        names.extend((plate["catalogue_plate"],label) for label in labels)
            if ident:
                self.assertEqual([name for _,name in names],combined[ident])
                if len(names)>1:
                    rows = json.loads((folder/"pieces.json").read_bytes())
                    self.assertEqual([(r["plate"],r["name"]) for r in rows], names)
                    for row in rows:
                        leaf = folder / row["folder"]
                        self.assertEqual(digest(leaf/"3dpr.stl"),row["stl_sha256"])
                        self.assertEqual(digest(ROOT/row["source"]),row["source_sha256"])
                        self.assertEqual(row,yaml.safe_load((leaf/"piece.yaml").read_bytes()))
                        indexed += 1
        self.assertEqual(set(combined),set(self.designs))
        print("Verified", indexed, "numbered objects")

    def test_guides(self):
        for ident, option in self.designs.items():
            folder = ROOT/"parts"/ident
            self.assertEqual(yaml.safe_load((folder/"working.yaml").read_bytes())["oobb_details"],option["oobb_details"])
            hardware = working_populate.definition(ident).get("hardware",{})
            book = folder/"assembly"
            if option["taxonomy_3"] == "timing_pulley":
                split = option["assembled_dimensions"]["split"]
                self.assertEqual(split,(folder/"pieces.json").is_file())
                self.assertIn("Check tracking", (folder/"README.md").read_text(encoding="utf-8"))
                continue
            self.assertTrue(hardware)
            data = json.loads((book/"assembly_manifest.json").read_bytes())
            for name, sha in data["source_hashes"].items():
                self.assertEqual(digest(ROOT/name),sha,name)
            self.assertEqual(data["source_sha256"],digest(folder/"3dpr.stl"))
            self.assertEqual(set(data["parts"])-set(data["printed_keys"]),set(hardware))
            with fitz.open(book/"assembly_instructions.pdf") as pdf:
                links = [{l.get("uri") for l in page.get_links()} for page in pdf]
            with (book/"parts.csv").open(encoding="utf-8",newline="") as stream:
                rows = {r["id"]:r for r in csv.DictReader(stream)}
            for key,item in data["parts"].items():
                self.assertEqual(item["quantity"],sum(s["loose_parts"].get(key,0) for s in data["steps"]))
                if key in hardware:
                    self.assertEqual(hardware[key],{k:item[k] for k in ("id","name","quantity")})
                    continue
                self.assertEqual(len(item["pieces"]),item["quantity"])
                self.assertEqual(item["pieces"],[r for s in data["steps"] for r in s["pieces"].get(key,[])])
                for ref in item["pieces"]:
                    self.assertIn(ref["url"],links[2])
                    self.assertIn(ref["url"],set.union(*links[3:]))
                    self.assertEqual(rows[ref["id"]]["identity_source"],ref["url"])
