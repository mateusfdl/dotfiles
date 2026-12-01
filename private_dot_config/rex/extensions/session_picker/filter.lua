local M = {}

local function is_subsequence(query, label)
	local position = 1
	for character in query:gmatch(".") do
		local found = label:find(character, position, true)
		if found == nil then
			return false
		end
		position = found + 1
	end
	return true
end

function M.apply(sessions, query)
	local needle = query:lower()
	local matches = {}
	local fuzzy_matches = {}

	for _, session in ipairs(sessions) do
		local label = session.label:lower()
		if label:find(needle, 1, true) ~= nil then
			table.insert(matches, session)
		elseif is_subsequence(needle, label) then
			table.insert(fuzzy_matches, session)
		end
	end

	for _, session in ipairs(fuzzy_matches) do
		table.insert(matches, session)
	end
	return matches
end

return M
