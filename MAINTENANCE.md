# Catalogue refresh — 14 November 2026

The refresh retains all **44 active part records**, including the existing local
source and geometry edits. Canonical files live under `parts/`. Root discovery
links begin at the first branching category; final selections open part folders.
Each navigation leaf contains only README.md and oomp_id.txt with the full OOMP ID.

The previous navigation occupied **86,824,998 bytes**.
The previous parts occupied **86,824,998 bytes**. The original Git
directory occupied **26,153,153 bytes**. These are logical file sizes.
Original files, including navigation-only variants and dirty work, were backed up
and SHA256 checked before replacement. Recovery data is outside this repository.

## Build changes

The make-all entry uses a synchronous catalogue pipeline. Metadata is merged from
`parts_source`, project CAD recipes are retained, caller filters/options are honoured,
export failures propagate, and render completion precedes README generation. Legacy
GUI label actions and source repopulation are explicit options. ASCII and binary
STL measurement are supported; exports use compact binary STL. Cache identity
includes labels, geometry, Blender and renderer/sheet code. Manual README text
outside generation markers survives regeneration.

The studio sheets show actual exported geometry in angled and top views. Source
and image SHA256 values are in `presentation/catalogue.json`; validation counts are
in `presentation/validation.json`. Regenerate with `python catalogue.py build`.
The shared regression suite covers folder links, taxonomy prefixes, metadata filters,
manual notes, legacy asset preservation, hardware-only records and STL formats.

## History and storage

The reviewed final tree is intended as a new parentless Git snapshot, following the
explicitly authorised one-time history reset. Subsequent changes use normal commits.
Publication checks include indexed artifact hashes and an independent full clone.
Raw render caches, build logs, dependency environments and recovery archives are
excluded. The final measured storage and publication results are recorded in the
external batch report; retained recovery data is not claimed as freed disk space.

## M3 pattern expansion — 14 November 2026

Reviewed all 35 pulley variants after a printed 60-tooth pulley exposed unused
grid positions. The generator now retries M3 at a 15 mm grid point when M6 fails
the clearance checks. Existing holes, tooth profiles, hubs and joining fasteners
are preserved. The retry includes the M3-specific Allen-key exclusion.

- GT2 60-tooth basic: four additional axial M3 holes, eight pattern holes total.
- GT2 60-tooth 606 idler: four additional axial M3 holes, four pattern holes total.
- GT2 144-tooth basic, idler and recessed coupler: four additional M3 holes at
  (+/-30, +/-30) mm. Existing M6 holes retain their size.
- Both 6 mm and 9 mm belt widths are updated: ten catalogue variants total.
  The other 25 pulley variants have no additional positions under these rules.

Clearances use the largest hole radius across print, nominal and laser modes.
The new holes leave 1.145 mm of material to the conservative root circle on
60-tooth pulleys and 0.456 mm on 144-tooth pulleys. The latter is a thin wall,
above the existing 0.3 mm minimum; these are geometry checks, not physical
strength or print validation. The full counts and positions are recorded in
[the analysis](examples/oobb_hole_pattern/analysis.json).

Rebuilt the ten affected print/nominal SCAD and STL pairs, metal assembly
references, metadata, twenty studio sheets and affected comparison examples.
The pattern comparison now includes the 60-tooth pulley. Visually reviewed the
60-tooth nominal sheet, the 144-tooth recessed print sheet and pattern comparison.

Validation: `python -m pytest tests/test_timing_pulleys.py -q` passed all 103 tests,
including rendered hole-diameter and surrounding-wall probes in both 60-tooth
print halves. Inspected all 35 production print meshes and all 35 nominal meshes
for watertightness, positive volume, connected parts and open pattern holes.
`python catalogue.py verify` passed for 44 records, 88 sheets and 690 local links.
The printable catalogue validation report was refreshed without re-exporting
unchanged STLs. Source and installed OOBB pulley components match.

To rebuild these sizes after installing the bundled component:
`python catalogue.py build --filter 60_number_of_teeth` and
`python catalogue.py build --filter 144_number_of_teeth`.
