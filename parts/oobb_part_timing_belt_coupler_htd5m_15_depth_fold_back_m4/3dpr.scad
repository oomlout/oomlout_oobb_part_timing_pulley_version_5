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
																			translate(v = [-19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-63.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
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
																			translate(v = [19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [62.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-19.21, -12.51, 0]) {
															cube(size = [38.42, 25.02, 15.6]);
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
																							translate(v = [-19.21, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [-38.72, 0, -1.0]) {
																								cylinder(h = 17.6, r = 2.7800000000000002);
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
																							translate(v = [19.21, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [38.72, 0, -1.0]) {
																								cylinder(h = 17.6, r = 2.7800000000000002);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-65.72, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [38.72, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																	}
																	union() {
																		translate(v = [-127.44, -127.44, -2]) {
																			cube(size = [254.88, 254.88, 4.0]);
																		}
																	}
																}
															}
														}
														translate(v = [-127.44, -127.44, 3.0]) {
															cube(size = [254.88, 254.88, 17.6]);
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
																			translate(v = [-19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-63.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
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
																			translate(v = [19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [62.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-19.21, -12.51, 0]) {
															cube(size = [38.42, 25.02, 15.6]);
														}
													}
													union() {
														translate(v = [0, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.5) {
																							polygon(points = [[4.2698, 0.0], [2.1349000000000005, 3.697755269078796], [-2.134899999999999, 3.6977552690787965], [-4.2698, 5.228996902999369e-16], [-2.134900000000002, -3.6977552690787956], [2.1348999999999974, -3.697755269078798]]);
																						}
																						translate(v = [-1.75, -3.25, -0.3]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, -0.6]) {
																							cube(size = [3.5, 3.5, 0.3]);
																						}
																						translate(v = [-1.75, -3.25, 3.5]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, 3.8]) {
																							cube(size = [3.5, 3.5, 0.3]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.5]) {
																			cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.25);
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
																			translate(v = [-19.21, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [-38.72, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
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
																			translate(v = [19.21, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [38.72, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-65.72, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [38.72, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [-127.44, -0.25, -1]) {
															cube(size = [254.88, 254.88, 17.6]);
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
															translate(v = [-19.21, 0, 0.0]) {
																cylinder(h = 18.6, r = 5.0);
															}
															translate(v = [-31.099999999999998, 0, 0.0]) {
																cylinder(h = 18.6, r = 0.25);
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
															translate(v = [19.21, 0, 0.0]) {
																cylinder(h = 18.6, r = 5.0);
															}
															translate(v = [31.099999999999998, 0, 0.0]) {
																cylinder(h = 18.6, r = 0.25);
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
						translate(v = [0, 33.019999999999996, -3.25]) {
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
																			translate(v = [-19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-63.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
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
																			translate(v = [19.21, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [62.72, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-19.21, -12.51, 0]) {
															cube(size = [38.42, 25.02, 15.6]);
														}
													}
													union() {
														translate(v = [0, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.5) {
																							polygon(points = [[4.2698, 0.0], [2.1349000000000005, 3.697755269078796], [-2.134899999999999, 3.6977552690787965], [-4.2698, 5.228996902999369e-16], [-2.134900000000002, -3.6977552690787956], [2.1348999999999974, -3.697755269078798]]);
																						}
																						translate(v = [-1.75, -3.25, -0.3]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, -0.6]) {
																							cube(size = [3.5, 3.5, 0.3]);
																						}
																						translate(v = [-1.75, -3.25, 3.5]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, 3.8]) {
																							cube(size = [3.5, 3.5, 0.3]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.5]) {
																			cylinder(h = 2.5, r1 = 2.25, r2 = 4.7);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.25);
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
																			translate(v = [-19.21, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [-38.72, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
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
																			translate(v = [19.21, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [38.72, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-65.72, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [38.72, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [-127.44, -254.63, -1]) {
															cube(size = [254.88, 254.88, 17.6]);
														}
														translate(v = [-127.44, -127.44, -1]) {
															cube(size = [254.88, 254.88, 1.25]);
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
