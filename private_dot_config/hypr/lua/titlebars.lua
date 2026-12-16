hl.plugin.load("/run/current-system/sw/lib/libhyprbars.so")

local hyprbars = hl.plugin.hyprbars

if hyprbars == nil then
	return
end

local function hyprctlDispatch(dispatcher)
	return "hyprctl dispatch '" .. dispatcher .. "'"
end

hl.config({
	plugin = {
		hyprbars = {
			bar_height = 30,
			bar_color = "rgba(1c1b1ce6)",
			bar_blur = true,
			bar_text_font = "CaskaydiaCove Nerd Font",
			bar_text_size = 11,
			bar_padding = 12,
			bar_button_padding = 8,
			bar_precedence_over_border = true,
			inactive_button_color = "rgba(ffffff26)",
			col = {
				text = "rgba(ffffffb3)",
			},
		},
	},
})

hyprbars.add_button({
	bg_color = "rgb(ff5f57)",
	fg_color = "rgb(4d0000)",
	size = 14,
	icon = "󰖭",
	action = hyprctlDispatch("hl.dsp.window.close()"),
})

hyprbars.add_button({
	bg_color = "rgb(28c840)",
	fg_color = "rgb(003a00)",
	size = 14,
	icon = "󰊓",
	action = hyprctlDispatch('hl.dsp.window.fullscreen({ mode = "fullscreen" })'),
})

hyprbars.add_button({
	bg_color = "rgb(febc2e)",
	fg_color = "rgb(5a3a00)",
	size = 14,
	icon = "󰖰",
	action = hyprctlDispatch('hl.dsp.window.move({ workspace = "special", follow = false })'),
})
