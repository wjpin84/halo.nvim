local palette = require("halo.palettes").get_palette("flood_light")
local presets = require("halo.lib.reactive")

return presets.cursorline("halo-flood-light-cursorline", palette)
