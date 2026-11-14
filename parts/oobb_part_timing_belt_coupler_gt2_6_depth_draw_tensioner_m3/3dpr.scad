$fn = 50;

difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-4.0, 0, 0]) {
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
																											translate(v = [-18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [-36.64, -4.140000000000001, 0]) {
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
																											translate(v = [18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [35.64, -4.140000000000001, 0]) {
																												cube(size = [1, 8.280000000000001, 12.182337649086286]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-18.419999999999998, -7.22, 0]) {
																							cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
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
																															translate(v = [-18.419999999999998, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 4.22);
																															}
																															translate(v = [-26.639999999999997, 0, -1.0]) {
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
																															translate(v = [18.419999999999998, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 4.22);
																															}
																															translate(v = [26.639999999999997, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																															}
																														}
																														union();
																													}
																												}
																											}
																										}
																										translate(v = [-38.64, -1.1400000000000001, -1]) {
																											cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																										}
																										translate(v = [26.64, -1.1400000000000001, -1]) {
																											cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																										}
																									}
																									union() {
																										translate(v = [-73.28, -73.28, -2]) {
																											cube(size = [146.56, 146.56, 4.0]);
																										}
																									}
																								}
																							}
																						}
																						translate(v = [-73.28, -73.28, 3.0]) {
																							cube(size = [146.56, 146.56, 14.182337649086286]);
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
																											translate(v = [-18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [-36.64, -4.140000000000001, 0]) {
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
																											translate(v = [18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [35.64, -4.140000000000001, 0]) {
																												cube(size = [1, 8.280000000000001, 12.182337649086286]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-18.419999999999998, -7.22, 0]) {
																							cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
																						}
																					}
																					union() {
																						translate(v = [-5.6, 7.22, 6.091168824543143]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -14.44]) {
																											rotate(a = [0, 0, 0]) {
																												difference() {
																													union() {
																														linear_extrude(height = 3) {
																															polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																														}
																														translate(v = [-1.75, -3.25, -0.3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, -0.6]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																														translate(v = [-1.75, -3.25, 3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, 3.3]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																													}
																													union();
																												}
																											}
																										}
																										translate(v = [0, 0, -1.9]) {
																											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																										}
																										translate(v = [0, 0, -14.44]) {
																											cylinder(h = 14.44, r = 1.8);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [5.6, 7.22, 6.091168824543143]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -14.44]) {
																											rotate(a = [0, 0, 0]) {
																												difference() {
																													union() {
																														linear_extrude(height = 3) {
																															polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																														}
																														translate(v = [-1.75, -3.25, -0.3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, -0.6]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																														translate(v = [-1.75, -3.25, 3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, 3.3]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																													}
																													union();
																												}
																											}
																										}
																										translate(v = [0, 0, -1.9]) {
																											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																										}
																										translate(v = [0, 0, -14.44]) {
																											cylinder(h = 14.44, r = 1.8);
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
																											translate(v = [-18.419999999999998, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 4.22);
																											}
																											translate(v = [-26.639999999999997, 0, -1.0]) {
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
																											translate(v = [18.419999999999998, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 4.22);
																											}
																											translate(v = [26.639999999999997, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-38.64, -1.1400000000000001, -1]) {
																							cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																						}
																						translate(v = [26.64, -1.1400000000000001, -1]) {
																							cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																						}
																						translate(v = [-73.28, -0.25, -1]) {
																							cube(size = [146.56, 146.56, 14.182337649086286]);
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
																							translate(v = [-18.419999999999998, 0, 0.0]) {
																								cylinder(h = 15.182337649086286, r = 2.0);
																							}
																							translate(v = [-23.599999999999998, 0, 0.0]) {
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
																							translate(v = [18.419999999999998, 0, 0.0]) {
																								cylinder(h = 15.182337649086286, r = 2.0);
																							}
																							translate(v = [23.599999999999998, 0, 0.0]) {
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
													}
													union() {
														translate(v = [-317.12, -317.12, -1]) {
															cube(size = [317.12, 634.24, 17.182337649086286]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [10.309999999999999, -18.72, 0]) {
															cube(size = [9.0, 13.5, 15.182337649086286]);
														}
													}
													union() {
														translate(v = [9.809999999999999, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union();
																	union();
																}
															}
														}
														translate(v = [16.31, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		linear_extrude(height = 3.01) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 3.01]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 3.3099999999999996]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [9.809999999999999, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		cylinder(h = 8, r = 1.8);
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
						translate(v = [-4.0, 0, 0]) {
							rotate(a = [0, 0, 180]) {
								difference() {
									union() {
										translate(v = [0, 45.44, -3.25]) {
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
																							translate(v = [-18.419999999999998, 0, 0.0]) {
																								cylinder(h = 12.182337649086286, r = 7.22);
																							}
																							translate(v = [-36.64, -4.140000000000001, 0]) {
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
																							translate(v = [18.419999999999998, 0, 0.0]) {
																								cylinder(h = 12.182337649086286, r = 7.22);
																							}
																							translate(v = [35.64, -4.140000000000001, 0]) {
																								cube(size = [1, 8.280000000000001, 12.182337649086286]);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-18.419999999999998, -7.22, 0]) {
																			cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
																		}
																	}
																	union() {
																		translate(v = [-5.6, 7.22, 6.091168824543143]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -14.44]) {
																							rotate(a = [0, 0, 0]) {
																								difference() {
																									union() {
																										linear_extrude(height = 3) {
																											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																										}
																										translate(v = [-1.75, -3.25, -0.3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, -0.6]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																										translate(v = [-1.75, -3.25, 3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, 3.3]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [0, 0, -1.9]) {
																							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																						}
																						translate(v = [0, 0, -14.44]) {
																							cylinder(h = 14.44, r = 1.8);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [5.6, 7.22, 6.091168824543143]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -14.44]) {
																							rotate(a = [0, 0, 0]) {
																								difference() {
																									union() {
																										linear_extrude(height = 3) {
																											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																										}
																										translate(v = [-1.75, -3.25, -0.3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, -0.6]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																										translate(v = [-1.75, -3.25, 3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, 3.3]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [0, 0, -1.9]) {
																							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																						}
																						translate(v = [0, 0, -14.44]) {
																							cylinder(h = 14.44, r = 1.8);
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
																							translate(v = [-18.419999999999998, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [-26.639999999999997, 0, -1.0]) {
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
																							translate(v = [18.419999999999998, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [26.639999999999997, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-38.64, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																		translate(v = [26.64, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																		translate(v = [-73.28, -146.31, -1]) {
																			cube(size = [146.56, 146.56, 14.182337649086286]);
																		}
																		translate(v = [-73.28, -73.28, -1]) {
																			cube(size = [146.56, 146.56, 1.25]);
																		}
																		translate(v = [-146.16, -73.28, -1]) {
																			cube(size = [146.56, 146.56, 14.182337649086286]);
																		}
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [10.309999999999999, 5.22, 3.25]) {
																			cube(size = [9.0, 13.5, 11.932337649086286]);
																		}
																	}
																	union() {
																		translate(v = [16.31, 12.719999999999999, 8.75]) {
																			rotate(a = [0, 90, 0]) {
																				difference() {
																					union() {
																						cylinder(h = 3.2, r = 3.0);
																						translate(v = [0, 0, -8.0]) {
																							cylinder(h = 8, r = 1.8);
																						}
																						translate(v = [-1.75, -3.25, -0.3]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, -0.6]) {
																							cube(size = [3.5, 3.5, 0.3]);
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
						translate(v = [4.0, 0, 0]) {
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
																											translate(v = [-18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [-36.64, -4.140000000000001, 0]) {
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
																											translate(v = [18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [35.64, -4.140000000000001, 0]) {
																												cube(size = [1, 8.280000000000001, 12.182337649086286]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-18.419999999999998, -7.22, 0]) {
																							cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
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
																															translate(v = [-18.419999999999998, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 4.22);
																															}
																															translate(v = [-26.639999999999997, 0, -1.0]) {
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
																															translate(v = [18.419999999999998, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 4.22);
																															}
																															translate(v = [26.639999999999997, 0, -1.0]) {
																																cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																															}
																														}
																														union();
																													}
																												}
																											}
																										}
																										translate(v = [-38.64, -1.1400000000000001, -1]) {
																											cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																										}
																										translate(v = [26.64, -1.1400000000000001, -1]) {
																											cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																										}
																									}
																									union() {
																										translate(v = [-73.28, -73.28, -2]) {
																											cube(size = [146.56, 146.56, 4.0]);
																										}
																									}
																								}
																							}
																						}
																						translate(v = [-73.28, -73.28, 3.0]) {
																							cube(size = [146.56, 146.56, 14.182337649086286]);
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
																											translate(v = [-18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [-36.64, -4.140000000000001, 0]) {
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
																											translate(v = [18.419999999999998, 0, 0.0]) {
																												cylinder(h = 12.182337649086286, r = 7.22);
																											}
																											translate(v = [35.64, -4.140000000000001, 0]) {
																												cube(size = [1, 8.280000000000001, 12.182337649086286]);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-18.419999999999998, -7.22, 0]) {
																							cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
																						}
																					}
																					union() {
																						translate(v = [-5.6, 7.22, 6.091168824543143]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -14.44]) {
																											rotate(a = [0, 0, 0]) {
																												difference() {
																													union() {
																														linear_extrude(height = 3) {
																															polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																														}
																														translate(v = [-1.75, -3.25, -0.3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, -0.6]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																														translate(v = [-1.75, -3.25, 3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, 3.3]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																													}
																													union();
																												}
																											}
																										}
																										translate(v = [0, 0, -1.9]) {
																											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																										}
																										translate(v = [0, 0, -14.44]) {
																											cylinder(h = 14.44, r = 1.8);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [5.6, 7.22, 6.091168824543143]) {
																							rotate(a = [-90, 0, 0]) {
																								difference() {
																									union() {
																										translate(v = [0, 0, -14.44]) {
																											rotate(a = [0, 0, 0]) {
																												difference() {
																													union() {
																														linear_extrude(height = 3) {
																															polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																														}
																														translate(v = [-1.75, -3.25, -0.3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, -0.6]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																														translate(v = [-1.75, -3.25, 3]) {
																															cube(size = [3.5, 6.5, 0.3]);
																														}
																														translate(v = [-1.75, -1.75, 3.3]) {
																															cube(size = [3.5, 3.5, 0.3]);
																														}
																													}
																													union();
																												}
																											}
																										}
																										translate(v = [0, 0, -1.9]) {
																											cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																										}
																										translate(v = [0, 0, -14.44]) {
																											cylinder(h = 14.44, r = 1.8);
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
																											translate(v = [-18.419999999999998, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 4.22);
																											}
																											translate(v = [-26.639999999999997, 0, -1.0]) {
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
																											translate(v = [18.419999999999998, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 4.22);
																											}
																											translate(v = [26.639999999999997, 0, -1.0]) {
																												cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																											}
																										}
																										union();
																									}
																								}
																							}
																						}
																						translate(v = [-38.64, -1.1400000000000001, -1]) {
																							cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																						}
																						translate(v = [26.64, -1.1400000000000001, -1]) {
																							cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																						}
																						translate(v = [-73.28, -0.25, -1]) {
																							cube(size = [146.56, 146.56, 14.182337649086286]);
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
																							translate(v = [-18.419999999999998, 0, 0.0]) {
																								cylinder(h = 15.182337649086286, r = 2.0);
																							}
																							translate(v = [-23.599999999999998, 0, 0.0]) {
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
																							translate(v = [18.419999999999998, 0, 0.0]) {
																								cylinder(h = 15.182337649086286, r = 2.0);
																							}
																							translate(v = [23.599999999999998, 0, 0.0]) {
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
													}
													union() {
														translate(v = [-317.12, -317.12, -1]) {
															cube(size = [317.12, 634.24, 17.182337649086286]);
														}
													}
												}
											}
										}
										translate(v = [0, 0, 0]) {
											rotate(a = [0, 0, 0]) {
												difference() {
													union() {
														translate(v = [10.309999999999999, -18.72, 0]) {
															cube(size = [9.0, 13.5, 15.182337649086286]);
														}
													}
													union() {
														translate(v = [9.809999999999999, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union();
																	union();
																}
															}
														}
														translate(v = [16.31, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		linear_extrude(height = 3.01) {
																			polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																		}
																		translate(v = [-1.75, -3.25, -0.3]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, -0.6]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																		translate(v = [-1.75, -3.25, 3.01]) {
																			cube(size = [3.5, 6.5, 0.3]);
																		}
																		translate(v = [-1.75, -1.75, 3.3099999999999996]) {
																			cube(size = [3.5, 3.5, 0.3]);
																		}
																	}
																	union();
																}
															}
														}
														translate(v = [9.809999999999999, -12.719999999999999, 8.75]) {
															rotate(a = [0, 90, 0]) {
																difference() {
																	union() {
																		cylinder(h = 8, r = 1.8);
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
						translate(v = [4.0, 0, 0]) {
							rotate(a = [0, 0, 0]) {
								difference() {
									union() {
										translate(v = [0, 45.44, -3.25]) {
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
																							translate(v = [-18.419999999999998, 0, 0.0]) {
																								cylinder(h = 12.182337649086286, r = 7.22);
																							}
																							translate(v = [-36.64, -4.140000000000001, 0]) {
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
																							translate(v = [18.419999999999998, 0, 0.0]) {
																								cylinder(h = 12.182337649086286, r = 7.22);
																							}
																							translate(v = [35.64, -4.140000000000001, 0]) {
																								cube(size = [1, 8.280000000000001, 12.182337649086286]);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-18.419999999999998, -7.22, 0]) {
																			cube(size = [36.839999999999996, 14.44, 12.182337649086286]);
																		}
																	}
																	union() {
																		translate(v = [-5.6, 7.22, 6.091168824543143]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -14.44]) {
																							rotate(a = [0, 0, 0]) {
																								difference() {
																									union() {
																										linear_extrude(height = 3) {
																											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																										}
																										translate(v = [-1.75, -3.25, -0.3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, -0.6]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																										translate(v = [-1.75, -3.25, 3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, 3.3]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [0, 0, -1.9]) {
																							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																						}
																						translate(v = [0, 0, -14.44]) {
																							cylinder(h = 14.44, r = 1.8);
																						}
																					}
																					union();
																				}
																			}
																		}
																		translate(v = [5.6, 7.22, 6.091168824543143]) {
																			rotate(a = [-90, 0, 0]) {
																				difference() {
																					union() {
																						translate(v = [0, 0, -14.44]) {
																							rotate(a = [0, 0, 0]) {
																								difference() {
																									union() {
																										linear_extrude(height = 3) {
																											polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
																										}
																										translate(v = [-1.75, -3.25, -0.3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, -0.6]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																										translate(v = [-1.75, -3.25, 3]) {
																											cube(size = [3.5, 6.5, 0.3]);
																										}
																										translate(v = [-1.75, -1.75, 3.3]) {
																											cube(size = [3.5, 3.5, 0.3]);
																										}
																									}
																									union();
																								}
																							}
																						}
																						translate(v = [0, 0, -1.9]) {
																							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
																						}
																						translate(v = [0, 0, -14.44]) {
																							cylinder(h = 14.44, r = 1.8);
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
																							translate(v = [-18.419999999999998, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [-26.639999999999997, 0, -1.0]) {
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
																							translate(v = [18.419999999999998, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 4.22);
																							}
																							translate(v = [26.639999999999997, 0, -1.0]) {
																								cylinder(h = 14.182337649086286, r = 1.1400000000000001);
																							}
																						}
																						union();
																					}
																				}
																			}
																		}
																		translate(v = [-38.64, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																		translate(v = [26.64, -1.1400000000000001, -1]) {
																			cube(size = [12.0, 2.2800000000000002, 14.182337649086286]);
																		}
																		translate(v = [-73.28, -146.31, -1]) {
																			cube(size = [146.56, 146.56, 14.182337649086286]);
																		}
																		translate(v = [-73.28, -73.28, -1]) {
																			cube(size = [146.56, 146.56, 1.25]);
																		}
																		translate(v = [-146.16, -73.28, -1]) {
																			cube(size = [146.56, 146.56, 14.182337649086286]);
																		}
																	}
																}
															}
														}
														translate(v = [0, 0, 0]) {
															rotate(a = [0, 0, 0]) {
																difference() {
																	union() {
																		translate(v = [10.309999999999999, 5.22, 3.25]) {
																			cube(size = [9.0, 13.5, 11.932337649086286]);
																		}
																	}
																	union() {
																		translate(v = [16.31, 12.719999999999999, 8.75]) {
																			rotate(a = [0, 90, 0]) {
																				difference() {
																					union() {
																						cylinder(h = 3.2, r = 3.0);
																						translate(v = [0, 0, -8.0]) {
																							cylinder(h = 8, r = 1.8);
																						}
																						translate(v = [-1.75, -3.25, -0.3]) {
																							cube(size = [3.5, 6.5, 0.3]);
																						}
																						translate(v = [-1.75, -1.75, -0.6]) {
																							cube(size = [3.5, 3.5, 0.3]);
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
