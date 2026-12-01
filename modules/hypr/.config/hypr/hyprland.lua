-- =========================================
-- Variables
-- =========================================
local colours = require("colours")
hl.config(colours)

local terminal    = "kitty"
local fileManager = "kitty -e env VISUAL=nvim ranger"
local browser     = "firefox"

local mainMod   = "SUPER"
local secondMod = "SHIFT + SUPER"


-- =========================================
-- Monitor
-- =========================================

hl.monitor({
    output   = "",
    mode     = "3072x1920@165",
    position = "0x0",
    scale    = 2,
})


-- =========================================
-- Autostart
-- =========================================

hl.on("hyprland.start", function()
    hl.exec_cmd(terminal)
    hl.exec_cmd("noctalia")
end)


-- =========================================
-- General settings
-- =========================================

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = {
            top    = 35,
            right  = 35,
            bottom = 35,
            left   = 35,
        },

        border_size      = 2,
        resize_on_border = true,
        allow_tearing    = false,
        layout           = "scrolling",

	--col = {
        --    active_border   = "#ebdbb2",
        --    inactive_border = "#282828"
        --},
    },

    dwindle = {
        force_split    = 2,
        preserve_split = true,
    },

    decoration = {
        rounding       = 5,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled  = false,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    misc = {
        force_default_wallpaper = 1,
        disable_hyprland_logo   = false,
    },

    input = {
        kb_layout    = "us",
	kb_variant   = "intl",
        follow_mouse = 0,
        sensitivity  = 0,
	kb_options = "caps:swapescape",
        touchpad = {
            natural_scroll = true,
        },
    },
    cursor = {
	inactive_timeout = 2,
    },
})


-- =========================================
-- Animation curves
-- =========================================

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {
        { 0.23, 1 },
        { 0.32, 1 },
    },
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {
        { 0.65, 0.05 },
        { 0.36, 1 },
    },
})

hl.curve("linear", {
    type = "bezier",
    points = {
        { 0, 0 },
        { 1, 1 },
    },
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {
        { 0.5, 0.5 },
        { 0.75, 1 },
    },
})

hl.curve("quick", {
    type = "bezier",
    points = {
        { 0.15, 0 },
        { 0.1, 1 },
    },
})

hl.curve("easy", {
    type       = "spring",
    mass       = 1,
    stiffness  = 71.2633,
    dampening  = 15.8273644,
})


-- =========================================
-- Animations
-- =========================================

local animations = {
    { leaf = "global",        speed = 10,   bezier = "default" },
    { leaf = "border",        speed = 5.39, bezier = "easeOutQuint" },
    { leaf = "windows",       speed = 4.79, spring = "easy" },
    { leaf = "windowsIn",     speed = 4.1,  spring = "easy",         style = "popin 87%" },
    { leaf = "windowsOut",    speed = 1.49, bezier = "linear",       style = "popin 87%" },
    { leaf = "fadeIn",        speed = 1.73, bezier = "almostLinear" },
    { leaf = "fadeOut",       speed = 1.46, bezier = "almostLinear" },
    { leaf = "fade",          speed = 3.03, bezier = "quick" },
    { leaf = "layers",        speed = 3.81, bezier = "easeOutQuint" },
    { leaf = "layersIn",      speed = 4,    bezier = "easeOutQuint", style = "fade" },
    { leaf = "layersOut",     speed = 1.5,  bezier = "linear",       style = "fade" },
    { leaf = "fadeLayersIn",  speed = 1.79, bezier = "almostLinear" },
    { leaf = "fadeLayersOut", speed = 1.39, bezier = "almostLinear" },
    { leaf = "workspaces",    speed = 1.94, bezier = "almostLinear", style = "fade" },
    { leaf = "workspacesIn",  speed = 1.21, bezier = "almostLinear", style = "fade" },
    { leaf = "workspacesOut", speed = 1.94, bezier = "almostLinear", style = "fade" },
    { leaf = "zoomFactor",    speed = 7,    bezier = "quick" },
}

for _, animation in ipairs(animations) do
    animation.enabled = true
    hl.animation(animation)
end


-- =========================================
-- Gestures
-- =========================================

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


-- =========================================
-- Environment variables
-- =========================================

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "30")


-- =========================================
-- Keybindings: Window management
-- =========================================

hl.bind(mainMod .. " + W", hl.dsp.window.close())

hl.bind(secondMod .. " + M", hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({
    action = "toggle",
}))

hl.bind(mainMod .. " + V", hl.dsp.window.float({
    action = "toggle",
}))

hl.bind(mainMod .. " + H", hl.dsp.layout("focus left"))
hl.bind(mainMod .. " + L", hl.dsp.layout("focus right"))
hl.bind(mainMod .. " + J", hl.dsp.layout("focus down"))
hl.bind(mainMod .. " + K", hl.dsp.layout("focus up"))

hl.bind(mainMod .. " + R", hl.dsp.layout("colresize 1.0"))
hl.bind(secondMod .. " + R", hl.dsp.layout("colresize 0.5"))
hl.bind(mainMod .. " + O", hl.dsp.layout("consume"))
hl.bind(secondMod .. " + O", hl.dsp.layout("promote"))
hl.bind(mainMod .. " + P", hl.dsp.layout("swapcol l"))
hl.bind(secondMod .. " + P", hl.dsp.layout("swapcol r"))

-- =========================================
-- Keybindings: Applications
-- =========================================

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("noctalia msg mic-mute"))


-- =========================================
-- Keybindings: Workspaces
-- =========================================

for i = 1, 10 do
    local key = i % 10
    local workspace = i

    hl.bind(mainMod .. " + " .. key,
        hl.dsp.focus({ workspace = workspace })
    )

    hl.bind(mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = workspace })
    )
end


-- =========================================
-- Window rules
-- =========================================

-- Ignore maximize requests

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})


-- Fix dragging issues with XWayland

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})


-- Floating MPV window

hl.window_rule({
    match = {
        class = "^(mpv)$",
    },
    float = true,
})

