$fn = 50;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.0, 0, 0]) {
							rotate(a = [0, 0, 180]) {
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
																											translate(v = [-23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [-68.22, -5.78, 0]) {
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
																											translate(v = [23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [67.22, -5.78, 0]) {
																												cube(size = [1, 11.56, 15.6]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-23.71, -12.51, 0]) {
																							cube(size = [47.42, 25.02, 15.6]);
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
																															translate(v = [-23.71, 0, -1.0]) {
																																cylinder(h = 17.6, r = 9.51);
																															}
																															translate(v = [-43.22, 0, -1.0]) {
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
																															translate(v = [23.71, 0, -1.0]) {
																																cylinder(h = 17.6, r = 9.51);
																															}
																															translate(v = [43.22, 0, -1.0]) {
																																cylinder(h = 17.6, r = 2.7800000000000002);
																															}
																														}
																														union();
																													}
																												}
																											}
																										}
																										translate(v = [-70.22, -2.7800000000000002, -1]) {
																											cube(size = [27.0, 5.5600000000000005, 17.6]);
																										}
																										translate(v = [43.22, -2.7800000000000002, -1]) {
																											cube(size = [27.0, 5.5600000000000005, 17.6]);
																										}
																									}
																									union() {
																										translate(v = [-136.44, -136.44, -2]) {
																											cube(size = [272.88, 272.88, 4.0]);
																										}
																									}
																								}
																							}
																						}
																						translate(v = [-136.44, -136.44, 3.0]) {
																							cube(size = [272.88, 272.88, 17.6]);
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
																											translate(v = [-23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [-68.22, -5.78, 0]) {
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
																											translate(v = [23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [67.22, -5.78, 0]) {
																												cube(size = [1, 11.56, 15.6]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-23.71, -12.51, 0]) {
																							cube(size = [47.42, 25.02, 15.6]);
																						}
																					}
																					union() {
																						translate(v = [-5.6, 12.51, 7.8]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -25.02]) {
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
																										translate(v = [0, 0, -25.02]) {
																											cylinder(h = 25.02, r = 1.5);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [5.6, 12.51, 7.8]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -25.02]) {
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
																										translate(v = [0, 0, -25.02]) {
																											cylinder(h = 25.02, r = 1.5);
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
																											translate(v = [-23.71, 0, -1.0]) {
																												cylinder(h = 17.6, r = 9.51);
																											}
																											translate(v = [-43.22, 0, -1.0]) {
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
																											translate(v = [23.71, 0, -1.0]) {
																												cylinder(h = 17.6, r = 9.51);
																											}
																											translate(v = [43.22, 0, -1.0]) {
																												cylinder(h = 17.6, r = 2.7800000000000002);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-70.22, -2.7800000000000002, -1]) {
																							cube(size = [27.0, 5.5600000000000005, 17.6]);
																						}
																						translate(v = [43.22, -2.7800000000000002, -1]) {
																							cube(size = [27.0, 5.5600000000000005, 17.6]);
																						}
																						translate(v = [-136.44, -0.25, -1]) {
																							cube(size = [272.88, 272.88, 17.6]);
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
																							translate(v = [-23.71, 0, 0.0]) {
																								cylinder(h = 18.6, r = 5.0);
																							}
																							translate(v = [-35.6, 0, 0.0]) {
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
																							translate(v = [23.71, 0, 0.0]) {
																								cylinder(h = 18.6, r = 5.0);
																							}
																							translate(v = [35.6, 0, 0.0]) {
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
													}
													union() {
														translate(v = [-553.76, -553.76, -1]) {
															cube(size = [553.76, 1107.52, 20.6]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [12.955000000000002, -24.009999999999998, 0]) {
															cube(size = [9.0, 13.499999999999998, 18.6]);
														}
													}
													union() {
														translate(v = [18.955000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		linear_extrude(height = 3.01) {
																			polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [12.455000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		cylinder(h = 8, r = 1.5);
																	}
																	union();
																}
															}
														}
														translate(v = [12.455000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union();
																	union();
																}
															}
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
						translate(v = [-1.0, 0, 0]) {
							rotate(a = [0, 0, 180]) {
								difference() {
									union() {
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
																							translate(v = [-23.71, 0, 0.0]) {
																								cylinder(h = 15.6, r = 12.51);
																							}
																							translate(v = [-68.22, -5.78, 0]) {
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
																							translate(v = [23.71, 0, 0.0]) {
																								cylinder(h = 15.6, r = 12.51);
																							}
																							translate(v = [67.22, -5.78, 0]) {
																								cube(size = [1, 11.56, 15.6]);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-23.71, -12.51, 0]) {
																			cube(size = [47.42, 25.02, 15.6]);
																		}
																	}
																	union() {
																		translate(v = [-5.6, 12.51, 7.8]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -25.02]) {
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
																						translate(v = [0, 0, -25.02]) {
																							cylinder(h = 25.02, r = 1.5);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [5.6, 12.51, 7.8]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -25.02]) {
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
																						translate(v = [0, 0, -25.02]) {
																							cylinder(h = 25.02, r = 1.5);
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
																							translate(v = [-23.71, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [-43.22, 0, -1.0]) {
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
																							translate(v = [23.71, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [43.22, 0, -1.0]) {
																								cylinder(h = 17.6, r = 2.7800000000000002);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-70.22, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [43.22, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [-136.44, -272.63, -1]) {
																			cube(size = [272.88, 272.88, 17.6]);
																		}
																		translate(v = [-136.44, -136.44, -1]) {
																			cube(size = [272.88, 272.88, 1.25]);
																		}
																		translate(v = [-272.48, -136.44, -1]) {
																			cube(size = [272.88, 272.88, 17.6]);
																		}
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [12.955000000000002, 10.51, 3.25]) {
																			cube(size = [9.0, 13.499999999999998, 15.350000000000001]);
																		}
																	}
																	union() {
																		translate(v = [18.955000000000002, 18.009999999999998, 8.75]) {
																			rotate(a = [0, 90, 0]) {
																				difference() {
																					union() {
																						cylinder(h = 3, r = 2.9);
																						translate(v = [0, 0, -8.0]) {
																							cylinder(h = 8, r = 1.5);
																						}
																					}
																					union();
																				}
																			}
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
						translate(v = [1.0, 0, 0]) {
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
																				difference() {
																					union() {
																						translate(v = [0, 0, 0]) {
																							rotate(a = [0, 0, 0]) {
																								hull() {
																									difference() {
																										union() {
																											translate(v = [-23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [-68.22, -5.78, 0]) {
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
																											translate(v = [23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [67.22, -5.78, 0]) {
																												cube(size = [1, 11.56, 15.6]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-23.71, -12.51, 0]) {
																							cube(size = [47.42, 25.02, 15.6]);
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
																															translate(v = [-23.71, 0, -1.0]) {
																																cylinder(h = 17.6, r = 9.51);
																															}
																															translate(v = [-43.22, 0, -1.0]) {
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
																															translate(v = [23.71, 0, -1.0]) {
																																cylinder(h = 17.6, r = 9.51);
																															}
																															translate(v = [43.22, 0, -1.0]) {
																																cylinder(h = 17.6, r = 2.7800000000000002);
																															}
																														}
																														union();
																													}
																												}
																											}
																										}
																										translate(v = [-70.22, -2.7800000000000002, -1]) {
																											cube(size = [27.0, 5.5600000000000005, 17.6]);
																										}
																										translate(v = [43.22, -2.7800000000000002, -1]) {
																											cube(size = [27.0, 5.5600000000000005, 17.6]);
																										}
																									}
																									union() {
																										translate(v = [-136.44, -136.44, -2]) {
																											cube(size = [272.88, 272.88, 4.0]);
																										}
																									}
																								}
																							}
																						}
																						translate(v = [-136.44, -136.44, 3.0]) {
																							cube(size = [272.88, 272.88, 17.6]);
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
																											translate(v = [-23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [-68.22, -5.78, 0]) {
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
																											translate(v = [23.71, 0, 0.0]) {
																												cylinder(h = 15.6, r = 12.51);
																											}
																											translate(v = [67.22, -5.78, 0]) {
																												cube(size = [1, 11.56, 15.6]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-23.71, -12.51, 0]) {
																							cube(size = [47.42, 25.02, 15.6]);
																						}
																					}
																					union() {
																						translate(v = [-5.6, 12.51, 7.8]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -25.02]) {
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
																										translate(v = [0, 0, -25.02]) {
																											cylinder(h = 25.02, r = 1.5);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [5.6, 12.51, 7.8]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -25.02]) {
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
																										translate(v = [0, 0, -25.02]) {
																											cylinder(h = 25.02, r = 1.5);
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
																											translate(v = [-23.71, 0, -1.0]) {
																												cylinder(h = 17.6, r = 9.51);
																											}
																											translate(v = [-43.22, 0, -1.0]) {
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
																											translate(v = [23.71, 0, -1.0]) {
																												cylinder(h = 17.6, r = 9.51);
																											}
																											translate(v = [43.22, 0, -1.0]) {
																												cylinder(h = 17.6, r = 2.7800000000000002);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-70.22, -2.7800000000000002, -1]) {
																							cube(size = [27.0, 5.5600000000000005, 17.6]);
																						}
																						translate(v = [43.22, -2.7800000000000002, -1]) {
																							cube(size = [27.0, 5.5600000000000005, 17.6]);
																						}
																						translate(v = [-136.44, -0.25, -1]) {
																							cube(size = [272.88, 272.88, 17.6]);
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
																							translate(v = [-23.71, 0, 0.0]) {
																								cylinder(h = 18.6, r = 5.0);
																							}
																							translate(v = [-35.6, 0, 0.0]) {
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
																							translate(v = [23.71, 0, 0.0]) {
																								cylinder(h = 18.6, r = 5.0);
																							}
																							translate(v = [35.6, 0, 0.0]) {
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
													}
													union() {
														translate(v = [-553.76, -553.76, -1]) {
															cube(size = [553.76, 1107.52, 20.6]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [12.955000000000002, -24.009999999999998, 0]) {
															cube(size = [9.0, 13.499999999999998, 18.6]);
														}
													}
													union() {
														translate(v = [18.955000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		linear_extrude(height = 3.01) {
																			polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [12.455000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		cylinder(h = 8, r = 1.5);
																	}
																	union();
																}
															}
														}
														translate(v = [12.455000000000002, -18.009999999999998, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union();
																	union();
																}
															}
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
						translate(v = [1.0, 0, 0]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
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
																							translate(v = [-23.71, 0, 0.0]) {
																								cylinder(h = 15.6, r = 12.51);
																							}
																							translate(v = [-68.22, -5.78, 0]) {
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
																							translate(v = [23.71, 0, 0.0]) {
																								cylinder(h = 15.6, r = 12.51);
																							}
																							translate(v = [67.22, -5.78, 0]) {
																								cube(size = [1, 11.56, 15.6]);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-23.71, -12.51, 0]) {
																			cube(size = [47.42, 25.02, 15.6]);
																		}
																	}
																	union() {
																		translate(v = [-5.6, 12.51, 7.8]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -25.02]) {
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
																						translate(v = [0, 0, -25.02]) {
																							cylinder(h = 25.02, r = 1.5);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [5.6, 12.51, 7.8]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -25.02]) {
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
																						translate(v = [0, 0, -25.02]) {
																							cylinder(h = 25.02, r = 1.5);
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
																							translate(v = [-23.71, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [-43.22, 0, -1.0]) {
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
																							translate(v = [23.71, 0, -1.0]) {
																								cylinder(h = 17.6, r = 9.51);
																							}
																							translate(v = [43.22, 0, -1.0]) {
																								cylinder(h = 17.6, r = 2.7800000000000002);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-70.22, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [43.22, -2.7800000000000002, -1]) {
																			cube(size = [27.0, 5.5600000000000005, 17.6]);
																		}
																		translate(v = [-136.44, -272.63, -1]) {
																			cube(size = [272.88, 272.88, 17.6]);
																		}
																		translate(v = [-136.44, -136.44, -1]) {
																			cube(size = [272.88, 272.88, 1.25]);
																		}
																		translate(v = [-272.48, -136.44, -1]) {
																			cube(size = [272.88, 272.88, 17.6]);
																		}
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [12.955000000000002, 10.51, 3.25]) {
																			cube(size = [9.0, 13.499999999999998, 15.350000000000001]);
																		}
																	}
																	union() {
																		translate(v = [18.955000000000002, 18.009999999999998, 8.75]) {
																			rotate(a = [0, 90, 0]) {
																				difference() {
																					union() {
																						cylinder(h = 3, r = 2.9);
																						translate(v = [0, 0, -8.0]) {
																							cylinder(h = 8, r = 1.5);
																						}
																					}
																					union();
																				}
																			}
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
			}
		}
	}
	union();
}
