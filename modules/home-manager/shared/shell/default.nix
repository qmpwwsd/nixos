{
  config,
  lib,
  pkgs,
  ...
}:

# Shells: fish (default login shell, see modules/nixos/users.nix) and zsh.
# Everything both shells share lives here once: environment and PATH here,
# aliases in ./aliases.nix, tools in ./tools.nix, git shortcuts in ./git-shortcuts.nix.
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
  home = config.home.homeDirectory;
in
{
  imports = [
    ./tools.nix
    ./starship.nix # prompt
    ./aliases.nix
    ./zsh.nix
    ./fish.nix
  ];

  home.sessionVariables = {
    VISUAL = "nvim";
    EDITOR = "nvim";
    BAT_THEME = "tokyonight_night";
    XDG_SCREENSHOTS_DIR = "${home}/Pictures/Screenshots";
    AE_DEPLOYMENT_ENV = "debug";
  }
  // lib.optionalAttrs isDarwin { BUN_INSTALL = "${home}/.bun"; };

  home.sessionPath = lib.optionals isDarwin [
    "${home}/.bun/bin"
    "${home}/.flutter/bin"
    "/opt/homebrew/opt/ruby/bin"
  ];
}
