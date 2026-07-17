local terminal = "kitty"
local fileManager = "dolphin"
local menu = "rofi"
local mainMod = "SUPER"


hl.monitor({
    output = "eDP-2",
    mode = "1920x1080@144",
    position = "0x0",
    scale = 1,
})


hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon & awww img ~/Bilder/arnold-dogelis-9ftemxDaNXQ-unsplash.jpg & dunst")
end)
--hl.env("WLR_NO_HARDWARE_CURSORS","1")
hl.config({
    general = {
        gaps_in = 10,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = "rgba(00000000)",
            inactive_border = "rgba(80808080)",
        },
        layout = "dwindle",
        resize_on_border = true,


    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1,
        inactive_opacity = 0.9,
        shadow = {
            enabled = true,
            range = 60,
            render_power = 10,
            color = 'rgba(333333ff)',

        },
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
            vibrancy = 1.8, 
            brightness = 1.4,     
            contrast = 1.4,       
            noise = 0.02,          
        },
    },
    animations = {
        enabled = true,
    },
    dwindle = {
        preserve_split = true
    },
{
    input = {
        kb_layout = "de",
        follow_mouse = 1,
        accel_profile = flat,
        sensitivity = 0.4,
        repeat_delay = 800,
        touchpad = {
            natural_scroll = false,
        },
    }
}
}
)



hl.bind(mainMod .. " + C",hl.dsp.window.close({activewindow}))
hl.bind("ALT + SPACE",hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + T",hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.focus({ workspace = "+1"}))
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.focus({ workspace = "e-1"}))
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("prime-run prismlauncher"))
hl.bind(mainMod .. ' + H', hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. ' + L', hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. ' + J', hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. ' + K', hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. ' + SHIFT + S',hl.dsp.exec_cmd('grimblast copy area'))
hl.bind(mainMod .. ' + ALT + CONTROL + H', hl.dsp.window.move({workspace = 'e-1'}))
hl.bind(mainMod .. ' + ALT + CONTROL + L', hl.dsp.window.move({workspace = 'e+1'}))


hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("workspaces", {type = 'bezier', points = { {0.4,0.2},{0.7,1}}})


hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 5, bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 6, bezier = "workspaces", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 6, bezier = "workspaces", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })


hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


hl.layer_rule({
    name = 'quickshell',
    match = {
        namespace = "quickshell"
    },
    blur = true,
    ignore_alpha = 0.0,
    xray = false,
})