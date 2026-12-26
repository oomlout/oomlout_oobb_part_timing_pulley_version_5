"""Generate fitting steps from the same dimensions used by the pulley component."""
import json


def pulley(part):
    values = part["assembled_dimensions"]
    style = values["style"]
    split = values["split"]
    joins = len(values["joining_positions"])
    shared = values["shared_joining_fasteners"]
    items = []
    items.append("One upper half and one lower half" if split else "One pulley")
    steps = []
    if split and not shared:
        items.append(f"{joins} M3 countersunk joining screws and {joins} M3 nuts")
    if style == "idler_bearing_606":
        items.append("One 606 bearing, 6 mm bore × 17 mm outside × 6 mm wide")
        steps.append("Seat the bearing flat in the lower recess. Keep both retaining lips clear of the inner race.")
    elif style == "mechanical_coupling_recessed":
        count = len(values["mounting_positions"])
        size = values["mounting_radius_name"].upper()
        items.append(f"One {part['coupler_bore']:g} mm bore flange coupler with {count} {size} countersunk fasteners and nuts")
        steps.append("Seat the flange in its recess. Line up the grub screw with the radial key passage.")
        if shared:
            steps.append("Align the teeth on both halves. The flange screws also join the halves. Fit the screws through the countersinks into the captive nuts and tighten evenly.")
        else:
            steps.append("Secure the flange with its own screws. Keep the outer joining holes free.")
    elif style == "split_grub":
        items.append("One M3 nut and one M3 × 6 mm socket set screw for the shaft lock")
        steps.append("Set the shaft-lock nut on edge in the open half. Point the thread toward the rim.")
    elif style == "extended_hub":
        items.append("One M3 nut and one M3 × 10 mm countersunk hex-socket screw with a 90° head")
    if split and not shared:
        steps.append("Match the teeth across the seam. Alternate the screw heads between faces to follow the countersinks. Seat the nuts and tighten opposite screws evenly.")
        if style == "mechanical_coupling_recessed":
            steps.append("Check the recessed screw below the key passage. Keep a straight path to the coupler grub screw.")
    if style == "split_grub":
        steps.append(f"Fit the {part['shaft_bore']:g} mm shaft. Feed the set screw through the rim and tighten with a straight 1.5 mm hex key before wrapping the belt.")
    elif style == "extended_hub":
        steps.append(f"Drop the nut on edge into the top slot. Insert the {part['shaft_bore']:g} mm shaft and tighten the side screw. Check its tip grips the shaft before the head seats.")
    elif style == "idler_bearing_606":
        steps.append("Turn the bearing by hand. Check the pulley clears the stationary hardware.")
    elif style == "basic":
        steps.append("Use the 6.5 mm centre bore for M6 clearance. Check the mounting grid and secure the pulley to its support before fitting the belt.")
    elif style == "mechanical_coupling_recessed":
        steps.append("Insert the shaft and tighten the coupler grub screw through the passage before fitting the belt.")
    steps.append(f"Align the {part['depth']} mm {part['belt_profile'].upper()} belt and rotate by hand. Check tracking and clearance before applying load.")
    if split:
        items.append("Choose joining screw lengths from the actual seats and captive nut depth. Nominal belt width is not the screw length.")
    return items,steps


def links(source, destination, relative):
    path = source / "pieces.json"
    if not path.is_file():
        return []
    lines = ["### Individual printed pieces", "", "Piece | Description | Plate | File", "---|---|---:|---"]
    for row in json.loads(path.read_bytes()):
        leaf = source / row["folder"]
        lines.append(f'P{row["index"]} | [{row["name"]}]({relative(leaf,destination)}/) | {row["plate"]} | [STL]({relative(leaf/"3dpr.stl",destination)})')
    return lines + [""]
