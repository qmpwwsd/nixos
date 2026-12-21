return {
  { "tpope/vim-sleuth", event = { "BufReadPre", "BufNewFile" } }, -- detect indent
  { "tpope/vim-surround", event = "VeryLazy", dependencies = { "tpope/vim-repeat" } },
  { "godlygeek/tabular", cmd = "Tabularize" },
  { "mbbill/undotree", keys = { { "<leader>ut", "<cmd>UndotreeToggle<CR>", desc = "Undo tree" } } },
  { "szw/vim-maximizer", keys = { { "<leader>s+", "<cmd>MaximizerToggle<CR>", desc = "Maximize split" } } },
  {
    "christoomey/vim-tmux-navigator", -- <C-h/j/k/l> across splits and tmux panes
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Window left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Window down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Window up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Window right" },
    },
  },
  {
    "mg979/vim-visual-multi",
    branch = "master",
    keys = { { "<C-n>", mode = { "n", "x" }, desc = "Multi-cursor: find under" } },
    init = function()
      vim.g.VM_maps = { ["Find Under"] = "<C-n>" }
    end,
  },
}
