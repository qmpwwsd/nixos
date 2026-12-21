return {
  {
    "nvim-pack/nvim-spectre",
    cmd = "Spectre",
    keys = {
      { "<leader>ss", function() require("spectre").toggle() end, desc = "Search & replace (project)" },
      { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end, desc = "Search & replace word" },
      { "<leader>sf", function() require("spectre").open_file_search({ select_word = true }) end, desc = "Search & replace in file" },
    },
    opts = {},
  },
  {
    "cshuaimin/ssr.nvim",
    keys = {
      { "<M-f>", function() require("ssr").open() end, mode = { "n", "x" }, desc = "Structural search & replace" },
      { "<leader>sr", function() require("ssr").open() end, mode = { "n", "x" }, desc = "Structural search & replace" },
    },
    opts = {
      keymaps = { close = "q", next_match = "n", prev_match = "N", replace_confirm = "<cr>", replace_all = "<leader><cr>" },
    },
  },
  {
    "dyng/ctrlsf.vim",
    cmd = { "CtrlSF", "CtrlSFToggle" },
    keys = {
      {
        "<leader>F",
        function()
          local term = vim.fn.input("Find (default: word under cursor): ")
          vim.cmd.CtrlSF(term ~= "" and term or vim.fn.expand("<cword>"))
        end,
        desc = "Find in project (CtrlSF)",
      },
    },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics (Trouble)" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix (Trouble)" },
    },
  },
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = { { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODOs" } },
  },
}
