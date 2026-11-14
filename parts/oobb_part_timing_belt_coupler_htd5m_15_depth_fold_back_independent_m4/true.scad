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
																			translate(v = [-25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-70.42, -5.78, 0]) {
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
																			translate(v = [25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [69.42, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-25.91, -12.51, 0]) {
															cube(size = [51.82, 25.02, 15.6]);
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
																							translate(v = [-25.91, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [-45.42, 0, -1.0]) {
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
																							translate(v = [25.91, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [45.42, 0, -1.0]) {
																								cylinder(h = 17.6, r = 2.7800000000000002);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-72.42, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [45.42, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																	}
																	union() {
																		translate(v = [-140.84, -140.84, -2]) {
																			cube(size = [281.68, 281.68, 4.0]);
																		}
																	}
																}
															}
														}
														translate(v = [-140.84, -140.84, 3.0]) {
															cube(size = [281.68, 281.68, 17.6]);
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
																			translate(v = [-25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-70.42, -5.78, 0]) {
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
																			translate(v = [25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [69.42, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-25.91, -12.51, 0]) {
															cube(size = [51.82, 25.02, 15.6]);
														}
													}
													union() {
														translate(v = [-6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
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
																			translate(v = [-25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [-45.42, 0, -1.0]) {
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
																			translate(v = [25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [45.42, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-72.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [45.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [-140.84, -0.25, -1]) {
															cube(size = [281.68, 281.68, 17.6]);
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
															translate(v = [-25.91, 0, 0.0]) {
																cylinder(h = 18.6, r = 5.0);
															}
															translate(v = [-37.800000000000004, 0, 0.0]) {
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
															translate(v = [25.91, 0, 0.0]) {
																cylinder(h = 18.6, r = 5.0);
															}
															translate(v = [37.800000000000004, 0, 0.0]) {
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
																			translate(v = [-25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-70.42, -5.78, 0]) {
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
																			translate(v = [25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [69.42, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-25.91, -12.51, 0]) {
															cube(size = [51.82, 25.02, 15.6]);
														}
													}
													union() {
														translate(v = [-6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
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
																			translate(v = [-25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [-45.42, 0, -1.0]) {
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
																			translate(v = [25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [45.42, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-72.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [45.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [-140.84, -281.43, -1]) {
															cube(size = [281.68, 281.68, 17.6]);
														}
														translate(v = [-140.84, -140.84, -1]) {
															cube(size = [281.68, 281.68, 1.25]);
														}
														translate(v = [-0.4000000000000057, -140.84, -1]) {
															cube(size = [281.68, 281.68, 17.6]);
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
																			translate(v = [-25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [-70.42, -5.78, 0]) {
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
																			translate(v = [25.91, 0, 0.0]) {
																				cylinder(h = 15.6, r = 12.51);
																			}
																			translate(v = [69.42, -5.78, 0]) {
																				cube(size = [1, 11.56, 15.6]);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-25.91, -12.51, 0]) {
															cube(size = [51.82, 25.02, 15.6]);
														}
													}
													union() {
														translate(v = [-6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [6.7, 12.51, 7.8]) {
															rotate(a = [-90, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [0, 0, -25.02]) {
																			rotate(a = [0, 0, 0]) {
																				difference() {
																					union() {
																						linear_extrude(height = 3.2) {
																							polygon(points = [[4.039, 0.0], [2.0195000000000003, 3.4978766058853474], [-2.019499999999999, 3.497876605885348], [-4.039, 4.946348421756159e-16], [-2.0195000000000016, -3.497876605885347], [2.019499999999997, -3.497876605885349]]);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [0, 0, -2.3]) {
																			cylinder(h = 2.3, r1 = 2.0, r2 = 4.1);
																		}
																		translate(v = [0, 0, -25.02]) {
																			cylinder(h = 25.02, r = 2.0);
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
																			translate(v = [-25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [-45.42, 0, -1.0]) {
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
																			translate(v = [25.91, 0, -1.0]) {
																				cylinder(h = 17.6, r = 9.51);
																			}
																			translate(v = [45.42, 0, -1.0]) {
																				cylinder(h = 17.6, r = 2.7800000000000002);
																			}
																		}
																		union();
																	}
																}
															}
														}
														translate(v = [-72.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [45.42, -2.7800000000000002, -1]) {
															cube(size = [27.0, 5.5600000000000005, 17.6]);
														}
														translate(v = [-140.84, -281.43, -1]) {
															cube(size = [281.68, 281.68, 17.6]);
														}
														translate(v = [-140.84, -140.84, -1]) {
															cube(size = [281.68, 281.68, 1.25]);
														}
														translate(v = [-281.28, -140.84, -1]) {
															cube(size = [281.68, 281.68, 17.6]);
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
