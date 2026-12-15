-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- Hyprland config, ported from hyprland.conf to Lua.
-- Hyprland 0.57 removed the legacy hyprlang (.conf) parser; it now
-- reads ONLY ~/.config/hypr/hyprland.lua. The old hyprland.conf is kept
-- in this repo as a reference but is no longer loaded by Hyprland.
-- (hyprlock/hyprpaper etc. still use their own .conf files.)
-- API reference: /usr/share/hypr/stubs/hl.meta.lua and https://wiki.hypr.land
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --


------------------
---- MONITORS ----
------------------
-- NB! When laptop monitor is scaled 200%, divide its WxH by 2.
-- See https://wiki.hypr.land/configuring/core/monitors/

-- Laptop automatic
--hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = "auto" })
-- Laptop on the left, vertically centred next to the Dell (1920x1200 logical at scale 1.5)
hl.monitor({ output = "eDP-1", mode = "2880x1800@120", position = "0x264", scale = 1.5 })

-- Dell setup
--hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "-1200x-2160", scale = 1 })
--hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "-1200x-1440", scale = 1.5 })
-- Dell to the right of the laptop (3072x1728 logical at scale 1.25)
hl.monitor({ output = "HDMI-A-1", mode = "3840x2160@60", position = "1920x0", scale = 1.25 })
--hl.monitor({ output = "DP-6",     mode = "preferred", position = "-1200x-2160", scale = "auto" })
--hl.monitor({ output = "DP-8",     mode = "preferred", position = "2160x-2160",  scale = "auto" })

-- IIYAMA setup
--hl.monitor({ output = "DP-8", mode = "preferred", position = "1440x-540", scale = 1 })
--hl.monitor({ output = "DP-7", mode = "preferred", position = "4000x-540", scale = 1 })
hl.monitor({ output = "DP-8", mode = "preferred", position = "1440x-540", scale = "auto" })
hl.monitor({ output = "DP-7", mode = "preferred", position = "4000x-540", scale = "auto" })

-- Cerovac
--hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "1440x-400", scale = "auto" })


---------------------
---- MY PROGRAMS ----
---------------------
local terminal    = "kitty"
local fileManager = "dolphin"
-- NB: was --conf ~/.config/wofi/config, but that file doesn't exist (only style.css does),
-- which made wofi fail to open. Use the existing stylesheet instead.
local menu        = "wofi --show drun --style ~/.config/wofi/style.css --applications-dir /var/lib/snapd/desktop/applications"


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
-- See https://wiki.hypr.land/configuring/core/environment-variables/

-- XWayland cursor
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "32")

-- Hyprland (hyprcursor) cursor
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "32")

-- Add user/snap dirs to PATH.
-- NB: hl.env does NOT expand $HOME/$PATH (unlike the old hyprlang config), so a literal
-- "...:$PATH" value broke process spawning entirely -- Hyprland couldn't find ANY binary
-- by name, so every `exec` keybind silently did nothing. Set an explicit absolute PATH.
hl.env("PATH", "/home/dimitar/.local/bin:/usr/sbin:/sbin:/usr/local/bin:/usr/bin:/bin:/usr/games:/snap/bin")

-- Wayland scaling environment (for KDE / Qt apps)
hl.env("QT_QPA_PLATFORM", "wayland")                     -- Force Qt apps onto the Wayland backend (crisp scaling)
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "0")               -- Disable auto-scaling to prevent double scaling
hl.env("QT_ENABLE_HIGHDPI_SCALING", "1")                 -- Enable HiDPI rendering
hl.env("QT_SCALE_FACTOR_ROUNDING_POLICY", "PassThrough") -- Allow fractional scaling (e.g. 1.5x)
hl.env("QT_SCALE_FACTOR", "1")                           -- Global scale factor for all Qt apps
--hl.env("QT_SCREEN_SCALE_FACTORS", "eDP-1=1.5;HDMI-A-1=1")

-- JetBrains / IntelliJ scaling
hl.env("IDEA_SCALE_FACTOR", "1") -- 1 = normal, 1.5 = 150%, 2 = double
hl.env("GDK_SCALE", "1")         -- integer scaling factor for GTK/Java apps
hl.env("GDK_DPI_SCALE", "1")     -- fractional scaling factor
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-- Fix mime in Dolphin
hl.env("XDG_MENU_PREFIX", "plasma-")

