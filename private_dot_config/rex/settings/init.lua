local border = require("settings.border")
local font = require("settings.font")
local pane_header = require("settings.pane_header")
local theme = require("settings.theme")

local M = {}

local function apply()
	theme.apply()
	font.apply()
	border.apply()
	pane_header.apply()
end

function M.setup()
	rex.action({
		name = "apply_terminal_settings",
		title = "Apply Terminal Settings",
		category = "Settings",
		run = apply,
	})

	rex.action({
		name = "reload_config_and_settings",
		title = "Reload Config and Apply Settings",
		category = "Settings",
		run = function()
			rex.client.queue("client.config.reload")
			apply()
		end,
	})
end

return M
