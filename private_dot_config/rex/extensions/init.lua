local M = {}

function M.setup()
	require("extensions.copy_mode").setup()
	require("extensions.last_tab").setup()
	require("extensions.lazygit").setup()
	require("extensions.session_picker").setup()
	require("extensions.split_orientation").setup()
end

return M
