local M = {
	enter_alternate = "\27[?1049h",
}

local reset = "\27[0m"
local bold = "\27[1m"
local dim = "\27[2m"
local danger = "\27[31m"
local accent = "\27[33m"
local clear_to_end = "\27[K"
local begin_frame = "\27[?2026h\27[?25l\27[?7l" .. reset .. "\27[2J"
local end_frame = "\27[?25h\27[?2026l"
local body_top = 3

local function at(row, column)
	return string.format("\27[%d;%dH", row, column)
end

local function draw_session(output, row, session, is_selected, is_current)
	local marker = "  "
	if is_selected then
		marker = accent .. bold .. "▌ "
	end
	local suffix = ""
	if is_current then
		suffix = reset .. dim .. "  current"
	end
	table.insert(output, at(row, 1) .. marker .. session.label .. suffix .. reset)
end

local function draw_sessions(output, model, height)
	local first = math.max(model.selected - height + 1, 1)
	local last = math.min(first + height - 1, #model.matches)
	for index = first, last do
		local session = model.matches[index]
		local is_current = session.session_id == model.current_id
		draw_session(output, body_top + index - first, session, index == model.selected, is_current)
	end
end

local function draw_preview(output, model, height)
	local column = math.floor(model.columns / 2) + 1
	local first = math.max(#model.preview - height + 1, 1)
	for offset = 0, height - 1 do
		local row = body_top + offset
		local line = model.preview[first + offset]
		table.insert(output, at(row, column) .. clear_to_end .. dim .. "│" .. reset)
		if line ~= nil then
			table.insert(output, at(row, column + 2) .. line.style .. line.text .. reset)
		end
		table.insert(output, at(row, model.columns) .. clear_to_end)
	end
end

function M.render(model)
	local height = math.max(model.rows - body_top, 0)
	local output = { begin_frame }
	table.insert(output, at(2, 3) .. danger .. model.notice .. reset)
	draw_sessions(output, model, height)
	draw_preview(output, model, height)
	table.insert(output, at(model.rows, 1) .. clear_to_end .. dim .. model.help .. reset)
	table.insert(output, at(1, 1) .. accent .. bold .. model.title .. reset .. " " .. model.text)
	table.insert(output, end_frame)
	return table.concat(output)
end

return M
