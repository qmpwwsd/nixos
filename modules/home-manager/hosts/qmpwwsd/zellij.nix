{
  config,
  lib,
  pkgs,
  ...
}:

# Zellij, the default terminal multiplexer: the keys and look of ./tmux.
# Ghostty's first window opens it. The first time it asks to allow two plugins:
# click the bar and press y; press Ctrl+h, then y.
let
  link =
    path:
    config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/hosts/qmpwwsd/zellij/config/${path}";

  # Opens the session "main"; a plain shell when it ends or can't start
  start = pkgs.writeShellScript "zellij-start" ''
    shell=''${SHELL:-/bin/sh}
    if [ -z "$ZELLIJ$TMUX" ]; then
      "$shell" -l -c 'zellij attach --create main'
    fi
    exec "$shell" -l
  '';
in
{
  xdg.configFile = {
    "zellij/config.kdl".source = link "config.kdl";
    "zellij/layouts".source = link "layouts";
    "zellij/themes".source = link "themes";

    "zellij/plugins/zjstatus.wasm".source = pkgs.fetchurl {
      url = "https://github.com/dj95/zjstatus/releases/download/v0.25.0/zjstatus.wasm";
      sha256 = "282ceab219e56e1908c9fac33907241fe6c3e1ef7d85faab3e5f438cef87b8fe";
    };
    "zellij/plugins/vim-zellij-navigator.wasm".source = pkgs.fetchurl {
      url = "https://github.com/hiasr/vim-zellij-navigator/releases/download/0.3.0/vim-zellij-navigator.wasm";
      sha256 = "77e5a2f62f7c1a698caf2574493d5d75587e0fd877cfba34c48caf731c24c58d";
    };
  };

  # mkForce like the rest of ./ghostty.nix, or it would be dropped
  programs.ghostty.settings = lib.mkForce { initial-command = "${start}"; };
}
