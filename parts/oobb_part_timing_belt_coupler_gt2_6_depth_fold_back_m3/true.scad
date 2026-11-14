$fn = 50;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, 0]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [-12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [-31.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [30.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-12.82, -7.22, 0]) {
															cube(size = [25.64, 14.44, 12.182337649086286]);
														}
													}
													union() {
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, 0]) {
																			rotate(a = [0, 0, 0]) {
																				hull() {
																					difference() {
																						union() {
																							translate(v = [-12.82, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [-21.04, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [0, 0, 0]) {
																			rotate(a = [0, 0, 0]) {
																				hull() {
																					difference() {
																						union() {
																							translate(v = [12.82, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [21.04, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-33.04, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																		translate(v = [21.04, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																	}
																	union() {
																		translate(v = [-62.08, -62.08, -2]) {
																			cube(size = [124.16, 124.16, 4.0]);
																		}
																	}
																}
															}
														}
														translate(v = [-62.08, -62.08, 3.0]) {
															cube(size = [124.16, 124.16, 14.182337649086286]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 3.0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [-12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [-31.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [30.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-12.82, -7.22, 0]) {
															cube(size = [25.64, 14.44, 12.182337649086286]);
														}
													}
													union() {
														translate(v = [0, 7.22, 6.091168824543143]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -14.44]) {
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
																		translate(v = [0, 0, -1.7]) {
																			cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
																		}
																		translate(v = [0, 0, -14.44]) {
																			cylinder(h = 14.44, r = 1.5);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [-12.82, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 4.22);
																			}
																			translate(v = [-21.04, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [12.82, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 4.22);
																			}
																			translate(v = [21.04, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-33.04, -1.1400000000000001, -1]) {
															cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
														}
														translate(v = [21.04, -1.1400000000000001, -1]) {
															cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
														}
														translate(v = [-62.08, -0.25, -1]) {
															cube(size = [124.16, 124.16, 14.182337649086286]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												hull() {
													difference() {
														union() {
															translate(v = [-12.82, 0, 0.0]) {
																cylinder(h = 15.182337649086286, r = 2.0);
															}
															translate(v = [-18.0, 0, 0.0]) {
																cylinder(h = 15.182337649086286, r = 0.25);
															}
														}
														union();
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												hull() {
													difference() {
														union() {
															translate(v = [12.82, 0, 0.0]) {
																cylinder(h = 15.182337649086286, r = 2.0);
															}
															translate(v = [18.0, 0, 0.0]) {
																cylinder(h = 15.182337649086286, r = 0.25);
															}
														}
														union();
													}
												}
											}
										}
									}
									union();
								}
							}
						}
						translate(v = [0, 0, 0]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 0, 3.0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [-12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [-31.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [12.82, 0, 0.0]) {
																				cylinder(h = 12.182337649086286, r = 7.22);
																			}
																			translate(v = [30.04, -4.140000000000001, 0]) {
																				cube(size = [1, 8.280000000000001, 12.182337649086286]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-12.82, -7.22, 0]) {
															cube(size = [25.64, 14.44, 12.182337649086286]);
														}
													}
													union() {
														translate(v = [0, 7.22, 6.091168824543143]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -14.44]) {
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
																		translate(v = [0, 0, -1.7]) {
																			cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
																		}
																		translate(v = [0, 0, -14.44]) {
																			cylinder(h = 14.44, r = 1.5);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [-12.82, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 4.22);
																			}
																			translate(v = [-21.04, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																hull() {
																	difference() {
																		union() {
																			translate(v = [12.82, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 4.22);
																			}
																			translate(v = [21.04, 0, -1.0]) {
																				cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-33.04, -1.1400000000000001, -1]) {
															cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
														}
														translate(v = [21.04, -1.1400000000000001, -1]) {
															cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
														}
														translate(v = [-62.08, -123.91, -1]) {
															cube(size = [124.16, 124.16, 14.182337649086286]);
														}
														translate(v = [-62.08, -62.08, -1]) {
															cube(size = [124.16, 124.16, 1.25]);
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
			}
		}
	}
	union();
}
