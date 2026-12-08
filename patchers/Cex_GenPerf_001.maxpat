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
			1440,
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
					],
					"varname": "bpm"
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
								"sound 1",
								"sound 2",
								"mod"
							],
							"parameter_longname": "rotopage",
							"parameter_shortname": "rotopage",
							"parameter_type": 2,
							"parameter_mmax": 3,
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
					"hint": "Roto-Control page, chosen with the arrows < > on the Roto-Control (banks 1-8 .. 25-32): rhythm = steps..range, sound 1 = sound knobs 1-8, sound 2 = sound knobs 9-14 + loop, lock, mod = matrix amounts, source, rate, volume"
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
					"hint": "MIDI channel of bank 1 of the Roto-Control setup (banks 2, 3, 4 = this channel -1, -2, -3)"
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
						1130,
						264
					]
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						2300,
						20,
						150,
						100
					],
					"id": "obj-49",
					"presentation": 1,
					"presentation_rect": [
						10,
						362,
						450,
						268
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Rhythm · melody of the selected track",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						2300,
						130,
						150,
						20
					],
					"id": "obj-50",
					"presentation": 1,
					"presentation_rect": [
						18,
						366,
						434,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						2460,
						20,
						150,
						100
					],
					"id": "obj-51",
					"presentation": 1,
					"presentation_rect": [
						470,
						362,
						450,
						268
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sound of the selected track",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						2460,
						130,
						150,
						20
					],
					"id": "obj-52",
					"presentation": 1,
					"presentation_rect": [
						478,
						366,
						434,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						2620,
						20,
						150,
						100
					],
					"id": "obj-53",
					"presentation": 1,
					"presentation_rect": [
						930,
						362,
						450,
						268
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Modulation (3rd CV) of the selected track",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						2620,
						130,
						150,
						20
					],
					"id": "obj-54",
					"presentation": 1,
					"presentation_rect": [
						938,
						366,
						434,
						20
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
					"id": "obj-55",
					"presentation": 1,
					"presentation_rect": [
						18,
						390,
						210,
						232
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
						300,
						230,
						64
					],
					"textfile": {
						"filename": "gp_ring.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-56",
					"presentation": 1,
					"presentation_rect": [
						938,
						416,
						434,
						64
					]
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
						1650,
						260,
						68,
						22
					],
					"id": "obj-57"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "view mod",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1650,
						290,
						70,
						22
					],
					"id": "obj-58"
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
					"id": "obj-59",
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
					"id": "obj-60"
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
					"id": "obj-61"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate oct range loop lock chord mod ratei m1d m2d m3d m4d m5d m1a m2a m3a m4a m5a",
					"numinlets": 2,
					"numoutlets": 24,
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
						"",
						""
					],
					"patching_rect": [
						760,
						370,
						768,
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
					"id": "obj-63",
					"presentation": 1,
					"presentation_rect": [
						236,
						390,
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
					"id": "obj-64",
					"presentation": 1,
					"presentation_rect": [
						290,
						390,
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
					"id": "obj-65",
					"presentation": 1,
					"presentation_rect": [
						344,
						390,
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
					"id": "obj-66",
					"presentation": 1,
					"presentation_rect": [
						398,
						390,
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
					"id": "obj-67",
					"presentation": 1,
					"presentation_rect": [
						236,
						444,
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
					"id": "obj-68",
					"presentation": 1,
					"presentation_rect": [
						290,
						444,
						44,
						48
					],
					"hint": "Gate length in % of the step"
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
						1120,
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
					"id": "obj-69",
					"presentation": 1,
					"presentation_rect": [
						344,
						444,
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
						1180,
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
					"id": "obj-70",
					"presentation": 1,
					"presentation_rect": [
						398,
						444,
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
						1240,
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
					"id": "obj-71",
					"presentation": 1,
					"presentation_rect": [
						236,
						498,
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
						1300,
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
					"id": "obj-72",
					"presentation": 1,
					"presentation_rect": [
						290,
						498,
						44,
						48
					],
					"hint": "100 = the phrase repeats, lower = it slowly mutates, 0 = random"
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
						1360,
						450,
						44,
						48
					],
					"varname": "chord",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "chord",
							"parameter_shortname": "chord",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 4,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-73",
					"presentation": 1,
					"presentation_rect": [
						344,
						498,
						44,
						48
					],
					"hint": "Chord: notes per hit, stacked in thirds of the scale (1 = single note). Synth tracks 1-3 only"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Notes of the scale (click to add / remove)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1440,
						420,
						300,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-74",
					"presentation": 1,
					"presentation_rect": [
						236,
						554,
						216,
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
						1440,
						450,
						250,
						48
					],
					"textfile": {
						"filename": "gp_keys.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-75",
					"presentation": 1,
					"presentation_rect": [
						236,
						574,
						216,
						48
					],
					"hint": "Notes of the scale: click a key to add or remove it (dot = root)"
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
					"id": "obj-76",
					"presentation": 1,
					"presentation_rect": [
						938,
						390,
						330,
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
					"id": "obj-77",
					"presentation": 1,
					"presentation_rect": [
						1276,
						391,
						96,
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
					"id": "obj-78",
					"presentation": 1,
					"presentation_rect": [
						938,
						488,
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
					"id": "obj-79",
					"presentation": 1,
					"presentation_rect": [
						954,
						488,
						340,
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
					"id": "obj-80",
					"presentation": 1,
					"presentation_rect": [
						1302,
						489,
						70,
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
					"id": "obj-81",
					"presentation": 1,
					"presentation_rect": [
						938,
						514,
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
					"id": "obj-82",
					"presentation": 1,
					"presentation_rect": [
						954,
						514,
						340,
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
					"id": "obj-83",
					"presentation": 1,
					"presentation_rect": [
						1302,
						515,
						70,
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
					"id": "obj-84",
					"presentation": 1,
					"presentation_rect": [
						938,
						540,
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
					"id": "obj-85",
					"presentation": 1,
					"presentation_rect": [
						954,
						540,
						340,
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
					"id": "obj-86",
					"presentation": 1,
					"presentation_rect": [
						1302,
						541,
						70,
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
					"id": "obj-87",
					"presentation": 1,
					"presentation_rect": [
						938,
						566,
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
					"id": "obj-88",
					"presentation": 1,
					"presentation_rect": [
						954,
						566,
						340,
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
					"id": "obj-89",
					"presentation": 1,
					"presentation_rect": [
						1302,
						567,
						70,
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
					"id": "obj-90",
					"presentation": 1,
					"presentation_rect": [
						938,
						592,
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
					"id": "obj-91",
					"presentation": 1,
					"presentation_rect": [
						954,
						592,
						340,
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
					"id": "obj-92",
					"presentation": 1,
					"presentation_rect": [
						1302,
						593,
						70,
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
					"id": "obj-93"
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
					"id": "obj-94"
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
					"id": "obj-95"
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
					"id": "obj-96"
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
					"id": "obj-97"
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
					"id": "obj-98"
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
					"id": "obj-99"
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
					"id": "obj-100"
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
					"id": "obj-101"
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
					"id": "obj-102"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps chord",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1710,
						540,
						124,
						22
					],
					"id": "obj-103"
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
						1805,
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
					"text": "prepend ps ratei",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1900,
						540,
						124,
						22
					],
					"id": "obj-105"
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
						1995,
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
					"text": "prepend ps m2d",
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
					"id": "obj-107"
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
						2185,
						540,
						110,
						22
					],
					"id": "obj-108"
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
						2280,
						540,
						110,
						22
					],
					"id": "obj-109"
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
						2375,
						540,
						110,
						22
					],
					"id": "obj-110"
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
						2470,
						540,
						110,
						22
					],
					"id": "obj-111"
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
						2565,
						540,
						110,
						22
					],
					"id": "obj-112"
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
						2660,
						540,
						110,
						22
					],
					"id": "obj-113"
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
						2755,
						540,
						110,
						22
					],
					"id": "obj-114"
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
						2850,
						540,
						110,
						22
					],
					"id": "obj-115"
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
					"id": "obj-116"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-117",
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
					"id": "obj-118",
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
					"id": "obj-119",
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
					"id": "obj-120"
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
					"id": "obj-121"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_preset.js",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1200,
						20,
						445,
						30
					],
					"textfile": {
						"filename": "gp_preset.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-122",
					"presentation": 1,
					"presentation_rect": [
						455,
						8,
						445,
						30
					],
					"hint": "New (click twice within 2 s) = start again from scratch, saved presets are kept · Presets: click = recall · Store, then a slot (or shift+click) = save sequencer, sounds, samplers, volumes and BPM · alt+click = delete"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.poly~ mono",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						400,
						103,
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-124",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-126",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-128",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-130",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-131"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.poly~ mono",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						400,
						103,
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-133",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-135",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-137",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-139",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-140"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.poly~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-142",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-144",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-146",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-148",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-149"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-151",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-153",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-155",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-157",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-158"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-160",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-162",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-164",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-166",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-167"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-169",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-171",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-173",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-175",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-176"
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
					"id": "obj-177"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-178",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-179"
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
					"id": "obj-180",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-181"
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
					"id": "obj-182",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-183"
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
					"id": "obj-184",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-185"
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
					"id": "obj-186",
					"presentation": 1,
					"presentation_rect": [
						478,
						391,
						80,
						20
					],
					"varname": "s7_label",
					"hidden": 1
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
					"id": "obj-187",
					"presentation": 1,
					"presentation_rect": [
						558,
						390,
						355,
						20
					],
					"hidden": 1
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
					"id": "obj-188"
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
					"id": "obj-189",
					"presentation": 1,
					"presentation_rect": [
						478,
						434,
						435,
						54
					],
					"varname": "s7_view",
					"hidden": 1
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
					"varname": "s7_drop",
					"id": "obj-190",
					"presentation": 1,
					"presentation_rect": [
						478,
						434,
						435,
						54
					],
					"hidden": 1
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
					"id": "obj-191"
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
					"id": "obj-192"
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
					"id": "obj-193",
					"presentation": 1,
					"presentation_rect": [
						478,
						490,
						44,
						48
					],
					"hint": "Start (one-shot) · Slice: which slice or kit sample plays, see Play (slice, kit) · Position (grain, wave)",
					"hidden": 1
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
					"id": "obj-194"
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
					"id": "obj-195",
					"presentation": 1,
					"presentation_rect": [
						528,
						490,
						44,
						48
					],
					"hint": "Length (one-shot, slice, kit) · Grain size 10-500 ms (grain) · Window 64-4096 samples (wave)",
					"hidden": 1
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
					"id": "obj-196"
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
					"id": "obj-197",
					"presentation": 1,
					"presentation_rect": [
						578,
						490,
						44,
						48
					],
					"hint": "Attack · Density 1-100 grains/s (grain)",
					"hidden": 1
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
					"id": "obj-198"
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
					"id": "obj-199",
					"presentation": 1,
					"presentation_rect": [
						628,
						490,
						44,
						48
					],
					"hint": "Release · Spray, random position (grain)",
					"hidden": 1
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
					"id": "obj-200"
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
					"id": "obj-201",
					"presentation": 1,
					"presentation_rect": [
						678,
						490,
						44,
						48
					],
					"hint": "Transpose the sample in semitones",
					"hidden": 1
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
					"id": "obj-202"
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
					"id": "obj-203",
					"presentation": 1,
					"presentation_rect": [
						783,
						492,
						62,
						18
					],
					"hidden": 1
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
					"id": "obj-204",
					"presentation": 1,
					"presentation_rect": [
						850,
						492,
						63,
						18
					],
					"hidden": 1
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
					"id": "obj-205",
					"presentation": 1,
					"presentation_rect": [
						783,
						514,
						62,
						18
					],
					"hidden": 1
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
					"id": "obj-206",
					"presentation": 1,
					"presentation_rect": [
						850,
						514,
						63,
						18
					],
					"hidden": 1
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
					"id": "obj-207"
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
					"id": "obj-208"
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
					"id": "obj-209"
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
					"id": "obj-210"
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
					"id": "obj-211",
					"presentation": 1,
					"presentation_rect": [
						478,
						542,
						76,
						18
					],
					"hint": "Slice and kit modes: number of slices",
					"hidden": 1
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
					"id": "obj-212",
					"presentation": 1,
					"presentation_rect": [
						558,
						542,
						92,
						18
					],
					"hint": "Slices of equal length or cut on the transients",
					"hidden": 1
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
						1210,
						160,
						18
					],
					"varname": "s7_play",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"fixed",
								"step",
								"note",
								"random"
							],
							"parameter_longname": "s7_play",
							"parameter_shortname": "s7_play",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-213",
					"presentation": 1,
					"presentation_rect": [
						654,
						542,
						162,
						18
					],
					"hint": "Slice and kit modes: which slice each note plays · fixed = the one chosen with the Slice knob · step = step k of the pattern plays slice + k · note = the note moves the slice (C3 = chosen slice) · random = any slice",
					"hidden": 1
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
					"id": "obj-214",
					"presentation": 1,
					"presentation_rect": [
						820,
						542,
						93,
						18
					],
					"hint": "Length of the recording (Rec)",
					"hidden": 1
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
					"id": "obj-215"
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
					"id": "obj-216"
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
					"id": "obj-217"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend play",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1180,
						96,
						22
					],
					"id": "obj-218"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Load",
					"texton": "Load",
					"patching_rect": [
						400,
						1120,
						50,
						18
					],
					"varname": "s7_browse",
					"id": "obj-219",
					"presentation": 1,
					"presentation_rect": [
						712,
						413,
						44,
						18
					],
					"hint": "Sample browser: pick a file, hear the preview, load it into this sampler (arrows, Enter, type to filter)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1142,
						40,
						22
					],
					"id": "obj-220"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "browse",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1164,
						56,
						22
					],
					"id": "obj-221"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Kit",
					"texton": "Kit",
					"patching_rect": [
						460,
						1120,
						50,
						18
					],
					"varname": "s7_kit",
					"id": "obj-222",
					"presentation": 1,
					"presentation_rect": [
						760,
						413,
						44,
						18
					],
					"hint": "Kit: load a folder of samples as a kit (one sample per slice)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460,
						1142,
						40,
						22
					],
					"id": "obj-223"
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
						460,
						1164,
						35,
						22
					],
					"id": "obj-224"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Norm",
					"texton": "Norm",
					"patching_rect": [
						520,
						1120,
						50,
						18
					],
					"varname": "s7_norm",
					"id": "obj-225",
					"presentation": 1,
					"presentation_rect": [
						821,
						413,
						44,
						18
					],
					"hint": "Normalize the sample (peak -0.4 dB)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						1142,
						40,
						22
					],
					"id": "obj-226"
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
						1164,
						77,
						22
					],
					"id": "obj-227"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "CDP",
					"texton": "CDP",
					"patching_rect": [
						580,
						1120,
						50,
						18
					],
					"varname": "s7_cdp",
					"id": "obj-228",
					"presentation": 1,
					"presentation_rect": [
						869,
						413,
						44,
						18
					],
					"hint": "CDP: process the sample of this sampler with a CDP8 recipe (spectral, waveset, rhythm, grain, scale, hybrid, space)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580,
						1142,
						40,
						22
					],
					"id": "obj-229"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cdp",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580,
						1164,
						35,
						22
					],
					"id": "obj-230"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend browse 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1190,
						124,
						22
					],
					"id": "obj-231"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cdp 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580,
						1190,
						103,
						22
					],
					"id": "obj-232"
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
					"id": "obj-233"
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
					"id": "obj-234"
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
					"id": "obj-235"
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
					"id": "obj-236"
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
					"id": "obj-237"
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
					"id": "obj-238"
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
					"id": "obj-239"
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
					"id": "obj-240"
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
					"id": "obj-241"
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
					"id": "obj-242"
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
					"id": "obj-243"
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
					"id": "obj-244"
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
					"id": "obj-245"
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
					"id": "obj-246"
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
					"id": "obj-247"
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
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-248",
					"presentation": 1,
					"presentation_rect": [
						1146,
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
					"id": "obj-249"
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
					"id": "obj-250",
					"presentation": 1,
					"presentation_rect": [
						1252,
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
					"id": "obj-251"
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
					"id": "obj-252",
					"presentation": 1,
					"presentation_rect": [
						1298,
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
					"id": "obj-253"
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
					"id": "obj-254",
					"presentation": 1,
					"presentation_rect": [
						1344,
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
					"id": "obj-255"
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
					"id": "obj-256",
					"presentation": 1,
					"presentation_rect": [
						478,
						391,
						80,
						20
					],
					"varname": "s8_label",
					"hidden": 1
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
					"id": "obj-257",
					"presentation": 1,
					"presentation_rect": [
						558,
						390,
						355,
						20
					],
					"hidden": 1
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
					"id": "obj-258"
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
					"id": "obj-259",
					"presentation": 1,
					"presentation_rect": [
						478,
						434,
						435,
						54
					],
					"varname": "s8_view",
					"hidden": 1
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
					"varname": "s8_drop",
					"id": "obj-260",
					"presentation": 1,
					"presentation_rect": [
						478,
						434,
						435,
						54
					],
					"hidden": 1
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
					"id": "obj-261"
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
					"id": "obj-262"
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
					"id": "obj-263",
					"presentation": 1,
					"presentation_rect": [
						478,
						490,
						44,
						48
					],
					"hint": "Start (one-shot) · Slice: which slice or kit sample plays, see Play (slice, kit) · Position (grain, wave)",
					"hidden": 1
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
					"id": "obj-264"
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
					"id": "obj-265",
					"presentation": 1,
					"presentation_rect": [
						528,
						490,
						44,
						48
					],
					"hint": "Length (one-shot, slice, kit) · Grain size 10-500 ms (grain) · Window 64-4096 samples (wave)",
					"hidden": 1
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
					"id": "obj-266"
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
					"id": "obj-267",
					"presentation": 1,
					"presentation_rect": [
						578,
						490,
						44,
						48
					],
					"hint": "Attack · Density 1-100 grains/s (grain)",
					"hidden": 1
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
					"id": "obj-268"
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
					"id": "obj-269",
					"presentation": 1,
					"presentation_rect": [
						628,
						490,
						44,
						48
					],
					"hint": "Release · Spray, random position (grain)",
					"hidden": 1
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
					"id": "obj-270"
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
					"id": "obj-271",
					"presentation": 1,
					"presentation_rect": [
						678,
						490,
						44,
						48
					],
					"hint": "Transpose the sample in semitones",
					"hidden": 1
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
					"id": "obj-272"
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
					"id": "obj-273",
					"presentation": 1,
					"presentation_rect": [
						783,
						492,
						62,
						18
					],
					"hidden": 1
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
					"id": "obj-274",
					"presentation": 1,
					"presentation_rect": [
						850,
						492,
						63,
						18
					],
					"hidden": 1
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
					"id": "obj-275",
					"presentation": 1,
					"presentation_rect": [
						783,
						514,
						62,
						18
					],
					"hidden": 1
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
					"id": "obj-276",
					"presentation": 1,
					"presentation_rect": [
						850,
						514,
						63,
						18
					],
					"hidden": 1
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
					"id": "obj-277"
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
					"id": "obj-278"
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
					"id": "obj-279"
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
					"id": "obj-280"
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
					"id": "obj-281",
					"presentation": 1,
					"presentation_rect": [
						478,
						542,
						76,
						18
					],
					"hint": "Slice and kit modes: number of slices",
					"hidden": 1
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
					"id": "obj-282",
					"presentation": 1,
					"presentation_rect": [
						558,
						542,
						92,
						18
					],
					"hint": "Slices of equal length or cut on the transients",
					"hidden": 1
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
						1210,
						160,
						18
					],
					"varname": "s8_play",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"fixed",
								"step",
								"note",
								"random"
							],
							"parameter_longname": "s8_play",
							"parameter_shortname": "s8_play",
							"parameter_type": 2,
							"parameter_mmax": 3,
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
						654,
						542,
						162,
						18
					],
					"hint": "Slice and kit modes: which slice each note plays · fixed = the one chosen with the Slice knob · step = step k of the pattern plays slice + k · note = the note moves the slice (C3 = chosen slice) · random = any slice",
					"hidden": 1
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
					"id": "obj-284",
					"presentation": 1,
					"presentation_rect": [
						820,
						542,
						93,
						18
					],
					"hint": "Length of the recording (Rec)",
					"hidden": 1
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
					"id": "obj-285"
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
					"id": "obj-286"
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
					"id": "obj-287"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend play",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1130,
						1180,
						96,
						22
					],
					"id": "obj-288"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Load",
					"texton": "Load",
					"patching_rect": [
						1120,
						1120,
						50,
						18
					],
					"varname": "s8_browse",
					"id": "obj-289",
					"presentation": 1,
					"presentation_rect": [
						712,
						413,
						44,
						18
					],
					"hint": "Sample browser: pick a file, hear the preview, load it into this sampler (arrows, Enter, type to filter)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1120,
						1142,
						40,
						22
					],
					"id": "obj-290"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "browse",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1120,
						1164,
						56,
						22
					],
					"id": "obj-291"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Kit",
					"texton": "Kit",
					"patching_rect": [
						1180,
						1120,
						50,
						18
					],
					"varname": "s8_kit",
					"id": "obj-292",
					"presentation": 1,
					"presentation_rect": [
						760,
						413,
						44,
						18
					],
					"hint": "Kit: load a folder of samples as a kit (one sample per slice)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						1142,
						40,
						22
					],
					"id": "obj-293"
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
						1180,
						1164,
						35,
						22
					],
					"id": "obj-294"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Norm",
					"texton": "Norm",
					"patching_rect": [
						1240,
						1120,
						50,
						18
					],
					"varname": "s8_norm",
					"id": "obj-295",
					"presentation": 1,
					"presentation_rect": [
						821,
						413,
						44,
						18
					],
					"hint": "Normalize the sample (peak -0.4 dB)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1240,
						1142,
						40,
						22
					],
					"id": "obj-296"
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
						1164,
						77,
						22
					],
					"id": "obj-297"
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "CDP",
					"texton": "CDP",
					"patching_rect": [
						1300,
						1120,
						50,
						18
					],
					"varname": "s8_cdp",
					"id": "obj-298",
					"presentation": 1,
					"presentation_rect": [
						869,
						413,
						44,
						18
					],
					"hint": "CDP: process the sample of this sampler with a CDP8 recipe (spectral, waveset, rhythm, grain, scale, hybrid, space)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						1142,
						40,
						22
					],
					"id": "obj-299"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cdp",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						1164,
						35,
						22
					],
					"id": "obj-300"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend browse 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1120,
						1190,
						124,
						22
					],
					"id": "obj-301"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cdp 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						1190,
						103,
						22
					],
					"id": "obj-302"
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
					"id": "obj-303"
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
					"id": "obj-304"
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
					"id": "obj-305"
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
					"id": "obj-306"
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
					"id": "obj-307"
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
					"id": "obj-308"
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
					"id": "obj-309"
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
					"id": "obj-310"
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
					"id": "obj-311"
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
					"id": "obj-312"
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
					"id": "obj-313"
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
					"id": "obj-314"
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
					"id": "obj-315"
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
					"id": "obj-316"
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
					"id": "obj-317",
					"presentation": 1,
					"presentation_rect": [
						910,
						342,
						480,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_sound.js",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1700,
						300,
						110,
						22
					],
					"id": "obj-318"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6",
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
						1700,
						330,
						131,
						22
					],
					"id": "obj-319"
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
						1860,
						240,
						68,
						22
					],
					"id": "obj-320"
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
						1860,
						270,
						42,
						22
					],
					"id": "obj-321"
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
					"varname": "snd1_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"VA",
								"FM",
								"Pluck",
								"Macro"
							],
							"parameter_longname": "snd1_engine",
							"parameter_shortname": "snd1_engine",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-322",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						405,
						110,
						22
					],
					"id": "obj-323"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						405,
						124,
						22
					],
					"id": "obj-324"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_1",
							"parameter_shortname": "Shape",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-325",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Oscillator shape: 0 saw, 0.5 square, 1 triangle"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_shape",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						487,
						124,
						22
					],
					"id": "obj-326"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_2",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 50,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-327",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Detune of the second oscillator (cents)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						487,
						131,
						22
					],
					"id": "obj-328"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_3",
							"parameter_shortname": "Sub",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-329",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Square sub oscillator one octave below"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sub",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						487,
						110,
						22
					],
					"id": "obj-330"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_4",
							"parameter_shortname": "Noise",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-331",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "White noise level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_noise",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						487,
						124,
						22
					],
					"id": "obj-332"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-333",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Filter cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						487,
						110,
						22
					],
					"id": "obj-334"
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
						435,
						44,
						48
					],
					"varname": "snd1_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_6",
							"parameter_shortname": "Reso",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-335",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Filter resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						487,
						117,
						22
					],
					"id": "obj-336"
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
						2060,
						435,
						44,
						48
					],
					"varname": "snd1_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_7",
							"parameter_shortname": "Mode",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"LP",
								"BP",
								"HP"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-337",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Filter mode: low-pass, band-pass, high-pass"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						487,
						117,
						22
					],
					"id": "obj-338"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_8",
							"parameter_shortname": "F.Env",
							"parameter_type": 0,
							"parameter_mmin": -1,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-339",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Envelope to cutoff: -1..1 = -5..+5 octaves"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_fenv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						547,
						117,
						22
					],
					"id": "obj-340"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_9",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-341",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation after the filter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						547,
						124,
						22
					],
					"id": "obj-342"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-343",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						547,
						124,
						22
					],
					"id": "obj-344"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-345",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						547,
						110,
						22
					],
					"id": "obj-346"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-347",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						547,
						110,
						22
					],
					"id": "obj-348"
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
						495,
						44,
						48
					],
					"varname": "snd1_0_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-349",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						547,
						110,
						22
					],
					"id": "obj-350"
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
						2060,
						495,
						44,
						48
					],
					"varname": "snd1_0_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_0_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"id": "obj-351",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						547,
						110,
						22
					],
					"id": "obj-352"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_1",
							"parameter_shortname": "Algo",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 7,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"1",
								"2",
								"3",
								"4",
								"5",
								"6",
								"7",
								"8"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-353",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm: 1 stack 4>3>2>1 · 2 (4+3)>2>1 · 3 4>3>1 + 2>1 · 4 two pairs · 5 4 > 1,2,3 · 6 4>3 + 1,2 · 7 2>1 + 3,4 · 8 additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						637,
						117,
						22
					],
					"id": "obj-354"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+ 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1730,
						615,
						40,
						22
					],
					"id": "obj-355"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_2",
							"parameter_shortname": "Ratio 1",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-356",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 1"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						637,
						103,
						22
					],
					"id": "obj-357"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_3",
							"parameter_shortname": "Ratio 2",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-358",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 2"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						637,
						103,
						22
					],
					"id": "obj-359"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_4",
							"parameter_shortname": "Ratio 3",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-360",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 3"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						637,
						103,
						22
					],
					"id": "obj-361"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_5",
							"parameter_shortname": "Ratio 4",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-362",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4 (with feedback)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						637,
						103,
						22
					],
					"id": "obj-363"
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
						585,
						44,
						48
					],
					"varname": "snd1_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_6",
							"parameter_shortname": "Index",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-364",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Modulation index (brightness)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						637,
						124,
						22
					],
					"id": "obj-365"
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
						2060,
						585,
						44,
						48
					],
					"varname": "snd1_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_7",
							"parameter_shortname": "I.Env",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-366",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "How much the index follows its envelope (0 = static)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_ienv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						637,
						117,
						22
					],
					"id": "obj-367"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_8",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-368",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						697,
						117,
						22
					],
					"id": "obj-369"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_9",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-370",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Feedback of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						697,
						103,
						22
					],
					"id": "obj-371"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-372",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						697,
						124,
						22
					],
					"id": "obj-373"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-374",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						697,
						110,
						22
					],
					"id": "obj-375"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-376",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						697,
						110,
						22
					],
					"id": "obj-377"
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
						645,
						44,
						48
					],
					"varname": "snd1_1_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-378",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						697,
						110,
						22
					],
					"id": "obj-379"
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
						2060,
						645,
						44,
						48
					],
					"varname": "snd1_1_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_1_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-380",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						697,
						110,
						22
					],
					"id": "obj-381"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_1",
							"parameter_shortname": "Excite",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-382",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Excitation: 0 noise burst, 1 sharp pick"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_excite",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						787,
						131,
						22
					],
					"id": "obj-383"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_2",
							"parameter_shortname": "Color",
							"parameter_type": 0,
							"parameter_mmin": 200,
							"parameter_mmax": 16000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-384",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Low-pass of the excitation (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						787,
						124,
						22
					],
					"id": "obj-385"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_3",
							"parameter_shortname": "Damping",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-386",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "High-frequency damping in the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_damp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						787,
						117,
						22
					],
					"id": "obj-387"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_4",
							"parameter_shortname": "Ring",
							"parameter_type": 0,
							"parameter_mmin": 50,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1500
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-388",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "String decay time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_ring",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						787,
						117,
						22
					],
					"id": "obj-389"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_5",
							"parameter_shortname": "Position",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.5,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.12
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-390",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Pluck position along the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_pos",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						787,
						110,
						22
					],
					"id": "obj-391"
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
						735,
						44,
						48
					],
					"varname": "snd1_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_6",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-392",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Second string detune (cents): chorus, 0 = unison"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						787,
						131,
						22
					],
					"id": "obj-393"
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
						2060,
						735,
						44,
						48
					],
					"varname": "snd1_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-394",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						787,
						124,
						22
					],
					"id": "obj-395"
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
						795,
						44,
						48
					],
					"varname": "snd1_2_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-396",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						847,
						110,
						22
					],
					"id": "obj-397"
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
						795,
						44,
						48
					],
					"varname": "snd1_2_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-398",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						847,
						110,
						22
					],
					"id": "obj-399"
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
						795,
						44,
						48
					],
					"varname": "snd1_2_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-400",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						847,
						110,
						22
					],
					"id": "obj-401"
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
						795,
						44,
						48
					],
					"varname": "snd1_2_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_2_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-402",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						847,
						110,
						22
					],
					"id": "obj-403"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_1",
							"parameter_shortname": "Model",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"saw",
								"fold",
								"vowel",
								"fm2",
								"sync"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-404",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Model: supersaw, wavefolder, vowel formants, 2-op FM, hard sync"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_model",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						937,
						124,
						22
					],
					"id": "obj-405"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_2",
							"parameter_shortname": "Timbre",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-406",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Timbre: saw = side voices, fold = fold amount, vowel = a-e-i-o-u, fm2 = index, sync = slave pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_timbre",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						937,
						131,
						22
					],
					"id": "obj-407"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_3",
							"parameter_shortname": "Harmonics",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-408",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Harmonics: saw = spread, fold = asymmetry, vowel = formant shift, fm2 = ratio, sync = master level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_harm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						937,
						117,
						22
					],
					"id": "obj-409"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_4",
							"parameter_shortname": "Morph",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-410",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Morph: saw = sub, fold = sine/triangle, vowel = resonance, fm2 = feedback, sync = saw/square"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						937,
						124,
						22
					],
					"id": "obj-411"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8000
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-412",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Low-pass cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						937,
						110,
						22
					],
					"id": "obj-413"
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
						885,
						44,
						48
					],
					"varname": "snd1_3_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_6",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-414",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Low-pass resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						937,
						117,
						22
					],
					"id": "obj-415"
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
						2060,
						885,
						44,
						48
					],
					"varname": "snd1_3_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-416",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						937,
						124,
						22
					],
					"id": "obj-417"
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
						945,
						44,
						48
					],
					"varname": "snd1_3_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-418",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						997,
						110,
						22
					],
					"id": "obj-419"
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
						945,
						44,
						48
					],
					"varname": "snd1_3_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-420",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						997,
						110,
						22
					],
					"id": "obj-421"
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
						945,
						44,
						48
					],
					"varname": "snd1_3_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-422",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						997,
						110,
						22
					],
					"id": "obj-423"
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
						945,
						44,
						48
					],
					"varname": "snd1_3_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_3_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-424",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						997,
						110,
						22
					],
					"id": "obj-425"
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
						1055,
						230,
						20
					],
					"varname": "snd2_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"VA",
								"FM",
								"Pluck",
								"Macro"
							],
							"parameter_longname": "snd2_engine",
							"parameter_shortname": "snd2_engine",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							]
						}
					},
					"id": "obj-426",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1080,
						110,
						22
					],
					"id": "obj-427"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1080,
						124,
						22
					],
					"id": "obj-428"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_1",
							"parameter_shortname": "Shape",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-429",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Oscillator shape: 0 saw, 0.5 square, 1 triangle"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_shape",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1162,
						124,
						22
					],
					"id": "obj-430"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_2",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 50,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-431",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Detune of the second oscillator (cents)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1162,
						131,
						22
					],
					"id": "obj-432"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_3",
							"parameter_shortname": "Sub",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-433",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Square sub oscillator one octave below"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sub",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1162,
						110,
						22
					],
					"id": "obj-434"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_4",
							"parameter_shortname": "Noise",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-435",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "White noise level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_noise",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1162,
						124,
						22
					],
					"id": "obj-436"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-437",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Filter cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1162,
						110,
						22
					],
					"id": "obj-438"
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
						1110,
						44,
						48
					],
					"varname": "snd2_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_6",
							"parameter_shortname": "Reso",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-439",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Filter resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1162,
						117,
						22
					],
					"id": "obj-440"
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
						2060,
						1110,
						44,
						48
					],
					"varname": "snd2_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_7",
							"parameter_shortname": "Mode",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"LP",
								"BP",
								"HP"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-441",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Filter mode: low-pass, band-pass, high-pass"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1162,
						117,
						22
					],
					"id": "obj-442"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_8",
							"parameter_shortname": "F.Env",
							"parameter_type": 0,
							"parameter_mmin": -1,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-443",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Envelope to cutoff: -1..1 = -5..+5 octaves"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_fenv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1222,
						117,
						22
					],
					"id": "obj-444"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_9",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-445",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation after the filter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1222,
						124,
						22
					],
					"id": "obj-446"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-447",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1222,
						124,
						22
					],
					"id": "obj-448"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-449",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1222,
						110,
						22
					],
					"id": "obj-450"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-451",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1222,
						110,
						22
					],
					"id": "obj-452"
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
						1170,
						44,
						48
					],
					"varname": "snd2_0_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-453",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1222,
						110,
						22
					],
					"id": "obj-454"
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
						2060,
						1170,
						44,
						48
					],
					"varname": "snd2_0_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_0_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-455",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1222,
						110,
						22
					],
					"id": "obj-456"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_1",
							"parameter_shortname": "Algo",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 7,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"1",
								"2",
								"3",
								"4",
								"5",
								"6",
								"7",
								"8"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-457",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm: 1 stack 4>3>2>1 · 2 (4+3)>2>1 · 3 4>3>1 + 2>1 · 4 two pairs · 5 4 > 1,2,3 · 6 4>3 + 1,2 · 7 2>1 + 3,4 · 8 additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1312,
						117,
						22
					],
					"id": "obj-458"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+ 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1730,
						1290,
						40,
						22
					],
					"id": "obj-459"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_2",
							"parameter_shortname": "Ratio 1",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-460",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 1"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1312,
						103,
						22
					],
					"id": "obj-461"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_3",
							"parameter_shortname": "Ratio 2",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-462",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 2"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1312,
						103,
						22
					],
					"id": "obj-463"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_4",
							"parameter_shortname": "Ratio 3",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-464",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 3"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1312,
						103,
						22
					],
					"id": "obj-465"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_5",
							"parameter_shortname": "Ratio 4",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-466",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4 (with feedback)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1312,
						103,
						22
					],
					"id": "obj-467"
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
						1260,
						44,
						48
					],
					"varname": "snd2_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_6",
							"parameter_shortname": "Index",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-468",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Modulation index (brightness)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1312,
						124,
						22
					],
					"id": "obj-469"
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
						2060,
						1260,
						44,
						48
					],
					"varname": "snd2_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_7",
							"parameter_shortname": "I.Env",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-470",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "How much the index follows its envelope (0 = static)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_ienv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1312,
						117,
						22
					],
					"id": "obj-471"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_8",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-472",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1372,
						117,
						22
					],
					"id": "obj-473"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_9",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-474",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Feedback of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1372,
						103,
						22
					],
					"id": "obj-475"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-476",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1372,
						124,
						22
					],
					"id": "obj-477"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-478",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1372,
						110,
						22
					],
					"id": "obj-479"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-480",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1372,
						110,
						22
					],
					"id": "obj-481"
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
						1320,
						44,
						48
					],
					"varname": "snd2_1_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-482",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1372,
						110,
						22
					],
					"id": "obj-483"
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
						2060,
						1320,
						44,
						48
					],
					"varname": "snd2_1_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_1_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-484",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1372,
						110,
						22
					],
					"id": "obj-485"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_1",
							"parameter_shortname": "Excite",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-486",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Excitation: 0 noise burst, 1 sharp pick"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_excite",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1462,
						131,
						22
					],
					"id": "obj-487"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_2",
							"parameter_shortname": "Color",
							"parameter_type": 0,
							"parameter_mmin": 200,
							"parameter_mmax": 16000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-488",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Low-pass of the excitation (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1462,
						124,
						22
					],
					"id": "obj-489"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_3",
							"parameter_shortname": "Damping",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-490",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "High-frequency damping in the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_damp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1462,
						117,
						22
					],
					"id": "obj-491"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_4",
							"parameter_shortname": "Ring",
							"parameter_type": 0,
							"parameter_mmin": 50,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1500
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-492",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "String decay time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_ring",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1462,
						117,
						22
					],
					"id": "obj-493"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_5",
							"parameter_shortname": "Position",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.5,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.12
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-494",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Pluck position along the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_pos",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1462,
						110,
						22
					],
					"id": "obj-495"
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
						1410,
						44,
						48
					],
					"varname": "snd2_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_6",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-496",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Second string detune (cents): chorus, 0 = unison"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1462,
						131,
						22
					],
					"id": "obj-497"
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
						2060,
						1410,
						44,
						48
					],
					"varname": "snd2_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-498",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1462,
						124,
						22
					],
					"id": "obj-499"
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
						1470,
						44,
						48
					],
					"varname": "snd2_2_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-500",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1522,
						110,
						22
					],
					"id": "obj-501"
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
						1470,
						44,
						48
					],
					"varname": "snd2_2_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-502",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1522,
						110,
						22
					],
					"id": "obj-503"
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
						1470,
						44,
						48
					],
					"varname": "snd2_2_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-504",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1522,
						110,
						22
					],
					"id": "obj-505"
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
						1470,
						44,
						48
					],
					"varname": "snd2_2_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_2_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-506",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1522,
						110,
						22
					],
					"id": "obj-507"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_1",
							"parameter_shortname": "Model",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"saw",
								"fold",
								"vowel",
								"fm2",
								"sync"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-508",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Model: supersaw, wavefolder, vowel formants, 2-op FM, hard sync"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_model",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1612,
						124,
						22
					],
					"id": "obj-509"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_2",
							"parameter_shortname": "Timbre",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-510",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Timbre: saw = side voices, fold = fold amount, vowel = a-e-i-o-u, fm2 = index, sync = slave pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_timbre",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1612,
						131,
						22
					],
					"id": "obj-511"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_3",
							"parameter_shortname": "Harmonics",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-512",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Harmonics: saw = spread, fold = asymmetry, vowel = formant shift, fm2 = ratio, sync = master level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_harm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1612,
						117,
						22
					],
					"id": "obj-513"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_4",
							"parameter_shortname": "Morph",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-514",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Morph: saw = sub, fold = sine/triangle, vowel = resonance, fm2 = feedback, sync = saw/square"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1612,
						124,
						22
					],
					"id": "obj-515"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8000
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-516",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Low-pass cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1612,
						110,
						22
					],
					"id": "obj-517"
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
						1560,
						44,
						48
					],
					"varname": "snd2_3_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_6",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-518",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Low-pass resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1612,
						117,
						22
					],
					"id": "obj-519"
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
						2060,
						1560,
						44,
						48
					],
					"varname": "snd2_3_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-520",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1612,
						124,
						22
					],
					"id": "obj-521"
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
						1620,
						44,
						48
					],
					"varname": "snd2_3_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-522",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1672,
						110,
						22
					],
					"id": "obj-523"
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
						1620,
						44,
						48
					],
					"varname": "snd2_3_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-524",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1672,
						110,
						22
					],
					"id": "obj-525"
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
						1620,
						44,
						48
					],
					"varname": "snd2_3_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-526",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1672,
						110,
						22
					],
					"id": "obj-527"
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
						1620,
						44,
						48
					],
					"varname": "snd2_3_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_3_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-528",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1672,
						110,
						22
					],
					"id": "obj-529"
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
						1730,
						230,
						20
					],
					"varname": "snd3_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"VA",
								"FM",
								"Pluck",
								"Macro"
							],
							"parameter_longname": "snd3_engine",
							"parameter_shortname": "snd3_engine",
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
					"id": "obj-530",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1755,
						110,
						22
					],
					"id": "obj-531"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1755,
						124,
						22
					],
					"id": "obj-532"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_1",
							"parameter_shortname": "Shape",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-533",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Oscillator shape: 0 saw, 0.5 square, 1 triangle"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_shape",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1837,
						124,
						22
					],
					"id": "obj-534"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_2",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 50,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-535",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Detune of the second oscillator (cents)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1837,
						131,
						22
					],
					"id": "obj-536"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_3",
							"parameter_shortname": "Sub",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-537",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Square sub oscillator one octave below"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sub",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1837,
						110,
						22
					],
					"id": "obj-538"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_4",
							"parameter_shortname": "Noise",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-539",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "White noise level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_noise",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1837,
						124,
						22
					],
					"id": "obj-540"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-541",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Filter cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1837,
						110,
						22
					],
					"id": "obj-542"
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
						1785,
						44,
						48
					],
					"varname": "snd3_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_6",
							"parameter_shortname": "Reso",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-543",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Filter resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1837,
						117,
						22
					],
					"id": "obj-544"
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
						2060,
						1785,
						44,
						48
					],
					"varname": "snd3_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_7",
							"parameter_shortname": "Mode",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"LP",
								"BP",
								"HP"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-545",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Filter mode: low-pass, band-pass, high-pass"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_mode",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1837,
						117,
						22
					],
					"id": "obj-546"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_8",
							"parameter_shortname": "F.Env",
							"parameter_type": 0,
							"parameter_mmin": -1,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-547",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Envelope to cutoff: -1..1 = -5..+5 octaves"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_fenv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1897,
						117,
						22
					],
					"id": "obj-548"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_9",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-549",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation after the filter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1897,
						124,
						22
					],
					"id": "obj-550"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-551",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1897,
						124,
						22
					],
					"id": "obj-552"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-553",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1897,
						110,
						22
					],
					"id": "obj-554"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-555",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1897,
						110,
						22
					],
					"id": "obj-556"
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
						1845,
						44,
						48
					],
					"varname": "snd3_0_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-557",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1897,
						110,
						22
					],
					"id": "obj-558"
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
						2060,
						1845,
						44,
						48
					],
					"varname": "snd3_0_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_0_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-559",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend va_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1897,
						110,
						22
					],
					"id": "obj-560"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_1",
							"parameter_shortname": "Algo",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 7,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"1",
								"2",
								"3",
								"4",
								"5",
								"6",
								"7",
								"8"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-561",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm: 1 stack 4>3>2>1 · 2 (4+3)>2>1 · 3 4>3>1 + 2>1 · 4 two pairs · 5 4 > 1,2,3 · 6 4>3 + 1,2 · 7 2>1 + 3,4 · 8 additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1987,
						117,
						22
					],
					"id": "obj-562"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+ 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1730,
						1965,
						40,
						22
					],
					"id": "obj-563"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_2",
							"parameter_shortname": "Ratio 1",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-564",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 1"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1987,
						103,
						22
					],
					"id": "obj-565"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_3",
							"parameter_shortname": "Ratio 2",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-566",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 2"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1987,
						103,
						22
					],
					"id": "obj-567"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_4",
							"parameter_shortname": "Ratio 3",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-568",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 3"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1987,
						103,
						22
					],
					"id": "obj-569"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_5",
							"parameter_shortname": "Ratio 4",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-570",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4 (with feedback)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1987,
						103,
						22
					],
					"id": "obj-571"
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
						1935,
						44,
						48
					],
					"varname": "snd3_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_6",
							"parameter_shortname": "Index",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-572",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Modulation index (brightness)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1987,
						124,
						22
					],
					"id": "obj-573"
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
						2060,
						1935,
						44,
						48
					],
					"varname": "snd3_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_7",
							"parameter_shortname": "I.Env",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-574",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "How much the index follows its envelope (0 = static)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_ienv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1987,
						117,
						22
					],
					"id": "obj-575"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_8",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-576",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2047,
						117,
						22
					],
					"id": "obj-577"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_9",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-578",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Feedback of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2047,
						103,
						22
					],
					"id": "obj-579"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_10",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-580",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2047,
						124,
						22
					],
					"id": "obj-581"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_11",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-582",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2047,
						110,
						22
					],
					"id": "obj-583"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_12",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-584",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2047,
						110,
						22
					],
					"id": "obj-585"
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
						1995,
						44,
						48
					],
					"varname": "snd3_1_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_13",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-586",
					"presentation": 1,
					"presentation_rect": [
						788,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2047,
						110,
						22
					],
					"id": "obj-587"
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
						2060,
						1995,
						44,
						48
					],
					"varname": "snd3_1_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_1_14",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-588",
					"presentation": 1,
					"presentation_rect": [
						850,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fm_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2047,
						110,
						22
					],
					"id": "obj-589"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_1",
							"parameter_shortname": "Excite",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-590",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Excitation: 0 noise burst, 1 sharp pick"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_excite",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2137,
						131,
						22
					],
					"id": "obj-591"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_2",
							"parameter_shortname": "Color",
							"parameter_type": 0,
							"parameter_mmin": 200,
							"parameter_mmax": 16000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-592",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Low-pass of the excitation (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2137,
						124,
						22
					],
					"id": "obj-593"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_3",
							"parameter_shortname": "Damping",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-594",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "High-frequency damping in the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_damp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2137,
						117,
						22
					],
					"id": "obj-595"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_4",
							"parameter_shortname": "Ring",
							"parameter_type": 0,
							"parameter_mmin": 50,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1500
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-596",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "String decay time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_ring",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2137,
						117,
						22
					],
					"id": "obj-597"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_5",
							"parameter_shortname": "Position",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.5,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.12
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-598",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Pluck position along the string"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_pos",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2137,
						110,
						22
					],
					"id": "obj-599"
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
						2085,
						44,
						48
					],
					"varname": "snd3_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_6",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-600",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Second string detune (cents): chorus, 0 = unison"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2137,
						131,
						22
					],
					"id": "obj-601"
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
						2060,
						2085,
						44,
						48
					],
					"varname": "snd3_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-602",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2137,
						124,
						22
					],
					"id": "obj-603"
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
						2145,
						44,
						48
					],
					"varname": "snd3_2_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-604",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2197,
						110,
						22
					],
					"id": "obj-605"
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
						2145,
						44,
						48
					],
					"varname": "snd3_2_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-606",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2197,
						110,
						22
					],
					"id": "obj-607"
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
						2145,
						44,
						48
					],
					"varname": "snd3_2_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-608",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2197,
						110,
						22
					],
					"id": "obj-609"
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
						2145,
						44,
						48
					],
					"varname": "snd3_2_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_2_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-610",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pl_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2197,
						110,
						22
					],
					"id": "obj-611"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_1",
							"parameter_shortname": "Model",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"saw",
								"fold",
								"vowel",
								"fm2",
								"sync"
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-612",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Model: supersaw, wavefolder, vowel formants, 2-op FM, hard sync"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_model",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2287,
						124,
						22
					],
					"id": "obj-613"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_2",
							"parameter_shortname": "Timbre",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-614",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Timbre: saw = side voices, fold = fold amount, vowel = a-e-i-o-u, fm2 = index, sync = slave pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_timbre",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2287,
						131,
						22
					],
					"id": "obj-615"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_3",
							"parameter_shortname": "Harmonics",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-616",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Harmonics: saw = spread, fold = asymmetry, vowel = formant shift, fm2 = ratio, sync = master level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_harm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2287,
						117,
						22
					],
					"id": "obj-617"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_4",
							"parameter_shortname": "Morph",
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-618",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Morph: saw = sub, fold = sine/triangle, vowel = resonance, fm2 = feedback, sync = saw/square"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2287,
						124,
						22
					],
					"id": "obj-619"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8000
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-620",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Low-pass cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2287,
						110,
						22
					],
					"id": "obj-621"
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
						2235,
						44,
						48
					],
					"varname": "snd3_3_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_6",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.1
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-622",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Low-pass resonance"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2287,
						117,
						22
					],
					"id": "obj-623"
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
						2060,
						2235,
						44,
						48
					],
					"varname": "snd3_3_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_7",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-624",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Glide: time to slide to the next note (ms, 0 = off)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2287,
						124,
						22
					],
					"id": "obj-625"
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
						2295,
						44,
						48
					],
					"varname": "snd3_3_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_8",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-626",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Amp envelope attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2347,
						110,
						22
					],
					"id": "obj-627"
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
						2295,
						44,
						48
					],
					"varname": "snd3_3_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_9",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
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
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-628",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Amp (and filter) envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2347,
						110,
						22
					],
					"id": "obj-629"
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
						2295,
						44,
						48
					],
					"varname": "snd3_3_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_10",
							"parameter_shortname": "Sustain",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-630",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Amp envelope sustain level while the gate is open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2347,
						110,
						22
					],
					"id": "obj-631"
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
						2295,
						44,
						48
					],
					"varname": "snd3_3_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_3_11",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 5000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								200
							]
						}
					},
					"activedialcolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"activeneedlecolor": [
						0.498,
						0.467,
						0.867,
						1
					],
					"hidden": 1,
					"id": "obj-632",
					"presentation": 1,
					"presentation_rect": [
						664,
						476,
						44,
						48
					],
					"hint": "Amp envelope release after the gate (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mc_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2347,
						110,
						22
					],
					"id": "obj-633"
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
						2405,
						230,
						20
					],
					"varname": "snd4_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"808",
								"909",
								"FM"
							],
							"parameter_longname": "snd4_engine",
							"parameter_shortname": "snd4_engine",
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
					"id": "obj-634",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2430,
						110,
						22
					],
					"id": "obj-635"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2430,
						124,
						22
					],
					"id": "obj-636"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_1",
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
					"id": "obj-637",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Kick pitch in semitones (C3 = 50 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2512,
						117,
						22
					],
					"id": "obj-638"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_2",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 3000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								400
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
					"id": "obj-639",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Amplitude decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2512,
						124,
						22
					],
					"id": "obj-640"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_3",
							"parameter_shortname": "Punch",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 8,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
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
					"id": "obj-641",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Pitch at the attack, as a multiple of the base pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_punch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2512,
						124,
						22
					],
					"id": "obj-642"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_4",
							"parameter_shortname": "P.Time",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 300,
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
					"hidden": 1,
					"id": "obj-643",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Pitch drop time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_ptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2512,
						124,
						22
					],
					"id": "obj-644"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_5",
							"parameter_shortname": "Click",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.1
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
					"id": "obj-645",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Short noise click at the attack"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_click",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2512,
						124,
						22
					],
					"id": "obj-646"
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
						2460,
						44,
						48
					],
					"varname": "snd4_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_6",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 100,
							"parameter_mmax": 12000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4000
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
					"id": "obj-647",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Low-pass tone (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2512,
						117,
						22
					],
					"id": "obj-648"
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
						2060,
						2460,
						44,
						48
					],
					"varname": "snd4_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_0_7",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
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
					"hidden": 1,
					"id": "obj-649",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k8_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2512,
						124,
						22
					],
					"id": "obj-650"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_1",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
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
					"id": "obj-651",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Kick pitch in semitones (C3 = 50 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2602,
						117,
						22
					],
					"id": "obj-652"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_2",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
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
					"id": "obj-653",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Amplitude decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2602,
						124,
						22
					],
					"id": "obj-654"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_3",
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
					"hidden": 1,
					"id": "obj-655",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Pitch at the attack, as a multiple of the base pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_punch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2602,
						124,
						22
					],
					"id": "obj-656"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_4",
							"parameter_shortname": "P.Time",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 300,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								25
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
					"id": "obj-657",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Pitch drop time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_ptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2602,
						124,
						22
					],
					"id": "obj-658"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_5",
							"parameter_shortname": "Noise",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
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
					"id": "obj-659",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Noise attack level"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_noise",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2602,
						124,
						22
					],
					"id": "obj-660"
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
						2550,
						44,
						48
					],
					"varname": "snd4_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_6",
							"parameter_shortname": "N.Decay",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 200,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								15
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
					"id": "obj-661",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Noise attack decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_ndec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2602,
						117,
						22
					],
					"id": "obj-662"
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
						2060,
						2550,
						44,
						48
					],
					"varname": "snd4_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_7",
							"parameter_shortname": "N.Tone",
							"parameter_type": 0,
							"parameter_mmin": 300,
							"parameter_mmax": 12000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3000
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
					"id": "obj-663",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Noise attack band-pass frequency (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_ntone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2602,
						124,
						22
					],
					"id": "obj-664"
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
						2610,
						44,
						48
					],
					"varname": "snd4_1_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_8",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 100,
							"parameter_mmax": 12000,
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
					"id": "obj-665",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Low-pass tone (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2662,
						117,
						22
					],
					"id": "obj-666"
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
						2610,
						44,
						48
					],
					"varname": "snd4_1_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_1_9",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2.5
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
					"id": "obj-667",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend k9_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2662,
						124,
						22
					],
					"id": "obj-668"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_1",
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
					"id": "obj-669",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Kick pitch in semitones (C3 = 50 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2752,
						117,
						22
					],
					"id": "obj-670"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_2",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 3000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								350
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
					"id": "obj-671",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Amplitude decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2752,
						124,
						22
					],
					"id": "obj-672"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_3",
							"parameter_shortname": "Ratio",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 8,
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
					"hidden": 1,
					"id": "obj-673",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Modulator ratio"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_ratio",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2752,
						124,
						22
					],
					"id": "obj-674"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_4",
							"parameter_shortname": "Index",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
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
					"id": "obj-675",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Modulation index"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2752,
						124,
						22
					],
					"id": "obj-676"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_5",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 1000,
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
					"id": "obj-677",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Index decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2752,
						117,
						22
					],
					"id": "obj-678"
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
						2700,
						44,
						48
					],
					"varname": "snd4_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_6",
							"parameter_shortname": "Punch",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 8,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2.5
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
					"id": "obj-679",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Pitch at the attack, as a multiple of the base pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_punch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2752,
						124,
						22
					],
					"id": "obj-680"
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
						2060,
						2700,
						44,
						48
					],
					"varname": "snd4_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_7",
							"parameter_shortname": "P.Time",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 300,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								30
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
					"id": "obj-681",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Pitch drop time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_ptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2752,
						124,
						22
					],
					"id": "obj-682"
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
						2760,
						44,
						48
					],
					"varname": "snd4_2_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_8",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.1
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
					"id": "obj-683",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Modulator feedback"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2812,
						103,
						22
					],
					"id": "obj-684"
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
						2760,
						44,
						48
					],
					"varname": "snd4_2_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd4_2_9",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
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
					"hidden": 1,
					"id": "obj-685",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kf_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2812,
						124,
						22
					],
					"id": "obj-686"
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
						2870,
						230,
						20
					],
					"varname": "snd5_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"808",
								"909",
								"Clap"
							],
							"parameter_longname": "snd5_engine",
							"parameter_shortname": "snd5_engine",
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
					"id": "obj-687",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2895,
						110,
						22
					],
					"id": "obj-688"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2895,
						124,
						22
					],
					"id": "obj-689"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_1",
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
					"id": "obj-690",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Pitch of the tones in semitones (C3 = 180 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2977,
						117,
						22
					],
					"id": "obj-691"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_2",
							"parameter_shortname": "Ratio",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 3,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.6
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
					"id": "obj-692",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Pitch ratio of the second tone"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_ratio",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2977,
						124,
						22
					],
					"id": "obj-693"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_3",
							"parameter_shortname": "T.Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								120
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
					"id": "obj-694",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Tone decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_tdec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2977,
						117,
						22
					],
					"id": "obj-695"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_4",
							"parameter_shortname": "N.Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1500,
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
					"id": "obj-696",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Noise decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_ndec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2977,
						117,
						22
					],
					"id": "obj-697"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_5",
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
					"id": "obj-698",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Mix: 0 = tones only, 1 = noise only"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2977,
						110,
						22
					],
					"id": "obj-699"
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
						2925,
						44,
						48
					],
					"varname": "snd5_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_6",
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
					"id": "obj-700",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "High-pass cutoff of the noise (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_color",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2977,
						124,
						22
					],
					"id": "obj-701"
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
						2060,
						2925,
						44,
						48
					],
					"varname": "snd5_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_7",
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
					"id": "obj-702",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Very short noise burst at the attack"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_snap",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2977,
						117,
						22
					],
					"id": "obj-703"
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
						2985,
						44,
						48
					],
					"varname": "snd5_0_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_0_8",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.2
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
					"id": "obj-704",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s8_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3037,
						124,
						22
					],
					"id": "obj-705"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_1",
							"parameter_shortname": "Tune",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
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
					"id": "obj-706",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Pitch of the tone in semitones (C3 = 180 Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_tune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3127,
						117,
						22
					],
					"id": "obj-707"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_2",
							"parameter_shortname": "T.Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								90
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
					"id": "obj-708",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Tone decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_tdec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3127,
						117,
						22
					],
					"id": "obj-709"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_3",
							"parameter_shortname": "Punch",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 4,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.8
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
					"id": "obj-710",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Pitch at the attack, as a multiple of the base pitch"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_punch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3127,
						124,
						22
					],
					"id": "obj-711"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_4",
							"parameter_shortname": "P.Time",
							"parameter_type": 0,
							"parameter_mmin": 2,
							"parameter_mmax": 200,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								20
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
					"id": "obj-712",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Pitch drop time (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_ptime",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						3127,
						124,
						22
					],
					"id": "obj-713"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_5",
							"parameter_shortname": "N.Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1500,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								220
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
					"id": "obj-714",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Noise decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_ndec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						3127,
						117,
						22
					],
					"id": "obj-715"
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
						3075,
						44,
						48
					],
					"varname": "snd5_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_6",
							"parameter_shortname": "N.Tone",
							"parameter_type": 0,
							"parameter_mmin": 1000,
							"parameter_mmax": 12000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5000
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
					"id": "obj-716",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Noise band-pass frequency (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_ntone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						3127,
						124,
						22
					],
					"id": "obj-717"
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
						2060,
						3075,
						44,
						48
					],
					"varname": "snd5_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_7",
							"parameter_shortname": "N.Q",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.8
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
					"id": "obj-718",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Noise band-pass width (Q)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_nq",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						3127,
						103,
						22
					],
					"id": "obj-719"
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
						3135,
						44,
						48
					],
					"varname": "snd5_1_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_8",
							"parameter_shortname": "Mix",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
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
					"id": "obj-720",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Mix: 0 = tone only, 1 = noise only"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3187,
						110,
						22
					],
					"id": "obj-721"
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
						3135,
						44,
						48
					],
					"varname": "snd5_1_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_1_9",
							"parameter_shortname": "Snap",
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
					"id": "obj-722",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Very short noise burst at the attack"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend s9_snap",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3187,
						117,
						22
					],
					"id": "obj-723"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_1",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 500,
							"parameter_mmax": 6000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1200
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
					"id": "obj-724",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Band-pass frequency of the clap (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3277,
						117,
						22
					],
					"id": "obj-725"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_2",
							"parameter_shortname": "Q",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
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
					"hidden": 1,
					"id": "obj-726",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Band-pass width (Q)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_q",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3277,
						96,
						22
					],
					"id": "obj-727"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_3",
							"parameter_shortname": "Spread",
							"parameter_type": 0,
							"parameter_mmin": 3,
							"parameter_mmax": 40,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								10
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
					"id": "obj-728",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Time between the hand claps (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_spread",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3277,
						131,
						22
					],
					"id": "obj-729"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_4",
							"parameter_shortname": "Bursts",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 6,
							"parameter_unitstyle": 0,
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
					"hidden": 1,
					"id": "obj-730",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Number of hand claps"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_bursts",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						3277,
						131,
						22
					],
					"id": "obj-731"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_5",
							"parameter_shortname": "B.Decay",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 30,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6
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
					"id": "obj-732",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Decay of each clap (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_bdec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						3277,
						117,
						22
					],
					"id": "obj-733"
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
						3225,
						44,
						48
					],
					"varname": "snd5_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_6",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								250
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
					"id": "obj-734",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Decay of the tail (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						3277,
						124,
						22
					],
					"id": "obj-735"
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
						2060,
						3225,
						44,
						48
					],
					"varname": "snd5_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_7",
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
					"id": "obj-736",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Mix: 0 = claps only, 1 = tail only"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						3277,
						110,
						22
					],
					"id": "obj-737"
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
						3285,
						44,
						48
					],
					"varname": "snd5_2_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd5_2_8",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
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
					"hidden": 1,
					"id": "obj-738",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sc_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3337,
						124,
						22
					],
					"id": "obj-739"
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
						3395,
						230,
						20
					],
					"varname": "snd6_engine",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"808",
								"Noise",
								"FM"
							],
							"parameter_longname": "snd6_engine",
							"parameter_shortname": "snd6_engine",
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
					"id": "obj-740",
					"presentation": 1,
					"presentation_rect": [
						478,
						390,
						434,
						20
					],
					"hint": "Engine of the selected track: each engine keeps its own settings",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3420,
						110,
						22
					],
					"id": "obj-741"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engsel 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3420,
						124,
						22
					],
					"id": "obj-742"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_1",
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
					"id": "obj-743",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "High-pass cutoff and pitch of the metal squares (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3502,
						117,
						22
					],
					"id": "obj-744"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_2",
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
					"id": "obj-745",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Decay (ms): short = closed, long = open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3502,
						124,
						22
					],
					"id": "obj-746"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_3",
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
					"id": "obj-747",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Resonance of the high-pass filter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_reso",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3502,
						117,
						22
					],
					"id": "obj-748"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_4",
							"parameter_shortname": "Metal",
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
					"id": "obj-749",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Metal: 0 = noise, 1 = six 808-style square waves"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_metal",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						3502,
						124,
						22
					],
					"id": "obj-750"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_5",
							"parameter_shortname": "Spread",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 2,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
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
					"id": "obj-751",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Spread of the square frequencies"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_spread",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						3502,
						131,
						22
					],
					"id": "obj-752"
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
						3450,
						44,
						48
					],
					"varname": "snd6_0_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_6",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 2,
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
					"id": "obj-753",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						3502,
						110,
						22
					],
					"id": "obj-754"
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
						2060,
						3450,
						44,
						48
					],
					"varname": "snd6_0_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_0_7",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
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
					"id": "obj-755",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend h8_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						3502,
						124,
						22
					],
					"id": "obj-756"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_1",
							"parameter_shortname": "Freq",
							"parameter_type": 0,
							"parameter_mmin": 2000,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								7000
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
					"id": "obj-757",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Band-pass frequency (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_freq",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3592,
						117,
						22
					],
					"id": "obj-758"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_2",
							"parameter_shortname": "Q",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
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
					"id": "obj-759",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Band-pass width (Q)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_q",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3592,
						96,
						22
					],
					"id": "obj-760"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_3",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 1500,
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
					"id": "obj-761",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Decay (ms): short = closed, long = open"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3592,
						124,
						22
					],
					"id": "obj-762"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_4",
							"parameter_shortname": "HP",
							"parameter_type": 0,
							"parameter_mmin": 2000,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4000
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
					"id": "obj-763",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "High-pass cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_hp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						3592,
						103,
						22
					],
					"id": "obj-764"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_5",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 2,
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
					"id": "obj-765",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						3592,
						110,
						22
					],
					"id": "obj-766"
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
						3540,
						44,
						48
					],
					"varname": "snd6_1_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_6",
							"parameter_shortname": "Shape",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 4,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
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
					"id": "obj-767",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Decay curve: low = longer tail, high = tighter"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_shape",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						3592,
						124,
						22
					],
					"id": "obj-768"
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
						2060,
						3540,
						44,
						48
					],
					"varname": "snd6_1_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_1_7",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 1,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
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
					"id": "obj-769",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Drive: tanh saturation"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hn_drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						3592,
						124,
						22
					],
					"id": "obj-770"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_1",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 2000,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4000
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
					"id": "obj-771",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Carrier frequency (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						3682,
						117,
						22
					],
					"id": "obj-772"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_2",
							"parameter_shortname": "Ratio",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 4,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.41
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
					"id": "obj-773",
					"presentation": 1,
					"presentation_rect": [
						540,
						418,
						44,
						48
					],
					"hint": "Modulator ratio (inharmonic = metallic)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_ratio",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						3682,
						124,
						22
					],
					"id": "obj-774"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_3",
							"parameter_shortname": "Index",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5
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
					"id": "obj-775",
					"presentation": 1,
					"presentation_rect": [
						602,
						418,
						44,
						48
					],
					"hint": "Modulation index"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						3682,
						124,
						22
					],
					"id": "obj-776"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_4",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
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
					"id": "obj-777",
					"presentation": 1,
					"presentation_rect": [
						664,
						418,
						44,
						48
					],
					"hint": "Modulator feedback"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						3682,
						103,
						22
					],
					"id": "obj-778"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_5",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 10,
							"parameter_mmax": 3000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								120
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
					"id": "obj-779",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Decay (ms): long = cymbal"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						3682,
						124,
						22
					],
					"id": "obj-780"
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
						3630,
						44,
						48
					],
					"varname": "snd6_2_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_6",
							"parameter_shortname": "HP",
							"parameter_type": 0,
							"parameter_mmin": 2000,
							"parameter_mmax": 10000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5000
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
					"id": "obj-781",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "High-pass cutoff (Hz)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_hp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						3682,
						103,
						22
					],
					"id": "obj-782"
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
						2060,
						3630,
						44,
						48
					],
					"varname": "snd6_2_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd6_2_7",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 30,
							"parameter_unitstyle": 2,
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
					"id": "obj-783",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Attack (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend hf_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						3682,
						110,
						22
					],
					"id": "obj-784"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_browse.js",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						1700,
						820,
						435,
						238
					],
					"textfile": {
						"filename": "gp_browse.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-785",
					"presentation": 1,
					"presentation_rect": [
						478,
						386,
						435,
						238
					],
					"hidden": 1,
					"varname": "smpbrowser",
					"hint": "Sample browser: click = select and preview · double-click / Load / Enter = load into the sampler · arrows = move, open, up · type = filter · Esc = close · alt+click on a Library folder = remove it"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ gp_prev",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1700,
						1080,
						117,
						22
					],
					"id": "obj-786"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "play~ gp_prev",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						1840,
						1080,
						103,
						22
					],
					"id": "obj-787"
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
						1840,
						1110,
						54,
						22
					],
					"id": "obj-788"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend done",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1960,
						1110,
						96,
						22
					],
					"id": "obj-789"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "opendialog fold",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						2000,
						1080,
						117,
						22
					],
					"id": "obj-790"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend addfolder",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1140,
						131,
						22
					],
					"id": "obj-791"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "key",
					"numinlets": 0,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1700,
						1150,
						40,
						22
					],
					"id": "obj-792"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend kbd",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1180,
						89,
						22
					],
					"id": "obj-793"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_cdpui.js",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						2200,
						820,
						435,
						238
					],
					"textfile": {
						"filename": "gp_cdpui.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-794",
					"presentation": 1,
					"presentation_rect": [
						478,
						386,
						435,
						238
					],
					"hidden": 1,
					"varname": "smpcdp",
					"hint": "CDP panel: pick a group and a recipe, set the knobs (drag), choose a variant, Render · A / B = hear original / result · Keep = load the result into the sampler · Discard = delete it · double-click a recipe = Render"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "node.script gp_cdp.js @autostart 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						2200,
						1080,
						250,
						22
					],
					"id": "obj-795"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ gp_cdpprev",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						2460,
						1080,
						138,
						22
					],
					"id": "obj-796"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "play~ gp_cdpprev",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						2460,
						1110,
						124,
						22
					],
					"id": "obj-797"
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
						2460,
						1140,
						54,
						22
					],
					"id": "obj-798"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sampler: drop an audio file (or a folder = kit) on the waveform, or use Load / Kit",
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
					"id": "obj-799",
					"presentation": 1,
					"presentation_rect": [
						10,
						636,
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
					"id": "obj-800",
					"presentation": 1,
					"presentation_rect": [
						10,
						652,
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
						"obj-55",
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
						"obj-56",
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
						"obj-56",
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
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						1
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
						"obj-61",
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
						"obj-61",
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
						"obj-60",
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
						"obj-17",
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
						"obj-62",
						1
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
						"obj-62",
						2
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
						"obj-62",
						3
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
						"obj-62",
						4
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
						"obj-62",
						5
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
						"obj-68",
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
						"obj-62",
						6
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
						"obj-62",
						7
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
						"obj-62",
						8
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
						"obj-71",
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
						"obj-62",
						9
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
						"obj-62",
						10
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
						"obj-62",
						11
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
						"obj-62",
						12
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
						"obj-77",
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
						"obj-62",
						13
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
						"obj-62",
						14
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
						"obj-62",
						15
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
						"obj-108",
						0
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						16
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
						"obj-109",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						17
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
						"obj-110",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-110",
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
						"obj-62",
						18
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
						"obj-80",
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
						"obj-111",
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
						"obj-62",
						19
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
						"obj-83",
						0
					],
					"destination": [
						"obj-112",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-112",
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
						"obj-62",
						20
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
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-113",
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
						"obj-62",
						21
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						22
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
						"obj-116",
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
						"obj-119",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-117",
						1
					],
					"destination": [
						"obj-119",
						1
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-122",
						1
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
						"obj-116",
						0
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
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
						"obj-124",
						0
					],
					"destination": [
						"obj-121",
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
						"obj-116",
						1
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						1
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
						"obj-121",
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
						"obj-116",
						2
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						2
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
						"obj-121",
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
						"obj-116",
						3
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						3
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
						"obj-121",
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
						"obj-116",
						4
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						4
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
						"obj-121",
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
						"obj-116",
						5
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						5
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
						"obj-121",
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
						"obj-116",
						6
					],
					"destination": [
						"obj-177",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-177",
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
						"obj-178",
						0
					],
					"destination": [
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						6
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
						"obj-178",
						0
					],
					"destination": [
						"obj-121",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-180",
						0
					],
					"destination": [
						"obj-181",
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
						"obj-179",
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
						"obj-183",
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
						"obj-179",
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
						"obj-179",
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
						"obj-177",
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
						"obj-188",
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
						"obj-177",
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
						"obj-190",
						1
					],
					"destination": [
						"obj-192",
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
						"obj-177",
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
						"obj-177",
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
						"obj-194",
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
						"obj-177",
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
						"obj-196",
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
						"obj-177",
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
						"obj-177",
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
						"obj-177",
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
						"obj-202",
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
						"obj-177",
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
						"obj-177",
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
						"obj-208",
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
						"obj-177",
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
						"obj-209",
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
						"obj-177",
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
						"obj-210",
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
						"obj-177",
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
						"obj-177",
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
						"obj-177",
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
						"obj-177",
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
						"obj-177",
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
						"obj-221",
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
						"obj-224",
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
						"obj-227",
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
						"obj-230",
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
						"obj-231",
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
						"obj-232",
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
						"obj-177",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-227",
						0
					],
					"destination": [
						"obj-177",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-177",
						1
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
						"obj-234",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-233",
						1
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
						"obj-234",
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
						"obj-193",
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
						"obj-237",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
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
						"obj-234",
						1
					],
					"destination": [
						"obj-238",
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
						"obj-195",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						1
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
						"obj-239",
						0
					],
					"destination": [
						"obj-195",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-234",
						2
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
						"obj-240",
						0
					],
					"destination": [
						"obj-197",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						2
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
						"obj-241",
						0
					],
					"destination": [
						"obj-197",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-234",
						3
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
						"obj-199",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						3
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
						"obj-243",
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
						"obj-233",
						2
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
						"obj-205",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-233",
						3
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
						"obj-245",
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
						"obj-233",
						4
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
						"obj-233",
						5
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						7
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
						"obj-117",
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
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						7
					],
					"destination": [
						"obj-249",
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
						"obj-121",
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
						"obj-251",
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
						"obj-249",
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
						"obj-253",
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
						"obj-249",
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
						"obj-249",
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
						"obj-247",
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
						"obj-247",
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
						"obj-261",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-260",
						1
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
						"obj-261",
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
						"obj-262",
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
						"obj-263",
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
						"obj-247",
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
						"obj-266",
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
						"obj-247",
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
						"obj-247",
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
						"obj-270",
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
						"obj-247",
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
						"obj-247",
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
						"obj-274",
						0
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
						"obj-275",
						0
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
						"obj-247",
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
						"obj-247",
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
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-282",
						0
					],
					"destination": [
						"obj-286",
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
						"obj-247",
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
						"obj-247",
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
						"obj-288",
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
						"obj-247",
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
						"obj-290",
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
						"obj-294",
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
						"obj-296",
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
						"obj-300",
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
						"obj-301",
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
						"obj-302",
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
						"obj-247",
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
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-247",
						1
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
						"obj-304",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						1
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
						"obj-304",
						0
					],
					"destination": [
						"obj-306",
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
						"obj-263",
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
						"obj-263",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						1
					],
					"destination": [
						"obj-308",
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
						"obj-265",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-305",
						1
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
						"obj-265",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						2
					],
					"destination": [
						"obj-310",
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
						"obj-267",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-305",
						2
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
						"obj-267",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						3
					],
					"destination": [
						"obj-312",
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
						"obj-269",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-305",
						3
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
						"obj-269",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						2
					],
					"destination": [
						"obj-314",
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
						"obj-275",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						3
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
						"obj-257",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						4
					],
					"destination": [
						"obj-259",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-303",
						5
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
						"obj-316",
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
						"obj-318",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-318",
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
						"obj-318",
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
						"obj-320",
						0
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
						"obj-318",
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
						"obj-123",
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
						"obj-123",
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
						"obj-318",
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
						"obj-326",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-326",
						0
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
						"obj-327",
						0
					],
					"destination": [
						"obj-328",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-328",
						0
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
						"obj-329",
						0
					],
					"destination": [
						"obj-330",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-330",
						0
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
						"obj-331",
						0
					],
					"destination": [
						"obj-332",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-332",
						0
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
						"obj-333",
						0
					],
					"destination": [
						"obj-334",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-334",
						0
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
						"obj-335",
						0
					],
					"destination": [
						"obj-336",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-336",
						0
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
						"obj-337",
						0
					],
					"destination": [
						"obj-338",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-338",
						0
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
						"obj-339",
						0
					],
					"destination": [
						"obj-340",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-340",
						0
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
						"obj-341",
						0
					],
					"destination": [
						"obj-342",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-342",
						0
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
						"obj-343",
						0
					],
					"destination": [
						"obj-344",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-344",
						0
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
						"obj-345",
						0
					],
					"destination": [
						"obj-346",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-346",
						0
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
						"obj-347",
						0
					],
					"destination": [
						"obj-348",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-348",
						0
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
						"obj-349",
						0
					],
					"destination": [
						"obj-350",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-350",
						0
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
						"obj-351",
						0
					],
					"destination": [
						"obj-352",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-352",
						0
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
						"obj-353",
						0
					],
					"destination": [
						"obj-355",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-355",
						0
					],
					"destination": [
						"obj-354",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-354",
						0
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
						"obj-356",
						0
					],
					"destination": [
						"obj-357",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-357",
						0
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
						"obj-358",
						0
					],
					"destination": [
						"obj-359",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-359",
						0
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
						"obj-360",
						0
					],
					"destination": [
						"obj-361",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-361",
						0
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
						"obj-362",
						0
					],
					"destination": [
						"obj-363",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-363",
						0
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
						"obj-364",
						0
					],
					"destination": [
						"obj-365",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-365",
						0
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
						"obj-366",
						0
					],
					"destination": [
						"obj-367",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-367",
						0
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
						"obj-368",
						0
					],
					"destination": [
						"obj-369",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-369",
						0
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
						"obj-370",
						0
					],
					"destination": [
						"obj-371",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-371",
						0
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
						"obj-372",
						0
					],
					"destination": [
						"obj-373",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-373",
						0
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
						"obj-374",
						0
					],
					"destination": [
						"obj-375",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-375",
						0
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
						"obj-376",
						0
					],
					"destination": [
						"obj-377",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-377",
						0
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
						"obj-378",
						0
					],
					"destination": [
						"obj-379",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-379",
						0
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
						"obj-380",
						0
					],
					"destination": [
						"obj-381",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-381",
						0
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
						"obj-382",
						0
					],
					"destination": [
						"obj-383",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-383",
						0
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
						"obj-384",
						0
					],
					"destination": [
						"obj-385",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-385",
						0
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
						"obj-386",
						0
					],
					"destination": [
						"obj-387",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-387",
						0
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
						"obj-388",
						0
					],
					"destination": [
						"obj-389",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-389",
						0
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
						"obj-390",
						0
					],
					"destination": [
						"obj-391",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-391",
						0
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
						"obj-392",
						0
					],
					"destination": [
						"obj-393",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-393",
						0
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
						"obj-394",
						0
					],
					"destination": [
						"obj-395",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-395",
						0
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
						"obj-396",
						0
					],
					"destination": [
						"obj-397",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-397",
						0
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
						"obj-398",
						0
					],
					"destination": [
						"obj-399",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-399",
						0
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
						"obj-400",
						0
					],
					"destination": [
						"obj-401",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-401",
						0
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
						"obj-402",
						0
					],
					"destination": [
						"obj-403",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-403",
						0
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
						"obj-404",
						0
					],
					"destination": [
						"obj-405",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-405",
						0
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
						"obj-406",
						0
					],
					"destination": [
						"obj-407",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-407",
						0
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
						"obj-408",
						0
					],
					"destination": [
						"obj-409",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-409",
						0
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
						"obj-410",
						0
					],
					"destination": [
						"obj-411",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-411",
						0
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
						"obj-412",
						0
					],
					"destination": [
						"obj-413",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-413",
						0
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
						"obj-414",
						0
					],
					"destination": [
						"obj-415",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-415",
						0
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
						"obj-416",
						0
					],
					"destination": [
						"obj-417",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-417",
						0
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
						"obj-418",
						0
					],
					"destination": [
						"obj-419",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-419",
						0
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
						"obj-420",
						0
					],
					"destination": [
						"obj-421",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-421",
						0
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
						"obj-422",
						0
					],
					"destination": [
						"obj-423",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-423",
						0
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
						"obj-424",
						0
					],
					"destination": [
						"obj-425",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-425",
						0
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
						"obj-319",
						1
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
						"obj-426",
						0
					],
					"destination": [
						"obj-427",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-427",
						0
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
						"obj-426",
						0
					],
					"destination": [
						"obj-428",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-428",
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
						"obj-429",
						0
					],
					"destination": [
						"obj-430",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-430",
						0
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
						"obj-431",
						0
					],
					"destination": [
						"obj-432",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-432",
						0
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
						"obj-433",
						0
					],
					"destination": [
						"obj-434",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-434",
						0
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
						"obj-435",
						0
					],
					"destination": [
						"obj-436",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-436",
						0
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
						"obj-437",
						0
					],
					"destination": [
						"obj-438",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-438",
						0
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
						"obj-439",
						0
					],
					"destination": [
						"obj-440",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-440",
						0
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
						"obj-441",
						0
					],
					"destination": [
						"obj-442",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-442",
						0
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
						"obj-443",
						0
					],
					"destination": [
						"obj-444",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-444",
						0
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
						"obj-445",
						0
					],
					"destination": [
						"obj-446",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-446",
						0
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
						"obj-447",
						0
					],
					"destination": [
						"obj-448",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-448",
						0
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
						"obj-449",
						0
					],
					"destination": [
						"obj-450",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-450",
						0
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
						"obj-451",
						0
					],
					"destination": [
						"obj-452",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-452",
						0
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
						"obj-453",
						0
					],
					"destination": [
						"obj-454",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-454",
						0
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
						"obj-455",
						0
					],
					"destination": [
						"obj-456",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-456",
						0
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
						"obj-457",
						0
					],
					"destination": [
						"obj-459",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-459",
						0
					],
					"destination": [
						"obj-458",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-458",
						0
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
						"obj-460",
						0
					],
					"destination": [
						"obj-461",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-461",
						0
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
						"obj-462",
						0
					],
					"destination": [
						"obj-463",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-463",
						0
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
						"obj-464",
						0
					],
					"destination": [
						"obj-465",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-465",
						0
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
						"obj-466",
						0
					],
					"destination": [
						"obj-467",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-467",
						0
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
						"obj-468",
						0
					],
					"destination": [
						"obj-469",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-469",
						0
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
						"obj-470",
						0
					],
					"destination": [
						"obj-471",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						0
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
						"obj-472",
						0
					],
					"destination": [
						"obj-473",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-473",
						0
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
						"obj-474",
						0
					],
					"destination": [
						"obj-475",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-475",
						0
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
						"obj-476",
						0
					],
					"destination": [
						"obj-477",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-477",
						0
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
						"obj-478",
						0
					],
					"destination": [
						"obj-479",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-479",
						0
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
						"obj-480",
						0
					],
					"destination": [
						"obj-481",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-481",
						0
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
						"obj-482",
						0
					],
					"destination": [
						"obj-483",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-483",
						0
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
						"obj-484",
						0
					],
					"destination": [
						"obj-485",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-485",
						0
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
						"obj-486",
						0
					],
					"destination": [
						"obj-487",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-487",
						0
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
						"obj-488",
						0
					],
					"destination": [
						"obj-489",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-489",
						0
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
						"obj-490",
						0
					],
					"destination": [
						"obj-491",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-491",
						0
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
						"obj-492",
						0
					],
					"destination": [
						"obj-493",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-493",
						0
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
						"obj-494",
						0
					],
					"destination": [
						"obj-495",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-495",
						0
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
						"obj-496",
						0
					],
					"destination": [
						"obj-497",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-497",
						0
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
						"obj-498",
						0
					],
					"destination": [
						"obj-499",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-499",
						0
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
						"obj-500",
						0
					],
					"destination": [
						"obj-501",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-501",
						0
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
						"obj-502",
						0
					],
					"destination": [
						"obj-503",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-503",
						0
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
						"obj-504",
						0
					],
					"destination": [
						"obj-505",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-505",
						0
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
						"obj-506",
						0
					],
					"destination": [
						"obj-507",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-507",
						0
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
						"obj-508",
						0
					],
					"destination": [
						"obj-509",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-509",
						0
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
						"obj-510",
						0
					],
					"destination": [
						"obj-511",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-511",
						0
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
						"obj-512",
						0
					],
					"destination": [
						"obj-513",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-513",
						0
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
						"obj-514",
						0
					],
					"destination": [
						"obj-515",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-515",
						0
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
						"obj-516",
						0
					],
					"destination": [
						"obj-517",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-517",
						0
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
						"obj-518",
						0
					],
					"destination": [
						"obj-519",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-519",
						0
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
						"obj-520",
						0
					],
					"destination": [
						"obj-521",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-521",
						0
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
						"obj-522",
						0
					],
					"destination": [
						"obj-523",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-523",
						0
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
						"obj-524",
						0
					],
					"destination": [
						"obj-525",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-525",
						0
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
						"obj-526",
						0
					],
					"destination": [
						"obj-527",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-527",
						0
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
						"obj-528",
						0
					],
					"destination": [
						"obj-529",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-529",
						0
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
						"obj-319",
						2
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
						"obj-530",
						0
					],
					"destination": [
						"obj-531",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-531",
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
						"obj-530",
						0
					],
					"destination": [
						"obj-532",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-532",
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
						"obj-533",
						0
					],
					"destination": [
						"obj-534",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-534",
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
						"obj-535",
						0
					],
					"destination": [
						"obj-536",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-536",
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
						"obj-537",
						0
					],
					"destination": [
						"obj-538",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-538",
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
						"obj-539",
						0
					],
					"destination": [
						"obj-540",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-540",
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
						"obj-541",
						0
					],
					"destination": [
						"obj-542",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-542",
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
						"obj-543",
						0
					],
					"destination": [
						"obj-544",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-544",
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
						"obj-545",
						0
					],
					"destination": [
						"obj-546",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-546",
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
						"obj-547",
						0
					],
					"destination": [
						"obj-548",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-548",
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
						"obj-549",
						0
					],
					"destination": [
						"obj-550",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-550",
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
						"obj-551",
						0
					],
					"destination": [
						"obj-552",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-552",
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
						"obj-553",
						0
					],
					"destination": [
						"obj-554",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-554",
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
						"obj-555",
						0
					],
					"destination": [
						"obj-556",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-556",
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
						"obj-557",
						0
					],
					"destination": [
						"obj-558",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-558",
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
						"obj-559",
						0
					],
					"destination": [
						"obj-560",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-560",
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
						"obj-561",
						0
					],
					"destination": [
						"obj-563",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-563",
						0
					],
					"destination": [
						"obj-562",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-562",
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
						"obj-564",
						0
					],
					"destination": [
						"obj-565",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-565",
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
						"obj-566",
						0
					],
					"destination": [
						"obj-567",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-567",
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
						"obj-568",
						0
					],
					"destination": [
						"obj-569",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-569",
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
						"obj-570",
						0
					],
					"destination": [
						"obj-571",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-571",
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
						"obj-572",
						0
					],
					"destination": [
						"obj-573",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-573",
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
						"obj-574",
						0
					],
					"destination": [
						"obj-575",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-575",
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
						"obj-576",
						0
					],
					"destination": [
						"obj-577",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-577",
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
						"obj-578",
						0
					],
					"destination": [
						"obj-579",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-579",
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
						"obj-580",
						0
					],
					"destination": [
						"obj-581",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-581",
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
						"obj-582",
						0
					],
					"destination": [
						"obj-583",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-583",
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
						"obj-584",
						0
					],
					"destination": [
						"obj-585",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-585",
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
						"obj-586",
						0
					],
					"destination": [
						"obj-587",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-587",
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
						"obj-588",
						0
					],
					"destination": [
						"obj-589",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-589",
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
						"obj-590",
						0
					],
					"destination": [
						"obj-591",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-591",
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
						"obj-592",
						0
					],
					"destination": [
						"obj-593",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-593",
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
						"obj-594",
						0
					],
					"destination": [
						"obj-595",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-595",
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
						"obj-596",
						0
					],
					"destination": [
						"obj-597",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-597",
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
						"obj-598",
						0
					],
					"destination": [
						"obj-599",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-599",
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
						"obj-600",
						0
					],
					"destination": [
						"obj-601",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-601",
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
						"obj-602",
						0
					],
					"destination": [
						"obj-603",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-603",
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
						"obj-604",
						0
					],
					"destination": [
						"obj-605",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-605",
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
						"obj-606",
						0
					],
					"destination": [
						"obj-607",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-607",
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
						"obj-608",
						0
					],
					"destination": [
						"obj-609",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-609",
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
						"obj-610",
						0
					],
					"destination": [
						"obj-611",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-611",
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
						"obj-612",
						0
					],
					"destination": [
						"obj-613",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-613",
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
						"obj-614",
						0
					],
					"destination": [
						"obj-615",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-615",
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
						"obj-616",
						0
					],
					"destination": [
						"obj-617",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-617",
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
						"obj-618",
						0
					],
					"destination": [
						"obj-619",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-619",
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
						"obj-620",
						0
					],
					"destination": [
						"obj-621",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-621",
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
						"obj-622",
						0
					],
					"destination": [
						"obj-623",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-623",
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
						"obj-624",
						0
					],
					"destination": [
						"obj-625",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-625",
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
						"obj-626",
						0
					],
					"destination": [
						"obj-627",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-627",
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
						"obj-628",
						0
					],
					"destination": [
						"obj-629",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-629",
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
						"obj-630",
						0
					],
					"destination": [
						"obj-631",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-631",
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
						"obj-632",
						0
					],
					"destination": [
						"obj-633",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-633",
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
						"obj-319",
						3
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
						"obj-634",
						0
					],
					"destination": [
						"obj-635",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-635",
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
						"obj-634",
						0
					],
					"destination": [
						"obj-636",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-636",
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
						"obj-637",
						0
					],
					"destination": [
						"obj-638",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-638",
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
						"obj-639",
						0
					],
					"destination": [
						"obj-640",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-640",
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
						"obj-641",
						0
					],
					"destination": [
						"obj-642",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-642",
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
						"obj-643",
						0
					],
					"destination": [
						"obj-644",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-644",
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
						"obj-645",
						0
					],
					"destination": [
						"obj-646",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-646",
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
						"obj-647",
						0
					],
					"destination": [
						"obj-648",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-648",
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
						"obj-649",
						0
					],
					"destination": [
						"obj-650",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-650",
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
						"obj-651",
						0
					],
					"destination": [
						"obj-652",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-652",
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
						"obj-653",
						0
					],
					"destination": [
						"obj-654",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-654",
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
						"obj-655",
						0
					],
					"destination": [
						"obj-656",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-656",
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
						"obj-657",
						0
					],
					"destination": [
						"obj-658",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-658",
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
						"obj-659",
						0
					],
					"destination": [
						"obj-660",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-660",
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
						"obj-661",
						0
					],
					"destination": [
						"obj-662",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-662",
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
						"obj-663",
						0
					],
					"destination": [
						"obj-664",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-664",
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
						"obj-665",
						0
					],
					"destination": [
						"obj-666",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-666",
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
						"obj-667",
						0
					],
					"destination": [
						"obj-668",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-668",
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
						"obj-669",
						0
					],
					"destination": [
						"obj-670",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-670",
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
						"obj-671",
						0
					],
					"destination": [
						"obj-672",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-672",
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
						"obj-673",
						0
					],
					"destination": [
						"obj-674",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-674",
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
						"obj-675",
						0
					],
					"destination": [
						"obj-676",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-676",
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
						"obj-677",
						0
					],
					"destination": [
						"obj-678",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-678",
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
						"obj-679",
						0
					],
					"destination": [
						"obj-680",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-680",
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
						"obj-681",
						0
					],
					"destination": [
						"obj-682",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-682",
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
						"obj-683",
						0
					],
					"destination": [
						"obj-684",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-684",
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
						"obj-685",
						0
					],
					"destination": [
						"obj-686",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-686",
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
						"obj-319",
						4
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
						"obj-687",
						0
					],
					"destination": [
						"obj-688",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-688",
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
						"obj-687",
						0
					],
					"destination": [
						"obj-689",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-689",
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
						"obj-690",
						0
					],
					"destination": [
						"obj-691",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-691",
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
						"obj-692",
						0
					],
					"destination": [
						"obj-693",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-693",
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
						"obj-694",
						0
					],
					"destination": [
						"obj-695",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-695",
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
						"obj-696",
						0
					],
					"destination": [
						"obj-697",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-697",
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
						"obj-698",
						0
					],
					"destination": [
						"obj-699",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-699",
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
						"obj-700",
						0
					],
					"destination": [
						"obj-701",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-701",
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
						"obj-702",
						0
					],
					"destination": [
						"obj-703",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-703",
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
						"obj-704",
						0
					],
					"destination": [
						"obj-705",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-705",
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
						"obj-706",
						0
					],
					"destination": [
						"obj-707",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-707",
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
						"obj-708",
						0
					],
					"destination": [
						"obj-709",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-709",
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
						"obj-710",
						0
					],
					"destination": [
						"obj-711",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-711",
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
						"obj-712",
						0
					],
					"destination": [
						"obj-713",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-713",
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
						"obj-714",
						0
					],
					"destination": [
						"obj-715",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-715",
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
						"obj-716",
						0
					],
					"destination": [
						"obj-717",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-717",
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
						"obj-718",
						0
					],
					"destination": [
						"obj-719",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-719",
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
						"obj-720",
						0
					],
					"destination": [
						"obj-721",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-721",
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
						"obj-722",
						0
					],
					"destination": [
						"obj-723",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-723",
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
						"obj-724",
						0
					],
					"destination": [
						"obj-725",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-725",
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
						"obj-726",
						0
					],
					"destination": [
						"obj-727",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-727",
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
						"obj-728",
						0
					],
					"destination": [
						"obj-729",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-729",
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
						"obj-730",
						0
					],
					"destination": [
						"obj-731",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-731",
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
						"obj-732",
						0
					],
					"destination": [
						"obj-733",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-733",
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
						"obj-734",
						0
					],
					"destination": [
						"obj-735",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-735",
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
						"obj-736",
						0
					],
					"destination": [
						"obj-737",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-737",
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
						"obj-738",
						0
					],
					"destination": [
						"obj-739",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-739",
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
						"obj-319",
						5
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
						"obj-740",
						0
					],
					"destination": [
						"obj-741",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-741",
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
						"obj-740",
						0
					],
					"destination": [
						"obj-742",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-742",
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
						"obj-743",
						0
					],
					"destination": [
						"obj-744",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-744",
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
						"obj-745",
						0
					],
					"destination": [
						"obj-746",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-746",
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
						"obj-747",
						0
					],
					"destination": [
						"obj-748",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-748",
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
						"obj-749",
						0
					],
					"destination": [
						"obj-750",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-750",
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
						"obj-751",
						0
					],
					"destination": [
						"obj-752",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-752",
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
						"obj-753",
						0
					],
					"destination": [
						"obj-754",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-754",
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
						"obj-755",
						0
					],
					"destination": [
						"obj-756",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-756",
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
						"obj-757",
						0
					],
					"destination": [
						"obj-758",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-758",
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
						"obj-759",
						0
					],
					"destination": [
						"obj-760",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-760",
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
						"obj-761",
						0
					],
					"destination": [
						"obj-762",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-762",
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
						"obj-763",
						0
					],
					"destination": [
						"obj-764",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-764",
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
						"obj-765",
						0
					],
					"destination": [
						"obj-766",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-766",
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
						"obj-767",
						0
					],
					"destination": [
						"obj-768",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-768",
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
						"obj-769",
						0
					],
					"destination": [
						"obj-770",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-770",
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
						"obj-771",
						0
					],
					"destination": [
						"obj-772",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-772",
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
						"obj-773",
						0
					],
					"destination": [
						"obj-774",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-774",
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
						"obj-775",
						0
					],
					"destination": [
						"obj-776",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-776",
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
						"obj-777",
						0
					],
					"destination": [
						"obj-778",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-778",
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
						"obj-779",
						0
					],
					"destination": [
						"obj-780",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-780",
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
						"obj-781",
						0
					],
					"destination": [
						"obj-782",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-782",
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
						"obj-783",
						0
					],
					"destination": [
						"obj-784",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-784",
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
						"obj-231",
						0
					],
					"destination": [
						"obj-785",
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
						"obj-785",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-785",
						0
					],
					"destination": [
						"obj-786",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-786",
						1
					],
					"destination": [
						"obj-785",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-785",
						1
					],
					"destination": [
						"obj-787",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-787",
						0
					],
					"destination": [
						"obj-788",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-787",
						1
					],
					"destination": [
						"obj-789",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-789",
						0
					],
					"destination": [
						"obj-785",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-785",
						4
					],
					"destination": [
						"obj-788",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-788",
						0
					],
					"destination": [
						"obj-117",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-788",
						0
					],
					"destination": [
						"obj-117",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-785",
						2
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
						"obj-785",
						3
					],
					"destination": [
						"obj-790",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-790",
						0
					],
					"destination": [
						"obj-791",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-791",
						0
					],
					"destination": [
						"obj-785",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-792",
						0
					],
					"destination": [
						"obj-793",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-793",
						0
					],
					"destination": [
						"obj-785",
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
						"obj-794",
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
						"obj-794",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-794",
						0
					],
					"destination": [
						"obj-795",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-795",
						0
					],
					"destination": [
						"obj-794",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-794",
						1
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
						"obj-794",
						2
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
						"obj-794",
						3
					],
					"destination": [
						"obj-796",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-796",
						1
					],
					"destination": [
						"obj-794",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-794",
						4
					],
					"destination": [
						"obj-797",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-797",
						0
					],
					"destination": [
						"obj-798",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-798",
						0
					],
					"destination": [
						"obj-117",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-798",
						0
					],
					"destination": [
						"obj-117",
						1
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
