"""Render the review sheet from the verified print STLs (requires VTK and Pillow)."""

import math
from pathlib import Path

import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFont
from vtkmodules.util.numpy_support import numpy_to_vtk, numpy_to_vtkIdTypeArray, vtk_to_numpy
from vtkmodules.vtkCommonCore import vtkPoints
from vtkmodules.vtkCommonDataModel import vtkCellArray, vtkPolyData
from vtkmodules.vtkRenderingCore import vtkActor, vtkLight, vtkPolyDataMapper, vtkRenderer, vtkRenderWindow, vtkWindowToImageFilter
import vtkmodules.vtkRenderingOpenGL2  # register the OpenGL backend

from action_pulley_review import OUTPUT, assembly_parts, model_name, pulley_review_options, timing_pulley


PAPER = "#faf9f5"
INK = "#192f35"
MUTED = "#516869"
RULE = "#cad4cf"
GREEN = "#087f80"
BRASS = "#c09239"
STEEL = "#374957"
KEY = "#c26439"


def font(size, bold=False, mono=False):
    name = "consola" if mono else ("segoeuib" if bold else "segoeui")
    path = Path("C:/Windows/Fonts") / (name + ".ttf")
    if path.exists():
        return ImageFont.truetype(str(path), size)
    return ImageFont.truetype("DejaVuSans-Bold.ttf" if bold else "DejaVuSans.ttf", size)


def view(parts, size, vertical_span, target_z):
    renderer = vtkRenderer()
    renderer.SetBackground(250 / 255, 249 / 255, 245 / 255)
    for pos, intensity in [((-65, -75, 150), 0.95), ((90, 35, 65), 0.36)]:
        light = vtkLight()
        light.SetPosition(*pos)
        light.SetFocalPoint(0, 0, 0)
        light.SetIntensity(intensity)
        renderer.AddLight(light)
    for part, colour in zip(parts, [(0.09, 0.52, 0.53), (0.17, 0.65, 0.64)]):
        points = vtkPoints()
        points.SetData(numpy_to_vtk(np.asarray(part.vertices), deep=True))
        cells = vtkCellArray()
        cells.SetData(numpy_to_vtkIdTypeArray(np.arange(len(part.faces) + 1, dtype=np.int64) * 3, deep=True),
                      numpy_to_vtkIdTypeArray(np.asarray(part.faces, dtype=np.int64).ravel(), deep=True))
        data = vtkPolyData()
        data.SetPoints(points)
        data.SetPolys(cells)
        mapper = vtkPolyDataMapper()
        mapper.SetInputData(data)
        actor = vtkActor()
        actor.SetMapper(mapper)
        actor.GetProperty().SetColor(*colour)
        actor.GetProperty().SetAmbient(0.22)
        actor.GetProperty().SetSpecular(0.18)
        actor.GetProperty().SetSpecularPower(24)
        renderer.AddActor(actor)
    camera = renderer.GetActiveCamera()
    camera.SetPosition(72, -92, 112 + target_z)
    camera.SetFocalPoint(0, 0, target_z)
    camera.SetViewUp(0, 0, 1)
    camera.ParallelProjectionOn()
    camera.SetParallelScale(vertical_span / 2)
    renderer.ResetCameraClippingRange()
    window = vtkRenderWindow()
    window.SetOffScreenRendering(1)
    window.SetSize(size[0] * 2, size[1] * 2)
    window.AddRenderer(renderer)
    window.Render()
    grab = vtkWindowToImageFilter()
    grab.SetInput(window)
    grab.Update()
    pixels = vtk_to_numpy(grab.GetOutput().GetPointData().GetScalars())
    image = Image.fromarray(pixels.reshape(size[1] * 2, size[0] * 2, 3)[::-1]).resize(size, Image.Resampling.LANCZOS)
    window.Finalize()
    return image


