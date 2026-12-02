$fn = 50;

use <pulley_htd5m.scad>;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, 8.75]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -7.75]) {
											pulley_htd5m(depth = 15.5, number_of_teeth = 10, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
										}
										translate(v = [0, 0, -8.75]) {
											cylinder(h = 1.0, r = 8.386247154594766);
										}
										translate(v = [0, 0, 7.75]) {
											cylinder(h = 1.0, r = 8.386247154594766);
										}
									}
									union() {
										translate(v = [0, 0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
									}
								}
							}
						}
					}
					union();
				}
			}
		}
	}
	union();
}
