local filter = require("extensions.session_picker.filter")
local protocol = require("extensions.session_picker.protocol")
local sessions = require("extensions.session_picker.sessions")

local M = {}

function M.new(origin_block_id, origin_client_id, hosts)
	return {
		answer = protocol.answer(protocol.stay, ""),
		frame = "",
		groups = {},
		hosts = hosts,
		idle_ticks = 0,
		matches = {},
		notice = "",
		origin_block_id = origin_block_id,
		origin_client_id = origin_client_id,
		pending = {},
		previews = {},
		query = "",
		rows = {},
		running = true,
		selected = 1,
		sequence = 0,
	}
end

function M.show(state, view, title, text)
	state.view = view
	state.title = title
	state.text = text
end

function M.search(state, query)
	state.query = query
	state.matches = {}
	state.rows = {}
	for _, group in ipairs(state.groups) do
		table.insert(state.rows, { kind = "host", host = group.host, problem = group.problem })
		for _, session in ipairs(filter.apply(group.sessions, query)) do
			table.insert(state.matches, session)
			table.insert(state.rows, { kind = "session", session = session, index = #state.matches })
		end
	end
	state.selected = 1
end

local function fetch_sessions(host)
	sessions.connect(host.server)
	return sessions.list(host)
end

local function load_group(host)
	local ok, result = pcall(fetch_sessions, host)
	if not ok then
		return { host = host, sessions = {}, problem = tostring(result) }
	end
	return { host = host, sessions = result, problem = "" }
end

function M.start(state)
	for index, host in ipairs(state.hosts) do
		state.groups[index] = { host = host, sessions = {}, problem = "loading" }
		table.insert(state.pending, index)
	end
	M.load_next(state)
end

function M.reload(state)
	state.groups = {}
	state.pending = {}
	for _, host in ipairs(state.hosts) do
		table.insert(state.groups, load_group(host))
	end
	M.search(state, state.query)
end

function M.select(state, session_id)
	for index, session in ipairs(state.matches) do
		if session.session_id == session_id then
			state.selected = index
		end
	end
end

function M.load_next(state)
	local index = table.remove(state.pending, 1)
	if index == nil then
		return
	end

	local selected = state.matches[state.selected]
	state.groups[index] = load_group(state.hosts[index])
	M.search(state, state.query)
	if selected ~= nil then
		M.select(state, selected.session_id)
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

function M.selected_host(state)
	local session = state.matches[state.selected]
	if session == nil then
		return state.hosts[1]
	end
	return session.host
end

return M
