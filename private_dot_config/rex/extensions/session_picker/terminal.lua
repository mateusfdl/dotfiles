local unwrap = require("lib.result").unwrap

local creator = "com.superlogical.terminal"
local capture_bytes = 64 * 1024
local max_response_bytes = 960 * 1024

local M = {
	shell = creator .. ".shell",
}

local function call(server, method, target, args)
	return unwrap(server.call(creator .. "." .. method, {
		session_id = target.session_id,
		block_id = target.block_id,
		args = args,
	}))
end

function M.size(target)
	return call(rex, "size", target, {})
end

function M.write(target, data)
	call(rex, "write", target, { data = data })
end

function M.is_running(target)
	return call(rex, "process", target, {}).child ~= nil
end

function M.capture(server, target)
	local result = call(server, "format", target, {
		format = "vt",
		max_bytes = capture_bytes,
		trim = true,
	})
	if result.id == nil then
		return result.content
	end

	local offset = math.max(result.total - capture_bytes, 0)
	local tail = call(server, "blob_read", target, {
		id = result.id,
		max_bytes = max_response_bytes,
		offset = offset,
	}).data
	if offset == 0 then
		return tail
	end
	return (tail:gsub("^[^\n]*\n", "", 1))
end

return M
