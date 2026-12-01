local M = {}

function M.apply()
	rex.client.queue("client.setting.interface.panes.headers", { value = "hidden" })
end

return M
