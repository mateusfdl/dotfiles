local M = {}

function M.unwrap(value, err)
	if err ~= nil then
		error(err, 0)
	end
	return value
end

return M
