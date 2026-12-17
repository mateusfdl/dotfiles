local protocol = require("extensions.session_picker.protocol")
local terminal = require("extensions.session_picker.terminal")
local unwrap = require("lib.result").unwrap

local M = {}

local mode = "session_picker"
local start_command = "stty raw -echo min 0 time 1 && exec rex do "
	.. '"$HOME/.config/rex/session_picker.lua" origin_block_id="$1" origin_client_id="$2"'
local answer_attempts = 200
local answer_poll_seconds = "0.01"

local function picker_labels()
	local labels = {}
	for _, window in ipairs(unwrap(rex.session.view({})).windows) do
		for _, layer in ipairs(window.layers) do
			for _, block in ipairs(layer.blocks) do
				if protocol.is_label(block.label) then
					labels[block.block_id] = block.label
				end
			end
		end
	end
	return labels
end

local function open_popup(ctx)
	unwrap(rex.session.new_layer({
		bounds = { 0.1, 0.1, 0.8, 0.8 },
		focus = true,
		layout = rex.layout.block({
			flavor = terminal.shell,
			label = protocol.encode(0, protocol.answer(protocol.stay, "")),
			options = {
				command = { "/bin/sh", "-c", start_command, "session-picker", ctx.block_id, ctx.client_id },
				shell = "none",
			},
		}),
	}))
end

local function open(ctx)
	local picker_id = next(picker_labels())
	if picker_id == nil then
		open_popup(ctx)
	else
		unwrap(rex.session.focus_block({ block_id = picker_id }))
	end
	rex.client.queue("client.mode.exit_all")
	rex.client.queue("client.mode.enter", { name = mode })
end

local function close_popup(ctx)
	unwrap(rex.call("block.close", { session_id = ctx.session_id, block_id = ctx.block_id }))
	rex.client.queue("client.mode.exit_all")
end

local answer_handlers = {
	[protocol.stay] = function() end,
	[protocol.exit] = close_popup,
	[protocol.select] = function(ctx, answer)
		close_popup(ctx)
		rex.client.queue("session.select", { session_id = answer.session_id })
	end,
}

local function wait_for_answer(ctx, previous_label)
	for _ = 1, answer_attempts do
		local label = picker_labels()[ctx.block_id]
		if label == nil then
			error("The session picker closed before it answered", 0)
		end
		if label ~= previous_label then
			return protocol.decode(label)
		end
		unwrap(rex.exec({ "/bin/sleep", answer_poll_seconds }))
	end
	error("The session picker did not answer", 0)
end

local function forward_key(labels, key)
	if next(labels) == nil then
		rex.client.queue("client.mode.exit_all")
	end
	rex.client.queue("pane.send_key", { key = key })
end

local function handle_key(ctx, args)
	local bytes = protocol.key_bytes[args.key]
	if bytes == nil then
		error("Unsupported session picker key: " .. args.key, 0)
	end

	local labels = picker_labels()
	local label = labels[ctx.block_id]
	if label == nil then
		forward_key(labels, args.key)
		return
	end
	if not terminal.is_running(ctx) then
		close_popup(ctx)
		return
	end

	terminal.write(ctx, bytes)
	local answer = wait_for_answer(ctx, label)
	local handle_answer = answer_handlers[answer.command]
	if handle_answer == nil then
		error("Unsupported session picker answer: " .. answer.command, 0)
	end
	handle_answer(ctx, answer)
end

function M.setup()
	rex.action({
		name = "session_picker",
		title = "Open Session Picker",
		category = "Session",
		keywords = "switch search create rename close",
		run = open,
	})
	rex.action({
		name = "session_picker_key",
		title = "Send Key to Session Picker",
		category = "Session",
		args = { key = "string" },
		run = handle_key,
	})

	for key in pairs(protocol.key_bytes) do
		rex.bind(mode .. "/" .. key, "session_picker_key", { key = key })
	end
end

return M
