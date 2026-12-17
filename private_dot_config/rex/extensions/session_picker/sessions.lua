local terminal = require("extensions.session_picker.terminal")
local unwrap = require("lib.result").unwrap

local M = {}

function M.connect(server)
	unwrap(server.call("session.attach_all", { event_scope = "session" }))
end

function M.list(host)
	local listed = unwrap(host.server.call("session.list", {})).sessions
	if listed == nil then
		return {}
	end

	for _, session in ipairs(listed) do
		session.host = host
	end
	return listed
end

function M.create(server, label)
	return unwrap(server.call("session.create", {
		label = label,
		initial_windows = {
			{ layout = rex.layout.block({ flavor = terminal.shell }) },
		},
	})).session_id
end

function M.rename(server, session_id, label)
	unwrap(server.call("session.set_label", { session_id = session_id, label = label }))
end

function M.close(server, session_id)
	unwrap(server.call("session.destroy", { session_id = session_id }))
end

function M.focused_block_id(server, session_id)
	local view = unwrap(server.call("session.view", { session_id = session_id }))
	for _, window in ipairs(view.windows) do
		if window.window_id == view.active_window_id then
			return window.focused_block_id
		end
	end
	error("This session has no active tab", 0)
end

return M
