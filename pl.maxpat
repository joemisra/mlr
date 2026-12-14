{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 1,
      "revision": 4,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      229.0,
      276.0,
      1121.0,
      700.0
    ],
    "boxes": [
      { "box": { "id": "position-valid", "maxclass": "newobj", "text": ">= 2", "patching_rect": [ 930.0, 705.0, 42.0, 22.0 ] } },
      { "box": { "id": "position-gate", "maxclass": "newobj", "text": "gate", "patching_rect": [ 930.0, 740.0, 42.0, 22.0 ] } },
      {
        "box": {
          "id": "obj-phasecut",
          "maxclass": "newobj",
          "text": "mlr_phase_cut #1",
          "numinlets": 7,
          "numoutlets": 2,
          "patching_rect": [
            560,
            650,
            180,
            22
          ]
        }
      },
      {
        "box": {
          "id": "obj-phase-source",
          "maxclass": "newobj",
          "text": "sprintf %sfile",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            560,
            620,
            180,
            22
          ]
        }
      },
      {
        "box": {
          "fontsize": 10.0,
          "id": "obj-138",
          "linecount": 5,
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            265.3333412408829,
            -59.33333510160446,
            133.0,
            62.0
          ],
          "text": "the function chUpdateCollEvent sends this any time the coll for a track in the group is updated"
        }
      },
      {
        "box": {
          "id": "obj-130",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            239.0,
            -59.0,
            24.0,
            24.0
          ]
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-137",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            239.0,
            -94.0,
            66.0,
            19.0
          ],
          "text": "r #1[ch]update"
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "blinkcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "id": "obj-135",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            921.0,
            491.0,
            24.0,
            24.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "format": 6,
          "id": "obj-131",
          "maxclass": "flonum",
          "maximum": 2181.8367346938776,
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            877.0,
            541.0,
            103.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "color": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "id": "obj-132",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            877.0,
            498.5,
            29.5,
            22.0
          ],
          "text": "+ 0."
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "format": 6,
          "id": "obj-133",
          "maxclass": "flonum",
          "maximum": 20000.0,
          "minimum": 0.0,
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            887.5,
            461.5,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "format": 6,
          "id": "obj-129",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            732.0,
            550.5,
            103.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "color": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "id": "obj-127",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            732.0,
            499.0,
            29.5,
            22.0
          ],
          "text": "+ 0."
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "format": 6,
          "id": "obj-126",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            742.5,
            461.5,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-125",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            328.0,
            654.0,
            69.0,
            22.0
          ],
          "text": "prepend #1"
        }
      },
      {
        "box": {
          "id": "obj-124",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            364.5,
            754.0,
            53.0,
            22.0
          ],
          "text": "s givpos"
        }
      },
      {
        "box": {
          "format": 6,
          "id": "obj-123",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            116.5,
            484.5,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-114",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            733.0,
            295.0,
            81.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "id": "obj-121",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            104.5,
            455.0,
            74.0,
            20.0
          ],
          "text": "phase offset"
        }
      },
      {
        "box": {
          "id": "obj-117",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            106.5,
            393.5,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "format": 6,
          "id": "obj-122",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            679.0,
            202.0,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "format": 6,
          "id": "obj-120",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            623.0,
            200.5,
            50.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-118",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            560.0,
            65.0,
            150.0,
            20.0
          ],
          "text": "random offset"
        }
      },
      {
        "box": {
          "id": "obj-116",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            530.0,
            63.0,
            24.0,
            24.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-115",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            337.5,
            569.0,
            24.0,
            24.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-113",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            337.5,
            540.0,
            107.0,
            22.0
          ],
          "text": "r #1[ch]timestretch"
        }
      },
      {
        "box": {
          "id": "obj-112",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            560.0,
            498.0,
            127.0,
            22.0
          ],
          "text": "s~ #1[ch]groovephase"
        }
      },
      {
        "box": {
          "id": "obj-110",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            560.0,
            584.0,
            127.0,
            22.0
          ],
          "text": "s~ #1[ch]groovespeed"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.49411764705882355,
            0.0,
            1.0
          ],
          "id": "obj-111",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            73.0,
            454.0,
            29.5,
            22.0
          ],
          "text": "+ 0."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-1",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ],
          "patching_rect": [
            204.0,
            446.0,
            40.0,
            19.0
          ],
          "text": "fade"
        }
      },
      {
        "box": {
          "id": "obj-channel-strip",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ],
          "patching_rect": [
            272.0,
            464.0,
            104.0,
            22.0
          ],
          "text": "channel_strip #1"
        }
      },
      {
        "box": {
          "id": "obj-plugin-rack",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ],
          "patching_rect": [
            272.0,
            498.0,
            118.0,
            22.0
          ],
          "text": "mlr_plugin_rack #1"
        }
      },
      {
        "box": {
          "comment": "",
          "id": "obj-2",
          "index": 3,
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            148.0,
            657.5,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-3",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            503.0,
            24.0,
            29.0,
            19.0
          ],
          "text": "gate"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-4",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            539.0,
            -3.0,
            31.0,
            19.0
          ],
          "text": "== 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-5",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            544.0,
            -32.0,
            41.0,
            19.0
          ],
          "text": "r kmod"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-6",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            130.0,
            228.0,
            21.0,
            19.0
          ],
          "text": "t 0"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            320.0,
            23.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-8",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            363.0,
            21.0,
            57.0,
            19.0
          ],
          "text": "s #1[pl]on"
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-9",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            228.0,
            209.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-10",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            218.0,
            151.0,
            27.0,
            19.0
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-11",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            151.5,
            122.0,
            38.0,
            19.0
          ],
          "text": "gate 2"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-12",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            151.5,
            93.0,
            27.0,
            19.0
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-13",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            422.0,
            -44.0,
            55.0,
            19.0
          ],
          "text": "set $1 0 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-14",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            443.0,
            -75.0,
            27.0,
            19.0
          ],
          "text": "- 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-15",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            444.0,
            -105.0,
            65.0,
            19.0
          ],
          "text": "loadmess #1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-16",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            340.0,
            -45.0,
            40.0,
            19.0
          ],
          "text": "7 0 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-17",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            368.0,
            -3.0,
            69.0,
            19.0
          ],
          "text": "s [box]output"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            333.0,
            -125.0,
            49.0,
            19.0
          ],
          "text": "route #1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-19",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            215.0,
            -171.0,
            52.0,
            19.0
          ],
          "text": "#1 $1 $2"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-20",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            345.0,
            -158.0,
            70.0,
            19.0
          ],
          "text": "r pattern_out"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-21",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            228.0,
            -144.0,
            64.0,
            19.0
          ],
          "text": "s pattern_in"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-22",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            20.0,
            -203.0,
            64.0,
            19.0
          ],
          "text": "r [mlr]start"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-23",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            159.0,
            202.0,
            60.0,
            19.0
          ],
          "text": "r [mlr]stop"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-24",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            73.0,
            -168.0,
            35.0,
            19.0
          ],
          "text": "zl reg"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-25",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            97.0,
            574.0,
            59.0,
            19.0
          ],
          "text": "loadmess 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-26",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            269.0,
            562.0,
            35.0,
            19.0
          ],
          "text": "$1 10"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-27",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ],
          "patching_rect": [
            261.0,
            605.0,
            31.0,
            19.0
          ],
          "text": "line~"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-28",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            224.0,
            637.0,
            27.0,
            19.0
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-29",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            189.0,
            639.0,
            27.0,
            19.0
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "comment": "",
          "id": "obj-30",
          "index": 2,
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            328.0,
            452.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "comment": "",
          "id": "obj-31",
          "index": 1,
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            62.5,
            657.5,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-32",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            62.0,
            552.0,
            77.0,
            19.0
          ],
          "text": "r #1[box]mute"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-33",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            138.0,
            181.0,
            65.0,
            19.0
          ],
          "text": "r #1[pl]stop"
        }
      },
      {
        "box": {
          "comment": "",
          "id": "obj-34",
          "index": 2,
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            104.5,
            657.5,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-35",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            488.0,
            413.0,
            141.0,
            19.0
          ],
          "text": "sprintf set \\; %s[ch]pos \\$1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-36",
          "linecount": 2,
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            415.0,
            509.0,
            63.0,
            29.0
          ],
          "text": ";\r3[ch]pos $1"
        }
      },
      {
        "box": {
          "comment": "",
          "id": "obj-37",
          "index": 1,
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            238.0,
            488.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-38",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            114.0,
            40.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-39",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            174.0,
            46.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "id": "obj-40",
          "inc": 1.071519017219543,
          "interpinlet": 1,
          "maxclass": "gain~",
          "multichannelvariant": 0,
          "numinlets": 2,
          "numoutlets": 2,
          "orientation": 2,
          "outlettype": [
            "signal",
            ""
          ],
          "parameter_enable": 0,
          "patching_rect": [
            222.0,
            498.0,
            22.0,
            108.0
          ],
          "scale": 7.943210124969482
        }
      },
      {
        "box": {
          "id": "obj-41",
          "inc": 1.071519017219543,
          "interpinlet": 1,
          "maxclass": "gain~",
          "multichannelvariant": 0,
          "numinlets": 2,
          "numoutlets": 2,
          "orientation": 2,
          "outlettype": [
            "signal",
            ""
          ],
          "parameter_enable": 0,
          "patching_rect": [
            197.0,
            498.0,
            22.0,
            108.0
          ],
          "scale": 7.943210124969482
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-42",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            73.0,
            431.0,
            27.0,
            19.0
          ],
          "text": "+ 0."
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-43",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            22.0,
            463.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-44",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            114.0,
            527.0,
            55.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-45",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            19.0,
            408.0,
            27.0,
            19.0
          ],
          "text": "+ 0."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-46",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            76.0,
            377.0,
            27.0,
            19.0
          ],
          "text": "- 1."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-47",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            73.0,
            509.0,
            27.0,
            19.0
          ],
          "text": "* 0."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-48",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            154.0,
            395.0,
            27.0,
            19.0
          ],
          "text": "/ 16."
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            109.0,
            310.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-50",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            76.0,
            350.0,
            52.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-51",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            27.0,
            364.0,
            32.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-52",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            76.0,
            308.0,
            27.0,
            19.0
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-53",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "float"
          ],
          "patching_rect": [
            55.0,
            250.0,
            27.0,
            19.0
          ],
          "text": "t f f"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-54",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            72.0,
            283.0,
            32.0,
            19.0
          ],
          "text": "> 0.4"
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontface": 0,
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-55",
          "interval": 20.0,
          "maxclass": "number~",
          "mode": 2,
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "float"
          ],
          "patching_rect": [
            63.0,
            215.0,
            39.0,
            19.0
          ],
          "sig": 0.0,
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-56",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              134.0,
              164.0,
              546.0,
              402.0
            ],
            "boxes": [
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "bang",
                    ""
                  ],
                  "patching_rect": [
                    61.0,
                    215.0,
                    35.0,
                    19.0
                  ],
                  "text": "sel -1"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-2",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    264.0,
                    119.0,
                    19.0,
                    19.0
                  ],
                  "text": "-1"
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "button",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "parameter_enable": 0,
                  "patching_rect": [
                    404.0,
                    81.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-4",
                  "index": 1,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    70.0,
                    290.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-5",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    65.0,
                    164.0,
                    27.0,
                    19.0
                  ],
                  "text": "+"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "",
                    "int",
                    "int"
                  ],
                  "patching_rect": [
                    64.0,
                    187.0,
                    40.0,
                    19.0
                  ],
                  "text": "change"
                }
              },
              {
                "box": {
                  "bgcolor": [
                    0.866666666666667,
                    0.866666666666667,
                    0.866666666666667,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-7",
                  "maxclass": "number",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "bang"
                  ],
                  "parameter_enable": 0,
                  "patching_rect": [
                    60.0,
                    241.0,
                    35.0,
                    19.0
                  ],
                  "textcolor": [
                    0.0,
                    0.0,
                    0.0,
                    1.0
                  ],
                  "triscale": 0.9
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-8",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "float"
                  ],
                  "patching_rect": [
                    63.0,
                    142.0,
                    27.0,
                    19.0
                  ],
                  "text": "* 0."
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "bang",
                    "int"
                  ],
                  "patching_rect": [
                    400.0,
                    158.0,
                    27.0,
                    19.0
                  ],
                  "text": "t b i"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-10",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    434.0,
                    158.0,
                    27.0,
                    19.0
                  ],
                  "text": "i"
                }
              },
              {
                "box": {
                  "bgcolor": [
                    0.866666666666667,
                    0.866666666666667,
                    0.866666666666667,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-11",
                  "maxclass": "number",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "bang"
                  ],
                  "parameter_enable": 0,
                  "patching_rect": [
                    406.0,
                    229.0,
                    35.0,
                    19.0
                  ],
                  "textcolor": [
                    0.0,
                    0.0,
                    0.0,
                    1.0
                  ],
                  "triscale": 0.9
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-12",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    415.0,
                    190.0,
                    27.0,
                    19.0
                  ],
                  "text": "-"
                }
              },
              {
                "box": {
                  "bgcolor": [
                    0.866666666666667,
                    0.866666666666667,
                    0.866666666666667,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-13",
                  "maxclass": "number",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "bang"
                  ],
                  "parameter_enable": 0,
                  "patching_rect": [
                    420.0,
                    116.0,
                    35.0,
                    19.0
                  ],
                  "textcolor": [
                    0.0,
                    0.0,
                    0.0,
                    1.0
                  ],
                  "triscale": 0.9
                }
              },
              {
                "box": {
                  "bgcolor": [
                    0.866666666666667,
                    0.866666666666667,
                    0.866666666666667,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-14",
                  "maxclass": "number",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "bang"
                  ],
                  "parameter_enable": 0,
                  "patching_rect": [
                    373.0,
                    119.0,
                    35.0,
                    19.0
                  ],
                  "textcolor": [
                    0.0,
                    0.0,
                    0.0,
                    1.0
                  ],
                  "triscale": 0.9
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-15",
                  "index": 3,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    436.0,
                    45.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-16",
                  "index": 2,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    292.0,
                    46.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-17",
                  "index": 1,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    "float"
                  ],
                  "patching_rect": [
                    29.0,
                    41.0,
                    15.0,
                    15.0
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "source": [
                    "obj-1",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-12",
                    0
                  ],
                  "source": [
                    "obj-10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-8",
                    1
                  ],
                  "source": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-11",
                    0
                  ],
                  "source": [
                    "obj-12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-10",
                    1
                  ],
                  "source": [
                    "obj-13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "source": [
                    "obj-14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-13",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "obj-15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-3",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "obj-15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-14",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "obj-16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-5",
                    1
                  ],
                  "order": 1,
                  "source": [
                    "obj-16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "source": [
                    "obj-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-6",
                    0
                  ],
                  "source": [
                    "obj-2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-2",
                    0
                  ],
                  "source": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-6",
                    0
                  ],
                  "source": [
                    "obj-5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-1",
                    0
                  ],
                  "source": [
                    "obj-6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    0
                  ],
                  "source": [
                    "obj-7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-5",
                    0
                  ],
                  "source": [
                    "obj-8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-10",
                    0
                  ],
                  "source": [
                    "obj-9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-12",
                    1
                  ],
                  "source": [
                    "obj-9",
                    1
                  ]
                }
              }
            ]
          },
          "patching_rect": [
            404.0,
            408.0,
            40.0,
            19.0
          ],
          "text": "p pos"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            484.0,
            188.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-58",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            475.0,
            156.0,
            30.0,
            19.0
          ],
          "text": "0 $1"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-59",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              137.0,
              267.0,
              491.0,
              478.0
            ],
            "boxes": [
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    304.0,
                    332.0,
                    89.0,
                    19.0
                  ],
                  "text": "s #1[box]rowPos"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    326.0,
                    175.0,
                    65.0,
                    19.0
                  ],
                  "text": "r #1[pl]stop"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    212.0,
                    170.0,
                    27.0,
                    19.0
                  ],
                  "text": "- 1"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    325.0,
                    224.0,
                    35.0,
                    19.0
                  ],
                  "text": "zl reg"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-5",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "int",
                    "bang"
                  ],
                  "patching_rect": [
                    126.0,
                    168.0,
                    27.0,
                    19.0
                  ],
                  "text": "t i b"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "int",
                    "int",
                    "int"
                  ],
                  "patching_rect": [
                    326.0,
                    252.0,
                    65.0,
                    19.0
                  ],
                  "text": "unpack 0 0 0"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-7",
                  "maxclass": "newobj",
                  "numinlets": 3,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    327.0,
                    291.0,
                    55.0,
                    19.0
                  ],
                  "text": "pack 0 0 0"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-8",
                  "maxclass": "newobj",
                  "numinlets": 3,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    127.0,
                    256.0,
                    55.0,
                    19.0
                  ],
                  "text": "pack 0 0 1"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    202.0,
                    352.0,
                    69.0,
                    19.0
                  ],
                  "text": "s [box]output"
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-10",
                  "index": 2,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    307.0,
                    39.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-11",
                  "index": 1,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    82.0,
                    43.0,
                    15.0,
                    15.0
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "obj-3",
                    0
                  ],
                  "source": [
                    "obj-10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-5",
                    0
                  ],
                  "source": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    0
                  ],
                  "source": [
                    "obj-2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-8",
                    1
                  ],
                  "source": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-6",
                    0
                  ],
                  "source": [
                    "obj-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    0
                  ],
                  "source": [
                    "obj-5",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "source": [
                    "obj-5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-7",
                    1
                  ],
                  "source": [
                    "obj-6",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "source": [
                    "obj-6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-1",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "obj-7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "obj-7",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-1",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "obj-8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    1
                  ],
                  "order": 0,
                  "source": [
                    "obj-8",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "order": 2,
                  "source": [
                    "obj-8",
                    0
                  ]
                }
              }
            ]
          },
          "patching_rect": [
            504.0,
            542.5,
            33.0,
            19.0
          ],
          "text": "p box"
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-60",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            409.0,
            454.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-61",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            151.5,
            -94.0,
            65.0,
            19.0
          ],
          "text": "r [mlr]reset"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-62",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "int"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 1,
              "revision": 4,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              134.0,
              164.0,
              396.0,
              296.0
            ],
            "boxes": [
              {
                "box": {
                  "comment": "",
                  "id": "obj-1",
                  "index": 2,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    161.0,
                    243.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-2",
                  "index": 1,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    116.0,
                    243.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "",
                  "id": "obj-3",
                  "index": 1,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    77.0,
                    87.0,
                    15.0,
                    15.0
                  ]
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "bang",
                    ""
                  ],
                  "patching_rect": [
                    130.0,
                    127.0,
                    27.0,
                    19.0
                  ],
                  "text": "sel"
                }
              },
              {
                "box": {
                  "color": [
                    0.8,
                    0.611764705882353,
                    0.380392156862745,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-5",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    135.0,
                    96.0,
                    69.0,
                    19.0
                  ],
                  "text": "r [pl]respeed"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "int"
                  ],
                  "patching_rect": [
                    110.0,
                    157.0,
                    27.0,
                    19.0
                  ],
                  "text": "i"
                }
              },
              {
                "box": {
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-7",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 7,
                  "outlettype": [
                    "int",
                    "int",
                    "int",
                    "float",
                    "int",
                    "int",
                    "int"
                  ],
                  "patching_rect": [
                    139.0,
                    180.0,
                    106.0,
                    19.0
                  ],
                  "text": "unpack 0 0 0 0. 0 0 0"
                }
              },
              {
                "box": {
                  "color": [
                    1.0,
                    0.890196078431372,
                    0.090196078431373,
                    1.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 9.0,
                  "id": "obj-8",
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
                    139.0,
                    157.0,
                    72.0,
                    19.0
                  ],
                  "saved_object_attributes": {
                    "embed": 0,
                    "precision": 6
                  },
                  "text": "coll [mlr]ch 1"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    1
                  ],
                  "order": 0,
                  "source": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-6",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-6",
                    0
                  ],
                  "source": [
                    "obj-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-4",
                    0
                  ],
                  "source": [
                    "obj-5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "source": [
                    "obj-6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-1",
                    0
                  ],
                  "source": [
                    "obj-7",
                    4
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-2",
                    0
                  ],
                  "source": [
                    "obj-7",
                    3
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "source": [
                    "obj-8",
                    0
                  ]
                }
              }
            ]
          },
          "patching_rect": [
            382.0,
            80.0,
            52.0,
            19.0
          ],
          "text": "p respeed"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-63",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            215.0,
            350.0,
            47.0,
            19.0
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-64",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            240.0,
            400.0,
            63.0,
            19.0
          ],
          "text": "loopinterp 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-65",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            241.0,
            377.0,
            35.0,
            19.0
          ],
          "text": "loop 1"
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontface": 0,
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-66",
          "interval": 20.0,
          "maxclass": "number~",
          "mode": 2,
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "float"
          ],
          "patching_rect": [
            348.0,
            400.0,
            39.0,
            19.0
          ],
          "sig": 0.0,
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-67",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            335.0,
            187.0,
            27.0,
            19.0
          ],
          "text": "+ 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-68",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "int",
            "bang",
            "int"
          ],
          "patching_rect": [
            48.5,
            -11.0,
            40.0,
            19.0
          ],
          "text": "t 0 b 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-cv-trigger-send",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            95.0,
            -11.0,
            111.0,
            19.0
          ],
          "text": "s #1[mlr]cv-trigger"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-69",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "float"
          ],
          "patching_rect": [
            55.0,
            -59.0,
            27.0,
            19.0
          ],
          "text": "t 1 i"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-70",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            15.0,
            -37.0,
            27.0,
            19.0
          ],
          "text": "gate"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-71",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            73.0,
            154.0,
            99.0,
            19.0
          ],
          "text": "expr pow(2\\, -$f1)"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-72",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            45.0,
            80.0,
            47.0,
            19.0
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-73",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            45.0,
            101.0,
            51.0,
            19.0
          ],
          "text": "sync lock"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-74",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            30.0,
            182.0,
            58.0,
            19.0
          ],
          "text": "rate~ 0.25"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-75",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            23.0,
            122.0,
            105.0,
            19.0
          ],
          "text": "receive~ [time]phase"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-76",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            179.0,
            232.0,
            27.0,
            19.0
          ],
          "text": "stop"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-77",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            254.0,
            285.0,
            27.0,
            19.0
          ],
          "text": "* 0."
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-78",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            630.0,
            295.0,
            81.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-79",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            481.0,
            233.0,
            27.0,
            19.0
          ],
          "text": "/ 16."
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-80",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            541.0,
            359.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-81",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            631.0,
            347.0,
            79.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-82",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            568.0,
            295.0,
            27.0,
            19.0
          ],
          "text": "* 0."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-83",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            538.0,
            295.0,
            27.0,
            19.0
          ],
          "text": "* 0."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-84",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "float",
            "float"
          ],
          "patching_rect": [
            538.0,
            192.0,
            55.0,
            19.0
          ],
          "text": "unpack 0. 0."
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-85",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            538.0,
            136.0,
            85.0,
            19.0
          ],
          "text": "r #1[mlr]pl-loop"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-playback-loop-recv",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            410.0,
            326.0,
            132.0,
            19.0
          ],
          "text": "r #1[mlr]pl-playback-loop"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-86",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            335.0,
            49.0,
            18.0,
            17.0
          ],
          "text": "ch"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-87",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            176.0,
            10.0,
            27.0,
            19.0
          ],
          "text": "int"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-88",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "int"
          ],
          "patching_rect": [
            89.0,
            -94.0,
            55.0,
            19.0
          ],
          "text": "unpack 0 0"
        }
      },
      {
        "box": {
          "bgcolor": [
            0.866666666666667,
            0.866666666666667,
            0.866666666666667,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "format": 6,
          "id": "obj-89",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            305.0,
            243.0,
            35.0,
            19.0
          ],
          "textcolor": [
            0.0,
            0.0,
            0.0,
            1.0
          ],
          "triscale": 0.9
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-90",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            343.0,
            163.0,
            30.0,
            19.0
          ],
          "text": "* -2"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-91",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            305.0,
            217.0,
            27.0,
            19.0
          ],
          "text": "* 1."
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-92",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            412.0,
            242.0,
            16.0,
            19.0
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "parameter_enable": 0,
          "patching_rect": [
            414.0,
            220.0,
            15.0,
            15.0
          ]
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-94",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "int",
            "float",
            "int"
          ],
          "patching_rect": [
            378.0,
            192.0,
            69.0,
            19.0
          ],
          "text": "unpack 0 0. 0"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-95",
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
            378.0,
            168.0,
            78.0,
            19.0
          ],
          "saved_object_attributes": {
            "embed": 0,
            "precision": 6
          },
          "text": "coll [file]info 1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-96",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            305.0,
            283.0,
            27.0,
            19.0
          ],
          "text": "sig~"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-97",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            249.0,
            145.0,
            89.0,
            19.0
          ],
          "text": "sprintf set %sfile"
        }
      },
      {
        "box": {
          "color": [
            0.7411764705882353,
            0.10196078431372549,
            0.10196078431372549,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-98",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 3,
          "outlettype": [
            "signal",
            "signal",
            "signal"
          ],
          "patching_rect": [
            300.0,
            350.0,
            79.0,
            19.0
          ],
          "text": "groove~ 0file 2"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-99",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 8,
          "outlettype": [
            "int",
            "int",
            "int",
            "float",
            "int",
            "int",
            "int",
            "int"
          ],
          "patching_rect": [
            304.0,
            108.0,
            100.0,
            19.0
          ],
          "text": "unpack 0 0 0 0. 0 0 0 0"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-100",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "int",
            "int"
          ],
          "patching_rect": [
            308.0,
            48.0,
            27.0,
            19.0
          ],
          "text": "t i i"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-101",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            418.0,
            111.0,
            205.0,
            17.0
          ],
          "text": "file oct length speed reverse speed-mode pl"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-102",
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
            304.0,
            85.0,
            72.0,
            19.0
          ],
          "saved_object_attributes": {
            "embed": 0,
            "precision": 6
          },
          "text": "coll [mlr]ch 1"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-103",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            110.0,
            -204.0,
            84.0,
            19.0
          ],
          "text": "r #1[mlr]pl-trig"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-sequence64-trigger-now",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            15.0,
            -135.0,
            114.0,
            19.0
          ],
          "text": "r #1[mlr]pl-trig-now"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-104",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            23.0,
            -94.0,
            58.0,
            19.0
          ],
          "text": "r [mlr]trig"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-105",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            142.0,
            18.0,
            27.0,
            19.0
          ],
          "text": "int"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-106",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            337.0,
            477.0,
            75.0,
            17.0
          ],
          "text": "change 4 to #1"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-107",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            27.0,
            337.0,
            35.0,
            19.0
          ],
          "text": "gate 2"
        }
      },
      {
        "box": {
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-108",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            73.0,
            486.0,
            30.0,
            19.0
          ],
          "text": "% 0."
        }
      },
      {
        "box": {
          "attr": "timestretch",
          "id": "obj-109",
          "maxclass": "attrui",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "parameter_enable": 0,
          "patching_rect": [
            337.5,
            602.0,
            150.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "bgcolor": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "bgcolor2": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "bgfillcolor_angle": 270.0,
          "bgfillcolor_autogradient": 0.0,
          "bgfillcolor_color": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "bgfillcolor_color1": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "bgfillcolor_color2": [
            1.0,
            0.0,
            0.0,
            1.0
          ],
          "bgfillcolor_proportion": 0.5,
          "bgfillcolor_type": "gradient",
          "gradient": 1,
          "id": "obj-136",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            948.0,
            511.0,
            50.0,
            22.0
          ],
          "text": "max $1"
        }
      },
      {
        "box": {
          "color": [
            1.0,
            0.890196078431372,
            0.090196078431373,
            1.0
          ],
          "fontname": "Arial",
          "fontsize": 9.0,
          "id": "obj-139",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            626.0,
            136.0,
            82.0,
            19.0
          ],
          "text": "r #1[box]loop"
        }
      },
      {
        "box": {
          "id": "obj-gatefxrecv",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            330.0,
            526.0,
            96.0,
            19.0
          ],
          "text": "r #1[gatefx]level",
          "fontname": "Arial",
          "fontsize": 9.0
        }
      },
      {
        "box": {
          "id": "obj-gatefxinit",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            330.0,
            574.0,
            59.0,
            19.0
          ],
          "text": "loadmess 1",
          "fontname": "Arial",
          "fontsize": 9.0
        }
      },
      {
        "box": {
          "id": "obj-gatefxline",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ],
          "patching_rect": [
            330.0,
            605.0,
            31.0,
            19.0
          ],
          "text": "line~",
          "fontname": "Arial",
          "fontsize": 9.0
        }
      },
      {
        "box": {
          "id": "obj-gatefxmulL",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            224.0,
            670.0,
            27.0,
            19.0
          ],
          "text": "*~",
          "fontname": "Arial",
          "fontsize": 9.0
        }
      },
      {
        "box": {
          "id": "obj-gatefxmulR",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            189.0,
            670.0,
            27.0,
            19.0
          ],
          "text": "*~",
          "fontname": "Arial",
          "fontsize": 9.0
        }
      }
    ],
    "lines": [
      { "patchline": { "source": [ "obj-100", 1 ], "destination": [ "position-valid", 0 ], "order": 2 } },
      { "patchline": { "source": [ "position-valid", 0 ], "destination": [ "position-gate", 0 ] } },
      { "patchline": { "source": [ "position-gate", 0 ], "destination": [ "obj-36", 0 ] } },
      {
        "patchline": {
          "source": [
            "obj-phasecut",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-phasecut",
            1
          ],
          "destination": [
            "obj-1",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-98",
            2
          ],
          "destination": [
            "obj-phasecut",
            2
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
            "obj-phase-source",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-phase-source",
            0
          ],
          "destination": [
            "obj-phasecut",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
            1
          ],
          "destination": [
            "obj-phasecut",
            6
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
            "obj-phasecut",
            5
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
            "obj-phasecut",
            4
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
            "obj-phasecut",
            4
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-94",
            1
          ],
          "destination": [
            "obj-phasecut",
            5
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-channel-strip",
            1
          ],
          "source": [
            "obj-1",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-channel-strip",
            0
          ],
          "source": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-plugin-rack",
            1
          ],
          "source": [
            "obj-channel-strip",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-plugin-rack",
            0
          ],
          "source": [
            "obj-channel-strip",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-40",
            0
          ],
          "source": [
            "obj-plugin-rack",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-41",
            0
          ],
          "source": [
            "obj-plugin-rack",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-9",
            0
          ],
          "source": [
            "obj-10",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-102",
            0
          ],
          "source": [
            "obj-100",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-35",
            0
          ],
          "order": 0,
          "source": [
            "obj-100",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-59",
            1
          ],
          "disabled": 1,
          "source": [
            "obj-100",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-62",
            0
          ],
          "order": 1,
          "source": [
            "obj-100",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-99",
            0
          ],
          "source": [
            "obj-102",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-19",
            0
          ],
          "order": 0,
          "source": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-24",
            1
          ],
          "order": 1,
          "source": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-88",
            0
          ],
          "order": 2,
          "source": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-70",
            1
          ],
          "source": [
            "obj-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-68",
            0
          ],
          "source": [
            "obj-sequence64-trigger-now",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-11",
            1
          ],
          "order": 0,
          "source": [
            "obj-105",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-38",
            0
          ],
          "order": 1,
          "source": [
            "obj-105",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-50",
            0
          ],
          "source": [
            "obj-107",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-51",
            0
          ],
          "source": [
            "obj-107",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-123",
            0
          ],
          "order": 0,
          "source": [
            "obj-108",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-47",
            0
          ],
          "order": 1,
          "source": [
            "obj-108",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "source": [
            "obj-109",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-10",
            0
          ],
          "source": [
            "obj-11",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-9",
            0
          ],
          "source": [
            "obj-11",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-108",
            0
          ],
          "source": [
            "obj-111",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-115",
            0
          ],
          "source": [
            "obj-113",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-109",
            0
          ],
          "source": [
            "obj-115",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-42",
            1
          ],
          "source": [
            "obj-117",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-11",
            0
          ],
          "source": [
            "obj-12",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-124",
            0
          ],
          "source": [
            "obj-125",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-127",
            1
          ],
          "source": [
            "obj-126",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-129",
            0
          ],
          "source": [
            "obj-127",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            1
          ],
          "disabled": 1,
          "source": [
            "obj-129",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-16",
            0
          ],
          "source": [
            "obj-13",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-39",
            0
          ],
          "source": [
            "obj-130",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            2
          ],
          "disabled": 1,
          "source": [
            "obj-131",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-131",
            0
          ],
          "source": [
            "obj-132",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-132",
            1
          ],
          "order": 1,
          "source": [
            "obj-133",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-135",
            0
          ],
          "order": 0,
          "source": [
            "obj-133",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-132",
            0
          ],
          "source": [
            "obj-135",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-131",
            0
          ],
          "source": [
            "obj-136",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-130",
            0
          ],
          "source": [
            "obj-137",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-13",
            0
          ],
          "source": [
            "obj-14",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-14",
            0
          ],
          "source": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-3",
            1
          ],
          "source": [
            "obj-16",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-88",
            0
          ],
          "source": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-21",
            0
          ],
          "source": [
            "obj-19",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-18",
            0
          ],
          "source": [
            "obj-20",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-24",
            0
          ],
          "source": [
            "obj-22",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-76",
            0
          ],
          "source": [
            "obj-23",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-88",
            0
          ],
          "source": [
            "obj-24",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-31",
            0
          ],
          "source": [
            "obj-25",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-27",
            0
          ],
          "source": [
            "obj-26",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-28",
            1
          ],
          "order": 0,
          "source": [
            "obj-27",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-29",
            1
          ],
          "order": 1,
          "source": [
            "obj-27",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-17",
            0
          ],
          "source": [
            "obj-3",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-26",
            0
          ],
          "source": [
            "obj-30",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-31",
            0
          ],
          "source": [
            "obj-32",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-6",
            0
          ],
          "order": 1,
          "source": [
            "obj-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-76",
            0
          ],
          "order": 0,
          "source": [
            "obj-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-36",
            0
          ],
          "source": [
            "obj-35",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-40",
            0
          ],
          "order": 0,
          "source": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-41",
            0
          ],
          "order": 1,
          "source": [
            "obj-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-102",
            0
          ],
          "source": [
            "obj-39",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-3",
            0
          ],
          "source": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-28",
            0
          ],
          "source": [
            "obj-40",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-29",
            0
          ],
          "source": [
            "obj-41",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-111",
            0
          ],
          "source": [
            "obj-42",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-42",
            0
          ],
          "order": 0,
          "source": [
            "obj-45",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-43",
            0
          ],
          "order": 1,
          "source": [
            "obj-45",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-45",
            1
          ],
          "source": [
            "obj-46",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-125",
            0
          ],
          "order": 0,
          "source": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-44",
            0
          ],
          "order": 2,
          "source": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "order": 1,
          "source": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-47",
            1
          ],
          "source": [
            "obj-48",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-4",
            0
          ],
          "source": [
            "obj-5",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-46",
            0
          ],
          "source": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-45",
            1
          ],
          "source": [
            "obj-51",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-107",
            0
          ],
          "source": [
            "obj-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-107",
            1
          ],
          "source": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-54",
            0
          ],
          "source": [
            "obj-53",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-49",
            0
          ],
          "order": 0,
          "source": [
            "obj-54",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-52",
            0
          ],
          "order": 1,
          "source": [
            "obj-54",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-53",
            0
          ],
          "source": [
            "obj-55",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-60",
            0
          ],
          "source": [
            "obj-56",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-57",
            0
          ],
          "order": 1,
          "source": [
            "obj-58",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-84",
            0
          ],
          "order": 0,
          "source": [
            "obj-58",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "source": [
            "obj-playback-loop-recv",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-7",
            0
          ],
          "source": [
            "obj-6",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [ "position-gate", 1 ],
          "source": [
            "obj-60",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-59",
            0
          ],
          "disabled": 1,
          "source": [
            "obj-60",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-105",
            0
          ],
          "order": 1,
          "source": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-87",
            0
          ],
          "order": 0,
          "source": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-90",
            0
          ],
          "source": [
            "obj-62",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-91",
            0
          ],
          "source": [
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-64",
            0
          ],
          "order": 1,
          "source": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-65",
            0
          ],
          "order": 0,
          "source": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "source": [
            "obj-64",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "source": [
            "obj-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-56",
            0
          ],
          "source": [
            "obj-66",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-91",
            1
          ],
          "source": [
            "obj-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-105",
            0
          ],
          "order": 2,
          "source": [
            "obj-68",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-16",
            0
          ],
          "order": 0,
          "source": [
            "obj-68",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-7",
            0
          ],
          "source": [
            "obj-68",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-70",
            0
          ],
          "source": [
            "obj-68",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-87",
            0
          ],
          "order": 1,
          "source": [
            "obj-68",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-105",
            1
          ],
          "source": [
            "obj-69",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-70",
            0
          ],
          "source": [
            "obj-69",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-8",
            0
          ],
          "source": [
            "obj-7",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-68",
            0
          ],
          "source": [
            "obj-70",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-74",
            1
          ],
          "source": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-73",
            0
          ],
          "source": [
            "obj-72",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-74",
            0
          ],
          "source": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-55",
            0
          ],
          "source": [
            "obj-74",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-74",
            0
          ],
          "source": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-1",
            2
          ],
          "order": 1,
          "source": [
            "obj-76",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "order": 0,
          "source": [
            "obj-76",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-1",
            2
          ],
          "order": 3,
          "source": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-127",
            0
          ],
          "order": 1,
          "source": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-132",
            0
          ],
          "order": 0,
          "source": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "order": 2,
          "source": [
            "obj-77",
            0
          ],
          "watchpoint_flags": 1,
          "watchpoint_id": 46
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-77",
            1
          ],
          "order": 3,
          "source": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-78",
            0
          ],
          "order": 0,
          "source": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-82",
            1
          ],
          "order": 1,
          "source": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-83",
            1
          ],
          "order": 2,
          "source": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-136",
            0
          ],
          "source": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-81",
            0
          ],
          "order": 0,
          "source": [
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "color": [
            0.5019607843137255,
            0.0392156862745098,
            0.0392156862745098,
            1.0
          ],
          "destination": [
            "obj-98",
            2
          ],
          "order": 1,
          "source": [
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-114",
            0
          ],
          "order": 0,
          "source": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-80",
            0
          ],
          "order": 1,
          "source": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "color": [
            0.5019607843137255,
            0.0392156862745098,
            0.0392156862745098,
            1.0
          ],
          "destination": [
            "obj-98",
            1
          ],
          "order": 2,
          "source": [
            "obj-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-120",
            0
          ],
          "order": 0,
          "source": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-122",
            0
          ],
          "order": 0,
          "source": [
            "obj-84",
            1
          ]
        }
      },
      {
        "patchline": {
          "color": [
            0.0,
            0.07058823529411765,
            1.0,
            1.0
          ],
          "destination": [
            "obj-56",
            2
          ],
          "order": 2,
          "source": [
            "obj-84",
            1
          ]
        }
      },
      {
        "patchline": {
          "color": [
            0.0,
            0.07058823529411765,
            1.0,
            1.0
          ],
          "destination": [
            "obj-56",
            1
          ],
          "order": 2,
          "source": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-82",
            0
          ],
          "order": 1,
          "source": [
            "obj-84",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-83",
            0
          ],
          "order": 1,
          "source": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-84",
            0
          ],
          "source": [
            "obj-85",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-84",
            0
          ],
          "source": [
            "obj-139",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-100",
            0
          ],
          "order": 0,
          "source": [
            "obj-87",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-39",
            0
          ],
          "order": 1,
          "source": [
            "obj-87",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-69",
            0
          ],
          "source": [
            "obj-88",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-87",
            1
          ],
          "source": [
            "obj-88",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-96",
            0
          ],
          "source": [
            "obj-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-77",
            0
          ],
          "source": [
            "obj-9",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-67",
            0
          ],
          "source": [
            "obj-90",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-89",
            0
          ],
          "source": [
            "obj-91",
            0
          ]
        }
      },
      {
        "patchline": {
          "color": [
            0.5019607843137255,
            0.0392156862745098,
            0.0392156862745098,
            1.0
          ],
          "destination": [
            "obj-98",
            1
          ],
          "source": [
            "obj-92",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-92",
            0
          ],
          "source": [
            "obj-93",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-48",
            0
          ],
          "order": 3,
          "source": [
            "obj-94",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-79",
            0
          ],
          "order": 0,
          "source": [
            "obj-94",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-93",
            0
          ],
          "order": 1,
          "source": [
            "obj-94",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            2
          ],
          "order": 2,
          "source": [
            "obj-94",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-94",
            0
          ],
          "source": [
            "obj-95",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-110",
            0
          ],
          "order": 0,
          "source": [
            "obj-96",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "order": 1,
          "source": [
            "obj-96",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-98",
            0
          ],
          "source": [
            "obj-97",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-phasecut",
            1
          ],
          "source": [
            "obj-98",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-phasecut",
            0
          ],
          "source": [
            "obj-98",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-112",
            0
          ],
          "order": 0,
          "source": [
            "obj-98",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-66",
            0
          ],
          "order": 1,
          "source": [
            "obj-98",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-108",
            1
          ],
          "order": 4,
          "source": [
            "obj-99",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-116",
            0
          ],
          "source": [
            "obj-99",
            7
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-117",
            0
          ],
          "order": 3,
          "source": [
            "obj-99",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-12",
            0
          ],
          "order": 1,
          "source": [
            "obj-99",
            4
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-58",
            0
          ],
          "order": 1,
          "source": [
            "obj-99",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-71",
            0
          ],
          "source": [
            "obj-99",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-90",
            0
          ],
          "order": 0,
          "source": [
            "obj-99",
            4
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-91",
            0
          ],
          "source": [
            "obj-99",
            3
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-95",
            0
          ],
          "order": 0,
          "source": [
            "obj-99",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "obj-97",
            0
          ],
          "order": 1,
          "source": [
            "obj-99",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gatefxrecv",
            0
          ],
          "destination": [
            "obj-gatefxline",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gatefxinit",
            0
          ],
          "destination": [
            "obj-gatefxline",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gatefxline",
            0
          ],
          "destination": [
            "obj-gatefxmulL",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gatefxline",
            0
          ],
          "destination": [
            "obj-gatefxmulR",
            1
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
            "obj-gatefxmulL",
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
            "obj-gatefxmulR",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gatefxmulL",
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
            "obj-gatefxmulR",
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
            "obj-68",
            1
          ],
          "destination": [
            "obj-cv-trigger-send",
            0
          ],
          "order": 3
        }
      }
    ]
  }
}
