-- Waybar, awww, applets, polkit, hypridle and cliphist run as systemd user
-- services (see ../default.nix and ../main.nix); only apps are started here.
hl.on("hyprland.start", function()
  hl.exec_cmd("ghostty", { workspace = "1 silent" })
  hl.exec_cmd("firefox")          -- placed on 2 by a window rule
  hl.exec_cmd("telegram-desktop") -- placed on 5 by a window rule
end)
