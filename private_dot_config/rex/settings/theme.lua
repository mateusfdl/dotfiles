local M = {}

local name = "ayu_dark"

function M.apply()
	rex.client.queue("client.theme.import", {
		path = os.getenv("HOME") .. "/.config/rex/themes/" .. name,
	})
end

return M
