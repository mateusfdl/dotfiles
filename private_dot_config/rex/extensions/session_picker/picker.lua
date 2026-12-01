local filter = require("extensions.session_picker.filter")
local protocol = require("extensions.session_picker.protocol")
local sessions = require("extensions.session_picker.sessions")

local M = {}

function M.new(origin_block_id)
	return {
		answer = protocol.answer(protocol.stay, ""),
		frame = "",
		idle_ticks = 0,
		matches = {},
		notice = "",
		origin_block_id = origin_block_id,
		previews = {},
		query = "",
		running = true,
		selected = 1,
		sequence = 0,
		sessions = {},
	}
end

function M.show(state, view, title, text)
	state.view = view
	state.title = title
	state.text = text
end

function M.search(state, query)
	state.query = query
	state.matches = filter.apply(state.sessions, query)
	state.selected = 1
end

function M.reload(state)
	state.sessions = sessions.list()
	M.search(state, state.query)
end

function M.select(state, session_id)
	for index, session in ipairs(state.matches) do
		if session.session_id == session_id then
			state.selected = index
		end
	end
end

function M.move(state, offset)
	state.selected = math.max(1, math.min(state.selected + offset, #state.matches))
end

function M.selected_session(state)
	local session = state.matches[state.selected]
	if session == nil then
		error("No session matches", 0)
	end
	return session
end

return M
