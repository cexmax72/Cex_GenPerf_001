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
					"text": "gate 1 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						255,
						68,
						22
					],
					"id": "obj-18"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_midi.js",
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
						1200,
						160,
						103,
						22
					],
					"id": "obj-19"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "rtin",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1200,
						120,
						40,
						22
					],
					"id": "obj-20"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1200,
						200,
						61,
						22
					],
					"id": "obj-21"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Clock",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1200,
						20,
						40,
						20
					],
					"id": "obj-22",
					"presentation": 1,
					"presentation_rect": [
						812,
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
						1240,
						20,
						70,
						20
					],
					"varname": "clockmode",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"Int",
								"Ext"
							],
							"parameter_longname": "clockmode",
							"parameter_shortname": "clockmode",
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
					"id": "obj-23",
					"presentation": 1,
					"presentation_rect": [
						850,
						46,
						70,
						20
					],
					"hint": "Clock: Int = internal tempo (BPM); Ext = follow the MIDI clock of the \"in\" port (Start, Stop, tempo from Live, Bitwig…)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "== 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1240,
						50,
						40,
						22
					],
					"id": "obj-24"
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
						1320,
						50,
						96,
						22
					],
					"id": "obj-25"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "in",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1400,
						20,
						20,
						20
					],
					"id": "obj-26",
					"presentation": 1,
					"presentation_rect": [
						926,
						46,
						20,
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
						1400,
						50,
						130,
						22
					],
					"id": "obj-27",
					"presentation": 1,
					"presentation_rect": [
						944,
						46,
						150,
						20
					],
					"hint": "MIDI input port of the external clock (used with Clock Ext)",
					"varname": "midiclockin"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "MIDI out",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1560,
						20,
						60,
						20
					],
					"id": "obj-28",
					"presentation": 1,
					"presentation_rect": [
						1104,
						46,
						60,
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
						1560,
						50,
						130,
						22
					],
					"id": "obj-29",
					"presentation": 1,
					"presentation_rect": [
						1162,
						46,
						150,
						20
					],
					"hint": "MIDI output port for the notes of the tracks (tracks switched to MIDI)",
					"varname": "midiout"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cin",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						80,
						89,
						22
					],
					"id": "obj-30"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend nout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1560,
						80,
						96,
						22
					],
					"id": "obj-31"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiinfo",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1560,
						110,
						68,
						22
					],
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiinfo",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						110,
						68,
						22
					],
					"id": "obj-33"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b b",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						1700,
						20,
						61,
						22
					],
					"id": "obj-34"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "-1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						80,
						30,
						22
					],
					"id": "obj-35"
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
						1760,
						80,
						42,
						22
					],
					"id": "obj-36"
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
					"text": "all INT",
					"texton": "all INT",
					"patching_rect": [
						1800,
						20,
						52,
						20
					],
					"varname": "midiall_int",
					"id": "obj-37",
					"presentation": 1,
					"presentation_rect": [
						1318,
						47,
						52,
						18
					],
					"hint": "Switch all the tracks to the internal sound or to MIDI (each on its own channel)"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "all 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1800,
						50,
						49,
						22
					],
					"id": "obj-38"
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
					"text": "all MIDI",
					"texton": "all MIDI",
					"patching_rect": [
						1880,
						20,
						56,
						20
					],
					"varname": "midiall_midi",
					"id": "obj-39",
					"presentation": 1,
					"presentation_rect": [
						1373,
						47,
						56,
						18
					],
					"hint": "Switch all the tracks to the internal sound or to MIDI (each on its own channel)"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "all 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						50,
						49,
						22
					],
					"id": "obj-40"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1800,
						80,
						280,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-41",
					"presentation": 1,
					"presentation_rect": [
						1142,
						18,
						290,
						20
					],
					"varname": "midistatus"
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
						1320,
						120,
						96,
						22
					],
					"id": "obj-42"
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
						1700,
						120,
						75,
						22
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "panic",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						150,
						49,
						22
					],
					"id": "obj-44"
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
					"id": "obj-45"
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
					"id": "obj-46"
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
					"id": "obj-47"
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
					"id": "obj-48"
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
					"id": "obj-49"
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
					"id": "obj-50"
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
					"id": "obj-51",
					"presentation": 1,
					"presentation_rect": [
						1340,
						698,
						40,
						22
					],
					"hint": "Launchpad Mini MK3 (port MIDIIN2/MIDIOUT2): press init after reconnecting it"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Launchpad",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						160,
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
					"id": "obj-52",
					"presentation": 1,
					"presentation_rect": [
						1270,
						698,
						70,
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
					"id": "obj-53"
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
					"id": "obj-54"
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
					"id": "obj-55"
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
					"id": "obj-56"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_roto.js",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						520,
						720,
						103,
						22
					],
					"id": "obj-57"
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
					"id": "obj-58"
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
					"id": "obj-59"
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
					"id": "obj-60",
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
					"id": "obj-61",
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
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						520,
						790,
						500,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-62",
					"presentation": 1,
					"presentation_rect": [
						610,
						698,
						650,
						20
					],
					"hint": "Knobs 1-8 of the Roto-Control on the current page for the selected track (the Roto-Control display shows fixed names such as Snd 1)"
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
					"id": "obj-63"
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
					"id": "obj-64",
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
					"id": "obj-65",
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
					"id": "obj-66"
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
					"id": "obj-67"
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
					"id": "obj-68",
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
					"id": "obj-69",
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
					"id": "obj-70"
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
					"id": "obj-71"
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
					"id": "obj-72",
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
					"id": "obj-73",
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
					"id": "obj-74"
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
					"id": "obj-75"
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
					"id": "obj-76",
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
					"id": "obj-77",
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
					"id": "obj-78",
					"presentation": 1,
					"presentation_rect": [
						18,
						366,
						434,
						20
					],
					"varname": "rhytitle"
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
					"id": "obj-79",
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
					"id": "obj-80",
					"presentation": 1,
					"presentation_rect": [
						478,
						366,
						434,
						20
					],
					"varname": "sndtitle"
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
					"id": "obj-81",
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
					"id": "obj-82",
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
					"numoutlets": 1,
					"outlettype": [
						""
					],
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
					"id": "obj-83",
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
					"numoutlets": 1,
					"outlettype": [
						""
					],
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
					"id": "obj-84",
					"presentation": 1,
					"presentation_rect": [
						938,
						416,
						434,
						64
					],
					"hint": "Preview of the modulation source · with steps: click or drag to draw the 16 values"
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
					"id": "obj-85"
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
					"id": "obj-86"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "click a row = select  |  P = phase (follow another track)  |  M = mute  |  S = solo (several allowed)  |  R = randomize",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						760,
						290,
						620,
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
						10,
						342,
						640,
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
					"id": "obj-88"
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
					"id": "obj-89"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate oct range loop lock chord arp mod ratei m1d m2d m3d m4d m5d m1a m2a m3a m4a m5a src every slip offs hold stay sets",
					"numinlets": 2,
					"numoutlets": 32,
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
						1041,
						22
					],
					"id": "obj-90"
				}
			},
			{
				"box": {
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
					"id": "obj-91",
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
					"id": "obj-92",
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
					"id": "obj-93",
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
					"id": "obj-94",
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
					"id": "obj-95",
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
					"id": "obj-96",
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
					"id": "obj-97",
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
					"id": "obj-98",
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
					"id": "obj-99",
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
					"id": "obj-100",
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
					"id": "obj-101",
					"presentation": 1,
					"presentation_rect": [
						344,
						498,
						44,
						48
					],
					"hint": "Chord: notes per hit, stacked in thirds of the scale or taken from a set, see thirds / sets (1 = single note). Synth tracks 1-3 only"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1420,
						450,
						44,
						48
					],
					"varname": "arp",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "arp",
							"parameter_shortname": "arp",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 6,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_enum": [
								"off",
								"up",
								"down",
								"up/dn",
								"rand",
								"up x2",
								"u/d x2"
							]
						}
					},
					"id": "obj-102",
					"presentation": 1,
					"presentation_rect": [
						398,
						498,
						44,
						48
					],
					"hint": "Arpeggiator (synth tracks 1-3): each hit plays the next note of the chord instead of the whole chord, a new chord at every turn · up, down, up/dn, rand, up x2 and u/d x2 (two octaves)"
				}
			},
			{
				"box": {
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
						1700,
						44,
						48
					],
					"varname": "src",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "src",
							"parameter_shortname": "source",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 8,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"activeneedlecolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-103",
					"presentation": 1,
					"presentation_rect": [
						236,
						390,
						44,
						48
					],
					"hint": "Phasing: the track to follow. This track plays its hits and notes with its own sound, octave, gate, probability and modulation",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1700,
						44,
						48
					],
					"varname": "every",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "every",
							"parameter_shortname": "every",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 16,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"activeneedlecolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-104",
					"presentation": 1,
					"presentation_rect": [
						290,
						390,
						44,
						48
					],
					"hint": "Phasing: cycles of the original between two slips",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1700,
						44,
						48
					],
					"varname": "slip",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "slip",
							"parameter_shortname": "slip",
							"parameter_type": 1,
							"parameter_mmin": -4,
							"parameter_mmax": 4,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"activeneedlecolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-105",
					"presentation": 1,
					"presentation_rect": [
						344,
						390,
						44,
						48
					],
					"hint": "Phasing: steps moved at every slip (+ = ahead, - = behind, 0 = no movement)",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1700,
						44,
						48
					],
					"varname": "offs",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "offs",
							"parameter_shortname": "offset",
							"parameter_type": 1,
							"parameter_mmin": 0,
							"parameter_mmax": 31,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"activedialcolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"activeneedlecolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-106",
					"presentation": 1,
					"presentation_rect": [
						236,
						444,
						44,
						48
					],
					"hint": "Phasing: current offset in steps (0 = unison)",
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
					"text": "Hold",
					"texton": "Hold",
					"patching_rect": [
						1020,
						1700,
						50,
						20
					],
					"varname": "hold",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "hold",
							"parameter_shortname": "hold",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-107",
					"presentation": 1,
					"presentation_rect": [
						236,
						502,
						60,
						20
					],
					"hint": "Hold: keep the current offset",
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
					"parameter_enable": 0,
					"mode": 0,
					"text": "Resync",
					"texton": "Resync",
					"patching_rect": [
						1080,
						1700,
						50,
						20
					],
					"varname": "resync",
					"id": "obj-108",
					"presentation": 1,
					"presentation_rect": [
						302,
						502,
						60,
						20
					],
					"hint": "Resync: back to unison now",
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
					"text": "Stop at 0",
					"texton": "Stop at 0",
					"patching_rect": [
						1140,
						1700,
						60,
						20
					],
					"varname": "stay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "stay",
							"parameter_shortname": "stay",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-109",
					"presentation": 1,
					"presentation_rect": [
						368,
						502,
						78,
						20
					],
					"hint": "Stop at 0: hold when the copy comes back to unison",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "ps resync 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1080,
						1730,
						91,
						22
					],
					"id": "obj-110"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 gp_phase.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						1700,
						110,
						22
					],
					"id": "obj-111"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1220,
						1730,
						200,
						20
					],
					"textcolor": [
						0.94,
						0.64,
						0.11,
						1
					],
					"id": "obj-112",
					"presentation": 1,
					"presentation_rect": [
						236,
						528,
						200,
						20
					],
					"varname": "phnext",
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
						1600,
						1760,
						100,
						18
					],
					"varname": "sets",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"thirds",
								"sets"
							],
							"parameter_longname": "sets",
							"parameter_shortname": "sets",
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
					"id": "obj-113",
					"presentation": 1,
					"presentation_rect": [
						352,
						366,
						100,
						18
					],
					"hint": "Chord built from thirds of the scale, or from the Home / Away sets of the Harmony strip. Synth tracks 1-3 only"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "gp_harmony.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						760,
						1800,
						1370,
						58
					],
					"textfile": {
						"filename": "gp_harmony.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-114",
					"presentation": 1,
					"presentation_rect": [
						10,
						635,
						1370,
						58
					],
					"hint": "Harmony: chords from note sets, in semitones above the melody note · < > or drag the name = choose the set · Home / Away = change at the next bar · - + = bars before the automatic change (off = by hand) · Open = wide voicing · Mirror = every other chord upside down · In scale = notes moved to the scale · Twins = Away with the same intervals as Home in another shape"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Notes of the scale (click to add / remove)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1500,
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
					"id": "obj-115",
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
						1500,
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
					"id": "obj-116",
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
								"env",
								"steps"
							],
							"parameter_longname": "mod",
							"parameter_shortname": "mod",
							"parameter_type": 2,
							"parameter_mmax": 5,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-117",
					"presentation": 1,
					"presentation_rect": [
						938,
						390,
						330,
						20
					],
					"hint": "Modulation source of the selected track (3rd CV): S&H on the hits, slow random, LFO, ramp over the pattern, envelope on the hits, steps (16 values you draw, one cycle = rate)"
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
					"id": "obj-118",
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
					"id": "obj-119",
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
					"id": "obj-120",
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
					"id": "obj-121",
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
					"id": "obj-122",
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
					"id": "obj-123",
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
					"id": "obj-124",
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
					"id": "obj-125",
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
					"id": "obj-126",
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
					"id": "obj-127",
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
					"id": "obj-128",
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
					"id": "obj-129",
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
					"id": "obj-130",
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
					"id": "obj-131",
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
					"id": "obj-132",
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
					"id": "obj-133",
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
					"id": "obj-134"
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
					"id": "obj-135"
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
					"id": "obj-136"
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
					"id": "obj-137"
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
					"id": "obj-138"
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
					"id": "obj-139"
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
					"id": "obj-140"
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
					"id": "obj-141"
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
					"id": "obj-142"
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
					"id": "obj-143"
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
					"id": "obj-144"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps arp",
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
					"id": "obj-145"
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
						1900,
						540,
						110,
						22
					],
					"id": "obj-146"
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
						1995,
						540,
						124,
						22
					],
					"id": "obj-147"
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
						2090,
						540,
						110,
						22
					],
					"id": "obj-148"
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
						2185,
						540,
						110,
						22
					],
					"id": "obj-149"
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
						2280,
						540,
						110,
						22
					],
					"id": "obj-150"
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
						2375,
						540,
						110,
						22
					],
					"id": "obj-151"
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
						2470,
						540,
						110,
						22
					],
					"id": "obj-152"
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
						2565,
						540,
						110,
						22
					],
					"id": "obj-153"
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
						2660,
						540,
						110,
						22
					],
					"id": "obj-154"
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
						2755,
						540,
						110,
						22
					],
					"id": "obj-155"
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
						2850,
						540,
						110,
						22
					],
					"id": "obj-156"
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
						2945,
						540,
						110,
						22
					],
					"id": "obj-157"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps src",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3040,
						540,
						110,
						22
					],
					"id": "obj-158"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps every",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3135,
						540,
						124,
						22
					],
					"id": "obj-159"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps slip",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3230,
						540,
						117,
						22
					],
					"id": "obj-160"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps offs",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3325,
						540,
						117,
						22
					],
					"id": "obj-161"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps hold",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3420,
						540,
						117,
						22
					],
					"id": "obj-162"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps stay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3515,
						540,
						117,
						22
					],
					"id": "obj-163"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend ps sets",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						3610,
						540,
						117,
						22
					],
					"id": "obj-164"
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
					"id": "obj-165"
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
					"id": "obj-166",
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
					"id": "obj-167",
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
					"id": "obj-168",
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
					"id": "obj-169"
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
					"id": "obj-170"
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
					"id": "obj-171",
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
					"id": "obj-172"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						372,
						75,
						22
					],
					"id": "obj-173"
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
					"id": "obj-174",
					"presentation": 1,
					"presentation_rect": [
						1146,
						77,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						415,
						82,
						22
					],
					"id": "obj-175"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1000,
						30,
						20
					],
					"id": "obj-176",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx1_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx1_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx1_type",
							"parameter_shortname": "fx1_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-177",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1060,
						44,
						48
					],
					"varname": "fx1_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx1_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-178",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						70,
						1060,
						44,
						48
					],
					"varname": "fx1_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx1_b",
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
					"id": "obj-179",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1060,
						44,
						48
					],
					"varname": "fx1_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx1_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-180",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1500,
						44,
						48
					],
					"varname": "fx1_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx1_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-181",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						70,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-182",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx1_synclab",
					"hidden": 1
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
						70,
						1525,
						50,
						15
					],
					"varname": "fx1_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx1_sync",
							"parameter_shortname": "fx1_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-183",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1560,
						110,
						22
					],
					"id": "obj-184"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1590,
						63,
						22
					],
					"id": "obj-185"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1120,
						96,
						22
					],
					"id": "obj-186"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						55,
						1142,
						75,
						22
					],
					"id": "obj-187"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						90,
						1164,
						75,
						22
					],
					"id": "obj-188"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						125,
						1186,
						103,
						22
					],
					"id": "obj-189"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1628,
						89,
						22
					],
					"id": "obj-190"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						55,
						1650,
						110,
						22
					],
					"id": "obj-191"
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
					"id": "obj-192"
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
					"id": "obj-193",
					"presentation": 1,
					"presentation_rect": [
						1232,
						84,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-194"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 1 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1240,
						131,
						22
					],
					"id": "obj-195"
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
					"id": "obj-196",
					"presentation": 1,
					"presentation_rect": [
						1277,
						84,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-197"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 1 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						66,
						1264,
						131,
						22
					],
					"id": "obj-198"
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
					"id": "obj-199",
					"presentation": 1,
					"presentation_rect": [
						1322,
						84,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-200"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 1 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						112,
						1288,
						131,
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
						1320,
						78,
						18
					],
					"varname": "midi1_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi1_sw",
							"parameter_shortname": "midi1_sw",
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
					"id": "obj-202",
					"presentation": 1,
					"presentation_rect": [
						1232,
						84,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi1_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi1_ch",
							"parameter_shortname": "midi1_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-203",
					"presentation": 1,
					"presentation_rect": [
						1313,
						84,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						20,
						1370,
						62,
						18
					],
					"varname": "cv1_btn",
					"id": "obj-204",
					"presentation": 1,
					"presentation_rect": [
						1368,
						84,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1395,
						96,
						22
					],
					"id": "obj-205"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1420,
						117,
						22
					],
					"id": "obj-206"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1445,
						70,
						22
					],
					"id": "obj-207"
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
					"id": "obj-208"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						170,
						372,
						75,
						22
					],
					"id": "obj-209"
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
					"id": "obj-210",
					"presentation": 1,
					"presentation_rect": [
						1146,
						110,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						415,
						82,
						22
					],
					"id": "obj-211"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						170,
						1000,
						30,
						20
					],
					"id": "obj-212",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx2_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx2_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx2_type",
							"parameter_shortname": "fx2_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-213",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						170,
						1060,
						44,
						48
					],
					"varname": "fx2_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx2_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-214",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						220,
						1060,
						44,
						48
					],
					"varname": "fx2_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx2_b",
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
					"id": "obj-215",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						270,
						1060,
						44,
						48
					],
					"varname": "fx2_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx2_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-216",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						170,
						1500,
						44,
						48
					],
					"varname": "fx2_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx2_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-217",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						220,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-218",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx2_synclab",
					"hidden": 1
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
						220,
						1525,
						50,
						15
					],
					"varname": "fx2_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx2_sync",
							"parameter_shortname": "fx2_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-219",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1560,
						110,
						22
					],
					"id": "obj-220"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1590,
						63,
						22
					],
					"id": "obj-221"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1120,
						96,
						22
					],
					"id": "obj-222"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						205,
						1142,
						75,
						22
					],
					"id": "obj-223"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						240,
						1164,
						75,
						22
					],
					"id": "obj-224"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						275,
						1186,
						103,
						22
					],
					"id": "obj-225"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1628,
						89,
						22
					],
					"id": "obj-226"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						205,
						1650,
						110,
						22
					],
					"id": "obj-227"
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
					"id": "obj-228"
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
					"id": "obj-229",
					"presentation": 1,
					"presentation_rect": [
						1232,
						117,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-230"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 2 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1240,
						131,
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
					"id": "obj-232",
					"presentation": 1,
					"presentation_rect": [
						1277,
						117,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-233"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 2 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						216,
						1264,
						131,
						22
					],
					"id": "obj-234"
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
					"id": "obj-235",
					"presentation": 1,
					"presentation_rect": [
						1322,
						117,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-236"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 2 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						262,
						1288,
						131,
						22
					],
					"id": "obj-237"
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
						170,
						1320,
						78,
						18
					],
					"varname": "midi2_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi2_sw",
							"parameter_shortname": "midi2_sw",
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
					"id": "obj-238",
					"presentation": 1,
					"presentation_rect": [
						1232,
						117,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi2_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi2_ch",
							"parameter_shortname": "midi2_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-239",
					"presentation": 1,
					"presentation_rect": [
						1313,
						117,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						170,
						1370,
						62,
						18
					],
					"varname": "cv2_btn",
					"id": "obj-240",
					"presentation": 1,
					"presentation_rect": [
						1368,
						117,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1395,
						96,
						22
					],
					"id": "obj-241"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1420,
						117,
						22
					],
					"id": "obj-242"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1445,
						70,
						22
					],
					"id": "obj-243"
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
					"id": "obj-244"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						320,
						372,
						75,
						22
					],
					"id": "obj-245"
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
					"id": "obj-246",
					"presentation": 1,
					"presentation_rect": [
						1146,
						143,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
						415,
						82,
						22
					],
					"id": "obj-247"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						320,
						1000,
						30,
						20
					],
					"id": "obj-248",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx3_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx3_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx3_type",
							"parameter_shortname": "fx3_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-249",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						320,
						1060,
						44,
						48
					],
					"varname": "fx3_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx3_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-250",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						370,
						1060,
						44,
						48
					],
					"varname": "fx3_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx3_b",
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
					"id": "obj-251",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						420,
						1060,
						44,
						48
					],
					"varname": "fx3_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx3_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-252",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						320,
						1500,
						44,
						48
					],
					"varname": "fx3_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx3_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-253",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						370,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-254",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx3_synclab",
					"hidden": 1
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
						370,
						1525,
						50,
						15
					],
					"varname": "fx3_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx3_sync",
							"parameter_shortname": "fx3_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-255",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1560,
						110,
						22
					],
					"id": "obj-256"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 3",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1590,
						63,
						22
					],
					"id": "obj-257"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1120,
						96,
						22
					],
					"id": "obj-258"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						355,
						1142,
						75,
						22
					],
					"id": "obj-259"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						390,
						1164,
						75,
						22
					],
					"id": "obj-260"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						425,
						1186,
						103,
						22
					],
					"id": "obj-261"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1628,
						89,
						22
					],
					"id": "obj-262"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						355,
						1650,
						110,
						22
					],
					"id": "obj-263"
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
					"id": "obj-264"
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
					"id": "obj-265",
					"presentation": 1,
					"presentation_rect": [
						1232,
						150,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-266"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 3 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1240,
						131,
						22
					],
					"id": "obj-267"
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
					"id": "obj-268",
					"presentation": 1,
					"presentation_rect": [
						1277,
						150,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-269"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 3 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						366,
						1264,
						131,
						22
					],
					"id": "obj-270"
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
					"id": "obj-271",
					"presentation": 1,
					"presentation_rect": [
						1322,
						150,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-272"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 3 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						412,
						1288,
						131,
						22
					],
					"id": "obj-273"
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
						320,
						1320,
						78,
						18
					],
					"varname": "midi3_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi3_sw",
							"parameter_shortname": "midi3_sw",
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
					"id": "obj-274",
					"presentation": 1,
					"presentation_rect": [
						1232,
						150,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi3_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi3_ch",
							"parameter_shortname": "midi3_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-275",
					"presentation": 1,
					"presentation_rect": [
						1313,
						150,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						320,
						1370,
						62,
						18
					],
					"varname": "cv3_btn",
					"id": "obj-276",
					"presentation": 1,
					"presentation_rect": [
						1368,
						150,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1395,
						96,
						22
					],
					"id": "obj-277"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1420,
						117,
						22
					],
					"id": "obj-278"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 3",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1445,
						70,
						22
					],
					"id": "obj-279"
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
					"id": "obj-280"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						470,
						372,
						75,
						22
					],
					"id": "obj-281"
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
					"id": "obj-282",
					"presentation": 1,
					"presentation_rect": [
						1146,
						176,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						470,
						415,
						82,
						22
					],
					"id": "obj-283"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						470,
						1000,
						30,
						20
					],
					"id": "obj-284",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx4_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx4_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx4_type",
							"parameter_shortname": "fx4_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-285",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						470,
						1060,
						44,
						48
					],
					"varname": "fx4_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx4_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-286",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						520,
						1060,
						44,
						48
					],
					"varname": "fx4_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx4_b",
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
					"id": "obj-287",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						570,
						1060,
						44,
						48
					],
					"varname": "fx4_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx4_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-288",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						470,
						1500,
						44,
						48
					],
					"varname": "fx4_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx4_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-289",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						520,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-290",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx4_synclab",
					"hidden": 1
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
						520,
						1525,
						50,
						15
					],
					"varname": "fx4_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx4_sync",
							"parameter_shortname": "fx4_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-291",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1560,
						110,
						22
					],
					"id": "obj-292"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1590,
						63,
						22
					],
					"id": "obj-293"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1120,
						96,
						22
					],
					"id": "obj-294"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						505,
						1142,
						75,
						22
					],
					"id": "obj-295"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						540,
						1164,
						75,
						22
					],
					"id": "obj-296"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						575,
						1186,
						103,
						22
					],
					"id": "obj-297"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1628,
						89,
						22
					],
					"id": "obj-298"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						505,
						1650,
						110,
						22
					],
					"id": "obj-299"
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
					"id": "obj-300"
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
					"id": "obj-301",
					"presentation": 1,
					"presentation_rect": [
						1232,
						183,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-302"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 4 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1240,
						131,
						22
					],
					"id": "obj-303"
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
					"id": "obj-304",
					"presentation": 1,
					"presentation_rect": [
						1277,
						183,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-305"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 4 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						516,
						1264,
						131,
						22
					],
					"id": "obj-306"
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
					"id": "obj-307",
					"presentation": 1,
					"presentation_rect": [
						1322,
						183,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-308"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 4 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						562,
						1288,
						131,
						22
					],
					"id": "obj-309"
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
						1320,
						78,
						18
					],
					"varname": "midi4_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi4_sw",
							"parameter_shortname": "midi4_sw",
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
					"id": "obj-310",
					"presentation": 1,
					"presentation_rect": [
						1232,
						183,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi4_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi4_ch",
							"parameter_shortname": "midi4_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-311",
					"presentation": 1,
					"presentation_rect": [
						1313,
						183,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						470,
						1370,
						62,
						18
					],
					"varname": "cv4_btn",
					"id": "obj-312",
					"presentation": 1,
					"presentation_rect": [
						1368,
						183,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1395,
						96,
						22
					],
					"id": "obj-313"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1420,
						117,
						22
					],
					"id": "obj-314"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1445,
						70,
						22
					],
					"id": "obj-315"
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
					"id": "obj-316"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						620,
						372,
						75,
						22
					],
					"id": "obj-317"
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
					"id": "obj-318",
					"presentation": 1,
					"presentation_rect": [
						1146,
						209,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						620,
						415,
						82,
						22
					],
					"id": "obj-319"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						620,
						1000,
						30,
						20
					],
					"id": "obj-320",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx5_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx5_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx5_type",
							"parameter_shortname": "fx5_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-321",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						620,
						1060,
						44,
						48
					],
					"varname": "fx5_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx5_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-322",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						670,
						1060,
						44,
						48
					],
					"varname": "fx5_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx5_b",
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
					"id": "obj-323",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						720,
						1060,
						44,
						48
					],
					"varname": "fx5_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx5_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-324",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						620,
						1500,
						44,
						48
					],
					"varname": "fx5_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx5_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-325",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						670,
						1500,
						40,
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
						830,
						567,
						60,
						18
					],
					"varname": "fx5_synclab",
					"hidden": 1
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
						670,
						1525,
						50,
						15
					],
					"varname": "fx5_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx5_sync",
							"parameter_shortname": "fx5_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-327",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1560,
						110,
						22
					],
					"id": "obj-328"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1590,
						63,
						22
					],
					"id": "obj-329"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1120,
						96,
						22
					],
					"id": "obj-330"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						655,
						1142,
						75,
						22
					],
					"id": "obj-331"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						690,
						1164,
						75,
						22
					],
					"id": "obj-332"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						725,
						1186,
						103,
						22
					],
					"id": "obj-333"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1628,
						89,
						22
					],
					"id": "obj-334"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						655,
						1650,
						110,
						22
					],
					"id": "obj-335"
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
					"id": "obj-336"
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
					"id": "obj-337",
					"presentation": 1,
					"presentation_rect": [
						1232,
						216,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-338"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 5 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1240,
						131,
						22
					],
					"id": "obj-339"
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
					"id": "obj-340",
					"presentation": 1,
					"presentation_rect": [
						1277,
						216,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-341"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 5 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						666,
						1264,
						131,
						22
					],
					"id": "obj-342"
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
					"id": "obj-343",
					"presentation": 1,
					"presentation_rect": [
						1322,
						216,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-344"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 5 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						712,
						1288,
						131,
						22
					],
					"id": "obj-345"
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
						620,
						1320,
						78,
						18
					],
					"varname": "midi5_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi5_sw",
							"parameter_shortname": "midi5_sw",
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
					"id": "obj-346",
					"presentation": 1,
					"presentation_rect": [
						1232,
						216,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi5_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi5_ch",
							"parameter_shortname": "midi5_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-347",
					"presentation": 1,
					"presentation_rect": [
						1313,
						216,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						620,
						1370,
						62,
						18
					],
					"varname": "cv5_btn",
					"id": "obj-348",
					"presentation": 1,
					"presentation_rect": [
						1368,
						216,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1395,
						96,
						22
					],
					"id": "obj-349"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1420,
						117,
						22
					],
					"id": "obj-350"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1445,
						70,
						22
					],
					"id": "obj-351"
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
					"id": "obj-352"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						770,
						372,
						75,
						22
					],
					"id": "obj-353"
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
					"id": "obj-354",
					"presentation": 1,
					"presentation_rect": [
						1146,
						242,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						415,
						82,
						22
					],
					"id": "obj-355"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						770,
						1000,
						30,
						20
					],
					"id": "obj-356",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx6_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx6_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx6_type",
							"parameter_shortname": "fx6_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-357",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						770,
						1060,
						44,
						48
					],
					"varname": "fx6_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx6_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-358",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1060,
						44,
						48
					],
					"varname": "fx6_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx6_b",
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
					"id": "obj-359",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						870,
						1060,
						44,
						48
					],
					"varname": "fx6_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx6_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-360",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						770,
						1500,
						44,
						48
					],
					"varname": "fx6_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx6_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-361",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						820,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-362",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx6_synclab",
					"hidden": 1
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
						820,
						1525,
						50,
						15
					],
					"varname": "fx6_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx6_sync",
							"parameter_shortname": "fx6_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-363",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1560,
						110,
						22
					],
					"id": "obj-364"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1590,
						63,
						22
					],
					"id": "obj-365"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1120,
						96,
						22
					],
					"id": "obj-366"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						805,
						1142,
						75,
						22
					],
					"id": "obj-367"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						840,
						1164,
						75,
						22
					],
					"id": "obj-368"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						875,
						1186,
						103,
						22
					],
					"id": "obj-369"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1628,
						89,
						22
					],
					"id": "obj-370"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						805,
						1650,
						110,
						22
					],
					"id": "obj-371"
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
					"id": "obj-372"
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
					"id": "obj-373",
					"presentation": 1,
					"presentation_rect": [
						1232,
						249,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-374"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 6 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1240,
						131,
						22
					],
					"id": "obj-375"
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
					"id": "obj-376",
					"presentation": 1,
					"presentation_rect": [
						1277,
						249,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-377"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 6 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						816,
						1264,
						131,
						22
					],
					"id": "obj-378"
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
					"id": "obj-379",
					"presentation": 1,
					"presentation_rect": [
						1322,
						249,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-380"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 6 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						862,
						1288,
						131,
						22
					],
					"id": "obj-381"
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
						770,
						1320,
						78,
						18
					],
					"varname": "midi6_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi6_sw",
							"parameter_shortname": "midi6_sw",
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
					"id": "obj-382",
					"presentation": 1,
					"presentation_rect": [
						1232,
						249,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi6_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi6_ch",
							"parameter_shortname": "midi6_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-383",
					"presentation": 1,
					"presentation_rect": [
						1313,
						249,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						770,
						1370,
						62,
						18
					],
					"varname": "cv6_btn",
					"id": "obj-384",
					"presentation": 1,
					"presentation_rect": [
						1368,
						249,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1395,
						96,
						22
					],
					"id": "obj-385"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1420,
						117,
						22
					],
					"id": "obj-386"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1445,
						70,
						22
					],
					"id": "obj-387"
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
					"id": "obj-388"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						920,
						372,
						75,
						22
					],
					"id": "obj-389"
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
					"id": "obj-390",
					"presentation": 1,
					"presentation_rect": [
						1146,
						275,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						920,
						415,
						82,
						22
					],
					"id": "obj-391"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						920,
						1000,
						30,
						20
					],
					"id": "obj-392",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx7_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx7_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx7_type",
							"parameter_shortname": "fx7_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-393",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1060,
						44,
						48
					],
					"varname": "fx7_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx7_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-394",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						970,
						1060,
						44,
						48
					],
					"varname": "fx7_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx7_b",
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
					"id": "obj-395",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1020,
						1060,
						44,
						48
					],
					"varname": "fx7_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx7_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-396",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1500,
						44,
						48
					],
					"varname": "fx7_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx7_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-397",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						970,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-398",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx7_synclab",
					"hidden": 1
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
						970,
						1525,
						50,
						15
					],
					"varname": "fx7_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx7_sync",
							"parameter_shortname": "fx7_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-399",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1560,
						110,
						22
					],
					"id": "obj-400"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1590,
						63,
						22
					],
					"id": "obj-401"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1120,
						96,
						22
					],
					"id": "obj-402"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						955,
						1142,
						75,
						22
					],
					"id": "obj-403"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						990,
						1164,
						75,
						22
					],
					"id": "obj-404"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1025,
						1186,
						103,
						22
					],
					"id": "obj-405"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1628,
						89,
						22
					],
					"id": "obj-406"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						955,
						1650,
						110,
						22
					],
					"id": "obj-407"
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
					"id": "obj-408"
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
					"id": "obj-409",
					"presentation": 1,
					"presentation_rect": [
						1232,
						282,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-410"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 7 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1240,
						131,
						22
					],
					"id": "obj-411"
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
					"id": "obj-412",
					"presentation": 1,
					"presentation_rect": [
						1277,
						282,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-413"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 7 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						966,
						1264,
						131,
						22
					],
					"id": "obj-414"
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
					"id": "obj-415",
					"presentation": 1,
					"presentation_rect": [
						1322,
						282,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-416"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 7 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1012,
						1288,
						131,
						22
					],
					"id": "obj-417"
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
						920,
						1320,
						78,
						18
					],
					"varname": "midi7_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi7_sw",
							"parameter_shortname": "midi7_sw",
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
					"id": "obj-418",
					"presentation": 1,
					"presentation_rect": [
						1232,
						282,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi7_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi7_ch",
							"parameter_shortname": "midi7_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								6
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-419",
					"presentation": 1,
					"presentation_rect": [
						1313,
						282,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						920,
						1370,
						62,
						18
					],
					"varname": "cv7_btn",
					"id": "obj-420",
					"presentation": 1,
					"presentation_rect": [
						1368,
						282,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1395,
						96,
						22
					],
					"id": "obj-421"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1420,
						117,
						22
					],
					"id": "obj-422"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1445,
						70,
						22
					],
					"id": "obj-423"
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
					"id": "obj-424",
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
					"id": "obj-425",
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
					"id": "obj-426"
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
					"id": "obj-427",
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
					"id": "obj-428",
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
					"id": "obj-429"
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
					"id": "obj-431",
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
					"id": "obj-433",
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
					"id": "obj-435",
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
					"id": "obj-437",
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
					"id": "obj-439",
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
					"id": "obj-440"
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
					"id": "obj-441",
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
					"id": "obj-442",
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
					"id": "obj-443",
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
					"id": "obj-444",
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
					"id": "obj-445"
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
					"id": "obj-446"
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
					"id": "obj-447"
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
					"id": "obj-448"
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
					"id": "obj-449",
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
					"id": "obj-450",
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
					"id": "obj-451",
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
					"id": "obj-452",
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
					"id": "obj-453"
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
					"id": "obj-454"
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
					"id": "obj-455"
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
					"id": "obj-456"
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
					"id": "obj-457",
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
					"id": "obj-458"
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
					"id": "obj-459"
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
					"id": "obj-460",
					"presentation": 1,
					"presentation_rect": [
						760,
						413,
						44,
						18
					],
					"hint": "Kit: load a folder of samples as a kit (one sample per slice). You can also drop a file or a folder on the waveform",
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
					"id": "obj-461"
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
					"id": "obj-462"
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
					"id": "obj-463",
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
					"id": "obj-464"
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
					"id": "obj-465"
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
					"id": "obj-466",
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
					"id": "obj-467"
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
					"id": "obj-468"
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
					"id": "obj-469"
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
					"id": "obj-470"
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
					"id": "obj-471"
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
					"id": "obj-472"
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
					"id": "obj-473"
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
					"id": "obj-474"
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
					"id": "obj-475"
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
					"id": "obj-476"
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
					"id": "obj-477"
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
					"id": "obj-478"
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
					"id": "obj-479"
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
					"id": "obj-480"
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
					"id": "obj-481"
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
					"id": "obj-482"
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
					"id": "obj-483"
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
					"id": "obj-484"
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
					"id": "obj-485"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route fxm",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1070,
						372,
						75,
						22
					],
					"id": "obj-486"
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
					"id": "obj-487",
					"presentation": 1,
					"presentation_rect": [
						1146,
						308,
						82,
						31
					],
					"hint": "Track volume (dB)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ gp_fx",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1070,
						415,
						82,
						22
					],
					"id": "obj-488"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "FX",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1070,
						1000,
						30,
						20
					],
					"id": "obj-489",
					"presentation": 1,
					"presentation_rect": [
						478,
						584,
						26,
						20
					],
					"varname": "fx8_label",
					"hidden": 1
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
						1030,
						50,
						15
					],
					"varname": "fx8_type",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"off",
								"LP ladder",
								"HP",
								"BP",
								"notch",
								"crush",
								"fold",
								"wrap",
								"drive",
								"delay",
								"reverb",
								"comb+",
								"comb-"
							],
							"parameter_longname": "fx8_type",
							"parameter_shortname": "fx8_type",
							"parameter_type": 2,
							"parameter_mmax": 12,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-490",
					"presentation": 1,
					"presentation_rect": [
						504,
						585,
						96,
						18
					],
					"hint": "FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1070,
						1060,
						44,
						48
					],
					"varname": "fx8_a",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx8_a",
							"parameter_shortname": "Amount",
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
					"id": "obj-491",
					"presentation": 1,
					"presentation_rect": [
						618,
						570,
						44,
						48
					],
					"hint": "FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz",
					"hidden": 1
				}
			},
			{
				"box": {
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
						1060,
						44,
						48
					],
					"varname": "fx8_b",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx8_b",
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
					"id": "obj-492",
					"presentation": 1,
					"presentation_rect": [
						672,
						570,
						44,
						48
					],
					"hint": "FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1170,
						1060,
						44,
						48
					],
					"varname": "fx8_mix",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx8_mix",
							"parameter_shortname": "Mix",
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
					"id": "obj-493",
					"presentation": 1,
					"presentation_rect": [
						726,
						570,
						44,
						48
					],
					"hint": "FX Mix: 0 = dry voice, 1 = only the effect",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1070,
						1500,
						44,
						48
					],
					"varname": "fx8_c",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "fx8_c",
							"parameter_shortname": "Damp",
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
					"id": "obj-494",
					"presentation": 1,
					"presentation_rect": [
						780,
						570,
						44,
						48
					],
					"hint": "Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sync",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1120,
						1500,
						40,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"fontsize": 10,
					"id": "obj-495",
					"presentation": 1,
					"presentation_rect": [
						830,
						567,
						60,
						18
					],
					"varname": "fx8_synclab",
					"hidden": 1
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
						1120,
						1525,
						50,
						15
					],
					"varname": "fx8_sync",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"free",
								"1/64",
								"1/32",
								"1/16T",
								"1/16",
								"1/8T",
								"1/16.",
								"1/8",
								"1/4T",
								"1/8.",
								"1/4",
								"1/4.",
								"1/2",
								"1/1",
								"2/1",
								"4/1"
							],
							"parameter_longname": "fx8_sync",
							"parameter_shortname": "fx8_sync",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-496",
					"presentation": 1,
					"presentation_rect": [
						832,
						585,
						80,
						18
					],
					"hint": "Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)",
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepms",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1560,
						110,
						22
					],
					"id": "obj-497"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "fxsel 8",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1590,
						63,
						22
					],
					"id": "obj-498"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend type",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1120,
						96,
						22
					],
					"id": "obj-499"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend a",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1105,
						1142,
						75,
						22
					],
					"id": "obj-500"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1140,
						1164,
						75,
						22
					],
					"id": "obj-501"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxmix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1175,
						1186,
						103,
						22
					],
					"id": "obj-502"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxc",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1628,
						89,
						22
					],
					"id": "obj-503"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fxsync",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1105,
						1650,
						110,
						22
					],
					"id": "obj-504"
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
					"id": "obj-505"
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
					"id": "obj-506",
					"presentation": 1,
					"presentation_rect": [
						1232,
						315,
						43,
						17
					],
					"hint": "Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-507"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 8 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1240,
						131,
						22
					],
					"id": "obj-508"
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
					"id": "obj-509",
					"presentation": 1,
					"presentation_rect": [
						1277,
						315,
						43,
						17
					],
					"hint": "Gate CV output of the track (5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-510"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 8 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1116,
						1264,
						131,
						22
					],
					"id": "obj-511"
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
					"id": "obj-512",
					"presentation": 1,
					"presentation_rect": [
						1322,
						315,
						43,
						17
					],
					"hint": "Mod CV output of the track (0-5 V): off or interface output 1-16",
					"hidden": 1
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
					"id": "obj-513"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cvout 8 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1162,
						1288,
						131,
						22
					],
					"id": "obj-514"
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
						1070,
						1320,
						78,
						18
					],
					"varname": "midi8_sw",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"INT",
								"MIDI"
							],
							"parameter_longname": "midi8_sw",
							"parameter_shortname": "midi8_sw",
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
					"id": "obj-515",
					"presentation": 1,
					"presentation_rect": [
						1232,
						315,
						78,
						18
					],
					"hint": "INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)"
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
						1345,
						50,
						15
					],
					"varname": "midi8_ch",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"ch 1",
								"ch 2",
								"ch 3",
								"ch 4",
								"ch 5",
								"ch 6",
								"ch 7",
								"ch 8",
								"ch 9",
								"ch 10",
								"ch 11",
								"ch 12",
								"ch 13",
								"ch 14",
								"ch 15",
								"ch 16"
							],
							"parameter_longname": "midi8_ch",
							"parameter_shortname": "midi8_ch",
							"parameter_type": 2,
							"parameter_mmax": 15,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								7
							],
							"parameter_unitstyle": 9,
							"parameter_modmode": 0
						}
					},
					"id": "obj-516",
					"presentation": 1,
					"presentation_rect": [
						1313,
						315,
						50,
						18
					],
					"hint": "MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI"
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
					"text": "CV off",
					"texton": "CV off",
					"patching_rect": [
						1070,
						1370,
						62,
						18
					],
					"varname": "cv8_btn",
					"id": "obj-517",
					"presentation": 1,
					"presentation_rect": [
						1368,
						315,
						62,
						18
					],
					"hint": "CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend sw 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1395,
						96,
						22
					],
					"id": "obj-518"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chsel 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1420,
						117,
						22
					],
					"id": "obj-519"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "cvopen 8",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1445,
						70,
						22
					],
					"id": "obj-520"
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
					"id": "obj-521",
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
					"id": "obj-522",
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
					"id": "obj-523"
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
					"id": "obj-524",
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
					"id": "obj-525",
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
					"id": "obj-526"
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
					"id": "obj-528",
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
					"id": "obj-529"
				}
			},
			{
				"box": {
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
					"id": "obj-530",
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
					"id": "obj-531"
				}
			},
			{
				"box": {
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
					"id": "obj-532",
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
					"id": "obj-533"
				}
			},
			{
				"box": {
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
					"id": "obj-534",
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
					"id": "obj-535"
				}
			},
			{
				"box": {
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
					"id": "obj-536",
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
					"id": "obj-537"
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
					"id": "obj-538",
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
					"id": "obj-539",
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
					"id": "obj-540",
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
					"id": "obj-541",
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
					"id": "obj-542"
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
					"id": "obj-543"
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
					"id": "obj-544"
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
					"id": "obj-545"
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
					"id": "obj-546",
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
					"id": "obj-547",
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
					"id": "obj-548",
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
					"id": "obj-549",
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
					"id": "obj-550"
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
					"id": "obj-551"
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
					"id": "obj-552"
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
					"id": "obj-553"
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
					"id": "obj-554",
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
					"id": "obj-555"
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
					"id": "obj-556"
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
					"id": "obj-557",
					"presentation": 1,
					"presentation_rect": [
						760,
						413,
						44,
						18
					],
					"hint": "Kit: load a folder of samples as a kit (one sample per slice). You can also drop a file or a folder on the waveform",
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
					"id": "obj-558"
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
					"id": "obj-559"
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
					"id": "obj-560",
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
					"id": "obj-561"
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
					"id": "obj-562"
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
					"id": "obj-563",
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
					"id": "obj-564"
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
					"id": "obj-565"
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
					"id": "obj-566"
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
					"id": "obj-567"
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
					"id": "obj-568"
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
					"id": "obj-569"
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
					"id": "obj-570"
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
					"id": "obj-571"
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
					"id": "obj-572"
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
					"id": "obj-573"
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
					"id": "obj-574"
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
					"id": "obj-575"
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
					"id": "obj-576"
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
					"id": "obj-577"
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
					"id": "obj-578"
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
					"id": "obj-579"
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
					"id": "obj-580"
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
					"id": "obj-581"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Vol (dB) · INT = internal sound · MIDI = internal sound off, notes to MIDI out · CV = Eurorack outputs",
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
					"id": "obj-582",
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
					"id": "obj-583"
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
					"id": "obj-584"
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
					"id": "obj-585"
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
					"id": "obj-586"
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
								"Macro",
								"FM6"
							],
							"parameter_longname": "snd1_engine",
							"parameter_shortname": "snd1_engine",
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
					"id": "obj-587",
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
					"id": "obj-588"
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
					"id": "obj-590",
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
					"id": "obj-592",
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
					"id": "obj-594",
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
					"id": "obj-596",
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
					"id": "obj-598",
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
					"id": "obj-600",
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
					"id": "obj-602",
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
					"id": "obj-604",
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
					"id": "obj-606",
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
					"id": "obj-608",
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
					"id": "obj-610",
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
					"id": "obj-612",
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
					"id": "obj-614",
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
					"id": "obj-616",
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
					"id": "obj-618",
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
					"id": "obj-619"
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
					"id": "obj-620"
				}
			},
			{
				"box": {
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
					"id": "obj-621",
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
					"id": "obj-622"
				}
			},
			{
				"box": {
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
					"id": "obj-623",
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
					"id": "obj-624"
				}
			},
			{
				"box": {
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
					"id": "obj-625",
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
					"id": "obj-626"
				}
			},
			{
				"box": {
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
					"id": "obj-627",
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
					"id": "obj-628"
				}
			},
			{
				"box": {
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
					"id": "obj-629",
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
					"id": "obj-630"
				}
			},
			{
				"box": {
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
					"id": "obj-631",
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
					"id": "obj-632"
				}
			},
			{
				"box": {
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
					"id": "obj-633",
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
					"id": "obj-634"
				}
			},
			{
				"box": {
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
					"id": "obj-635",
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
					"id": "obj-637",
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
					"id": "obj-639",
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
					"id": "obj-641",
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
					"id": "obj-643",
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
					"id": "obj-645",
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
					"id": "obj-647",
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
					"id": "obj-649",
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
					"id": "obj-651",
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
					"id": "obj-653",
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
					"id": "obj-655",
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
					"id": "obj-657",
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
					"id": "obj-659",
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
					"id": "obj-661",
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
					"id": "obj-663",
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
					"id": "obj-665",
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
					"id": "obj-667",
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
					"id": "obj-669",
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
					"id": "obj-671",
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
					"id": "obj-673",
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
					"id": "obj-675",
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
					"id": "obj-677",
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
					"id": "obj-679",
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
					"id": "obj-681",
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
					"id": "obj-683",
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
					"id": "obj-685",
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
					"id": "obj-686"
				}
			},
			{
				"box": {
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
					"id": "obj-687",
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
					"id": "obj-688"
				}
			},
			{
				"box": {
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
					"id": "obj-689",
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
					"id": "obj-690"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_1",
							"parameter_shortname": "Algo",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 28,
							"parameter_unitstyle": 0,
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
					"id": "obj-691",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm 1-28 (PreenFM2 routing): 1-2 three operators, 3-6 four, 7-28 six; low numbers = deep stacks, 27 = additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1087,
						117,
						22
					],
					"id": "obj-692"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_2",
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
					"id": "obj-693",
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
					"text": "prepend f6_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1087,
						103,
						22
					],
					"id": "obj-694"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_3",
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
					"id": "obj-695",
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
					"text": "prepend f6_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1087,
						103,
						22
					],
					"id": "obj-696"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_4",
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
					"id": "obj-697",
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
					"text": "prepend f6_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1087,
						103,
						22
					],
					"id": "obj-698"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_5",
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
					"id": "obj-699",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1087,
						103,
						22
					],
					"id": "obj-700"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_6",
							"parameter_shortname": "Ratio 5",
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
					"id": "obj-701",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 5"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1087,
						103,
						22
					],
					"id": "obj-702"
				}
			},
			{
				"box": {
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
						1035,
						44,
						48
					],
					"varname": "snd1_4_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_7",
							"parameter_shortname": "Ratio 6",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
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
					"id": "obj-703",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 6"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1087,
						103,
						22
					],
					"id": "obj-704"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_8",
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
					"id": "obj-705",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Modulation index (brightness) of all modulators"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1147,
						124,
						22
					],
					"id": "obj-706"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_9",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 20000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								600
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
					"id": "obj-707",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms): long = static timbre"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1147,
						117,
						22
					],
					"id": "obj-708"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_10",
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
					"id": "obj-709",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Feedback of the top operator (3, 4 or 6, by algorithm)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1147,
						103,
						22
					],
					"id": "obj-710"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_11",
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
					"id": "obj-711",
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
					"text": "prepend f6_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1147,
						110,
						22
					],
					"id": "obj-712"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_12",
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
					"id": "obj-713",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1147,
						110,
						22
					],
					"id": "obj-714"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_13",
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
					"id": "obj-715",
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
					"text": "prepend f6_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1147,
						110,
						22
					],
					"id": "obj-716"
				}
			},
			{
				"box": {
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
						1095,
						44,
						48
					],
					"varname": "snd1_4_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd1_4_14",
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
					"id": "obj-717",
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
					"text": "prepend f6_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1147,
						110,
						22
					],
					"id": "obj-718"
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
						1205,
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
								"Macro",
								"FM6"
							],
							"parameter_longname": "snd2_engine",
							"parameter_shortname": "snd2_engine",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							]
						}
					},
					"id": "obj-719",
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
						1230,
						110,
						22
					],
					"id": "obj-720"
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
						1230,
						124,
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
						1700,
						1260,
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
					"id": "obj-722",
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
						1312,
						124,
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
						1760,
						1260,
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
					"id": "obj-724",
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
						1312,
						131,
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
						1820,
						1260,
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
					"id": "obj-726",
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
						1312,
						110,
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
						1880,
						1260,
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
					"id": "obj-728",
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
						1312,
						124,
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
						1940,
						1260,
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
					"id": "obj-730",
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
						1312,
						110,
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
						2000,
						1260,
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
					"id": "obj-732",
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
						1312,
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
						2060,
						1260,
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
					"id": "obj-734",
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
						1312,
						117,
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
						1700,
						1320,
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
					"id": "obj-736",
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
						1372,
						117,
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
						1760,
						1320,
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
					"id": "obj-738",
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
						1372,
						124,
						22
					],
					"id": "obj-739"
				}
			},
			{
				"box": {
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
					"id": "obj-740",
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
						1372,
						124,
						22
					],
					"id": "obj-741"
				}
			},
			{
				"box": {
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
					"id": "obj-742",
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
						1372,
						110,
						22
					],
					"id": "obj-743"
				}
			},
			{
				"box": {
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
					"id": "obj-744",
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
						1372,
						110,
						22
					],
					"id": "obj-745"
				}
			},
			{
				"box": {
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
					"id": "obj-746",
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
						1372,
						110,
						22
					],
					"id": "obj-747"
				}
			},
			{
				"box": {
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
					"id": "obj-748",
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
						1372,
						110,
						22
					],
					"id": "obj-749"
				}
			},
			{
				"box": {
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
					"id": "obj-750",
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
						1462,
						117,
						22
					],
					"id": "obj-751"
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
						1440,
						40,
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
						1760,
						1410,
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
					"id": "obj-753",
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
						1462,
						103,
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
						1820,
						1410,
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
					"id": "obj-755",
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
						1462,
						103,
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
						1880,
						1410,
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
					"id": "obj-757",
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
						1462,
						103,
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
						1940,
						1410,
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
					"id": "obj-759",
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
						1462,
						103,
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
						2000,
						1410,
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
					"id": "obj-761",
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
						1462,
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
						2060,
						1410,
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
					"id": "obj-763",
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
						1462,
						117,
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
						1700,
						1470,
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
					"id": "obj-765",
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
						1522,
						117,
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
						1760,
						1470,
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
					"id": "obj-767",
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
						1522,
						103,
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
						1820,
						1470,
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
					"id": "obj-769",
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
						1522,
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
						1880,
						1470,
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
					"id": "obj-771",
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
						1522,
						110,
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
						1940,
						1470,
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
					"id": "obj-773",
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
						1522,
						110,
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
						2000,
						1470,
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
					"id": "obj-775",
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
						1522,
						110,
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
						2060,
						1470,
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
					"id": "obj-777",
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
						1522,
						110,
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
						1700,
						1560,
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
					"id": "obj-779",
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
						1612,
						131,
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
						1760,
						1560,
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
					"id": "obj-781",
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
						1612,
						124,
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
						1820,
						1560,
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
					"id": "obj-783",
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
						1612,
						117,
						22
					],
					"id": "obj-784"
				}
			},
			{
				"box": {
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
					"id": "obj-785",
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
						1612,
						117,
						22
					],
					"id": "obj-786"
				}
			},
			{
				"box": {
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
					"id": "obj-787",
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
						1612,
						110,
						22
					],
					"id": "obj-788"
				}
			},
			{
				"box": {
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
					"id": "obj-789",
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
						1612,
						131,
						22
					],
					"id": "obj-790"
				}
			},
			{
				"box": {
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
					"id": "obj-791",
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
						1612,
						124,
						22
					],
					"id": "obj-792"
				}
			},
			{
				"box": {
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
					"id": "obj-793",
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
						1672,
						110,
						22
					],
					"id": "obj-794"
				}
			},
			{
				"box": {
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
					"id": "obj-795",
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
						1672,
						110,
						22
					],
					"id": "obj-796"
				}
			},
			{
				"box": {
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
					"id": "obj-797",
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
						1672,
						110,
						22
					],
					"id": "obj-798"
				}
			},
			{
				"box": {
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
					"id": "obj-799",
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
						1672,
						110,
						22
					],
					"id": "obj-800"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-801",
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
						1762,
						124,
						22
					],
					"id": "obj-802"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-803",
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
						1762,
						131,
						22
					],
					"id": "obj-804"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-805",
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
						1762,
						117,
						22
					],
					"id": "obj-806"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-807",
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
						1762,
						124,
						22
					],
					"id": "obj-808"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-809",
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
						1762,
						110,
						22
					],
					"id": "obj-810"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-811",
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
						1762,
						117,
						22
					],
					"id": "obj-812"
				}
			},
			{
				"box": {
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
						1710,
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
					"id": "obj-813",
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
						1762,
						124,
						22
					],
					"id": "obj-814"
				}
			},
			{
				"box": {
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
						1770,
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
					"id": "obj-815",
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
						1822,
						110,
						22
					],
					"id": "obj-816"
				}
			},
			{
				"box": {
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
						1770,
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
					"id": "obj-817",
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
						1822,
						110,
						22
					],
					"id": "obj-818"
				}
			},
			{
				"box": {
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
						1770,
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
					"id": "obj-819",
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
						1822,
						110,
						22
					],
					"id": "obj-820"
				}
			},
			{
				"box": {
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
						1770,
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
					"id": "obj-821",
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
						1822,
						110,
						22
					],
					"id": "obj-822"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_1",
							"parameter_shortname": "Algo",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 28,
							"parameter_unitstyle": 0,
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
					"id": "obj-823",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm 1-28 (PreenFM2 routing): 1-2 three operators, 3-6 four, 7-28 six; low numbers = deep stacks, 27 = additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1912,
						117,
						22
					],
					"id": "obj-824"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_2",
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
					"id": "obj-825",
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
					"text": "prepend f6_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1912,
						103,
						22
					],
					"id": "obj-826"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_3",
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
					"id": "obj-827",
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
					"text": "prepend f6_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1912,
						103,
						22
					],
					"id": "obj-828"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_4",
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
					"id": "obj-829",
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
					"text": "prepend f6_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1912,
						103,
						22
					],
					"id": "obj-830"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_5",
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
					"id": "obj-831",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1912,
						103,
						22
					],
					"id": "obj-832"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_6",
							"parameter_shortname": "Ratio 5",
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
					"id": "obj-833",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 5"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1912,
						103,
						22
					],
					"id": "obj-834"
				}
			},
			{
				"box": {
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
						1860,
						44,
						48
					],
					"varname": "snd2_4_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_7",
							"parameter_shortname": "Ratio 6",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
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
					"id": "obj-835",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 6"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1912,
						103,
						22
					],
					"id": "obj-836"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_8",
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
					"id": "obj-837",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Modulation index (brightness) of all modulators"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						1972,
						124,
						22
					],
					"id": "obj-838"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_9",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 20000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								600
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
					"id": "obj-839",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms): long = static timbre"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						1972,
						117,
						22
					],
					"id": "obj-840"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_10",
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
					"id": "obj-841",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Feedback of the top operator (3, 4 or 6, by algorithm)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						1972,
						103,
						22
					],
					"id": "obj-842"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_11",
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
					"id": "obj-843",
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
					"text": "prepend f6_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						1972,
						110,
						22
					],
					"id": "obj-844"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_12",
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
					"id": "obj-845",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						1972,
						110,
						22
					],
					"id": "obj-846"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_13",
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
					"id": "obj-847",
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
					"text": "prepend f6_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						1972,
						110,
						22
					],
					"id": "obj-848"
				}
			},
			{
				"box": {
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
						1920,
						44,
						48
					],
					"varname": "snd2_4_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd2_4_14",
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
					"id": "obj-849",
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
					"text": "prepend f6_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						1972,
						110,
						22
					],
					"id": "obj-850"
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
						2030,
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
								"Macro",
								"FM6"
							],
							"parameter_longname": "snd3_engine",
							"parameter_shortname": "snd3_engine",
							"parameter_type": 2,
							"parameter_mmax": 4,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								2
							]
						}
					},
					"id": "obj-851",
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
						2055,
						110,
						22
					],
					"id": "obj-852"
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
						2055,
						124,
						22
					],
					"id": "obj-853"
				}
			},
			{
				"box": {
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
					"id": "obj-854",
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
						2137,
						124,
						22
					],
					"id": "obj-855"
				}
			},
			{
				"box": {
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
					"id": "obj-856",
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
						2137,
						131,
						22
					],
					"id": "obj-857"
				}
			},
			{
				"box": {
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
					"id": "obj-858",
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
						2137,
						110,
						22
					],
					"id": "obj-859"
				}
			},
			{
				"box": {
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
					"id": "obj-860",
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
						2137,
						124,
						22
					],
					"id": "obj-861"
				}
			},
			{
				"box": {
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
					"id": "obj-862",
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
						2137,
						110,
						22
					],
					"id": "obj-863"
				}
			},
			{
				"box": {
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
					"id": "obj-864",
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
						2137,
						117,
						22
					],
					"id": "obj-865"
				}
			},
			{
				"box": {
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
					"id": "obj-866",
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
						2137,
						117,
						22
					],
					"id": "obj-867"
				}
			},
			{
				"box": {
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
					"id": "obj-868",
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
						2197,
						117,
						22
					],
					"id": "obj-869"
				}
			},
			{
				"box": {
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
					"id": "obj-870",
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
						2197,
						124,
						22
					],
					"id": "obj-871"
				}
			},
			{
				"box": {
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
					"id": "obj-872",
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
						2197,
						124,
						22
					],
					"id": "obj-873"
				}
			},
			{
				"box": {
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
					"id": "obj-874",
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
						2197,
						110,
						22
					],
					"id": "obj-875"
				}
			},
			{
				"box": {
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
						2145,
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
					"id": "obj-876",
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
						2197,
						110,
						22
					],
					"id": "obj-877"
				}
			},
			{
				"box": {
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
						2145,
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
					"id": "obj-878",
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
						2197,
						110,
						22
					],
					"id": "obj-879"
				}
			},
			{
				"box": {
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
						2145,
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
					"id": "obj-880",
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
						2197,
						110,
						22
					],
					"id": "obj-881"
				}
			},
			{
				"box": {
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
					"id": "obj-882",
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
						2287,
						117,
						22
					],
					"id": "obj-883"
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
						2265,
						40,
						22
					],
					"id": "obj-884"
				}
			},
			{
				"box": {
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
					"id": "obj-885",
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
						2287,
						103,
						22
					],
					"id": "obj-886"
				}
			},
			{
				"box": {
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
					"id": "obj-887",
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
						2287,
						103,
						22
					],
					"id": "obj-888"
				}
			},
			{
				"box": {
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
					"id": "obj-889",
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
						2287,
						103,
						22
					],
					"id": "obj-890"
				}
			},
			{
				"box": {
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
					"id": "obj-891",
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
						2287,
						103,
						22
					],
					"id": "obj-892"
				}
			},
			{
				"box": {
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
					"id": "obj-893",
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
						2287,
						124,
						22
					],
					"id": "obj-894"
				}
			},
			{
				"box": {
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
					"id": "obj-895",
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
						2287,
						117,
						22
					],
					"id": "obj-896"
				}
			},
			{
				"box": {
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
					"id": "obj-897",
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
						2347,
						117,
						22
					],
					"id": "obj-898"
				}
			},
			{
				"box": {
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
					"id": "obj-899",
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
						2347,
						103,
						22
					],
					"id": "obj-900"
				}
			},
			{
				"box": {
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
					"id": "obj-901",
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
						2347,
						124,
						22
					],
					"id": "obj-902"
				}
			},
			{
				"box": {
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
					"id": "obj-903",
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
						2347,
						110,
						22
					],
					"id": "obj-904"
				}
			},
			{
				"box": {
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
						2295,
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
					"id": "obj-905",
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
						2347,
						110,
						22
					],
					"id": "obj-906"
				}
			},
			{
				"box": {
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
						2295,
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
					"id": "obj-907",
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
						2347,
						110,
						22
					],
					"id": "obj-908"
				}
			},
			{
				"box": {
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
						2295,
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
					"id": "obj-909",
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
						2347,
						110,
						22
					],
					"id": "obj-910"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-911",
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
						2437,
						131,
						22
					],
					"id": "obj-912"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-913",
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
						2437,
						124,
						22
					],
					"id": "obj-914"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-915",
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
						2437,
						117,
						22
					],
					"id": "obj-916"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-917",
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
						2437,
						117,
						22
					],
					"id": "obj-918"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-919",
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
						2437,
						110,
						22
					],
					"id": "obj-920"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-921",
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
						2437,
						131,
						22
					],
					"id": "obj-922"
				}
			},
			{
				"box": {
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
						2385,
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
					"id": "obj-923",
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
						2437,
						124,
						22
					],
					"id": "obj-924"
				}
			},
			{
				"box": {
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
						2445,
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
					"id": "obj-925",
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
						2497,
						110,
						22
					],
					"id": "obj-926"
				}
			},
			{
				"box": {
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
						2445,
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
					"id": "obj-927",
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
						2497,
						110,
						22
					],
					"id": "obj-928"
				}
			},
			{
				"box": {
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
						2445,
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
					"id": "obj-929",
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
						2497,
						110,
						22
					],
					"id": "obj-930"
				}
			},
			{
				"box": {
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
						2445,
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
					"id": "obj-931",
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
						2497,
						110,
						22
					],
					"id": "obj-932"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-933",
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
						2587,
						124,
						22
					],
					"id": "obj-934"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-935",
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
						2587,
						131,
						22
					],
					"id": "obj-936"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-937",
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
						2587,
						117,
						22
					],
					"id": "obj-938"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-939",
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
						2587,
						124,
						22
					],
					"id": "obj-940"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-941",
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
						2587,
						110,
						22
					],
					"id": "obj-942"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-943",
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
						2587,
						117,
						22
					],
					"id": "obj-944"
				}
			},
			{
				"box": {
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
						2535,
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
					"id": "obj-945",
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
						2587,
						124,
						22
					],
					"id": "obj-946"
				}
			},
			{
				"box": {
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
						2595,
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
					"id": "obj-947",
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
						2647,
						110,
						22
					],
					"id": "obj-948"
				}
			},
			{
				"box": {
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
						2595,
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
					"id": "obj-949",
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
						2647,
						110,
						22
					],
					"id": "obj-950"
				}
			},
			{
				"box": {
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
						2595,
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
					"id": "obj-951",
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
						2647,
						110,
						22
					],
					"id": "obj-952"
				}
			},
			{
				"box": {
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
						2595,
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
					"id": "obj-953",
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
						2647,
						110,
						22
					],
					"id": "obj-954"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_1",
							"parameter_shortname": "Algo",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 28,
							"parameter_unitstyle": 0,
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
					"id": "obj-955",
					"presentation": 1,
					"presentation_rect": [
						478,
						418,
						44,
						48
					],
					"hint": "Algorithm 1-28 (PreenFM2 routing): 1-2 three operators, 3-6 four, 7-28 six; low numbers = deep stacks, 27 = additive"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_algo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2737,
						117,
						22
					],
					"id": "obj-956"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_2",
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
					"id": "obj-957",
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
					"text": "prepend f6_r1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2737,
						103,
						22
					],
					"id": "obj-958"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_3",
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
					"id": "obj-959",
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
					"text": "prepend f6_r2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2737,
						103,
						22
					],
					"id": "obj-960"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_4",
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
					"id": "obj-961",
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
					"text": "prepend f6_r3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2737,
						103,
						22
					],
					"id": "obj-962"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_5",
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
					"id": "obj-963",
					"presentation": 1,
					"presentation_rect": [
						726,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2737,
						103,
						22
					],
					"id": "obj-964"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_6",
							"parameter_shortname": "Ratio 5",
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
					"id": "obj-965",
					"presentation": 1,
					"presentation_rect": [
						788,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 5"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2737,
						103,
						22
					],
					"id": "obj-966"
				}
			},
			{
				"box": {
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
						2685,
						44,
						48
					],
					"varname": "snd3_4_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_7",
							"parameter_shortname": "Ratio 6",
							"parameter_type": 0,
							"parameter_mmin": 0.25,
							"parameter_mmax": 16,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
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
					"id": "obj-967",
					"presentation": 1,
					"presentation_rect": [
						850,
						418,
						44,
						48
					],
					"hint": "Frequency ratio of operator 6"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_r6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2737,
						103,
						22
					],
					"id": "obj-968"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_8",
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
					"id": "obj-969",
					"presentation": 1,
					"presentation_rect": [
						478,
						476,
						44,
						48
					],
					"hint": "Modulation index (brightness) of all modulators"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_index",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						2797,
						124,
						22
					],
					"id": "obj-970"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_9",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_9",
							"parameter_shortname": "I.Decay",
							"parameter_type": 0,
							"parameter_mmin": 5,
							"parameter_mmax": 20000,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								600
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
					"id": "obj-971",
					"presentation": 1,
					"presentation_rect": [
						540,
						476,
						44,
						48
					],
					"hint": "Decay of the index envelope (ms): long = static timbre"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_idec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1760,
						2797,
						117,
						22
					],
					"id": "obj-972"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_10",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_10",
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
					"id": "obj-973",
					"presentation": 1,
					"presentation_rect": [
						602,
						476,
						44,
						48
					],
					"hint": "Feedback of the top operator (3, 4 or 6, by algorithm)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_fb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1820,
						2797,
						103,
						22
					],
					"id": "obj-974"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_11",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_11",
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
					"id": "obj-975",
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
					"text": "prepend f6_att",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						2797,
						110,
						22
					],
					"id": "obj-976"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_12",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_12",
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
					"id": "obj-977",
					"presentation": 1,
					"presentation_rect": [
						726,
						476,
						44,
						48
					],
					"hint": "Amp envelope decay (ms)"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f6_dec",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1940,
						2797,
						110,
						22
					],
					"id": "obj-978"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_13",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_13",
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
					"id": "obj-979",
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
					"text": "prepend f6_sus",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						2797,
						110,
						22
					],
					"id": "obj-980"
				}
			},
			{
				"box": {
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
						2745,
						44,
						48
					],
					"varname": "snd3_4_14",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "snd3_4_14",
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
					"id": "obj-981",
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
					"text": "prepend f6_rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						2797,
						110,
						22
					],
					"id": "obj-982"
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
						2855,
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
					"id": "obj-983",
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
						2880,
						110,
						22
					],
					"id": "obj-984"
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
						2880,
						124,
						22
					],
					"id": "obj-985"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-986",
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
						2962,
						117,
						22
					],
					"id": "obj-987"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-988",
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
						2962,
						124,
						22
					],
					"id": "obj-989"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-990",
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
						2962,
						124,
						22
					],
					"id": "obj-991"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-992",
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
						2962,
						124,
						22
					],
					"id": "obj-993"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-994",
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
						2962,
						124,
						22
					],
					"id": "obj-995"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-996",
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
						2962,
						117,
						22
					],
					"id": "obj-997"
				}
			},
			{
				"box": {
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
						2910,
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
					"id": "obj-998",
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
						2962,
						124,
						22
					],
					"id": "obj-999"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1000",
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
						3052,
						117,
						22
					],
					"id": "obj-1001"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1002",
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
						3052,
						124,
						22
					],
					"id": "obj-1003"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1004",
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
						3052,
						124,
						22
					],
					"id": "obj-1005"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1006",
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
						3052,
						124,
						22
					],
					"id": "obj-1007"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1008",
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
						3052,
						124,
						22
					],
					"id": "obj-1009"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1010",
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
						3052,
						117,
						22
					],
					"id": "obj-1011"
				}
			},
			{
				"box": {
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
						3000,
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
					"id": "obj-1012",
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
						3052,
						124,
						22
					],
					"id": "obj-1013"
				}
			},
			{
				"box": {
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
						3060,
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
					"id": "obj-1014",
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
						3112,
						117,
						22
					],
					"id": "obj-1015"
				}
			},
			{
				"box": {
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
						3060,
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
					"id": "obj-1016",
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
						3112,
						124,
						22
					],
					"id": "obj-1017"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1018",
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
						3202,
						117,
						22
					],
					"id": "obj-1019"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1020",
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
						3202,
						124,
						22
					],
					"id": "obj-1021"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1022",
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
						3202,
						124,
						22
					],
					"id": "obj-1023"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1024",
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
						3202,
						124,
						22
					],
					"id": "obj-1025"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1026",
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
						3202,
						117,
						22
					],
					"id": "obj-1027"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1028",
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
						3202,
						124,
						22
					],
					"id": "obj-1029"
				}
			},
			{
				"box": {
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
						3150,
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
					"id": "obj-1030",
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
						3202,
						124,
						22
					],
					"id": "obj-1031"
				}
			},
			{
				"box": {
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
						3210,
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
					"id": "obj-1032",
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
						3262,
						103,
						22
					],
					"id": "obj-1033"
				}
			},
			{
				"box": {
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
						3210,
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
					"id": "obj-1034",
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
						3262,
						124,
						22
					],
					"id": "obj-1035"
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
						3320,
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
					"id": "obj-1036",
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
						3345,
						110,
						22
					],
					"id": "obj-1037"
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
						3345,
						124,
						22
					],
					"id": "obj-1038"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1039",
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
						3427,
						117,
						22
					],
					"id": "obj-1040"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1041",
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
						3427,
						124,
						22
					],
					"id": "obj-1042"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1043",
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
						3427,
						117,
						22
					],
					"id": "obj-1044"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1045",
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
						3427,
						117,
						22
					],
					"id": "obj-1046"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1047",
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
						3427,
						110,
						22
					],
					"id": "obj-1048"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1049",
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
						3427,
						124,
						22
					],
					"id": "obj-1050"
				}
			},
			{
				"box": {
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
						3375,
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
					"id": "obj-1051",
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
						3427,
						117,
						22
					],
					"id": "obj-1052"
				}
			},
			{
				"box": {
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
						3435,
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
					"id": "obj-1053",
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
						3487,
						124,
						22
					],
					"id": "obj-1054"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1055",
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
						3577,
						117,
						22
					],
					"id": "obj-1056"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1057",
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
						3577,
						117,
						22
					],
					"id": "obj-1058"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1059",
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
						3577,
						124,
						22
					],
					"id": "obj-1060"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1061",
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
						3577,
						124,
						22
					],
					"id": "obj-1062"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1063",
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
						3577,
						117,
						22
					],
					"id": "obj-1064"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1065",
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
						3577,
						124,
						22
					],
					"id": "obj-1066"
				}
			},
			{
				"box": {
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
						3525,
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
					"id": "obj-1067",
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
						3577,
						103,
						22
					],
					"id": "obj-1068"
				}
			},
			{
				"box": {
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
						3585,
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
					"id": "obj-1069",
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
						3637,
						110,
						22
					],
					"id": "obj-1070"
				}
			},
			{
				"box": {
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
						3585,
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
					"id": "obj-1071",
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
						3637,
						117,
						22
					],
					"id": "obj-1072"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1073",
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
						3727,
						117,
						22
					],
					"id": "obj-1074"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1075",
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
						3727,
						96,
						22
					],
					"id": "obj-1076"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1077",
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
						3727,
						131,
						22
					],
					"id": "obj-1078"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1079",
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
						3727,
						131,
						22
					],
					"id": "obj-1080"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1081",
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
						3727,
						117,
						22
					],
					"id": "obj-1082"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1083",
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
						3727,
						124,
						22
					],
					"id": "obj-1084"
				}
			},
			{
				"box": {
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
						3675,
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
					"id": "obj-1085",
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
						3727,
						110,
						22
					],
					"id": "obj-1086"
				}
			},
			{
				"box": {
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
						3735,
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
					"id": "obj-1087",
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
						3787,
						124,
						22
					],
					"id": "obj-1088"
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
						3845,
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
					"id": "obj-1089",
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
						3870,
						110,
						22
					],
					"id": "obj-1090"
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
						3870,
						124,
						22
					],
					"id": "obj-1091"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1092",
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
						3952,
						117,
						22
					],
					"id": "obj-1093"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1094",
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
						3952,
						124,
						22
					],
					"id": "obj-1095"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1096",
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
						3952,
						117,
						22
					],
					"id": "obj-1097"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1098",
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
						3952,
						124,
						22
					],
					"id": "obj-1099"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1100",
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
						3952,
						131,
						22
					],
					"id": "obj-1101"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1102",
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
						3952,
						110,
						22
					],
					"id": "obj-1103"
				}
			},
			{
				"box": {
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
						3900,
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
					"id": "obj-1104",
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
						3952,
						124,
						22
					],
					"id": "obj-1105"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1106",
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
						4042,
						117,
						22
					],
					"id": "obj-1107"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1108",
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
						4042,
						96,
						22
					],
					"id": "obj-1109"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1110",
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
						4042,
						124,
						22
					],
					"id": "obj-1111"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1112",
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
						4042,
						103,
						22
					],
					"id": "obj-1113"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1114",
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
						4042,
						110,
						22
					],
					"id": "obj-1115"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1116",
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
						4042,
						124,
						22
					],
					"id": "obj-1117"
				}
			},
			{
				"box": {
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
						3990,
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
					"id": "obj-1118",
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
						4042,
						124,
						22
					],
					"id": "obj-1119"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1120",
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
						4132,
						117,
						22
					],
					"id": "obj-1121"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1122",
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
						4132,
						124,
						22
					],
					"id": "obj-1123"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1124",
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
						4132,
						124,
						22
					],
					"id": "obj-1125"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1126",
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
						4132,
						103,
						22
					],
					"id": "obj-1127"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1128",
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
						4132,
						124,
						22
					],
					"id": "obj-1129"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1130",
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
						4132,
						103,
						22
					],
					"id": "obj-1131"
				}
			},
			{
				"box": {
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
						4080,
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
					"id": "obj-1132",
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
						4132,
						110,
						22
					],
					"id": "obj-1133"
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
						1200,
						240,
						159,
						22
					],
					"id": "obj-1134"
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
					"id": "obj-1135",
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
					"id": "obj-1136"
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
					"id": "obj-1137"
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
					"id": "obj-1138"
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
					"id": "obj-1139"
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
					"id": "obj-1140"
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
					"id": "obj-1141"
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
					"id": "obj-1142"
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
					"id": "obj-1143"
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
					"id": "obj-1144",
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
					"id": "obj-1145"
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
					"id": "obj-1146"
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
					"id": "obj-1147"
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
					"id": "obj-1148"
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
						"obj-18",
						1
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
						"obj-20",
						0
					],
					"destination": [
						"obj-19",
						1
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
						"obj-20",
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
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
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
						"obj-19",
						3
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
						"obj-19",
						4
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
						"obj-23",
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
						"obj-24",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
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
						"obj-27",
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
						"obj-30",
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
						"obj-29",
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
						"obj-34",
						2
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
						"obj-34",
						1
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
						"obj-33",
						1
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
						"obj-36",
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
						"obj-29",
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
						"obj-27",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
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
						"obj-46",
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
						"obj-46",
						0
					],
					"destination": [
						"obj-34",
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
						"obj-48",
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
						"obj-48",
						1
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
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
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
						"obj-48",
						2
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
						"obj-48",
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
						"obj-48",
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
						"obj-51",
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
						"obj-57",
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
						"obj-57",
						1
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
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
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
						"obj-56",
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
						2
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
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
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
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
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
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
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
						"obj-74",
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
						"obj-57",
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
						"obj-76",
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
						"obj-83",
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
						"obj-17",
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
						"obj-84",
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
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						1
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
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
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
						"obj-88",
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
						"obj-108",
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
						"obj-17",
						1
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
						"obj-112",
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
						"obj-89",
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
						"obj-116",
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
						"obj-134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-134",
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
						"obj-90",
						1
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
						"obj-135",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						2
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						3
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
						"obj-137",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						4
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						5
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
						"obj-139",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						6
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						7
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						8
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						9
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
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-143",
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
						"obj-90",
						10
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
						"obj-144",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						11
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						12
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
						"obj-117",
						0
					],
					"destination": [
						"obj-146",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						13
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						14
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
						"obj-148",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						15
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						16
					],
					"destination": [
						"obj-126",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						17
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						18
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
						"obj-152",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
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
						"obj-90",
						19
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
						"obj-121",
						0
					],
					"destination": [
						"obj-153",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						20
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						21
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
						"obj-155",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						22
					],
					"destination": [
						"obj-130",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						23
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
						"obj-157",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						24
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						25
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						26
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						27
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
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-161",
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
						"obj-90",
						28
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
						"obj-162",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						29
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						30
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
						"obj-164",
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
						"obj-165",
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
						"obj-168",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-166",
						1
					],
					"destination": [
						"obj-168",
						1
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-171",
						1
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
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						1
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
						"obj-8",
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
						"obj-184",
						0
					],
					"destination": [
						"obj-175",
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
						"obj-185",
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
						"obj-185",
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
						"obj-186",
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
						"obj-175",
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
						"obj-175",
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
						"obj-175",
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
						"obj-175",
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
						"obj-190",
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
						"obj-175",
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
						"obj-175",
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
						"obj-175",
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
						"obj-175",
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
						"obj-166",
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
						"obj-166",
						1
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
						"obj-192",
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
						"obj-192",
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
						"obj-195",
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
						"obj-19",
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
						"obj-197",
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
						"obj-192",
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
						"obj-19",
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
						"obj-192",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						1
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
						1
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
						"obj-8",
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
						"obj-211",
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
						"obj-221",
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
						"obj-221",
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
						"obj-211",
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
						"obj-211",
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
						"obj-211",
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
						"obj-211",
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
						"obj-211",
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
						"obj-227",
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
						"obj-211",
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
						"obj-211",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						1
					],
					"destination": [
						"obj-228",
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
						"obj-170",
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
						"obj-230",
						0
					],
					"destination": [
						"obj-228",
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
						"obj-19",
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
						"obj-228",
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
						"obj-234",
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
						"obj-19",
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
						"obj-228",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						2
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
						1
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
						"obj-8",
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
						"obj-247",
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
						"obj-257",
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
						"obj-257",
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
						"obj-250",
						0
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
						"obj-259",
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
						"obj-251",
						0
					],
					"destination": [
						"obj-260",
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
						"obj-247",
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
						"obj-261",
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
						"obj-253",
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
						"obj-247",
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
						"obj-247",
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
						"obj-247",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						2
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
						"obj-246",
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
						"obj-264",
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
						"obj-267",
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
						"obj-19",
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
						"obj-269",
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
						"obj-268",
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
						"obj-19",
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
						"obj-264",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						3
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
						1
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
						"obj-8",
						0
					],
					"destination": [
						"obj-292",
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
						"obj-283",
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
						"obj-293",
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
						"obj-293",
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
						"obj-294",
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
						"obj-283",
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
						"obj-283",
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
						"obj-283",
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
						"obj-283",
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
						"obj-298",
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
						"obj-283",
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
						"obj-283",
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
						"obj-283",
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
						"obj-283",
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
						"obj-282",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						3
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
						"obj-282",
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
						"obj-301",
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
						"obj-302",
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
						"obj-301",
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
						"obj-19",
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
						"obj-300",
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
						"obj-19",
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
						"obj-300",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						4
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
						1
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
						"obj-8",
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
						"obj-319",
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
						"obj-329",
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
						"obj-329",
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
						"obj-319",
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
						"obj-331",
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
						"obj-319",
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
						"obj-319",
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
						"obj-333",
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
						"obj-319",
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
						"obj-319",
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
						"obj-335",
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
						"obj-319",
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
						"obj-319",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						4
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
						"obj-318",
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
						"obj-336",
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
						"obj-339",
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
						"obj-19",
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
						"obj-341",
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
						"obj-336",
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
						"obj-19",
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
						"obj-336",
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
						"obj-345",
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
						"obj-19",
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
						"obj-349",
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
						"obj-19",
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
						"obj-19",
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
						"obj-351",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						5
					],
					"destination": [
						"obj-353",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-353",
						1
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
						"obj-8",
						0
					],
					"destination": [
						"obj-364",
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
						"obj-355",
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
						"obj-365",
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
						"obj-365",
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
						"obj-366",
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
						"obj-355",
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
						"obj-355",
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
						"obj-368",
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
						"obj-355",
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
						"obj-355",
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
						"obj-370",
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
						"obj-355",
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
						"obj-355",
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
						"obj-352",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						5
					],
					"destination": [
						"obj-372",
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
						"obj-170",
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
						"obj-374",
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
						"obj-372",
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
						"obj-19",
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
						"obj-372",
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
						"obj-378",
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
						"obj-19",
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
						"obj-380",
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
						"obj-372",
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
						"obj-19",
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
						"obj-19",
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
						"obj-386",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						6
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
						1
					],
					"destination": [
						"obj-388",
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
						"obj-400",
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
						"obj-391",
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
						"obj-401",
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
						"obj-401",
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
						"obj-402",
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
						"obj-391",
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
						"obj-391",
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
						"obj-404",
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
						"obj-391",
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
						"obj-391",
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
						"obj-406",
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
						"obj-391",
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
						"obj-391",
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
						"obj-391",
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
						"obj-390",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						6
					],
					"destination": [
						"obj-408",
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
						"obj-170",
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
						"obj-410",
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
						"obj-408",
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
						"obj-19",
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
						"obj-408",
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
						"obj-414",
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
						"obj-19",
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
						"obj-416",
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
						"obj-408",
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
						"obj-19",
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
						"obj-19",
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
						"obj-422",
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
						"obj-19",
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
						"obj-19",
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
						"obj-388",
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
						"obj-426",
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
						"obj-388",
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
						"obj-429",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-428",
						1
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
						"obj-429",
						0
					],
					"destination": [
						"obj-388",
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
						"obj-388",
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
						"obj-388",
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
						"obj-388",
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
						"obj-388",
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
						"obj-388",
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
						"obj-388",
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
						"obj-445",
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
						"obj-388",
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
						"obj-388",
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
						"obj-447",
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
						"obj-388",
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
						"obj-388",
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
						"obj-453",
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
						"obj-388",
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
						"obj-388",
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
						"obj-455",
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
						"obj-388",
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
						"obj-388",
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
						"obj-459",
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
						"obj-462",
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
						"obj-464",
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
						"obj-468",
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
						"obj-469",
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
						"obj-470",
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
						"obj-388",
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
						"obj-388",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-388",
						1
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
						"obj-472",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						1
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
						"obj-472",
						0
					],
					"destination": [
						"obj-474",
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
						"obj-431",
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
						"obj-431",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-472",
						1
					],
					"destination": [
						"obj-476",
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
						"obj-433",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-473",
						1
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
						"obj-433",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-472",
						2
					],
					"destination": [
						"obj-478",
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
						"obj-435",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-473",
						2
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
						"obj-435",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-472",
						3
					],
					"destination": [
						"obj-480",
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
						"obj-437",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-473",
						3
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
						"obj-437",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						2
					],
					"destination": [
						"obj-482",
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
						"obj-443",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						3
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
						"obj-425",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						4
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
						"obj-471",
						5
					],
					"destination": [
						"obj-484",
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
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						7
					],
					"destination": [
						"obj-486",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-486",
						1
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
						"obj-8",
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
						"obj-488",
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
						"obj-498",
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
						"obj-498",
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
						"obj-488",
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
						"obj-500",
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
						"obj-488",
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
						"obj-488",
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
						"obj-502",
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
						"obj-488",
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
						"obj-488",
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
						"obj-504",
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
						"obj-488",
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
						"obj-488",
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
						"obj-488",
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
						"obj-166",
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
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						7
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
						"obj-487",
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
						"obj-505",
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
						"obj-508",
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
						"obj-19",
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
						"obj-510",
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
						"obj-505",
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
						"obj-19",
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
						"obj-505",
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
						"obj-514",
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
						"obj-19",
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
						"obj-518",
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
						"obj-19",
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
						"obj-19",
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
						"obj-520",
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
						"obj-19",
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
						"obj-485",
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
						"obj-485",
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
						"obj-526",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-525",
						1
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
						"obj-526",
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
						"obj-527",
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
						"obj-485",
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
						"obj-485",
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
						"obj-533",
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
						"obj-485",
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
						"obj-535",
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
						"obj-485",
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
						"obj-537",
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
						"obj-485",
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
						"obj-485",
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
						"obj-543",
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
						"obj-485",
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
						"obj-485",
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
						"obj-545",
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
						"obj-485",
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
						"obj-485",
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
						"obj-551",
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
						"obj-485",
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
						"obj-485",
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
						"obj-553",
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
						"obj-485",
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
						"obj-555",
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
						"obj-559",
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
						"obj-561",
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
						"obj-562",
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
						"obj-564",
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
						"obj-556",
						0
					],
					"destination": [
						"obj-566",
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
						"obj-567",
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
						"obj-485",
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
						"obj-485",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-485",
						1
					],
					"destination": [
						"obj-568",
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
						"obj-568",
						1
					],
					"destination": [
						"obj-570",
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
						"obj-528",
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
						"obj-572",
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
						"obj-528",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-569",
						1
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
						"obj-530",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-570",
						1
					],
					"destination": [
						"obj-574",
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
						"obj-530",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-569",
						2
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
						"obj-532",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-570",
						2
					],
					"destination": [
						"obj-576",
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
						"obj-532",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-569",
						3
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
						"obj-534",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-570",
						3
					],
					"destination": [
						"obj-578",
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
						"obj-534",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-568",
						2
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
						"obj-540",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-568",
						3
					],
					"destination": [
						"obj-580",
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
						"obj-522",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-568",
						4
					],
					"destination": [
						"obj-524",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-568",
						5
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
						"obj-583",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-583",
						1
					],
					"destination": [
						"obj-584",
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
						"obj-17",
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
						"obj-586",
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
						"obj-583",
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
						"obj-172",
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
						"obj-588",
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
						"obj-172",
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
						"obj-583",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-620",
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
						"obj-172",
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
						"obj-622",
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
						"obj-172",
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
						"obj-624",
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
						"obj-172",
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
						"obj-626",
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
						"obj-172",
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
						"obj-628",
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
						"obj-172",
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
						"obj-630",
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
						"obj-172",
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
						"obj-632",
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
						"obj-172",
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
						"obj-634",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-172",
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
						"obj-690",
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
						"obj-172",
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
						"obj-692",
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
						"obj-172",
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
						"obj-694",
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
						"obj-172",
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
						"obj-696",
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
						"obj-172",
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
						"obj-698",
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
						"obj-172",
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
						"obj-700",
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
						"obj-172",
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
						"obj-702",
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
						"obj-172",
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
						"obj-704",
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
						"obj-172",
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
						"obj-706",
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
						"obj-172",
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
						"obj-708",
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
						"obj-172",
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
						"obj-710",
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
						"obj-172",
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
						"obj-712",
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
						"obj-172",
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
						"obj-714",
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
						"obj-172",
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
						"obj-716",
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
						"obj-172",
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
						"obj-718",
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
						"obj-172",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-584",
						1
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
						"obj-719",
						0
					],
					"destination": [
						"obj-720",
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
						"obj-208",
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
						"obj-583",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-743",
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
						"obj-208",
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
						"obj-745",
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
						"obj-208",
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
						"obj-747",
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
						"obj-208",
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
						"obj-749",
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
						"obj-208",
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
						"obj-751",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-208",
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
						"obj-788",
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
						"obj-789",
						0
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
						"obj-208",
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
						"obj-792",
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
						"obj-208",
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
						"obj-208",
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
						"obj-796",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-796",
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
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-799",
						0
					],
					"destination": [
						"obj-800",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-800",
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
						"obj-801",
						0
					],
					"destination": [
						"obj-802",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-802",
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
						"obj-803",
						0
					],
					"destination": [
						"obj-804",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-804",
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
						"obj-805",
						0
					],
					"destination": [
						"obj-806",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-806",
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
						"obj-807",
						0
					],
					"destination": [
						"obj-808",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-808",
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
						"obj-809",
						0
					],
					"destination": [
						"obj-810",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-810",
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
						"obj-811",
						0
					],
					"destination": [
						"obj-812",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-812",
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
						"obj-813",
						0
					],
					"destination": [
						"obj-814",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-814",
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
						"obj-815",
						0
					],
					"destination": [
						"obj-816",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-816",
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
						"obj-817",
						0
					],
					"destination": [
						"obj-818",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-818",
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
						"obj-819",
						0
					],
					"destination": [
						"obj-820",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-820",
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
						"obj-821",
						0
					],
					"destination": [
						"obj-822",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-822",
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
						"obj-823",
						0
					],
					"destination": [
						"obj-824",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-824",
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
						"obj-825",
						0
					],
					"destination": [
						"obj-826",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-826",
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
						"obj-827",
						0
					],
					"destination": [
						"obj-828",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-828",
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
						"obj-829",
						0
					],
					"destination": [
						"obj-830",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-830",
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
						"obj-831",
						0
					],
					"destination": [
						"obj-832",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-832",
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
						"obj-833",
						0
					],
					"destination": [
						"obj-834",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-834",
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
						"obj-835",
						0
					],
					"destination": [
						"obj-836",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-836",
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
						"obj-837",
						0
					],
					"destination": [
						"obj-838",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-838",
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
						"obj-839",
						0
					],
					"destination": [
						"obj-840",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-840",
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
						"obj-841",
						0
					],
					"destination": [
						"obj-842",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-842",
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
						"obj-843",
						0
					],
					"destination": [
						"obj-844",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-844",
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
						"obj-845",
						0
					],
					"destination": [
						"obj-846",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-846",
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
						"obj-847",
						0
					],
					"destination": [
						"obj-848",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-848",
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
						"obj-849",
						0
					],
					"destination": [
						"obj-850",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-850",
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
						"obj-584",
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
						"obj-851",
						0
					],
					"destination": [
						"obj-852",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-852",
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
						"obj-851",
						0
					],
					"destination": [
						"obj-853",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-853",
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
						"obj-854",
						0
					],
					"destination": [
						"obj-855",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-855",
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
						"obj-856",
						0
					],
					"destination": [
						"obj-857",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-857",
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
						"obj-858",
						0
					],
					"destination": [
						"obj-859",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-859",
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
						"obj-860",
						0
					],
					"destination": [
						"obj-861",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-861",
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
						"obj-862",
						0
					],
					"destination": [
						"obj-863",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-863",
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
						"obj-864",
						0
					],
					"destination": [
						"obj-865",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-865",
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
						"obj-866",
						0
					],
					"destination": [
						"obj-867",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-867",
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
						"obj-868",
						0
					],
					"destination": [
						"obj-869",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-869",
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
						"obj-870",
						0
					],
					"destination": [
						"obj-871",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-871",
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
						"obj-872",
						0
					],
					"destination": [
						"obj-873",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-873",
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
						"obj-874",
						0
					],
					"destination": [
						"obj-875",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-875",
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
						"obj-876",
						0
					],
					"destination": [
						"obj-877",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-877",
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
						"obj-878",
						0
					],
					"destination": [
						"obj-879",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-879",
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
						"obj-880",
						0
					],
					"destination": [
						"obj-881",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-881",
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
						"obj-882",
						0
					],
					"destination": [
						"obj-884",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-884",
						0
					],
					"destination": [
						"obj-883",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-883",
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
						"obj-885",
						0
					],
					"destination": [
						"obj-886",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-886",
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
						"obj-887",
						0
					],
					"destination": [
						"obj-888",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-888",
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
						"obj-889",
						0
					],
					"destination": [
						"obj-890",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-890",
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
						"obj-891",
						0
					],
					"destination": [
						"obj-892",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-892",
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
						"obj-893",
						0
					],
					"destination": [
						"obj-894",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-894",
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
						"obj-895",
						0
					],
					"destination": [
						"obj-896",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-896",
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
						"obj-897",
						0
					],
					"destination": [
						"obj-898",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-898",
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
						"obj-899",
						0
					],
					"destination": [
						"obj-900",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-900",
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
						"obj-901",
						0
					],
					"destination": [
						"obj-902",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-902",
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
						"obj-903",
						0
					],
					"destination": [
						"obj-904",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-904",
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
						"obj-905",
						0
					],
					"destination": [
						"obj-906",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-906",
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
						"obj-907",
						0
					],
					"destination": [
						"obj-908",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-908",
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
						"obj-909",
						0
					],
					"destination": [
						"obj-910",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-910",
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
						"obj-911",
						0
					],
					"destination": [
						"obj-912",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-912",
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
						"obj-913",
						0
					],
					"destination": [
						"obj-914",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-914",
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
						"obj-915",
						0
					],
					"destination": [
						"obj-916",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-916",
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
						"obj-917",
						0
					],
					"destination": [
						"obj-918",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-918",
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
						"obj-919",
						0
					],
					"destination": [
						"obj-920",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-920",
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
						"obj-921",
						0
					],
					"destination": [
						"obj-922",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-922",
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
						"obj-923",
						0
					],
					"destination": [
						"obj-924",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-924",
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
						"obj-925",
						0
					],
					"destination": [
						"obj-926",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-926",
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
						"obj-927",
						0
					],
					"destination": [
						"obj-928",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-928",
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
						"obj-929",
						0
					],
					"destination": [
						"obj-930",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-930",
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
						"obj-931",
						0
					],
					"destination": [
						"obj-932",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-932",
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
						"obj-933",
						0
					],
					"destination": [
						"obj-934",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-934",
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
						"obj-935",
						0
					],
					"destination": [
						"obj-936",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-936",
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
						"obj-937",
						0
					],
					"destination": [
						"obj-938",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-938",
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
						"obj-939",
						0
					],
					"destination": [
						"obj-940",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-940",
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
						"obj-941",
						0
					],
					"destination": [
						"obj-942",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-942",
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
						"obj-943",
						0
					],
					"destination": [
						"obj-944",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-944",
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
						"obj-945",
						0
					],
					"destination": [
						"obj-946",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-946",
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
						"obj-947",
						0
					],
					"destination": [
						"obj-948",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-948",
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
						"obj-949",
						0
					],
					"destination": [
						"obj-950",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-950",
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
						"obj-951",
						0
					],
					"destination": [
						"obj-952",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-952",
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
						"obj-953",
						0
					],
					"destination": [
						"obj-954",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-954",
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
						"obj-955",
						0
					],
					"destination": [
						"obj-956",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-956",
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
						"obj-957",
						0
					],
					"destination": [
						"obj-958",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-958",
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
						"obj-959",
						0
					],
					"destination": [
						"obj-960",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-960",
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
						"obj-961",
						0
					],
					"destination": [
						"obj-962",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-962",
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
						"obj-963",
						0
					],
					"destination": [
						"obj-964",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-964",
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
						"obj-965",
						0
					],
					"destination": [
						"obj-966",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-966",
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
						"obj-967",
						0
					],
					"destination": [
						"obj-968",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-968",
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
						"obj-969",
						0
					],
					"destination": [
						"obj-970",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-970",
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
						"obj-971",
						0
					],
					"destination": [
						"obj-972",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-972",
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
						"obj-973",
						0
					],
					"destination": [
						"obj-974",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-974",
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
						"obj-975",
						0
					],
					"destination": [
						"obj-976",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-976",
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
						"obj-977",
						0
					],
					"destination": [
						"obj-978",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-978",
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
						"obj-979",
						0
					],
					"destination": [
						"obj-980",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-980",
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
						"obj-981",
						0
					],
					"destination": [
						"obj-982",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-982",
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
						"obj-584",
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
						"obj-983",
						0
					],
					"destination": [
						"obj-984",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-984",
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
						"obj-983",
						0
					],
					"destination": [
						"obj-985",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-985",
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
						"obj-986",
						0
					],
					"destination": [
						"obj-987",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-987",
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
						"obj-988",
						0
					],
					"destination": [
						"obj-989",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-989",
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
						"obj-990",
						0
					],
					"destination": [
						"obj-991",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-991",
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
						"obj-992",
						0
					],
					"destination": [
						"obj-993",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-993",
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
						"obj-994",
						0
					],
					"destination": [
						"obj-995",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-995",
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
						"obj-996",
						0
					],
					"destination": [
						"obj-997",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-997",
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
						"obj-998",
						0
					],
					"destination": [
						"obj-999",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-999",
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
						"obj-1000",
						0
					],
					"destination": [
						"obj-1001",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1001",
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
						"obj-1002",
						0
					],
					"destination": [
						"obj-1003",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1003",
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
						"obj-1004",
						0
					],
					"destination": [
						"obj-1005",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1005",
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
						"obj-1006",
						0
					],
					"destination": [
						"obj-1007",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1007",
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
						"obj-1008",
						0
					],
					"destination": [
						"obj-1009",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1009",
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
						"obj-1010",
						0
					],
					"destination": [
						"obj-1011",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1011",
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
						"obj-1012",
						0
					],
					"destination": [
						"obj-1013",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1013",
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
						"obj-1014",
						0
					],
					"destination": [
						"obj-1015",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1015",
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
						"obj-1016",
						0
					],
					"destination": [
						"obj-1017",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1017",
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
						"obj-1018",
						0
					],
					"destination": [
						"obj-1019",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1019",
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
						"obj-1020",
						0
					],
					"destination": [
						"obj-1021",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1021",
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
						"obj-1022",
						0
					],
					"destination": [
						"obj-1023",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1023",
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
						"obj-1024",
						0
					],
					"destination": [
						"obj-1025",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1025",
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
						"obj-1026",
						0
					],
					"destination": [
						"obj-1027",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1027",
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
						"obj-1028",
						0
					],
					"destination": [
						"obj-1029",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1029",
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
						"obj-1030",
						0
					],
					"destination": [
						"obj-1031",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1031",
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
						"obj-1032",
						0
					],
					"destination": [
						"obj-1033",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1033",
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
						"obj-1034",
						0
					],
					"destination": [
						"obj-1035",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1035",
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
						"obj-584",
						4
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
						"obj-1036",
						0
					],
					"destination": [
						"obj-1037",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1037",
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
						"obj-1036",
						0
					],
					"destination": [
						"obj-1038",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1038",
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
						"obj-1039",
						0
					],
					"destination": [
						"obj-1040",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1040",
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
						"obj-1041",
						0
					],
					"destination": [
						"obj-1042",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1042",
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
						"obj-1043",
						0
					],
					"destination": [
						"obj-1044",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1044",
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
						"obj-1045",
						0
					],
					"destination": [
						"obj-1046",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1046",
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
						"obj-1047",
						0
					],
					"destination": [
						"obj-1048",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1048",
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
						"obj-1049",
						0
					],
					"destination": [
						"obj-1050",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1050",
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
						"obj-1051",
						0
					],
					"destination": [
						"obj-1052",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1052",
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
						"obj-1053",
						0
					],
					"destination": [
						"obj-1054",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1054",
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
						"obj-1055",
						0
					],
					"destination": [
						"obj-1056",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1056",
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
						"obj-1057",
						0
					],
					"destination": [
						"obj-1058",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1058",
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
						"obj-1059",
						0
					],
					"destination": [
						"obj-1060",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1060",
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
						"obj-1061",
						0
					],
					"destination": [
						"obj-1062",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1062",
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
						"obj-1063",
						0
					],
					"destination": [
						"obj-1064",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1064",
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
						"obj-1065",
						0
					],
					"destination": [
						"obj-1066",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1066",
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
						"obj-1067",
						0
					],
					"destination": [
						"obj-1068",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1068",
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
						"obj-1069",
						0
					],
					"destination": [
						"obj-1070",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1070",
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
						"obj-1071",
						0
					],
					"destination": [
						"obj-1072",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1072",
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
						"obj-1073",
						0
					],
					"destination": [
						"obj-1074",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1074",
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
						"obj-1075",
						0
					],
					"destination": [
						"obj-1076",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1076",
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
						"obj-1077",
						0
					],
					"destination": [
						"obj-1078",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1078",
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
						"obj-1079",
						0
					],
					"destination": [
						"obj-1080",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1080",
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
						"obj-1081",
						0
					],
					"destination": [
						"obj-1082",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1082",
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
						"obj-1083",
						0
					],
					"destination": [
						"obj-1084",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1084",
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
						"obj-1085",
						0
					],
					"destination": [
						"obj-1086",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1086",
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
						"obj-1087",
						0
					],
					"destination": [
						"obj-1088",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1088",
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
						"obj-584",
						5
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
						"obj-1089",
						0
					],
					"destination": [
						"obj-1090",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1090",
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
						"obj-1089",
						0
					],
					"destination": [
						"obj-1091",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1091",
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
						"obj-1092",
						0
					],
					"destination": [
						"obj-1093",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1093",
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
						"obj-1094",
						0
					],
					"destination": [
						"obj-1095",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1095",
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
						"obj-1096",
						0
					],
					"destination": [
						"obj-1097",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1097",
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
						"obj-1098",
						0
					],
					"destination": [
						"obj-1099",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1099",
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
						"obj-1100",
						0
					],
					"destination": [
						"obj-1101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1101",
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
						"obj-1102",
						0
					],
					"destination": [
						"obj-1103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1103",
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
						"obj-1104",
						0
					],
					"destination": [
						"obj-1105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1105",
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
						"obj-1106",
						0
					],
					"destination": [
						"obj-1107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1107",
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
						"obj-1108",
						0
					],
					"destination": [
						"obj-1109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1109",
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
						"obj-1110",
						0
					],
					"destination": [
						"obj-1111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1111",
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
						"obj-1112",
						0
					],
					"destination": [
						"obj-1113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1113",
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
						"obj-1114",
						0
					],
					"destination": [
						"obj-1115",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1115",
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
						"obj-1116",
						0
					],
					"destination": [
						"obj-1117",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1117",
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
						"obj-1118",
						0
					],
					"destination": [
						"obj-1119",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1119",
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
						"obj-1120",
						0
					],
					"destination": [
						"obj-1121",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1121",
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
						"obj-1122",
						0
					],
					"destination": [
						"obj-1123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1123",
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
						"obj-1124",
						0
					],
					"destination": [
						"obj-1125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1125",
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
						"obj-1126",
						0
					],
					"destination": [
						"obj-1127",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1127",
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
						"obj-1128",
						0
					],
					"destination": [
						"obj-1129",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1129",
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
						"obj-1130",
						0
					],
					"destination": [
						"obj-1131",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1131",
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
						"obj-1132",
						0
					],
					"destination": [
						"obj-1133",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1133",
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
						"obj-185",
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
						"obj-221",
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
						"obj-257",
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
						"obj-293",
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
						"obj-329",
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
						"obj-365",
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
						"obj-401",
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
						"obj-498",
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
						"obj-19",
						5
					],
					"destination": [
						"obj-1134",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						6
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
						"obj-1134",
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
						"obj-1134",
						0
					],
					"destination": [
						"obj-175",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1134",
						1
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
						"obj-1134",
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
						"obj-1134",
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
						"obj-1134",
						2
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
						"obj-1134",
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
						"obj-1134",
						3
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
						"obj-1134",
						4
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
						"obj-1134",
						4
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
						"obj-1134",
						5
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
						"obj-1134",
						5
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
						"obj-1134",
						6
					],
					"destination": [
						"obj-388",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1134",
						6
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
						"obj-1134",
						7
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
						"obj-1134",
						7
					],
					"destination": [
						"obj-488",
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
						"obj-1135",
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
						"obj-1135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1135",
						0
					],
					"destination": [
						"obj-1136",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1136",
						1
					],
					"destination": [
						"obj-1135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1135",
						1
					],
					"destination": [
						"obj-1137",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1137",
						0
					],
					"destination": [
						"obj-1138",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1137",
						1
					],
					"destination": [
						"obj-1139",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1139",
						0
					],
					"destination": [
						"obj-1135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1135",
						4
					],
					"destination": [
						"obj-1138",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1138",
						0
					],
					"destination": [
						"obj-166",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1138",
						0
					],
					"destination": [
						"obj-166",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1135",
						2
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
						"obj-1135",
						3
					],
					"destination": [
						"obj-1140",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1140",
						0
					],
					"destination": [
						"obj-1141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1141",
						0
					],
					"destination": [
						"obj-1135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1142",
						0
					],
					"destination": [
						"obj-1143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1143",
						0
					],
					"destination": [
						"obj-1135",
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
						"obj-1144",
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
						"obj-1144",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1144",
						0
					],
					"destination": [
						"obj-1145",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1145",
						0
					],
					"destination": [
						"obj-1144",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1144",
						1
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
						"obj-1144",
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
						"obj-1144",
						3
					],
					"destination": [
						"obj-1146",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1146",
						1
					],
					"destination": [
						"obj-1144",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1144",
						4
					],
					"destination": [
						"obj-1147",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1147",
						0
					],
					"destination": [
						"obj-1148",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1148",
						0
					],
					"destination": [
						"obj-166",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1148",
						0
					],
					"destination": [
						"obj-166",
						1
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
