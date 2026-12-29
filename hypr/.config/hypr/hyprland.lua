------------------
---- MONITORS ----
------------------

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})
hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = 1.2,
})

---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "alacritty"
local menu = "wofi --show=drun -a"

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("CLUTTER_BACKEND", "wayland")

hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- set GTK-theme for GTK3/4 applications
hl.env("GTK_THEME", "Gruvbox-Dark-BL")
hl.on("hyprland.start", function()
	hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme Gruvbox-Dark-BL")
end)

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 1,
		gaps_out = 2,

		border_size = 2,

		col = {
			active_border = "rgba(cc241daa)",
			inactive_border = "rgba(1d2021ff)",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "master",
	},

	decoration = {
		rounding = 0,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = false,
			size = 1,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- TODO(Aurel): Speed up the animation!

---- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
--hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
--hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
--hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
--hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
--
---- Default springs
--hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })
-- speed up the animation
hl.animation({ leaf = "global",        enabled = true,  speed = 1,   bezier = "linear" })
--hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
--hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
--hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
--hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
--hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
--hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
--hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
--hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
--hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
--hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
--hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
--hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
--hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
--hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "slave",
		mfact = 0.5,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "de",
		kb_variant = "",
		kb_model = "",
		kb_options = "caps:swapescape",
		kb_rules = "",

		follow_mouse = 2,

		repeat_rate = 50,
		repeat_delay = 300,

		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
	mainMod .. " + SHIFT + E",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + f", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(
	mainMod .. " + E",
	hl.dsp.exec_cmd(
		'rofi -show menu -modi "menu:$HOME/.local/bin/rofi-power-menu" -config $XDG_CONFIG_HOME/rofi/menu.rasi'
	)
)
hl.bind(mainMod .. " + s", hl.dsp.exec_cmd("$HOME/.local/bin/screenshot.sh"))
hl.bind(mainMod .. " + SHIFT + s", hl.dsp.exec_cmd("$HOME/.local/bin/screenshot.sh -g"))

-- master layout
hl.bind(mainMod .. " + j", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + k", hl.dsp.layout("cycleprev"))

hl.bind(mainMod .. " + SHIFT + return", hl.dsp.layout("swapwithmaster"))

local function isModuleAvailable(name)
	if package.loaded[name] then
		return true
	else
		for _, searcher in ipairs(package.searchers or package.loaders) do
			local loader = searcher(name)
			if type(loader) == "function" then
				package.preload[name] = loader
				return true
			end
		end
		return false
	end
end

local function set_workspace_keys(focus, move)
	-- Switch workspaces with mainMod + [0-9]
	-- Move active window to a workspace with mainMod + SHIFT + [0-9]
	for i = 1, 10 do
		local key = i % 10 -- 10 maps to key 0
		hl.bind(mainMod .. " + " .. key, focus({ workspace = i }))
		hl.bind(mainMod .. " + SHIFT + " .. key, move({ workspace = i }))
	end
end

-- only use hyprsplit if its available
if isModuleAvailable("hyprsplit") then
	-- use hyprsplit focus and move functions
	local hs = require("hyprsplit")

	hs.config({ num_workspaces = 10 })

	local focus = hs.dsp.focus
	local move = hs.dsp.window.move

	set_workspace_keys(focus, move)

	hl.bind("SUPER + " .. "g", hs.dsp.grab_rogue_windows())
	hl.bind("SUPER + " .. "d", hs.dsp.workspace.swap_monitors({ monitor1 = "current", monitor2 = "+1" }))

	-- move all windows on non-existing monitor workspaces to this workspace
	hl.bind("SUPER + " .. "g", hs.dsp.grab_rogue_windows())
else
	-- use native hyprland focus and move functions
	local focus = hl.dsp.focus
	local move = hl.dsp.window.move

	set_workspace_keys(focus, move)
end

-- Move windows with mainMod + mouse and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

-- Moving focus and windows between monitors
for direction, key in pairs({
	left = "period",
	right = "comma"
}) do
	hl.bind(mainMod .. "+ " .. key, hl.dsp.focus({monitor = direction}), {})
	hl.bind(mainMod .. "+ SHIFT + " .. key, hl.dsp.window.move({monitor = direction}), {})
end

-- Resize current window
for _, resize in ipairs{
	{ key = "J", x = 0, y = 20 },
	{ key = "K", x = 0, y = -20 },
	{ key = "L", x = 20, y = 0 },
	{ key = "H", x = -20, y = 0 },
} do
	hl.bind(mainMod .. " + SHIFT + " .. resize.key,
		hl.dsp.window.resize({
			x = resize.x, y = resize.y, relative = true
		})
	)
end

-- floating windows
hl.bind(mainMod .. " + SHIFT + SPACE",
	hl.dsp.window.float({action = "toogle"}))

-- move to an urgent window if one exists, otherwise move to the
-- previously selected window
hl.bind(mainMod .. " + U", hl.dsp.focus({ urgent_or_last = true }))



-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer --increase 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer --decrease 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer --toggle-mute"), { locked = true, repeating = true })
--hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("~/.config/hypr/toggle_presentation_mode.sh"))

--------------------------------
---- WINDOWS AND WORKSPACES ---- -----------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- float all xdg portal windows
hl.window_rule({
	name = "float-xdg-portal-windows",
	match = { class = "^(xdg-desktop-portal-.*" },

	float = true,
})

----------------------------
---- Special Workspaces ----
----------------------------

-- workspace rules: configure the special workspaces
local gaps_out = 90
local gaps_in = 10
hl.workspace_rule({ workspace = "special:keepass", gaps_out=gaps_out, gaps_in=gaps_in, on_created_empty="keepassxc" })
hl.workspace_rule({ workspace = "special:scratchpad", gaps_out=gaps_out, gaps_in=gaps_in, on_created_empty="alacritty --title=scratchpad -e tmux" })
hl.workspace_rule({ workspace = "special:signal", gaps_out=gaps_out, gaps_in=gaps_in, on_created_empty="signal-desktop" })

-- windowrules: have windows open on the special workspace
hl.window_rule({
	name = "keepass-on-special-workspace",
	match = { class = "org.keepassxc.KeePassXC" },
	workspace = "special:keepass"
})
hl.window_rule({
	name = "scratchpad-on-special-workspace",
	match = { title = "scratchpad" },
	workspace = "special:scratchpad"
})
hl.window_rule({
	name = "signal-on-special-workspace",
	match = { class = "signal" },
	workspace = "special:signal"
})

-- toggle showing the workspace
hl.bind(mainMod .. " +  SHIFT + C", hl.dsp.workspace.toggle_special("keepass"))
hl.bind(mainMod .. " +  SHIFT + X", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(mainMod .. " +  SHIFT + M", hl.dsp.workspace.toggle_special("signal"))


-----------------------------
---- Default Application ----
-----------------------------


hl.on("hyprland.start", function()
	-- dbus
	hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

	-- others
	hl.exec_cmd("hyprpm reload -n")
	hl.exec_cmd("dunst")
	hl.exec_cmd("nextcloud --background")
	hl.exec_cmd("waybar")
	hl.exec_cmd(
		"swaybg -i $HOME/Documents/assets/background/berliner_bär_bike-critical_mass-background-new-1920x1080.png &"
	)
	hl.exec_cmd("udiskie &")
	hl.exec_cmd("blueman-applet")
	hl.exec_cmd("/usr/bin/kdeconnectd")
	hl.exec_cmd("hypridle")
end)
