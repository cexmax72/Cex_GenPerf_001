{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			40,
			60,
			1320,
			820
		],
		"default_fontsize": 12,
		"gridsize": [
			15,
			15
		],
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"text": "Cex_GenPerf_001",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						10,
						300,
						20
					],
					"fontsize": 20,
					"id": "obj-1",
					"presentation": 1,
					"presentation_rect": [
						10,
						6,
						220,
						29
					]
				}
			},
			{
				"box": {
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						20,
						90,
						24,
						24
					],
					"id": "obj-2",
					"presentation": 1,
					"presentation_rect": [
						240,
						10,
						24,
						24
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Play",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						68,
						40,
						20
					],
					"id": "obj-3",
					"presentation": 1,
					"presentation_rect": [
						266,
						12,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						60,
						90,
						45,
						22
					],
					"minimum": 20,
					"maximum": 300,
					"id": "obj-4",
					"presentation": 1,
					"presentation_rect": [
						306,
						10,
						50,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "BPM",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						112,
						90,
						40,
						20
					],
					"id": "obj-5",
					"presentation": 1,
					"presentation_rect": [
						358,
						12,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "reset",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						160,
						90,
						49,
						22
					],
					"id": "obj-6",
					"presentation": 1,
					"presentation_rect": [
						400,
						10,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "dump",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						220,
						90,
						42,
						22
					],
					"id": "obj-7"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "expr 15000./$f1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						60,
						125,
						117,
						22
					],
					"id": "obj-8"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 125",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						160,
						75,
						22
					],
					"id": "obj-9"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend steptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						160,
						160,
						124,
						22
					],
					"id": "obj-10"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Root",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						195,
						40,
						20
					],
					"id": "obj-11",
					"presentation": 1,
					"presentation_rect": [
						10,
						46,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						20,
						215,
						300,
						20
					],
					"varname": "root",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"C",
								"C#",
								"D",
								"D#",
								"E",
								"F",
								"F#",
								"G",
								"G#",
								"A",
								"A#",
								"B"
							],
							"parameter_longname": "root",
							"parameter_shortname": "root",
							"parameter_type": 2,
							"parameter_mmax": 11,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-12",
					"presentation": 1,
					"presentation_rect": [
						50,
						46,
						330,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "g root $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						240,
						77,
						22
					],
					"id": "obj-13"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Scala",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						340,
						195,
						40,
						20
					],
					"id": "obj-14",
					"presentation": 1,
					"presentation_rect": [
						395,
						46,
						45,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						340,
						215,
						360,
						20
					],
					"varname": "scala",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"crom",
								"magg",
								"min",
								"dor",
								"frig",
								"pent M",
								"pent m",
								"arm",
								"esa"
							],
							"parameter_longname": "scala",
							"parameter_shortname": "scala",
							"parameter_type": 2,
							"parameter_mmax": 8,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-15",
					"presentation": 1,
					"presentation_rect": [
						440,
						46,
						360,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "g scale $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						340,
						240,
						84,
						22
					],
					"id": "obj-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_engine.js",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						290,
						117,
						22
					],
					"id": "obj-17"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						20,
						68,
						22
					],
					"id": "obj-18"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						300,
						50,
						47,
						22
					],
					"id": "obj-19"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "120",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						380,
						80,
						35,
						22
					],
					"id": "obj-20"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_launchpad.js",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						720,
						138,
						22
					],
					"id": "obj-21"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin @name MIDIIN2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						680,
						152,
						22
					],
					"id": "obj-22"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout @name MIDIOUT2",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						760,
						166,
						22
					],
					"id": "obj-23"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "init",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						160,
						680,
						42,
						22
					],
					"id": "obj-24",
					"presentation": 1,
					"presentation_rect": [
						10,
						544,
						40,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Launchpad Mini MK3 (porta MIDIIN2/MIDIOUT2): init lo riattiva se lo ricolleghi",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						160,
						650,
						460,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-25",
					"presentation": 1,
					"presentation_rect": [
						54,
						545,
						500,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route transport",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						160,
						760,
						117,
						22
					],
					"id": "obj-26"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend transport",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						720,
						131,
						22
					],
					"id": "obj-27"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_overview.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						760,
						20,
						640,
						264
					],
					"textfile": {
						"filename": "gp_overview.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-28",
					"presentation": 1,
					"presentation_rect": [
						10,
						76,
						640,
						264
					]
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_ring.js",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"parameter_enable": 0,
					"patching_rect": [
						1410,
						20,
						230,
						264
					],
					"textfile": {
						"filename": "gp_ring.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-29",
					"presentation": 1,
					"presentation_rect": [
						660,
						76,
						230,
						264
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "clic sulla riga = seleziona  |  M = mute  |  S = solo (anche più tracce)  |  R = rimescola",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						760,
						290,
						400,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-30",
					"presentation": 1,
					"presentation_rect": [
						10,
						342,
						400,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route d g",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						760,
						330,
						75,
						22
					],
					"id": "obj-31"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route root scale",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						1000,
						330,
						124,
						22
					],
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate oct range loop lock mod rate",
					"numinlets": 2,
					"numoutlets": 13,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						760,
						370,
						439,
						22
					],
					"id": "obj-33"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Ritmo",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						760,
						420,
						200,
						20
					],
					"id": "obj-34",
					"presentation": 1,
					"presentation_rect": [
						10,
						372,
						324,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						760,
						450,
						44,
						48
					],
					"varname": "len",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "len",
							"parameter_shortname": "passi",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 32,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-35",
					"presentation": 1,
					"presentation_rect": [
						10,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						820,
						450,
						44,
						48
					],
					"varname": "hits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "hits",
							"parameter_shortname": "colpi",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 32,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-36",
					"presentation": 1,
					"presentation_rect": [
						64,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						880,
						450,
						44,
						48
					],
					"varname": "rot",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "rot",
							"parameter_shortname": "rotaz.",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 31,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-37",
					"presentation": 1,
					"presentation_rect": [
						118,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						940,
						450,
						44,
						48
					],
					"varname": "prob",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "prob",
							"parameter_shortname": "prob %",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-38",
					"presentation": 1,
					"presentation_rect": [
						172,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1000,
						450,
						44,
						48
					],
					"varname": "div",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "div",
							"parameter_shortname": "div",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 16,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-39",
					"presentation": 1,
					"presentation_rect": [
						226,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1060,
						450,
						44,
						48
					],
					"varname": "gate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "gate",
							"parameter_shortname": "gate %",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 100,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-40",
					"presentation": 1,
					"presentation_rect": [
						280,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Melodia",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1140,
						420,
						200,
						20
					],
					"id": "obj-41",
					"presentation": 1,
					"presentation_rect": [
						358,
						372,
						216,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1140,
						450,
						44,
						48
					],
					"varname": "oct",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "oct",
							"parameter_shortname": "ottava",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 9,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-42",
					"presentation": 1,
					"presentation_rect": [
						358,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1200,
						450,
						44,
						48
					],
					"varname": "range",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "range",
							"parameter_shortname": "ampiezza",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 24,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-43",
					"presentation": 1,
					"presentation_rect": [
						412,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1260,
						450,
						44,
						48
					],
					"varname": "loop",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "loop",
							"parameter_shortname": "loop",
							"parameter_type": 1,
							"parameter_mmin": 2,
							"parameter_mmax": 16,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-44",
					"presentation": 1,
					"presentation_rect": [
						466,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1320,
						450,
						44,
						48
					],
					"varname": "lock",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "lock",
							"parameter_shortname": "lock",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 100,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-45",
					"presentation": 1,
					"presentation_rect": [
						520,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Modulazione (terzo CV)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1400,
						420,
						200,
						20
					],
					"id": "obj-46",
					"presentation": 1,
					"presentation_rect": [
						598,
						372,
						290,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						1400,
						450,
						230,
						20
					],
					"varname": "mod",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"S&H",
								"random",
								"LFO",
								"rampa",
								"inviluppo"
							],
							"parameter_longname": "mod",
							"parameter_shortname": "mod",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-47",
					"presentation": 1,
					"presentation_rect": [
						598,
						398,
						230,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1640,
						450,
						44,
						48
					],
					"varname": "rate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "rate",
							"parameter_shortname": "velocità",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 64,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-48",
					"presentation": 1,
					"presentation_rect": [
						834,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps len",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						760,
						540,
						110,
						22
					],
					"id": "obj-49"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps hits",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						855,
						540,
						117,
						22
					],
					"id": "obj-50"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps rot",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						950,
						540,
						110,
						22
					],
					"id": "obj-51"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps prob",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1045,
						540,
						117,
						22
					],
					"id": "obj-52"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps div",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1140,
						540,
						110,
						22
					],
					"id": "obj-53"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps gate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1235,
						540,
						117,
						22
					],
					"id": "obj-54"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps oct",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1330,
						540,
						110,
						22
					],
					"id": "obj-55"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps range",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1425,
						540,
						124,
						22
					],
					"id": "obj-56"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps loop",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						540,
						117,
						22
					],
					"id": "obj-57"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps lock",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1615,
						540,
						117,
						22
					],
					"id": "obj-58"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps mod",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1710,
						540,
						110,
						22
					],
					"id": "obj-59"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps rate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1805,
						540,
						117,
						22
					],
					"id": "obj-60"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6 7 8",
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						340,
						159,
						22
					],
					"id": "obj-61"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						600,
						54,
						22
					],
					"id": "obj-62"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						120,
						560,
						44,
						48
					],
					"varname": "master",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "master",
							"parameter_shortname": "Master",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-63",
					"presentation": 1,
					"presentation_rect": [
						810,
						4,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "ezdac~",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						20,
						640,
						45,
						45
					],
					"id": "obj-64",
					"presentation": 1,
					"presentation_rect": [
						860,
						8,
						40,
						40
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Audio on/off",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						70,
						652,
						100,
						20
					],
					"id": "obj-65"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.synth~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						400,
						75,
						22
					],
					"id": "obj-66"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						430,
						61,
						22
					],
					"id": "obj-67"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 1",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						470,
						68,
						22
					],
					"id": "obj-68"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.synth~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						400,
						75,
						22
					],
					"id": "obj-69"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						430,
						61,
						22
					],
					"id": "obj-70"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 2",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						170,
						470,
						68,
						22
					],
					"id": "obj-71"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.synth~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
						400,
						75,
						22
					],
					"id": "obj-72"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
						430,
						61,
						22
					],
					"id": "obj-73"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 3",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						320,
						470,
						68,
						22
					],
					"id": "obj-74"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.kick~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						470,
						400,
						68,
						22
					],
					"id": "obj-75"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						470,
						430,
						61,
						22
					],
					"id": "obj-76"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 4",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						470,
						470,
						68,
						22
					],
					"id": "obj-77"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.snare~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						620,
						400,
						75,
						22
					],
					"id": "obj-78"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						620,
						430,
						61,
						22
					],
					"id": "obj-79"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 5",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						620,
						470,
						68,
						22
					],
					"id": "obj-80"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.hat~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						400,
						61,
						22
					],
					"id": "obj-81"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						430,
						61,
						22
					],
					"id": "obj-82"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 6",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						770,
						470,
						68,
						22
					],
					"id": "obj-83"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.sampler~ 7 snare.aiff",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						""
					],
					"patching_rect": [
						920,
						400,
						180,
						22
					],
					"id": "obj-84"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						920,
						430,
						61,
						22
					],
					"id": "obj-85"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 7",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						920,
						470,
						68,
						22
					],
					"id": "obj-86"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "7 sampler A",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1000,
						345,
						90,
						20
					],
					"id": "obj-87",
					"presentation": 1,
					"presentation_rect": [
						10,
						459,
						85,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "waveform~",
					"numinlets": 5,
					"numoutlets": 6,
					"outlettype": [
						"float",
						"float",
						"float",
						"float",
						"list",
						""
					],
					"patching_rect": [
						920,
						530,
						140,
						44
					],
					"id": "obj-88",
					"presentation": 1,
					"presentation_rect": [
						95,
						448,
						200,
						44
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "set 7_gpsmp",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						505,
						91,
						22
					],
					"id": "obj-89"
				}
			},
			{
				"box": {
					"maxclass": "dropfile",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						920,
						530,
						140,
						44
					],
					"id": "obj-90",
					"presentation": 1,
					"presentation_rect": [
						95,
						448,
						200,
						44
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend replace",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						585,
						117,
						22
					],
					"id": "obj-91"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "replace",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000,
						370,
						63,
						22
					],
					"id": "obj-92",
					"presentation": 1,
					"presentation_rect": [
						302,
						448,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "set $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						615,
						56,
						22
					],
					"id": "obj-93"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "snare.aiff",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						645,
						84,
						22
					],
					"id": "obj-94",
					"presentation": 1,
					"presentation_rect": [
						302,
						471,
						145,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.sampler~ 8 cym.aiff",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						""
					],
					"patching_rect": [
						1070,
						400,
						166,
						22
					],
					"id": "obj-95"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1070,
						430,
						61,
						22
					],
					"id": "obj-96"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.cv~ 8",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1070,
						470,
						68,
						22
					],
					"id": "obj-97"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "8 sampler B",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1150,
						345,
						90,
						20
					],
					"id": "obj-98",
					"presentation": 1,
					"presentation_rect": [
						455,
						459,
						85,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "waveform~",
					"numinlets": 5,
					"numoutlets": 6,
					"outlettype": [
						"float",
						"float",
						"float",
						"float",
						"list",
						""
					],
					"patching_rect": [
						1070,
						530,
						140,
						44
					],
					"id": "obj-99",
					"presentation": 1,
					"presentation_rect": [
						540,
						448,
						200,
						44
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "set 8_gpsmp",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						505,
						91,
						22
					],
					"id": "obj-100"
				}
			},
			{
				"box": {
					"maxclass": "dropfile",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1070,
						530,
						140,
						44
					],
					"id": "obj-101",
					"presentation": 1,
					"presentation_rect": [
						540,
						448,
						200,
						44
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend replace",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						585,
						117,
						22
					],
					"id": "obj-102"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "replace",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1150,
						370,
						63,
						22
					],
					"id": "obj-103",
					"presentation": 1,
					"presentation_rect": [
						747,
						448,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "set $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						615,
						56,
						22
					],
					"id": "obj-104"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cym.aiff",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						645,
						70,
						22
					],
					"id": "obj-105",
					"presentation": 1,
					"presentation_rect": [
						747,
						471,
						145,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Campioni: trascina un file audio sulla forma d'onda oppure usa replace",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100,
						370,
						420,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-106",
					"presentation": 1,
					"presentation_rect": [
						10,
						498,
						460,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "CV: [receive~ <t>_gpcv_pitch|gate|mod]  ->  [dac~ N] su interfaccia DC-coupled",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						700,
						600,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-107",
					"presentation": 1,
					"presentation_rect": [
						10,
						518,
						600,
						20
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-4",
						0
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-9",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-6",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						1
					],
					"destination": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						0
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						0
					],
					"destination": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-21",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						0
					],
					"destination": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						1
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						2
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						0
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						1
					],
					"destination": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-31",
						1
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-32",
						0
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-32",
						1
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-31",
						0
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						1
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						2
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						3
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						4
					],
					"destination": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						5
					],
					"destination": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						6
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						7
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						8
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						9
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-58",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						10
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						11
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-63",
						0
					],
					"destination": [
						"obj-62",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-64",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-66",
						0
					],
					"destination": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-67",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						1
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						1
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						2
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						0
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						2
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						3
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						3
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						4
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						4
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						5
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						5
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						6
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						6
					],
					"destination": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						1
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						7
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						7
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-100",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-99",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-101",
						0
					],
					"destination": [
						"obj-102",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-102",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-103",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						1
					],
					"destination": [
						"obj-104",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-104",
						0
					],
					"destination": [
						"obj-105",
						0
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
