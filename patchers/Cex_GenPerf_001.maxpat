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
			60,
			60,
			1280,
			780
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
						400,
						20
					],
					"fontsize": 20,
					"id": "obj-1",
					"presentation": 1,
					"presentation_rect": [
						10,
						8,
						300,
						29
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Sequencer generativo: 8 tracce x (pitch CV + gate + mod CV)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						38,
						450,
						20
					],
					"id": "obj-2",
					"presentation": 1,
					"presentation_rect": [
						10,
						36,
						450,
						20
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
					"id": "obj-3",
					"presentation": 1,
					"presentation_rect": [
						10,
						70,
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
					"id": "obj-4",
					"presentation": 1,
					"presentation_rect": [
						36,
						72,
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
					"id": "obj-5",
					"presentation": 1,
					"presentation_rect": [
						80,
						70,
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
					"id": "obj-6",
					"presentation": 1,
					"presentation_rect": [
						132,
						72,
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
					"id": "obj-7",
					"presentation": 1,
					"presentation_rect": [
						175,
						70,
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
					"id": "obj-8"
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
					"id": "obj-9"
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
					"id": "obj-10"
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
					"id": "obj-11"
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
					"id": "obj-12",
					"presentation": 1,
					"presentation_rect": [
						240,
						72,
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
						20,
						215,
						45,
						22
					],
					"minimum": 0,
					"maximum": 11,
					"id": "obj-13",
					"presentation": 1,
					"presentation_rect": [
						278,
						70,
						40,
						22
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
						245,
						77,
						22
					],
					"id": "obj-14"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Scala",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						120,
						195,
						40,
						20
					],
					"id": "obj-15",
					"presentation": 1,
					"presentation_rect": [
						330,
						72,
						45,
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
						120,
						215,
						45,
						22
					],
					"minimum": 0,
					"maximum": 8,
					"id": "obj-16",
					"presentation": 1,
					"presentation_rect": [
						372,
						70,
						40,
						22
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
						120,
						245,
						84,
						22
					],
					"id": "obj-17"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "scale: 0 crom, 1 magg, 2 min, 3 dor, 4 frig, 5 penta M, 6 penta m, 7 min arm, 8 esaton.",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						220,
						215,
						330,
						20
					],
					"id": "obj-18",
					"presentation": 1,
					"presentation_rect": [
						420,
						64,
						360,
						34
					]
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
					"id": "obj-19"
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
					"id": "obj-20"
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
						300,
						50,
						61,
						22
					],
					"id": "obj-21"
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
					"id": "obj-22"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "0.5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						420,
						80,
						35,
						22
					],
					"id": "obj-23"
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
					"id": "obj-24"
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
					"id": "obj-25"
				}
			},
			{
				"box": {
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"format": 6,
					"minimum": 0,
					"maximum": 1,
					"patching_rect": [
						120,
						580,
						50,
						22
					],
					"id": "obj-26",
					"presentation": 1,
					"presentation_rect": [
						1010,
						70,
						50,
						22
					]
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
					"id": "obj-27",
					"presentation": 1,
					"presentation_rect": [
						1010,
						48,
						60,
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
					"id": "obj-28",
					"presentation": 1,
					"presentation_rect": [
						950,
						55,
						45,
						45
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
					"id": "obj-29"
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
					"id": "obj-30"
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
					"id": "obj-31"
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
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						500,
						82,
						22
					],
					"id": "obj-33"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						20,
						530,
						24,
						24
					],
					"id": "obj-34",
					"presentation": 1,
					"presentation_rect": [
						890,
						125,
						22,
						22
					]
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
					"id": "obj-35"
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
					"id": "obj-36"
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
					"id": "obj-37"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						170,
						500,
						82,
						22
					],
					"id": "obj-38"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						170,
						530,
						24,
						24
					],
					"id": "obj-39",
					"presentation": 1,
					"presentation_rect": [
						890,
						155,
						22,
						22
					]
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
					"id": "obj-40"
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
					"id": "obj-41"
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
					"id": "obj-42"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						320,
						500,
						82,
						22
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						320,
						530,
						24,
						24
					],
					"id": "obj-44",
					"presentation": 1,
					"presentation_rect": [
						890,
						185,
						22,
						22
					]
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
					"id": "obj-45"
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
					"id": "obj-46"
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
					"id": "obj-47"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						470,
						500,
						82,
						22
					],
					"id": "obj-48"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						470,
						530,
						24,
						24
					],
					"id": "obj-49",
					"presentation": 1,
					"presentation_rect": [
						890,
						215,
						22,
						22
					]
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
					"id": "obj-50"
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
					"id": "obj-51"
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
					"id": "obj-52"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						620,
						500,
						82,
						22
					],
					"id": "obj-53"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						620,
						530,
						24,
						24
					],
					"id": "obj-54",
					"presentation": 1,
					"presentation_rect": [
						890,
						245,
						22,
						22
					]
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
					"id": "obj-55"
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
					"id": "obj-56"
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
					"id": "obj-57"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						770,
						500,
						82,
						22
					],
					"id": "obj-58"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						770,
						530,
						24,
						24
					],
					"id": "obj-59",
					"presentation": 1,
					"presentation_rect": [
						890,
						275,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.sampler~ snare.aiff",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						920,
						400,
						166,
						22
					],
					"id": "obj-60"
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
					"id": "obj-61"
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
					"id": "obj-62"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						920,
						500,
						82,
						22
					],
					"id": "obj-63"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						920,
						530,
						24,
						24
					],
					"id": "obj-64",
					"presentation": 1,
					"presentation_rect": [
						890,
						305,
						22,
						22
					]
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
					"id": "obj-65",
					"presentation": 1,
					"presentation_rect": [
						920,
						305,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gp.sampler~ cym.aiff",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1070,
						400,
						152,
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
						1070,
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
					"id": "obj-68"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route gate",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1070,
						500,
						82,
						22
					],
					"id": "obj-69"
				}
			},
			{
				"box": {
					"maxclass": "button",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1070,
						530,
						24,
						24
					],
					"id": "obj-70",
					"presentation": 1,
					"presentation_rect": [
						890,
						335,
						22,
						22
					]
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
					"id": "obj-71",
					"presentation": 1,
					"presentation_rect": [
						920,
						335,
						60,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "sampler: \"replace\" sceglie il file",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100,
						370,
						220,
						20
					],
					"id": "obj-72",
					"presentation": 1,
					"presentation_rect": [
						985,
						305,
						220,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6 7 8 g",
					"numinlets": 2,
					"numoutlets": 10,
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
						""
					],
					"patching_rect": [
						20,
						700,
						173,
						22
					],
					"id": "obj-73"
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
						300,
						700,
						124,
						22
					],
					"id": "obj-74"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "len",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						110,
						755,
						60,
						20
					],
					"id": "obj-75",
					"presentation": 1,
					"presentation_rect": [
						120,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "hits",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						185,
						755,
						60,
						20
					],
					"id": "obj-76",
					"presentation": 1,
					"presentation_rect": [
						175,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "rot",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						260,
						755,
						60,
						20
					],
					"id": "obj-77",
					"presentation": 1,
					"presentation_rect": [
						230,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "prob",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						335,
						755,
						60,
						20
					],
					"id": "obj-78",
					"presentation": 1,
					"presentation_rect": [
						285,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "div",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						410,
						755,
						60,
						20
					],
					"id": "obj-79",
					"presentation": 1,
					"presentation_rect": [
						340,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "gate",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						485,
						755,
						60,
						20
					],
					"id": "obj-80",
					"presentation": 1,
					"presentation_rect": [
						395,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "loop",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						560,
						755,
						60,
						20
					],
					"id": "obj-81",
					"presentation": 1,
					"presentation_rect": [
						450,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "lock",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						635,
						755,
						60,
						20
					],
					"id": "obj-82",
					"presentation": 1,
					"presentation_rect": [
						505,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "oct",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						710,
						755,
						60,
						20
					],
					"id": "obj-83",
					"presentation": 1,
					"presentation_rect": [
						560,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "range",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						785,
						755,
						60,
						20
					],
					"id": "obj-84",
					"presentation": 1,
					"presentation_rect": [
						615,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "mod",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						860,
						755,
						60,
						20
					],
					"id": "obj-85",
					"presentation": 1,
					"presentation_rect": [
						670,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "rate",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						935,
						755,
						60,
						20
					],
					"id": "obj-86",
					"presentation": 1,
					"presentation_rect": [
						725,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "mute",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1010,
						755,
						60,
						20
					],
					"id": "obj-87",
					"presentation": 1,
					"presentation_rect": [
						780,
						101,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "rnd",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						755,
						40,
						20
					],
					"id": "obj-88",
					"presentation": 1,
					"presentation_rect": [
						835,
						101,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "gate (led)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1095,
						755,
						80,
						20
					],
					"id": "obj-89",
					"presentation": 1,
					"presentation_rect": [
						880,
						101,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "1 synth basso",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						780,
						90,
						20
					],
					"id": "obj-90",
					"presentation": 1,
					"presentation_rect": [
						10,
						125,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						805,
						49,
						22
					],
					"id": "obj-91",
					"presentation": 1,
					"presentation_rect": [
						835,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						780,
						474,
						22
					],
					"id": "obj-92"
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
						110,
						780,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-93",
					"presentation": 1,
					"presentation_rect": [
						120,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						810,
						84,
						22
					],
					"id": "obj-94"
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
						185,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-95",
					"presentation": 1,
					"presentation_rect": [
						175,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						810,
						91,
						22
					],
					"id": "obj-96"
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
						260,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-97",
					"presentation": 1,
					"presentation_rect": [
						230,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						810,
						84,
						22
					],
					"id": "obj-98"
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
						335,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-99",
					"presentation": 1,
					"presentation_rect": [
						285,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						810,
						91,
						22
					],
					"id": "obj-100"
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
						410,
						780,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-101",
					"presentation": 1,
					"presentation_rect": [
						340,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						810,
						84,
						22
					],
					"id": "obj-102"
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
						485,
						780,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-103",
					"presentation": 1,
					"presentation_rect": [
						395,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						810,
						91,
						22
					],
					"id": "obj-104"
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
						560,
						780,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-105",
					"presentation": 1,
					"presentation_rect": [
						450,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						810,
						91,
						22
					],
					"id": "obj-106"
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
						635,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-107",
					"presentation": 1,
					"presentation_rect": [
						505,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						810,
						91,
						22
					],
					"id": "obj-108"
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
						710,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-109",
					"presentation": 1,
					"presentation_rect": [
						560,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						810,
						84,
						22
					],
					"id": "obj-110"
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
						785,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-111",
					"presentation": 1,
					"presentation_rect": [
						615,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						810,
						98,
						22
					],
					"id": "obj-112"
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
						860,
						780,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-113",
					"presentation": 1,
					"presentation_rect": [
						670,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						810,
						84,
						22
					],
					"id": "obj-114"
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
						935,
						780,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-115",
					"presentation": 1,
					"presentation_rect": [
						725,
						125,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						810,
						91,
						22
					],
					"id": "obj-116"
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
						1010,
						780,
						24,
						24
					],
					"id": "obj-117",
					"presentation": 1,
					"presentation_rect": [
						790,
						125,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 1 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						810,
						91,
						22
					],
					"id": "obj-118"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "2 synth lead",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						850,
						90,
						20
					],
					"id": "obj-119",
					"presentation": 1,
					"presentation_rect": [
						10,
						155,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						875,
						49,
						22
					],
					"id": "obj-120",
					"presentation": 1,
					"presentation_rect": [
						835,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						850,
						474,
						22
					],
					"id": "obj-121"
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
						110,
						850,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-122",
					"presentation": 1,
					"presentation_rect": [
						120,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						880,
						84,
						22
					],
					"id": "obj-123"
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
						185,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-124",
					"presentation": 1,
					"presentation_rect": [
						175,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						880,
						91,
						22
					],
					"id": "obj-125"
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
						260,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-126",
					"presentation": 1,
					"presentation_rect": [
						230,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						880,
						84,
						22
					],
					"id": "obj-127"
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
						335,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-128",
					"presentation": 1,
					"presentation_rect": [
						285,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						880,
						91,
						22
					],
					"id": "obj-129"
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
						410,
						850,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-130",
					"presentation": 1,
					"presentation_rect": [
						340,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						880,
						84,
						22
					],
					"id": "obj-131"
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
						485,
						850,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-132",
					"presentation": 1,
					"presentation_rect": [
						395,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						880,
						91,
						22
					],
					"id": "obj-133"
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
						560,
						850,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-134",
					"presentation": 1,
					"presentation_rect": [
						450,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						880,
						91,
						22
					],
					"id": "obj-135"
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
						635,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-136",
					"presentation": 1,
					"presentation_rect": [
						505,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						880,
						91,
						22
					],
					"id": "obj-137"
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
						710,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-138",
					"presentation": 1,
					"presentation_rect": [
						560,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						880,
						84,
						22
					],
					"id": "obj-139"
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
						785,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-140",
					"presentation": 1,
					"presentation_rect": [
						615,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						880,
						98,
						22
					],
					"id": "obj-141"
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
						860,
						850,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-142",
					"presentation": 1,
					"presentation_rect": [
						670,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						880,
						84,
						22
					],
					"id": "obj-143"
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
						935,
						850,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-144",
					"presentation": 1,
					"presentation_rect": [
						725,
						155,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						880,
						91,
						22
					],
					"id": "obj-145"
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
						1010,
						850,
						24,
						24
					],
					"id": "obj-146",
					"presentation": 1,
					"presentation_rect": [
						790,
						155,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 2 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						880,
						91,
						22
					],
					"id": "obj-147"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "3 synth arp",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						920,
						90,
						20
					],
					"id": "obj-148",
					"presentation": 1,
					"presentation_rect": [
						10,
						185,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 3",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						945,
						49,
						22
					],
					"id": "obj-149",
					"presentation": 1,
					"presentation_rect": [
						835,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						920,
						474,
						22
					],
					"id": "obj-150"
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
						110,
						920,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-151",
					"presentation": 1,
					"presentation_rect": [
						120,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						950,
						84,
						22
					],
					"id": "obj-152"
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
						185,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-153",
					"presentation": 1,
					"presentation_rect": [
						175,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						950,
						91,
						22
					],
					"id": "obj-154"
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
						260,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-155",
					"presentation": 1,
					"presentation_rect": [
						230,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						950,
						84,
						22
					],
					"id": "obj-156"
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
						335,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-157",
					"presentation": 1,
					"presentation_rect": [
						285,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						950,
						91,
						22
					],
					"id": "obj-158"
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
						410,
						920,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-159",
					"presentation": 1,
					"presentation_rect": [
						340,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						950,
						84,
						22
					],
					"id": "obj-160"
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
						485,
						920,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-161",
					"presentation": 1,
					"presentation_rect": [
						395,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						950,
						91,
						22
					],
					"id": "obj-162"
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
						560,
						920,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-163",
					"presentation": 1,
					"presentation_rect": [
						450,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						950,
						91,
						22
					],
					"id": "obj-164"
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
						635,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-165",
					"presentation": 1,
					"presentation_rect": [
						505,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						950,
						91,
						22
					],
					"id": "obj-166"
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
						710,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-167",
					"presentation": 1,
					"presentation_rect": [
						560,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						950,
						84,
						22
					],
					"id": "obj-168"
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
						785,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-169",
					"presentation": 1,
					"presentation_rect": [
						615,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						950,
						98,
						22
					],
					"id": "obj-170"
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
						860,
						920,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-171",
					"presentation": 1,
					"presentation_rect": [
						670,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						950,
						84,
						22
					],
					"id": "obj-172"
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
						935,
						920,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-173",
					"presentation": 1,
					"presentation_rect": [
						725,
						185,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						950,
						91,
						22
					],
					"id": "obj-174"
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
						1010,
						920,
						24,
						24
					],
					"id": "obj-175",
					"presentation": 1,
					"presentation_rect": [
						790,
						185,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 3 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						950,
						91,
						22
					],
					"id": "obj-176"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "4 kick",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						990,
						90,
						20
					],
					"id": "obj-177",
					"presentation": 1,
					"presentation_rect": [
						10,
						215,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 4",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1015,
						49,
						22
					],
					"id": "obj-178",
					"presentation": 1,
					"presentation_rect": [
						835,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						990,
						474,
						22
					],
					"id": "obj-179"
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
						110,
						990,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-180",
					"presentation": 1,
					"presentation_rect": [
						120,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						1020,
						84,
						22
					],
					"id": "obj-181"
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
						185,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-182",
					"presentation": 1,
					"presentation_rect": [
						175,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						1020,
						91,
						22
					],
					"id": "obj-183"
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
						260,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-184",
					"presentation": 1,
					"presentation_rect": [
						230,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1020,
						84,
						22
					],
					"id": "obj-185"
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
						335,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-186",
					"presentation": 1,
					"presentation_rect": [
						285,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						1020,
						91,
						22
					],
					"id": "obj-187"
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
						410,
						990,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-188",
					"presentation": 1,
					"presentation_rect": [
						340,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1020,
						84,
						22
					],
					"id": "obj-189"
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
						485,
						990,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-190",
					"presentation": 1,
					"presentation_rect": [
						395,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						1020,
						91,
						22
					],
					"id": "obj-191"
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
						560,
						990,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-192",
					"presentation": 1,
					"presentation_rect": [
						450,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						1020,
						91,
						22
					],
					"id": "obj-193"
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
						635,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-194",
					"presentation": 1,
					"presentation_rect": [
						505,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						1020,
						91,
						22
					],
					"id": "obj-195"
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
						710,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-196",
					"presentation": 1,
					"presentation_rect": [
						560,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						1020,
						84,
						22
					],
					"id": "obj-197"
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
						785,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-198",
					"presentation": 1,
					"presentation_rect": [
						615,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						1020,
						98,
						22
					],
					"id": "obj-199"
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
						860,
						990,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-200",
					"presentation": 1,
					"presentation_rect": [
						670,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1020,
						84,
						22
					],
					"id": "obj-201"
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
						935,
						990,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-202",
					"presentation": 1,
					"presentation_rect": [
						725,
						215,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						1020,
						91,
						22
					],
					"id": "obj-203"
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
						1010,
						990,
						24,
						24
					],
					"id": "obj-204",
					"presentation": 1,
					"presentation_rect": [
						790,
						215,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 4 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						1020,
						91,
						22
					],
					"id": "obj-205"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "5 snare",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1060,
						90,
						20
					],
					"id": "obj-206",
					"presentation": 1,
					"presentation_rect": [
						10,
						245,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1085,
						49,
						22
					],
					"id": "obj-207",
					"presentation": 1,
					"presentation_rect": [
						835,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						1060,
						474,
						22
					],
					"id": "obj-208"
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
						110,
						1060,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-209",
					"presentation": 1,
					"presentation_rect": [
						120,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						1090,
						84,
						22
					],
					"id": "obj-210"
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
						185,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-211",
					"presentation": 1,
					"presentation_rect": [
						175,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						1090,
						91,
						22
					],
					"id": "obj-212"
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
						260,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-213",
					"presentation": 1,
					"presentation_rect": [
						230,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1090,
						84,
						22
					],
					"id": "obj-214"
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
						335,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-215",
					"presentation": 1,
					"presentation_rect": [
						285,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						1090,
						91,
						22
					],
					"id": "obj-216"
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
						410,
						1060,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-217",
					"presentation": 1,
					"presentation_rect": [
						340,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1090,
						84,
						22
					],
					"id": "obj-218"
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
						485,
						1060,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-219",
					"presentation": 1,
					"presentation_rect": [
						395,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						1090,
						91,
						22
					],
					"id": "obj-220"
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
						560,
						1060,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-221",
					"presentation": 1,
					"presentation_rect": [
						450,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						1090,
						91,
						22
					],
					"id": "obj-222"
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
						635,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-223",
					"presentation": 1,
					"presentation_rect": [
						505,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						1090,
						91,
						22
					],
					"id": "obj-224"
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
						710,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-225",
					"presentation": 1,
					"presentation_rect": [
						560,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						1090,
						84,
						22
					],
					"id": "obj-226"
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
						785,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-227",
					"presentation": 1,
					"presentation_rect": [
						615,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						1090,
						98,
						22
					],
					"id": "obj-228"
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
						860,
						1060,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-229",
					"presentation": 1,
					"presentation_rect": [
						670,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1090,
						84,
						22
					],
					"id": "obj-230"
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
						935,
						1060,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-231",
					"presentation": 1,
					"presentation_rect": [
						725,
						245,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						1090,
						91,
						22
					],
					"id": "obj-232"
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
						1010,
						1060,
						24,
						24
					],
					"id": "obj-233",
					"presentation": 1,
					"presentation_rect": [
						790,
						245,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 5 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						1090,
						91,
						22
					],
					"id": "obj-234"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "6 hihat",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1130,
						90,
						20
					],
					"id": "obj-235",
					"presentation": 1,
					"presentation_rect": [
						10,
						275,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 6",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1155,
						49,
						22
					],
					"id": "obj-236",
					"presentation": 1,
					"presentation_rect": [
						835,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						1130,
						474,
						22
					],
					"id": "obj-237"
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
						110,
						1130,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-238",
					"presentation": 1,
					"presentation_rect": [
						120,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						1160,
						84,
						22
					],
					"id": "obj-239"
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
						185,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-240",
					"presentation": 1,
					"presentation_rect": [
						175,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						1160,
						91,
						22
					],
					"id": "obj-241"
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
						260,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-242",
					"presentation": 1,
					"presentation_rect": [
						230,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1160,
						84,
						22
					],
					"id": "obj-243"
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
						335,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-244",
					"presentation": 1,
					"presentation_rect": [
						285,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						1160,
						91,
						22
					],
					"id": "obj-245"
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
						410,
						1130,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-246",
					"presentation": 1,
					"presentation_rect": [
						340,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1160,
						84,
						22
					],
					"id": "obj-247"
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
						485,
						1130,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-248",
					"presentation": 1,
					"presentation_rect": [
						395,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						1160,
						91,
						22
					],
					"id": "obj-249"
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
						560,
						1130,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-250",
					"presentation": 1,
					"presentation_rect": [
						450,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						1160,
						91,
						22
					],
					"id": "obj-251"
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
						635,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-252",
					"presentation": 1,
					"presentation_rect": [
						505,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						1160,
						91,
						22
					],
					"id": "obj-253"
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
						710,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-254",
					"presentation": 1,
					"presentation_rect": [
						560,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						1160,
						84,
						22
					],
					"id": "obj-255"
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
						785,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-256",
					"presentation": 1,
					"presentation_rect": [
						615,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						1160,
						98,
						22
					],
					"id": "obj-257"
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
						860,
						1130,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-258",
					"presentation": 1,
					"presentation_rect": [
						670,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1160,
						84,
						22
					],
					"id": "obj-259"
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
						935,
						1130,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-260",
					"presentation": 1,
					"presentation_rect": [
						725,
						275,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						1160,
						91,
						22
					],
					"id": "obj-261"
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
						1010,
						1130,
						24,
						24
					],
					"id": "obj-262",
					"presentation": 1,
					"presentation_rect": [
						790,
						275,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 6 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						1160,
						91,
						22
					],
					"id": "obj-263"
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
						1200,
						90,
						20
					],
					"id": "obj-264",
					"presentation": 1,
					"presentation_rect": [
						10,
						305,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 7",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1225,
						49,
						22
					],
					"id": "obj-265",
					"presentation": 1,
					"presentation_rect": [
						835,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						1200,
						474,
						22
					],
					"id": "obj-266"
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
						110,
						1200,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-267",
					"presentation": 1,
					"presentation_rect": [
						120,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						1230,
						84,
						22
					],
					"id": "obj-268"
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
						185,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-269",
					"presentation": 1,
					"presentation_rect": [
						175,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						1230,
						91,
						22
					],
					"id": "obj-270"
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
						260,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-271",
					"presentation": 1,
					"presentation_rect": [
						230,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1230,
						84,
						22
					],
					"id": "obj-272"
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
						335,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-273",
					"presentation": 1,
					"presentation_rect": [
						285,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						1230,
						91,
						22
					],
					"id": "obj-274"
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
						410,
						1200,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-275",
					"presentation": 1,
					"presentation_rect": [
						340,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1230,
						84,
						22
					],
					"id": "obj-276"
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
						485,
						1200,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-277",
					"presentation": 1,
					"presentation_rect": [
						395,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						1230,
						91,
						22
					],
					"id": "obj-278"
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
						560,
						1200,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-279",
					"presentation": 1,
					"presentation_rect": [
						450,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						1230,
						91,
						22
					],
					"id": "obj-280"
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
						635,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-281",
					"presentation": 1,
					"presentation_rect": [
						505,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						1230,
						91,
						22
					],
					"id": "obj-282"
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
						710,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-283",
					"presentation": 1,
					"presentation_rect": [
						560,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						1230,
						84,
						22
					],
					"id": "obj-284"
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
						785,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-285",
					"presentation": 1,
					"presentation_rect": [
						615,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						1230,
						98,
						22
					],
					"id": "obj-286"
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
						860,
						1200,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-287",
					"presentation": 1,
					"presentation_rect": [
						670,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1230,
						84,
						22
					],
					"id": "obj-288"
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
						935,
						1200,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-289",
					"presentation": 1,
					"presentation_rect": [
						725,
						305,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						1230,
						91,
						22
					],
					"id": "obj-290"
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
						1010,
						1200,
						24,
						24
					],
					"id": "obj-291",
					"presentation": 1,
					"presentation_rect": [
						790,
						305,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 7 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						1230,
						91,
						22
					],
					"id": "obj-292"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "8 sampler B",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1270,
						90,
						20
					],
					"id": "obj-293",
					"presentation": 1,
					"presentation_rect": [
						10,
						335,
						100,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "rnd 8",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1295,
						49,
						22
					],
					"id": "obj-294",
					"presentation": 1,
					"presentation_rect": [
						835,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route len hits rot prob div gate loop lock oct range mod rate mute",
					"numinlets": 2,
					"numoutlets": 14,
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
						""
					],
					"patching_rect": [
						1095,
						1270,
						474,
						22
					],
					"id": "obj-295"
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
						110,
						1270,
						45,
						22
					],
					"minimum": 1,
					"maximum": 32,
					"id": "obj-296",
					"presentation": 1,
					"presentation_rect": [
						120,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 len $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110,
						1300,
						84,
						22
					],
					"id": "obj-297"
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
						185,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 32,
					"id": "obj-298",
					"presentation": 1,
					"presentation_rect": [
						175,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 hits $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						185,
						1300,
						91,
						22
					],
					"id": "obj-299"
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
						260,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 31,
					"id": "obj-300",
					"presentation": 1,
					"presentation_rect": [
						230,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 rot $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						1300,
						84,
						22
					],
					"id": "obj-301"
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
						335,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-302",
					"presentation": 1,
					"presentation_rect": [
						285,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 prob $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						335,
						1300,
						91,
						22
					],
					"id": "obj-303"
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
						410,
						1270,
						45,
						22
					],
					"minimum": 1,
					"maximum": 16,
					"id": "obj-304",
					"presentation": 1,
					"presentation_rect": [
						340,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 div $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						410,
						1300,
						84,
						22
					],
					"id": "obj-305"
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
						485,
						1270,
						45,
						22
					],
					"minimum": 1,
					"maximum": 100,
					"id": "obj-306",
					"presentation": 1,
					"presentation_rect": [
						395,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 gate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						485,
						1300,
						91,
						22
					],
					"id": "obj-307"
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
						560,
						1270,
						45,
						22
					],
					"minimum": 2,
					"maximum": 16,
					"id": "obj-308",
					"presentation": 1,
					"presentation_rect": [
						450,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 loop $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						560,
						1300,
						91,
						22
					],
					"id": "obj-309"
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
						635,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 100,
					"id": "obj-310",
					"presentation": 1,
					"presentation_rect": [
						505,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 lock $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						635,
						1300,
						91,
						22
					],
					"id": "obj-311"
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
						710,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 9,
					"id": "obj-312",
					"presentation": 1,
					"presentation_rect": [
						560,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 oct $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						710,
						1300,
						84,
						22
					],
					"id": "obj-313"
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
						785,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 24,
					"id": "obj-314",
					"presentation": 1,
					"presentation_rect": [
						615,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 range $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						785,
						1300,
						98,
						22
					],
					"id": "obj-315"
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
						860,
						1270,
						45,
						22
					],
					"minimum": 0,
					"maximum": 4,
					"id": "obj-316",
					"presentation": 1,
					"presentation_rect": [
						670,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 mod $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						860,
						1300,
						84,
						22
					],
					"id": "obj-317"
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
						935,
						1270,
						45,
						22
					],
					"minimum": 1,
					"maximum": 64,
					"id": "obj-318",
					"presentation": 1,
					"presentation_rect": [
						725,
						335,
						45,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 rate $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						935,
						1300,
						91,
						22
					],
					"id": "obj-319"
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
						1010,
						1270,
						24,
						24
					],
					"id": "obj-320",
					"presentation": 1,
					"presentation_rect": [
						790,
						335,
						22,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "p 8 mute $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						1300,
						91,
						22
					],
					"id": "obj-321"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "mod: 0 S&H, 1 random lento, 2 LFO, 3 rampa, 4 inviluppo  |  gate in % del passo  |  lock 100 = melodia in loop",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1350,
						700,
						20
					],
					"id": "obj-322",
					"presentation": 1,
					"presentation_rect": [
						10,
						373,
						760,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "CV: [receive~ gp.cv.<t>.pitch|gate|mod]  ->  [dac~ N] su interfaccia DC-coupled",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1375,
						600,
						20
					],
					"id": "obj-323",
					"presentation": 1,
					"presentation_rect": [
						10,
						395,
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
						"obj-3",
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
						"obj-5",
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
						"obj-9",
						0
					],
					"destination": [
						"obj-10",
						1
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
						"obj-11",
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
						"obj-14",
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
						"obj-10",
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
						"obj-11",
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
						"obj-7",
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
						"obj-8",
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
						"obj-14",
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
						"obj-20",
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
						"obj-21",
						2
					],
					"destination": [
						"obj-22",
						0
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
						"obj-8",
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
						"obj-5",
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
						"obj-21",
						1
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
						"obj-23",
						0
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
						"obj-25",
						1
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
						"obj-28",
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
						"obj-28",
						1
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
						"obj-25",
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
						"obj-32",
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
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						1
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
						"obj-24",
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
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						2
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						2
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
						"obj-24",
						2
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
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						3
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						3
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
						"obj-24",
						3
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
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						4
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						4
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
						"obj-24",
						4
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
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						5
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						5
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
						"obj-24",
						5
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
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						6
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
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
						"obj-24",
						6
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
						"obj-64",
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
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						7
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
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						7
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
						"obj-24",
						7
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
						"obj-71",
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
						"obj-19",
						1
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
						8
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
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						1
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
						"obj-91",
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
						"obj-73",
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
						"obj-94",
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
						"obj-92",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						1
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
						"obj-97",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						2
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
						"obj-99",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						3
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						4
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
						"obj-103",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						5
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
						"obj-105",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						6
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
						"obj-107",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						7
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
						"obj-109",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						8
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
						"obj-112",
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
						"obj-92",
						9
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
						"obj-113",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						10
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
						"obj-115",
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
						"obj-116",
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
						"obj-92",
						11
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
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
						"obj-120",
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
						"obj-73",
						1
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
						"obj-122",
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
						"obj-19",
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
						"obj-124",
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
						"obj-125",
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
						"obj-121",
						1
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						2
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						3
					],
					"destination": [
						"obj-128",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						4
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						5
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
						"obj-134",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						6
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
						"obj-136",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						7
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
						"obj-138",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						8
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
						"obj-140",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						9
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
						"obj-142",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						10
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						11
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						12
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
						"obj-149",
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
						"obj-73",
						2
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
						"obj-151",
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						1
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						2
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						3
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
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
						"obj-161",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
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
						"obj-163",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						6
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
						"obj-165",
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
						"obj-166",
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
						"obj-150",
						7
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
						"obj-167",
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
						"obj-150",
						8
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
						"obj-169",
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
						"obj-170",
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
						"obj-150",
						9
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						10
					],
					"destination": [
						"obj-171",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						11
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						12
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						3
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
						"obj-19",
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
						"obj-180",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						1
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						2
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						3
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						4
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						5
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						6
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
						"obj-194",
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
						"obj-179",
						7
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						8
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
						"obj-198",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						9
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
						"obj-200",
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
						"obj-179",
						10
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
						"obj-202",
						0
					],
					"destination": [
						"obj-203",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						11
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
						"obj-204",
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
						"obj-179",
						12
					],
					"destination": [
						"obj-204",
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
						"obj-73",
						4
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
						"obj-209",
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
						"obj-19",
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
						"obj-209",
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
						"obj-212",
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
						"obj-208",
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
						"obj-213",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						2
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
						"obj-215",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						3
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
						"obj-217",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						4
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						5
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
						"obj-221",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						6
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
						"obj-224",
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
						"obj-208",
						7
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						8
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
						"obj-227",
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
						"obj-228",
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
						"obj-208",
						9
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						10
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
						"obj-231",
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
						"obj-232",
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
						"obj-208",
						11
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
						"obj-208",
						12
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
						"obj-236",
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
						"obj-73",
						5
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
						"obj-239",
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
						"obj-237",
						0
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
						"obj-240",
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
						"obj-237",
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
						"obj-242",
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
						"obj-237",
						2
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
						"obj-244",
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
						"obj-245",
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
						"obj-237",
						3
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
						"obj-246",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						4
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
						"obj-248",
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
						"obj-249",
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
						"obj-237",
						5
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						6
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						7
					],
					"destination": [
						"obj-252",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						8
					],
					"destination": [
						"obj-254",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						9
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
						"obj-258",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						10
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
						"obj-261",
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
						"obj-237",
						11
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
						"obj-262",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						12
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
						"obj-265",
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
						"obj-73",
						6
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
						"obj-19",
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
						"obj-267",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						1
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						2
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
						"obj-273",
						0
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						3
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
						"obj-275",
						0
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						4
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
						"obj-277",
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
						"obj-266",
						5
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
						"obj-279",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						6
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
						"obj-281",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						7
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
						"obj-283",
						0
					],
					"destination": [
						"obj-284",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						8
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						9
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
						"obj-287",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						10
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						11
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
						"obj-291",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						12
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
						"obj-294",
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
						"obj-73",
						7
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
						"obj-19",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						1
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						2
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						3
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						4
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						5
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						6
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						7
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						8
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						9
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
						"obj-316",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						10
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
						"obj-318",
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						11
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
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-295",
						12
					],
					"destination": [
						"obj-320",
						0
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
