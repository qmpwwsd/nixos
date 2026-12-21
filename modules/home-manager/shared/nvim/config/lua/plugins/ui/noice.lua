return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    {
      "rcarriga/nvim-notify",
      opts = { stages = "fade_in_slide_out", background_colour = "#000000", timeout = 3000 },
      init = function()
        vim.notify = function(...)
          return require("notify")(...)
        end
      end,
    },
  },
  opts = {
    lsp = {
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
      },
    },
    routes = {
      { -- write/undo messages go to the mini view
        filter = {
          event = "msg_show",
          any = { { find = "%d+L, %d+B" }, { find = "; after #%d+" }, { find = "; before #%d+" } },
        },
        view = "mini",
      },
    },
    presets = { bottom_search = true, command_palette = true, long_message_to_split = true },
  },
  keys = {
    { "<leader>sn", "", desc = "+noice" },
    { "<S-Enter>", function() require("noice").redirect(vim.fn.getcmdline()) end, mode = "c", desc = "Redirect cmdline" },
    { "<leader>snl", function() require("noice").cmd("last") end, desc = "Last message" },
    { "<leader>snh", function() require("noice").cmd("history") end, desc = "Message history" },
    { "<leader>sna", function() require("noice").cmd("all") end, desc = "All messages" },
    { "<leader>snd", function() require("noice").cmd("dismiss") end, desc = "Dismiss all" },
    { "<leader>snt", function() require("noice").cmd("pick") end, desc = "Pick message" },
  },
}
