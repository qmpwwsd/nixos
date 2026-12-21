-- Find an app's class with: hyprctl clients
local v = require("vars")
local rule = hl.window_rule

-- Ignore maximize requests from apps
rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix XWayland drag-and-drop ghost windows
rule({
  name = "fix-xwayland-drags",
  match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
  no_focus = true,
})

-- Floating utilities
rule({ name = "rofi", match = { class = "^(Rofi)$" }, float = true })
rule({
  name = "pavucontrol",
  match = { class = "^(org.pulseaudio.pavucontrol)$" },
  float = true,
  size = "730 400",
  move = "1100 70",
})
rule({
  name = "flameshot",
  match = { class = "^(flameshot)$" },
  no_anim = true,
  float = true,
  pin = true,
  -- One overlay over all screens: start at the layout's top-left output
  -- (the Dell sits above the laptop panel)
  monitor = v.screen2,
  move = "0 0",
})
rule({ name = "feh", match = { class = "^(feh)$" }, float = true, move = "0 0" })

-- App -> workspace
local placement = {
  firefox = "2",
  ["zen-beta"] = "2",
  ["google-chrome"] = "2",
  telegram = "5",
  discord = "5",
  notion = "6",
  obsidian = "6",
  spotify = "8",
}
for class, ws in pairs(placement) do
  rule({ name = "ws-" .. class, match = { class = class }, workspace = ws })
end
