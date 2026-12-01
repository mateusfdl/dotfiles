local M = {
	stay = "stay",
	select = "select",
	exit = "exit",
	key_bytes = {
		enter = "\r",
		escape = "\27",
		["ctrl+c"] = "\3",
	},
}

local prefix = "session-picker "

function M.answer(command, session_id)
	return { command = command, session_id = session_id }
end

function M.is_label(label)
	return label:sub(1, #prefix) == prefix
end

function M.encode(sequence, answer)
	return string.format("%s%d %s %s", prefix, sequence, answer.command, answer.session_id)
end

function M.decode(label)
	local command, session_id = label:match("^%S+ %d+ (%l+) ?(%S*)$")
	if command == nil then
		error("Invalid session picker label: " .. label, 0)
	end
	return M.answer(command, session_id)
end

return M
