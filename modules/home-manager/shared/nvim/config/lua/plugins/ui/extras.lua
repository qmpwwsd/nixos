return {
  { "nvim-tree/nvim-web-devicons" },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = { icons = { mappings = vim.g.have_nerd_font } },
  },
  {
    -- Input prompts (replaces the archived dressing.nvim), indent guides,
    -- and fast paths for huge files.
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      input = { enabled = true },
      indent = { enabled = true, animate = { enabled = false } },
    },
  },
  {
    "NvChad/nvim-colorizer.lua",
    ft = { "lua", "html", "vue", "javascript", "typescript", "javascriptreact", "typescriptreact", "svelte", "css", "scss" },
    opts = {
      filetypes = { "lua", "html", "vue", "javascript", "typescript", "javascriptreact", "typescriptreact", "svelte", "css", "scss" },
      user_default_options = { RRGGBBAA = true, tailwind = true },
    },
  },
}
