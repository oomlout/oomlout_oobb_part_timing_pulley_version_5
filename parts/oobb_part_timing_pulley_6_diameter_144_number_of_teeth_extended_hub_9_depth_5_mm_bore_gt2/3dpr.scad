$fn = 50;

use <pulley_gt2.scad>;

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
											cylinder(h = 12, r = 13.5);
										}
									}
									union() {
										translate(v = [5.75, 0, 11.75]) {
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
										translate(v = [12.798632739476512, 12.798632739476512, 5.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-12.79863273947651, 12.798632739476512, -5.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-12.798632739476513, -12.79863273947651, 5.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [12.798632739476508, -12.798632739476513, -5.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [4.21, -3.0381799479017264, 11.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 11.85, r = 1.8);
											}
										}
										translate(v = [10.05, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [11.85, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -6.75]) {
											cylinder(h = 25.5, r = 2.625);
										}
										translate(v = [-37.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-15.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-15.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [0.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [0.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [15.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [15.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-113.16524722093172, -113.16524722093172, 0]) {
											cube(size = [226.33049444186344, 226.33049444186344, 113.16524722093172]);
										}
									}
								}
							}
						}
						translate(v = [103.16524722093172, 0, 0]) {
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
											cylinder(h = 12, r = 13.5);
										}
									}
									union() {
										translate(v = [5.75, 0, 11.75]) {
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
										translate(v = [12.798632739476512, 12.798632739476512, 5.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-12.79863273947651, 12.798632739476512, -5.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [-12.798632739476513, -12.79863273947651, 5.75]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [12.798632739476508, -12.798632739476513, -5.75]) {
											rotate(a = [180, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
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
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
														translate(v = [0, 0, -1.9]) {
															cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.8);
														}
														translate(v = [0, 0, -11.5]) {
															cylinder(h = 11.5, r = 1.5);
														}
													}
													union();
												}
											}
										}
										translate(v = [4.21, -3.0381799479017264, 11.75]) {
											cube(size = [3.08, 6.076359895803453, 12]);
										}
										translate(v = [0, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 11.85, r = 1.8);
											}
										}
										translate(v = [10.05, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 1.8, r1 = 1.8, r2 = 3.6);
											}
										}
										translate(v = [11.85, 0, 11.75]) {
											rotate(a = [0, 90, 0]) {
												cylinder(h = 2.6500000000000004, r = 3.6);
											}
										}
										translate(v = [0, 0, -6.75]) {
											cylinder(h = 25.5, r = 2.625);
										}
										translate(v = [-37.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-37.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-30.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-30.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-22.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-15.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-15.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [-15.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-7.5, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [0.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [0.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [0.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [7.5, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [15.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [15.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [15.0, 37.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [22.5, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 3.25);
										}
										translate(v = [30.0, 22.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [30.0, 30.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, -15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, -7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 0.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 7.5, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [37.5, 15.0, -6.75]) {
											cylinder(h = 13.5, r = 1.8);
										}
										translate(v = [-113.16524722093172, -113.16524722093172, -113.16524722093172]) {
											cube(size = [226.33049444186344, 226.33049444186344, 113.16524722093172]);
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
