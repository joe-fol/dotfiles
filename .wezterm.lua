-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

-- For example, changing the color scheme:
config.font_size = 15.0
config.color_scheme = "Gruvbox dark, soft (base16)"
config.window_decorations = "RESIZE"
config.scrollback_lines = 100000
-- and finally, return the configuration to wezterm
return config
