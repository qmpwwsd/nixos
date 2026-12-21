-- Plugin setup (plugins themselves come from Nix, see default.nix)
require("full-border"):setup()
require("git"):setup()
require("bookmarks"):setup({ persist = "all", desc_format = "parent" })
require("relative-motions"):setup({ show_numbers = "relative", show_motion = true })
require("recycle-bin"):setup()
-- gvfs is Linux-only; skip it quietly where it is not installed
pcall(function() require("gvfs"):setup() end)

-- Keep zoxide's database in sync with directories visited in yazi
require("zoxide"):setup({ update_db = true })

-- Status bar: show the hovered file's modification time and owner
Status:children_add(function()
	local h = cx.active.current.hovered
	if not h or not h.cha.mtime then
		return ""
	end
	return ui.Line({ ui.Span(os.date("%Y-%m-%d %H:%M ", h.cha.mtime // 1)):fg("blue") })
end, 500, Status.RIGHT)
