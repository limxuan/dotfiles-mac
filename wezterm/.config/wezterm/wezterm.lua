local wezterm = require("wezterm")
local keybindings = require("tmux-keybindings")
local colorscheme = require("colors.rose-pine").colors()
-- local window_frame = require("colors.rose-pine").window_frame()
-- local colorscheme = require("colors.kd").colors()
-- local window_frame = require("colors.kd").window_frame()

local fontFamily = "JetBrains Mono"

table.insert(keybindings, {
	key = "W",
	mods = "CMD|SHIFT",
	action = wezterm.action.CloseCurrentTab({ confirm = false }),
})

return {
	force_reverse_video_cursor = true,
	max_fps = 120,
	font = wezterm.font_with_fallback({
		{
			family = fontFamily,
			weight = "Medium",
		},
		{
			family = "Symbols Nerd Font Mono",
			scale = 0.7,
		},
		"SF Pro",
		"Apple Symbols",
	}),
	font_rules = {
		{
			-- italic
			intensity = "Normal",
			italic = true,
			font = wezterm.font({
				family = fontFamily,
				weight = "Medium",
				italic = false,
			}),
		},
		{
			-- bold
			intensity = "Bold",
			italic = false,
			font = wezterm.font({
				family = fontFamily,
				weight = "ExtraBold",
			}),
		},
		{
			-- italic bold
			intensity = "Bold",
			italic = true,
			font = wezterm.font({
				family = fontFamily,
				weight = "ExtraBold",
				italic = false,
			}),
		},
	},
	font_size = 15,
	--
	hide_tab_bar_if_only_one_tab = true,
	use_fancy_tab_bar = false,
	initial_rows = 35,
	initial_cols = 120,
	window_padding = {
		top = 0,
		right = 0,
		bottom = 0,
		left = 0,
	},
	keys = keybindings,
	color_scheme = "Kimber (base16)",
	-- colors = colorscheme,
	-- window_frame = window_frame,
	window_decorations = "RESIZE",
	window_background_opacity = 1,
	macos_window_background_blur = 100,
	default_cwd = "/Documents/dev",
	harfbuzz_features = { "calt=0" },
}
