local terminal = require("extensions.session_picker.terminal")
local unwrap = require("lib.result").unwrap

local M = {}

function M.connect()
	unwrap(rex.call("session.attach_all", { event_scope = "session" }))
end

function M.list()
	return unwrap(rex.call("session.list", {})).sessions
end

function M.create(label)
	return unwrap(rex.call("session.create", {
		label = label,
		initial_windows = {
			{ layout = rex.layout.block({ flavor = terminal.shell }) },
		},
	})).session_id
end

function M.rename(session_id, label)
	unwrap(rex.call("session.set_label", { session_id = session_id, label = label }))
end

function M.close(session_id)
	unwrap(rex.call("session.destroy", { session_id = session_id }))
end

function M.focused_block_id(session_id)
	local view = unwrap(rex.call("session.view", { session_id = session_id }))
	for _, window in ipairs(view.windows) do
		if window.window_id == view.active_window_id then
			return window.focused_block_id
		end
	end
	error("This session has no active tab", 0)
end

return M
