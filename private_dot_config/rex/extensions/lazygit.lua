local unwrap = require("lib.result").unwrap

local M = {}

local function open_popup(ctx)
	local process = unwrap(rex.block.call("com.superlogical.terminal", "process", {
		block_id = ctx.block_id,
	}))

	unwrap(rex.session.new_layer({
		bounds = { 0.1, 0.25, 0.8, 0.5 },
		focus = true,
		layout = rex.layout.block({
			flavor = "com.superlogical.terminal.shell",
			options = { command = { "zsh", "-ic", "lazygit" }, cwd = process.foreground.cwd },
		}),
	}))
end

function M.setup()
	rex.action({
		name = "lazygit_popup",
		title = "Open Lazygit Popup",
		run = open_popup,
	})
end

return M
