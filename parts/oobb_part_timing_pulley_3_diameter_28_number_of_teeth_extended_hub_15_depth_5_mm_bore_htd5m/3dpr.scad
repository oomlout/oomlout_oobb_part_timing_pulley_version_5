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
											pulley_htd5m(depth = 15.5, number_of_teeth = 28, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
										}
										translate(v = [0, 0, -8.75]) {
											cylinder(h = 1.0, r = 22.710192032865347);
										}
										translate(v = [0, 0, 7.75]) {
											cylinder(h = 1.0, r = 22.710192032865347);
										}
										translate(v = [0, 0, 8.75]) {
											cylinder(h = 12, r = 13.5);
										}
									}
									union() {
										translate(v = [5.75, 0, 14.75]) {
											rotate(a = [0, -90, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -1.5]) {
															linear_extrude(height = 3) {
																polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
															}
														}
													}
													union();
												}
											}
										}
										translate(v = [4.21, -3.0381799479017264, 14.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 11.85, r = 1.8);
											}
										}
										translate(v = [10.05, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [11.85, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -9.75]) {
											cylinder(h = 31.5, r = 2.625);
										}
										translate(v = [-15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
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
