local v = require("vars")

hl.monitor({ output = v.screen1, mode = "1920x1080@60", position = "0x0", scale = 1 })
-- Dell S2725DSM 27" 1440p: 1440 / 1.25 = 1152 logical px, placed right above eDP-1
hl.monitor({ output = v.screen2, mode = "2560x1440@143.97", position = "0x-1152", scale = 1.25 })
-- Any other screen (projector, dock): preferred mode, placed automatically
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

for _, ws in ipairs({ "1", "2", "3" }) do
  hl.workspace_rule({ workspace = ws, monitor = v.screen2, default = true })
end
for _, ws in ipairs({ "5", "6", "8" }) do
  hl.workspace_rule({ workspace = ws, monitor = v.screen1, default = true })
end
