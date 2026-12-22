local v = require("vars")
local dsp = hl.dsp

-- bind(mods, key, action, desc, opts)
-- desc is "Category: what it does", shown by the Super+? help (rofi-keys).
-- A "|label" suffix replaces the key in the help, for one row standing in for
-- a family of binds; binds without desc are left out of the help.
local function bind(mods, k, action, desc, opts)
  opts = opts or {}
  opts.description = desc
  hl.bind(mods == "" and k or (mods .. " + " .. k), action, opts)
end

local M = v.mod
local MS = M .. " + SHIFT"
local MC = M .. " + CTRL"

-- Help
bind(MS, "slash", dsp.exec_cmd(v.keys), "Help: Show all shortcuts|Super + ?")

-- Desktop shell (Caelestia; in Waybar, notifications reopen the last one)
bind(M, "D", dsp.exec_cmd(v.dashboard), "Shell: Dashboard (Caelestia)")
bind(M, "N", dsp.exec_cmd(v.notifications), "Shell: Notifications")
bind(M .. " + ALT", "N", dsp.exec_cmd(v.notificationsClear), "Shell: Clear notifications")
bind(MC, "N", dsp.exec_cmd(v.dnd), "Shell: Do not disturb on / off")
bind(M, "W", dsp.exec_cmd(v.bar), "Shell: Show / hide the bar")
bind(MC, "W", dsp.exec_cmd("caelestia-accents toggle"), "Shell: Accents from wallpaper / Tokyo Night (Caelestia)")

-- Apps
bind(M, "SPACE", dsp.exec_cmd(v.menu), "Apps: Launcher (apps, run, windows, calc, emoji)")
bind(M, "Z", dsp.exec_cmd(v.terminal), "Apps: Terminal (ghostty)")
bind(M, "RETURN", dsp.exec_cmd(v.terminal), "Apps: Terminal (ghostty)")
bind(M, "B", dsp.exec_cmd(v.browser), "Apps: Browser (Zen)")
bind(M, "E", dsp.exec_cmd(v.fileManager), "Apps: File manager (yazi)")
bind(MS, "A", dsp.exec_cmd(v.mixer), "Apps: Audio mixer (pavucontrol)")
-- Main apps: jump to the window if open, otherwise start it
for _, app in ipairs(v.apps) do
  bind(M .. " + ALT", app.key, dsp.exec_cmd("focus-or-launch '" .. app.class .. "' " .. app.cmd),
    "Apps: " .. app.name .. " (focus or open)")
end
bind(M, "period", dsp.exec_cmd(v.emoji), "Apps: Emoji picker|Super + .")
bind(M, "equal", dsp.exec_cmd(v.calc), "Apps: Calculator|Super + =")

-- Windows
bind(M, "Q", dsp.window.close(), "Windows: Close")
bind(MS, "Q", dsp.window.kill(), "Windows: Force quit (click a window)")
bind(M, "F", dsp.window.fullscreen(), "Windows: Fullscreen")
bind(MS, "F", dsp.window.fullscreen({ mode = "maximized" }), "Windows: Maximise (keep bar and gaps)")
bind(M, "G", dsp.window.float({ action = "toggle" }), "Windows: Toggle floating")
bind(M, "C", dsp.window.center(), "Windows: Centre floating window")
bind(MS, "P", dsp.window.pin(), "Windows: Pin floating window to all workspaces")
bind(M, "P", dsp.window.pseudo(), "Windows: Pseudo-tile")
bind(M, "V", dsp.layout("togglesplit"), "Windows: Toggle split direction")
bind("ALT", "TAB", function()
  hl.dispatch(dsp.window.cycle_next())
  hl.dispatch(dsp.window.bring_to_top())
end, "Windows: Cycle windows on this workspace|Alt + Tab")
bind(M, "T", dsp.group.toggle(), "Windows: Tab group on / off")
bind(M .. " + ALT", "TAB", dsp.group.next(), "Windows: Next tab in group|Super + Alt + Tab")
bind(M, "mouse:272", dsp.window.drag(), "Windows: Move with mouse|Super + Left drag", { mouse = true })
bind(M, "mouse:273", dsp.window.resize(), "Windows: Resize with mouse|Super + Right drag", { mouse = true })

-- Focus / swap / resize with Vim motions (one help row per family)
local dirs = { H = "left", L = "right", K = "up", J = "down" }
local resize = { H = { -60, 0 }, L = { 60, 0 }, K = { 0, -60 }, J = { 0, 60 } }
for k, dir in pairs(dirs) do
  local first = k == "H"
  bind(M, k, dsp.focus({ direction = dir }), first and "Windows: Focus left/down/up/right|Super + H J K L" or nil)
  bind(MS, k, dsp.window.swap({ direction = dir }), first and "Windows: Swap with neighbour|Super + Shift + H J K L" or nil)
  bind(MC, k, dsp.window.resize({ x = resize[k][1], y = resize[k][2], relative = true }),
    first and "Windows: Resize|Super + Ctrl + H J K L" or nil)
