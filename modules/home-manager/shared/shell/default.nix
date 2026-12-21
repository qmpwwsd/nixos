{
  config,
  lib,
  pkgs,
  ...
}:

# Shells: fish (default login shell, see modules/nixos/users.nix) and zsh.
# Everything both shells share lives here once: environment, PATH, aliases,
# the tool integrations in ./tools.nix; git shortcuts are in ./git-shortcuts.nix.
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
  home = config.home.homeDirectory;
in
{
  imports = [
    ./tools.nix
    ./zsh.nix
    ./fish.nix
  ];

  home.sessionVariables = {
    VISUAL = "nvim";
    EDITOR = "nvim";
    BAT_THEME = "tokyonight_night";
    XDG_SCREENSHOTS_DIR = "${home}/Pictures/Screenshots";
    AE_DEPLOYMENT_ENV = "debug";
    # asdf: config is linked by Home Manager, data (installs, shims) stays outside the repo
    ASDF_CONFIG_FILE = "${home}/.config/asdf/.asdfrc";
    ASDF_DATA_DIR = "${home}/.local/share/asdf";
  }
  // lib.optionalAttrs isDarwin { BUN_INSTALL = "${home}/.bun"; };

  home.sessionPath = [
    "${home}/.local/share/asdf/shims"
  ]
  ++ lib.optionals isDarwin [
    "${home}/.bun/bin"
    "${home}/.flutter/bin"
    "/opt/homebrew/opt/ruby/bin"
  ];

  # Plain aliases, identical in both shells
  home.shellAliases = {
    v = "nvim";
    y = "yazi";
    gst = "lazygit";
    p = "posting";
    pf = "puffin";
    d = "ddgr";
    jl = "jless";
    rm = "gomi"; # trash instead of delete
    visudo = "sudo -E visudo";

    # This repo
    cdnix = "cd ~/nixos";
    cnix = "nvim ~/nixos";
    cn = "nvim ~/.config/nvim";
    cz = "nvim ~/nixos/modules/home-manager/shared/shell"; # shell config (fish + zsh)
    rnix = if isDarwin then "sudo darwin-rebuild switch --flake ~/nixos" else "nh os switch ~/nixos";

    # Switch the current terminal to the other shell (the login shell is set in users.nix)
    to-fish = "exec fish";
    to-zsh = "exec zsh";
  };
}
