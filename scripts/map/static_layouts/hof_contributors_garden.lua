return {
  version = "1.1",
  luaversion = "5.1",
  orientation = "orthogonal",
  width = 20,
  height = 20,
  tilewidth = 16,
  tileheight = 16,
  properties = {},
  tilesets = {
    {
      name = "tiles",
      firstgid = 1,
      tilewidth = 64,
      tileheight = 64,
      spacing = 0,
      margin = 0,
      image = "../../../../../../Don't Starve Mod Tools/mod_tools/Tiled/dont_starve/tiles.png",
      imagewidth = 512,
      imageheight = 448,
      properties = {},
      tiles = {}
    }
  },
  layers = {
    {
      type = "tilelayer",
      name = "BG_TILES",
      x = 0,
      y = 0,
      width = 20,
      height = 20,
      visible = true,
      opacity = 1,
      properties = {},
      encoding = "lua",
      data = {
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        6, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 6, 0, 0, 0, 6, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        6, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 6, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        2, 0, 0, 0, 2, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        6, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 6, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        6, 0, 0, 0, 6, 0, 0, 0, 2, 0, 0, 0, 6, 0, 0, 0, 6, 0, 0, 0
      }
    },
    {
      type = "objectgroup",
      name = "FG_OBJECTS",
      visible = true,
      opacity = 1,
      properties = {},
      objects = {
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 56,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 40,
          y = 104,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 40,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 56,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 40,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 56,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 40,
          y = 216,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 40,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 40,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 56,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 56,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 56,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 104,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 120,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 88,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 72,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 96,
          y = 80,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 80,
          y = 96,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 80,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 80,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 96,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 96,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 104,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 104,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 160,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 168,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 152,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 168,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 152,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 176,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 144,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 136,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 184,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 80,
          y = 224,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 96,
          y = 240,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 80,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 240,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 96,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 224,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 104,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 216,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 72,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 64,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 104,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 88,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 88,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 120,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 72,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 112,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 120,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 160,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 152,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 168,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 168,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 152,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 144,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 176,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 136,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 184,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "kyno_contributorsstatue",
          shape = "rectangle",
          x = 160,
          y = 160,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.body"] = "statue_body_spatula"
          }
        },
        {
          name = "",
          type = "kyno_contributors_marker",
          shape = "rectangle",
          x = 160,
          y = 160,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 136,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 136,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 184,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 184,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 160,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 168,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 152,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 168,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 152,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 176,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 144,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 184,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 136,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 136,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 184,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 128,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 216,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 232,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 200,
          y = 40,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 248,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 240,
          y = 96,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 224,
          y = 80,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 240,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 80,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 224,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 96,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 104,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 216,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 64,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 160,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 168,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 152,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 152,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 168,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 144,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 176,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 136,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f1"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 184,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 136,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 184,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 224,
          y = 240,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 240,
          y = 224,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 240,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 240,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 224,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 224,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f9"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 216,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 216,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 248,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 216,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 232,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 200,
          y = 280,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 232,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 248,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 208,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 200,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f10"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 192,
          y = 256,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f7"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 264,
          y = 56,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 280,
          y = 104,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 280,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 264,
          y = 88,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 280,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 264,
          y = 72,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 112,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 120,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 128,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 280,
          y = 216,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 280,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f6"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 264,
          y = 232,
          width = 0,
          height = 0,
          visible = true,
          properties = {}
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 280,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.3"
          }
        },
        {
          name = "",
          type = "wall_stone",
          shape = "rectangle",
          x = 264,
          y = 248,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.health.percent"] = "0.6"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 208,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 200,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f2"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 256,
          y = 192,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f5"
          }
        },
        {
          name = "",
          type = "flower",
          shape = "rectangle",
          x = 264,
          y = 264,
          width = 0,
          height = 0,
          visible = true,
          properties = {
            ["data.anim"] = "f4"
          }
        }
      }
    }
  }
}