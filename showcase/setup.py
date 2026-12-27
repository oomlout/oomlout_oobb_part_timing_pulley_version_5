"""Arrange this project in millimetres. The studio supplies the Blender primitives."""
PART = ROOT / "parts" / "oobb_part_timing_pulley_3_diameter_72_number_of_teeth_basic_9_depth_gt2"


def arrange(**kwargs):
    bench(208,-13.5)
    box("Drive support","white",(0,0,-6.75),(141,68,13.5),2)
    for x in (-40,40):
        mesh(PART/"part_1/3dpr.stl",pos=(x,0,0))
        mesh(PART/"part_2/3dpr.stl",pos=(x,0,11.5),rot=(180,0,0))
        hardware("bolt25",(x,0,11.5))
        for a in (-1,1):
            for b in (-1,1):
                hardware("cs10",(x+a*5.55,b*5.55,11.5),shade="black")
    for y in (-23,23):
        box("GT2 belt","rubber",(0,y,5.75),(80,1.5,9),.22)
        for j in range(40):
            box("Timing tooth","black",(-39+2*j,y*.952,5.75),(1,.95,9),.16)
    for sign in (-1,1):
        for j in range(-36,36):
            a=math.pi*(j+.5)/72
            box("Belt wrap","rubber",(sign*(40+23*math.cos(a)),23*math.sin(a),5.75),(1.5,1.08,9),0,(0,0,sign*math.degrees(a)))
    camera(225,(0,0,0),(.38,-1.45,1.22))