def cross_section(parts, v, hub):
    # Actual XZ contours at Y=0.04 avoid ambiguous triangles on the centre plane.
    # Hardware is drawn at nominal dimensions and intentionally has no threads.
    im = Image.new("RGB", (840, 320), PAPER)
    d = ImageDraw.Draw(im)
    scale, origin_x, origin_z = (14.5, 227, 316) if hub else (17.5, 134, 166)
    def point(x, z):
        return (origin_x + x * scale, origin_z - z * scale)
    def polygon(coords, fill, line=INK):
        d.polygon([point(x, z) for x, z in coords], fill, outline=line, width=2)
    def rect(x1, z1, x2, z2, fill, line=INK):
        polygon([(x1, z1), (x2, z1), (x2, z2), (x1, z2)], fill, line)
    for part, fill in zip(parts, ["#76adab", "#a5ceca"]):
        cut = part.section(plane_normal=[0, 1, 0], plane_origin=[0, 0.04, 0])
        for loop in sorted(cut.discrete, key=lambda l: -np.ptp(l[:, 0])):
            polygon([(p[0], p[2]) for p in loop], fill)
    r = v["shaft_bore"] / 2
    z = v.get("screw_z", 0)
    nut_x = v["nut_x"]
    rect(-r, -20, r, 30, "#acbcc0")
    # Show solid material either side of the tapped M3 through-hole.
    nut_half = 3.17 if hub else 2.75
    for sign in [-1, 1]:
        rect(nut_x - 1.2, z + sign * 1.5, nut_x + 1.2, z + sign * nut_half, BRASS)
    end = r + (10 if hub else 6)
    if hub:
        polygon([(r, z-1.5), (end-1.5, z-1.5), (end, z-3), (end, z+3),
                 (end-1.5, z+1.5), (r, z+1.5)], STEEL)
        # Direction of top loading into the visible slot.
        arrow_x = point(nut_x, 0)[0]
        d.line((arrow_x, 5, arrow_x, 41), fill=KEY, width=4)
        d.polygon([(arrow_x-6, 36), (arrow_x+6, 36), (arrow_x, 49)], KEY)
    else:
        rect(r, -1.5, end, 1.5, STEEL)
    driver_half = 1 if hub else 0.75
    rect(end-0.8, z-driver_half, (30 if hub else v["flange_radius"]+5), z+driver_half, KEY)
    return im


def main():
    options = pulley_review_options()
    models = {}
    for opt in options:
        v = timing_pulley.dimensions(**opt)
        stl = OUTPUT / "models" / (model_name(opt) + ".stl")
        models[model_name(opt)] = (assembly_parts(stl, v), v)
    sheet = Image.new("RGB", (1840, 1370), PAPER)
    d = ImageDraw.Draw(sheet)
    def label(x, y, text, size, color=INK, bold=False, mono=False):
        d.text((x, y), text, font=font(size, bold, mono), fill=color, anchor="lt")
    def rule(x1, y, x2):
        d.line((x1, y, x2, y), fill=RULE, width=2)
    label(48, 36, "OOBB   /   MOTION COMPONENTS", 22, GREEN, mono=True)
    label(48, 75, "Timing pulley sizes and shaft locks", 54, bold=True)
    label(50, 151, "Basic pulleys share one drawing scale. Width counts 15 mm OOBB units across the nominal diameter.", 25, MUTED)
    rule(48, 205, 1792)
    label(56, 229, "GT2", 32, bold=True)
    label(134, 236, "6 mm belt", 23, MUTED)
    label(496, 229, "HTD5M", 32, bold=True)
    label(625, 236, "15 mm belt", 23, MUTED)
    for i, opt in enumerate(options[:8]):
        parts, v = models[model_name(opt)]
        x = 48 + i * 219
        sheet.paste(view(parts, (211, 193), 87, 0), (x, 275))
        width = max(1, math.ceil((v["pitch_diameter"] - 10) / 15))
        d.text((x+105, 483), f"{width}-wide", font=font(28, True), fill=INK, anchor="mt")
        d.text((x+105, 524), f"{v['number_of_teeth']} teeth", font=font(22, mono=True), fill=MUTED, anchor="mt")
    label(51, 586, "Every basic bore is Ø6.50 mm for M6. Even diameters keep the centred 15 mm grid and intermediate 7.5 mm positions.", 24)
    rule(48, 636, 1792)
    for hub in [False, True]:
        x = 950 if hub else 48
        style = "extended_hub" if hub else "split_grub"
        group = [o for o in options if o["style"] == style]
        label(x, 669, "Top-loading hub" if hub else "Grub screw at the split", 39, bold=True)
        label(x, 729, "HTD5M  ·  36 teeth  ·  hub rises 12 mm" if hub else "GT2  ·  96 teeth  ·  lower half shown open", 23, MUTED)
        for j, opt in enumerate(group):
            parts, v = models[model_name(opt)]
            left = x + 40 + 391*j
            sheet.paste(view(parts if hub else parts[:1], (299, 201), 65 if hub else 50, 2 if hub else -2), (left, 768))
            d.text((left+150, 980), f"Ø{opt['shaft_bore']} mm shaft", font=font(23, True), fill=INK, anchor="mt")
        parts, v = models[model_name(group[-1])]
        # The detail uses one bore per mechanism so the hardware can be read at scale.
        section = cross_section(parts, v, hub).resize((588, 224), Image.Resampling.LANCZOS)
        sheet.paste(section, (x+5, 1040))
        label(x+609, 1051, "Ø6 SECTION", 18, GREEN, mono=True)
        label(x+609, 1093, "M3 × 10" if hub else "M3 × 6", 28, bold=True)
        label(x+609, 1132, "countersunk" if hub else "grub screw", 22)
        label(x+609, 1180, "Nut slides in" if hub else "Ø3.6 mm port", 20, MUTED)
        label(x+609, 1209, "from above." if hub else "for hex key.", 20, MUTED)
    rule(48, 1280, 1792)
    xpos = 50
    for colour, name in [("#a5ceca", "Printed section"), ("#acbcc0", "Shaft"), (BRASS, "M3 nut"), (STEEL, "Screw"), (KEY, "Hex driver / insertion")]:
        d.rectangle((xpos, 1316, xpos+23, 1339), fill=colour, outline=INK)
        label(xpos+35, 1317, name, 20)
        xpos += 58 + int(d.textlength(name, font=font(20)))
    label(1415, 1317, "CAD fit review  /  mm", 21, MUTED, mono=True)
    sheet.save(OUTPUT / "contact_sheet.png", optimize=True)


