local clients = require("extensions.session_picker.clients")
local input = require("extensions.session_picker.input")
local picker = require("extensions.session_picker.picker")
local protocol = require("extensions.session_picker.protocol")
local sessions = require("extensions.session_picker.sessions")

local M = {}

function M.show_list(state)
	picker.show(state, "list", "Sessions >", state.query)
end

local function show_create(state)
	state.target_host = picker.selected_host(state)
	picker.show(state, "create", "New session on " .. state.target_host.label .. " >", "")
end

local function show_rename(state)
	state.target = picker.selected_session(state)
	picker.show(state, "rename", "Rename " .. state.target.label .. " >", state.target.label)
end

local function show_close(state)
	local session = picker.selected_session(state)
	if session.session_id == rex.session_id then
		error("Go to another session before you close this one", 0)
	end
	state.target = session
	picker.show(state, "close", "Close " .. session.label .. " and its programs? (y/N)", "")
end

local function create(state)
	local session_id = sessions.create(state.target_host.server, state.text)
	state.query = ""
	M.show_list(state)
	picker.reload(state)
	picker.select(state, session_id)
end

local function rename(state)
	sessions.rename(state.target.host.server, state.target.session_id, state.text)
	M.show_list(state)
	picker.reload(state)
	picker.select(state, state.target.session_id)
end

local function confirm_close(state, key)
	M.show_list(state)
	if key.text == "y" or key.text == "Y" then
		sessions.close(state.target.host.server, state.target.session_id)
		picker.reload(state)
	end
end

local function move_up(state)
	picker.move(state, -1)
end

local function move_down(state)
	picker.move(state, 1)
end

local function answer_exit(state)
	state.answer = protocol.answer(protocol.exit, "")
end

local function answer_select(state)
	local session = picker.selected_session(state)
	if session.host.is_local then
		state.answer = protocol.answer(protocol.select, session.session_id)
		return
	end

	clients.select_session(state.origin_client_id, session)
	answer_exit(state)
end

local function edit_text(state, key)
	state.text = input.edit(state.text, key)
end

local function edit_query(state, key)
	edit_text(state, key)
	if state.text ~= state.query then
		picker.search(state, state.text)
	end
end

local views = {
	list = {
		help = "enter open  ctrl+n new  ctrl+r rename  ctrl+x close  esc exit",
		keys = {
			up = move_up,
			down = move_down,
			enter = answer_select,
			escape = answer_exit,
			["ctrl+c"] = answer_exit,
			["ctrl+n"] = show_create,
			["ctrl+r"] = show_rename,
			["ctrl+x"] = show_close,
		},
		fallback = edit_query,
	},
	create = {
		help = "enter create  esc back  (empty: automatic name)",
		keys = { enter = create, escape = M.show_list, ["ctrl+c"] = M.show_list },
		fallback = edit_text,
	},
	rename = {
		help = "enter rename  esc back  (empty: automatic name)",
		keys = { enter = rename, escape = M.show_list, ["ctrl+c"] = M.show_list },
		fallback = edit_text,
	},
	close = {
		help = "y close  any other key back",
		keys = {},
		fallback = confirm_close,
	},
}

function M.help(state)
	return views[state.view].help
end

function M.handle_key(state, key)
	local view = views[state.view]
	local handler = view.keys[key.name] or view.fallback
	handler(state, key)
end

return M
