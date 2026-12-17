local unwrap = require("lib.result").unwrap

local M = {}

local function local_label()
	local result = unwrap(rex.exec({ "hostname", "-s" }))
	if not result.ok then
		error("Could not read this machine's name: " .. result.stderr, 0)
	end
	return (result.stdout:gsub("%s+$", ""))
end

function M.list()
	local hosts = { { label = local_label(), server = rex, is_local = true } }
	for _, label in ipairs(rex.servers()) do
		table.insert(hosts, { label = label, server = rex.server(label), is_local = false })
	end
	return hosts
end

return M
