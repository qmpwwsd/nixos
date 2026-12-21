local v = require("vars")

hl.env("RADV_PERFTEST", "llvm")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "34")
hl.env("HYPRCURSOR_SIZE", "40")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("NIXOS_OZONE_WL", "1") -- Electron apps on Wayland
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("XDG_SCREENSHOTS_DIR", v.home .. "/Pictures/Screenshots")
hl.env("GRIMSHOT_DIR", v.home .. "/Pictures/Screenshots")
