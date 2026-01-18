local colors = require("colors")
local icons = require("icons")
local settings = require("settings")

-- Main favorites button
local favorites = sbar.add("item", "favorites", {
  position = "left",
  icon = {
    string = "⭐",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = { drawing = false },
  background = {
    color = colors.bg1,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
})

-- Subscribe to mouse events
favorites:subscribe("mouse.clicked", function(env)
  sbar.set("favorites", { popup = { drawing = "toggle" } })
end)

favorites:subscribe("mouse.entered", function(env)
  sbar.set("favorites", { background = { color = colors.bg2 } })
end)

favorites:subscribe("mouse.exited", function(env)
  sbar.set("favorites", { background = { color = colors.bg1 } })
end)
