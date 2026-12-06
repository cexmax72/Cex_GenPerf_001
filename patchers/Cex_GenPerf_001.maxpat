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
					],
					"hint": "Root note of the scale"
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
					"text": "Scale",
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
					"varname": "scale",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"chrom",
								"major",
								"minor",
								"dorian",
								"phryg",
								"pent M",
								"pent m",
								"harm",
								"whole",
								"custom"
							],
							"parameter_longname": "scale",
							"parameter_shortname": "scale",
							"parameter_type": 2,
							"parameter_mmax": 9,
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
					],
					"hint": "Scale preset: lights the keys from the root (custom = edited on the keyboard)"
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
						672,
						40,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Launchpad Mini MK3 (port MIDIIN2/MIDIOUT2): press init after reconnecting it",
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
						673,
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
					"maxclass": "newobj",
					"text": "closebang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						640,
						75,
						22
					],
					"id": "obj-28"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "release",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						680,
						63,
						22
					],
					"id": "obj-29"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_roto.js",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						520,
						720,
						103,
						22
					],
					"id": "obj-30"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin @name Roto-Control",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						680,
						187,
						22
					],
					"id": "obj-31"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout @name Roto-Control",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						520,
						760,
						194,
						22
					],
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Roto-Control",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						680,
						650,
						90,
						20
					],
					"id": "obj-33",
					"presentation": 1,
					"presentation_rect": [
						10,
						698,
						90,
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
						680,
						680,
						180,
						20
					],
					"varname": "rotopage",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"rhythm",
								"sound",
								"mod"
							],
							"parameter_longname": "rotopage",
							"parameter_shortname": "rotopage",
							"parameter_type": 2,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-34",
					"presentation": 1,
					"presentation_rect": [
						100,
						698,
						180,
						20
					],
					"hint": "Roto-Control knobs: rhythm = steps..range, sound = loop, lock and the track sound, mod = matrix amounts, source, rate, volume"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend page",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						680,
						710,
						96,
						22
					],
					"id": "obj-35"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "ch",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						880,
						650,
						70,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-36",
					"presentation": 1,
					"presentation_rect": [
						290,
						698,
						22,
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
						880,
						680,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-37",
					"presentation": 1,
					"presentation_rect": [
						312,
						698,
						40,
						20
					],
					"hint": "MIDI channel of the Roto-Control setup (1-16)"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "16",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						880,
						620,
						30,
						22
					],
					"id": "obj-38"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend channel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						880,
						710,
						117,
						22
					],
					"id": "obj-39"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "knobs CC",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						970,
						650,
						70,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-40",
					"presentation": 1,
					"presentation_rect": [
						370,
						698,
						64,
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
						970,
						680,
						45,
						22
					],
					"minimum": 0,
					"maximum": 120,
					"id": "obj-41",
					"presentation": 1,
					"presentation_rect": [
						434,
						698,
						40,
						20
					],
					"hint": "CC of knob 1 (knobs 1-8 = this CC .. +7)"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "70",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						970,
						620,
						30,
						22
					],
					"id": "obj-42"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend knobcc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						970,
						710,
						110,
						22
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "buttons CC",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1060,
						650,
						70,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-44",
					"presentation": 1,
					"presentation_rect": [
						480,
						698,
						78,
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
						1060,
						680,
						45,
						22
					],
					"minimum": 0,
					"maximum": 120,
					"id": "obj-45",
					"presentation": 1,
					"presentation_rect": [
						558,
						698,
						40,
						20
					],
					"hint": "CC of button 1 (buttons 1-8 = this CC .. +7, they select tracks 1-8)"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "80",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1060,
						620,
						30,
						22
					],
					"id": "obj-46"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend btncc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1060,
						710,
						103,
						22
					],
					"id": "obj-47"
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
					"id": "obj-48",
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
					"id": "obj-49",
					"presentation": 1,
					"presentation_rect": [
						904,
						76,
						230,
						264
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "click a row = select  |  M = mute  |  S = solo (several allowed)  |  R = randomize",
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
					"id": "obj-50",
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
					"id": "obj-51"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route root scale keys",
					"numinlets": 2,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1000,
						330,
						159,
						22
					],
					"id": "obj-52"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate oct range loop lock mod ratei m1d m2d m3d m4d m5d m1a m2a m3a m4a m5a",
					"numinlets": 2,
					"numoutlets": 23,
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
						726,
						22
					],
					"id": "obj-53"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Rhythm",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						760,
						420,
						200,
						20
					],
					"id": "obj-54",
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
							"parameter_shortname": "steps",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 32,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-55",
					"presentation": 1,
					"presentation_rect": [
						10,
						392,
						44,
						48
					],
					"hint": "Steps: pattern length, 1-32 steps of 1/16"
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
							"parameter_shortname": "hits",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 32,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-56",
					"presentation": 1,
					"presentation_rect": [
						64,
						392,
						44,
						48
					],
					"hint": "Hits: euclidean hits spread evenly over the steps"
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
							"parameter_shortname": "rotate",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 31,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-57",
					"presentation": 1,
					"presentation_rect": [
						118,
						392,
						44,
						48
					],
					"hint": "Rotate: shifts the pattern by N steps"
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
					"id": "obj-58",
					"presentation": 1,
					"presentation_rect": [
						172,
						392,
						44,
						48
					],
					"hint": "Probability that each hit plays (%)"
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
					"id": "obj-59",
					"presentation": 1,
					"presentation_rect": [
						226,
						392,
						44,
						48
					],
					"hint": "Clock divider: 1 = every 1/16, 2 = every 1/8, 4 = every 1/4 ..."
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
					"id": "obj-60",
					"presentation": 1,
					"presentation_rect": [
						280,
						392,
						44,
						48
					],
					"hint": "Gate length in % of the step"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Melody",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1140,
						420,
						200,
						20
					],
					"id": "obj-61",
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
							"parameter_shortname": "octave",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 9,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-62",
					"presentation": 1,
					"presentation_rect": [
						358,
						392,
						44,
						48
					],
					"hint": "Base octave of the melody (4 = C3)"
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
							"parameter_shortname": "range",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 24,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-63",
					"presentation": 1,
					"presentation_rect": [
						412,
						392,
						44,
						48
					],
					"hint": "Melodic range in scale degrees (0 = fixed note)"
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
					"id": "obj-64",
					"presentation": 1,
					"presentation_rect": [
						466,
						392,
						44,
						48
					],
					"hint": "Length of the melodic phrase in notes (bits of the Turing register)"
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
					"id": "obj-65",
					"presentation": 1,
					"presentation_rect": [
						520,
						392,
						44,
						48
					],
					"hint": "100 = the phrase repeats, lower = it slowly mutates, 0 = random"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Notes (scale of the melody: click to add / remove)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1400,
						420,
						300,
						20
					],
					"id": "obj-66",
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
					"maxclass": "v8ui",
					"filename": "gp_keys.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1400,
						450,
						280,
						48
					],
					"textfile": {
						"filename": "gp_keys.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-67",
					"presentation": 1,
					"presentation_rect": [
						598,
						392,
						290,
						48
					],
					"hint": "Notes of the scale: click a key to add or remove it (dot = root)"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Modulation (3rd CV) of the selected track",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						520,
						300,
						20
					],
					"id": "obj-68",
					"presentation": 1,
					"presentation_rect": [
						904,
						532,
						230,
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
						1960,
						550,
						180,
						20
					],
					"varname": "mod",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"S&H",
								"random",
								"LFO",
								"ramp",
								"env"
							],
							"parameter_longname": "mod",
							"parameter_shortname": "mod",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-69",
					"presentation": 1,
					"presentation_rect": [
						904,
						554,
						180,
						20
					],
					"hint": "Modulation source of the selected track (3rd CV)"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2150,
						550,
						50,
						15
					],
					"varname": "ratei",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"1/16",
								"1/8",
								"3/16",
								"1/4",
								"3/8",
								"1/2",
								"3/4",
								"1/1",
								"3/2",
								"2/1",
								"3/1",
								"4/1"
							],
							"parameter_longname": "ratei",
							"parameter_shortname": "ratei",
							"parameter_type": 2,
							"parameter_mmax": 11,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								7
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-70",
					"presentation": 1,
					"presentation_rect": [
						1088,
						555,
						46,
						18
					],
					"hint": "Rate of the modulation source, in time (1/1 = one bar)"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "1",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						590,
						20,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-71",
					"presentation": 1,
					"presentation_rect": [
						904,
						578,
						14,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"items": [],
					"patching_rect": [
						1980,
						590,
						130,
						22
					],
					"id": "obj-72",
					"presentation": 1,
					"presentation_rect": [
						918,
						578,
						150,
						20
					],
					"hint": "Destination of this modulation slot"
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2120,
						590,
						50,
						15
					],
					"varname": "m1a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "m1a",
							"parameter_shortname": "Amt 1",
							"parameter_type": 1,
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"id": "obj-73",
					"presentation": 1,
					"presentation_rect": [
						1074,
						579,
						60,
						18
					],
					"hint": "Amount of this slot: -100..100 % of the destination range"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "2",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						620,
						20,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-74",
					"presentation": 1,
					"presentation_rect": [
						904,
						600,
						14,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"items": [],
					"patching_rect": [
						1980,
						620,
						130,
						22
					],
					"id": "obj-75",
					"presentation": 1,
					"presentation_rect": [
						918,
						600,
						150,
						20
					],
					"hint": "Destination of this modulation slot"
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2120,
						620,
						50,
						15
					],
					"varname": "m2a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "m2a",
							"parameter_shortname": "Amt 2",
							"parameter_type": 1,
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"id": "obj-76",
					"presentation": 1,
					"presentation_rect": [
						1074,
						601,
						60,
						18
					],
					"hint": "Amount of this slot: -100..100 % of the destination range"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "3",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						650,
						20,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-77",
					"presentation": 1,
					"presentation_rect": [
						904,
						622,
						14,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"items": [],
					"patching_rect": [
						1980,
						650,
						130,
						22
					],
					"id": "obj-78",
					"presentation": 1,
					"presentation_rect": [
						918,
						622,
						150,
						20
					],
					"hint": "Destination of this modulation slot"
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2120,
						650,
						50,
						15
					],
					"varname": "m3a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "m3a",
							"parameter_shortname": "Amt 3",
							"parameter_type": 1,
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"id": "obj-79",
					"presentation": 1,
					"presentation_rect": [
						1074,
						623,
						60,
						18
					],
					"hint": "Amount of this slot: -100..100 % of the destination range"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "4",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						680,
						20,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-80",
					"presentation": 1,
					"presentation_rect": [
						904,
						644,
						14,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"items": [],
					"patching_rect": [
						1980,
						680,
						130,
						22
					],
					"id": "obj-81",
					"presentation": 1,
					"presentation_rect": [
						918,
						644,
						150,
						20
					],
					"hint": "Destination of this modulation slot"
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2120,
						680,
						50,
						15
					],
					"varname": "m4a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "m4a",
							"parameter_shortname": "Amt 4",
							"parameter_type": 1,
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"id": "obj-82",
					"presentation": 1,
					"presentation_rect": [
						1074,
						645,
						60,
						18
					],
					"hint": "Amount of this slot: -100..100 % of the destination range"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "5",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1960,
						710,
						20,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-83",
					"presentation": 1,
					"presentation_rect": [
						904,
						666,
						14,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"items": [],
					"patching_rect": [
						1980,
						710,
						130,
						22
					],
					"id": "obj-84",
					"presentation": 1,
					"presentation_rect": [
						918,
						666,
						150,
						20
					],
					"hint": "Destination of this modulation slot"
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						2120,
						710,
						50,
						15
					],
					"varname": "m5a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "m5a",
							"parameter_shortname": "Amt 5",
							"parameter_type": 1,
							"parameter_mmin": -100,
							"parameter_mmax": 100,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"id": "obj-85",
					"presentation": 1,
					"presentation_rect": [
						1074,
						667,
						60,
						18
					],
					"hint": "Amount of this slot: -100..100 % of the destination range"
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
					"id": "obj-86"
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
					"id": "obj-87"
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
					"id": "obj-88"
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
					"id": "obj-89"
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
					"id": "obj-90"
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
					"id": "obj-91"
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
					"id": "obj-92"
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
					"id": "obj-93"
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
					"id": "obj-94"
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
					"id": "obj-95"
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
					"id": "obj-96"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps ratei",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1805,
						540,
						124,
						22
					],
					"id": "obj-97"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m1d",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1900,
						540,
						110,
						22
					],
					"id": "obj-98"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m2d",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1995,
						540,
						110,
						22
					],
					"id": "obj-99"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m3d",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2090,
						540,
						110,
						22
					],
					"id": "obj-100"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m4d",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2185,
						540,
						110,
						22
					],
					"id": "obj-101"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m5d",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2280,
						540,
						110,
						22
					],
					"id": "obj-102"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m1a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2375,
						540,
						110,
						22
					],
					"id": "obj-103"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m2a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2470,
						540,
						110,
						22
					],
					"id": "obj-104"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m3a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2565,
						540,
						110,
						22
					],
					"id": "obj-105"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m4a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2660,
						540,
						110,
						22
					],
					"id": "obj-106"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps m5a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2755,
						540,
						110,
						22
					],
					"id": "obj-107"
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
					"id": "obj-108"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						20,
						600,
						100,
						20
					],
					"varname": "master",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "master",
							"parameter_shortname": "Master",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-109",
					"presentation": 1,
					"presentation_rect": [
						960,
						8,
						128,
						36
					],
					"hint": "Master volume (dB, stereo)"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Master",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						120,
						560,
						60,
						20
					],
					"id": "obj-110",
					"presentation": 1,
					"presentation_rect": [
						910,
						14,
						50,
						20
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
					"id": "obj-111",
					"presentation": 1,
					"presentation_rect": [
						1094,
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
					"id": "obj-112"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ gp_mix",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						120,
						600,
						96,
						22
					],
					"id": "obj-113"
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
					"id": "obj-114"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						20,
						430,
						100,
						20
					],
					"varname": "vol1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol1",
							"parameter_shortname": "Vol 1",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-115",
					"presentation": 1,
					"presentation_rect": [
						656,
						77,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-116"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						20,
						460,
						50,
						15
					],
					"varname": "cv1_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv1_pout",
							"parameter_shortname": "cv1_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-117",
					"presentation": 1,
					"presentation_rect": [
						762,
						84,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						490,
						96,
						22
					],
					"id": "obj-118"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						66,
						460,
						50,
						15
					],
					"varname": "cv1_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv1_gout",
							"parameter_shortname": "cv1_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-119",
					"presentation": 1,
					"presentation_rect": [
						808,
						84,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						66,
						490,
						96,
						22
					],
					"id": "obj-120"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						112,
						460,
						50,
						15
					],
					"varname": "cv1_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv1_mout",
							"parameter_shortname": "cv1_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-121",
					"presentation": 1,
					"presentation_rect": [
						854,
						84,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						112,
						490,
						96,
						22
					],
					"id": "obj-122"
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
					"id": "obj-123"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						170,
						430,
						100,
						20
					],
					"varname": "vol2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol2",
							"parameter_shortname": "Vol 2",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-124",
					"presentation": 1,
					"presentation_rect": [
						656,
						110,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-125"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						170,
						460,
						50,
						15
					],
					"varname": "cv2_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv2_pout",
							"parameter_shortname": "cv2_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-126",
					"presentation": 1,
					"presentation_rect": [
						762,
						117,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						490,
						96,
						22
					],
					"id": "obj-127"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						216,
						460,
						50,
						15
					],
					"varname": "cv2_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv2_gout",
							"parameter_shortname": "cv2_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-128",
					"presentation": 1,
					"presentation_rect": [
						808,
						117,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						216,
						490,
						96,
						22
					],
					"id": "obj-129"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						262,
						460,
						50,
						15
					],
					"varname": "cv2_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv2_mout",
							"parameter_shortname": "cv2_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-130",
					"presentation": 1,
					"presentation_rect": [
						854,
						117,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						262,
						490,
						96,
						22
					],
					"id": "obj-131"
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
					"id": "obj-132"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						320,
						430,
						100,
						20
					],
					"varname": "vol3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol3",
							"parameter_shortname": "Vol 3",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-133",
					"presentation": 1,
					"presentation_rect": [
						656,
						143,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-134"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						320,
						460,
						50,
						15
					],
					"varname": "cv3_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv3_pout",
							"parameter_shortname": "cv3_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-135",
					"presentation": 1,
					"presentation_rect": [
						762,
						150,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						490,
						96,
						22
					],
					"id": "obj-136"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						366,
						460,
						50,
						15
					],
					"varname": "cv3_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv3_gout",
							"parameter_shortname": "cv3_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-137",
					"presentation": 1,
					"presentation_rect": [
						808,
						150,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						366,
						490,
						96,
						22
					],
					"id": "obj-138"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						412,
						460,
						50,
						15
					],
					"varname": "cv3_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv3_mout",
							"parameter_shortname": "cv3_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-139",
					"presentation": 1,
					"presentation_rect": [
						854,
						150,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						412,
						490,
						96,
						22
					],
					"id": "obj-140"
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
					"id": "obj-141"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						470,
						430,
						100,
						20
					],
					"varname": "vol4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol4",
							"parameter_shortname": "Vol 4",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-142",
					"presentation": 1,
					"presentation_rect": [
						656,
						176,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-143"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						470,
						460,
						50,
						15
					],
					"varname": "cv4_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv4_pout",
							"parameter_shortname": "cv4_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-144",
					"presentation": 1,
					"presentation_rect": [
						762,
						183,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						490,
						96,
						22
					],
					"id": "obj-145"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						516,
						460,
						50,
						15
					],
					"varname": "cv4_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv4_gout",
							"parameter_shortname": "cv4_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-146",
					"presentation": 1,
					"presentation_rect": [
						808,
						183,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						516,
						490,
						96,
						22
					],
					"id": "obj-147"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						562,
						460,
						50,
						15
					],
					"varname": "cv4_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv4_mout",
							"parameter_shortname": "cv4_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-148",
					"presentation": 1,
					"presentation_rect": [
						854,
						183,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						562,
						490,
						96,
						22
					],
					"id": "obj-149"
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
					"id": "obj-150"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						620,
						430,
						100,
						20
					],
					"varname": "vol5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol5",
							"parameter_shortname": "Vol 5",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-151",
					"presentation": 1,
					"presentation_rect": [
						656,
						209,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-152"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						620,
						460,
						50,
						15
					],
					"varname": "cv5_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv5_pout",
							"parameter_shortname": "cv5_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-153",
					"presentation": 1,
					"presentation_rect": [
						762,
						216,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						490,
						96,
						22
					],
					"id": "obj-154"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						666,
						460,
						50,
						15
					],
					"varname": "cv5_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv5_gout",
							"parameter_shortname": "cv5_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-155",
					"presentation": 1,
					"presentation_rect": [
						808,
						216,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						666,
						490,
						96,
						22
					],
					"id": "obj-156"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						712,
						460,
						50,
						15
					],
					"varname": "cv5_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv5_mout",
							"parameter_shortname": "cv5_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-157",
					"presentation": 1,
					"presentation_rect": [
						854,
						216,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						712,
						490,
						96,
						22
					],
					"id": "obj-158"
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
					"id": "obj-159"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						770,
						430,
						100,
						20
					],
					"varname": "vol6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol6",
							"parameter_shortname": "Vol 6",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-160",
					"presentation": 1,
					"presentation_rect": [
						656,
						242,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-161"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						770,
						460,
						50,
						15
					],
					"varname": "cv6_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv6_pout",
							"parameter_shortname": "cv6_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-162",
					"presentation": 1,
					"presentation_rect": [
						762,
						249,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						490,
						96,
						22
					],
					"id": "obj-163"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						816,
						460,
						50,
						15
					],
					"varname": "cv6_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv6_gout",
							"parameter_shortname": "cv6_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-164",
					"presentation": 1,
					"presentation_rect": [
						808,
						249,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						816,
						490,
						96,
						22
					],
					"id": "obj-165"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						862,
						460,
						50,
						15
					],
					"varname": "cv6_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv6_mout",
							"parameter_shortname": "cv6_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-166",
					"presentation": 1,
					"presentation_rect": [
						854,
						249,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						862,
						490,
						96,
						22
					],
					"id": "obj-167"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.smp~ 7 snare.aiff",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						""
					],
					"patching_rect": [
						920,
						400,
						152,
						22
					],
					"id": "obj-168"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						920,
						430,
						100,
						20
					],
					"varname": "vol7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol7",
							"parameter_shortname": "Vol 7",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-169",
					"presentation": 1,
					"presentation_rect": [
						656,
						275,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-170"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						920,
						460,
						50,
						15
					],
					"varname": "cv7_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv7_pout",
							"parameter_shortname": "cv7_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-171",
					"presentation": 1,
					"presentation_rect": [
						762,
						282,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						490,
						96,
						22
					],
					"id": "obj-172"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						966,
						460,
						50,
						15
					],
					"varname": "cv7_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv7_gout",
							"parameter_shortname": "cv7_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-173",
					"presentation": 1,
					"presentation_rect": [
						808,
						282,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						966,
						490,
						96,
						22
					],
					"id": "obj-174"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1012,
						460,
						50,
						15
					],
					"varname": "cv7_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv7_mout",
							"parameter_shortname": "cv7_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-175",
					"presentation": 1,
					"presentation_rect": [
						854,
						282,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1012,
						490,
						96,
						22
					],
					"id": "obj-176"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "7 sampler A",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						820,
						90,
						20
					],
					"id": "obj-177",
					"presentation": 1,
					"presentation_rect": [
						10,
						449,
						80,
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
						845,
						355,
						20
					],
					"varname": "s7_mode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"one-shot",
								"slice",
								"kit",
								"grain",
								"wave"
							],
							"parameter_longname": "s7_mode",
							"parameter_shortname": "s7_mode",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-178",
					"presentation": 1,
					"presentation_rect": [
						90,
						448,
						355,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						870,
						96,
						22
					],
					"id": "obj-179"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_smpview.js",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"parameter_enable": 0,
					"patching_rect": [
						20,
						900,
						435,
						72
					],
					"textfile": {
						"filename": "gp_smpview.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-180",
					"presentation": 1,
					"presentation_rect": [
						10,
						472,
						435,
						72
					]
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
						460,
						900,
						100,
						72
					],
					"id": "obj-181",
					"presentation": 1,
					"presentation_rect": [
						10,
						472,
						435,
						72
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend drop",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460,
						980,
						96,
						22
					],
					"id": "obj-182"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend droptype",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						980,
						124,
						22
					],
					"id": "obj-183"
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
						20,
						1010,
						44,
						48
					],
					"varname": "s7_A",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s7_A",
							"parameter_shortname": "A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-184",
					"presentation": 1,
					"presentation_rect": [
						10,
						548,
						44,
						48
					],
					"hint": "Start (one-shot) · Shift, first slice (slice, kit) · Position (grain, wave)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui A",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1065,
						96,
						22
					],
					"id": "obj-185"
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
						80,
						1010,
						44,
						48
					],
					"varname": "s7_B",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s7_B",
							"parameter_shortname": "B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-186",
					"presentation": 1,
					"presentation_rect": [
						60,
						548,
						44,
						48
					],
					"hint": "Length (one-shot, slice, kit) · Grain size 10-500 ms (grain) · Window 64-4096 samples (wave)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui B",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						80,
						1065,
						96,
						22
					],
					"id": "obj-187"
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
						140,
						1010,
						44,
						48
					],
					"varname": "s7_C",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s7_C",
							"parameter_shortname": "C",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-188",
					"presentation": 1,
					"presentation_rect": [
						110,
						548,
						44,
						48
					],
					"hint": "Attack · Density 1-100 grains/s (grain)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui C",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						140,
						1065,
						96,
						22
					],
					"id": "obj-189"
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
						200,
						1010,
						44,
						48
					],
					"varname": "s7_D",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s7_D",
							"parameter_shortname": "D",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-190",
					"presentation": 1,
					"presentation_rect": [
						160,
						548,
						44,
						48
					],
					"hint": "Release · Spray, random position (grain)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui D",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						1065,
						96,
						22
					],
					"id": "obj-191"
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
						260,
						1010,
						44,
						48
					],
					"varname": "s7_tune",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s7_tune",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-192",
					"presentation": 1,
					"presentation_rect": [
						210,
						548,
						44,
						48
					],
					"hint": "Transpose the sample in semitones"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1065,
						96,
						22
					],
					"id": "obj-193"
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Rev",
					"texton": "Rev",
					"patching_rect": [
						400,
						1010,
						62,
						18
					],
					"varname": "s7_rev",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s7_rev",
							"parameter_shortname": "s7_rev",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"id": "obj-194",
					"presentation": 1,
					"presentation_rect": [
						315,
						550,
						62,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Freeze",
					"texton": "Freeze",
					"patching_rect": [
						470,
						1010,
						63,
						18
					],
					"varname": "s7_freeze",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s7_freeze",
							"parameter_shortname": "s7_freeze",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.55,
						0.8,
						1,
						1
					],
					"id": "obj-195",
					"presentation": 1,
					"presentation_rect": [
						382,
						550,
						63,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Rec",
					"texton": "Rec",
					"patching_rect": [
						400,
						1035,
						62,
						18
					],
					"varname": "s7_rec",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s7_rec",
							"parameter_shortname": "s7_rec",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.89,
						0.29,
						0.29,
						1
					],
					"id": "obj-196",
					"presentation": 1,
					"presentation_rect": [
						315,
						572,
						62,
						18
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
						470,
						1035,
						63,
						18
					],
					"varname": "s7_source",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"in",
								"mix"
							],
							"parameter_longname": "s7_source",
							"parameter_shortname": "s7_source",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-197",
					"presentation": 1,
					"presentation_rect": [
						382,
						572,
						63,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend rev",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1120,
						89,
						22
					],
					"id": "obj-198"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend freeze",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						490,
						1120,
						110,
						22
					],
					"id": "obj-199"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend rec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580,
						1120,
						89,
						22
					],
					"id": "obj-200"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend recsrc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						670,
						1120,
						110,
						22
					],
					"id": "obj-201"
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
						1150,
						120,
						18
					],
					"varname": "s7_slices",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"4",
								"8",
								"16",
								"32"
							],
							"parameter_longname": "s7_slices",
							"parameter_shortname": "s7_slices",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"id": "obj-202",
					"presentation": 1,
					"presentation_rect": [
						10,
						600,
						96,
						18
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
						150,
						1150,
						110,
						18
					],
					"varname": "s7_cut",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"equal",
								"transient"
							],
							"parameter_longname": "s7_cut",
							"parameter_shortname": "s7_cut",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-203",
					"presentation": 1,
					"presentation_rect": [
						110,
						600,
						96,
						18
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
						270,
						1150,
						100,
						18
					],
					"varname": "s7_bars",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"1 bar",
								"2 bar",
								"4 bar"
							],
							"parameter_longname": "s7_bars",
							"parameter_shortname": "s7_bars",
							"parameter_type": 2,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-204",
					"presentation": 1,
					"presentation_rect": [
						210,
						600,
						84,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend nslices",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1180,
						117,
						22
					],
					"id": "obj-205"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						150,
						1180,
						89,
						22
					],
					"id": "obj-206"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend recbars",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						280,
						1180,
						117,
						22
					],
					"id": "obj-207"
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
						400,
						1150,
						63,
						22
					],
					"id": "obj-208",
					"presentation": 1,
					"presentation_rect": [
						298,
						598,
						52,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "kit",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1150,
						35,
						22
					],
					"id": "obj-209",
					"presentation": 1,
					"presentation_rect": [
						354,
						598,
						28,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "normalize",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						1150,
						77,
						22
					],
					"id": "obj-210",
					"presentation": 1,
					"presentation_rect": [
						385,
						598,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route label knob recbtn setmode view dests",
					"numinlets": 2,
					"numoutlets": 7,
					"outlettype": [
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
						1220,
						306,
						22
					],
					"id": "obj-211"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route A B C D",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						1250,
						103,
						22
					],
					"id": "obj-212"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route A B C D",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						220,
						1250,
						103,
						22
					],
					"id": "obj-213"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1280,
						208,
						22
					],
					"id": "obj-214"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						270,
						1280,
						89,
						22
					],
					"id": "obj-215"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						70,
						1305,
						208,
						22
					],
					"id": "obj-216"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						340,
						1280,
						89,
						22
					],
					"id": "obj-217"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						120,
						1330,
						208,
						22
					],
					"id": "obj-218"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1280,
						89,
						22
					],
					"id": "obj-219"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1355,
						208,
						22
					],
					"id": "obj-220"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480,
						1280,
						89,
						22
					],
					"id": "obj-221"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						420,
						1250,
						89,
						22
					],
					"id": "obj-222"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						1250,
						89,
						22
					],
					"id": "obj-223"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dlabels 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580,
						1250,
						131,
						22
					],
					"id": "obj-224"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.smp~ 8 cym.aiff",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						""
					],
					"patching_rect": [
						1070,
						400,
						138,
						22
					],
					"id": "obj-225"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 1,
					"orientation": 1,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						1070,
						430,
						100,
						20
					],
					"varname": "vol8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol8",
							"parameter_shortname": "Vol 8",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-12
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-226",
					"presentation": 1,
					"presentation_rect": [
						656,
						308,
						100,
						31
					],
					"hint": "Track volume (dB)"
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
						520,
						68,
						22
					],
					"id": "obj-227"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1070,
						460,
						50,
						15
					],
					"varname": "cv8_pout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"P off",
								"P 1",
								"P 2",
								"P 3",
								"P 4",
								"P 5",
								"P 6",
								"P 7",
								"P 8",
								"P 9",
								"P 10",
								"P 11",
								"P 12",
								"P 13",
								"P 14",
								"P 15",
								"P 16"
							],
							"parameter_longname": "cv8_pout",
							"parameter_shortname": "cv8_pout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-228",
					"presentation": 1,
					"presentation_rect": [
						762,
						315,
						42,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						490,
						96,
						22
					],
					"id": "obj-229"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1116,
						460,
						50,
						15
					],
					"varname": "cv8_gout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"G off",
								"G 1",
								"G 2",
								"G 3",
								"G 4",
								"G 5",
								"G 6",
								"G 7",
								"G 8",
								"G 9",
								"G 10",
								"G 11",
								"G 12",
								"G 13",
								"G 14",
								"G 15",
								"G 16"
							],
							"parameter_longname": "cv8_gout",
							"parameter_shortname": "cv8_gout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-230",
					"presentation": 1,
					"presentation_rect": [
						808,
						315,
						42,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend gout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1116,
						490,
						96,
						22
					],
					"id": "obj-231"
				}
			},
			{
				"box": {
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1162,
						460,
						50,
						15
					],
					"varname": "cv8_mout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"M off",
								"M 1",
								"M 2",
								"M 3",
								"M 4",
								"M 5",
								"M 6",
								"M 7",
								"M 8",
								"M 9",
								"M 10",
								"M 11",
								"M 12",
								"M 13",
								"M 14",
								"M 15",
								"M 16"
							],
							"parameter_longname": "cv8_mout",
							"parameter_shortname": "cv8_mout",
							"parameter_type": 2,
							"parameter_mmax": 16,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-232",
					"presentation": 1,
					"presentation_rect": [
						854,
						315,
						42,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1162,
						490,
						96,
						22
					],
					"id": "obj-233"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "8 sampler B",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						740,
						820,
						90,
						20
					],
					"id": "obj-234",
					"presentation": 1,
					"presentation_rect": [
						455,
						449,
						80,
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
						740,
						845,
						355,
						20
					],
					"varname": "s8_mode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"one-shot",
								"slice",
								"kit",
								"grain",
								"wave"
							],
							"parameter_longname": "s8_mode",
							"parameter_shortname": "s8_mode",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-235",
					"presentation": 1,
					"presentation_rect": [
						535,
						448,
						355,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						740,
						870,
						96,
						22
					],
					"id": "obj-236"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_smpview.js",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"parameter_enable": 0,
					"patching_rect": [
						740,
						900,
						435,
						72
					],
					"textfile": {
						"filename": "gp_smpview.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-237",
					"presentation": 1,
					"presentation_rect": [
						455,
						472,
						435,
						72
					]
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
						1180,
						900,
						100,
						72
					],
					"id": "obj-238",
					"presentation": 1,
					"presentation_rect": [
						455,
						472,
						435,
						72
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend drop",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						980,
						96,
						22
					],
					"id": "obj-239"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend droptype",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						980,
						124,
						22
					],
					"id": "obj-240"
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
						740,
						1010,
						44,
						48
					],
					"varname": "s8_A",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s8_A",
							"parameter_shortname": "A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-241",
					"presentation": 1,
					"presentation_rect": [
						455,
						548,
						44,
						48
					],
					"hint": "Start (one-shot) · Shift, first slice (slice, kit) · Position (grain, wave)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui A",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						740,
						1065,
						96,
						22
					],
					"id": "obj-242"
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
						800,
						1010,
						44,
						48
					],
					"varname": "s8_B",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s8_B",
							"parameter_shortname": "B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-243",
					"presentation": 1,
					"presentation_rect": [
						505,
						548,
						44,
						48
					],
					"hint": "Length (one-shot, slice, kit) · Grain size 10-500 ms (grain) · Window 64-4096 samples (wave)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui B",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						800,
						1065,
						96,
						22
					],
					"id": "obj-244"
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
						860,
						1010,
						44,
						48
					],
					"varname": "s8_C",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s8_C",
							"parameter_shortname": "C",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-245",
					"presentation": 1,
					"presentation_rect": [
						555,
						548,
						44,
						48
					],
					"hint": "Attack · Density 1-100 grains/s (grain)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui C",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1065,
						96,
						22
					],
					"id": "obj-246"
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
						920,
						1010,
						44,
						48
					],
					"varname": "s8_D",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s8_D",
							"parameter_shortname": "D",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"activeneedlecolor": [
						0.114,
						0.62,
						0.459,
						1
					],
					"id": "obj-247",
					"presentation": 1,
					"presentation_rect": [
						605,
						548,
						44,
						48
					],
					"hint": "Release · Spray, random position (grain)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ui D",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1065,
						96,
						22
					],
					"id": "obj-248"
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
						980,
						1010,
						44,
						48
					],
					"varname": "s8_tune",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "s8_tune",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-249",
					"presentation": 1,
					"presentation_rect": [
						655,
						548,
						44,
						48
					],
					"hint": "Transpose the sample in semitones"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980,
						1065,
						96,
						22
					],
					"id": "obj-250"
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Rev",
					"texton": "Rev",
					"patching_rect": [
						1120,
						1010,
						62,
						18
					],
					"varname": "s8_rev",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s8_rev",
							"parameter_shortname": "s8_rev",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"id": "obj-251",
					"presentation": 1,
					"presentation_rect": [
						760,
						550,
						62,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Freeze",
					"texton": "Freeze",
					"patching_rect": [
						1190,
						1010,
						63,
						18
					],
					"varname": "s8_freeze",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s8_freeze",
							"parameter_shortname": "s8_freeze",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.55,
						0.8,
						1,
						1
					],
					"id": "obj-252",
					"presentation": 1,
					"presentation_rect": [
						827,
						550,
						63,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Rec",
					"texton": "Rec",
					"patching_rect": [
						1120,
						1035,
						62,
						18
					],
					"varname": "s8_rec",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "s8_rec",
							"parameter_shortname": "s8_rec",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.89,
						0.29,
						0.29,
						1
					],
					"id": "obj-253",
					"presentation": 1,
					"presentation_rect": [
						760,
						572,
						62,
						18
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
						1190,
						1035,
						63,
						18
					],
					"varname": "s8_source",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"in",
								"mix"
							],
							"parameter_longname": "s8_source",
							"parameter_shortname": "s8_source",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-254",
					"presentation": 1,
					"presentation_rect": [
						827,
						572,
						63,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend rev",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1120,
						1120,
						89,
						22
					],
					"id": "obj-255"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend freeze",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1210,
						1120,
						110,
						22
					],
					"id": "obj-256"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend rec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						1120,
						89,
						22
					],
					"id": "obj-257"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend recsrc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1390,
						1120,
						110,
						22
					],
					"id": "obj-258"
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
						740,
						1150,
						120,
						18
					],
					"varname": "s8_slices",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"4",
								"8",
								"16",
								"32"
							],
							"parameter_longname": "s8_slices",
							"parameter_shortname": "s8_slices",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"id": "obj-259",
					"presentation": 1,
					"presentation_rect": [
						455,
						600,
						96,
						18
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
						870,
						1150,
						110,
						18
					],
					"varname": "s8_cut",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"equal",
								"transient"
							],
							"parameter_longname": "s8_cut",
							"parameter_shortname": "s8_cut",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-260",
					"presentation": 1,
					"presentation_rect": [
						555,
						600,
						96,
						18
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
						990,
						1150,
						100,
						18
					],
					"varname": "s8_bars",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"1 bar",
								"2 bar",
								"4 bar"
							],
							"parameter_longname": "s8_bars",
							"parameter_shortname": "s8_bars",
							"parameter_type": 2,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-261",
					"presentation": 1,
					"presentation_rect": [
						655,
						600,
						84,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend nslices",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						740,
						1180,
						117,
						22
					],
					"id": "obj-262"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						870,
						1180,
						89,
						22
					],
					"id": "obj-263"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend recbars",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000,
						1180,
						117,
						22
					],
					"id": "obj-264"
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
						1120,
						1150,
						63,
						22
					],
					"id": "obj-265",
					"presentation": 1,
					"presentation_rect": [
						743,
						598,
						52,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "kit",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1190,
						1150,
						35,
						22
					],
					"id": "obj-266",
					"presentation": 1,
					"presentation_rect": [
						799,
						598,
						28,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "normalize",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1240,
						1150,
						77,
						22
					],
					"id": "obj-267",
					"presentation": 1,
					"presentation_rect": [
						830,
						598,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route label knob recbtn setmode view dests",
					"numinlets": 2,
					"numoutlets": 7,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						740,
						1220,
						306,
						22
					],
					"id": "obj-268"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route A B C D",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						740,
						1250,
						103,
						22
					],
					"id": "obj-269"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route A B C D",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						940,
						1250,
						103,
						22
					],
					"id": "obj-270"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						740,
						1280,
						208,
						22
					],
					"id": "obj-271"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						990,
						1280,
						89,
						22
					],
					"id": "obj-272"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						790,
						1305,
						208,
						22
					],
					"id": "obj-273"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1060,
						1280,
						89,
						22
					],
					"id": "obj-274"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						840,
						1330,
						208,
						22
					],
					"id": "obj-275"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1130,
						1280,
						89,
						22
					],
					"id": "obj-276"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend _parameter_shortname",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						890,
						1355,
						208,
						22
					],
					"id": "obj-277"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1200,
						1280,
						89,
						22
					],
					"id": "obj-278"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1140,
						1250,
						89,
						22
					],
					"id": "obj-279"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						1250,
						89,
						22
					],
					"id": "obj-280"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dlabels 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						1250,
						131,
						22
					],
					"id": "obj-281"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Vol (dB) · CV out: P pitch 1 V/oct, G gate 5 V, M mod 0-5 V -> output 1-16",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						580,
						640,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-282",
					"presentation": 1,
					"presentation_rect": [
						656,
						342,
						480,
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
						1700,
						380,
						230,
						20
					],
					"varname": "drum",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"kick",
								"snare",
								"hihat"
							],
							"parameter_longname": "drum",
							"parameter_shortname": "drum",
							"parameter_type": 2,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-283",
					"presentation": 1,
					"presentation_rect": [
						904,
						372,
						230,
						20
					],
					"hint": "Drum whose sound is shown (follows the selected kick / snare / hihat track)"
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
						1700,
						420,
						44,
						48
					],
					"varname": "drum_kick_tune",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_tune",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-284",
					"presentation": 1,
					"presentation_rect": [
						904,
						398,
						44,
						48
					],
					"hint": "Kick pitch in semitones (C3 = 50 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						475,
						96,
						22
					],
					"id": "obj-285"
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
						1760,
						420,
						44,
						48
					],
					"varname": "drum_kick_punch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_punch",
							"parameter_shortname": "Punch",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 8,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-286",
					"presentation": 1,
					"presentation_rect": [
						962,
						398,
						44,
						48
					],
					"hint": "Punch: pitch at the attack, as a multiple of the base pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend punch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						475,
						103,
						22
					],
					"id": "obj-287"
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
						1820,
						420,
						44,
						48
					],
					"varname": "drum_kick_ptime",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_ptime",
							"parameter_shortname": "P.Time",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 200,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								40
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-288",
					"presentation": 1,
					"presentation_rect": [
						1020,
						398,
						44,
						48
					],
					"hint": "Pitch time: how fast the pitch drops to the base (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						475,
						103,
						22
					],
					"id": "obj-289"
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
						1880,
						420,
						44,
						48
					],
					"varname": "drum_kick_decay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_decay",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 50,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								300
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-290",
					"presentation": 1,
					"presentation_rect": [
						1078,
						398,
						44,
						48
					],
					"hint": "Decay of the kick (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						475,
						103,
						22
					],
					"id": "obj-291"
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
						1940,
						420,
						44,
						48
					],
					"varname": "drum_kick_drive",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_drive",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-292",
					"presentation": 1,
					"presentation_rect": [
						904,
						452,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						475,
						103,
						22
					],
					"id": "obj-293"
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
						2000,
						420,
						44,
						48
					],
					"varname": "drum_kick_click",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_kick_click",
							"parameter_shortname": "Click",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.2
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"id": "obj-294",
					"presentation": 1,
					"presentation_rect": [
						962,
						452,
						44,
						48
					],
					"hint": "Click: short noise burst at the attack"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend click",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						475,
						103,
						22
					],
					"id": "obj-295"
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
						1700,
						540,
						44,
						48
					],
					"varname": "drum_snare_tune",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_tune",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-296",
					"presentation": 1,
					"presentation_rect": [
						904,
						398,
						44,
						48
					],
					"hint": "Pitch of the snare tone in semitones (C3 = 180 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						595,
						96,
						22
					],
					"id": "obj-297"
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
						1760,
						540,
						44,
						48
					],
					"varname": "drum_snare_tdec",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_tdec",
							"parameter_shortname": "T.Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 500,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								80
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-298",
					"presentation": 1,
					"presentation_rect": [
						962,
						398,
						44,
						48
					],
					"hint": "Tone decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tdec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						595,
						96,
						22
					],
					"id": "obj-299"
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
						1820,
						540,
						44,
						48
					],
					"varname": "drum_snare_ndec",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_ndec",
							"parameter_shortname": "N.Decay",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								180
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-300",
					"presentation": 1,
					"presentation_rect": [
						1020,
						398,
						44,
						48
					],
					"hint": "Noise decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ndec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						595,
						96,
						22
					],
					"id": "obj-301"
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
						1880,
						540,
						44,
						48
					],
					"varname": "drum_snare_color",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_color",
							"parameter_shortname": "Color",
							"parameter_type": 0,
							"parameter_mmin": 300,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1800
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-302",
					"presentation": 1,
					"presentation_rect": [
						1078,
						398,
						44,
						48
					],
					"hint": "Color: high-pass cutoff of the noise (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						595,
						103,
						22
					],
					"id": "obj-303"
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
						1940,
						540,
						44,
						48
					],
					"varname": "drum_snare_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_mix",
							"parameter_shortname": "Mix",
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
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-304",
					"presentation": 1,
					"presentation_rect": [
						904,
						452,
						44,
						48
					],
					"hint": "Mix: 0 = tone only, 1 = noise only"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						595,
						89,
						22
					],
					"id": "obj-305"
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
						2000,
						540,
						44,
						48
					],
					"varname": "drum_snare_snap",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_snare_snap",
							"parameter_shortname": "Snap",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-306",
					"presentation": 1,
					"presentation_rect": [
						962,
						452,
						44,
						48
					],
					"hint": "Snap: very short noise burst at the attack"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend snap",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						595,
						96,
						22
					],
					"id": "obj-307"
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
						1700,
						660,
						44,
						48
					],
					"varname": "drum_hat_tone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_hat_tone",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 2000,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6000
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-308",
					"presentation": 1,
					"presentation_rect": [
						904,
						398,
						44,
						48
					],
					"hint": "Tone: high-pass cutoff and pitch of the metal squares (2-10 kHz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						715,
						96,
						22
					],
					"id": "obj-309"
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
						1760,
						660,
						44,
						48
					],
					"varname": "drum_hat_decay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_hat_decay",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1500,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								60
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-310",
					"presentation": 1,
					"presentation_rect": [
						962,
						398,
						44,
						48
					],
					"hint": "Decay (ms): short = closed, long = open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						715,
						103,
						22
					],
					"id": "obj-311"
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
						1820,
						660,
						44,
						48
					],
					"varname": "drum_hat_reso",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_hat_reso",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.95,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-312",
					"presentation": 1,
					"presentation_rect": [
						1020,
						398,
						44,
						48
					],
					"hint": "Resonance of the high-pass filter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						715,
						96,
						22
					],
					"id": "obj-313"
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
						1880,
						660,
						44,
						48
					],
					"varname": "drum_hat_metal",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "drum_hat_metal",
							"parameter_shortname": "Metal",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"activedialcolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"activeneedlecolor": [
						0.847,
						0.353,
						0.188,
						1
					],
					"hidden": 1,
					"id": "obj-314",
					"presentation": 1,
					"presentation_rect": [
						1078,
						398,
						44,
						48
					],
					"hint": "Metal: 0 = noise, 1 = six 808-style square waves"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend metal",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						715,
						103,
						22
					],
					"id": "obj-315"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "thispatcher",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1700,
						860,
						89,
						22
					],
					"id": "obj-316"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "sel 0 1 2",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1700,
						770,
						75,
						22
					],
					"id": "obj-317"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "script show drum_kick_tune, script show drum_kick_punch, script show drum_kick_ptime, script show drum_kick_decay, script show drum_kick_drive, script show drum_kick_click, script hide drum_snare_tune, script hide drum_snare_tdec, script hide drum_snare_ndec, script hide drum_snare_color, script hide drum_snare_mix, script hide drum_snare_snap, script hide drum_hat_tone, script hide drum_hat_decay, script hide drum_hat_reso, script hide drum_hat_metal",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						800,
						3199,
						22
					],
					"id": "obj-318"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "script hide drum_kick_tune, script hide drum_kick_punch, script hide drum_kick_ptime, script hide drum_kick_decay, script hide drum_kick_drive, script hide drum_kick_click, script show drum_snare_tune, script show drum_snare_tdec, script show drum_snare_ndec, script show drum_snare_color, script show drum_snare_mix, script show drum_snare_snap, script hide drum_hat_tone, script hide drum_hat_decay, script hide drum_hat_reso, script hide drum_hat_metal",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1720,
						820,
						3199,
						22
					],
					"id": "obj-319"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "script hide drum_kick_tune, script hide drum_kick_punch, script hide drum_kick_ptime, script hide drum_kick_decay, script hide drum_kick_drive, script hide drum_kick_click, script hide drum_snare_tune, script hide drum_snare_tdec, script hide drum_snare_ndec, script hide drum_snare_color, script hide drum_snare_mix, script hide drum_snare_snap, script show drum_hat_tone, script show drum_hat_decay, script show drum_hat_reso, script show drum_hat_metal",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1740,
						840,
						3199,
						22
					],
					"id": "obj-320"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route sel",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1960,
						380,
						75,
						22
					],
					"id": "obj-321"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "sel 4 5 6",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1960,
						410,
						75,
						22
					],
					"id": "obj-322"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1960,
						440,
						30,
						22
					],
					"id": "obj-323"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						440,
						30,
						22
					],
					"id": "obj-324"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2040,
						440,
						30,
						22
					],
					"id": "obj-325"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Drum sound: follows the selected kick / snare / hihat track",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1700,
						350,
						400,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-326",
					"presentation": 1,
					"presentation_rect": [
						904,
						508,
						230,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sampler: drop an audio file (or a folder = kit) on the waveform, or use replace / kit",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100,
						370,
						600,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-327",
					"presentation": 1,
					"presentation_rect": [
						10,
						626,
						600,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "CV: pick the outputs with P / G / M next to each track (also on send~ <t>_gpcv_pitch|gate|mod)",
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
					"id": "obj-328",
					"presentation": 1,
					"presentation_rect": [
						10,
						646,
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
						"obj-28",
						0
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
						"obj-29",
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
						"obj-17",
						1
					],
					"destination": [
						"obj-30",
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
						"obj-30",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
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
						"obj-30",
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
						"obj-29",
						0
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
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
						"obj-30",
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
						"obj-30",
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
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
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
						"obj-30",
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
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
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
						"obj-30",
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
						"obj-48",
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
						"obj-49",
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
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						1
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
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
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
						"obj-51",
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
						"obj-52",
						2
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
						"obj-17",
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
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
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
						"obj-53",
						1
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
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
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
						"obj-53",
						2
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
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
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
						"obj-53",
						3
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						4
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
						"obj-90",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						5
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						6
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
						"obj-62",
						0
					],
					"destination": [
						"obj-92",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						7
					],
					"destination": [
						"obj-63",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						8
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
						"obj-64",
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
						"obj-94",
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
						"obj-53",
						9
					],
					"destination": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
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
						"obj-53",
						10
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						11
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
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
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
						"obj-53",
						12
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
						"obj-98",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-98",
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
						"obj-53",
						13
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
						"obj-99",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-99",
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
						"obj-53",
						14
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						15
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
						"obj-101",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						16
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						17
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
						"obj-103",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						18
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						19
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
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-105",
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
						"obj-53",
						20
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
						"obj-106",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-106",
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
						"obj-53",
						21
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
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-107",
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
						"obj-108",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-109",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-109",
						1
					],
					"destination": [
						"obj-111",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						0
					],
					"destination": [
						"obj-114",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-114",
						0
					],
					"destination": [
						"obj-115",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-115",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-115",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						0
					],
					"destination": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-115",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-117",
						0
					],
					"destination": [
						"obj-118",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-118",
						0
					],
					"destination": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-119",
						0
					],
					"destination": [
						"obj-120",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-120",
						0
					],
					"destination": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						0
					],
					"destination": [
						"obj-122",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-122",
						0
					],
					"destination": [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						1
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-123",
						0
					],
					"destination": [
						"obj-124",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-124",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-124",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						1
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-124",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-126",
						0
					],
					"destination": [
						"obj-127",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-127",
						0
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-128",
						0
					],
					"destination": [
						"obj-129",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-129",
						0
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						0
					],
					"destination": [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-131",
						0
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						2
					],
					"destination": [
						"obj-132",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-132",
						0
					],
					"destination": [
						"obj-133",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-133",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-133",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						2
					],
					"destination": [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-133",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-135",
						0
					],
					"destination": [
						"obj-136",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-136",
						0
					],
					"destination": [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-137",
						0
					],
					"destination": [
						"obj-138",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-138",
						0
					],
					"destination": [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-139",
						0
					],
					"destination": [
						"obj-140",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-140",
						0
					],
					"destination": [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						3
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-141",
						0
					],
					"destination": [
						"obj-142",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						3
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-144",
						0
					],
					"destination": [
						"obj-145",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-145",
						0
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-146",
						0
					],
					"destination": [
						"obj-147",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-147",
						0
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-148",
						0
					],
					"destination": [
						"obj-149",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-149",
						0
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						4
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						0
					],
					"destination": [
						"obj-151",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-151",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-151",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						4
					],
					"destination": [
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-151",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-153",
						0
					],
					"destination": [
						"obj-154",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-154",
						0
					],
					"destination": [
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-155",
						0
					],
					"destination": [
						"obj-156",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-156",
						0
					],
					"destination": [
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-157",
						0
					],
					"destination": [
						"obj-158",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-158",
						0
					],
					"destination": [
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						5
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-159",
						0
					],
					"destination": [
						"obj-160",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-160",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-160",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						5
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-160",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-162",
						0
					],
					"destination": [
						"obj-163",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-163",
						0
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-164",
						0
					],
					"destination": [
						"obj-165",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						0
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-166",
						0
					],
					"destination": [
						"obj-167",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-167",
						0
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						6
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-168",
						0
					],
					"destination": [
						"obj-169",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-169",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-169",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						6
					],
					"destination": [
						"obj-170",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-169",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-171",
						0
					],
					"destination": [
						"obj-172",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						0
					],
					"destination": [
						"obj-170",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						0
					],
					"destination": [
						"obj-174",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-174",
						0
					],
					"destination": [
						"obj-170",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-175",
						0
					],
					"destination": [
						"obj-176",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-176",
						0
					],
					"destination": [
						"obj-170",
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
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-178",
						0
					],
					"destination": [
						"obj-179",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-181",
						0
					],
					"destination": [
						"obj-182",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-181",
						1
					],
					"destination": [
						"obj-183",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-182",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-183",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-184",
						0
					],
					"destination": [
						"obj-185",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-185",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-186",
						0
					],
					"destination": [
						"obj-187",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-187",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-188",
						0
					],
					"destination": [
						"obj-189",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-189",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-190",
						0
					],
					"destination": [
						"obj-191",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-191",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-192",
						0
					],
					"destination": [
						"obj-193",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-193",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-194",
						0
					],
					"destination": [
						"obj-198",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-198",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-195",
						0
					],
					"destination": [
						"obj-199",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-199",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-196",
						0
					],
					"destination": [
						"obj-200",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-200",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-197",
						0
					],
					"destination": [
						"obj-201",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-201",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-202",
						0
					],
					"destination": [
						"obj-205",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-205",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-203",
						0
					],
					"destination": [
						"obj-206",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-206",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-204",
						0
					],
					"destination": [
						"obj-207",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-207",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-210",
						0
					],
					"destination": [
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-168",
						1
					],
					"destination": [
						"obj-211",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						0
					],
					"destination": [
						"obj-212",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						1
					],
					"destination": [
						"obj-213",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						0
					],
					"destination": [
						"obj-214",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-214",
						0
					],
					"destination": [
						"obj-184",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						0
					],
					"destination": [
						"obj-215",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-215",
						0
					],
					"destination": [
						"obj-184",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						1
					],
					"destination": [
						"obj-216",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-216",
						0
					],
					"destination": [
						"obj-186",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						1
					],
					"destination": [
						"obj-217",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-217",
						0
					],
					"destination": [
						"obj-186",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						2
					],
					"destination": [
						"obj-218",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-218",
						0
					],
					"destination": [
						"obj-188",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						2
					],
					"destination": [
						"obj-219",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-219",
						0
					],
					"destination": [
						"obj-188",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						3
					],
					"destination": [
						"obj-220",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-220",
						0
					],
					"destination": [
						"obj-190",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						3
					],
					"destination": [
						"obj-221",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-221",
						0
					],
					"destination": [
						"obj-190",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						2
					],
					"destination": [
						"obj-222",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-222",
						0
					],
					"destination": [
						"obj-196",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						3
					],
					"destination": [
						"obj-223",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-223",
						0
					],
					"destination": [
						"obj-178",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						4
					],
					"destination": [
						"obj-180",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-211",
						5
					],
					"destination": [
						"obj-224",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-224",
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
						"obj-108",
						7
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-225",
						0
					],
					"destination": [
						"obj-226",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-226",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-226",
						0
					],
					"destination": [
						"obj-109",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						7
					],
					"destination": [
						"obj-227",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-226",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-228",
						0
					],
					"destination": [
						"obj-229",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-229",
						0
					],
					"destination": [
						"obj-227",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-230",
						0
					],
					"destination": [
						"obj-231",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-231",
						0
					],
					"destination": [
						"obj-227",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-232",
						0
					],
					"destination": [
						"obj-233",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-233",
						0
					],
					"destination": [
						"obj-227",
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
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						0
					],
					"destination": [
						"obj-236",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-236",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-238",
						0
					],
					"destination": [
						"obj-239",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-238",
						1
					],
					"destination": [
						"obj-240",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-239",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-240",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-241",
						0
					],
					"destination": [
						"obj-242",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-242",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-243",
						0
					],
					"destination": [
						"obj-244",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-244",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-245",
						0
					],
					"destination": [
						"obj-246",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-246",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-247",
						0
					],
					"destination": [
						"obj-248",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-248",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-249",
						0
					],
					"destination": [
						"obj-250",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-250",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-251",
						0
					],
					"destination": [
						"obj-255",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-255",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-252",
						0
					],
					"destination": [
						"obj-256",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-256",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-253",
						0
					],
					"destination": [
						"obj-257",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-257",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-254",
						0
					],
					"destination": [
						"obj-258",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-258",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-259",
						0
					],
					"destination": [
						"obj-262",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-262",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-260",
						0
					],
					"destination": [
						"obj-263",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-263",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-261",
						0
					],
					"destination": [
						"obj-264",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-264",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-265",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-267",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-225",
						1
					],
					"destination": [
						"obj-268",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						0
					],
					"destination": [
						"obj-269",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						1
					],
					"destination": [
						"obj-270",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						0
					],
					"destination": [
						"obj-271",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-271",
						0
					],
					"destination": [
						"obj-241",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						0
					],
					"destination": [
						"obj-272",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-272",
						0
					],
					"destination": [
						"obj-241",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						1
					],
					"destination": [
						"obj-273",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-273",
						0
					],
					"destination": [
						"obj-243",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						1
					],
					"destination": [
						"obj-274",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-274",
						0
					],
					"destination": [
						"obj-243",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						2
					],
					"destination": [
						"obj-275",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-275",
						0
					],
					"destination": [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						2
					],
					"destination": [
						"obj-276",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-276",
						0
					],
					"destination": [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						3
					],
					"destination": [
						"obj-277",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-277",
						0
					],
					"destination": [
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						3
					],
					"destination": [
						"obj-278",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-278",
						0
					],
					"destination": [
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						2
					],
					"destination": [
						"obj-279",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-279",
						0
					],
					"destination": [
						"obj-253",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						3
					],
					"destination": [
						"obj-280",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-280",
						0
					],
					"destination": [
						"obj-235",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						4
					],
					"destination": [
						"obj-237",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-268",
						5
					],
					"destination": [
						"obj-281",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-281",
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
						"obj-284",
						0
					],
					"destination": [
						"obj-285",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-285",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-286",
						0
					],
					"destination": [
						"obj-287",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-287",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-288",
						0
					],
					"destination": [
						"obj-289",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-289",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-290",
						0
					],
					"destination": [
						"obj-291",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-291",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-292",
						0
					],
					"destination": [
						"obj-293",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-293",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-294",
						0
					],
					"destination": [
						"obj-295",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-296",
						0
					],
					"destination": [
						"obj-297",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-297",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-298",
						0
					],
					"destination": [
						"obj-299",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-299",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-300",
						0
					],
					"destination": [
						"obj-301",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-301",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-302",
						0
					],
					"destination": [
						"obj-303",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						0
					],
					"destination": [
						"obj-305",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-305",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-306",
						0
					],
					"destination": [
						"obj-307",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-307",
						0
					],
					"destination": [
						"obj-150",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-308",
						0
					],
					"destination": [
						"obj-309",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-309",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-310",
						0
					],
					"destination": [
						"obj-311",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-311",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-312",
						0
					],
					"destination": [
						"obj-313",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-313",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-314",
						0
					],
					"destination": [
						"obj-315",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-315",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-283",
						0
					],
					"destination": [
						"obj-317",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-317",
						0
					],
					"destination": [
						"obj-318",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-318",
						0
					],
					"destination": [
						"obj-316",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-317",
						1
					],
					"destination": [
						"obj-319",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-319",
						0
					],
					"destination": [
						"obj-316",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-317",
						2
					],
					"destination": [
						"obj-320",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-320",
						0
					],
					"destination": [
						"obj-316",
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
						"obj-321",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-321",
						0
					],
					"destination": [
						"obj-322",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-322",
						0
					],
					"destination": [
						"obj-323",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-323",
						0
					],
					"destination": [
						"obj-283",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-322",
						1
					],
					"destination": [
						"obj-324",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-324",
						0
					],
					"destination": [
						"obj-283",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-322",
						2
					],
					"destination": [
						"obj-325",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-325",
						0
					],
					"destination": [
						"obj-283",
						0
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
