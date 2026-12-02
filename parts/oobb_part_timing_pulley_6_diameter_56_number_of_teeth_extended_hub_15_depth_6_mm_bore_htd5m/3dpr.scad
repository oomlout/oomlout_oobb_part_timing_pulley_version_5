$fn = 50;

use <pulley_htd5m.scad>;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, 0]) {
							rotate(a = [180, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -7.75]) {
											pulley_htd5m(depth = 15.5, number_of_teeth = 56, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
										}
										translate(v = [0, 0, -8.75]) {
											cylinder(h = 1.0, r = 44.991884065730694);
										}
										translate(v = [0, 0, 7.75]) {
											cylinder(h = 1.0, r = 44.991884065730694);
										}
										translate(v = [0, 0, 8.75]) {
											cylinder(h = 12, r = 14.0);
										}
									}
									union() {
										translate(v = [6.25, 0, 14.75]) {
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
										translate(v = [13.152186130069786, 13.152186130069786, 8.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-13.152186130069785, 13.152186130069786, -8.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-13.152186130069788, -13.152186130069785, 8.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [13.152186130069781, -13.152186130069788, -8.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [4.71, -3.0381799479017264, 14.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 12.35, r = 1.8);
											}
										}
										translate(v = [10.55, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [12.35, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -9.75]) {
											cylinder(h = 31.5, r = 3.125);
										}
										translate(v = [-37.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-37.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-37.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-15.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-7.5, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [0.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [0.0, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [15.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [22.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-109.98376813146139, -109.98376813146139, 0]) {
											cube(size = [219.96753626292278, 219.96753626292278, 109.98376813146139]);
										}
									}
								}
							}
						}
						translate(v = [99.98376813146139, 0, 0]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, -7.75]) {
											pulley_htd5m(depth = 15.5, number_of_teeth = 56, tooth_depth_clearance = 0.0, tooth_width_clearance = 0.2);
										}
										translate(v = [0, 0, -8.75]) {
											cylinder(h = 1.0, r = 44.991884065730694);
										}
										translate(v = [0, 0, 7.75]) {
											cylinder(h = 1.0, r = 44.991884065730694);
										}
										translate(v = [0, 0, 8.75]) {
											cylinder(h = 12, r = 14.0);
										}
									}
									union() {
										translate(v = [6.25, 0, 14.75]) {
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
										translate(v = [13.152186130069786, 13.152186130069786, 8.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-13.152186130069785, 13.152186130069786, -8.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-13.152186130069788, -13.152186130069785, 8.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [13.152186130069781, -13.152186130069788, -8.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		linear_extrude(height = 2.5) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 2.5]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 2.8]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.8);
														}
														translate(v = [0, 0, -17.5]) {
															cylinder(h = 17.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [4.71, -3.0381799479017264, 14.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 12.35, r = 1.8);
											}
										}
										translate(v = [10.55, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [12.35, 0, 14.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -9.75]) {
											cylinder(h = 31.5, r = 3.125);
										}
										translate(v = [-37.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-37.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-37.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-30.0, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-30.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-22.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-15.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-15.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [-7.5, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-7.5, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [0.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [0.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [0.0, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [7.5, 37.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [15.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [15.0, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [22.5, -30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [22.5, 30.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, -22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, -15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [30.0, 15.0, -9.75]) {
											cylinder(h = 19.5, r = 3.25);
										}
										translate(v = [30.0, 22.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, -7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, 0.0, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [37.5, 7.5, -9.75]) {
											cylinder(h = 19.5, r = 1.8);
										}
										translate(v = [-109.98376813146139, -109.98376813146139, -109.98376813146139]) {
											cube(size = [219.96753626292278, 219.96753626292278, 109.98376813146139]);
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
