# Catalogue build and maintenance

Edit the design in `config/part_details/<OOMP ID>/working.yaml`. The order field
keeps related sizes together. The populate stage calculates the taxonomy and
the assembled dimensions from each definition. Recessed pulleys take the measured
flange geometry from `source_file/dimension/flange/dimension.csv`. The shared
coupler guides check their physical hardware against the definition.

Run `python make_all.py --slice` or `python action_make_all.py --slice` to
populate, materialise the records with `working_oomp`, generate the models and
publisher files, then check the catalogue. The numbered STL files come from
the same pieces as the printer layouts. Each numbered SCAD file imports the
adjacent STL. Edit the parent definition to change the design.

Use `python action_generate_readmes.py --markdown-only` for navigation and
fitting notes on a fresh checkout. Without the flag this also regenerates the
numbered pieces and offline books from matching cached assembly views. Run
`python -m playwright install chromium` before `python action_check_viewers.py`.
Use `--live` after deployment for hosted checks.

Deliver builds through the individual files in `parts/`. Skip ZIP generation
when building or sharing the catalogue.

## Rebuild

Install `requirements-catalogue.txt` in the project's configured Python environment.
Install the OOBB library and put Blender and OpenSCAD on PATH.
The direct command `python catalogue.py build` uses existing records in
`parts_source` unless you add `--populate`. All active source
records are merged synchronously, CAD is generated using the project's recipes,
STLs are exported with checked subprocess results, previews are completed, and only
then are READMEs/navigation generated and validated. A failed export or render
fails the build. OpenSCAD STLs remain enabled where they are the production source.

Use `--filter <OOMP-ID-substring>` for a focused build; unchanged parts stay in the
catalogue. Use `--populate` explicitly to regenerate the source catalogue definitions.
Legacy Roboclick/
CorelDraw actions are opt-in with `--legacy-actions`; make-all does not launch desktop
automation by default. Existing labels and specialised examples are preserved.

`python catalogue.py render` refreshes previews and docs. `python catalogue.py docs`
refreshes documentation alone; `python catalogue.py verify` checks coverage, artifact
hashes, PNGs and generated local links. `python working_navigation.py` is compatible
with older navigation callers and generates only text.

## Documentation contract

Root READMEs contain Summary, Details, Parts, 3D Print and Assembly, one example and a link
to the first branching discovery category. They do not enumerate every part or
file. Every part page includes the full OOMP ID, complete YAML details, a preview
where printable geometry exists, and links to folders. Purchased hardware is labelled
explicitly and gets no invented mesh. Existing project instructions are retained in
`PROJECT_GUIDE.md` when present. Text outside generation markers is preserved.

Navigation categories contain README files; printable terminal records contain README.md,
oomp_id.txt and a byte-identical copy of the canonical production STL. Final selection links go directly to the canonical part folder.
The generator refuses to silently remove legacy copied assets: archive those first.

## Rendering and validation

The vendored Blender worker uses the OOBB satin-teal, warm-background studio style
on actual STL geometry, with angled/top views and a measured envelope. It does not
invent details, alter holes or smooth away geometry. Raw views and logs stay under
ignored `build/`; final 1600×1000 sheets and a SHA256 manifest are published.
Cache identity includes geometry, renderer, Blender version, label and sheet code.
Both ASCII and binary STL are accepted. Purchased hardware records are not rendered.

## Storage and Git history

The initial refresh was explicitly authorised to replace history after verification.
Verified worktree archives, hash manifests and original Git bundles are retained
outside this checkout under `C:/gh/_repository_recovery/catalogue_refresh_2026-11-14/`.
They preserve old navigation-only material and uncommitted work. Ignored build and
dependency caches are local and excluded from the published tree.

Normal future updates use ordinary commits. Do not reset history on each build.
Any future reset must preserve current files, all relevant refs, dirty/index changes
and remote-only work, then validate the final tree. Create a parentless commit from
that reviewed tree and publish only with an explicit old-remote-SHA lease. Verify an
independent full clone before expiring old local reflogs or collecting objects.
Do not claim GitHub server storage is reclaimed simply because its branch changed.

[Refresh record](MAINTENANCE.md)

## Editable printer projects

Install `components/print_profiles/requirements.txt`, then run `python working_3mf.py --slice` to build and slice all projects. The combined collection is in `output/main/`; each design also has a 3MF and `plates.yaml` in its own `parts/<id>/` folder. At most nine named plates share a 3MF.

Each production STL is split into its actual closed physical pieces, labelled from the owning print-layout recipe. Established positions and orientations are retained when they fit the P1S bed; the checked fallback layout keeps the same orientation. Coupler bodies use teal PLA in slot 2 and their jaws use black PLA in slot 1. Pulley pieces use teal PLA in slot 2. The YAML indexes record source/archive hashes, local plate numbers and slicer checks.

The P1S profile permits supports to start on the model and disables critical-region-only and small-overhang filtering. This is needed for the small extended-hub pulleys; inspect and remove supports carefully. Run `python validate_print_projects.py --workers 2` to independently slice all part and combined plates and save the audit under `build/`.

A filtered run, `python working_3mf.py --filter <id-fragment> --slice`, refreshes only matching part projects and does not alter the combined collection. The normal `catalogue.py build` calls the print writer after CAD export and before documentation. STL geometry and fit assumptions remain those in the project-specific guide and component source.

## Coupler assembly books

`python working_coupler_books.py` builds the illustrated coupler books from the source placement and hardware specification; use `--filter <id-fragment>` for a single design. The normal catalogue build runs this stage before generating README links. The HTD5M draw-tensioner book links directly to the published M3 × 55 socket screw record; short-link publication is handled separately.
