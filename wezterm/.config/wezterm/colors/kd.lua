local M = {}

local palette = {
	base = "#181616",
	overlay = "#16161D",
	muted = "#A6A69C",
	text = "#C5C9C5",
	love = "#C4746E",
	gold = "#C4B28A",
	rose = "#E46876",
	pine = "#8A9A7B",
	foam = "#7FB4CA",
	iris = "#938AA9",
	highlight_high = "#C8C093",
}

local active_tab = {
	bg_color = palette.overlay,
	fg_color = palette.text,
}

local inactive_tab = {
	bg_color = palette.base,
	fg_color = palette.muted,
}

function M.colors()
	return {
		foreground = palette.text,
		background = palette.base,
		cursor_fg = palette.base,
		cursor_bg = palette.rose,
		cursor_border = palette.highlight_high,
		selection_bg = palette.foam,
		selection_fg = palette.text,
		--
		ansi = {
			palette.overlay,
			palette.love,
			palette.pine,
			palette.gold,
			palette.foam,
			palette.iris,
			palette.rose,
			palette.text,
		},

		brights = {
			palette.muted,
			palette.love,
			palette.pine,
			palette.gold,
			palette.foam,
			palette.iris,
			palette.rose,
			palette.text,
		},

		tab_bar = {
			background = palette.base,
			active_tab = active_tab,
			inactive_tab = inactive_tab,
			inactive_tab_hover = active_tab,
			new_tab = inactive_tab,
			new_tab_hover = active_tab,
			inactive_tab_edge = palette.muted, -- (Fancy tab bar only)
		},
	}
end

function M.window_frame() -- (Fancy tab bar only)
	return {
		active_titlebar_bg = palette.base,
		inactive_titlebar_bg = palette.base,
	}
end

return M
