# Neovim. The Lua config in ./config is live-linked to ~/.config/nvim and
# managed by lazy.nvim; language servers, formatters and build tools come from
# Nix (on neovim's PATH only), so nothing is downloaded by Mason at runtime.
{ pkgs, ... }:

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
    '';

    extraPackages = with pkgs; [
      # Language servers (enabled in config/lua/plugins/lsp/init.lua)
      basedpyright
      bash-language-server
      emmet-language-server
      gopls
      lua-language-server
      nil
      rust-analyzer
      tailwindcss-language-server
      vscode-langservers-extracted # html, cssls, jsonls, eslint
      vtsls
      vue-language-server
      yaml-language-server

      # Formatters (conform.nvim)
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
