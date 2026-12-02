$fn = 50;

use <pulley_gt2.scad>;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, 5.75]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -4.75]) {
											pulley_gt2(depth = 9.5, number_of_teeth = 72, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
										}
										translate(v = [0, 0, -5.75]) {
											cylinder(h = 1.0, r = 23.664311805232927);
										}
										translate(v = [0, 0, 4.75]) {
											cylinder(h = 1.0, r = 23.664311805232927);
										}
										translate(v = [0, 0, 5.75]) {
											cylinder(h = 12, r = 14.0);
										}
									}
									union() {
										translate(v = [6.25, 0, 11.75]) {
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
										translate(v = [4.71, -3.0381799479017264, 11.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 12.35, r = 1.8);
											}
										}
										translate(v = [10.55, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [12.35, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -6.75]) {
											cylinder(h = 25.5, r = 3.125);
										}
										translate(v = [-15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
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
