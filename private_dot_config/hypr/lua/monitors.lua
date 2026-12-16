local monitorsLoaded = pcall(require, "monitors")

if not monitorsLoaded then
	hl.monitor({
		output = "DP-4",
		mode = "3840x2160@60.0",
		position = "0x0",
		scale = 1.0,
		vrr = 0,
	})
end