def production_sheets():
    """Show each catalogue pulley once, grouped by profile and belt width."""
    from working_oomp_populate import get_options
    parts_dir = OUTPUT.parents[1] / "parts"
    pulleys = [o for o in get_options() if o["taxonomy_3"] == "timing_pulley"]
    columns = [("basic", None, "Basic", "M6 clearance"),
               ("idler_bearing_606", None, "Idler", "606 bearing"),
               ("mechanical_coupling_recessed", None, "Metal coupler", "5 mm shaft"),
               ("split_grub", 5, "Split grub", "5 mm shaft"), ("split_grub", 6, "Split grub", "6 mm shaft"),
               ("extended_hub", 5, "Extended hub", "5 mm shaft"), ("extended_hub", 6, "Extended hub", "6 mm shaft")]
    background = "#f6f4ef"
    for profile, depth in sorted({(o["belt_profile"], o["depth"]) for o in pulleys}):
        group = {(o["number_of_teeth"], o["style"], o.get("shaft_bore")): o for o in pulleys
                 if (o["belt_profile"], o["depth"]) == (profile, depth)}
        counts = sorted({key[0] for key in group})
        sheet = Image.new("RGB", (1400, 207 + 112 * len(counts)), background)
        draw = ImageDraw.Draw(sheet)
        draw.text((36, 25), f"{profile.upper()} pulleys   /   {depth} mm belt", font=font(40, True), fill=INK)
        draw.text((38, 82), f"{len(group)} assembled models  ·  individual views scaled to fit", font=font(21), fill=MUTED)
        for col, (_, _, header, sub) in enumerate(columns):
            x = 227 + col * 177
            draw.text((x, 134), header, anchor="mt", font=font(22, True), fill=INK)
            draw.text((x, 164), sub, anchor="mt", font=font(18), fill=MUTED)
        for row, teeth in enumerate(counts):
            y = 199 + row * 112
            draw.line((32, y, 1368, y), fill=RULE, width=1)
            draw.text((38, y+32), f"{teeth}T", font=font(28, True), fill=INK)
            diameter = group[(teeth, "basic", None)]["diameter"]
            draw.text((40, y+70), f"{diameter}-wide", font=font(17), fill=MUTED)
            for col, (style, bore, _, _) in enumerate(columns):
                x = 227 + col * 177
                option = group.get((teeth, style, bore))
                if not option:
                    draw.line((x-7, y+56, x+7, y+56), fill=RULE, width=2)
                    continue
                with Image.open(parts_dir / option["id"] / "true_presentation.png") as src:
                    tile = src.convert("RGB").crop((40, 105, 760, 825))
                mask = ImageChops.difference(tile, Image.new("RGB", tile.size, background)).convert("L")
                bounds = mask.point(lambda v: 255 if v > 12 else 0).getbbox()
                if not bounds:
                    raise ValueError(f"Empty assembly preview for {option['id']}")
                tile = tile.crop(bounds)
                tile.thumbnail((139, 94), Image.Resampling.LANCZOS)
                sheet.paste(tile, (x - tile.width//2, y + (112-tile.height)//2))
        sheet.save(OUTPUT / f"{profile}_{depth}mm_series.png", optimize=True)


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--series", action="store_true", help="Build the full production contact sheets")
    if parser.parse_args().series:
        production_sheets()
    else:
        main()
