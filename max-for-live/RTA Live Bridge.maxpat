{
  "patcher": {
    "fileversion": 1,
    "rect": [
      100,
      100,
      560,
      320
    ],
    "boxes": [
      {
        "box": {
          "id": "label",
          "maxclass": "comment",
          "patching_rect": [
            10,
            10,
            155,
            22
          ],
          "presentation": 1,
          "presentation_rect": [
            10,
            12,
            155,
            22
          ],
          "fontsize": 16,
          "text": "\u1e5bta  /  Live Bridge"
        }
      },
      {
        "box": {
          "id": "open",
          "maxclass": "textbutton",
          "patching_rect": [
            10,
            45,
            145,
            32
          ],
          "presentation": 1,
          "presentation_rect": [
            10,
            45,
            145,
            32
          ],
          "text": "Open / reconnect HUD"
        }
      },
      {
        "box": {
          "id": "bang",
          "maxclass": "newobj",
          "patching_rect": [
            10,
            100,
            35,
            22
          ],
          "text": "t b"
        }
      },
      {
        "box": {
          "id": "panel",
          "maxclass": "newobj",
          "patching_rect": [
            10,
            145,
            90,
            22
          ],
          "patcher": {
            "fileversion": 1,
            "rect": [
              70,
              100,
              920,
              500
            ],
            "boxes": [
              {
                "box": {
                  "id": "in",
                  "maxclass": "inlet",
                  "patching_rect": [
                    10,
                    550,
                    25,
                    25
                  ]
                }
              },
              {
                "box": {
                  "id": "trigger",
                  "maxclass": "newobj",
                  "patching_rect": [
                    55,
                    550,
                    50,
                    22
                  ],
                  "text": "t b b"
                }
              },
              {
                "box": {
                  "id": "front",
                  "maxclass": "message",
                  "patching_rect": [
                    130,
                    550,
                    45,
                    22
                  ],
                  "text": "front"
                }
              },
              {
                "box": {
                  "id": "window",
                  "maxclass": "newobj",
                  "patching_rect": [
                    190,
                    550,
                    80,
                    22
                  ],
                  "text": "thispatcher"
                }
              },
              {
                "box": {
                  "id": "url",
                  "maxclass": "message",
                  "patching_rect": [
                    295,
                    550,
                    195,
                    22
                  ],
                  "text": "read http://127.0.0.1:7350/"
                }
              },
              {
                "box": {
                  "id": "hud",
                  "maxclass": "jweb",
                  "patching_rect": [
                    0,
                    0,
                    920,
                    500
                  ],
                  "presentation": 1,
                  "presentation_rect": [
                    0,
                    0,
                    920,
                    500
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "in",
                    0
                  ],
                  "destination": [
                    "trigger",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trigger",
                    1
                  ],
                  "destination": [
                    "front",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "front",
                    0
                  ],
                  "destination": [
                    "window",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trigger",
                    0
                  ],
                  "destination": [
                    "url",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "url",
                    0
                  ],
                  "destination": [
                    "hud",
                    0
                  ]
                }
              }
            ],
            "openinpresentation": 1
          },
          "text": "p RTA-HUD"
        }
      },
      {
        "box": {
          "id": "audio-in",
          "maxclass": "newobj",
          "patching_rect": [
            220,
            35,
            75,
            22
          ],
          "text": "plugin~"
        }
      },
      {
        "box": {
          "id": "audio-out",
          "maxclass": "newobj",
          "patching_rect": [
            220,
            130,
            75,
            22
          ],
          "text": "plugout~"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "open",
            0
          ],
          "destination": [
            "bang",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "bang",
            0
          ],
          "destination": [
            "panel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "audio-in",
            0
          ],
          "destination": [
            "audio-out",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "audio-in",
            1
          ],
          "destination": [
            "audio-out",
            1
          ]
        }
      }
    ],
    "openinpresentation": 1,
    "devicewidth": 165
  }
}
