local wezterm = require("wezterm")
local config = {}

-- Init
-- config.initial_rows = 28
config.initial_rows = 24
-- config.initial_cols = 120
config.initial_cols = 100

-- Theme
config.color_scheme = "Gruvbox Material (Gogh)"

-- Font
config.font = wezterm.font({
	family = "Google Sans Code",
})
-- config.font_size = 13
config.font_size = 11
config.line_height = 1

-- Cursor
config.default_cursor_style = "SteadyBar"
config.cursor_thickness = 2
config.force_reverse_video_cursor = false

-- Shell
config.default_prog = {
	"pwsh.exe",
	"--nologo",
}

-- GPU
config.front_end = "WebGpu"

-- Tab bar
config.hide_tab_bar_if_only_one_tab = true

-- Window
config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}
config.window_close_confirmation = "NeverPrompt"

-- Keybinding
config.disable_default_key_bindings = true

config.leader = { key = "s", mods = "CTRL", timeout_milliseconds = 1000 }

local keys = {
	{
		key = "w",
		mods = "LEADER",
		action = wezterm.action.CloseCurrentTab({ confirm = false }),
	},
	{
		key = "t",
		mods = "LEADER",
		action = wezterm.action.SpawnTab("CurrentPaneDomain"),
	},
	{
		key = "c",
		mods = "CTRL|SHIFT",
		action = wezterm.action.CopyTo("ClipboardAndPrimarySelection"),
	},
	{
		key = "v",
		mods = "CTRL|SHIFT",
		action = wezterm.action.PasteFrom("PrimarySelection"),
	},
}

for i = 1, 9 do
	table.insert(keys, {
		key = tostring(i),
		mods = "ALT",
		action = wezterm.action.ActivateTab(i - 1),
	})
end

config.keys = keys

return config
