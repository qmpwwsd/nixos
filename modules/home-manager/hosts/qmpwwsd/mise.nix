{ lib, ... }:

# mise: Node, Go and pnpm, per project. Shims instead of `mise activate`: Claude
# Code copies PATH once, which would freeze one version.
let
  shims = "$HOME/.local/share/mise/shims";
in
{
  programs = {
    mise = {
      enable = true;
      enableFishIntegration = false;
      enableZshIntegration = false;
      globalConfig = {
        tools = {
          node = "25.8.1";
          go = "1.26.1";
          pnpm = "10.32.1";
          "npm:knip" = "6.58.0";
        };
        settings.idiomatic_version_file_enable_tools = [
          "node"
          "python"
          "ruby"
        ];
      };
    };

    fish.shellInit = ''
      fish_add_path --global --path --move ${shims}
    '';
    # .zshenv, so scripts and Claude Code get them too
    zsh.envExtra = ''
      typeset -U path
      path=("${shims}" $path)
    '';

    # Neovim finds them whichever way it was started
    neovim.initLua = lib.mkAfter ''
      for _, dir in ipairs({ "~/.local/bin", "~/.local/share/mise/shims" }) do
        dir = vim.fn.expand(dir)
        if not (":" .. vim.env.PATH .. ":"):find(":" .. dir .. ":", 1, true) then
          vim.env.PATH = dir .. ":" .. vim.env.PATH
        end
      end
    '';
  };
}
