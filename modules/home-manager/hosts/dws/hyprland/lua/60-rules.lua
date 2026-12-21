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

-- App -> workspace (exact classes from `hyprctl clients`; (?i) ignores case)
local placement = {
  browser = { "^(firefox|zen-beta|google-chrome)$", "2" },
  chat = { "^(org\\.telegram\\.desktop|discord)$", "5" },
  notes = { "(?i)^(notion|obsidian)$", "6" },
  design = { "^figma-linux$", "7" },
  music = { "(?i)^spotify$", "8" },
}
for name, p in pairs(placement) do
  rule({ name = "ws-" .. name, match = { class = p[1] }, workspace = p[2] })
end
