-- ---------------------------------------------------------------------------
-- autostart
-- ---------------------------------------------------------------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("phylax")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("hypridle")
    -- hl.exec_cmd([[awww img "$(find ~/Pictures/Wallpapers -type f | shuf -n 1)" --transition-type none]])
    hl.exec_cmd("~/bin/set-wallpaper-hypr.sh")
    hl.exec_cmd("xrdb -merge ~/.Xresources")
end)

-- ---------------------------------------------------------------------------
-- environment (and cursor)
-- ---------------------------------------------------------------------------

hl.env("XCURSOR_THEME", "Breeze_Light")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Breeze_Light")
hl.env("HYPRCURSOR_SIZE", "24")

-- ---------------------------------------------------------------------------
-- appearance
-- ---------------------------------------------------------------------------

hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 1,
        border_size = 1,
        ["col.active_border"] = "rgb(357ec7)",
        ["col.inactive_border"] = "rgb(222222)",
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 0,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            vibrancy = 0.2,
            special = true,
        },
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        accel_profile = "flat",
        force_no_accel = 0,
        follow_mouse = 1,
        sensitivity = 0.2,

        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.2,
            tap_to_click = true,
            clickfinger_behavior = true,
        },
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

-- ---------------------------------------------------------------------------
-- pplications
-- ---------------------------------------------------------------------------

local term = "foot"
local lightTerm = "kitty"
local fileMgr = "pcmanfm"
local menu = "wofi --show drun -show-icons"

-- ---------------------------------------------------------------------------
-- monitor
-- ---------------------------------------------------------------------------

hl.monitor({
    output = "eDP-1",
    mode = "1920x1200@60",
    position = "0x0",
    scale = 1.33,
})

-- ---------------------------------------------------------------------------
-- animations
-- ---------------------------------------------------------------------------

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.23, 1 }, { 0.32, 1 } },
})
hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { { 0.65, 0.05 }, { 0.36, 1 } },
})
hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})
hl.curve("almostLinear", {
    type = "bezier",
    points = { { 0.5, 0.5 }, { 0.75, 1 } },
})
hl.curve("quick", {
    type = "bezier",
    points = { { 0.15, 0 }, { 0.1, 1 } },
})

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

-- ---------------------------------------------------------------------------
-- gestures
-- ---------------------------------------------------------------------------

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.config({
    gestures = {
        workspace_swipe_touch = true,
    },
})

-- ---------------------------------------------------------------------------
-- Keybindings
-- ---------------------------------------------------------------------------

local mainMod = "SUPER"

local function bind(keys, command, flags)
    hl.bind(keys, hl.dsp.exec_cmd(command), flags or {})
end

-- applications
bind(mainMod .. " + Q", term)
bind(mainMod .. " + SHIFT + Q", lightTerm)
bind(mainMod .. " + E", fileMgr)
bind(mainMod .. " + D", menu)
bind(mainMod .. " + SEMICOLON", "wofi-emoji")
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-- mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- screenshots
bind("Print", [[sh -c 'grim -g "$(slurp)" - | tee ~/Pictures/Screenshots/$(date +"%d-%m-%Y_%H:%M:%S").png | wl-copy']])
bind("CTRL + Print", "sh -c 'grim -g \"$(slurp)\" - | swappy -f -'")

-- ---
bind(mainMod .. " + CTRL + L", "hyprlock")
bind(mainMod .. " + escape", "wlogout")
bind(mainMod .. " + M", "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown")

-- nav
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- media keys
bind("XF86AudioRaiseVolume", "swayosd-client --output-volume 10", { repeating = true, locked = true })
bind("XF86AudioLowerVolume", "swayosd-client --output-volume -10", { repeating = true, locked = true })
bind("XF86AudioMute", "swayosd-client --output-volume mute-toggle", { locked = true })
bind("XF86AudioMicMute", "swayosd-client --input-volume mute-toggle", { locked = true })
bind("XF86MonBrightnessUp", "swayosd-client --brightness raise", { repeating = true, locked = true })
bind("XF86MonBrightnessDown", "swayosd-client --brightness lower", { repeating = true, locked = true })

-- zenbook-specific keys
bind("SUPER + P", "~/bin/power-profile-menu.sh")
bind("SUPER + PERIOD", "wofi-emoji")
bind("XF86Launch5", "notify-send 'Fn+F10 pressed'")
bind("XF86Launch1", "~/bin/set-wallpaper-hypr.sh")
bind("Menu", menu)

-- ---------------------------------------------------------------------------
-- window rules
-- ---------------------------------------------------------------------------

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_initial_focus = true,
})

hl.window_rule({
    name = "special-workspace-translucency",
    match = {
        workspace = "special:magic",
    },
    opacity = "0.7 override",
})
