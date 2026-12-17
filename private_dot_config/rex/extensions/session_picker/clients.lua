local unwrap = require("lib.result").unwrap

local M = {}

local function app_label(client_id)
	local client = unwrap(rex.call("client.inspect", { client_id = client_id })).client
	if client.info == nil or client.info.label == nil then
		error("The Rex app that opened the picker has no label", 0)
	end
	return client.info.label
end

local function is_app(client, label)
	return client.info ~= nil and client.info.kind == "app" and client.info.label == label
end

local function app_on_host(host, label)
	for _, client in ipairs(unwrap(host.server.call("client.list", {})).clients) do
		if is_app(client, label) then
			return client.client_id
		end
	end
	error(label .. " is not connected to " .. host.label, 0)
end

function M.select_session(origin_client_id, session)
	local host = session.host
	unwrap(host.server.call("client.perform", {
		client_id = app_on_host(host, app_label(origin_client_id)),
		action = "session.select",
		args = { session_id = session.session_id },
	}))
end

return M
