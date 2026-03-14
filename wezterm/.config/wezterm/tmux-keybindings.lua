local wezterm = require("wezterm")

-- this will be remapped to <C-?>
local tmux_mappings = { "k", ";", "1", "2", "3", "4", "5", "t", "w" }

local keybindings = {}

for _, key in ipairs(tmux_mappings) do
	table.insert(keybindings, {
		key = key,
		mods = "CMD",
		action = wezterm.action.SendString("\x13" .. key), -- "\x13" is Ctrl+s
	})
end

return keybindings
