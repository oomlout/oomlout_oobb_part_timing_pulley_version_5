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
												polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
											}
										}
									}
									union();
								}
							}
						}
						translate(v = [13.152186130069786, 13.152186130069786, 5.75]) {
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
						translate(v = [-13.152186130069785, 13.152186130069786, -5.75]) {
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
						translate(v = [-13.152186130069788, -13.152186130069785, 5.75]) {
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
						translate(v = [13.152186130069781, -13.152186130069788, -5.75]) {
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
						translate(v = [-15.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [-15.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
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
						translate(v = [15.0, -7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
						}
						translate(v = [15.0, 7.5, -6.75]) {
							cylinder(h = 13.5, r = 1.5);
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
