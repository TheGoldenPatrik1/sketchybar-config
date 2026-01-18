local colors = require("colors")
local icons = require("icons")
local settings = require("settings")

-- Left padding
sbar.add("item", "favorites.padding_left", {
  position = "left",
  width = 4,
})

-- Right padding
sbar.add("item", "favorites.padding_right", {
  position = "left",
  width = 4,
})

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

-- Get app icon mappings
local app_icons = require("helpers.app_icons")

-- Popup item for Keyboard Maestro
local km_app = sbar.add("item", "favorites.keyboard_maestro", {
  position = "popup.favorites",
  icon = {
    string = app_icons["Keyboard Maestro"] or app_icons["Default"],
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = {
    string = "Keyboard Maestro",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 14.0,
    },
    color = colors.white,
    padding_right = 8,
  },
  background = {
    color = colors.popup.bg,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
  width = 180,
})

km_app:subscribe("mouse.clicked", function(env)
  sbar.exec("open -a 'Keyboard Maestro'")
  sbar.set("favorites", { popup = { drawing = false } })
end)

km_app:subscribe("mouse.entered", function(env)
  sbar.set("favorites.keyboard_maestro", { background = { color = colors.bg2 } })
end)

km_app:subscribe("mouse.exited", function(env)
  sbar.set("favorites.keyboard_maestro", { background = { color = colors.popup.bg } })
end)

-- Popup item for Obsidian
local obsidian_app = sbar.add("item", "favorites.obsidian", {
  position = "popup.favorites",
  icon = {
    string = app_icons["Obsidian"] or app_icons["Default"],
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = {
    string = "Obsidian",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 14.0,
    },
    color = colors.white,
    padding_right = 8,
  },
  background = {
    color = colors.popup.bg,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
  width = 180,
})

obsidian_app:subscribe("mouse.clicked", function(env)
  sbar.exec("open -a 'Obsidian'")
  sbar.set("favorites", { popup = { drawing = false } })
end)

obsidian_app:subscribe("mouse.entered", function(env)
  sbar.set("favorites.obsidian", { background = { color = colors.bg2 } })
end)

obsidian_app:subscribe("mouse.exited", function(env)
  sbar.set("favorites.obsidian", { background = { color = colors.popup.bg } })
end)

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

-- Add bracket for double-border effect (matching spaces style)
sbar.add("bracket", "favorites_bracket", {
  "favorites.padding_left",
  favorites.name,
  "favorites.padding_right",
}, {
  background = {
    color = colors.popup.bg,
    border_color = colors.bg2,
    border_width = 2,
  },
})
