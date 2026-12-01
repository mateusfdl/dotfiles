local unwrap = require("lib.result").unwrap

local M = {}

local function tab_index(windows, window_id)
	for index, window in ipairs(windows) do
		if window.window_id == window_id then
			return index
		end
	end
	error("The last tab is not in this session", 0)
end

local function toggle(ctx)
	local view = unwrap(rex.session.view({}))
	local previous = unwrap(rex.call("focus_history.reverse", {
		session_id = ctx.session_id,
		not_window_id = view.active_window_id,
	}))
	if not previous.reversed then
		error("There is no last tab", 0)
	end
	rex.client.queue("client.tab.goto", { index = tab_index(view.windows, previous.window_id) })
end

function M.setup()
	rex.action({
		name = "last_tab",
		title = "Go to Last Tab",
		category = "Tab",
		run = toggle,
	})
end

return M
