local M = {}

local controls = {
	["\3"] = "ctrl+c",
	["\8"] = "backspace",
	["\10"] = "down",
	["\11"] = "up",
	["\13"] = "enter",
	["\14"] = "ctrl+n",
	["\18"] = "ctrl+r",
	["\21"] = "ctrl+u",
	["\24"] = "ctrl+x",
	["\127"] = "backspace",
}

local sequences = {
	["[A"] = "up",
	["[B"] = "down",
	["OA"] = "up",
	["OB"] = "down",
}

local function read_byte()
	return io.read(1) or ""
end

local function read_sequence()
	local sequence = read_byte()
	if sequence == "" then
		return "escape"
	end

	local byte
	repeat
		byte = read_byte()
		sequence = sequence .. byte
	until byte == "" or byte:find("[%a~]") ~= nil
	return sequences[sequence] or "unknown"
end

local function utf8_continuation_count(lead)
	local value = lead:byte()
	if value >= 0xF0 then
		return 3
	end
	if value >= 0xE0 then
		return 2
	end
	if value >= 0xC0 then
		return 1
	end
	return 0
end

function M.read()
	local byte = read_byte()
	if byte == "" then
		return { name = "idle" }
	end
	if byte == "\27" then
		return { name = read_sequence() }
	end
	if controls[byte] ~= nil then
		return { name = controls[byte] }
	end
	if byte < " " then
		return { name = "unknown" }
	end

	local text = byte
	for _ = 1, utf8_continuation_count(byte) do
		text = text .. read_byte()
	end
	return { name = "text", text = text }
end

function M.edit(value, key)
	if key.name == "text" then
		return value .. key.text
	end
	if key.name == "backspace" then
		return (value:gsub("[^\128-\191][\128-\191]*$", ""))
	end
	if key.name == "ctrl+u" then
		return ""
	end
	return value
end

return M
