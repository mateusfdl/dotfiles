local M = {}

function M.apply()
	rex.client.queue("client.setting.terminal.typography.font", { value = "IosevkaSS04 Nerd Font Mono" })
	rex.client.queue("client.setting.terminal.typography.size", { value = 22 })
end

return M
