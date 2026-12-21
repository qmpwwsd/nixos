-- Neovim entry point. Plugins: lua/plugins/<area>/*.lua (lazy.nvim specs).
-- LSP server settings: after/lsp/<server>.lua. Servers/formatters come from Nix.
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
