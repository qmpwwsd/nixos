hl.config({
  input = {
    kb_layout = "us,ru,ua",
    kb_options = "grp:ctrl_alt_toggle",
    follow_mouse = 1,
    sensitivity = 0, -- -1.0 - 1.0, 0 means no modification
    touchpad = { natural_scroll = false },
  },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })
