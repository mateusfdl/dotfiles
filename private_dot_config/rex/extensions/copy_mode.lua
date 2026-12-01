local M = {}

function M.setup()
	rex.action({
		name = "copy_mode_page_up",
		title = "Enter Copy Mode and Page Up",
		run = function()
			rex.client.queue("pane.copy_mode.enter")
			rex.client.queue("pane.copy_mode.move", { to = "page_up" })
		end,
	})
end

return M
