local M = {}

function M.apply()
	rex.client.queue("client.setting.interface.active_panes.active_border", { value = true })
	rex.client.queue("client.setting.interface.active_panes.active_border_color", { value = "text" })
end

return M
