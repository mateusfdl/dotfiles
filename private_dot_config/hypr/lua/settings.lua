hl.config({
	general = {
		resize_on_border = true,
		layout = "dwindle",
	},

	dwindle = {
		preserve_split = true,
		special_scale_factor = 0.8,
	},

	master = {
		new_status = "master",
		new_on_top = true,
		mfact = 0.5,
	},

	input = {
		kb_layout = "us",
		kb_options = "caps:escape",
		repeat_rate = 50,
		repeat_delay = 300,
		sensitivity = 0,
		numlock_by_default = true,
		left_handed = false,
		follow_mouse = 1,
		float_switch_override_focus = 0,

		touchpad = {
			disable_while_typing = true,
			natural_scroll = true,
			clickfinger_behavior = false,
			middle_button_emulation = false,
			tap_to_click = true,
			drag_lock = 0,
		},

		touchdevice = {
			enabled = true,
		},

		tablet = {
			transform = 0,
			left_handed = false,
		},
	},

	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		vrr = 2,
		mouse_move_enables_dpms = true,
		enable_swallow = false,
		swallow_regex = "^(kitty)$",
		focus_on_activate = false,
		initial_workspace_tracking = 0,
		middle_click_paste = false,
		enable_anr_dialog = true,
		anr_missed_pings = 15,
	},

	opengl = {
		nvidia_anti_flicker = true,
	},

	binds = {
		workspace_back_and_forth = true,
		allow_workspace_cycles = true,
		pass_mouse_when_bound = false,
		scroll_event_delay = 0,
	},

	xwayland = {
		enabled = true,
		force_zero_scaling = true,
	},

	render = {
		direct_scanout = 0,
	},

	cursor = {
		sync_gsettings_theme = true,
		no_hardware_cursors = 0,
		enable_hyprcursor = true,
		warp_on_change_workspace = 2,
		no_warps = true,
		zoom_factor = 1,
		zoom_rigid = false,
		zoom_detached_camera = true,
		zoom_disable_aa = false,
	},
})
