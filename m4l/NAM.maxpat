{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 10,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			100.0,
			100.0,
			1400.0,
			800.0
		],
		"openinpresentation": 1,
		"default_fontsize": 12.0,
		"default_fontname": "Ableton Sans Medium",
		"gridsize": [
			8.0,
			8.0
		],
		"boxes": [
			{
				"box": {
					"id": "thisdev",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					],
					"patching_rect": [
						30,
						30,
						110,
						22
					],
					"text": "live.thisdevice",
					"varname": "thisdev"
				}
			},
			{
				"box": {
					"id": "plugin",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						30,
						60,
						80,
						22
					],
					"text": "plugin~"
				}
			},
			{
				"box": {
					"id": "plugout",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						30,
						700,
						80,
						22
					],
					"text": "plugout~"
				}
			},
			{
				"box": {
					"id": "sum_lr",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						90,
						40,
						22
					],
					"text": "+~",
					"varname": "sum_lr"
				}
			},
			{
				"box": {
					"id": "half",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						116,
						60,
						22
					],
					"text": "*~ 0.5",
					"varname": "half"
				}
			},
			{
				"box": {
					"id": "in_gain",
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"float",
						"float",
						"list"
					],
					"patching_rect": [
						1102,
						405,
						55,
						90
					],
					"presentation": 1,
					"presentation_rect": [
						2,
						5,
						55,
						90
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Input",
							"parameter_shortname": "In",
							"parameter_type": 0,
							"parameter_unitstyle": 4,
							"parameter_mmin": -36.0,
							"parameter_mmax": 36.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					},
					"varname": "in_gain"
				}
			},
			{
				"box": {
					"id": "out_gain",
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"float",
						"float",
						"list"
					],
					"patching_rect": [
						1363,
						405,
						55,
						90
					],
					"presentation": 1,
					"presentation_rect": [
						263,
						5,
						55,
						90
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Out",
							"parameter_shortname": "Out",
							"parameter_type": 0,
							"parameter_unitstyle": 4,
							"parameter_mmin": -36.0,
							"parameter_mmax": 36.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.0
							]
						}
					},
					"varname": "out_gain"
				}
			},
			{
				"box": {
					"id": "nodestate",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						300,
						30,
						280,
						22
					],
					"text": "node.script nam_state.js @autostart 1",
					"varname": "nodestate"
				}
			},
			{
				"box": {
					"id": "jsloader",
					"maxclass": "newobj",
					"numinlets": 1,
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
						300,
						60,
						160,
						22
					],
					"text": "js nam_loader.js",
					"varname": "jsloader"
				}
			},
			{
				"box": {
					"id": "pre_rehydrate",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						6,
						160,
						22
					],
					"text": "prepend rehydrate",
					"varname": "pre_rehydrate"
				}
			},
			{
				"box": {
					"id": "delay_startup",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						480,
						6,
						80,
						22
					],
					"text": "delay 1000",
					"varname": "delay_startup"
				}
			},
			{
				"box": {
					"id": "msg_getall",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						570,
						6,
						100,
						22
					],
					"text": "get_all",
					"varname": "msg_getall"
				}
			},
			{
				"box": {
					"id": "delay_init_banks",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						700,
						6,
						80,
						22
					],
					"text": "delay 10",
					"varname": "delay_init_banks"
				}
			},
			{
				"box": {
					"id": "msg_init_banks",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						800,
						6,
						120,
						22
					],
					"text": "init_banks",
					"varname": "msg_init_banks"
				}
			},
			{
				"box": {
					"id": "pre_sr_changed",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						6,
						140,
						22
					],
					"text": "prepend sr_changed",
					"varname": "pre_sr_changed"
				}
			},
			{
				"box": {
					"id": "nam_ext",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"bang",
						"symbol"
					],
					"patching_rect": [
						30,
						160,
						60,
						22
					],
					"text": "nam~",
					"varname": "nam_ext"
				}
			},
			{
				"box": {
					"id": "route_nam_latency",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						200,
						160,
						100,
						22
					],
					"text": "route latency",
					"varname": "route_nam_latency"
				}
			},
			{
				"box": {
					"id": "nam_lat_trig",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						200,
						186,
						50,
						22
					],
					"text": "t i i",
					"varname": "nam_lat_trig"
				}
			},
			{
				"box": {
					"id": "nam_dry_delay",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						130,
						190,
						140,
						22
					],
					"text": "delay~ 96000 0",
					"varname": "nam_dry_delay"
				}
			},
			{
				"box": {
					"id": "status_msg",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1110,
						488,
						300,
						18
					],
					"presentation": 1,
					"presentation_rect": [
						62,
						8,
						196,
						18
					],
					"text": "(no model loaded)",
					"varname": "status_msg"
				}
			},
			{
				"box": {
					"id": "msg_nam_loaded",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						30,
						186,
						130,
						22
					],
					"text": "set Loaded",
					"varname": "msg_nam_loaded"
				}
			},
			{
				"box": {
					"id": "pre_nam_error",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						186,
						100,
						22
					],
					"text": "prepend set",
					"varname": "pre_nam_error"
				}
			},
			{
				"box": {
					"id": "bypass_dry_delay",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1000,
						116,
						140,
						22
					],
					"text": "delay~ 96000 0",
					"varname": "bypass_dry_delay"
				}
			},
			{
				"box": {
					"id": "bypass_sel",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1000,
						160,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "bypass_sel"
				}
			},
			{
				"box": {
					"id": "bypass_sel_r",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1110,
						160,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "bypass_sel_r"
				}
			},
			{
				"box": {
					"id": "bypass_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1260,
						544,
						58,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						160,
						144,
						58,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Bypass",
					"texton": "Bypass",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Bypass UI",
							"parameter_shortname": "BypUI",
							"parameter_type": 2,
							"parameter_enum": [
								"Bypass",
								"Bypass"
							],
							"parameter_invisible": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "bypass_toggle"
				}
			},
			{
				"box": {
					"id": "bypass_menu",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						620,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Bypass",
							"parameter_shortname": "Byp",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "bypass_menu"
				}
			},
			{
				"box": {
					"id": "bypass_setmsg",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						648,
						80,
						22
					],
					"text": "prepend set",
					"varname": "bypass_setmsg"
				}
			},
			{
				"box": {
					"id": "tone_expand_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1322,
						544,
						46,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						222,
						144,
						46,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Tone",
					"texton": "Tone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Tone Section",
							"parameter_shortname": "Tone",
							"parameter_type": 2,
							"parameter_enum": [
								"collapsed",
								"expanded"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "tone_expand_toggle"
				}
			},
			{
				"box": {
					"id": "ir_expand_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1372,
						544,
						48,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						272,
						144,
						48,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "IR",
					"texton": "IR",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Section",
							"parameter_shortname": "IR",
							"parameter_type": 2,
							"parameter_enum": [
								"collapsed",
								"expanded"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "ir_expand_toggle"
				}
			},
			{
				"box": {
					"id": "collapse_tp",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1100,
						6,
						80,
						22
					],
					"text": "thispatcher",
					"varname": "collapse_tp"
				}
			},
			{
				"box": {
					"id": "collapse_js",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1100,
						35,
						160,
						22
					],
					"text": "js nam_collapse.js",
					"varname": "collapse_js"
				}
			},
			{
				"box": {
					"id": "bypass_plus1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						1010,
						200,
						40,
						22
					],
					"text": "+ 1",
					"varname": "bypass_plus1"
				}
			},
			{
				"box": {
					"id": "normalize_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1660,
						544,
						80,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						560,
						144,
						80,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Norm",
					"texton": "Norm",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Normalize UI",
							"parameter_shortname": "NrmUI",
							"parameter_type": 2,
							"parameter_enum": [
								"Norm",
								"Norm"
							],
							"parameter_invisible": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "normalize_toggle"
				}
			},
			{
				"box": {
					"id": "normalize_menu",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						676,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Normalize",
							"parameter_shortname": "Nrm",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "normalize_menu"
				}
			},
			{
				"box": {
					"id": "normalize_setmsg",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						676,
						80,
						22
					],
					"text": "prepend set",
					"varname": "normalize_setmsg"
				}
			},
			{
				"box": {
					"id": "normalize_prepend",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1010,
						232,
						120,
						22
					],
					"text": "prepend normalize",
					"varname": "normalize_prepend"
				}
			},
			{
				"box": {
					"id": "btn_nam_root",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1100,
						544,
						100,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						144,
						100,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "Set NAM Root",
					"texton": "Set NAM Root",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Set NAM Root",
							"parameter_shortname": "NAMRoot",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "btn_nam_root"
				}
			},
			{
				"box": {
					"id": "opendlg_nam",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"symbol"
					],
					"patching_rect": [
						500,
						186,
						110,
						22
					],
					"text": "opendialog folder",
					"varname": "opendlg_nam"
				}
			},
			{
				"box": {
					"id": "pattr_nam_root",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500,
						212,
						200,
						22
					],
					"text": "pattr nam_root @autorestore 1 @type symbol",
					"varname": "pattr_nam_root"
				}
			},
			{
				"box": {
					"id": "pattr_nam_relpath",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						500,
						238,
						200,
						22
					],
					"text": "pattr nam_relpath @autorestore 1 @type symbol",
					"varname": "pattr_nam_relpath"
				}
			},
			{
				"box": {
					"id": "pre_nam_root",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						264,
						160,
						22
					],
					"text": "prepend set_nam_root",
					"varname": "pre_nam_root"
				}
			},
			{
				"box": {
					"id": "trim_pfx_toggle_nam",
					"maxclass": "live.toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						1204,
						548,
						14,
						14
					],
					"presentation": 1,
					"presentation_rect": [
						104,
						148,
						14,
						14
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Trim Prefix",
							"parameter_shortname": "TrimNAM",
							"parameter_type": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "trim_pfx_toggle_nam"
				}
			},
			{
				"box": {
					"id": "lbl_trim_nam",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1221,
						548,
						36,
						14
					],
					"presentation": 1,
					"presentation_rect": [
						121,
						148,
						36,
						14
					],
					"text": "Trim",
					"fontsize": 9,
					"varname": "lbl_trim_nam"
				}
			},
			{
				"box": {
					"id": "pre_trim_nam",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						290,
						200,
						22
					],
					"text": "prepend set_trim_prefix_nam",
					"varname": "pre_trim_nam"
				}
			},
			{
				"box": {
					"id": "nam_cat_menu",
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"patching_rect": [
						300,
						320,
						276,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						22,
						100,
						276,
						22
					],
					"varname": "nam_cat_menu"
				}
			},
			{
				"box": {
					"id": "nam_model_menu",
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"patching_rect": [
						300,
						346,
						276,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						22,
						122,
						276,
						22
					],
					"varname": "nam_model_menu"
				}
			},
			{
				"box": {
					"id": "pre_sel_nam_cat",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						372,
						210,
						22
					],
					"text": "prepend select_nam_category",
					"varname": "pre_sel_nam_cat"
				}
			},
			{
				"box": {
					"id": "pre_sel_nam_model",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						398,
						200,
						22
					],
					"text": "prepend select_nam_model",
					"varname": "pre_sel_nam_model"
				}
			},
			{
				"box": {
					"id": "btn_cat_prev",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1100,
						500,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						100,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "<",
					"texton": "<",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Cat Prev",
							"parameter_shortname": "CatPrev",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_cat_prev"
				}
			},
			{
				"box": {
					"id": "pre_btn_cat_prev",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						424,
						150,
						22
					],
					"text": "prepend prev_cat",
					"varname": "pre_btn_cat_prev"
				}
			},
			{
				"box": {
					"id": "btn_cat_next",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1398,
						500,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						298,
						100,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": ">",
					"texton": ">",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Cat Next",
							"parameter_shortname": "CatNext",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_cat_next"
				}
			},
			{
				"box": {
					"id": "pre_btn_cat_next",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						798,
						424,
						150,
						22
					],
					"text": "prepend next_cat",
					"varname": "pre_btn_cat_next"
				}
			},
			{
				"box": {
					"id": "btn_model_prev",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1100,
						522,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						0,
						122,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "<",
					"texton": "<",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Model Prev",
							"parameter_shortname": "ModPrev",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_model_prev"
				}
			},
			{
				"box": {
					"id": "pre_btn_model_prev",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						424,
						150,
						22
					],
					"text": "prepend prev_model",
					"varname": "pre_btn_model_prev"
				}
			},
			{
				"box": {
					"id": "btn_model_next",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1398,
						522,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						298,
						122,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": ">",
					"texton": ">",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Model Next",
							"parameter_shortname": "ModNext",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_model_next"
				}
			},
			{
				"box": {
					"id": "pre_btn_model_next",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						798,
						424,
						150,
						22
					],
					"text": "prepend next_model",
					"varname": "pre_btn_model_next"
				}
			},
			{
				"box": {
					"id": "nam_cat_idx",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						320,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Cat",
							"parameter_shortname": "NamCat",
							"parameter_type": 2,
							"parameter_enum": [
								"root",
								"1970s Sunn Concert Lead + 2x15 Cab",
								"1997 Match Brave 2x12",
								"2016 Cadillac SRX",
								"5150 Stealth 100w Mesa OS Full Rig - Blue, Red and Green",
								"A1",
								"A2",
								"Ampeg SVT Classic with 6x10",
								"Dumble ODS #102 Ford Hyper Accuracy+",
								"Dumble Steel String Singer needs IR",
								"Fender '65 Twin Reverb Reissue _ 2x12 Combo",
								"Fender Super Reverb 1977",
								"Fortin Modded TS-9 Tube Screamer",
								"Marshall 1960BV V30 and G12T75",
								"Mesa Boogie Mark IIc+",
								"Roland JC 120B Jazz Chorus",
								"Roland JC120 Jazz Chorus",
								"UOZ BOD-1\u3000A2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "nam_cat_idx"
				}
			},
			{
				"box": {
					"id": "pre_push_nam_cat_idx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						348,
						250,
						22
					],
					"text": "prepend select_nam_cat_by_push",
					"varname": "pre_push_nam_cat_idx"
				}
			},
			{
				"box": {
					"id": "Model0",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						380,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 0",
							"parameter_shortname": "Model0",
							"parameter_type": 2,
							"parameter_enum": [
								"AC50 Mk.I - Clean + Bright",
								"BNO JT45DR I Crunch BAL CAB3",
								"FDR SR65 CAB Lead",
								"FNDR BFDRI VB Clean BAL2 CAB",
								"FNDR BFSR VB Edge WRM2 CAB FREE",
								"MRSH SL68 I Drive BRI CAB",
								"VX TB30 BR Edge0 BAL2 CAB FREE"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model0"
				}
			},
			{
				"box": {
					"id": "pre_push_Model0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						404,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model0"
				}
			},
			{
				"box": {
					"id": "Model1",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						404,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 1",
							"parameter_shortname": "Model1",
							"parameter_type": 2,
							"parameter_enum": [
								"Electro-Voice 635a - Middle, Normal + Treble Boost - Bass 6, Mid 5, Treble 5",
								"Electro-Voice 635a Middle, Normal - Bass 6, Mid 5, Treble 5",
								"M160 Middle, Normal + Treble Boost - Bass 6, Mid 5, Treble 5",
								"M160 Middle, Normal - Bass 6, Mid 5, Treble 5",
								"MD 421 Middle, Normal  - Bass 6, Mid 5, Treble 5",
								"MD 421 Middle, Normal + Treble Boost - Bass 6, Mid 5, Treble 5",
								"SM57 Middle, Normal + Treble Boost - Bass 6, Mid 5, Treble 5",
								"Shure SM57 Middle, Normal - Bass 6, Mid 5, Treble 5"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model1"
				}
			},
			{
				"box": {
					"id": "pre_push_Model1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						428,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model1"
				}
			},
			{
				"box": {
					"id": "Model2",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						428,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 2",
							"parameter_shortname": "Model2",
							"parameter_type": 2,
							"parameter_enum": [
								"Hi",
								"Lo"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model2"
				}
			},
			{
				"box": {
					"id": "pre_push_Model2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						452,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model2"
				}
			},
			{
				"box": {
					"id": "Model3",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						452,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 3",
							"parameter_shortname": "Model3",
							"parameter_type": 2,
							"parameter_enum": [
								"BOTTOM SPEAKERS (SPORTS TALK RADIO VOLUME)",
								"BOTTOM SPEAKERS (VOLUME 55)",
								"BOTTOM SPEAKERS + DEATH BY AUDIO REVERBERATION MACHINE",
								"TOP SPEAKERS (VOLUME 55)"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model3"
				}
			},
			{
				"box": {
					"id": "pre_push_Model3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						476,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model3"
				}
			},
			{
				"box": {
					"id": "Model4",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						476,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 4",
							"parameter_shortname": "Model4",
							"parameter_type": 2,
							"parameter_enum": [
								"Blue Mesa OS - jp_is_out_of_tune",
								"Green SD1 Mesa OS - jp_is_out_of_tune",
								"Red Mesa OS - jp_is_out_of_tune"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model4"
				}
			},
			{
				"box": {
					"id": "pre_push_Model4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						500,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model4"
				}
			},
			{
				"box": {
					"id": "Model5",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						500,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 5",
							"parameter_shortname": "Model5",
							"parameter_type": 2,
							"parameter_enum": [
								""
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model5"
				}
			},
			{
				"box": {
					"id": "pre_push_Model5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						524,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model5"
				}
			},
			{
				"box": {
					"id": "Model6",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						524,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 6",
							"parameter_shortname": "Model6",
							"parameter_type": 2,
							"parameter_enum": [
								"Deluxe Reverb"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model6"
				}
			},
			{
				"box": {
					"id": "pre_push_Model6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						548,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model6"
				}
			},
			{
				"box": {
					"id": "Model7",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						548,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 7",
							"parameter_shortname": "Model7",
							"parameter_type": 2,
							"parameter_enum": [
								"Gain 10 Ultra Lo and Hi MD 421",
								"Gain 10 Ultra Lo and Hi SM57",
								"MD 421",
								"SM75",
								"Ultra Hi MD 421",
								"Ultra Hi SM57",
								"Ultra Lo MD 421",
								"Ultra Lo SM57"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model7"
				}
			},
			{
				"box": {
					"id": "pre_push_Model7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						572,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model7"
				}
			},
			{
				"box": {
					"id": "Model8",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						572,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 8",
							"parameter_shortname": "Model8",
							"parameter_type": 2,
							"parameter_enum": [
								"SLAMMIN_DUMBLE_FORD_CLN_BALANCED_S",
								"SLAMMIN_DUMBLE_FORD_CLN_CARLTONISH_2_S",
								"SLAMMIN_DUMBLE_FORD_CLN_CARLTONISH_S",
								"SLAMMIN_DUMBLE_FORD_CLN_FORDISH_S",
								"SLAMMIN_DUMBLE_FORD_CLN_GRITTY_S",
								"SLAMMIN_DUMBLE_FORD_CLN_HIGHMV_CINNAMON_S",
								"SLAMMIN_DUMBLE_FORD_CLN_HIGHMV_LOCUTDRIVE_S",
								"SLAMMIN_DUMBLE_FORD_CLN_KLEAN_S",
								"SLAMMIN_DUMBLE_FORD_CLN_MAIN_S",
								"SLAMMIN_DUMBLE_FORD_CLN_MAIN_WARM_S",
								"SLAMMIN_DUMBLE_FORD_CLN_PAB_CRUNCHY_S",
								"SLAMMIN_DUMBLE_FORD_CLN_SCOOP_S",
								"SLAMMIN_DUMBLE_FORD_CLN_TREBLE_S",
								"SLAMMIN_DUMBLE_FORD_CLN_WARM_S",
								"SLAMMIN_DUMBLE_FORD_OD_BLUESY_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_BLUESY_S",
								"SLAMMIN_DUMBLE_FORD_OD_BRIGHT_GAINY_S",
								"SLAMMIN_DUMBLE_FORD_OD_BRIGHT_LOGAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_CARLOSANTA_S",
								"SLAMMIN_DUMBLE_FORD_OD_CARLTON_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_CARLTON_3_S",
								"SLAMMIN_DUMBLE_FORD_OD_CARLTON_4_S",
								"SLAMMIN_DUMBLE_FORD_OD_CARLTON_S",
								"SLAMMIN_DUMBLE_FORD_OD_CRUNCHY_ALLSWITCHES_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_CRUNCHY_ALLSWITCHES_3_S",
								"SLAMMIN_DUMBLE_FORD_OD_CRUNCHY_ALLSWITCHES_S",
								"SLAMMIN_DUMBLE_FORD_OD_CRUNCHY_MIDS_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_3_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_4_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_5_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_6_S",
								"SLAMMIN_DUMBLE_FORD_OD_FORD_S",
								"SLAMMIN_DUMBLE_FORD_OD_HERMANS_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_HERMANS_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_ALLSWITCHES_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_ALLSWITCHES_XS",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_BRIGHT_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_FAT_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_FAT_XS",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_MIDS_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_SCOOP_S",
								"SLAMMIN_DUMBLE_FORD_OD_HIGH_MV_SCOOP_XS",
								"SLAMMIN_DUMBLE_FORD_OD_MAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_MAIN_XS",
								"SLAMMIN_DUMBLE_FORD_OD_MICK_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_OPEN_LARRY_S",
								"SLAMMIN_DUMBLE_FORD_OD_OPEN_ROBBEN_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_BRITE_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_BRITE_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_CLEAR_DRIVE_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_CLEAR_DRIVE_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_CRUNCH_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_CRUNCH_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_DRIVE_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGAIN_ALT_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGAIN_ALT_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGAIN_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGH_MV_MELLOW_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGH_MV_MELLOW_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGH_MV_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGH_MV_SHARP_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_HIGH_MV_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_JAZZ_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MAIN_GAINY_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MAIN_GAINY_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MICK_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MICK_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_MICK_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_SPARKLY_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_SPARKLY_XS",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_THICK_S",
								"SLAMMIN_DUMBLE_FORD_OD_PAB_THICK_XS",
								"SLAMMIN_DUMBLE_FORD_OD_SMOOTH_2_S",
								"SLAMMIN_DUMBLE_FORD_OD_SMOOTH_S",
								"SLAMMIN_DUMBLE_FORD_OD_THICK_LOGAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_THICK_LOGAIN_XS",
								"SLAMMIN_DUMBLE_FORD_OD_VHIGH_MV_HIGAIN_ALL_S",
								"SLAMMIN_DUMBLE_FORD_OD_VHIGH_MV_HIGAIN_ALL_XS",
								"SLAMMIN_DUMBLE_FORD_OD_VHIGH_MV_HIGAIN_S",
								"SLAMMIN_DUMBLE_FORD_OD_VHIGH_MV_HIGAIN_TIGHT_S"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model8"
				}
			},
			{
				"box": {
					"id": "pre_push_Model8",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						596,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model8"
				}
			},
			{
				"box": {
					"id": "Model9",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						596,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 9",
							"parameter_shortname": "Model9",
							"parameter_type": 2,
							"parameter_enum": [
								"Clean",
								"Drive 1",
								"Drive 2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model9"
				}
			},
			{
				"box": {
					"id": "pre_push_Model9",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						620,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model9"
				}
			},
			{
				"box": {
					"id": "Model10",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						620,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 10",
							"parameter_shortname": "Model10",
							"parameter_type": 2,
							"parameter_enum": [
								"Reverb_2x12_BRIGHT_SM57",
								"Reverb_2x12_CLEAN_SM57",
								"Reverb_2x12_WARM_SM57"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model10"
				}
			},
			{
				"box": {
					"id": "pre_push_Model10",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						644,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model10"
				}
			},
			{
				"box": {
					"id": "Model11",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						644,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 11",
							"parameter_shortname": "Model11",
							"parameter_type": 2,
							"parameter_enum": [
								"AKG 414",
								"sm57 and AKG 414",
								"sm57"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model11"
				}
			},
			{
				"box": {
					"id": "pre_push_Model11",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						668,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model11"
				}
			},
			{
				"box": {
					"id": "Model12",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						668,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 12",
							"parameter_shortname": "Model12",
							"parameter_type": 2,
							"parameter_enum": [
								"Fortin_TS9_1",
								"Fortin_TS9_2",
								"Fortin_TS9_3"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model12"
				}
			},
			{
				"box": {
					"id": "pre_push_Model12",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						692,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model12"
				}
			},
			{
				"box": {
					"id": "Model13",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						692,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 13",
							"parameter_shortname": "Model13",
							"parameter_type": 2,
							"parameter_enum": [
								""
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model13"
				}
			},
			{
				"box": {
					"id": "pre_push_Model13",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						716,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model13"
				}
			},
			{
				"box": {
					"id": "Model14",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						716,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 14",
							"parameter_shortname": "Model14",
							"parameter_type": 2,
							"parameter_enum": [
								"IIc+",
								"IIc+_1"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model14"
				}
			},
			{
				"box": {
					"id": "pre_push_Model14",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						740,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model14"
				}
			},
			{
				"box": {
					"id": "Model15",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						740,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 15",
							"parameter_shortname": "Model15",
							"parameter_type": 2,
							"parameter_enum": [
								"Off - SM57 & Royer 101",
								"Off, Royer 101",
								"Off, SM57",
								"On, Royer R-101 & SM57",
								"On, Royer R-101",
								"On, SM57"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model15"
				}
			},
			{
				"box": {
					"id": "pre_push_Model15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						764,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model15"
				}
			},
			{
				"box": {
					"id": "Model16",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						764,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 16",
							"parameter_shortname": "Model16",
							"parameter_type": 2,
							"parameter_enum": [
								"JC120_BRIGHT",
								"JC120_CLEAN",
								"JC120_Stereo_BRIGHT",
								"JC120_Stereo_CLEAN",
								"JC120_Stereo_WARM",
								"JC120_WARM"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model16"
				}
			},
			{
				"box": {
					"id": "pre_push_Model16",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						788,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model16"
				}
			},
			{
				"box": {
					"id": "Model17",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						788,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Model 17",
							"parameter_shortname": "Model17",
							"parameter_type": 2,
							"parameter_enum": [
								"D3_O3_C10",
								"D6_O6_C10"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "Model17"
				}
			},
			{
				"box": {
					"id": "pre_push_Model17",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						812,
						270,
						22
					],
					"text": "prepend select_nam_model_by_push",
					"varname": "pre_push_Model17"
				}
			},
			{
				"box": {
					"id": "IRFile0",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						852,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 0",
							"parameter_shortname": "IRFile0",
							"parameter_type": 2,
							"parameter_enum": [
								"1920s Concrete Water Reservoir in the woods - DeConv",
								"REVERB DEL OFICIO"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile0"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile0",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						876,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile0"
				}
			},
			{
				"box": {
					"id": "IRFile1",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						876,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 1",
							"parameter_shortname": "IRFile1",
							"parameter_type": 2,
							"parameter_enum": [
								"C414 - Distant 12In",
								"C414 - Distant 24In",
								"C414 - Rear 0In",
								"C414 - Rear 12In",
								"C414 - Rear 24In",
								"C414 1 - Cap Edge",
								"C414 1 - Cap",
								"C414 1 - Cone Edge",
								"C414 1 - Cone",
								"C414 2 - Cap Edge",
								"C414 2 - Cap",
								"C414 2 - Cone Edge",
								"C414 2 - Cone",
								"MD421 1 - Cap Edge",
								"MD421 1 - Cap",
								"MD421 1 - Cone Edge",
								"MD421 1 - Cone",
								"MD421 2 - Cap Edge",
								"MD421 2 - Cap",
								"MD421 2 - Cone Edge",
								"MD421 2 - Cone",
								"R121 1 - Cap Edge",
								"R121 1 - Cap",
								"R121 1 - Cone Edge",
								"R121 1 - Cone",
								"R121 2 - Cap Edge",
								"R121 2 - Cap",
								"R121 2 - Cone Edge",
								"R121 2 - Cone",
								"SM57 1 - Cap Edge",
								"SM57 1 - Cap",
								"SM57 1 - Cone Edge",
								"SM57 1 - Cone",
								"SM57 2 - Cap Edge",
								"SM57 2 - Cap",
								"SM57 2 - Cone Edge",
								"SM57 2 - Cone",
								"i5 1 - Cap Edge",
								"i5 1 - Cap",
								"i5 1 - Cone Edge",
								"i5 1 - Cone",
								"i5 2 - Cap Edge",
								"i5 2 - Cap",
								"i5 2 - Cone Edge",
								"i5 2 - Cone"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile1"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile1",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						900,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile1"
				}
			},
			{
				"box": {
					"id": "IRFile2",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						900,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 2",
							"parameter_shortname": "IRFile2",
							"parameter_type": 2,
							"parameter_enum": [
								"4033 A107",
								"4033 AH",
								"57 A107",
								"57 AH",
								"D6 A107",
								"D6 AH",
								"e602 A107",
								"e602 AH"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile2"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile2",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						924,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile2"
				}
			},
			{
				"box": {
					"id": "IRFile3",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						924,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 3",
							"parameter_shortname": "IRFile3",
							"parameter_type": 2,
							"parameter_enum": [
								"cc8",
								"m160+sm57_dc",
								"m160",
								"mc834",
								"md421",
								"oc818",
								"sm57"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile3"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile3",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						948,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile3"
				}
			},
			{
				"box": {
					"id": "IRFile4",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						948,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 4",
							"parameter_shortname": "IRFile4",
							"parameter_type": 2,
							"parameter_enum": [
								"high",
								"low",
								"lower",
								"mid"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile4"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile4",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						972,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile4"
				}
			},
			{
				"box": {
					"id": "IRFile5",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						972,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 5",
							"parameter_shortname": "IRFile5",
							"parameter_type": 2,
							"parameter_enum": [
								"BIG - 48 24",
								"BIG",
								"LEAN - 48 24",
								"LEAN"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile5"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile5",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						996,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile5"
				}
			},
			{
				"box": {
					"id": "IRFile6",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						996,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 6",
							"parameter_shortname": "IRFile6",
							"parameter_type": 2,
							"parameter_enum": [
								"FatPlate",
								"JazzHall",
								"LargeChamber",
								"LargeHall",
								"LargePlate",
								"LargeWoodRoom",
								"MediumPlate",
								"SmallChamber",
								"SmallPlate",
								"SmallWoodRoom",
								"ThinPlate"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile6"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						1020,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile6"
				}
			},
			{
				"box": {
					"id": "IRFile7",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						1020,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File 7",
							"parameter_shortname": "IRFile7",
							"parameter_type": 2,
							"parameter_enum": [
								"Mesa_OS_4x12_57_m160"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "IRFile7"
				}
			},
			{
				"box": {
					"id": "pre_push_IRFile7",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						1044,
						260,
						22
					],
					"text": "prepend select_ir_file_by_push",
					"varname": "pre_push_IRFile7"
				}
			},
			{
				"box": {
					"id": "live_banks",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1450,
						320,
						100,
						22
					],
					"text": "live.banks",
					"varname": "live_banks"
				}
			},
			{
				"box": {
					"id": "print_banks",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1450,
						346,
						100,
						22
					],
					"text": "print banks",
					"varname": "print_banks"
				}
			},
			{
				"box": {
					"id": "nam_live_drop",
					"maxclass": "live.drop",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1157,
						400,
						206,
						100
					],
					"presentation": 1,
					"presentation_rect": [
						57,
						0,
						206,
						100
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Drop",
							"parameter_shortname": "Drop",
							"parameter_type": 4
						}
					},
					"varname": "nam_live_drop"
				}
			},
			{
				"box": {
					"id": "pre_drop_nam",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						500,
						450,
						200,
						22
					],
					"text": "prepend load_dropped_nam",
					"varname": "pre_drop_nam"
				}
			},
			{
				"box": {
					"id": "amp_fpic",
					"maxclass": "fpic",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1157,
						400,
						206,
						100
					],
					"presentation": 1,
					"presentation_rect": [
						57,
						0,
						206,
						100
					],
					"pic": "amp_grill.png",
					"varname": "amp_fpic"
				}
			},
			{
				"box": {
					"id": "ng_trigger",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						130,
						220,
						130,
						22
					],
					"text": "namgate_trigger~",
					"varname": "ng_trigger"
				}
			},
			{
				"box": {
					"id": "ng_gain",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						250,
						110,
						22
					],
					"text": "namgate_gain~",
					"varname": "ng_gain"
				}
			},
			{
				"box": {
					"id": "ng_gain_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						150,
						250,
						110,
						22
					],
					"text": "namgate_gain~",
					"varname": "ng_gain_r"
				}
			},
			{
				"box": {
					"id": "gate_sel",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						280,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "gate_sel"
				}
			},
			{
				"box": {
					"id": "gate_sel_r",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						140,
						280,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "gate_sel_r"
				}
			},
			{
				"box": {
					"id": "gate_thresh_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1474,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						374,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Noise Gate Threshold",
							"parameter_shortname": "Gate",
							"parameter_type": 0,
							"parameter_mmin": -70.0,
							"parameter_mmax": 0.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-70.0
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 1
						}
					},
					"varname": "gate_thresh_dial"
				}
			},
			{
				"box": {
					"id": "pre_gate_thresh",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						280,
						150,
						22
					],
					"text": "prepend threshold",
					"varname": "pre_gate_thresh"
				}
			},
			{
				"box": {
					"id": "gate_on_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1420,
						544,
						160,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						320,
						144,
						160,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Gate off",
					"texton": "Gate on",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Gate On UI",
							"parameter_shortname": "GateUI",
							"parameter_type": 2,
							"parameter_enum": [
								"Gate off",
								"Gate on"
							],
							"parameter_invisible": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "gate_on_toggle"
				}
			},
			{
				"box": {
					"id": "gate_on_menu",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						650,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Noise Gate On",
							"parameter_shortname": "GateOn",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "gate_on_menu"
				}
			},
			{
				"box": {
					"id": "gate_on_setmsg",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						678,
						80,
						22
					],
					"text": "prepend set",
					"varname": "gate_on_setmsg"
				}
			},
			{
				"box": {
					"id": "gate_on_plus1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						30,
						306,
						40,
						22
					],
					"text": "+ 1",
					"varname": "gate_on_plus1"
				}
			},
			{
				"box": {
					"id": "nam_blend_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1420,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						320,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "NAM Dry/Wet",
							"parameter_shortname": "NAM",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100.0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"varname": "nam_blend_dial"
				}
			},
			{
				"box": {
					"id": "nam_blend_div",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						30,
						328,
						60,
						22
					],
					"text": "/ 100.",
					"varname": "nam_blend_div"
				}
			},
			{
				"box": {
					"id": "nam_blend_inv",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						100,
						328,
						120,
						22
					],
					"text": "expr 1. - $f1",
					"varname": "nam_blend_inv"
				}
			},
			{
				"box": {
					"id": "nam_dry_mul",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						354,
						40,
						22
					],
					"text": "*~",
					"varname": "nam_dry_mul"
				}
			},
			{
				"box": {
					"id": "nam_wet_mul",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						80,
						354,
						40,
						22
					],
					"text": "*~",
					"varname": "nam_wet_mul"
				}
			},
			{
				"box": {
					"id": "nam_blend_sum",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						50,
						380,
						40,
						22
					],
					"text": "+~",
					"varname": "nam_blend_sum"
				}
			},
			{
				"box": {
					"id": "nam_wet_mul_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						130,
						354,
						40,
						22
					],
					"text": "*~",
					"varname": "nam_wet_mul_r"
				}
			},
			{
				"box": {
					"id": "nam_blend_sum_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						100,
						380,
						40,
						22
					],
					"text": "+~",
					"varname": "nam_blend_sum_r"
				}
			},
			{
				"box": {
					"id": "eq_curve_jsui",
					"maxclass": "jsui",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1420,
						400,
						320,
						90
					],
					"presentation": 1,
					"presentation_rect": [
						320,
						0,
						320,
						90
					],
					"filename": "eq_curve.jsui",
					"varname": "eq_curve_jsui"
				}
			},
			{
				"box": {
					"id": "tone_ext",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						30,
						360,
						80,
						22
					],
					"text": "namtone~",
					"varname": "tone_ext"
				}
			},
			{
				"box": {
					"id": "tone_sel",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						30,
						390,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "tone_sel"
				}
			},
			{
				"box": {
					"id": "tone_sel_r",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						140,
						390,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "tone_sel_r"
				}
			},
			{
				"box": {
					"id": "bass_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1528,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						428,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Bass",
							"parameter_shortname": "Bass",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 10.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5.0
							],
							"parameter_unitstyle": 1,
							"parameter_modmode": 2,
							"parameter_steps": 1001
						}
					},
					"varname": "bass_dial"
				}
			},
			{
				"box": {
					"id": "mid_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1582,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						482,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Mid",
							"parameter_shortname": "Mid",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 10.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5.0
							],
							"parameter_unitstyle": 1,
							"parameter_modmode": 2,
							"parameter_steps": 1001
						}
					},
					"varname": "mid_dial"
				}
			},
			{
				"box": {
					"id": "treble_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1636,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						536,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Treble",
							"parameter_shortname": "Trbl",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 10.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5.0
							],
							"parameter_unitstyle": 1,
							"parameter_modmode": 2,
							"parameter_steps": 1001
						}
					},
					"varname": "treble_dial"
				}
			},
			{
				"box": {
					"id": "pre_bass",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						360,
						110,
						22
					],
					"text": "prepend bass",
					"varname": "pre_bass"
				}
			},
			{
				"box": {
					"id": "pre_mid",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						230,
						360,
						110,
						22
					],
					"text": "prepend mid",
					"varname": "pre_mid"
				}
			},
			{
				"box": {
					"id": "pre_treble",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						260,
						360,
						110,
						22
					],
					"text": "prepend treble",
					"varname": "pre_treble"
				}
			},
			{
				"box": {
					"id": "tone_on_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1580,
						544,
						80,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						480,
						144,
						80,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Tone off",
					"texton": "Tone on",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Tone Stack On UI",
							"parameter_shortname": "EQUI",
							"parameter_type": 2,
							"parameter_enum": [
								"Tone off",
								"Tone on"
							],
							"parameter_invisible": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "tone_on_toggle"
				}
			},
			{
				"box": {
					"id": "tone_on_menu",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						680,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Tone Stack On",
							"parameter_shortname": "EQOn",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "tone_on_menu"
				}
			},
			{
				"box": {
					"id": "tone_on_setmsg",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						708,
						80,
						22
					],
					"text": "prepend set",
					"varname": "tone_on_setmsg"
				}
			},
			{
				"box": {
					"id": "tonestack_on_plus1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						30,
						416,
						40,
						22
					],
					"text": "+ 1",
					"varname": "tonestack_on_plus1"
				}
			},
			{
				"box": {
					"id": "ir_buf",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"patching_rect": [
						600,
						80,
						120,
						22
					],
					"text": "buffer~ ---ir_buf",
					"varname": "ir_buf"
				}
			},
			{
				"box": {
					"id": "ir_display_buf",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						600,
						110,
						140,
						22
					],
					"text": "buffer~ ---ir_display 1",
					"varname": "ir_display_buf"
				}
			},
			{
				"box": {
					"id": "irdisplay_obj",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						600,
						140,
						80,
						22
					],
					"text": "irdisplay~",
					"varname": "irdisplay_obj"
				}
			},
			{
				"box": {
					"id": "msg_irdisplay_process",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						750,
						110,
						200,
						22
					],
					"text": "process ---ir_display ---ir_buf",
					"varname": "msg_irdisplay_process"
				}
			},
			{
				"box": {
					"id": "msg_set_waveform_display",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						170,
						140,
						22
					],
					"text": "set ---ir_display",
					"varname": "msg_set_waveform_display"
				}
			},
			{
				"box": {
					"id": "lb_irconv",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						760,
						80,
						70,
						22
					],
					"text": "loadbang",
					"varname": "lb_irconv"
				}
			},
			{
				"box": {
					"id": "msg_set_ir",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						760,
						104,
						130,
						22
					],
					"text": "set ---ir_buf",
					"varname": "msg_set_ir"
				}
			},
			{
				"box": {
					"id": "mconv",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"bang",
						"symbol"
					],
					"patching_rect": [
						600,
						200,
						80,
						22
					],
					"text": "irconv~",
					"varname": "mconv"
				}
			},
			{
				"box": {
					"id": "ir_blend_dial",
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"patching_rect": [
						1690,
						492,
						50,
						52
					],
					"presentation": 1,
					"presentation_rect": [
						590,
						92,
						50,
						52
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Dry/Wet",
							"parameter_shortname": "IR",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 100.0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								100.0
							],
							"parameter_unitstyle": 5,
							"parameter_modmode": 0
						}
					},
					"varname": "ir_blend_dial"
				}
			},
			{
				"box": {
					"id": "ir_blend_dry_delay",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						820,
						200,
						140,
						22
					],
					"text": "delay~ 96000 0",
					"varname": "ir_blend_dry_delay"
				}
			},
			{
				"box": {
					"id": "ir_blend_dry_delay_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						970,
						200,
						140,
						22
					],
					"text": "delay~ 96000 0",
					"varname": "ir_blend_dry_delay_r"
				}
			},
			{
				"box": {
					"id": "ir_blend_div",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						700,
						238,
						60,
						22
					],
					"text": "/ 100.",
					"varname": "ir_blend_div"
				}
			},
			{
				"box": {
					"id": "ir_blend_inv",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						770,
						238,
						120,
						22
					],
					"text": "expr 1. - $f1",
					"varname": "ir_blend_inv"
				}
			},
			{
				"box": {
					"id": "ir_dry_mul",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						700,
						264,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_dry_mul"
				}
			},
			{
				"box": {
					"id": "ir_wet_mul",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						750,
						264,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_wet_mul"
				}
			},
			{
				"box": {
					"id": "ir_blend_sum",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						720,
						290,
						40,
						22
					],
					"text": "+~",
					"varname": "ir_blend_sum"
				}
			},
			{
				"box": {
					"id": "ir_dry_mul_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						750,
						264,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_dry_mul_r"
				}
			},
			{
				"box": {
					"id": "ir_wet_mul_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						800,
						264,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_wet_mul_r"
				}
			},
			{
				"box": {
					"id": "ir_blend_sum_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						290,
						40,
						22
					],
					"text": "+~",
					"varname": "ir_blend_sum_r"
				}
			},
			{
				"box": {
					"id": "ir_norm",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						700,
						270,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_norm"
				}
			},
			{
				"box": {
					"id": "ir_norm_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						750,
						270,
						40,
						22
					],
					"text": "*~",
					"varname": "ir_norm_r"
				}
			},
			{
				"box": {
					"id": "ir_sel",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						600,
						270,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "ir_sel"
				}
			},
			{
				"box": {
					"id": "ir_sel_r",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						710,
						270,
						100,
						22
					],
					"text": "selector~ 2",
					"varname": "ir_sel_r"
				}
			},
			{
				"box": {
					"id": "ir_on_toggle",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1894,
						544,
						168,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						794,
						144,
						168,
						22
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "IR off",
					"texton": "IR on",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR On UI",
							"parameter_shortname": "IRUI",
							"parameter_type": 2,
							"parameter_enum": [
								"IR off",
								"IR on"
							],
							"parameter_invisible": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "ir_on_toggle"
				}
			},
			{
				"box": {
					"id": "ir_on_menu",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						710,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR On",
							"parameter_shortname": "IROn",
							"parameter_type": 2,
							"parameter_enum": [
								"Off",
								"On"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "ir_on_menu"
				}
			},
			{
				"box": {
					"id": "ir_on_setmsg",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1180,
						738,
						80,
						22
					],
					"text": "prepend set",
					"varname": "ir_on_setmsg"
				}
			},
			{
				"box": {
					"id": "ir_on_plus1",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						510,
						250,
						40,
						22
					],
					"text": "+ 1",
					"varname": "ir_on_plus1"
				}
			},
			{
				"box": {
					"id": "dc_lp",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						600,
						300,
						80,
						22
					],
					"text": "onepole~ 5.",
					"varname": "dc_lp"
				}
			},
			{
				"box": {
					"id": "dc_block",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						600,
						326,
						40,
						22
					],
					"text": "-~",
					"varname": "dc_block"
				}
			},
			{
				"box": {
					"id": "dc_lp_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						690,
						300,
						80,
						22
					],
					"text": "onepole~ 5.",
					"varname": "dc_lp_r"
				}
			},
			{
				"box": {
					"id": "dc_block_r",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						650,
						326,
						40,
						22
					],
					"text": "-~",
					"varname": "dc_block_r"
				}
			},
			{
				"box": {
					"id": "route_latency",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						900,
						200,
						100,
						22
					],
					"text": "route latency",
					"varname": "route_latency"
				}
			},
			{
				"box": {
					"id": "unpack_lat",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						900,
						226,
						70,
						22
					],
					"text": "unpack i",
					"varname": "unpack_lat"
				}
			},
			{
				"box": {
					"id": "lat_trig",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					],
					"patching_rect": [
						600,
						300,
						70,
						22
					],
					"text": "t b i i",
					"varname": "lat_trig"
				}
			},
			{
				"box": {
					"id": "lat_sum",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						600,
						326,
						40,
						22
					],
					"text": "+ 0",
					"varname": "lat_sum"
				}
			},
			{
				"box": {
					"id": "lat_total_trig",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						600,
						352,
						50,
						22
					],
					"text": "t i i",
					"varname": "lat_total_trig"
				}
			},
			{
				"box": {
					"id": "msg_latency",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						300,
						140,
						22
					],
					"text": "latency $1",
					"varname": "msg_latency"
				}
			},
			{
				"box": {
					"id": "lat_defer",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						326,
						60,
						22
					],
					"text": "defer",
					"varname": "lat_defer"
				}
			},
			{
				"box": {
					"id": "route_read_sfinfo",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						960,
						80,
						80,
						22
					],
					"text": "route replace",
					"varname": "route_read_sfinfo"
				}
			},
			{
				"box": {
					"id": "pre_open_sfinfo",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						960,
						110,
						100,
						22
					],
					"text": "prepend open",
					"varname": "pre_open_sfinfo"
				}
			},
			{
				"box": {
					"id": "sfinfo_dur",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 6,
					"outlettype": [
						"int",
						"int",
						"int",
						"float",
						"",
						"symbol"
					],
					"patching_rect": [
						960,
						140,
						60,
						22
					],
					"text": "sfinfo~",
					"varname": "sfinfo_dur"
				}
			},
			{
				"box": {
					"id": "div_ms",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						960,
						170,
						60,
						22
					],
					"text": "/ 1000.",
					"varname": "div_ms"
				}
			},
			{
				"box": {
					"id": "sprintf_dur",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"symbol"
					],
					"patching_rect": [
						960,
						200,
						140,
						22
					],
					"text": "sprintf %.2f sec",
					"varname": "sprintf_dur"
				}
			},
			{
				"box": {
					"id": "pre_set_dur",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						960,
						226,
						100,
						22
					],
					"text": "prepend set",
					"varname": "pre_set_dur"
				}
			},
			{
				"box": {
					"id": "dur_display",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1744,
						402,
						62,
						14
					],
					"presentation": 1,
					"presentation_rect": [
						644,
						2,
						62,
						14
					],
					"text": "",
					"fontsize": 9,
					"varname": "dur_display"
				}
			},
			{
				"box": {
					"id": "btn_ir_root",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1742,
						544,
						100,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						642,
						144,
						100,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "Set IR Root",
					"texton": "Set IR Root",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "Set IR Root",
							"parameter_shortname": "IRRoot",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "btn_ir_root"
				}
			},
			{
				"box": {
					"id": "opendlg_ir",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"symbol"
					],
					"patching_rect": [
						175,
						506,
						110,
						22
					],
					"text": "opendialog folder",
					"varname": "opendlg_ir"
				}
			},
			{
				"box": {
					"id": "pattr_ir_root",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						175,
						532,
						200,
						22
					],
					"text": "pattr ir_root @autorestore 1 @type symbol",
					"varname": "pattr_ir_root"
				}
			},
			{
				"box": {
					"id": "pattr_ir_relpath",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						175,
						558,
						200,
						22
					],
					"text": "pattr ir_relpath @autorestore 1 @type symbol",
					"varname": "pattr_ir_relpath"
				}
			},
			{
				"box": {
					"id": "pre_ir_root",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						420,
						532,
						160,
						22
					],
					"text": "prepend set_ir_root",
					"varname": "pre_ir_root"
				}
			},
			{
				"box": {
					"id": "trim_pfx_toggle_ir",
					"maxclass": "live.toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						1846,
						548,
						14,
						14
					],
					"presentation": 1,
					"presentation_rect": [
						746,
						148,
						14,
						14
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Trim Prefix",
							"parameter_shortname": "TrimIR",
							"parameter_type": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"varname": "trim_pfx_toggle_ir"
				}
			},
			{
				"box": {
					"id": "lbl_trim_ir",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1863,
						548,
						28,
						14
					],
					"presentation": 1,
					"presentation_rect": [
						763,
						148,
						28,
						14
					],
					"text": "Trim",
					"fontsize": 9,
					"varname": "lbl_trim_ir"
				}
			},
			{
				"box": {
					"id": "pre_trim_ir",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						175,
						584,
						200,
						22
					],
					"text": "prepend set_trim_prefix_ir",
					"varname": "pre_trim_ir"
				}
			},
			{
				"box": {
					"id": "ir_cat_menu",
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"patching_rect": [
						662,
						500,
						276,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						664,
						100,
						276,
						22
					],
					"varname": "ir_cat_menu"
				}
			},
			{
				"box": {
					"id": "ir_file_menu",
					"maxclass": "umenu",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"patching_rect": [
						662,
						526,
						276,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						664,
						122,
						276,
						22
					],
					"varname": "ir_file_menu"
				}
			},
			{
				"box": {
					"id": "pre_sel_ir_cat",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						552,
						200,
						22
					],
					"text": "prepend select_ir_category",
					"varname": "pre_sel_ir_cat"
				}
			},
			{
				"box": {
					"id": "pre_sel_ir",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						578,
						150,
						22
					],
					"text": "prepend select_ir",
					"varname": "pre_sel_ir"
				}
			},
			{
				"box": {
					"id": "btn_ir_cat_prev",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1742,
						500,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						642,
						100,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "<",
					"texton": "<",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Cat Prev",
							"parameter_shortname": "IRCatPrv",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_ir_cat_prev"
				}
			},
			{
				"box": {
					"id": "pre_btn_ir_cat_prev",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						604,
						160,
						22
					],
					"text": "prepend prev_ir_cat",
					"varname": "pre_btn_ir_cat_prev"
				}
			},
			{
				"box": {
					"id": "btn_ir_cat_next",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						2040,
						500,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						940,
						100,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": ">",
					"texton": ">",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Cat Next",
							"parameter_shortname": "IRCatNxt",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_ir_cat_next"
				}
			},
			{
				"box": {
					"id": "pre_btn_ir_cat_next",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						630,
						160,
						22
					],
					"text": "prepend next_ir_cat",
					"varname": "pre_btn_ir_cat_next"
				}
			},
			{
				"box": {
					"id": "btn_ir_prev",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						1742,
						522,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						642,
						122,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": "<",
					"texton": "<",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Prev",
							"parameter_shortname": "IRPrev",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_ir_prev"
				}
			},
			{
				"box": {
					"id": "pre_btn_ir_prev",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						656,
						160,
						22
					],
					"text": "prepend prev_ir",
					"varname": "pre_btn_ir_prev"
				}
			},
			{
				"box": {
					"id": "btn_ir_next",
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						2040,
						522,
						22,
						22
					],
					"presentation": 1,
					"presentation_rect": [
						940,
						122,
						22,
						22
					],
					"parameter_enable": 1,
					"mode": 0,
					"text": ">",
					"texton": ">",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Next",
							"parameter_shortname": "IRNext",
							"parameter_type": 2,
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_invisible": 1
						}
					},
					"varname": "btn_ir_next"
				}
			},
			{
				"box": {
					"id": "pre_btn_ir_next",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						682,
						160,
						22
					],
					"text": "prepend next_ir",
					"varname": "pre_btn_ir_next"
				}
			},
			{
				"box": {
					"id": "ir_cat_idx",
					"maxclass": "live.menu",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"bang"
					],
					"patching_rect": [
						940,
						552,
						60,
						22
					],
					"parameter_enable": 1,
					"hidden": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR Cat",
							"parameter_shortname": "IRCat",
							"parameter_type": 2,
							"parameter_enum": [
								"root",
								"1971 Fender Twin Reverb Cabinet with Oxford 12T6-10 IR Collection",
								"Bass Ampeg SVT  8x10",
								"Celestion V30",
								"Empty Classroom",
								"Fender Deluxe Reverb Mix Ready",
								"Lexicon 480L Altiverb",
								"Loose files"
							],
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"varname": "ir_cat_idx"
				}
			},
			{
				"box": {
					"id": "pre_push_ir_cat_idx",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940,
						580,
						240,
						22
					],
					"text": "prepend select_ir_cat_by_push",
					"varname": "pre_push_ir_cat_idx"
				}
			},
			{
				"box": {
					"id": "ir_live_drop",
					"maxclass": "live.drop",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1740,
						400,
						320,
						100
					],
					"presentation": 1,
					"presentation_rect": [
						642,
						0,
						320,
						100
					],
					"parameter_enable": 1,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "IR File Drop",
							"parameter_shortname": "IRDrop",
							"parameter_type": 4,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								""
							]
						}
					},
					"varname": "ir_live_drop"
				}
			},
			{
				"box": {
					"id": "pre_drop_ir",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						710,
						200,
						22
					],
					"text": "prepend load_dropped_ir",
					"varname": "pre_drop_ir"
				}
			},
			{
				"box": {
					"id": "ir_waveform",
					"maxclass": "waveform~",
					"numinlets": 5,
					"numoutlets": 6,
					"outlettype": [
						"float",
						"float",
						"float",
						"float",
						"float",
						"list"
					],
					"patching_rect": [
						1740,
						400,
						320,
						100
					],
					"presentation": 1,
					"presentation_rect": [
						642,
						0,
						320,
						100
					],
					"buffername": "---ir_display",
					"allowdrag": 0,
					"ignoreclick": 1,
					"labels": 0,
					"ruler": 0,
					"vticks": 0,
					"varname": "ir_waveform"
				}
			},
			{
				"box": {
					"id": "push_view",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1200,
						6,
						160,
						22
					],
					"text": "js nam_push_view.js",
					"varname": "push_view"
				}
			},
			{
				"box": {
					"id": "push_live",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1200,
						120,
						70,
						22
					],
					"text": "live.push",
					"varname": "push_live"
				}
			},
			{
				"box": {
					"id": "push_obs",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1260,
						60,
						90,
						22
					],
					"text": "live.observer",
					"varname": "push_obs"
				}
			},
			{
				"box": {
					"id": "push_obj",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1360,
						60,
						80,
						22
					],
					"text": "live.object",
					"varname": "push_obj"
				}
			},
			{
				"box": {
					"id": "pre_push_state",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1260,
						90,
						130,
						22
					],
					"text": "prepend view_state",
					"varname": "pre_push_state"
				}
			},
			{
				"box": {
					"id": "msg_push_irbuf",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1200,
						36,
						110,
						22
					],
					"text": "irbuf ---ir_buf",
					"varname": "msg_push_irbuf"
				}
			},
			{
				"box": {
					"id": "push_abs_out",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1300,
						36,
						40,
						22
					],
					"text": "abs~",
					"varname": "push_abs_out"
				}
			},
			{
				"box": {
					"id": "push_abs_out_r",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1350,
						36,
						40,
						22
					],
					"text": "abs~",
					"varname": "push_abs_out_r"
				}
			},
			{
				"box": {
					"id": "push_max_out",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1300,
						36,
						70,
						22
					],
					"text": "maximum~",
					"varname": "push_max_out"
				}
			},
			{
				"box": {
					"id": "push_peak_in",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						1300,
						36,
						90,
						22
					],
					"text": "peakamp~ 50",
					"varname": "push_peak_in"
				}
			},
			{
				"box": {
					"id": "pre_push_in",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						36,
						110,
						22
					],
					"text": "prepend lvl_in",
					"varname": "pre_push_in"
				}
			},
			{
				"box": {
					"id": "push_peak_out",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						1300,
						36,
						90,
						22
					],
					"text": "peakamp~ 50",
					"varname": "push_peak_out"
				}
			},
			{
				"box": {
					"id": "pre_push_out",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1300,
						36,
						110,
						22
					],
					"text": "prepend lvl_out",
					"varname": "pre_push_out"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"plugin",
						0
					],
					"destination": [
						"sum_lr",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"plugin",
						1
					],
					"destination": [
						"sum_lr",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sum_lr",
						0
					],
					"destination": [
						"half",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"half",
						0
					],
					"destination": [
						"in_gain",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"half",
						0
					],
					"destination": [
						"in_gain",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nodestate",
						0
					],
					"destination": [
						"pre_rehydrate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_rehydrate",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"delay_startup",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"delay_startup",
						0
					],
					"destination": [
						"msg_getall",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_getall",
						0
					],
					"destination": [
						"nodestate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"delay_init_banks",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"delay_init_banks",
						0
					],
					"destination": [
						"msg_init_banks",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_init_banks",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						1
					],
					"destination": [
						"pre_sr_changed",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_sr_changed",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"in_gain",
						0
					],
					"destination": [
						"nam_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						4
					],
					"destination": [
						"nam_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						2
					],
					"destination": [
						"route_nam_latency",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"route_nam_latency",
						0
					],
					"destination": [
						"nam_lat_trig",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_lat_trig",
						1
					],
					"destination": [
						"nam_dry_delay",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_lat_trig",
						0
					],
					"destination": [
						"lat_sum",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"in_gain",
						0
					],
					"destination": [
						"nam_dry_delay",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						3
					],
					"destination": [
						"msg_nam_loaded",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_nam_loaded",
						0
					],
					"destination": [
						"status_msg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						4
					],
					"destination": [
						"pre_nam_error",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_nam_error",
						0
					],
					"destination": [
						"status_msg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						6
					],
					"destination": [
						"status_msg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"half",
						0
					],
					"destination": [
						"bypass_dry_delay",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_dry_delay",
						0
					],
					"destination": [
						"bypass_sel",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_dry_delay",
						0
					],
					"destination": [
						"bypass_sel_r",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_sel",
						0
					],
					"destination": [
						"plugout",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_sel_r",
						0
					],
					"destination": [
						"plugout",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_toggle",
						0
					],
					"destination": [
						"bypass_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_menu",
						0
					],
					"destination": [
						"bypass_setmsg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_setmsg",
						0
					],
					"destination": [
						"bypass_toggle",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"bypass_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_expand_toggle",
						0
					],
					"destination": [
						"collapse_js",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_expand_toggle",
						0
					],
					"destination": [
						"collapse_js",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"collapse_js",
						0
					],
					"destination": [
						"collapse_tp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"collapse_js",
						1
					],
					"destination": [
						"thisdev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_menu",
						0
					],
					"destination": [
						"bypass_plus1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_plus1",
						0
					],
					"destination": [
						"bypass_sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_plus1",
						0
					],
					"destination": [
						"bypass_sel_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"normalize_toggle",
						0
					],
					"destination": [
						"normalize_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"normalize_menu",
						0
					],
					"destination": [
						"normalize_setmsg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"normalize_setmsg",
						0
					],
					"destination": [
						"normalize_toggle",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"normalize_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"normalize_menu",
						0
					],
					"destination": [
						"normalize_prepend",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"normalize_prepend",
						0
					],
					"destination": [
						"nam_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_nam_root",
						0
					],
					"destination": [
						"opendlg_nam",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"opendlg_nam",
						0
					],
					"destination": [
						"pattr_nam_root",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"opendlg_nam",
						0
					],
					"destination": [
						"pre_nam_root",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_nam_root",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_nam_root",
						0
					],
					"destination": [
						"nodestate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"trim_pfx_toggle_nam",
						0
					],
					"destination": [
						"pre_trim_nam",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_trim_nam",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						0
					],
					"destination": [
						"nam_cat_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						1
					],
					"destination": [
						"nam_model_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_cat_menu",
						0
					],
					"destination": [
						"pre_sel_nam_cat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_sel_nam_cat",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_model_menu",
						0
					],
					"destination": [
						"pre_sel_nam_model",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_sel_nam_model",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_cat_prev",
						0
					],
					"destination": [
						"pre_btn_cat_prev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_cat_prev",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_cat_next",
						0
					],
					"destination": [
						"pre_btn_cat_next",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_cat_next",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_model_prev",
						0
					],
					"destination": [
						"pre_btn_model_prev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_model_prev",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_model_next",
						0
					],
					"destination": [
						"pre_btn_model_next",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_model_next",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_cat_idx",
						0
					],
					"destination": [
						"pre_push_nam_cat_idx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_nam_cat_idx",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model0",
						0
					],
					"destination": [
						"pre_push_Model0",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model0",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model1",
						0
					],
					"destination": [
						"pre_push_Model1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model1",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model2",
						0
					],
					"destination": [
						"pre_push_Model2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model2",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model3",
						0
					],
					"destination": [
						"pre_push_Model3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model3",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model4",
						0
					],
					"destination": [
						"pre_push_Model4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model4",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model5",
						0
					],
					"destination": [
						"pre_push_Model5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model5",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model6",
						0
					],
					"destination": [
						"pre_push_Model6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model6",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model7",
						0
					],
					"destination": [
						"pre_push_Model7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model7",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model8",
						0
					],
					"destination": [
						"pre_push_Model8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model8",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model9",
						0
					],
					"destination": [
						"pre_push_Model9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model9",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model10",
						0
					],
					"destination": [
						"pre_push_Model10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model10",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model11",
						0
					],
					"destination": [
						"pre_push_Model11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model11",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model12",
						0
					],
					"destination": [
						"pre_push_Model12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model12",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model13",
						0
					],
					"destination": [
						"pre_push_Model13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model13",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model14",
						0
					],
					"destination": [
						"pre_push_Model14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model14",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model15",
						0
					],
					"destination": [
						"pre_push_Model15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model15",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model16",
						0
					],
					"destination": [
						"pre_push_Model16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model16",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"Model17",
						0
					],
					"destination": [
						"pre_push_Model17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_Model17",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile0",
						0
					],
					"destination": [
						"pre_push_IRFile0",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile0",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile1",
						0
					],
					"destination": [
						"pre_push_IRFile1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile1",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile2",
						0
					],
					"destination": [
						"pre_push_IRFile2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile2",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile3",
						0
					],
					"destination": [
						"pre_push_IRFile3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile3",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile4",
						0
					],
					"destination": [
						"pre_push_IRFile4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile4",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile5",
						0
					],
					"destination": [
						"pre_push_IRFile5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile5",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile6",
						0
					],
					"destination": [
						"pre_push_IRFile6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile6",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"IRFile7",
						0
					],
					"destination": [
						"pre_push_IRFile7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_IRFile7",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"live_banks",
						0
					],
					"destination": [
						"print_banks",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_live_drop",
						0
					],
					"destination": [
						"pre_drop_nam",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_drop_nam",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_dry_delay",
						0
					],
					"destination": [
						"ng_trigger",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						0
					],
					"destination": [
						"ng_gain",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						1
					],
					"destination": [
						"ng_gain_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ng_trigger",
						1
					],
					"destination": [
						"ng_gain",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ng_trigger",
						1
					],
					"destination": [
						"ng_gain_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						0
					],
					"destination": [
						"gate_sel",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_ext",
						1
					],
					"destination": [
						"gate_sel_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ng_gain",
						0
					],
					"destination": [
						"gate_sel",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ng_gain_r",
						0
					],
					"destination": [
						"gate_sel_r",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_thresh_dial",
						0
					],
					"destination": [
						"pre_gate_thresh",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_gate_thresh",
						0
					],
					"destination": [
						"ng_trigger",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_toggle",
						0
					],
					"destination": [
						"gate_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_menu",
						0
					],
					"destination": [
						"gate_on_setmsg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_setmsg",
						0
					],
					"destination": [
						"gate_on_toggle",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"gate_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_menu",
						0
					],
					"destination": [
						"gate_on_plus1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_plus1",
						0
					],
					"destination": [
						"gate_sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_on_plus1",
						0
					],
					"destination": [
						"gate_sel_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_dry_delay",
						0
					],
					"destination": [
						"nam_dry_mul",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_sel",
						0
					],
					"destination": [
						"nam_wet_mul",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"gate_sel_r",
						0
					],
					"destination": [
						"nam_wet_mul_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_dial",
						0
					],
					"destination": [
						"nam_blend_div",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_div",
						0
					],
					"destination": [
						"nam_blend_inv",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_div",
						0
					],
					"destination": [
						"nam_wet_mul",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_div",
						0
					],
					"destination": [
						"nam_wet_mul_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_inv",
						0
					],
					"destination": [
						"nam_dry_mul",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_dry_mul",
						0
					],
					"destination": [
						"nam_blend_sum",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_wet_mul",
						0
					],
					"destination": [
						"nam_blend_sum",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_dry_mul",
						0
					],
					"destination": [
						"nam_blend_sum_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_wet_mul_r",
						0
					],
					"destination": [
						"nam_blend_sum_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_sum",
						0
					],
					"destination": [
						"out_gain",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"nam_blend_sum_r",
						0
					],
					"destination": [
						"out_gain",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"out_gain",
						0
					],
					"destination": [
						"tone_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"out_gain",
						1
					],
					"destination": [
						"tone_ext",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_ext",
						2
					],
					"destination": [
						"eq_curve_jsui",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"out_gain",
						0
					],
					"destination": [
						"tone_sel",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"out_gain",
						1
					],
					"destination": [
						"tone_sel_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_ext",
						0
					],
					"destination": [
						"tone_sel",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_ext",
						1
					],
					"destination": [
						"tone_sel_r",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bass_dial",
						0
					],
					"destination": [
						"pre_bass",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_bass",
						0
					],
					"destination": [
						"tone_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mid_dial",
						0
					],
					"destination": [
						"pre_mid",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_mid",
						0
					],
					"destination": [
						"tone_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"treble_dial",
						0
					],
					"destination": [
						"pre_treble",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_treble",
						0
					],
					"destination": [
						"tone_ext",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_on_toggle",
						0
					],
					"destination": [
						"tone_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_on_menu",
						0
					],
					"destination": [
						"tone_on_setmsg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_on_setmsg",
						0
					],
					"destination": [
						"tone_on_toggle",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"tone_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_on_menu",
						0
					],
					"destination": [
						"tonestack_on_plus1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tonestack_on_plus1",
						0
					],
					"destination": [
						"tone_sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tonestack_on_plus1",
						0
					],
					"destination": [
						"tone_sel_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						5
					],
					"destination": [
						"ir_buf",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_buf",
						1
					],
					"destination": [
						"msg_irdisplay_process",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_irdisplay_process",
						0
					],
					"destination": [
						"irdisplay_obj",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"irdisplay_obj",
						0
					],
					"destination": [
						"msg_set_waveform_display",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_set_waveform_display",
						0
					],
					"destination": [
						"ir_waveform",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lb_irconv",
						0
					],
					"destination": [
						"msg_set_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_buf",
						1
					],
					"destination": [
						"msg_set_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_set_ir",
						0
					],
					"destination": [
						"mconv",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_sel",
						0
					],
					"destination": [
						"mconv",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_sel_r",
						0
					],
					"destination": [
						"mconv",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_sel",
						0
					],
					"destination": [
						"ir_blend_dry_delay",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"tone_sel_r",
						0
					],
					"destination": [
						"ir_blend_dry_delay_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_dry_delay",
						0
					],
					"destination": [
						"ir_dry_mul",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_dry_delay_r",
						0
					],
					"destination": [
						"ir_dry_mul_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mconv",
						0
					],
					"destination": [
						"ir_norm",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mconv",
						1
					],
					"destination": [
						"ir_norm_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						7
					],
					"destination": [
						"ir_norm",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						7
					],
					"destination": [
						"ir_norm_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_norm",
						0
					],
					"destination": [
						"ir_wet_mul",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_norm_r",
						0
					],
					"destination": [
						"ir_wet_mul_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_dial",
						0
					],
					"destination": [
						"ir_blend_div",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_div",
						0
					],
					"destination": [
						"ir_blend_inv",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_div",
						0
					],
					"destination": [
						"ir_wet_mul",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_div",
						0
					],
					"destination": [
						"ir_wet_mul_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_inv",
						0
					],
					"destination": [
						"ir_dry_mul",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_inv",
						0
					],
					"destination": [
						"ir_dry_mul_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_dry_mul",
						0
					],
					"destination": [
						"ir_blend_sum",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_wet_mul",
						0
					],
					"destination": [
						"ir_blend_sum",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_dry_mul_r",
						0
					],
					"destination": [
						"ir_blend_sum_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_wet_mul_r",
						0
					],
					"destination": [
						"ir_blend_sum_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_dry_delay",
						0
					],
					"destination": [
						"ir_sel",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_dry_delay_r",
						0
					],
					"destination": [
						"ir_sel_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_sum",
						0
					],
					"destination": [
						"ir_sel",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_blend_sum_r",
						0
					],
					"destination": [
						"ir_sel_r",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_toggle",
						0
					],
					"destination": [
						"ir_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_menu",
						0
					],
					"destination": [
						"ir_on_setmsg",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_setmsg",
						0
					],
					"destination": [
						"ir_on_toggle",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"ir_on_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_menu",
						0
					],
					"destination": [
						"ir_on_plus1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_plus1",
						0
					],
					"destination": [
						"ir_sel",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_on_plus1",
						0
					],
					"destination": [
						"ir_sel_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_sel",
						0
					],
					"destination": [
						"dc_lp",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_sel",
						0
					],
					"destination": [
						"dc_block",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dc_lp",
						0
					],
					"destination": [
						"dc_block",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dc_block",
						0
					],
					"destination": [
						"bypass_sel",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_sel_r",
						0
					],
					"destination": [
						"dc_lp_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_sel_r",
						0
					],
					"destination": [
						"dc_block_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dc_lp_r",
						0
					],
					"destination": [
						"dc_block_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"dc_block_r",
						0
					],
					"destination": [
						"bypass_sel_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"mconv",
						2
					],
					"destination": [
						"route_latency",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"route_latency",
						0
					],
					"destination": [
						"unpack_lat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"unpack_lat",
						0
					],
					"destination": [
						"lat_trig",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_trig",
						2
					],
					"destination": [
						"ir_blend_dry_delay",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_trig",
						2
					],
					"destination": [
						"ir_blend_dry_delay_r",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_trig",
						1
					],
					"destination": [
						"lat_sum",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_trig",
						0
					],
					"destination": [
						"lat_sum",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_sum",
						0
					],
					"destination": [
						"lat_total_trig",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_total_trig",
						1
					],
					"destination": [
						"msg_latency",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_latency",
						0
					],
					"destination": [
						"lat_defer",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_defer",
						0
					],
					"destination": [
						"thisdev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"lat_total_trig",
						0
					],
					"destination": [
						"bypass_dry_delay",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						5
					],
					"destination": [
						"route_read_sfinfo",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"route_read_sfinfo",
						0
					],
					"destination": [
						"pre_open_sfinfo",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_open_sfinfo",
						0
					],
					"destination": [
						"sfinfo_dur",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sfinfo_dur",
						3
					],
					"destination": [
						"div_ms",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"div_ms",
						0
					],
					"destination": [
						"sprintf_dur",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"sprintf_dur",
						0
					],
					"destination": [
						"pre_set_dur",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_set_dur",
						0
					],
					"destination": [
						"dur_display",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_ir_root",
						0
					],
					"destination": [
						"opendlg_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"opendlg_ir",
						0
					],
					"destination": [
						"pattr_ir_root",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"opendlg_ir",
						0
					],
					"destination": [
						"pre_ir_root",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_ir_root",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_ir_root",
						0
					],
					"destination": [
						"nodestate",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"trim_pfx_toggle_ir",
						0
					],
					"destination": [
						"pre_trim_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_trim_ir",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						2
					],
					"destination": [
						"ir_cat_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						3
					],
					"destination": [
						"ir_file_menu",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_cat_menu",
						0
					],
					"destination": [
						"pre_sel_ir_cat",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_sel_ir_cat",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_file_menu",
						0
					],
					"destination": [
						"pre_sel_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_sel_ir",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_ir_cat_prev",
						0
					],
					"destination": [
						"pre_btn_ir_cat_prev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_ir_cat_prev",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_ir_cat_next",
						0
					],
					"destination": [
						"pre_btn_ir_cat_next",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_ir_cat_next",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_ir_prev",
						0
					],
					"destination": [
						"pre_btn_ir_prev",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_ir_prev",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"btn_ir_next",
						0
					],
					"destination": [
						"pre_btn_ir_next",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_btn_ir_next",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_cat_idx",
						0
					],
					"destination": [
						"pre_push_ir_cat_idx",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_ir_cat_idx",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_live_drop",
						0
					],
					"destination": [
						"pre_drop_ir",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_drop_ir",
						0
					],
					"destination": [
						"jsloader",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_view",
						0
					],
					"destination": [
						"push_live",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_view",
						1
					],
					"destination": [
						"push_obs",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_view",
						2
					],
					"destination": [
						"push_obs",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_view",
						1
					],
					"destination": [
						"push_obj",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_view",
						3
					],
					"destination": [
						"push_obj",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"thisdev",
						0
					],
					"destination": [
						"push_view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_obs",
						0
					],
					"destination": [
						"pre_push_state",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_state",
						0
					],
					"destination": [
						"push_view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"jsloader",
						8
					],
					"destination": [
						"push_view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"ir_buf",
						1
					],
					"destination": [
						"msg_push_irbuf",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"msg_push_irbuf",
						0
					],
					"destination": [
						"push_view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_sel",
						0
					],
					"destination": [
						"push_abs_out",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"bypass_sel_r",
						0
					],
					"destination": [
						"push_abs_out_r",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_abs_out",
						0
					],
					"destination": [
						"push_max_out",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_abs_out_r",
						0
					],
					"destination": [
						"push_max_out",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"half",
						0
					],
					"destination": [
						"push_peak_in",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_peak_in",
						0
					],
					"destination": [
						"pre_push_in",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_in",
						0
					],
					"destination": [
						"push_view",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_max_out",
						0
					],
					"destination": [
						"push_peak_out",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"push_peak_out",
						0
					],
					"destination": [
						"pre_push_out",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"pre_push_out",
						0
					],
					"destination": [
						"push_view",
						0
					]
				}
			}
		],
		"parameters": {
			"in_gain": [
				"Input",
				"In",
				0
			],
			"out_gain": [
				"NAM Out",
				"Out",
				0
			],
			"bypass_toggle": [
				"Bypass UI",
				"BypUI",
				0
			],
			"bypass_menu": [
				"Bypass",
				"Byp",
				0
			],
			"tone_expand_toggle": [
				"Tone Section",
				"Tone",
				0
			],
			"ir_expand_toggle": [
				"IR Section",
				"IR",
				0
			],
			"normalize_toggle": [
				"Normalize UI",
				"NrmUI",
				0
			],
			"normalize_menu": [
				"Normalize",
				"Nrm",
				0
			],
			"btn_nam_root": [
				"Set NAM Root",
				"NAMRoot",
				0
			],
			"trim_pfx_toggle_nam": [
				"NAM Trim Prefix",
				"TrimNAM",
				0
			],
			"btn_cat_prev": [
				"Cat Prev",
				"CatPrev",
				0
			],
			"btn_cat_next": [
				"Cat Next",
				"CatNext",
				0
			],
			"btn_model_prev": [
				"Model Prev",
				"ModPrev",
				0
			],
			"btn_model_next": [
				"Model Next",
				"ModNext",
				0
			],
			"nam_cat_idx": [
				"NAM Cat",
				"NamCat",
				0
			],
			"Model0": [
				"NAM Model 0",
				"Model0",
				0
			],
			"Model1": [
				"NAM Model 1",
				"Model1",
				0
			],
			"Model2": [
				"NAM Model 2",
				"Model2",
				0
			],
			"Model3": [
				"NAM Model 3",
				"Model3",
				0
			],
			"Model4": [
				"NAM Model 4",
				"Model4",
				0
			],
			"Model5": [
				"NAM Model 5",
				"Model5",
				0
			],
			"Model6": [
				"NAM Model 6",
				"Model6",
				0
			],
			"Model7": [
				"NAM Model 7",
				"Model7",
				0
			],
			"Model8": [
				"NAM Model 8",
				"Model8",
				0
			],
			"Model9": [
				"NAM Model 9",
				"Model9",
				0
			],
			"Model10": [
				"NAM Model 10",
				"Model10",
				0
			],
			"Model11": [
				"NAM Model 11",
				"Model11",
				0
			],
			"Model12": [
				"NAM Model 12",
				"Model12",
				0
			],
			"Model13": [
				"NAM Model 13",
				"Model13",
				0
			],
			"Model14": [
				"NAM Model 14",
				"Model14",
				0
			],
			"Model15": [
				"NAM Model 15",
				"Model15",
				0
			],
			"Model16": [
				"NAM Model 16",
				"Model16",
				0
			],
			"Model17": [
				"NAM Model 17",
				"Model17",
				0
			],
			"IRFile0": [
				"IR File 0",
				"IRFile0",
				0
			],
			"IRFile1": [
				"IR File 1",
				"IRFile1",
				0
			],
			"IRFile2": [
				"IR File 2",
				"IRFile2",
				0
			],
			"IRFile3": [
				"IR File 3",
				"IRFile3",
				0
			],
			"IRFile4": [
				"IR File 4",
				"IRFile4",
				0
			],
			"IRFile5": [
				"IR File 5",
				"IRFile5",
				0
			],
			"IRFile6": [
				"IR File 6",
				"IRFile6",
				0
			],
			"IRFile7": [
				"IR File 7",
				"IRFile7",
				0
			],
			"nam_live_drop": [
				"NAM Drop",
				"Drop",
				0
			],
			"gate_thresh_dial": [
				"Noise Gate Threshold",
				"Gate",
				0
			],
			"gate_on_toggle": [
				"Gate On UI",
				"GateUI",
				0
			],
			"gate_on_menu": [
				"Noise Gate On",
				"GateOn",
				0
			],
			"nam_blend_dial": [
				"NAM Dry/Wet",
				"NAM",
				0
			],
			"bass_dial": [
				"Bass",
				"Bass",
				0
			],
			"mid_dial": [
				"Mid",
				"Mid",
				0
			],
			"treble_dial": [
				"Treble",
				"Trbl",
				0
			],
			"tone_on_toggle": [
				"Tone Stack On UI",
				"EQUI",
				0
			],
			"tone_on_menu": [
				"Tone Stack On",
				"EQOn",
				0
			],
			"ir_blend_dial": [
				"IR Dry/Wet",
				"IR",
				0
			],
			"ir_on_toggle": [
				"IR On UI",
				"IRUI",
				0
			],
			"ir_on_menu": [
				"IR On",
				"IROn",
				0
			],
			"btn_ir_root": [
				"Set IR Root",
				"IRRoot",
				0
			],
			"trim_pfx_toggle_ir": [
				"IR Trim Prefix",
				"TrimIR",
				0
			],
			"btn_ir_cat_prev": [
				"IR Cat Prev",
				"IRCatPrv",
				0
			],
			"btn_ir_cat_next": [
				"IR Cat Next",
				"IRCatNxt",
				0
			],
			"btn_ir_prev": [
				"IR Prev",
				"IRPrev",
				0
			],
			"btn_ir_next": [
				"IR Next",
				"IRNext",
				0
			],
			"ir_cat_idx": [
				"IR Cat",
				"IRCat",
				0
			],
			"ir_live_drop": [
				"IR File Drop",
				"IRDrop",
				0
			],
			"parameterbanks": {
				"0": {
					"index": 0,
					"name": "NAM",
					"parameters": [
						"NAM Cat",
						"NAM Model 0",
						"NAM Dry/Wet",
						"IR Cat",
						"IR File 0",
						"IR Dry/Wet",
						"Noise Gate Threshold",
						"Noise Gate On"
					],
					"buttons": [
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-"
					]
				},
				"1": {
					"index": 1,
					"name": "Tone",
					"parameters": [
						"Input",
						"NAM Out",
						"Bass",
						"Mid",
						"Treble",
						"Tone Stack On",
						"IR On",
						"Bypass"
					],
					"buttons": [
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-",
						"-"
					]
				}
			},
			"inherited_shortname": 1
		},
		"dependency_cache": [],
		"autosave": 0
	}
}