end

-- Workspaces 1-10 on SUPER+[0-9], 11-20 with CTRL; add SHIFT to move the window
for i = 1, 10 do
  local k = tostring(i % 10)
  local first = i == 1
  bind(M, k, dsp.focus({ workspace = i }), first and "Workspaces: Go to 1–10|Super + 1…0" or nil)
  bind(MC, k, dsp.focus({ workspace = i + 10 }), first and "Workspaces: Go to 11–20|Super + Ctrl + 1…0" or nil)
  bind(MS, k, dsp.window.move({ workspace = i }), first and "Workspaces: Move window to 1–10|Super + Shift + 1…0" or nil)
  bind(MS .. " + CTRL", k, dsp.window.move({ workspace = i + 10 }),
    first and "Workspaces: Move window to 11–20|Super + Shift + Ctrl + 1…0" or nil)
end
bind(M, "mouse_down", dsp.focus({ workspace = "e+1" }), "Workspaces: Next / previous|Super + Scroll")
bind(M, "mouse_up", dsp.focus({ workspace = "e-1" }))
bind(M, "bracketright", dsp.focus({ workspace = "e+1" }), "Workspaces: Next / previous|Super + ] / [")
bind(M, "bracketleft", dsp.focus({ workspace = "e-1" }))
bind(M, "TAB", dsp.focus({ workspace = "previous" }), "Workspaces: Back to the last one|Super + Tab")
bind(M, "O", dsp.focus({ monitor = "+1" }), "Workspaces: Focus the other monitor")
bind(MS, "O", dsp.window.move({ monitor = "+1" }), "Workspaces: Move window to the other monitor")
bind(M, "S", dsp.workspace.toggle_special("magic"), "Workspaces: Toggle scratchpad")
bind(MS, "S", dsp.window.move({ workspace = "special:magic" }), "Workspaces: Move window to scratchpad")

-- Menus
bind(MS, "N", dsp.exec_cmd(v.wifi), "Menus: Wi-Fi")
bind(MS, "B", dsp.exec_cmd(v.bluetooth), "Menus: Bluetooth")
bind(MS, "V", dsp.exec_cmd(v.clipboard), "Menus: Clipboard history")
bind(MS, "W", dsp.exec_cmd(v.wallpaper), "Menus: Wallpaper")
bind(MS, "C", dsp.exec_cmd(v.colorpicker), "Menus: Color picker")

-- Screenshots: flameshot by default, grimblast for instant no-UI captures
bind("", "Print", dsp.exec_cmd("flameshot gui"), "Capture: Screenshot with editor (flameshot)")
bind("SHIFT", "Print", dsp.exec_cmd("grimblast --notify copysave output"), "Capture: Screenshot of this monitor")
bind(M, "Print", dsp.exec_cmd("grimblast --notify copysave area"), "Capture: Screenshot of an area (instant)")
bind(M .. " + ALT", "Print", dsp.exec_cmd("grimblast --notify copysave active"), "Capture: Screenshot of the window")
bind(M, "R", dsp.exec_cmd(v.record), "Capture: Record screen (press again to stop)")

-- Session
bind(M, "Escape", dsp.exec_cmd(v.power), "Session: Power menu")
bind(MS, "D", dsp.exec_cmd("desktop-shell toggle"), "Session: Switch desktop shell (Waybar / Caelestia)")
bind(M .. " + ALT", "L", dsp.exec_cmd(v.lock), "Session: Lock screen")
bind(MS, "M", dsp.exit(), "Session: Quit Hyprland")

-- Media keys (work on the lock screen; volume/brightness repeat while held)
local held = { locked = true, repeating = true }
bind("", "XF86AudioRaiseVolume", dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  "Media: Volume up / down|Volume keys", held)
bind("", "XF86AudioLowerVolume", dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), nil, held)
bind("", "XF86AudioMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), "Media: Mute|Mute key", held)
bind("", "XF86AudioMicMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  "Media: Mute microphone|Mic mute key", held)
bind("", "XF86MonBrightnessUp", dsp.exec_cmd("brightnessctl s 10%+"), "Media: Brightness up / down|Brightness keys", held)
bind("", "XF86MonBrightnessDown", dsp.exec_cmd("brightnessctl s 10%-"), nil, held)

local locked = { locked = true }
bind("", "XF86AudioPlay", dsp.exec_cmd("playerctl play-pause"), "Media: Play / pause|Play key", locked)
bind("", "XF86AudioPause", dsp.exec_cmd("playerctl play-pause"), nil, locked)
bind("", "XF86AudioNext", dsp.exec_cmd("playerctl next"), "Media: Next / previous track|Next / Prev keys", locked)
bind("", "XF86AudioPrev", dsp.exec_cmd("playerctl previous"), nil, locked)
