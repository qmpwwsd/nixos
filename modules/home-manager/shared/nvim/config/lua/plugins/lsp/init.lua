-- Native LSP (vim.lsp.config/enable). nvim-lspconfig only supplies default
-- server configs; overrides live in after/lsp/<server>.lua. Servers are
-- installed by Nix; ones missing from PATH (e.g. on another machine) are skipped.
local servers = {
  "basedpyright",
  "bashls",
  "cssls",
  "emmet_language_server",
  "eslint",
  "gopls",
  "html",
  "jsonls",
  "lua_ls",
  "nil_ls",
  "rust_analyzer",
  "tailwindcss",
  "vtsls",
  "vue_ls",
  "yamlls",
}

local function installed(name)
  local cmd = (vim.lsp.config[name] or {}).cmd
  return type(cmd) == "function" or (type(cmd) == "table" and vim.fn.executable(cmd[1]) == 1)
end

local function on_attach(args)
  local client = vim.lsp.get_client_by_id(args.data.client_id)
  local buf = args.buf
  local function map(lhs, rhs, desc, mode)
    vim.keymap.set(mode or "n", lhs, rhs, { buffer = buf, silent = true, desc = desc })
  end

  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("gvd", function() vim.cmd.vsplit() vim.lsp.buf.definition() end, "Definition in vsplit")
  map("ghd", function() vim.cmd.split() vim.lsp.buf.definition() end, "Definition in split")
  map("gr", vim.lsp.buf.references, "References")
  map("gi", vim.lsp.buf.implementation, "Implementation")
  map("<leader>q", vim.diagnostic.setloclist, "Diagnostics to loclist")

  -- lspsaga UI
  map("gh", "<cmd>Lspsaga finder<CR>", "Finder (defs, refs, impls)")
  map("K", "<cmd>Lspsaga hover_doc<CR>", "Hover docs")
  map("<leader>ca", "<cmd>Lspsaga code_action<CR>", "Code action", { "n", "x" })
  map("<leader>rn", "<cmd>Lspsaga rename<CR>", "Rename symbol")
  map("[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", "Previous diagnostic")
  map("]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", "Next diagnostic")

  -- Glance peek windows
  map("<leader>gd", "<cmd>Glance definitions<CR>", "Peek definitions")
  map("<leader>gr", "<cmd>Glance references<CR>", "Peek references")

  if client and client:supports_method("textDocument/codeAction") then
    map("gs", function()
      vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" }, diagnostics = {} }, apply = true })
    end, "Organize imports")
  end

  if client and client:supports_method("textDocument/inlayHint") then
    vim.lsp.inlay_hint.enable(true, { bufnr = buf })
    map("<leader>ih", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
    end, "Toggle inlay hints")
  end
end

return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "saghen/blink.cmp" },
    config = function()
      vim.lsp.log.set_level(vim.log.levels.WARN)
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = on_attach,
      })
      vim.lsp.enable(vim.tbl_filter(installed, servers))
    end,
  },
  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    opts = {
      lightbulb = { enable = false },
      symbol_in_winbar = { enable = false },
    },
  },
  {
    "dnlhc/glance.nvim",
    cmd = "Glance",
    opts = function()
      local actions = require("glance").actions
      return {
        detached = function(winid)
          return vim.api.nvim_win_get_width(winid) < 100
        end,
        preview_win_opts = { wrap = false, number = true, cursorline = true },
        border = { enable = true, top_char = "―", bottom_char = "―" },
        mappings = { list = { ["<C-v>"] = actions.jump_vsplit, ["<C-x>"] = actions.jump_split } },
      }
    end,
  },
  {
    -- Stops LSP servers for buffers left unfocused for a while (frees RAM)
    "zeioth/garbage-day.nvim",
    event = "LspAttach",
    opts = {},
  },
}
