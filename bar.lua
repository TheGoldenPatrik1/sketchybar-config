local colors = require("colors")
local settings = require("settings")

-- Equivalent to the --bar domain
sbar.bar({
  height = settings.bar_height,
  color = colors.bar.bg,
  position = "bottom",
  padding_right = 2,
  padding_left = 2,
  topmost = "window"
})