-- Make snap apps (Slack, etc.) show up in wofi/launchers. snapd normally adds this
-- via /etc/profile.d/snapd.sh, but that doesn't reach the Hyprland session, so set it
-- explicitly here (apps append "/applications" to each entry; snap .desktop files live
-- in /var/lib/snapd/desktop/applications). hl.env does no $-expansion, so list dirs in full.
hl.env("XDG_DATA_DIRS", "/usr/local/share:/usr/share:/var/lib/snapd/desktop")


-------------------
---- AUTOSTART ----
-------------------
-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
    -- Polkit KDE agent
    hl.exec_cmd("/usr/lib/x86_64-linux-gnu/libexec/polkit-kde-authentication-agent-1")
    -- Notification daemon (Wayland-native; replaces xfce4-notifyd which crashed the compositor)
    hl.exec_cmd("dunst")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar")
    hl.exec_cmd("dropbox start -i")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("source ~/.profile")
    hl.exec_cmd("swaybg -i ~/Wallpapers/Santenay_landscape.jpg -m fill")
end)


-----------------------
---- LOOK AND FEEL ----
-----------------------
-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 5,

        border_size = 1,

        col = {
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = false,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        -- (0.57: the old drop_shadow/shadow_range/col.shadow keys became this block)
        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a, -- rgba(1a1a1aee)
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        -- NB: dwindle:pseudotile was removed in 0.57; pseudotiling is now toggled
        -- per-window via the SUPER+P keybind (hl.dsp.window.pseudo()).
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },

    -- NB: debug:watchdog_timeout was REMOVED in Hyprland 0.57 (the watchdog path was
    -- reworked), so the old `watchdog_timeout = 0` workaround no longer exists. It was
    -- a workaround for a SIGUSR1-abort crash on 2026-08-03 16:30 on a much older build
    -- (~/.cache/hyprland/hyprlandCrashReport5353.txt), almost certainly fixed since.
    -- If watchdog warnings reappear, the only related knob now is:
    --   misc = { disable_watchdog_warning = true }

    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Custom animation curve + animations (ported from the myBezier config).
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows",     enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6,  bezier = "default" })

-- Per-device config
-- See https://wiki.hypr.land/configuring/core/devices/
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

-- NB: the old `gestures { workspace_swipe = false }` has no Lua equivalent here —
-- in 0.57 swipe is opt-in via hl.gesture(), so leaving it unset keeps it disabled.


---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())          -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

-- Region screenshot. Super+Shift+S -> select area, save + copy to clipboard.
-- (hyprshot isn't packaged in forky; this uses grim+slurp+wl-copy via the script.)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("/home/dimitar/.config/hypr/screenshot.sh"))

-- VIM-style focus movement
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces (SUPER + [0-9]) and move window to workspace (SUPER + SHIFT + [0-9])
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad).
-- NB: your old .conf bound SUPER+M to BOTH `exit` and `togglespecialworkspace magic`.
-- That is a conflict; SUPER+M is set to `exit` above. Pick a free key for the toggle
-- and uncomment the next line (e.g. SUPER+backslash) if you want the scratchpad.
--hl.bind(mainMod .. " + backslash", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Next/previous workspace with mainMod + right/left
hl.bind(mainMod .. " + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + left",  hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Grouping
hl.bind(mainMod .. " + G",   hl.dsp.group.toggle())
hl.bind(mainMod .. " + TAB", hl.dsp.group.next()) -- changegroupactive, forward

-- Volume / mic
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"),  { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"),        { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"),        { locked = true, repeating = true })

-- Media (requires playerctl)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Brightness (requires brightnessctl)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +5%"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- See https://wiki.hypr.land/configuring/core/rules/

-- Ignore maximize requests from all apps. You'll probably like this.
hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Safety net: skip open/close animations on the notification layer.
-- Rapid map/unmap animation churn on this layer is what aborted the compositor.
-- Matches dunst ("notifications") and the old xfce4-notifyd ("notification").
hl.layer_rule({
    name    = "no-anim-notifications",
    match   = { namespace = "^(notifications?)$" },
    no_anim = true,
})
