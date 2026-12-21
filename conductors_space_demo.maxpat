{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60.0,
   60.0,
   1106.0,
   604.0
  ],
  "openinpresentation": 1,
  "bgcolor": [
   0.11,
   0.12,
   0.15,
   1.0
  ],
  "editing_bgcolor": [
   0.11,
   0.12,
   0.15,
   1.0
  ],
  "default_fontsize": 12.0,
  "gridsize": [
   15.0,
   15.0
  ],
  "autosave": 0,
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      20.0,
      20.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      690.0,
      64.0,
      400.0,
      92.0
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.3,
      0.34,
      0.42,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2030.0,
      20.0,
      20.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      690.0,
      164.0,
      400.0,
      112.0
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.3,
      0.34,
      0.42,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2060.0,
      20.0,
      20.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      690.0,
      284.0,
      400.0,
      112.0
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.3,
      0.34,
      0.42,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2090.0,
      20.0,
      20.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      690.0,
      404.0,
      400.0,
      106.0
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.3,
      0.34,
      0.42,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2120.0,
      20.0,
      20.0,
      20.0
     ],
     "presentation": 1,
     "presentation_rect": [
      690.0,
      518.0,
      400.0,
      46.0
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "border": 1,
     "bordercolor": [
      0.3,
      0.34,
      0.42,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "background": 1
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      10.0,
      1080.0,
      28.0
     ],
     "text": "The Conductor’s Space  ·  bimanual conducting  →  3rd-order Ambisonics  →  binaural",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      10.0,
      1080.0,
      28.0
     ],
     "fontsize": 19.0,
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      38.0,
      1080.0,
      20.0
     ],
     "text": "Baton hand = accent, dynamics, phrase release   ·   free hand = direction, elevation, width / diffuse   ·   two sensors only   ·   Max 9, no external packages   ·   Linsen Xu",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      38.0,
      1080.0,
      20.0
     ],
     "fontsize": 11.5,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      72.0,
      680.0,
      20.0
     ],
     "text": "1 · INPUT  (simulated IMUs via Node, real ESP32 IMUs via OSC/UDP :8000, or mouse + keys)",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      100.0,
      120.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "udpreceive 8000"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 8,
     "patching_rect": [
      20.0,
      135.0,
      660.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "route /demo/dsp /demo/record /demo/play /demo/stop /demo/volume /demo/condition /demo/render3"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700.0,
      100.0,
      420.0,
      32.0
     ],
     "text": "remote control:  /demo/dsp 0|1   /demo/record 0|1   /demo/play   /demo/stop\n/demo/volume 0..1   /demo/condition gesture|static|preprog   /demo/render3",
     "fontsize": 11.0,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      20.0,
      180.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "text": "sel 0 1"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      215.0,
      82.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "; dsp stop"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      112.0,
      215.0,
      93.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "; dsp start"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      111.57142857142857,
      180.0,
      72.0,
      22.0
     ],
     "text": "s cs.rec"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      203.14285714285714,
      180.0,
      79.0,
      22.0
     ],
     "text": "s cs.play"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      294.7142857142857,
      180.0,
      79.0,
      22.0
     ],
     "text": "s cs.stop"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      386.2857142857143,
      180.0,
      72.0,
      22.0
     ],
     "text": "s cs.vol"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      477.85714285714283,
      180.0,
      79.0,
      22.0
     ],
     "text": "s cs.cond"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      569.4285714285714,
      180.0,
      100.0,
      22.0
     ],
     "text": "s cs.render3"
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      661.0,
      215.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "textbutton",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20.0,
      260.0,
      200.0,
      30.0
     ],
     "outlettype": [
      "",
      "",
      "int"
     ],
     "text": "▶  Play the demo  (71 s)",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      190.0,
      214.0,
      30.0
     ],
     "bgcolor": [
      0.22,
      0.25,
      0.31,
      1.0
     ],
     "bgoveroncolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "bgovercolor": [
      0.28,
      0.32,
      0.4,
      1.0
     ],
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "rounded": 6.0,
     "fontsize": 13.0,
     "fontface": 1,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      230.0,
      266.0,
      79.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.play"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "textbutton",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      330.0,
      260.0,
      80.0,
      30.0
     ],
     "outlettype": [
      "",
      "",
      "int"
     ],
     "text": "■  Stop",
     "presentation": 1,
     "presentation_rect": [
      924.0,
      190.0,
      154.0,
      30.0
     ],
     "bgcolor": [
      0.22,
      0.25,
      0.31,
      1.0
     ],
     "bgoveroncolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "bgovercolor": [
      0.28,
      0.32,
      0.4,
      1.0
     ],
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "rounded": 6.0,
     "fontsize": 13.0,
     "fontface": 1,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      266.0,
      79.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.stop"
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "textbutton",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      510.0,
      260.0,
      230.0,
      30.0
     ],
     "outlettype": [
      "",
      "",
      "int"
     ],
     "text": "Render all three  →  recordings/",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      352.0,
      214.0,
      30.0
     ],
     "bgcolor": [
      0.22,
      0.25,
      0.31,
      1.0
     ],
     "bgoveroncolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "bgovercolor": [
      0.28,
      0.32,
      0.4,
      1.0
     ],
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "rounded": 6.0,
     "fontsize": 12.0,
     "fontface": 1,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      750.0,
      266.0,
      93.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.render3"
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      305.0,
      44.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "play"
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      330.0,
      305.0,
      44.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "stop"
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      510.0,
      305.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "render3"
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20.0,
      345.0,
      250.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "node.script simulator.js @autostart 1",
     "saved_object_attributes": {
      "autostart": 1,
      "defer": 0,
      "watch": 0,
      "node": "",
      "npm": ""
     }
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      385.0,
      72.0,
      22.0
     ],
     "text": "s cs.view"
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 4,
     "patching_rect": [
      20.0,
      430.0,
      40.0,
      22.0
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "key"
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 6,
     "patching_rect": [
      20.0,
      465.0,
      150.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "text": "sel 32 114 49 50 51"
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      500.0,
      37.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "tap"
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      70.0,
      500.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "release"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      535.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "gesture"
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      85.0,
      535.0,
      58.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "static"
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      140.0,
      535.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "preprog"
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "textbutton",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      200.0,
      430.0,
      130.0,
      26.0
     ],
     "outlettype": [
      "",
      "",
      "int"
     ],
     "text": "Calibrate front",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      230.0,
      130.0,
      26.0
     ],
     "bgcolor": [
      0.22,
      0.25,
      0.31,
      1.0
     ],
     "bgoveroncolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "bgovercolor": [
      0.28,
      0.32,
      0.4,
      1.0
     ],
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "rounded": 6.0,
     "fontsize": 12.0,
     "fontface": 1,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200.0,
      500.0,
      79.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "calibrate"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      360.0,
      430.0,
      120.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess set 0.1"
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      530.0,
      430.0,
      120.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess set 0.6"
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      360.0,
      465.0,
      150.0,
      18.0
     ],
     "outlettype": [
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      790.0,
      458.0,
      288.0,
      16.0
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "bgcolor": [
      0.07,
      0.08,
      0.1,
      1.0
     ],
     "knobcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "elementcolor": [
      0.4,
      0.45,
      0.52,
      1.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      530.0,
      465.0,
      150.0,
      18.0
     ],
     "outlettype": [
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      790.0,
      482.0,
      288.0,
      16.0
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "bgcolor": [
      0.07,
      0.08,
      0.1,
      1.0
     ],
     "knobcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "elementcolor": [
      0.4,
      0.45,
      0.52,
      1.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      360.0,
      500.0,
      150.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend manual_width"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      530.0,
      500.0,
      150.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend manual_energy"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      200.0,
      570.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      570.0,
      72.0,
      22.0
     ],
     "text": "s cs.cond"
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "tab",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      700.0,
      430.0,
      300.0,
      24.0
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      702.0,
      314.0,
      376.0,
      26.0
     ],
     "tabs": [
      "Gesture",
      "Static",
      "Pre-programmed"
     ],
     "bgcolor": [
      0.16,
      0.18,
      0.22,
      1.0
     ],
     "tabcolor": [
      0.22,
      0.25,
      0.31,
      1.0
     ],
     "htabcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "htextcolor": [
      0.11,
      0.12,
      0.15,
      1.0
     ],
     "hovertabcolor": [
      0.28,
      0.32,
      0.4,
      1.0
     ],
     "hovertextcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ],
     "rounded": 6.0,
     "fontsize": 12.0,
     "fontface": 1,
     "spacing_x": 6.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 4,
     "patching_rect": [
      700.0,
      465.0,
      70.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "bang",
      "bang",
      ""
     ],
     "text": "sel 0 1 2"
    }
   },
   {
    "box": {
     "id": "obj-52",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      700.0,
      500.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "gesture"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      765.0,
      500.0,
      58.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "static"
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      500.0,
      65.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "preprog"
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700.0,
      535.0,
      72.0,
      22.0
     ],
     "text": "s cs.cond"
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      430.0,
      72.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.cond"
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      990.0,
      430.0,
      120.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess gesture"
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      465.0,
      120.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend condition"
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      900.0,
      500.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1010.0,
      500.0,
      93.0,
      22.0
     ],
     "text": "s cs.reccond"
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 4,
     "patching_rect": [
      900.0,
      535.0,
      180.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "bang",
      "bang",
      ""
     ],
     "text": "sel gesture static preprog"
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      570.0,
      51.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "set 0"
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      950.0,
      570.0,
      51.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "set 1"
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1000.0,
      570.0,
      51.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "set 2"
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1150.0,
      72.0,
      72.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.view"
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "jsui",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1150.0,
      100.0,
      660.0,
      500.0
     ],
     "outlettype": [
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      16.0,
      64.0,
      660.0,
      500.0
     ],
     "filename": "conductor_view.js",
     "border": 0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1150.0,
      620.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      620.0,
      1100.0,
      20.0
     ],
     "text": "2 · BIMANUAL MAPPING  baton = ictus, energy, motion, release  ·  free hand = azimuth, elevation, width/diffuse  ·  texture layout  ·  condition  ·  trajectory log",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      160.0,
      650.0,
      100.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      160.0,
      685.0,
      600.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "text": "js gesture_mapping.js",
     "saved_object_attributes": {
      "filename": "gesture_mapping.js",
      "parameter_enable": 0
     }
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      741.0,
      725.0,
      72.0,
      22.0
     ],
     "text": "s cs.view"
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      720.0,
      800.0,
      560.0,
      34.0
     ],
     "text": "3 · SCORE + SOURCES  each ictus plays the next chord; the score sets the texture,\nwhich choir sings (dialogue) and the electronic layer; energy opens the vowel",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1,
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      760.0,
      70.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "obj-74",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      790.0,
      51.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "reset"
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "patching_rect": [
      160.0,
      800.0,
      470.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "js score.js",
     "saved_object_attributes": {
      "filename": "score.js",
      "parameter_enable": 0
     }
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      250.2,
      840.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      340.4,
      840.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      430.6,
      840.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      520.8,
      840.0,
      72.0,
      22.0
     ],
     "text": "s cs.view"
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      611.0,
      870.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 8,
     "patching_rect": [
      160.0,
      910.0,
      300.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       80.0,
       80.0,
       980.0,
       780.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          80.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          140.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 3"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "codebox",
         "numinlets": 3,
         "numoutlets": 8,
         "patching_rect": [
          20.0,
          70.0,
          900.0,
          600.0
         ],
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "code": "// CHOIR + ELECTRONICS  8 sources, one per output.\n// out1-4: choir voices S A T B. Each voice: two detuned band-limited saws (polyBLEP, a small 'section'),\n//         a one-pole glottal tilt, breath noise, then three parallel formant band-passes (TPT state-variable).\n//         The vowel opens from /o/ to /a/ with the baton's energy ('bright').\n// out5-8: electronic layer. Four FM partials (ratio 3) that follow the choir notes an octave or more higher,\n//         each with a slow tremolo. Spatialised as an overhead ring in the vertical-field texture.\n// in1 = envelope of choir I (S, A), in2 = envelope of choir II (T, B), in3 = envelope of the electronics.\n// Params: n1..n4 = MIDI notes (set per beat by score.js); bright = 0..1 (baton energy and motion).\n\nParam n1(69);\nParam n2(65);\nParam n3(62);\nParam n4(50);\nParam bright(0.3);\nHistory fq1(440.0); History tl1(0);\nHistory pa1(0.11); History pb1(0.37); History lv1(0.23);\nHistory fsa11(0); History fsb11(0);\nHistory fsa12(0); History fsb12(0);\nHistory fsa13(0); History fsb13(0);\nHistory fq2(349.228231433); History tl2(0);\nHistory pa2(0.22); History pb2(0.74); History lv2(0.46);\nHistory fsa21(0); History fsb21(0);\nHistory fsa22(0); History fsb22(0);\nHistory fsa23(0); History fsb23(0);\nHistory fq3(293.664767917); History tl3(0);\nHistory pa3(0.33); History pb3(0.11); History lv3(0.69);\nHistory fsa31(0); History fsb31(0);\nHistory fsa32(0); History fsb32(0);\nHistory fsa33(0); History fsb33(0);\nHistory fq4(146.832383959); History tl4(0);\nHistory pa4(0.44); History pb4(0.48); History lv4(0.92);\nHistory fsa41(0); History fsb41(0);\nHistory fsa42(0); History fsb42(0);\nHistory fsa43(0); History fsb43(0);\nHistory hf1(880.0); History hp1(0); History hm1(0); History ht1(0.21);\nHistory hf2(698.456462866); History hp2(0); History hm2(0); History ht2(0.42);\nHistory hf3(1174.65907167); History hp3(0); History hm3(0); History ht3(0.63);\nHistory hf4(1174.65907167); History hp4(0); History hm4(0); History ht4(0.84);\nHistory brs(0.3);\n\nglide = 1 - exp(-1/(0.025*samplerate));\ngsh = 1 - exp(-1/(0.12*samplerate));\nkb = 1 - exp(-1/(0.06*samplerate));\nbrn = brs + (clamp(bright, 0, 1) - brs)*kb;\nbrs = brn;\nvo = clamp((brn - 0.15)/0.7, 0, 1);\nvw = vo*vo*(3 - 2*vo);\nct = 1 - exp(-twopi*(900 + 4000*brn)/samplerate);\nnyq = 0.45*samplerate;\nfmi = 0.4 + 0.9*brn;\ne1 = clamp(in1, 0, 1);\ne2 = clamp(in2, 0, 1);\ne3 = clamp(in3, 0, 1);\n\n// voice 1 (S)\nfn1 = fq1 + (mtof(n1) - fq1)*glide;\nfq1 = fn1;\nvq1 = fract(lv1 + 5.3/samplerate);\nlv1 = vq1;\nfv1 = fn1*(1 + 0.0035*sin(twopi*vq1));\nia1 = fv1*1.0031/samplerate;\nib1 = fv1*0.9969/samplerate;\nqa1 = fract(pa1 + ia1);\npa1 = qa1;\nqb1 = fract(pb1 + ib1);\npb1 = qb1;\nta1 = qa1/ia1;\nua1 = (qa1 - 1)/ia1;\nba1 = (qa1 < ia1) ? (ta1 + ta1 - ta1*ta1 - 1) : ((qa1 > 1 - ia1) ? (ua1*ua1 + ua1 + ua1 + 1) : 0);\ntb1 = qb1/ib1;\nub1 = (qb1 - 1)/ib1;\nbb1 = (qb1 < ib1) ? (tb1 + tb1 - tb1*tb1 - 1) : ((qb1 > 1 - ib1) ? (ub1*ub1 + ub1 + ub1 + 1) : 0);\nxs1 = 0.5*((2*qa1 - 1 - ba1) + (2*qb1 - 1 - bb1));\ntn1 = tl1 + (xs1 - tl1)*ct;\ntl1 = tn1;\nex1 = tn1 + 0.02*noise();\nff11 = 450.0 + 350.0*vw;\nbw11 = max(70.0 + 10.0*vw, 0.45*fn1);\ngl11 = dbtoa(0.0);\ngg11 = tan(pi*min(ff11, nyq)/samplerate);\nkq11 = bw11/ff11;\nc111 = 1/(1 + gg11*(gg11 + kq11));\nc211 = gg11*c111;\nc311 = gg11*c211;\nu311 = ex1 - fsb11;\nu111 = c111*fsa11 + c211*u311;\nu211 = fsb11 + c211*fsa11 + c311*u311;\nfsa11 = 2*u111 - fsa11;\nfsb11 = 2*u211 - fsb11;\nff12 = 800.0 + 350.0*vw;\nbw12 = max(80.0 + 10.0*vw, 0.45*fn1);\ngl12 = dbtoa(-11.0 + 5.0*vw);\ngg12 = tan(pi*min(ff12, nyq)/samplerate);\nkq12 = bw12/ff12;\nc112 = 1/(1 + gg12*(gg12 + kq12));\nc212 = gg12*c112;\nc312 = gg12*c212;\nu312 = ex1 - fsb12;\nu112 = c112*fsa12 + c212*u312;\nu212 = fsb12 + c212*fsa12 + c312*u312;\nfsa12 = 2*u112 - fsa12;\nfsb12 = 2*u212 - fsb12;\nff13 = 2830.0 + 70.0*vw;\nbw13 = max(100.0 + 20.0*vw, 0.45*fn1);\ngl13 = dbtoa(-22.0 - 10.0*vw);\ngg13 = tan(pi*min(ff13, nyq)/samplerate);\nkq13 = bw13/ff13;\nc113 = 1/(1 + gg13*(gg13 + kq13));\nc213 = gg13*c113;\nc313 = gg13*c213;\nu313 = ex1 - fsb13;\nu113 = c113*fsa13 + c213*u313;\nu213 = fsb13 + c213*fsa13 + c313*u313;\nfsa13 = 2*u113 - fsa13;\nfsb13 = 2*u213 - fsb13;\nyv1 = gl11*kq11*u111 + gl12*kq12*u112 + gl13*kq13*u113;\nout1 = yv1*e1*0.36;\n\n// voice 2 (A)\nfn2 = fq2 + (mtof(n2) - fq2)*glide;\nfq2 = fn2;\nvq2 = fract(lv2 + 5.0/samplerate);\nlv2 = vq2;\nfv2 = fn2*(1 + 0.0035*sin(twopi*vq2));\nia2 = fv2*1.0027/samplerate;\nib2 = fv2*0.9973/samplerate;\nqa2 = fract(pa2 + ia2);\npa2 = qa2;\nqb2 = fract(pb2 + ib2);\npb2 = qb2;\nta2 = qa2/ia2;\nua2 = (qa2 - 1)/ia2;\nba2 = (qa2 < ia2) ? (ta2 + ta2 - ta2*ta2 - 1) : ((qa2 > 1 - ia2) ? (ua2*ua2 + ua2 + ua2 + 1) : 0);\ntb2 = qb2/ib2;\nub2 = (qb2 - 1)/ib2;\nbb2 = (qb2 < ib2) ? (tb2 + tb2 - tb2*tb2 - 1) : ((qb2 > 1 - ib2) ? (ub2*ub2 + ub2 + ub2 + 1) : 0);\nxs2 = 0.5*((2*qa2 - 1 - ba2) + (2*qb2 - 1 - bb2));\ntn2 = tl2 + (xs2 - tl2)*ct;\ntl2 = tn2;\nex2 = tn2 + 0.02*noise();\nff21 = 450.0 + 350.0*vw;\nbw21 = max(70.0 + 10.0*vw, 0.45*fn2);\ngl21 = dbtoa(0.0);\ngg21 = tan(pi*min(ff21, nyq)/samplerate);\nkq21 = bw21/ff21;\nc121 = 1/(1 + gg21*(gg21 + kq21));\nc221 = gg21*c121;\nc321 = gg21*c221;\nu321 = ex2 - fsb21;\nu121 = c121*fsa21 + c221*u321;\nu221 = fsb21 + c221*fsa21 + c321*u321;\nfsa21 = 2*u121 - fsa21;\nfsb21 = 2*u221 - fsb21;\nff22 = 800.0 + 350.0*vw;\nbw22 = max(80.0 + 10.0*vw, 0.45*fn2);\ngl22 = dbtoa(-9.0 + 5.0*vw);\ngg22 = tan(pi*min(ff22, nyq)/samplerate);\nkq22 = bw22/ff22;\nc122 = 1/(1 + gg22*(gg22 + kq22));\nc222 = gg22*c122;\nc322 = gg22*c222;\nu322 = ex2 - fsb22;\nu122 = c122*fsa22 + c222*u322;\nu222 = fsb22 + c222*fsa22 + c322*u322;\nfsa22 = 2*u122 - fsa22;\nfsb22 = 2*u222 - fsb22;\nff23 = 2830.0 - 30.0*vw;\nbw23 = max(100.0 + 20.0*vw, 0.45*fn2);\ngl23 = dbtoa(-16.0 - 4.0*vw);\ngg23 = tan(pi*min(ff23, nyq)/samplerate);\nkq23 = bw23/ff23;\nc123 = 1/(1 + gg23*(gg23 + kq23));\nc223 = gg23*c123;\nc323 = gg23*c223;\nu323 = ex2 - fsb23;\nu123 = c123*fsa23 + c223*u323;\nu223 = fsb23 + c223*fsa23 + c323*u323;\nfsa23 = 2*u123 - fsa23;\nfsb23 = 2*u223 - fsb23;\nyv2 = gl21*kq21*u121 + gl22*kq22*u122 + gl23*kq23*u123;\nout2 = yv2*e1*0.36;\n\n// voice 3 (T)\nfn3 = fq3 + (mtof(n3) - fq3)*glide;\nfq3 = fn3;\nvq3 = fract(lv3 + 5.6/samplerate);\nlv3 = vq3;\nfv3 = fn3*(1 + 0.0035*sin(twopi*vq3));\nia3 = fv3*1.0034/samplerate;\nib3 = fv3*0.9966/samplerate;\nqa3 = fract(pa3 + ia3);\npa3 = qa3;\nqb3 = fract(pb3 + ib3);\npb3 = qb3;\nta3 = qa3/ia3;\nua3 = (qa3 - 1)/ia3;\nba3 = (qa3 < ia3) ? (ta3 + ta3 - ta3*ta3 - 1) : ((qa3 > 1 - ia3) ? (ua3*ua3 + ua3 + ua3 + 1) : 0);\ntb3 = qb3/ib3;\nub3 = (qb3 - 1)/ib3;\nbb3 = (qb3 < ib3) ? (tb3 + tb3 - tb3*tb3 - 1) : ((qb3 > 1 - ib3) ? (ub3*ub3 + ub3 + ub3 + 1) : 0);\nxs3 = 0.5*((2*qa3 - 1 - ba3) + (2*qb3 - 1 - bb3));\ntn3 = tl3 + (xs3 - tl3)*ct;\ntl3 = tn3;\nex3 = tn3 + 0.02*noise();\nff31 = 400.0 + 250.0*vw;\nbw31 = max(40.0 + 40.0*vw, 0.45*fn3);\ngl31 = dbtoa(0.0);\ngg31 = tan(pi*min(ff31, nyq)/samplerate);\nkq31 = bw31/ff31;\nc131 = 1/(1 + gg31*(gg31 + kq31));\nc231 = gg31*c131;\nc331 = gg31*c231;\nu331 = ex3 - fsb31;\nu131 = c131*fsa31 + c231*u331;\nu231 = fsb31 + c231*fsa31 + c331*u331;\nfsa31 = 2*u131 - fsa31;\nfsb31 = 2*u231 - fsb31;\nff32 = 800.0 + 280.0*vw;\nbw32 = max(80.0 + 10.0*vw, 0.45*fn3);\ngl32 = dbtoa(-10.0 + 4.0*vw);\ngg32 = tan(pi*min(ff32, nyq)/samplerate);\nkq32 = bw32/ff32;\nc132 = 1/(1 + gg32*(gg32 + kq32));\nc232 = gg32*c132;\nc332 = gg32*c232;\nu332 = ex3 - fsb32;\nu132 = c132*fsa32 + c232*u332;\nu232 = fsb32 + c232*fsa32 + c332*u332;\nfsa32 = 2*u132 - fsa32;\nfsb32 = 2*u232 - fsb32;\nff33 = 2600.0 + 50.0*vw;\nbw33 = max(100.0 + 20.0*vw, 0.45*fn3);\ngl33 = dbtoa(-12.0 + 5.0*vw);\ngg33 = tan(pi*min(ff33, nyq)/samplerate);\nkq33 = bw33/ff33;\nc133 = 1/(1 + gg33*(gg33 + kq33));\nc233 = gg33*c133;\nc333 = gg33*c233;\nu333 = ex3 - fsb33;\nu133 = c133*fsa33 + c233*u333;\nu233 = fsb33 + c233*fsa33 + c333*u333;\nfsa33 = 2*u133 - fsa33;\nfsb33 = 2*u233 - fsb33;\nyv3 = gl31*kq31*u131 + gl32*kq32*u132 + gl33*kq33*u133;\nout3 = yv3*e2*0.38;\n\n// voice 4 (B)\nfn4 = fq4 + (mtof(n4) - fq4)*glide;\nfq4 = fn4;\nvq4 = fract(lv4 + 4.8/samplerate);\nlv4 = vq4;\nfv4 = fn4*(1 + 0.0035*sin(twopi*vq4));\nia4 = fv4*1.0024/samplerate;\nib4 = fv4*0.9976/samplerate;\nqa4 = fract(pa4 + ia4);\npa4 = qa4;\nqb4 = fract(pb4 + ib4);\npb4 = qb4;\nta4 = qa4/ia4;\nua4 = (qa4 - 1)/ia4;\nba4 = (qa4 < ia4) ? (ta4 + ta4 - ta4*ta4 - 1) : ((qa4 > 1 - ia4) ? (ua4*ua4 + ua4 + ua4 + 1) : 0);\ntb4 = qb4/ib4;\nub4 = (qb4 - 1)/ib4;\nbb4 = (qb4 < ib4) ? (tb4 + tb4 - tb4*tb4 - 1) : ((qb4 > 1 - ib4) ? (ub4*ub4 + ub4 + ub4 + 1) : 0);\nxs4 = 0.5*((2*qa4 - 1 - ba4) + (2*qb4 - 1 - bb4));\ntn4 = tl4 + (xs4 - tl4)*ct;\ntl4 = tn4;\nex4 = tn4 + 0.02*noise();\nff41 = 400.0 + 200.0*vw;\nbw41 = max(40.0 + 20.0*vw, 0.45*fn4);\ngl41 = dbtoa(0.0);\ngg41 = tan(pi*min(ff41, nyq)/samplerate);\nkq41 = bw41/ff41;\nc141 = 1/(1 + gg41*(gg41 + kq41));\nc241 = gg41*c141;\nc341 = gg41*c241;\nu341 = ex4 - fsb41;\nu141 = c141*fsa41 + c241*u341;\nu241 = fsb41 + c241*fsa41 + c341*u341;\nfsa41 = 2*u141 - fsa41;\nfsb41 = 2*u241 - fsb41;\nff42 = 750.0 + 290.0*vw;\nbw42 = max(80.0 - 10.0*vw, 0.45*fn4);\ngl42 = dbtoa(-11.0 + 4.0*vw);\ngg42 = tan(pi*min(ff42, nyq)/samplerate);\nkq42 = bw42/ff42;\nc142 = 1/(1 + gg42*(gg42 + kq42));\nc242 = gg42*c142;\nc342 = gg42*c242;\nu342 = ex4 - fsb42;\nu142 = c142*fsa42 + c242*u342;\nu242 = fsb42 + c242*fsa42 + c342*u342;\nfsa42 = 2*u142 - fsa42;\nfsb42 = 2*u242 - fsb42;\nff43 = 2400.0 - 150.0*vw;\nbw43 = max(100.0 + 10.0*vw, 0.45*fn4);\ngl43 = dbtoa(-21.0 + 12.0*vw);\ngg43 = tan(pi*min(ff43, nyq)/samplerate);\nkq43 = bw43/ff43;\nc143 = 1/(1 + gg43*(gg43 + kq43));\nc243 = gg43*c143;\nc343 = gg43*c243;\nu343 = ex4 - fsb43;\nu143 = c143*fsa43 + c243*u343;\nu243 = fsb43 + c243*fsa43 + c343*u343;\nfsa43 = 2*u143 - fsa43;\nfsb43 = 2*u243 - fsb43;\nyv4 = gl41*kq41*u141 + gl42*kq42*u142 + gl43*kq43*u143;\nout4 = yv4*e2*0.85;\n\n// electronic partial 1 (follows voice 1 + 12 semitones)\nhn1 = hf1 + (mtof(n1 + 12) - hf1)*gsh;\nhf1 = hn1;\nhc1 = fract(hp1 + hn1/samplerate);\nhp1 = hc1;\nhq1 = fract(hm1 + 3.0*hn1/samplerate);\nhm1 = hq1;\nhr1 = fract(ht1 + 0.13/samplerate);\nht1 = hr1;\nout5 = sin(twopi*hc1 + fmi*sin(twopi*hq1))*(0.6 + 0.4*sin(twopi*hr1))*e3*0.045;\n\n// electronic partial 2 (follows voice 2 + 12 semitones)\nhn2 = hf2 + (mtof(n2 + 12) - hf2)*gsh;\nhf2 = hn2;\nhc2 = fract(hp2 + hn2/samplerate);\nhp2 = hc2;\nhq2 = fract(hm2 + 3.0*hn2/samplerate);\nhm2 = hq2;\nhr2 = fract(ht2 + 0.19/samplerate);\nht2 = hr2;\nout6 = sin(twopi*hc2 + fmi*sin(twopi*hq2))*(0.6 + 0.4*sin(twopi*hr2))*e3*0.045;\n\n// electronic partial 3 (follows voice 3 + 24 semitones)\nhn3 = hf3 + (mtof(n3 + 24) - hf3)*gsh;\nhf3 = hn3;\nhc3 = fract(hp3 + hn3/samplerate);\nhp3 = hc3;\nhq3 = fract(hm3 + 3.0*hn3/samplerate);\nhm3 = hq3;\nhr3 = fract(ht3 + 0.23/samplerate);\nht3 = hr3;\nout7 = sin(twopi*hc3 + fmi*sin(twopi*hq3))*(0.6 + 0.4*sin(twopi*hr3))*e3*0.045;\n\n// electronic partial 4 (follows voice 4 + 36 semitones)\nhn4 = hf4 + (mtof(n4 + 36) - hf4)*gsh;\nhf4 = hn4;\nhc4 = fract(hp4 + hn4/samplerate);\nhp4 = hc4;\nhq4 = fract(hm4 + 3.0*hn4/samplerate);\nhm4 = hq4;\nhr4 = fract(ht4 + 0.29/samplerate);\nht4 = hr4;\nout8 = sin(twopi*hc4 + fmi*sin(twopi*hq4))*(0.6 + 0.4*sin(twopi*hr4))*e3*0.045;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          140.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 3"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          200.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 4"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          260.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 5"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          320.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 6"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          380.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 7"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 8"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-1",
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
          "obj-2",
          0
         ],
         "destination": [
          "obj-4",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          2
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
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          1
         ],
         "destination": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          2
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
          "obj-4",
          3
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
          "obj-4",
          4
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
          5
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
          "obj-4",
          6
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
          "obj-4",
          7
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480.0,
      910.0,
      600.0,
      20.0
     ],
     "text": "gen~ sources: 4 formant voices (choir I = S A, choir II = T B) + 4 FM partials (electronics)",
     "fontsize": 12.0,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      660.0,
      975.0,
      640.0,
      20.0
     ],
     "text": "4 · HOA ENCODER  8 sources → ambiX order 3 (ACN/SN3D, 16 ch) + 16-line FDN isotropic diffuse field",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "newobj",
     "numinlets": 8,
     "numoutlets": 32,
     "patching_rect": [
      160.0,
      975.0,
      480.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       80.0,
       80.0,
       980.0,
       780.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          80.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          140.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 3"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 4"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 5"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          320.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 6"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          380.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 7"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          440.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 8"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "codebox",
         "numinlets": 8,
         "numoutlets": 32,
         "patching_rect": [
          20.0,
          70.0,
          900.0,
          600.0
         ],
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
         "code": "// HOA ENCODER  3rd order, ambiX (ACN channel order, SN3D normalisation), 16 channels, 8 point sources.\n// out1..16 = ambiX to the 16-ch recorder; out17..32 = the same ambiX to the binaural decoder.\n// in1..in8 = sources (choir S A T B, electronic partials 1-4).\n// Params sx1..sz8 = unit direction vector of each source (x = front, y = left, z = up), computed by\n// gesture_mapping.js from the free hand and the current texture. Vectors are smoothed (6 Hz) and\n// re-normalised, so a source never jumps at +-180 deg. Param diffuse (0..1) = diffuse-field send.\n// Diffuse field: 16-line Hadamard feedback delay network; line k feeds ambiX channel ACN k-1 directly,\n// scaled by the SN3D diffuse-field weight 1/sqrt(2n+1) -> isotropic up to 3rd order (see hoa_math.py).\n\nParam sx1(1); Param sy1(0); Param sz1(0);\nParam sx2(1); Param sy2(0); Param sz2(0);\nParam sx3(1); Param sy3(0); Param sz3(0);\nParam sx4(1); Param sy4(0); Param sz4(0);\nParam sx5(1); Param sy5(0); Param sz5(0);\nParam sx6(1); Param sy6(0); Param sz6(0);\nParam sx7(1); Param sy7(0); Param sz7(0);\nParam sx8(1); Param sy8(0); Param sz8(0);\nParam diffuse(0.2);\nHistory vx1(1); History vy1(0); History vz1(0);\nHistory vx2(1); History vy2(0); History vz2(0);\nHistory vx3(1); History vy3(0); History vz3(0);\nHistory vx4(1); History vy4(0); History vz4(0);\nHistory vx5(1); History vy5(0); History vz5(0);\nHistory vx6(1); History vy6(0); History vz6(0);\nHistory vx7(1); History vy7(0); History vz7(0);\nHistory vx8(1); History vy8(0); History vz8(0);\nHistory dfs(0.2);\nHistory dmp1(0);\nHistory dmp2(0);\nHistory dmp3(0);\nHistory dmp4(0);\nHistory dmp5(0);\nHistory dmp6(0);\nHistory dmp7(0);\nHistory dmp8(0);\nHistory dmp9(0);\nHistory dmp10(0);\nHistory dmp11(0);\nHistory dmp12(0);\nHistory dmp13(0);\nHistory dmp14(0);\nHistory dmp15(0);\nHistory dmp16(0);\nDelay fdn1(32768);\nDelay fdn2(32768);\nDelay fdn3(32768);\nDelay fdn4(32768);\nDelay fdn5(32768);\nDelay fdn6(32768);\nDelay fdn7(32768);\nDelay fdn8(32768);\nDelay fdn9(32768);\nDelay fdn10(32768);\nDelay fdn11(32768);\nDelay fdn12(32768);\nDelay fdn13(32768);\nDelay fdn14(32768);\nDelay fdn15(32768);\nDelay fdn16(32768);\n\nks = 1 - exp(-twopi*6/samplerate);\nkr = 1 - exp(-twopi*3/samplerate);\ndfn = dfs + (clamp(diffuse, 0, 1) - dfs)*kr;\ndfs = dfn;\n\n// source 1 direction\nnx1 = vx1 + (sx1 - vx1)*ks;\nny1 = vy1 + (sy1 - vy1)*ks;\nnz1 = vz1 + (sz1 - vz1)*ks;\nvx1 = nx1;\nvy1 = ny1;\nvz1 = nz1;\nnr1 = 1/max(sqrt(nx1*nx1 + ny1*ny1 + nz1*nz1), 0.000001);\nx1 = nx1*nr1;\ny1 = ny1*nr1;\nz1 = nz1*nr1;\nh1v1 = y1;\nh2v1 = z1;\nh3v1 = x1;\nh4v1 = 1.732050808*x1*y1;\nh5v1 = 1.732050808*y1*z1;\nh6v1 = 0.5*(3*z1*z1 - 1);\nh7v1 = 1.732050808*x1*z1;\nh8v1 = 0.866025404*(x1*x1 - y1*y1);\nh9v1 = 0.790569415*y1*(3*x1*x1 - y1*y1);\nh10v1 = 3.872983346*x1*y1*z1;\nh11v1 = 0.612372436*y1*(5*z1*z1 - 1);\nh12v1 = 0.5*z1*(5*z1*z1 - 3);\nh13v1 = 0.612372436*x1*(5*z1*z1 - 1);\nh14v1 = 1.936491673*z1*(x1*x1 - y1*y1);\nh15v1 = 0.790569415*x1*(x1*x1 - 3*y1*y1);\n\n// source 2 direction\nnx2 = vx2 + (sx2 - vx2)*ks;\nny2 = vy2 + (sy2 - vy2)*ks;\nnz2 = vz2 + (sz2 - vz2)*ks;\nvx2 = nx2;\nvy2 = ny2;\nvz2 = nz2;\nnr2 = 1/max(sqrt(nx2*nx2 + ny2*ny2 + nz2*nz2), 0.000001);\nx2 = nx2*nr2;\ny2 = ny2*nr2;\nz2 = nz2*nr2;\nh1v2 = y2;\nh2v2 = z2;\nh3v2 = x2;\nh4v2 = 1.732050808*x2*y2;\nh5v2 = 1.732050808*y2*z2;\nh6v2 = 0.5*(3*z2*z2 - 1);\nh7v2 = 1.732050808*x2*z2;\nh8v2 = 0.866025404*(x2*x2 - y2*y2);\nh9v2 = 0.790569415*y2*(3*x2*x2 - y2*y2);\nh10v2 = 3.872983346*x2*y2*z2;\nh11v2 = 0.612372436*y2*(5*z2*z2 - 1);\nh12v2 = 0.5*z2*(5*z2*z2 - 3);\nh13v2 = 0.612372436*x2*(5*z2*z2 - 1);\nh14v2 = 1.936491673*z2*(x2*x2 - y2*y2);\nh15v2 = 0.790569415*x2*(x2*x2 - 3*y2*y2);\n\n// source 3 direction\nnx3 = vx3 + (sx3 - vx3)*ks;\nny3 = vy3 + (sy3 - vy3)*ks;\nnz3 = vz3 + (sz3 - vz3)*ks;\nvx3 = nx3;\nvy3 = ny3;\nvz3 = nz3;\nnr3 = 1/max(sqrt(nx3*nx3 + ny3*ny3 + nz3*nz3), 0.000001);\nx3 = nx3*nr3;\ny3 = ny3*nr3;\nz3 = nz3*nr3;\nh1v3 = y3;\nh2v3 = z3;\nh3v3 = x3;\nh4v3 = 1.732050808*x3*y3;\nh5v3 = 1.732050808*y3*z3;\nh6v3 = 0.5*(3*z3*z3 - 1);\nh7v3 = 1.732050808*x3*z3;\nh8v3 = 0.866025404*(x3*x3 - y3*y3);\nh9v3 = 0.790569415*y3*(3*x3*x3 - y3*y3);\nh10v3 = 3.872983346*x3*y3*z3;\nh11v3 = 0.612372436*y3*(5*z3*z3 - 1);\nh12v3 = 0.5*z3*(5*z3*z3 - 3);\nh13v3 = 0.612372436*x3*(5*z3*z3 - 1);\nh14v3 = 1.936491673*z3*(x3*x3 - y3*y3);\nh15v3 = 0.790569415*x3*(x3*x3 - 3*y3*y3);\n\n// source 4 direction\nnx4 = vx4 + (sx4 - vx4)*ks;\nny4 = vy4 + (sy4 - vy4)*ks;\nnz4 = vz4 + (sz4 - vz4)*ks;\nvx4 = nx4;\nvy4 = ny4;\nvz4 = nz4;\nnr4 = 1/max(sqrt(nx4*nx4 + ny4*ny4 + nz4*nz4), 0.000001);\nx4 = nx4*nr4;\ny4 = ny4*nr4;\nz4 = nz4*nr4;\nh1v4 = y4;\nh2v4 = z4;\nh3v4 = x4;\nh4v4 = 1.732050808*x4*y4;\nh5v4 = 1.732050808*y4*z4;\nh6v4 = 0.5*(3*z4*z4 - 1);\nh7v4 = 1.732050808*x4*z4;\nh8v4 = 0.866025404*(x4*x4 - y4*y4);\nh9v4 = 0.790569415*y4*(3*x4*x4 - y4*y4);\nh10v4 = 3.872983346*x4*y4*z4;\nh11v4 = 0.612372436*y4*(5*z4*z4 - 1);\nh12v4 = 0.5*z4*(5*z4*z4 - 3);\nh13v4 = 0.612372436*x4*(5*z4*z4 - 1);\nh14v4 = 1.936491673*z4*(x4*x4 - y4*y4);\nh15v4 = 0.790569415*x4*(x4*x4 - 3*y4*y4);\n\n// source 5 direction\nnx5 = vx5 + (sx5 - vx5)*ks;\nny5 = vy5 + (sy5 - vy5)*ks;\nnz5 = vz5 + (sz5 - vz5)*ks;\nvx5 = nx5;\nvy5 = ny5;\nvz5 = nz5;\nnr5 = 1/max(sqrt(nx5*nx5 + ny5*ny5 + nz5*nz5), 0.000001);\nx5 = nx5*nr5;\ny5 = ny5*nr5;\nz5 = nz5*nr5;\nh1v5 = y5;\nh2v5 = z5;\nh3v5 = x5;\nh4v5 = 1.732050808*x5*y5;\nh5v5 = 1.732050808*y5*z5;\nh6v5 = 0.5*(3*z5*z5 - 1);\nh7v5 = 1.732050808*x5*z5;\nh8v5 = 0.866025404*(x5*x5 - y5*y5);\nh9v5 = 0.790569415*y5*(3*x5*x5 - y5*y5);\nh10v5 = 3.872983346*x5*y5*z5;\nh11v5 = 0.612372436*y5*(5*z5*z5 - 1);\nh12v5 = 0.5*z5*(5*z5*z5 - 3);\nh13v5 = 0.612372436*x5*(5*z5*z5 - 1);\nh14v5 = 1.936491673*z5*(x5*x5 - y5*y5);\nh15v5 = 0.790569415*x5*(x5*x5 - 3*y5*y5);\n\n// source 6 direction\nnx6 = vx6 + (sx6 - vx6)*ks;\nny6 = vy6 + (sy6 - vy6)*ks;\nnz6 = vz6 + (sz6 - vz6)*ks;\nvx6 = nx6;\nvy6 = ny6;\nvz6 = nz6;\nnr6 = 1/max(sqrt(nx6*nx6 + ny6*ny6 + nz6*nz6), 0.000001);\nx6 = nx6*nr6;\ny6 = ny6*nr6;\nz6 = nz6*nr6;\nh1v6 = y6;\nh2v6 = z6;\nh3v6 = x6;\nh4v6 = 1.732050808*x6*y6;\nh5v6 = 1.732050808*y6*z6;\nh6v6 = 0.5*(3*z6*z6 - 1);\nh7v6 = 1.732050808*x6*z6;\nh8v6 = 0.866025404*(x6*x6 - y6*y6);\nh9v6 = 0.790569415*y6*(3*x6*x6 - y6*y6);\nh10v6 = 3.872983346*x6*y6*z6;\nh11v6 = 0.612372436*y6*(5*z6*z6 - 1);\nh12v6 = 0.5*z6*(5*z6*z6 - 3);\nh13v6 = 0.612372436*x6*(5*z6*z6 - 1);\nh14v6 = 1.936491673*z6*(x6*x6 - y6*y6);\nh15v6 = 0.790569415*x6*(x6*x6 - 3*y6*y6);\n\n// source 7 direction\nnx7 = vx7 + (sx7 - vx7)*ks;\nny7 = vy7 + (sy7 - vy7)*ks;\nnz7 = vz7 + (sz7 - vz7)*ks;\nvx7 = nx7;\nvy7 = ny7;\nvz7 = nz7;\nnr7 = 1/max(sqrt(nx7*nx7 + ny7*ny7 + nz7*nz7), 0.000001);\nx7 = nx7*nr7;\ny7 = ny7*nr7;\nz7 = nz7*nr7;\nh1v7 = y7;\nh2v7 = z7;\nh3v7 = x7;\nh4v7 = 1.732050808*x7*y7;\nh5v7 = 1.732050808*y7*z7;\nh6v7 = 0.5*(3*z7*z7 - 1);\nh7v7 = 1.732050808*x7*z7;\nh8v7 = 0.866025404*(x7*x7 - y7*y7);\nh9v7 = 0.790569415*y7*(3*x7*x7 - y7*y7);\nh10v7 = 3.872983346*x7*y7*z7;\nh11v7 = 0.612372436*y7*(5*z7*z7 - 1);\nh12v7 = 0.5*z7*(5*z7*z7 - 3);\nh13v7 = 0.612372436*x7*(5*z7*z7 - 1);\nh14v7 = 1.936491673*z7*(x7*x7 - y7*y7);\nh15v7 = 0.790569415*x7*(x7*x7 - 3*y7*y7);\n\n// source 8 direction\nnx8 = vx8 + (sx8 - vx8)*ks;\nny8 = vy8 + (sy8 - vy8)*ks;\nnz8 = vz8 + (sz8 - vz8)*ks;\nvx8 = nx8;\nvy8 = ny8;\nvz8 = nz8;\nnr8 = 1/max(sqrt(nx8*nx8 + ny8*ny8 + nz8*nz8), 0.000001);\nx8 = nx8*nr8;\ny8 = ny8*nr8;\nz8 = nz8*nr8;\nh1v8 = y8;\nh2v8 = z8;\nh3v8 = x8;\nh4v8 = 1.732050808*x8*y8;\nh5v8 = 1.732050808*y8*z8;\nh6v8 = 0.5*(3*z8*z8 - 1);\nh7v8 = 1.732050808*x8*z8;\nh8v8 = 0.866025404*(x8*x8 - y8*y8);\nh9v8 = 0.790569415*y8*(3*x8*x8 - y8*y8);\nh10v8 = 3.872983346*x8*y8*z8;\nh11v8 = 0.612372436*y8*(5*z8*z8 - 1);\nh12v8 = 0.5*z8*(5*z8*z8 - 3);\nh13v8 = 0.612372436*x8*(5*z8*z8 - 1);\nh14v8 = 1.936491673*z8*(x8*x8 - y8*y8);\nh15v8 = 0.790569415*x8*(x8*x8 - 3*y8*y8);\n\n// feedback delay network (16x16 Hadamard / 4.0, one-pole damping, alternating injection)\nrin = (in1 + in2 + in3 + in4 + in5 + in6 + in7 + in8)*dfn*0.5;\nkd = 1 - exp(-twopi*4500.0/samplerate);\nr1 = fdn1.read(0.0293*samplerate);\ndn1 = dmp1 + (r1 - dmp1)*kd;\ndmp1 = dn1;\nr2 = fdn2.read(0.0317*samplerate);\ndn2 = dmp2 + (r2 - dmp2)*kd;\ndmp2 = dn2;\nr3 = fdn3.read(0.0343*samplerate);\ndn3 = dmp3 + (r3 - dmp3)*kd;\ndmp3 = dn3;\nr4 = fdn4.read(0.0371*samplerate);\ndn4 = dmp4 + (r4 - dmp4)*kd;\ndmp4 = dn4;\nr5 = fdn5.read(0.0403*samplerate);\ndn5 = dmp5 + (r5 - dmp5)*kd;\ndmp5 = dn5;\nr6 = fdn6.read(0.0437*samplerate);\ndn6 = dmp6 + (r6 - dmp6)*kd;\ndmp6 = dn6;\nr7 = fdn7.read(0.0473*samplerate);\ndn7 = dmp7 + (r7 - dmp7)*kd;\ndmp7 = dn7;\nr8 = fdn8.read(0.0511*samplerate);\ndn8 = dmp8 + (r8 - dmp8)*kd;\ndmp8 = dn8;\nr9 = fdn9.read(0.0553*samplerate);\ndn9 = dmp9 + (r9 - dmp9)*kd;\ndmp9 = dn9;\nr10 = fdn10.read(0.0599*samplerate);\ndn10 = dmp10 + (r10 - dmp10)*kd;\ndmp10 = dn10;\nr11 = fdn11.read(0.0649*samplerate);\ndn11 = dmp11 + (r11 - dmp11)*kd;\ndmp11 = dn11;\nr12 = fdn12.read(0.0703*samplerate);\ndn12 = dmp12 + (r12 - dmp12)*kd;\ndmp12 = dn12;\nr13 = fdn13.read(0.0761*samplerate);\ndn13 = dmp13 + (r13 - dmp13)*kd;\ndmp13 = dn13;\nr14 = fdn14.read(0.0827*samplerate);\ndn14 = dmp14 + (r14 - dmp14)*kd;\ndmp14 = dn14;\nr15 = fdn15.read(0.0893*samplerate);\ndn15 = dmp15 + (r15 - dmp15)*kd;\ndmp15 = dn15;\nr16 = fdn16.read(0.0971*samplerate);\ndn16 = dmp16 + (r16 - dmp16)*kd;\ndmp16 = dn16;\nmx1 = 0.25*(dn1 + dn2 + dn3 + dn4 + dn5 + dn6 + dn7 + dn8 + dn9 + dn10 + dn11 + dn12 + dn13 + dn14 + dn15 + dn16);\nmx2 = 0.25*(dn1 - dn2 + dn3 - dn4 + dn5 - dn6 + dn7 - dn8 + dn9 - dn10 + dn11 - dn12 + dn13 - dn14 + dn15 - dn16);\nmx3 = 0.25*(dn1 + dn2 - dn3 - dn4 + dn5 + dn6 - dn7 - dn8 + dn9 + dn10 - dn11 - dn12 + dn13 + dn14 - dn15 - dn16);\nmx4 = 0.25*(dn1 - dn2 - dn3 + dn4 + dn5 - dn6 - dn7 + dn8 + dn9 - dn10 - dn11 + dn12 + dn13 - dn14 - dn15 + dn16);\nmx5 = 0.25*(dn1 + dn2 + dn3 + dn4 - dn5 - dn6 - dn7 - dn8 + dn9 + dn10 + dn11 + dn12 - dn13 - dn14 - dn15 - dn16);\nmx6 = 0.25*(dn1 - dn2 + dn3 - dn4 - dn5 + dn6 - dn7 + dn8 + dn9 - dn10 + dn11 - dn12 - dn13 + dn14 - dn15 + dn16);\nmx7 = 0.25*(dn1 + dn2 - dn3 - dn4 - dn5 - dn6 + dn7 + dn8 + dn9 + dn10 - dn11 - dn12 - dn13 - dn14 + dn15 + dn16);\nmx8 = 0.25*(dn1 - dn2 - dn3 + dn4 - dn5 + dn6 + dn7 - dn8 + dn9 - dn10 - dn11 + dn12 - dn13 + dn14 + dn15 - dn16);\nmx9 = 0.25*(dn1 + dn2 + dn3 + dn4 + dn5 + dn6 + dn7 + dn8 - dn9 - dn10 - dn11 - dn12 - dn13 - dn14 - dn15 - dn16);\nmx10 = 0.25*(dn1 - dn2 + dn3 - dn4 + dn5 - dn6 + dn7 - dn8 - dn9 + dn10 - dn11 + dn12 - dn13 + dn14 - dn15 + dn16);\nmx11 = 0.25*(dn1 + dn2 - dn3 - dn4 + dn5 + dn6 - dn7 - dn8 - dn9 - dn10 + dn11 + dn12 - dn13 - dn14 + dn15 + dn16);\nmx12 = 0.25*(dn1 - dn2 - dn3 + dn4 + dn5 - dn6 - dn7 + dn8 - dn9 + dn10 + dn11 - dn12 - dn13 + dn14 + dn15 - dn16);\nmx13 = 0.25*(dn1 + dn2 + dn3 + dn4 - dn5 - dn6 - dn7 - dn8 - dn9 - dn10 - dn11 - dn12 + dn13 + dn14 + dn15 + dn16);\nmx14 = 0.25*(dn1 - dn2 + dn3 - dn4 - dn5 + dn6 - dn7 + dn8 - dn9 + dn10 - dn11 + dn12 + dn13 - dn14 + dn15 - dn16);\nmx15 = 0.25*(dn1 + dn2 - dn3 - dn4 - dn5 - dn6 + dn7 + dn8 - dn9 - dn10 + dn11 + dn12 + dn13 + dn14 - dn15 - dn16);\nmx16 = 0.25*(dn1 - dn2 - dn3 + dn4 - dn5 + dn6 + dn7 - dn8 - dn9 + dn10 + dn11 - dn12 + dn13 - dn14 - dn15 + dn16);\nfdn1.write(rin + 0.912106298*mx1);\nfdn2.write(0 - rin + 0.905258742*mx2);\nfdn3.write(rin + 0.897898555*mx3);\nfdn4.write(0 - rin + 0.89003911*mx4);\nfdn5.write(rin + 0.881141091*mx5);\nfdn6.write(0 - rin + 0.871784395*mx6);\nfdn7.write(rin + 0.861985579*mx7);\nfdn8.write(0 - rin + 0.851761845*mx8);\nfdn9.write(rin + 0.840602949*mx9);\nfdn10.write(0 - rin + 0.82854897*mx10);\nfdn11.write(rin + 0.815642787*mx11);\nfdn12.write(0 - rin + 0.801929821*mx12);\nfdn13.write(rin + 0.78745777*mx13);\nfdn14.write(0 - rin + 0.771307*mx14);\nfdn15.write(rin + 0.755487482*mx15);\nfdn16.write(0 - rin + 0.737209476*mx16);\n\n// ambiX outputs: dry sources + diffuse field (WET_GAIN / sqrt(2n+1) per channel)\namb1 = in1 + in2 + in3 + in4 + in5 + in6 + in7 + in8 + 0.8*dn1;\namb2 = in1*h1v1 + in2*h1v2 + in3*h1v3 + in4*h1v4 + in5*h1v5 + in6*h1v6 + in7*h1v7 + in8*h1v8 + 0.461880215*dn2;\namb3 = in1*h2v1 + in2*h2v2 + in3*h2v3 + in4*h2v4 + in5*h2v5 + in6*h2v6 + in7*h2v7 + in8*h2v8 + 0.461880215*dn3;\namb4 = in1*h3v1 + in2*h3v2 + in3*h3v3 + in4*h3v4 + in5*h3v5 + in6*h3v6 + in7*h3v7 + in8*h3v8 + 0.461880215*dn4;\namb5 = in1*h4v1 + in2*h4v2 + in3*h4v3 + in4*h4v4 + in5*h4v5 + in6*h4v6 + in7*h4v7 + in8*h4v8 + 0.357770876*dn5;\namb6 = in1*h5v1 + in2*h5v2 + in3*h5v3 + in4*h5v4 + in5*h5v5 + in6*h5v6 + in7*h5v7 + in8*h5v8 + 0.357770876*dn6;\namb7 = in1*h6v1 + in2*h6v2 + in3*h6v3 + in4*h6v4 + in5*h6v5 + in6*h6v6 + in7*h6v7 + in8*h6v8 + 0.357770876*dn7;\namb8 = in1*h7v1 + in2*h7v2 + in3*h7v3 + in4*h7v4 + in5*h7v5 + in6*h7v6 + in7*h7v7 + in8*h7v8 + 0.357770876*dn8;\namb9 = in1*h8v1 + in2*h8v2 + in3*h8v3 + in4*h8v4 + in5*h8v5 + in6*h8v6 + in7*h8v7 + in8*h8v8 + 0.357770876*dn9;\namb10 = in1*h9v1 + in2*h9v2 + in3*h9v3 + in4*h9v4 + in5*h9v5 + in6*h9v6 + in7*h9v7 + in8*h9v8 + 0.302371578*dn10;\namb11 = in1*h10v1 + in2*h10v2 + in3*h10v3 + in4*h10v4 + in5*h10v5 + in6*h10v6 + in7*h10v7 + in8*h10v8 + 0.302371578*dn11;\namb12 = in1*h11v1 + in2*h11v2 + in3*h11v3 + in4*h11v4 + in5*h11v5 + in6*h11v6 + in7*h11v7 + in8*h11v8 + 0.302371578*dn12;\namb13 = in1*h12v1 + in2*h12v2 + in3*h12v3 + in4*h12v4 + in5*h12v5 + in6*h12v6 + in7*h12v7 + in8*h12v8 + 0.302371578*dn13;\namb14 = in1*h13v1 + in2*h13v2 + in3*h13v3 + in4*h13v4 + in5*h13v5 + in6*h13v6 + in7*h13v7 + in8*h13v8 + 0.302371578*dn14;\namb15 = in1*h14v1 + in2*h14v2 + in3*h14v3 + in4*h14v4 + in5*h14v5 + in6*h14v6 + in7*h14v7 + in8*h14v8 + 0.302371578*dn15;\namb16 = in1*h15v1 + in2*h15v2 + in3*h15v3 + in4*h15v4 + in5*h15v5 + in6*h15v6 + in7*h15v7 + in8*h15v8 + 0.302371578*dn16;\nout1 = amb1;\nout2 = amb2;\nout3 = amb3;\nout4 = amb4;\nout5 = amb5;\nout6 = amb6;\nout7 = amb7;\nout8 = amb8;\nout9 = amb9;\nout10 = amb10;\nout11 = amb11;\nout12 = amb12;\nout13 = amb13;\nout14 = amb14;\nout15 = amb15;\nout16 = amb16;\nout17 = amb1;\nout18 = amb2;\nout19 = amb3;\nout20 = amb4;\nout21 = amb5;\nout22 = amb6;\nout23 = amb7;\nout24 = amb8;\nout25 = amb9;\nout26 = amb10;\nout27 = amb11;\nout28 = amb12;\nout29 = amb13;\nout30 = amb14;\nout31 = amb15;\nout32 = amb16;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 2"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          140.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 3"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          200.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 4"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          260.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 5"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          320.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 6"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          380.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 7"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 8"
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          500.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 9"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          560.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 10"
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 11"
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          680.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 12"
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          740.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 13"
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          800.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 14"
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          860.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 15"
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          920.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 16"
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          980.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 17"
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1040.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 18"
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1100.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 19"
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1160.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 20"
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1220.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 21"
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1280.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 22"
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1340.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 23"
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1400.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 24"
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1460.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 25"
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1520.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 26"
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1580.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 27"
        }
       },
       {
        "box": {
         "id": "obj-37",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1640.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 28"
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1700.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 29"
        }
       },
       {
        "box": {
         "id": "obj-39",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1760.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 30"
        }
       },
       {
        "box": {
         "id": "obj-40",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1820.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 31"
        }
       },
       {
        "box": {
         "id": "obj-41",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1880.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 32"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-1",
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
          "obj-2",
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
          "obj-3",
          0
         ],
         "destination": [
          "obj-9",
          2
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
          "obj-9",
          3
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
          4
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
          "obj-9",
          5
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
          "obj-9",
          6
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
          7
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
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
          1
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
          "obj-9",
          2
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
          "obj-9",
          3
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
          "obj-9",
          4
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
          "obj-9",
          5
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
          "obj-9",
          6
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
          7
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
          "obj-9",
          8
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
          "obj-9",
          9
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
          "obj-9",
          10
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
          "obj-9",
          11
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
          "obj-9",
          12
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
          "obj-9",
          13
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
          "obj-9",
          14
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
          "obj-9",
          15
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
          "obj-9",
          16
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
          "obj-9",
          17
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
          "obj-9",
          18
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
          "obj-9",
          19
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
          "obj-9",
          20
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
          "obj-9",
          21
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
          "obj-9",
          22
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
          "obj-9",
          23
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
          "obj-9",
          24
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
          "obj-9",
          25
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
          "obj-9",
          26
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
          "obj-9",
          27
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
          "obj-9",
          28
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
          "obj-9",
          29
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
          "obj-9",
          30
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
          "obj-9",
          31
         ],
         "destination": [
          "obj-41",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "newobj",
     "numinlets": 16,
     "numoutlets": 1,
     "patching_rect": [
      160.0,
      1035.0,
      242.06451612903226,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "sfrecord~ 16"
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "newobj",
     "numinlets": 16,
     "numoutlets": 2,
     "patching_rect": [
      397.93548387096774,
      1070.0,
      242.06451612903226,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       80.0,
       80.0,
       980.0,
       780.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          80.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 2"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          140.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 3"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          200.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 4"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          260.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 5"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          320.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 6"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          380.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 7"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          440.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 8"
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          500.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 9"
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 10"
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          620.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 11"
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          680.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 12"
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          740.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 13"
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          800.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 14"
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 15"
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          920.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 16"
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "codebox",
         "numinlets": 16,
         "numoutlets": 2,
         "patching_rect": [
          20.0,
          70.0,
          900.0,
          600.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "code": "// BINAURAL DECODER  ambiX order 3 (16 inputs) -> headphones (2 outputs).\n// 1) max-rE quadrature decoder onto a 26-point Lebedev virtual loudspeaker array (exact to order 3).\n// 2) each virtual speaker -> spherical-head model (Brown & Duda 1998): interaural delay below 1.5 kHz,\n//    time-aligned above (avoids comb filtering), first-order head-shadow filter per ear,\n//    plus a gentle direction-dependent shelf (brighter above, duller behind).\n// Coefficients below are generated (see README). Head radius 8.75 cm, c = 343 m/s.\n\nHistory lps0(0); History lfl0(0); History lfr0(0); History lfc0(0);\nHistory xl0(0); History yl0(0); History xr0(0); History yr0(0);\nHistory lps1(0); History lfl1(0); History lfr1(0); History lfc1(0);\nHistory xl1(0); History yl1(0); History xr1(0); History yr1(0);\nHistory lps2(0); History lfl2(0); History lfr2(0); History lfc2(0);\nHistory xl2(0); History yl2(0); History xr2(0); History yr2(0);\nHistory lps3(0); History lfl3(0); History lfr3(0); History lfc3(0);\nHistory xl3(0); History yl3(0); History xr3(0); History yr3(0);\nHistory lps4(0); History lfl4(0); History lfr4(0); History lfc4(0);\nHistory xl4(0); History yl4(0); History xr4(0); History yr4(0);\nHistory lps5(0); History lfl5(0); History lfr5(0); History lfc5(0);\nHistory xl5(0); History yl5(0); History xr5(0); History yr5(0);\nHistory lps6(0); History lfl6(0); History lfr6(0); History lfc6(0);\nHistory xl6(0); History yl6(0); History xr6(0); History yr6(0);\nHistory lps7(0); History lfl7(0); History lfr7(0); History lfc7(0);\nHistory xl7(0); History yl7(0); History xr7(0); History yr7(0);\nHistory lps8(0); History lfl8(0); History lfr8(0); History lfc8(0);\nHistory xl8(0); History yl8(0); History xr8(0); History yr8(0);\nHistory lps9(0); History lfl9(0); History lfr9(0); History lfc9(0);\nHistory xl9(0); History yl9(0); History xr9(0); History yr9(0);\nHistory lps10(0); History lfl10(0); History lfr10(0); History lfc10(0);\nHistory xl10(0); History yl10(0); History xr10(0); History yr10(0);\nHistory lps11(0); History lfl11(0); History lfr11(0); History lfc11(0);\nHistory xl11(0); History yl11(0); History xr11(0); History yr11(0);\nHistory lps12(0); History lfl12(0); History lfr12(0); History lfc12(0);\nHistory xl12(0); History yl12(0); History xr12(0); History yr12(0);\nHistory lps13(0); History lfl13(0); History lfr13(0); History lfc13(0);\nHistory xl13(0); History yl13(0); History xr13(0); History yr13(0);\nHistory lps14(0); History lfl14(0); History lfr14(0); History lfc14(0);\nHistory xl14(0); History yl14(0); History xr14(0); History yr14(0);\nHistory lps15(0); History lfl15(0); History lfr15(0); History lfc15(0);\nHistory xl15(0); History yl15(0); History xr15(0); History yr15(0);\nHistory lps16(0); History lfl16(0); History lfr16(0); History lfc16(0);\nHistory xl16(0); History yl16(0); History xr16(0); History yr16(0);\nHistory lps17(0); History lfl17(0); History lfr17(0); History lfc17(0);\nHistory xl17(0); History yl17(0); History xr17(0); History yr17(0);\nHistory lps18(0); History lfl18(0); History lfr18(0); History lfc18(0);\nHistory xl18(0); History yl18(0); History xr18(0); History yr18(0);\nHistory lps19(0); History lfl19(0); History lfr19(0); History lfc19(0);\nHistory xl19(0); History yl19(0); History xr19(0); History yr19(0);\nHistory lps20(0); History lfl20(0); History lfr20(0); History lfc20(0);\nHistory xl20(0); History yl20(0); History xr20(0); History yr20(0);\nHistory lps21(0); History lfl21(0); History lfr21(0); History lfc21(0);\nHistory xl21(0); History yl21(0); History xr21(0); History yr21(0);\nHistory lps22(0); History lfl22(0); History lfr22(0); History lfc22(0);\nHistory xl22(0); History yl22(0); History xr22(0); History yr22(0);\nHistory lps23(0); History lfl23(0); History lfr23(0); History lfc23(0);\nHistory xl23(0); History yl23(0); History xr23(0); History yr23(0);\nHistory lps24(0); History lfl24(0); History lfr24(0); History lfc24(0);\nHistory xl24(0); History yl24(0); History xr24(0); History yr24(0);\nHistory lps25(0); History lfl25(0); History lfr25(0); History lfc25(0);\nHistory xl25(0); History yl25(0); History xr25(0); History yr25(0);\nDelay sd0(256);\nDelay sd1(256);\nDelay sd2(256);\nDelay sd3(256);\nDelay sd4(256);\nDelay sd5(256);\nDelay sd6(256);\nDelay sd7(256);\nDelay sd8(256);\nDelay sd9(256);\nDelay sd10(256);\nDelay sd11(256);\nDelay sd12(256);\nDelay sd13(256);\nDelay sd14(256);\nDelay sd15(256);\nDelay sd16(256);\nDelay sd17(256);\nDelay sd18(256);\nDelay sd19(256);\nDelay sd20(256);\nDelay sd21(256);\nDelay sd22(256);\nDelay sd23(256);\nDelay sd24(256);\nDelay sd25(256);\n\ncs = 1 - exp(-twopi*3000.0/samplerate);\ncx = 1 - exp(-twopi*1500.0/samplerate);\nkk = samplerate/3920.0;\niv = 1/(1 + kk);\nhsa = (1 - kk)*iv;\ntc = 0.000255102*samplerate + 1;\naccl = 0;\naccr = 0;\n\n// virtual speaker 0: (1.000, 0.000, 0.000)\nsp0 = 0.047619048*in1 + 0.122992967*in4 - 0.072839802*in7 + 0.126162238*in9 - 0.062052432*in14 + 0.080109346*in16;\nse0 = sp0;\ndl0 = sd0.read(0.000255102*samplerate + 1);\ndr0 = sd0.read(0.000255102*samplerate + 1);\ndc0 = sd0.read(tc);\nsd0.write(se0);\nfl0 = lfl0 + (dl0 - lfl0)*cx;\nlfl0 = fl0;\nfr0 = lfr0 + (dr0 - lfr0)*cx;\nlfr0 = fr0;\nfc0 = lfc0 + (dc0 - lfc0)*cx;\nlfc0 = fc0;\nel0 = fl0 + dc0 - fc0;\ner0 = fr0 + dc0 - fc0;\nol0 = ((1 + 0.756433855*kk)*el0 + (1 - 0.756433855*kk)*xl0)*iv - hsa*yl0;\nxl0 = el0;\nyl0 = ol0;\norr0 = ((1 + 0.756433855*kk)*er0 + (1 - 0.756433855*kk)*xr0)*iv - hsa*yr0;\nxr0 = er0;\nyr0 = orr0;\naccl = accl + ol0;\naccr = accr + orr0;\n\n// virtual speaker 1: (-1.000, 0.000, 0.000)\nsp1 = 0.047619048*in1 - 0.122992967*in4 - 0.072839802*in7 + 0.126162238*in9 + 0.062052432*in14 - 0.080109346*in16;\nls1 = lps1 + (sp1 - lps1)*cs;\nlps1 = ls1;\nse1 = sp1 - 0.369042656*(sp1 - ls1);\ndl1 = sd1.read(0.000255102*samplerate + 1);\ndr1 = sd1.read(0.000255102*samplerate + 1);\ndc1 = sd1.read(tc);\nsd1.write(se1);\nfl1 = lfl1 + (dl1 - lfl1)*cx;\nlfl1 = fl1;\nfr1 = lfr1 + (dr1 - lfr1)*cx;\nlfr1 = fr1;\nfc1 = lfc1 + (dc1 - lfc1)*cx;\nlfc1 = fc1;\nel1 = fl1 + dc1 - fc1;\ner1 = fr1 + dc1 - fc1;\nol1 = ((1 + 0.756433855*kk)*el1 + (1 - 0.756433855*kk)*xl1)*iv - hsa*yl1;\nxl1 = el1;\nyl1 = ol1;\norr1 = ((1 + 0.756433855*kk)*er1 + (1 - 0.756433855*kk)*xr1)*iv - hsa*yr1;\nxr1 = er1;\nyr1 = orr1;\naccl = accl + ol1;\naccr = accr + orr1;\n\n// virtual speaker 2: (0.000, 1.000, 0.000)\nsp2 = 0.047619048*in1 + 0.122992967*in2 - 0.072839802*in7 - 0.126162238*in9 - 0.080109346*in10 - 0.062052432*in12;\nse2 = sp2;\ndl2 = sd2.read(0.0*samplerate + 1);\ndr2 = sd2.read(0.000655815*samplerate + 1);\ndc2 = sd2.read(tc);\nsd2.write(se2);\nfl2 = lfl2 + (dl2 - lfl2)*cx;\nlfl2 = fl2;\nfr2 = lfr2 + (dr2 - lfr2)*cx;\nlfr2 = fr2;\nfc2 = lfc2 + (dc2 - lfc2)*cx;\nlfc2 = fc2;\nel2 = fl2 + dc2 - fc2;\ner2 = fr2 + dc2 - fc2;\nol2 = ((1 + 2.0*kk)*el2 + (1 - 2.0*kk)*xl2)*iv - hsa*yl2;\nxl2 = el2;\nyl2 = ol2;\norr2 = ((1 + 0.281433855*kk)*er2 + (1 - 0.281433855*kk)*xr2)*iv - hsa*yr2;\nxr2 = er2;\nyr2 = orr2;\naccl = accl + ol2;\naccr = accr + orr2;\n\n// virtual speaker 3: (0.000, -1.000, 0.000)\nsp3 = 0.047619048*in1 - 0.122992967*in2 - 0.072839802*in7 - 0.126162238*in9 + 0.080109346*in10 + 0.062052432*in12;\nse3 = sp3;\ndl3 = sd3.read(0.000655815*samplerate + 1);\ndr3 = sd3.read(0.0*samplerate + 1);\ndc3 = sd3.read(tc);\nsd3.write(se3);\nfl3 = lfl3 + (dl3 - lfl3)*cx;\nlfl3 = fl3;\nfr3 = lfr3 + (dr3 - lfr3)*cx;\nlfr3 = fr3;\nfc3 = lfc3 + (dc3 - lfc3)*cx;\nlfc3 = fc3;\nel3 = fl3 + dc3 - fc3;\ner3 = fr3 + dc3 - fc3;\nol3 = ((1 + 0.281433855*kk)*el3 + (1 - 0.281433855*kk)*xl3)*iv - hsa*yl3;\nxl3 = el3;\nyl3 = ol3;\norr3 = ((1 + 2.0*kk)*er3 + (1 - 2.0*kk)*xr3)*iv - hsa*yr3;\nxr3 = er3;\nyr3 = orr3;\naccl = accl + ol3;\naccr = accr + orr3;\n\n// virtual speaker 4: (0.000, 0.000, 1.000)\nsp4 = 0.047619048*in1 + 0.122992967*in3 + 0.145679605*in7 + 0.101331198*in13;\nls4 = lps4 + (sp4 - lps4)*cs;\nlps4 = ls4;\nse4 = sp4 + 0.333521432*(sp4 - ls4);\ndl4 = sd4.read(0.000255102*samplerate + 1);\ndr4 = sd4.read(0.000255102*samplerate + 1);\ndc4 = sd4.read(tc);\nsd4.write(se4);\nfl4 = lfl4 + (dl4 - lfl4)*cx;\nlfl4 = fl4;\nfr4 = lfr4 + (dr4 - lfr4)*cx;\nlfr4 = fr4;\nfc4 = lfc4 + (dc4 - lfc4)*cx;\nlfc4 = fc4;\nel4 = fl4 + dc4 - fc4;\ner4 = fr4 + dc4 - fc4;\nol4 = ((1 + 0.756433855*kk)*el4 + (1 - 0.756433855*kk)*xl4)*iv - hsa*yl4;\nxl4 = el4;\nyl4 = ol4;\norr4 = ((1 + 0.756433855*kk)*er4 + (1 - 0.756433855*kk)*xr4)*iv - hsa*yr4;\nxr4 = er4;\nyr4 = orr4;\naccl = accl + ol4;\naccr = accr + orr4;\n\n// virtual speaker 5: (0.000, 0.000, -1.000)\nsp5 = 0.047619048*in1 - 0.122992967*in3 + 0.145679605*in7 - 0.101331198*in13;\nls5 = lps5 + (sp5 - lps5)*cs;\nlps5 = ls5;\nse5 = sp5 - 0.250105791*(sp5 - ls5);\ndl5 = sd5.read(0.000255102*samplerate + 1);\ndr5 = sd5.read(0.000255102*samplerate + 1);\ndc5 = sd5.read(tc);\nsd5.write(se5);\nfl5 = lfl5 + (dl5 - lfl5)*cx;\nlfl5 = fl5;\nfr5 = lfr5 + (dr5 - lfr5)*cx;\nlfr5 = fr5;\nfc5 = lfc5 + (dc5 - lfc5)*cx;\nlfc5 = fc5;\nel5 = fl5 + dc5 - fc5;\ner5 = fr5 + dc5 - fc5;\nol5 = ((1 + 0.756433855*kk)*el5 + (1 - 0.756433855*kk)*xl5)*iv - hsa*yl5;\nxl5 = el5;\nyl5 = ol5;\norr5 = ((1 + 0.756433855*kk)*er5 + (1 - 0.756433855*kk)*xr5)*iv - hsa*yr5;\nxr5 = er5;\nyr5 = orr5;\naccl = accl + ol5;\naccr = accr + orr5;\n\n// virtual speaker 6: (0.707, 0.707, 0.000)\nsp6 = 0.038095238*in1 + 0.069575329*in2 + 0.069575329*in4 + 0.100929791*in5 - 0.058271842*in7 + 0.045316689*in10 - 0.035102157*in12 - 0.035102157*in14 - 0.045316689*in16;\nse6 = sp6;\ndl6 = sd6.read(0.000074718*samplerate + 1);\ndr6 = sd6.read(0.000455459*samplerate + 1);\ndc6 = sd6.read(tc);\nsd6.write(se6);\nfl6 = lfl6 + (dl6 - lfl6)*cx;\nlfl6 = fl6;\nfr6 = lfr6 + (dr6 - lfr6)*cx;\nlfr6 = fr6;\nfc6 = lfc6 + (dc6 - lfc6)*cx;\nlfc6 = fc6;\nel6 = fl6 + dc6 - fc6;\ner6 = fr6 + dc6 - fc6;\nol6 = ((1 + 1.60839599*kk)*el6 + (1 - 1.60839599*kk)*xl6)*iv - hsa*yl6;\nxl6 = el6;\nyl6 = ol6;\norr6 = ((1 + 0.14649631*kk)*er6 + (1 - 0.14649631*kk)*xr6)*iv - hsa*yr6;\nxr6 = er6;\nyr6 = orr6;\naccl = accl + ol6;\naccr = accr + orr6;\n\n// virtual speaker 7: (0.707, -0.707, 0.000)\nsp7 = 0.038095238*in1 - 0.069575329*in2 + 0.069575329*in4 - 0.100929791*in5 - 0.058271842*in7 - 0.045316689*in10 + 0.035102157*in12 - 0.035102157*in14 - 0.045316689*in16;\nse7 = sp7;\ndl7 = sd7.read(0.000455459*samplerate + 1);\ndr7 = sd7.read(0.000074718*samplerate + 1);\ndc7 = sd7.read(tc);\nsd7.write(se7);\nfl7 = lfl7 + (dl7 - lfl7)*cx;\nlfl7 = fl7;\nfr7 = lfr7 + (dr7 - lfr7)*cx;\nlfr7 = fr7;\nfc7 = lfc7 + (dc7 - lfc7)*cx;\nlfc7 = fc7;\nel7 = fl7 + dc7 - fc7;\ner7 = fr7 + dc7 - fc7;\nol7 = ((1 + 0.14649631*kk)*el7 + (1 - 0.14649631*kk)*xl7)*iv - hsa*yl7;\nxl7 = el7;\nyl7 = ol7;\norr7 = ((1 + 1.60839599*kk)*er7 + (1 - 1.60839599*kk)*xr7)*iv - hsa*yr7;\nxr7 = er7;\nyr7 = orr7;\naccl = accl + ol7;\naccr = accr + orr7;\n\n// virtual speaker 8: (-0.707, 0.707, 0.000)\nsp8 = 0.038095238*in1 + 0.069575329*in2 - 0.069575329*in4 - 0.100929791*in5 - 0.058271842*in7 + 0.045316689*in10 - 0.035102157*in12 + 0.035102157*in14 + 0.045316689*in16;\nls8 = lps8 + (sp8 - lps8)*cs;\nlps8 = ls8;\nse8 = sp8 - 0.277931094*(sp8 - ls8);\ndl8 = sd8.read(0.000074718*samplerate + 1);\ndr8 = sd8.read(0.000455459*samplerate + 1);\ndc8 = sd8.read(tc);\nsd8.write(se8);\nfl8 = lfl8 + (dl8 - lfl8)*cx;\nlfl8 = fl8;\nfr8 = lfr8 + (dr8 - lfr8)*cx;\nlfr8 = fr8;\nfc8 = lfc8 + (dc8 - lfc8)*cx;\nlfc8 = fc8;\nel8 = fl8 + dc8 - fc8;\ner8 = fr8 + dc8 - fc8;\nol8 = ((1 + 1.60839599*kk)*el8 + (1 - 1.60839599*kk)*xl8)*iv - hsa*yl8;\nxl8 = el8;\nyl8 = ol8;\norr8 = ((1 + 0.14649631*kk)*er8 + (1 - 0.14649631*kk)*xr8)*iv - hsa*yr8;\nxr8 = er8;\nyr8 = orr8;\naccl = accl + ol8;\naccr = accr + orr8;\n\n// virtual speaker 9: (-0.707, -0.707, 0.000)\nsp9 = 0.038095238*in1 - 0.069575329*in2 - 0.069575329*in4 + 0.100929791*in5 - 0.058271842*in7 - 0.045316689*in10 + 0.035102157*in12 + 0.035102157*in14 + 0.045316689*in16;\nls9 = lps9 + (sp9 - lps9)*cs;\nlps9 = ls9;\nse9 = sp9 - 0.277931094*(sp9 - ls9);\ndl9 = sd9.read(0.000455459*samplerate + 1);\ndr9 = sd9.read(0.000074718*samplerate + 1);\ndc9 = sd9.read(tc);\nsd9.write(se9);\nfl9 = lfl9 + (dl9 - lfl9)*cx;\nlfl9 = fl9;\nfr9 = lfr9 + (dr9 - lfr9)*cx;\nlfr9 = fr9;\nfc9 = lfc9 + (dc9 - lfc9)*cx;\nlfc9 = fc9;\nel9 = fl9 + dc9 - fc9;\ner9 = fr9 + dc9 - fc9;\nol9 = ((1 + 0.14649631*kk)*el9 + (1 - 0.14649631*kk)*xl9)*iv - hsa*yl9;\nxl9 = el9;\nyl9 = ol9;\norr9 = ((1 + 1.60839599*kk)*er9 + (1 - 1.60839599*kk)*xr9)*iv - hsa*yr9;\nxr9 = er9;\nyr9 = orr9;\naccl = accl + ol9;\naccr = accr + orr9;\n\n// virtual speaker 10: (0.707, 0.000, 0.707)\nsp10 = 0.038095238*in1 + 0.069575329*in3 + 0.069575329*in4 + 0.029135921*in7 + 0.100929791*in8 + 0.050464895*in9 - 0.014330395*in13 + 0.052653235*in14 + 0.055501383*in15 + 0.022658345*in16;\nls10 = lps10 + (sp10 - lps10)*cs;\nlps10 = ls10;\nse10 = sp10 + 0.225711745*(sp10 - ls10);\ndl10 = sd10.read(0.000255102*samplerate + 1);\ndr10 = sd10.read(0.000255102*samplerate + 1);\ndc10 = sd10.read(tc);\nsd10.write(se10);\nfl10 = lfl10 + (dl10 - lfl10)*cx;\nlfl10 = fl10;\nfr10 = lfr10 + (dr10 - lfr10)*cx;\nlfr10 = fr10;\nfc10 = lfc10 + (dc10 - lfc10)*cx;\nlfc10 = fc10;\nel10 = fl10 + dc10 - fc10;\ner10 = fr10 + dc10 - fc10;\nol10 = ((1 + 0.756433855*kk)*el10 + (1 - 0.756433855*kk)*xl10)*iv - hsa*yl10;\nxl10 = el10;\nyl10 = ol10;\norr10 = ((1 + 0.756433855*kk)*er10 + (1 - 0.756433855*kk)*xr10)*iv - hsa*yr10;\nxr10 = er10;\nyr10 = orr10;\naccl = accl + ol10;\naccr = accr + orr10;\n\n// virtual speaker 11: (0.707, 0.000, -0.707)\nsp11 = 0.038095238*in1 - 0.069575329*in3 + 0.069575329*in4 + 0.029135921*in7 - 0.100929791*in8 + 0.050464895*in9 + 0.014330395*in13 + 0.052653235*in14 - 0.055501383*in15 + 0.022658345*in16;\nls11 = lps11 + (sp11 - lps11)*cs;\nlps11 = ls11;\nse11 = sp11 - 0.184147493*(sp11 - ls11);\ndl11 = sd11.read(0.000255102*samplerate + 1);\ndr11 = sd11.read(0.000255102*samplerate + 1);\ndc11 = sd11.read(tc);\nsd11.write(se11);\nfl11 = lfl11 + (dl11 - lfl11)*cx;\nlfl11 = fl11;\nfr11 = lfr11 + (dr11 - lfr11)*cx;\nlfr11 = fr11;\nfc11 = lfc11 + (dc11 - lfc11)*cx;\nlfc11 = fc11;\nel11 = fl11 + dc11 - fc11;\ner11 = fr11 + dc11 - fc11;\nol11 = ((1 + 0.756433855*kk)*el11 + (1 - 0.756433855*kk)*xl11)*iv - hsa*yl11;\nxl11 = el11;\nyl11 = ol11;\norr11 = ((1 + 0.756433855*kk)*er11 + (1 - 0.756433855*kk)*xr11)*iv - hsa*yr11;\nxr11 = er11;\nyr11 = orr11;\naccl = accl + ol11;\naccr = accr + orr11;\n\n// virtual speaker 12: (-0.707, 0.000, 0.707)\nsp12 = 0.038095238*in1 + 0.069575329*in3 - 0.069575329*in4 + 0.029135921*in7 - 0.100929791*in8 + 0.050464895*in9 - 0.014330395*in13 - 0.052653235*in14 + 0.055501383*in15 - 0.022658345*in16;\nls12 = lps12 + (sp12 - lps12)*cs;\nlps12 = ls12;\nse12 = sp12 - 0.114951661*(sp12 - ls12);\ndl12 = sd12.read(0.000255102*samplerate + 1);\ndr12 = sd12.read(0.000255102*samplerate + 1);\ndc12 = sd12.read(tc);\nsd12.write(se12);\nfl12 = lfl12 + (dl12 - lfl12)*cx;\nlfl12 = fl12;\nfr12 = lfr12 + (dr12 - lfr12)*cx;\nlfr12 = fr12;\nfc12 = lfc12 + (dc12 - lfc12)*cx;\nlfc12 = fc12;\nel12 = fl12 + dc12 - fc12;\ner12 = fr12 + dc12 - fc12;\nol12 = ((1 + 0.756433855*kk)*el12 + (1 - 0.756433855*kk)*xl12)*iv - hsa*yl12;\nxl12 = el12;\nyl12 = ol12;\norr12 = ((1 + 0.756433855*kk)*er12 + (1 - 0.756433855*kk)*xr12)*iv - hsa*yr12;\nxr12 = er12;\nyr12 = orr12;\naccl = accl + ol12;\naccr = accr + orr12;\n\n// virtual speaker 13: (-0.707, 0.000, -0.707)\nsp13 = 0.038095238*in1 - 0.069575329*in3 - 0.069575329*in4 + 0.029135921*in7 + 0.100929791*in8 + 0.050464895*in9 + 0.014330395*in13 - 0.052653235*in14 - 0.055501383*in15 - 0.022658345*in16;\nls13 = lps13 + (sp13 - lps13)*cs;\nlps13 = ls13;\nse13 = sp13 - 0.410898273*(sp13 - ls13);\ndl13 = sd13.read(0.000255102*samplerate + 1);\ndr13 = sd13.read(0.000255102*samplerate + 1);\ndc13 = sd13.read(tc);\nsd13.write(se13);\nfl13 = lfl13 + (dl13 - lfl13)*cx;\nlfl13 = fl13;\nfr13 = lfr13 + (dr13 - lfr13)*cx;\nlfr13 = fr13;\nfc13 = lfc13 + (dc13 - lfc13)*cx;\nlfc13 = fc13;\nel13 = fl13 + dc13 - fc13;\ner13 = fr13 + dc13 - fc13;\nol13 = ((1 + 0.756433855*kk)*el13 + (1 - 0.756433855*kk)*xl13)*iv - hsa*yl13;\nxl13 = el13;\nyl13 = ol13;\norr13 = ((1 + 0.756433855*kk)*er13 + (1 - 0.756433855*kk)*xr13)*iv - hsa*yr13;\nxr13 = er13;\nyr13 = orr13;\naccl = accl + ol13;\naccr = accr + orr13;\n\n// virtual speaker 14: (0.000, 0.707, 0.707)\nsp14 = 0.038095238*in1 + 0.069575329*in2 + 0.069575329*in3 + 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 - 0.022658345*in10 + 0.052653235*in12 - 0.014330395*in13 - 0.055501383*in15;\nls14 = lps14 + (sp14 - lps14)*cs;\nlps14 = ls14;\nse14 = sp14 + 0.225711745*(sp14 - ls14);\ndl14 = sd14.read(0.000074718*samplerate + 1);\ndr14 = sd14.read(0.000455459*samplerate + 1);\ndc14 = sd14.read(tc);\nsd14.write(se14);\nfl14 = lfl14 + (dl14 - lfl14)*cx;\nlfl14 = fl14;\nfr14 = lfr14 + (dr14 - lfr14)*cx;\nlfr14 = fr14;\nfc14 = lfc14 + (dc14 - lfc14)*cx;\nlfc14 = fc14;\nel14 = fl14 + dc14 - fc14;\ner14 = fr14 + dc14 - fc14;\nol14 = ((1 + 1.60839599*kk)*el14 + (1 - 1.60839599*kk)*xl14)*iv - hsa*yl14;\nxl14 = el14;\nyl14 = ol14;\norr14 = ((1 + 0.14649631*kk)*er14 + (1 - 0.14649631*kk)*xr14)*iv - hsa*yr14;\nxr14 = er14;\nyr14 = orr14;\naccl = accl + ol14;\naccr = accr + orr14;\n\n// virtual speaker 15: (0.000, 0.707, -0.707)\nsp15 = 0.038095238*in1 + 0.069575329*in2 - 0.069575329*in3 - 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 - 0.022658345*in10 + 0.052653235*in12 + 0.014330395*in13 + 0.055501383*in15;\nls15 = lps15 + (sp15 - lps15)*cs;\nlps15 = ls15;\nse15 = sp15 - 0.184147493*(sp15 - ls15);\ndl15 = sd15.read(0.000074718*samplerate + 1);\ndr15 = sd15.read(0.000455459*samplerate + 1);\ndc15 = sd15.read(tc);\nsd15.write(se15);\nfl15 = lfl15 + (dl15 - lfl15)*cx;\nlfl15 = fl15;\nfr15 = lfr15 + (dr15 - lfr15)*cx;\nlfr15 = fr15;\nfc15 = lfc15 + (dc15 - lfc15)*cx;\nlfc15 = fc15;\nel15 = fl15 + dc15 - fc15;\ner15 = fr15 + dc15 - fc15;\nol15 = ((1 + 1.60839599*kk)*el15 + (1 - 1.60839599*kk)*xl15)*iv - hsa*yl15;\nxl15 = el15;\nyl15 = ol15;\norr15 = ((1 + 0.14649631*kk)*er15 + (1 - 0.14649631*kk)*xr15)*iv - hsa*yr15;\nxr15 = er15;\nyr15 = orr15;\naccl = accl + ol15;\naccr = accr + orr15;\n\n// virtual speaker 16: (0.000, -0.707, 0.707)\nsp16 = 0.038095238*in1 - 0.069575329*in2 + 0.069575329*in3 - 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 + 0.022658345*in10 - 0.052653235*in12 - 0.014330395*in13 - 0.055501383*in15;\nls16 = lps16 + (sp16 - lps16)*cs;\nlps16 = ls16;\nse16 = sp16 + 0.225711745*(sp16 - ls16);\ndl16 = sd16.read(0.000455459*samplerate + 1);\ndr16 = sd16.read(0.000074718*samplerate + 1);\ndc16 = sd16.read(tc);\nsd16.write(se16);\nfl16 = lfl16 + (dl16 - lfl16)*cx;\nlfl16 = fl16;\nfr16 = lfr16 + (dr16 - lfr16)*cx;\nlfr16 = fr16;\nfc16 = lfc16 + (dc16 - lfc16)*cx;\nlfc16 = fc16;\nel16 = fl16 + dc16 - fc16;\ner16 = fr16 + dc16 - fc16;\nol16 = ((1 + 0.14649631*kk)*el16 + (1 - 0.14649631*kk)*xl16)*iv - hsa*yl16;\nxl16 = el16;\nyl16 = ol16;\norr16 = ((1 + 1.60839599*kk)*er16 + (1 - 1.60839599*kk)*xr16)*iv - hsa*yr16;\nxr16 = er16;\nyr16 = orr16;\naccl = accl + ol16;\naccr = accr + orr16;\n\n// virtual speaker 17: (0.000, -0.707, -0.707)\nsp17 = 0.038095238*in1 - 0.069575329*in2 - 0.069575329*in3 + 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 + 0.022658345*in10 - 0.052653235*in12 + 0.014330395*in13 + 0.055501383*in15;\nls17 = lps17 + (sp17 - lps17)*cs;\nlps17 = ls17;\nse17 = sp17 - 0.184147493*(sp17 - ls17);\ndl17 = sd17.read(0.000455459*samplerate + 1);\ndr17 = sd17.read(0.000074718*samplerate + 1);\ndc17 = sd17.read(tc);\nsd17.write(se17);\nfl17 = lfl17 + (dl17 - lfl17)*cx;\nlfl17 = fl17;\nfr17 = lfr17 + (dr17 - lfr17)*cx;\nlfr17 = fr17;\nfc17 = lfc17 + (dc17 - lfc17)*cx;\nlfc17 = fc17;\nel17 = fl17 + dc17 - fc17;\ner17 = fr17 + dc17 - fc17;\nol17 = ((1 + 0.14649631*kk)*el17 + (1 - 0.14649631*kk)*xl17)*iv - hsa*yl17;\nxl17 = el17;\nyl17 = ol17;\norr17 = ((1 + 1.60839599*kk)*er17 + (1 - 1.60839599*kk)*xr17)*iv - hsa*yr17;\nxr17 = er17;\nyr17 = orr17;\naccl = accl + ol17;\naccr = accr + orr17;\n\n// virtual speaker 18: (0.577, 0.577, 0.577)\nsp18 = 0.032142857*in1 + 0.047931765*in2 + 0.047931765*in3 + 0.047931765*in4 + 0.056773007*in5 + 0.056773007*in6 + 0.056773007*in8 + 0.020813019*in10 + 0.050981275*in11 + 0.016121695*in12 - 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls18 = lps18 + (sp18 - lps18)*cs;\nlps18 = ls18;\nse18 = sp18 + 0.180779443*(sp18 - ls18);\ndl18 = sd18.read(0.000107819*samplerate + 1);\ndr18 = sd18.read(0.000412112*samplerate + 1);\ndc18 = sd18.read(tc);\nsd18.write(se18);\nfl18 = lfl18 + (dl18 - lfl18)*cx;\nlfl18 = fl18;\nfr18 = lfr18 + (dr18 - lfr18)*cx;\nlfr18 = fr18;\nfc18 = lfc18 + (dc18 - lfc18)*cx;\nlfc18 = fc18;\nel18 = fl18 + dc18 - fc18;\ner18 = fr18 + dc18 - fc18;\nol18 = ((1 + 1.441199565*kk)*el18 + (1 - 1.441199565*kk)*xl18)*iv - hsa*yl18;\nxl18 = el18;\nyl18 = ol18;\norr18 = ((1 + 0.224658245*kk)*er18 + (1 - 0.224658245*kk)*xr18)*iv - hsa*yr18;\nxr18 = er18;\nyr18 = orr18;\naccl = accl + ol18;\naccr = accr + orr18;\n\n// virtual speaker 19: (0.577, 0.577, -0.577)\nsp19 = 0.032142857*in1 + 0.047931765*in2 - 0.047931765*in3 + 0.047931765*in4 + 0.056773007*in5 - 0.056773007*in6 - 0.056773007*in8 + 0.020813019*in10 - 0.050981275*in11 + 0.016121695*in12 + 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls19 = lps19 + (sp19 - lps19)*cs;\nlps19 = ls19;\nse19 = sp19 - 0.153101787*(sp19 - ls19);\ndl19 = sd19.read(0.000107819*samplerate + 1);\ndr19 = sd19.read(0.000412112*samplerate + 1);\ndc19 = sd19.read(tc);\nsd19.write(se19);\nfl19 = lfl19 + (dl19 - lfl19)*cx;\nlfl19 = fl19;\nfr19 = lfr19 + (dr19 - lfr19)*cx;\nlfr19 = fr19;\nfc19 = lfc19 + (dc19 - lfc19)*cx;\nlfc19 = fc19;\nel19 = fl19 + dc19 - fc19;\ner19 = fr19 + dc19 - fc19;\nol19 = ((1 + 1.441199565*kk)*el19 + (1 - 1.441199565*kk)*xl19)*iv - hsa*yl19;\nxl19 = el19;\nyl19 = ol19;\norr19 = ((1 + 0.224658245*kk)*er19 + (1 - 0.224658245*kk)*xr19)*iv - hsa*yr19;\nxr19 = er19;\nyr19 = orr19;\naccl = accl + ol19;\naccr = accr + orr19;\n\n// virtual speaker 20: (0.577, -0.577, 0.577)\nsp20 = 0.032142857*in1 - 0.047931765*in2 + 0.047931765*in3 + 0.047931765*in4 - 0.056773007*in5 - 0.056773007*in6 + 0.056773007*in8 - 0.020813019*in10 - 0.050981275*in11 - 0.016121695*in12 - 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls20 = lps20 + (sp20 - lps20)*cs;\nlps20 = ls20;\nse20 = sp20 + 0.180779443*(sp20 - ls20);\ndl20 = sd20.read(0.000412112*samplerate + 1);\ndr20 = sd20.read(0.000107819*samplerate + 1);\ndc20 = sd20.read(tc);\nsd20.write(se20);\nfl20 = lfl20 + (dl20 - lfl20)*cx;\nlfl20 = fl20;\nfr20 = lfr20 + (dr20 - lfr20)*cx;\nlfr20 = fr20;\nfc20 = lfc20 + (dc20 - lfc20)*cx;\nlfc20 = fc20;\nel20 = fl20 + dc20 - fc20;\ner20 = fr20 + dc20 - fc20;\nol20 = ((1 + 0.224658245*kk)*el20 + (1 - 0.224658245*kk)*xl20)*iv - hsa*yl20;\nxl20 = el20;\nyl20 = ol20;\norr20 = ((1 + 1.441199565*kk)*er20 + (1 - 1.441199565*kk)*xr20)*iv - hsa*yr20;\nxr20 = er20;\nyr20 = orr20;\naccl = accl + ol20;\naccr = accr + orr20;\n\n// virtual speaker 21: (0.577, -0.577, -0.577)\nsp21 = 0.032142857*in1 - 0.047931765*in2 - 0.047931765*in3 + 0.047931765*in4 - 0.056773007*in5 + 0.056773007*in6 - 0.056773007*in8 - 0.020813019*in10 + 0.050981275*in11 - 0.016121695*in12 + 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls21 = lps21 + (sp21 - lps21)*cs;\nlps21 = ls21;\nse21 = sp21 - 0.153101787*(sp21 - ls21);\ndl21 = sd21.read(0.000412112*samplerate + 1);\ndr21 = sd21.read(0.000107819*samplerate + 1);\ndc21 = sd21.read(tc);\nsd21.write(se21);\nfl21 = lfl21 + (dl21 - lfl21)*cx;\nlfl21 = fl21;\nfr21 = lfr21 + (dr21 - lfr21)*cx;\nlfr21 = fr21;\nfc21 = lfc21 + (dc21 - lfc21)*cx;\nlfc21 = fc21;\nel21 = fl21 + dc21 - fc21;\ner21 = fr21 + dc21 - fc21;\nol21 = ((1 + 0.224658245*kk)*el21 + (1 - 0.224658245*kk)*xl21)*iv - hsa*yl21;\nxl21 = el21;\nyl21 = ol21;\norr21 = ((1 + 1.441199565*kk)*er21 + (1 - 1.441199565*kk)*xr21)*iv - hsa*yr21;\nxr21 = er21;\nyr21 = orr21;\naccl = accl + ol21;\naccr = accr + orr21;\n\n// virtual speaker 22: (-0.577, 0.577, 0.577)\nsp22 = 0.032142857*in1 + 0.047931765*in2 + 0.047931765*in3 - 0.047931765*in4 - 0.056773007*in5 + 0.056773007*in6 - 0.056773007*in8 + 0.020813019*in10 - 0.050981275*in11 + 0.016121695*in12 - 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls22 = lps22 + (sp22 - lps22)*cs;\nlps22 = ls22;\nse22 = sp22 - 0.094895488*(sp22 - ls22);\ndl22 = sd22.read(0.000107819*samplerate + 1);\ndr22 = sd22.read(0.000412112*samplerate + 1);\ndc22 = sd22.read(tc);\nsd22.write(se22);\nfl22 = lfl22 + (dl22 - lfl22)*cx;\nlfl22 = fl22;\nfr22 = lfr22 + (dr22 - lfr22)*cx;\nlfr22 = fr22;\nfc22 = lfc22 + (dc22 - lfc22)*cx;\nlfc22 = fc22;\nel22 = fl22 + dc22 - fc22;\ner22 = fr22 + dc22 - fc22;\nol22 = ((1 + 1.441199565*kk)*el22 + (1 - 1.441199565*kk)*xl22)*iv - hsa*yl22;\nxl22 = el22;\nyl22 = ol22;\norr22 = ((1 + 0.224658245*kk)*er22 + (1 - 0.224658245*kk)*xr22)*iv - hsa*yr22;\nxr22 = er22;\nyr22 = orr22;\naccl = accl + ol22;\naccr = accr + orr22;\n\n// virtual speaker 23: (-0.577, 0.577, -0.577)\nsp23 = 0.032142857*in1 + 0.047931765*in2 - 0.047931765*in3 - 0.047931765*in4 - 0.056773007*in5 - 0.056773007*in6 + 0.056773007*in8 + 0.020813019*in10 + 0.050981275*in11 + 0.016121695*in12 + 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls23 = lps23 + (sp23 - lps23)*cs;\nlps23 = ls23;\nse23 = sp23 - 0.350825933*(sp23 - ls23);\ndl23 = sd23.read(0.000107819*samplerate + 1);\ndr23 = sd23.read(0.000412112*samplerate + 1);\ndc23 = sd23.read(tc);\nsd23.write(se23);\nfl23 = lfl23 + (dl23 - lfl23)*cx;\nlfl23 = fl23;\nfr23 = lfr23 + (dr23 - lfr23)*cx;\nlfr23 = fr23;\nfc23 = lfc23 + (dc23 - lfc23)*cx;\nlfc23 = fc23;\nel23 = fl23 + dc23 - fc23;\ner23 = fr23 + dc23 - fc23;\nol23 = ((1 + 1.441199565*kk)*el23 + (1 - 1.441199565*kk)*xl23)*iv - hsa*yl23;\nxl23 = el23;\nyl23 = ol23;\norr23 = ((1 + 0.224658245*kk)*er23 + (1 - 0.224658245*kk)*xr23)*iv - hsa*yr23;\nxr23 = er23;\nyr23 = orr23;\naccl = accl + ol23;\naccr = accr + orr23;\n\n// virtual speaker 24: (-0.577, -0.577, 0.577)\nsp24 = 0.032142857*in1 - 0.047931765*in2 + 0.047931765*in3 - 0.047931765*in4 + 0.056773007*in5 - 0.056773007*in6 - 0.056773007*in8 - 0.020813019*in10 + 0.050981275*in11 - 0.016121695*in12 - 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls24 = lps24 + (sp24 - lps24)*cs;\nlps24 = ls24;\nse24 = sp24 - 0.094895488*(sp24 - ls24);\ndl24 = sd24.read(0.000412112*samplerate + 1);\ndr24 = sd24.read(0.000107819*samplerate + 1);\ndc24 = sd24.read(tc);\nsd24.write(se24);\nfl24 = lfl24 + (dl24 - lfl24)*cx;\nlfl24 = fl24;\nfr24 = lfr24 + (dr24 - lfr24)*cx;\nlfr24 = fr24;\nfc24 = lfc24 + (dc24 - lfc24)*cx;\nlfc24 = fc24;\nel24 = fl24 + dc24 - fc24;\ner24 = fr24 + dc24 - fc24;\nol24 = ((1 + 0.224658245*kk)*el24 + (1 - 0.224658245*kk)*xl24)*iv - hsa*yl24;\nxl24 = el24;\nyl24 = ol24;\norr24 = ((1 + 1.441199565*kk)*er24 + (1 - 1.441199565*kk)*xr24)*iv - hsa*yr24;\nxr24 = er24;\nyr24 = orr24;\naccl = accl + ol24;\naccr = accr + orr24;\n\n// virtual speaker 25: (-0.577, -0.577, -0.577)\nsp25 = 0.032142857*in1 - 0.047931765*in2 - 0.047931765*in3 - 0.047931765*in4 + 0.056773007*in5 + 0.056773007*in6 + 0.056773007*in8 - 0.020813019*in10 - 0.050981275*in11 - 0.016121695*in12 + 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls25 = lps25 + (sp25 - lps25)*cs;\nlps25 = ls25;\nse25 = sp25 - 0.350825933*(sp25 - ls25);\ndl25 = sd25.read(0.000412112*samplerate + 1);\ndr25 = sd25.read(0.000107819*samplerate + 1);\ndc25 = sd25.read(tc);\nsd25.write(se25);\nfl25 = lfl25 + (dl25 - lfl25)*cx;\nlfl25 = fl25;\nfr25 = lfr25 + (dr25 - lfr25)*cx;\nlfr25 = fr25;\nfc25 = lfc25 + (dc25 - lfc25)*cx;\nlfc25 = fc25;\nel25 = fl25 + dc25 - fc25;\ner25 = fr25 + dc25 - fc25;\nol25 = ((1 + 0.224658245*kk)*el25 + (1 - 0.224658245*kk)*xl25)*iv - hsa*yl25;\nxl25 = el25;\nyl25 = ol25;\norr25 = ((1 + 1.441199565*kk)*er25 + (1 - 1.441199565*kk)*xr25)*iv - hsa*yr25;\nxr25 = er25;\nyr25 = orr25;\naccl = accl + ol25;\naccr = accr + orr25;\n\nout1 = accl;\nout2 = accr;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          700.0,
          45.0,
          22.0
         ],
         "text": "out 2"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-1",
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
          "obj-2",
          0
         ],
         "destination": [
          "obj-17",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-17",
          2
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
          "obj-17",
          3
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
          "obj-17",
          4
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
          5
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
          6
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
          "obj-17",
          7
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
          8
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
          9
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
          "obj-17",
          10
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
          "obj-17",
          11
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
          12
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
          "obj-17",
          13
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
          "obj-17",
          14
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
          15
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
          "obj-18",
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
          "obj-19",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      160.0,
      1065.0,
      230.0,
      34.0
     ],
     "text": "16-ch ambiX recording (decode later on\nany loudspeaker array, e.g. IEM Plug-in Suite)",
     "fontsize": 11.0,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      660.0,
      1072.0,
      640.0,
      20.0
     ],
     "text": "5 · BINAURAL DECODER  26-point Lebedev virtual array (max-rE) → spherical-head ITD + head shadow",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      740.0,
      1105.0,
      420.0,
      20.0
     ],
     "text": "6 · OUTPUT  recordings are taken before the monitor volume",
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      397.93548387096774,
      1130.0,
      90.0,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "clip~ -1. 1."
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      621.0,
      1130.0,
      90.0,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "clip~ -1. 1."
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      397.93548387096774,
      1180.0,
      242.06451612903226,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "sfrecord~ 2"
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      1135.0,
      72.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.vol"
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      840.0,
      1135.0,
      90.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "loadmess 0.6"
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      1165.0,
      140.0,
      18.0
     ],
     "outlettype": [
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      756.0,
      128.0,
      290.0,
      16.0
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "bgcolor": [
      0.07,
      0.08,
      0.1,
      1.0
     ],
     "knobcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "elementcolor": [
      0.4,
      0.45,
      0.52,
      1.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      1195.0,
      90.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "expr $f1*$f1"
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740.0,
      1225.0,
      51.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "$1 40"
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      740.0,
      1255.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "obj-99",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      160.0,
      1300.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "*~ 0."
    }
   },
   {
    "box": {
     "id": "obj-100",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      700.0,
      1300.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "signal"
     ],
     "text": "*~ 0."
    }
   },
   {
    "box": {
     "id": "obj-101",
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      400.0,
      1350.0,
      45.0,
      45.0
     ],
     "presentation": 1,
     "presentation_rect": [
      702.0,
      90.0,
      45.0,
      45.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-102",
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      300.0,
      1350.0,
      12.0,
      60.0
     ],
     "outlettype": [
      "float"
     ],
     "presentation": 1,
     "presentation_rect": [
      1058.0,
      86.0,
      10.0,
      64.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-103",
     "maxclass": "meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      540.0,
      1350.0,
      12.0,
      60.0
     ],
     "outlettype": [
      "float"
     ],
     "presentation": 1,
     "presentation_rect": [
      1072.0,
      86.0,
      10.0,
      64.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-104",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      885.0,
      72.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.rec"
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      920.0,
      24.0,
      24.0
     ],
     "outlettype": [
      "int"
     ],
     "presentation": 1,
     "presentation_rect": [
      800.0,
      528.0,
      26.0,
      26.0
     ],
     "bgcolor": [
      0.07,
      0.08,
      0.1,
      1.0
     ],
     "checkedcolor": [
      0.95,
      0.3,
      0.3,
      1.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "obj-106",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      60.0,
      920.0,
      86.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "r cs.reccond"
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      20.0,
      985.0,
      114.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "text": "js recorder.js",
     "saved_object_attributes": {
      "filename": "recorder.js",
      "parameter_enable": 0
     }
    }
   },
   {
    "box": {
     "id": "obj-108",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      1060.0,
      72.0,
      22.0
     ],
     "text": "s cs.view"
    }
   },
   {
    "box": {
     "id": "obj-109",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      60.0,
      1090.0,
      100.0,
      22.0
     ],
     "text": "s cs.gesture"
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      100.0,
      200.0,
      20.0
     ],
     "text": "1  LISTEN",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      70.0,
      200.0,
      20.0
     ],
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      145.0,
      300.0,
      20.0
     ],
     "text": "Click to turn audio on  ·  use headphones (binaural)",
     "presentation": 1,
     "presentation_rect": [
      756.0,
      90.0,
      300.0,
      20.0
     ],
     "fontsize": 11.5,
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      190.0,
      300.0,
      20.0
     ],
     "text": "monitor volume (recordings are taken before it)",
     "presentation": 1,
     "presentation_rect": [
      756.0,
      108.0,
      290.0,
      20.0
     ],
     "fontsize": 10.5,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      235.0,
      200.0,
      20.0
     ],
     "text": "2  CONDUCT",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      170.0,
      200.0,
      20.0
     ],
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-114",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      280.0,
      320.0,
      34.0
     ],
     "text": "Two simulated IMUs (baton hand, free hand) send OSC\nto :8000 — the same messages the ESP32 will send.",
     "presentation": 1,
     "presentation_rect": [
      840.0,
      228.0,
      244.0,
      40.0
     ],
     "fontsize": 10.5,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-115",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      325.0,
      300.0,
      20.0
     ],
     "text": "3  SPATIAL CONDITION  (listening study)",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      290.0,
      380.0,
      20.0
     ],
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-116",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      370.0,
      240.0,
      34.0
     ],
     "text": "Same performance, three spatial\nversions: one take per condition.",
     "presentation": 1,
     "presentation_rect": [
      924.0,
      350.0,
      160.0,
      34.0
     ],
     "fontsize": 10.5,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ],
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "obj-117",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      415.0,
      200.0,
      20.0
     ],
     "text": "4  PLAY IT YOURSELF",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      410.0,
      220.0,
      20.0
     ],
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-118",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      460.0,
      420.0,
      20.0
     ],
     "text": "Drag in the circle = free hand   ·   SPACE = baton beat   ·   R = release",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      432.0,
      380.0,
      20.0
     ],
     "fontsize": 11.0,
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      505.0,
      80.0,
      20.0
     ],
     "text": "width",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      456.0,
      80.0,
      20.0
     ],
     "fontsize": 11.0,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-120",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      550.0,
      90.0,
      20.0
     ],
     "text": "beat energy",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      480.0,
      90.0,
      20.0
     ],
     "fontsize": 11.0,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-121",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      595.0,
      200.0,
      20.0
     ],
     "text": "5  RECORD",
     "presentation": 1,
     "presentation_rect": [
      702.0,
      530.0,
      200.0,
      20.0
     ],
     "fontsize": 12.0,
     "textcolor": [
      0.33,
      0.78,
      0.72,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "obj-122",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      640.0,
      300.0,
      20.0
     ],
     "text": "binaural + 16-ch ambiX + trajectory CSV",
     "presentation": 1,
     "presentation_rect": [
      834.0,
      532.0,
      250.0,
      20.0
     ],
     "fontsize": 11.0,
     "textcolor": [
      0.93,
      0.95,
      0.97,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-123",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000.0,
      685.0,
      900.0,
      20.0
     ],
     "text": "OSC in:  /conductor/right/acc   /conductor/right/gyro   /conductor/left/euler   ·   HOA: 8 sources → ambiX O3 → 26 virtual speakers → spherical-head binaural",
     "presentation": 1,
     "presentation_rect": [
      16.0,
      572.0,
      1074.0,
      20.0
     ],
     "fontsize": 10.5,
     "textcolor": [
      0.62,
      0.67,
      0.74,
      1.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-9",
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
      "obj-10",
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
      "obj-12",
      1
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
      "obj-10",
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
      "obj-10",
      2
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
      "obj-10",
      3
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
      4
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
      "obj-10",
      5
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
      6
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
      "obj-10",
      7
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
      "obj-28",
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
      "obj-28",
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
      "obj-29",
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
      "obj-29",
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
      "obj-30",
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
      "obj-30",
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
      "obj-31",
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
      "obj-31",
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
      "obj-32",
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
      "obj-34",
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
      "obj-34",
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
      "obj-34",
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
      "obj-34",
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
      "obj-42",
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
      "obj-46",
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
      "obj-35",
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
      "obj-36",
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
      "obj-41",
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
      "obj-48",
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
      "obj-48",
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
      "obj-49",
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
      "obj-49",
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
      "obj-49",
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
      "obj-55",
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
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      2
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
      "obj-55",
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
      "obj-58",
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
      "obj-55",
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
      "obj-58",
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
      "obj-56",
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
      "obj-50",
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
      "obj-50",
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
      "obj-50",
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
      3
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
      "obj-73",
      0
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
      "obj-75",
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
      "obj-81",
      0
     ],
     "midpoints": [
      169.5,
      885.0,
      169.5,
      885.0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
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
      "obj-75",
      2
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
      "obj-75",
      3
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
      "obj-75",
      4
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
      "obj-75",
      5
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
      "obj-76",
      0
     ],
     "destination": [
      "obj-81",
      0
     ],
     "midpoints": [
      259.7,
      875.0,
      169.5,
      875.0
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
      "obj-81",
      1
     ],
     "midpoints": [
      349.9,
      880.0,
      310.0,
      880.0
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
      "obj-81",
      2
     ],
     "midpoints": [
      440.1,
      890.0,
      450.5,
      890.0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      2
     ],
     "destination": [
      "obj-81",
      0
     ],
     "midpoints": [
      556.8333333333333,
      760.0,
      700.0,
      760.0,
      700.0,
      895.0,
      169.5,
      895.0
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
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      1
     ],
     "destination": [
      "obj-84",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      2
     ],
     "destination": [
      "obj-84",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      3
     ],
     "destination": [
      "obj-84",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      4
     ],
     "destination": [
      "obj-84",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      5
     ],
     "destination": [
      "obj-84",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      6
     ],
     "destination": [
      "obj-84",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      7
     ],
     "destination": [
      "obj-84",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      1
     ],
     "destination": [
      "obj-84",
      0
     ],
     "midpoints": [
      363.16666666666663,
      715.0,
      145.0,
      715.0,
      145.0,
      960.0,
      169.5,
      960.0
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
      "obj-84",
      16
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
      "obj-84",
      1
     ],
     "destination": [
      "obj-85",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      17
     ],
     "destination": [
      "obj-86",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      2
     ],
     "destination": [
      "obj-85",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      18
     ],
     "destination": [
      "obj-86",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      3
     ],
     "destination": [
      "obj-85",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      19
     ],
     "destination": [
      "obj-86",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      4
     ],
     "destination": [
      "obj-85",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      20
     ],
     "destination": [
      "obj-86",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      5
     ],
     "destination": [
      "obj-85",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      21
     ],
     "destination": [
      "obj-86",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      6
     ],
     "destination": [
      "obj-85",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      22
     ],
     "destination": [
      "obj-86",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      7
     ],
     "destination": [
      "obj-85",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      23
     ],
     "destination": [
      "obj-86",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      8
     ],
     "destination": [
      "obj-85",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      24
     ],
     "destination": [
      "obj-86",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      9
     ],
     "destination": [
      "obj-85",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      25
     ],
     "destination": [
      "obj-86",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      10
     ],
     "destination": [
      "obj-85",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      26
     ],
     "destination": [
      "obj-86",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      11
     ],
     "destination": [
      "obj-85",
      11
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      27
     ],
     "destination": [
      "obj-86",
      11
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      12
     ],
     "destination": [
      "obj-85",
      12
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      28
     ],
     "destination": [
      "obj-86",
      12
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      13
     ],
     "destination": [
      "obj-85",
      13
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      29
     ],
     "destination": [
      "obj-86",
      13
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      14
     ],
     "destination": [
      "obj-85",
      14
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      30
     ],
     "destination": [
      "obj-86",
      14
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      15
     ],
     "destination": [
      "obj-85",
      15
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      31
     ],
     "destination": [
      "obj-86",
      15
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
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      1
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
      "obj-90",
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
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      1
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
      "obj-95",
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
      "obj-99",
      1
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
      "obj-100",
      1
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
      "obj-99",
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
      "obj-100",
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
      "obj-101",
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
      "obj-101",
      1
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
      "obj-102",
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
      "obj-103",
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
   },
   {
    "patchline": {
     "source": [
      "obj-105",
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
      "obj-106",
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
      "obj-92",
      0
     ],
     "midpoints": [
      29.5,
      1015.0,
      10.0,
      1015.0,
      10.0,
      1165.0,
      407.43548387096774,
      1165.0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      1
     ],
     "destination": [
      "obj-85",
      0
     ],
     "midpoints": [
      61.16666666666667,
      1025.0,
      169.5,
      1025.0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      2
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
      "obj-107",
      3
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   }
  ],
  "description": "The Conductor's Space: bimanual conducting -> 3rd-order Ambisonics -> binaural (demo v2)"
 }
}