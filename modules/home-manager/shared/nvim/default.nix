# Neovim. The Lua config in ./config is live-linked to ~/.config/nvim and
# managed by lazy.nvim; language servers, formatters and build tools come from
# Nix (on neovim's PATH only), so nothing is downloaded by Mason at runtime.
{ pkgs, ... }:

let
  # Python with only debugpy, for nvim-dap (config/lua/plugins/coding/debug.lua);
  # the debugged program still runs with the project's own interpreter.
  debugpy = pkgs.python3.withPackages (ps: [ ps.debugpy ]);
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    withRuby = false;
    withPython3 = false;
    sideloadInitLua = true;

    # Store paths the Lua config needs, exposed before init.lua runs.
    initLua = ''
      vim.g.vue_language_server_path = "${pkgs.vue-language-server}/lib/language-tools/packages/language-server"
      vim.g.debugpy_python = "${debugpy}/bin/python"
    '';

    extraPackages = with pkgs; [
      # Language servers (enabled in config/lua/plugins/lsp/init.lua)
      basedpyright
      bash-language-server
      emmet-language-server
      gopls
      lua-language-server
      nixd
      rust-analyzer
      tailwindcss-language-server
      vscode-langservers-extracted # html, cssls, jsonls, eslint
      vtsls
      vue-language-server
      yaml-language-server

      # Copilot (config/lua/plugins/ai/copilot.lua): the server copilot.lua
      # downloads is built for other distros and cannot start on NixOS.
      copilot-language-server

      # Linters (nvim-lint); bash-language-server runs shellcheck itself
      actionlint
      shellcheck
      statix

      # Debug adapters (nvim-dap): Go, JS/TS, Rust/C/C++
      delve
      lldb
      vscode-js-debug

      # Test runner for neotest-rust
      cargo-nextest

      # Formatters (conform.nvim)
      gofumpt
      nixfmt
      prettierd
      ruff
      rustfmt
      shfmt
      stylua

      # Building treesitter parsers and telescope-fzf-native
      gcc
      gnumake
      tree-sitter

      # Pickers and previews
      fd
      ripgrep
      lazygit
    ];
  };

  dotfiles.shared = [ "nvim" ];
}
