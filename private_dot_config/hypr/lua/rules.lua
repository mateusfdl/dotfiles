local settingsApps = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-connection-editor|qt5ct|qt6ct|xdg-desktop-portal-gtk)$"

hl.window_rule({
	match = { class = settingsApps },
	float = true,
	size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

hl.window_rule({
	match = { title = "^(Picture-in-Picture)$" },
	float = true,
	pin = true,
	keep_aspect_ratio = true,
	move = { "monitor_w * 0.72", "monitor_h * 0.07" },
})

hl.window_rule({ match = { title = "^(Pinto Bot)$" }, float = true, center = true })

hl.window_rule({ match = { fullscreen = true }, idle_inhibit = "fullscreen" })

for _, namespace in ipairs({ "launcher", "controlcenter", "volume", "pomodoro", "wallpaper", "sessionmenu" }) do
	hl.layer_rule({ match = { namespace = "quickshell:" .. namespace }, blur = true, ignore_alpha = 0.3 })
end

hl.layer_rule({ match = { namespace = "quickshell:screenshot-selector" }, no_anim = true })
