-- Border colours from the desktop palette (theme/tokyo-night.nix, generated
-- to ~/.config/hypr/palette.lua as hex without "#").
local p = require("palette")

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 5,
    border_size = 2,
    col = {
      active_border = { colors = { "rgba(" .. p.accent .. "ee)", "rgba(" .. p.accent2 .. "ee)" }, angle = 45 },
      inactive_border = "rgba(" .. p.inactive .. "aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    blur = { enabled = true, size = 3, passes = 1, vibrancy = 0.1696 },
  },
  animations = { enabled = true },
  dwindle = { preserve_split = true },
  master = { new_status = "master" },
  misc = {
    force_default_wallpaper = -1,
    disable_hyprland_logo = false,
  },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })

local animations = {
  -- leaf,           speed, curve,          style
  { "global",        10,    "default" },
  { "border",        5.39,  "easeOutQuint" },
  { "windows",       4.79,  "easeOutQuint" },
  { "windowsIn",     4.1,   "easeOutQuint", "popin 87%" },
  { "windowsOut",    1.49,  "linear",       "popin 87%" },
  { "fadeIn",        1.73,  "almostLinear" },
  { "fadeOut",       1.46,  "almostLinear" },
  { "fade",          3.03,  "quick" },
  { "layers",        3.81,  "easeOutQuint" },
  { "layersIn",      4,     "easeOutQuint", "fade" },
  { "layersOut",     1.5,   "linear",       "fade" },
  { "fadeLayersIn",  1.79,  "almostLinear" },
  { "fadeLayersOut", 1.39,  "almostLinear" },
  { "workspaces",    1.94,  "almostLinear", "fade" },
  { "workspacesIn",  1.21,  "almostLinear", "fade" },
  { "workspacesOut", 1.94,  "almostLinear", "fade" },
}
for _, a in ipairs(animations) do
  hl.animation({ leaf = a[1], enabled = true, speed = a[2], bezier = a[3], style = a[4] })
end
