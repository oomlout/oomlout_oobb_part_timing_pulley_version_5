$fn = 50;

use <pulley_gt2.scad>;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -4.75]) {
							pulley_gt2(depth = 9.5, number_of_teeth = 144, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
						}
						translate(v = [0, 0, -5.75]) {
							cylinder(h = 1.0, r = 46.58262361046586);
						}
						translate(v = [0, 0, 4.75]) {
							cylinder(h = 1.0, r = 46.58262361046586);
						}
					}
					union() {
						translate(v = [5.550788232314398, 5.550788232314398, 5.75]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.8);
										}
										translate(v = [0, 0, -1.7]) {
											cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [-5.550788232314397, 5.550788232314398, -5.75]) {
							rotate(a = [180, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.8);
										}
										translate(v = [0, 0, -1.7]) {
											cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [-5.550788232314399, -5.550788232314397, 5.75]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.8);
										}
										translate(v = [0, 0, -1.7]) {
											cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [5.550788232314397, -5.550788232314399, -5.75]) {
							rotate(a = [180, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														linear_extrude(height = 2.5) {
															polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
														}
													}
													union();
												}
											}
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.8);
										}
										translate(v = [0, 0, -1.7]) {
											cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
										}
										translate(v = [0, 0, -11.5]) {
											cylinder(h = 11.5, r = 1.5);
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, -6.75]) {
							cylinder(h = 13.5, r = 3.25);
						}
						translate(v = [-37.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-37.5, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-37.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-37.5, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-37.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-30.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-30.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-30.0, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-30.0, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-22.5, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, -37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-15.0, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-15.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-15.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-15.0, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [-15.0, 37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, -37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-7.5, 37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, -37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [0.0, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [0.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [0.0, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [0.0, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [0.0, 37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, -37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [7.5, 37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, -37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [15.0, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [15.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [15.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [15.0, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [15.0, 37.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [22.5, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, -30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, -22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [30.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [30.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 3.0);
						}
						translate(v = [30.0, 22.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [30.0, 30.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [37.5, -15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [37.5, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [37.5, 0.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [37.5, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [37.5, 15.0, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
					}
				}
			}
		}
	}
	union();
}
