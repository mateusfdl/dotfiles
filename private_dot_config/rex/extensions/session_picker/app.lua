local hosts = require("extensions.session_picker.hosts")
local input = require("extensions.session_picker.input")
local picker = require("extensions.session_picker.picker")
local preview = require("extensions.session_picker.preview")
local protocol = require("extensions.session_picker.protocol")
local screen = require("extensions.session_picker.screen")
local terminal = require("extensions.session_picker.terminal")
local views = require("extensions.session_picker.views")
local unwrap = require("lib.result").unwrap

local M = {}

local answer_timeout_ticks = 10

local function preview_lines(state)
	local session = state.matches[state.selected]
	if session == nil then
		return {}
	end

	local session_id = session.session_id
	if state.previews[session_id] == nil then
		local lines = preview.load(session, state.origin_block_id)
		if #lines == 0 then
			return lines
		end
		state.previews[session_id] = lines
	end
	return state.previews[session_id]
end

local function draw(state)
	local size = terminal.size({ session_id = rex.session_id, block_id = rex.block_id })
	local frame = screen.render({
		columns = size.columns,
		current_id = rex.session_id,
		help = views.help(state),
		notice = state.notice,
		preview = preview_lines(state),
		rows = size.rows,
		tree = state.rows,
		selected = state.selected,
		text = state.text,
		title = state.title,
	})
	if frame == state.frame then
		return
	end

	state.frame = frame
	io.write(frame)
	io.flush()
end

local function publish_answer(state)
	state.sequence = state.sequence + 1
	unwrap(rex.session.set_block_label({
		block_id = rex.block_id,
		label = protocol.encode(state.sequence, state.answer),
	}))
end

local function handle_key(state, key)
	state.answer = protocol.answer(protocol.stay, "")
	state.idle_ticks = 0
	state.notice = ""

	local ok, message = pcall(views.handle_key, state, key)
	if not ok then
		state.notice = tostring(message)
	end
	if protocol.key_bytes[key.name] ~= nil then
		publish_answer(state)
	end
end

local function handle_idle(state)
	state.idle_ticks = state.idle_ticks + 1
	if state.idle_ticks < answer_timeout_ticks then
		return
	end

	if state.answer.command == protocol.exit then
		state.running = false
	elseif state.answer.command == protocol.select then
		state.notice = "Press the picker shortcut again, then press enter"
	end
end

function M.run(origin_block_id, origin_client_id)
	local state = picker.new(origin_block_id, origin_client_id, hosts.list())
	picker.start(state)
	views.show_list(state)
	io.write(screen.enter_alternate)
	draw(state)

	while state.running do
		local key = input.read()
		if key.name == "idle" then
			handle_idle(state)
			picker.load_next(state)
		else
			handle_key(state, key)
		end
		draw(state)
	end
end

return M
