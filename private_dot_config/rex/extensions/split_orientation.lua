local unwrap = require("lib.result").unwrap

local M = {}

local opposite = { horizontal = "vertical", vertical = "horizontal" }

local function index_parent_splits(node, parents)
	local split = node.split
	if split == nil then
		return
	end

	for _, child in ipairs({ split.before, split.after }) do
		if child.block_id ~= nil then
			parents[child.block_id] = split
		end
		index_parent_splits(child, parents)
	end
end

local function parent_splits(view)
	local parents = {}
	for _, window in ipairs(view.windows) do
		for _, layer in ipairs(window.layers) do
			if layer.layout ~= nil then
				index_parent_splits(layer.layout, parents)
			end
		end
	end
	return parents
end

local function toggle(ctx)
	local split = parent_splits(unwrap(rex.session.view({})))[ctx.block_id]
	if split == nil then
		error("The active pane is not in a split", 0)
	end
	if split.before.block_id == nil or split.after.block_id == nil then
		error("The pane next to this one is split. Select a pane in that split", 0)
	end

	unwrap(rex.session.move_block({
		block_id = split.after.block_id,
		anchor_block_id = split.before.block_id,
		direction = opposite[split.direction],
		side = "after",
		ratio = split.ratio,
	}))
end

function M.setup()
	rex.action({
		name = "toggle_split_orientation",
		title = "Toggle Split Orientation",
		category = "Pane",
		run = toggle,
	})
end

return M
