-- Shared values, imported by the other files with require("vars")
local home = os.getenv("HOME")
local function rofi(name)
  return home .. "/.config/rofi/scripts/rofi-" .. name
end

return {
  home = home,
  mod = "SUPER",

  screen1 = "eDP-1",    -- laptop panel
  screen2 = "HDMI-A-1", -- external Dell 1440p

  terminal = "ghostty",
  fileManager = "ghostty -e yazi",
  -- rofi menus (rofi/config/scripts)
  menu = rofi("launcher"),
  power = rofi("power"),
  wifi = rofi("wifi"),
  bluetooth = rofi("bluetooth"),
  clipboard = rofi("clipboard"),
  record = rofi("record"),
  wallpaper = rofi("wallpaper"),
  keys = rofi("keys"),
  colorpicker = "bash " .. home .. "/.config/scripts/pick-color",
}
