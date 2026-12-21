-- Shared values, imported by the other files with require("vars")
local home = os.getenv("HOME")
-- The running desktop shell's panel: Caelestia drawer or rofi menu (desktop-shell.nix)
local function menu(name)
  return "shell-menu " .. name
end

return {
  home = home,
  mod = "SUPER",

  screen1 = "eDP-1",    -- laptop panel
  screen2 = "HDMI-A-1", -- external Dell 1440p

  terminal = "ghostty",
  fileManager = "ghostty -e yazi",
  -- Menus (Caelestia drawers or rofi/config/scripts)
  menu = menu("launcher"),
  power = menu("power"),
  wifi = menu("wifi"),
  bluetooth = menu("bluetooth"),
  clipboard = menu("clipboard"),
  record = menu("record"),
  wallpaper = menu("wallpaper"),
  keys = menu("keys"),
  dashboard = menu("dashboard"),
  notifications = menu("notifications"),
  notificationsClear = menu("notifications-clear"),
  dnd = menu("dnd"),
  bar = menu("bar"),
  -- rofi launcher opened on one tab
  emoji = home .. "/.config/rofi/scripts/rofi-launcher emoji",
  calc = home .. "/.config/rofi/scripts/rofi-launcher calc",

  browser = "zen-beta",
  mixer = "pavucontrol",
  lock = "loginctl lock-session", -- hypridle runs hyprlock
  colorpicker = "bash " .. home .. "/.config/scripts/pick-color",
}
