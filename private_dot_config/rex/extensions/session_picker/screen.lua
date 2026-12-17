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

local function draw_host(output, row, item)
	table.insert(output, at(row, 3) .. bold .. item.host.label .. reset .. dim .. "  " .. item.problem .. reset)
end

local function draw_session(output, row, item, model, next_item)
	local marker = "  "
	local style = ""
	if item.index == model.selected then
		marker = accent .. bold .. "▌ " .. reset
		style = accent .. bold
	end
	local branch = "├─ "
	if next_item == nil or next_item.kind ~= "session" then
		branch = "└─ "
	end
	local suffix = ""
	if item.session.session_id == model.current_id then
		suffix = reset .. dim .. "  current"
	end
	local label = style .. item.session.label .. suffix
	table.insert(output, at(row, 1) .. marker .. dim .. branch .. reset .. label .. reset)
end

local row_drawers = {
	host = draw_host,
	session = draw_session,
}

local function selected_row(model)
	for position, item in ipairs(model.tree) do
		if item.kind == "session" and item.index == model.selected then
			return position
		end
	end
	return 1
end

local function draw_rows(output, model, height)
	local first = math.max(selected_row(model) - height + 1, 1)
	local last = math.min(first + height - 1, #model.tree)
	for position = first, last do
		local item = model.tree[position]
		row_drawers[item.kind](output, body_top + position - first, item, model, model.tree[position + 1])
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
	draw_rows(output, model, height)
	draw_preview(output, model, height)
	table.insert(output, at(model.rows, 1) .. clear_to_end .. dim .. model.help .. reset)
	table.insert(output, at(1, 1) .. accent .. bold .. model.title .. reset .. " " .. model.text)
	table.insert(output, end_frame)
	return table.concat(output)
end

return M
