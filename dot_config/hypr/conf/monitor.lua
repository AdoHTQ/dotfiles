-- ~/.config/hypr/conf/monitor-example.lua
-- Converted from conf/monitor-example.conf
-- Copy this to conf/monitor.lua -- hyprland.lua does require("conf.monitor").

-- Display Setup
hl.monitor({ output = "DP-1", mode = "1920x1080@144", position = "0x0", scale = 1.0 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@75", position = "1920x0", scale = 1.0 })
hl.monitor({ output = "DVI-D-1", mode = "1920x1080@60", position = "3840x-840", scale = 1.0, transform = 3 })

hl.on("hyprland.start", function()
  hl.dsp.exec_cmd("xrandr --output HDMI-A-1 --primary")
end)

hl.workspace_rule({ workspace = "1", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "9", monitor = "DVI-D-1", default = true })

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Fix drawing tablet mapping.
-- Per-device settings are no longer a nested `input { tablet { ... } }` block;
-- they're a top-level hl.device call keyed by device name.
hl.device({
    name = "Weylus Stylus",
    output = "DP-1",
})
