local v = require("vars")
local dsp = hl.dsp

local function key(mods, k)
  return mods == "" and k or (mods .. " + " .. k)
end
local function bind(mods, k, action, opts)
  hl.bind(key(mods, k), action, opts)
end

local M = v.mod

-- Apps and window actions
bind(M, "Escape", dsp.exec_cmd(v.shutdown))
bind(M, "Z", dsp.exec_cmd(v.terminal))
bind(M, "E", dsp.exec_cmd(v.fileManager))
bind(M, "SPACE", dsp.exec_cmd(v.menu))
bind(M, "Q", dsp.window.close())
bind(M, "M", dsp.exit())
bind(M, "G", dsp.window.float({ action = "toggle" }))
bind(M, "P", dsp.window.pseudo())       -- dwindle
bind(M, "V", dsp.layout("togglesplit")) -- dwindle
bind(M, "F", dsp.window.fullscreen())

-- Focus / swap / resize with Vim motions
local dirs = { H = "left", L = "right", K = "up", J = "down" }
local resize = { H = { -60, 0 }, L = { 60, 0 }, K = { 0, -60 }, J = { 0, 60 } }
for k, dir in pairs(dirs) do
  bind(M, k, dsp.focus({ direction = dir }))
  bind(M .. " + SHIFT", k, dsp.window.swap({ direction = dir }))
  bind(M .. " + CTRL", k, dsp.window.resize({ x = resize[k][1], y = resize[k][2], relative = true }))
end

-- Workspaces 1-10 on SUPER+[0-9], 11-20 with CTRL; add SHIFT to move the window
for i = 1, 10 do
  local k = tostring(i % 10)
  bind(M, k, dsp.focus({ workspace = i }))
  bind(M .. " + CTRL", k, dsp.focus({ workspace = i + 10 }))
  bind(M .. " + SHIFT", k, dsp.window.move({ workspace = i }))
  bind(M .. " + SHIFT + CTRL", k, dsp.window.move({ workspace = i + 10 }))
end

-- Scratchpad
bind(M, "S", dsp.workspace.toggle_special("magic"))
bind(M .. " + SHIFT", "S", dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces
bind(M, "mouse_down", dsp.focus({ workspace = "e+1" }))
bind(M, "mouse_up", dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with LMB/RMB drag
bind(M, "mouse:272", dsp.window.drag(), { mouse = true })
bind(M, "mouse:273", dsp.window.resize(), { mouse = true })

-- Waybar, screenshots, wallpaper, color picker
bind(M, "W", dsp.exec_cmd("pkill -SIGUSR1 waybar"))
bind(M, "Print", dsp.exec_cmd(v.screenshot))
bind(M .. " + SHIFT", "Print", dsp.exec_cmd("grimblast --notify save area"))
bind(M .. " + ALT", "Print", dsp.exec_cmd("grimblast --notify save active"))
bind(M .. " + SHIFT", "W", dsp.exec_cmd(v.wallpaper))
bind(M .. " + SHIFT", "C", dsp.exec_cmd(v.colorpicker))

-- Media keys (work on the lock screen; volume/brightness repeat while held)
local held = { locked = true, repeating = true }
bind("", "XF86AudioRaiseVolume", dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
bind("", "XF86AudioLowerVolume", dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
bind("", "XF86AudioMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), held)
bind("", "XF86AudioMicMute", dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), held)
bind("", "XF86MonBrightnessUp", dsp.exec_cmd("brightnessctl s 10%+"), held)
bind("", "XF86MonBrightnessDown", dsp.exec_cmd("brightnessctl s 10%-"), held)

local locked = { locked = true }
bind("", "XF86AudioNext", dsp.exec_cmd("playerctl next"), locked)
bind("", "XF86AudioPause", dsp.exec_cmd("playerctl play-pause"), locked)
bind("", "XF86AudioPlay", dsp.exec_cmd("playerctl play-pause"), locked)
bind("", "XF86AudioPrev", dsp.exec_cmd("playerctl previous"), locked)
