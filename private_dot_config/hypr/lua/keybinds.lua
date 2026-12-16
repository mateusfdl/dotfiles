local mainMod = "SUPER"
local home = os.getenv("HOME")
local scripts = home .. "/.config/hypr/scripts"
local terminal = "ghostty"
local fileManager = "nautilus"

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd("quickshell ipc call lockscreen lock"))

hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + M", hl.dsp.layout("splitratio 0.3"))

hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + CTRL + tab", hl.dsp.group.next())

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

hl.bind("XF86Sleep", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })

hl.bind(mainMod .. " + Print", hl.dsp.global("quickshell:screenshotScreen"))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.global("quickshell:screenshotRegionIn5"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.global("quickshell:screenshotRegion"))
hl.bind(mainMod .. " + CTRL + C", hl.dsp.global("quickshell:screenshotScreenIn5"))
hl.bind(mainMod .. " + CTRL + SHIFT + Print", hl.dsp.global("quickshell:screenshotScreenIn10"))
hl.bind("ALT + Print", hl.dsp.global("quickshell:screenshotActiveWindow"))

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.swap({ direction = "down" }))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + tab", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + tab", hl.dsp.focus({ workspace = "m-1" }))

hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "special", follow = true }))
hl.bind(mainMod .. " + U", hl.dsp.workspace.toggle_special("special"))

for i = 1, 10 do
	local code = 9 + i

	hl.bind(mainMod .. " + code:" .. code, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + code:" .. code, hl.dsp.window.move({ workspace = i, follow = true }))
	hl.bind(mainMod .. " + CTRL + code:" .. code, hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.window.move({ workspace = "-1", follow = true }))
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.window.move({ workspace = "+1", follow = true }))
hl.bind(mainMod .. " + CTRL + bracketleft", hl.dsp.window.move({ workspace = "-1", follow = false }))
hl.bind(mainMod .. " + CTRL + bracketright", hl.dsp.window.move({ workspace = "+1", follow = false }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd('xdg-open "https://"'))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + space", hl.dsp.window.float({ action = "toggle" }))
local function toggleWorkspaceFloating()
	local workspace = hl.get_active_workspace()

	if workspace == nil then
		error("toggleWorkspaceFloating: no active workspace")
	end

	local windows = workspace:get_windows()
	local hasTiledWindow = false

	for _, window in ipairs(windows) do
		if not window.floating then
			hasTiledWindow = true
		end
	end

	local action = hasTiledWindow and "enable" or "disable"

	for _, window in ipairs(windows) do
		hl.dispatch(hl.dsp.window.float({ action = action, window = window }))
	end
end

hl.bind(mainMod .. " + ALT + space", toggleWorkspaceFloating)
hl.bind(mainMod .. " + CTRL + O", hl.dsp.exec_cmd("hyprctl setprop active opaque toggle"))
local zoom = 1

local function setZoom(value)
	zoom = math.max(1, math.min(10, value))
	hl.config({ cursor = { zoom_factor = zoom } })
end

hl.bind(mainMod .. " + ALT + mouse_down", function()
	setZoom(zoom * 1.1)
end)
hl.bind(mainMod .. " + ALT + mouse_up", function()
	setZoom(zoom / 1.1)
end)
hl.bind(mainMod .. " + ALT + Escape", function()
	setZoom(1)
end)

hl.bind(mainMod .. " + D", hl.dsp.global("quickshell:launcherToggle"))
hl.bind(mainMod .. " + A", hl.dsp.global("quickshell:overviewToggle"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(home .. "/scripts/record_current_monitor toggle --area"))
hl.bind("ALT + Tab", hl.dsp.global("quickshell:windowSwitcherNext"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.global("quickshell:windowSwitcherPrevious"))
hl.bind(
	"ALT + ALT_L",
	hl.dsp.global("quickshell:windowSwitcherActivate"),
	{ release = true, transparent = true, ignore_mods = true }
)
hl.bind(
	"ALT + ALT_R",
	hl.dsp.global("quickshell:windowSwitcherActivate"),
	{ release = true, transparent = true, ignore_mods = true }
)
hl.bind(mainMod .. " + T", hl.dsp.global("quickshell:tasksToggle"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.global("quickshell:dailyTasksToggle"))

hl.bind(mainMod .. " + ALT + W", hl.dsp.exec_cmd(scripts .. "/wake-displays.sh"), { locked = true })
