-- Shared values, imported by the other files with require("vars")
local home = os.getenv("HOME")

return {
  home = home,
  mod = "SUPER",

  screen1 = "eDP-1",    -- laptop panel
  screen2 = "HDMI-A-1", -- external 4K

  terminal = "ghostty",
  fileManager = "ghostty -e yazi",
  menu = "bash " .. home .. "/.config/rofi/scripts/rofi-launcher",
  shutdown = "bash " .. home .. "/.config/rofi/scripts/rofi-power",
  screenshot = "bash " .. home .. "/.config/grimblast/scripts/screenshot",
  wallpaper = "bash " .. home .. "/.config/rofi/scripts/rofi-wallpaper",
  colorpicker = "bash " .. home .. "/.config/scripts/pick-color",
}
