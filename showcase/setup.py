"""Arrange this project in millimetres. The studio supplies the Blender primitives."""
PART = ROOT / "parts" / "oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2"


ASSETS = ROOT / "showcase/models"


def arrange(**kwargs):
    bench(222,-10)
    mesh(ASSETS/"deck.stl","dark",rot=(0,0,90))
    for x in (-37.5,37.5):
        hardware("spacer3",(x,0,6),shade="white")
        # Both print files put the flange at positive Z. Turn the lower half over.
        mesh(PART/"part_1/3dpr.stl",pos=(x,0,14.75),rot=(180,0,0))
        mesh(PART/"part_2/3dpr.stl",pos=(x,0,14.75))
        hardware("bolt30",(x,0,20.5))
        hardware("nut6",(x,0,-5.2))
        for a in (-1,1):
            for b in (-1,1):
                # The two halves have opposite diagonals of countersinks and nut traps.
                px, py = x+a*5.55, b*5.55
                if a == b:
                    hardware("cs10",(px,py,20.5),shade="black")
                    hardware("nut3",(px,py,9.4))
                else:
                    hardware("cs10",(px,py,9),(180,0,0),shade="black")
                    hardware("nut3",(px,py,17.7))
    for x in (-67.5,67.5):
        for y in (-30,30):hardware("spacer10",(x,y,-10),shade="black")
    for y in (-23.22,23.22):
        box("GT2 belt","rubber",(0,y,14.75),(75,1,9),.1)
        for j in range(37):
            box("Timing tooth","black",(-36+2*j,y*.962,14.75),(1,.8,9),.16)
    for sign in (-1,1):
        for j in range(-48,48):
            a=math.pi*(j+.5)/96
            box("Belt wrap","rubber",(sign*(37.5+23.22*math.cos(a)),23.22*math.sin(a),14.75),(1,.79,9),0,(0,0,sign*math.degrees(a)))
    camera(206,(0,0,8),(.32,-1.5,1.07))
