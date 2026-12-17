local sessions = require("extensions.session_picker.sessions")
local terminal = require("extensions.session_picker.terminal")

local M = {}

local reset = "\27[0m"
local style_pattern = "\27%[[%d;:]*m"
local cursor_forward_pattern = "\27%[%d*C"
local hyperlink_pattern = "\27%].-\27\\"

local function is_blank(text)
	return text:gsub(style_pattern, ""):gsub(cursor_forward_pattern, ""):find("%S") == nil
end

local function style_after(style, text)
	for code in text:gmatch(style_pattern) do
		if code == reset then
			style = ""
		else
			style = style .. code
		end
	end
	return style
end

local function parse(content)
	local text = content:gsub(hyperlink_pattern, ""):gsub("\r", "")
	local lines = {}
	local style = ""
	for line in (text .. "\n"):gmatch("([^\n]*)\n") do
		table.insert(lines, { style = style, text = line })
		style = style_after(style, line)
	end
	while #lines > 0 and is_blank(lines[#lines].text) do
		table.remove(lines)
	end
	return lines
end

local function capture(session, origin_block_id)
	local server = session.host.server
	local block_id = origin_block_id
	if session.session_id ~= rex.session_id then
		block_id = sessions.focused_block_id(server, session.session_id)
	end
	return terminal.capture(server, { session_id = session.session_id, block_id = block_id })
end

function M.load(session, origin_block_id)
	local ok, content = pcall(capture, session, origin_block_id)
	if not ok then
		return parse("Preview unavailable: " .. tostring(content))
	end
	return parse(content)
end

return M
