local M = {}

local prefix = "ctrl+s>"
local repeat_mode = "repeat"
local directions = {
	{ arrow = "left", vim = "h" },
	{ arrow = "down", vim = "j" },
	{ arrow = "up", vim = "k" },
	{ arrow = "right", vim = "l" },
}

local function map(key, action, args)
	rex.bind(prefix .. key, action, args)
end

local function map_repeatable(key, action, args)
	map(key, action, args)
	rex.bind(repeat_mode .. "/" .. key, action, args)
end

local function map_focus(key, direction)
	map_repeatable(key, "pane.focus", { direction = direction })
	map_repeatable("ctrl+" .. key, "pane.focus", { direction = direction })
end

local function repeat_mappings()
	rex.mode(repeat_mode, { exclusive = true })
	map("ctrl+r", "client.mode.enter", { name = repeat_mode })
	rex.bind(repeat_mode .. "/enter", "client.mode.exit")
	rex.bind(repeat_mode .. "/escape", "client.mode.exit")
end

local function general_mappings()
	map("r", "reload_config_and_settings")
	map("shift+s", "pane.send_key", { key = "ctrl+s" })
	map("space", "lazygit_popup")
end

local function session_mappings()
	map("s", "session.switch")
	map("shift+f", "session.switch")
	map("shift+9", "session.previous")
	map("shift+0", "session.next")
	map("shift+4", "session.rename")
	map("w", "pane.go_to")
end

local function tab_mappings()
	map("c", "client.tab.new")
	map(",", "client.tab.rename")
	map("tab", "last_tab")
	map("ctrl+tab", "last_tab")
	map("alt+n", "client.tab.next")
	map("alt+p", "client.tab.previous")

	for key = 0, 9 do
		map(tostring(key), "client.tab.goto", { index = key + 1 })
	end
end

local function pane_mappings()
	map("/", "pane.split", { direction = "right" })
	map("shift+'", "pane.split", { direction = "down" })
	map("shift+1", "pane.move_to_new_tab")
	map("z", "pane.zoom")
	map("shift+space", "toggle_split_orientation")
	map("o", "pane.focus_next")

	for _, direction in ipairs(directions) do
		map_focus(direction.arrow, direction.arrow)
		map_focus(direction.vim, direction.arrow)
		map_repeatable("alt+" .. direction.arrow, "pane.resize", { amount = 5, direction = direction.arrow })
		map_repeatable("alt+shift+" .. direction.arrow, "pane.resize", { amount = 1, direction = direction.arrow })
	end
end

local function copy_mode_mappings()
	map("[", "pane.copy_mode.enter")
	map("enter", "pane.copy_mode.enter")
	map("pageup", "copy_mode_page_up")
	map("]", "pane.paste")
end

function M.setup()
	repeat_mappings()
	general_mappings()
	session_mappings()
	tab_mappings()
	pane_mappings()
	copy_mode_mappings()
end

return M
