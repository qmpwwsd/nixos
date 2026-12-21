# Live-editable configs: ~/.config/<app> is a symlink into this repo checkout
# (not the Nix store), so edits apply without a rebuild.
#
#   dotfiles.shared = [ "bat" ];  # ~/.config/bat -> shared/bat/config
#   dotfiles.host   = [ "rofi" ]; # ~/.config/rofi -> hosts/<hostname>/rofi/config
{
  config,
  lib,
  hostname,
  ...
}:

let
  cfg = config.dotfiles;
  linkAll =
    dir: apps:
    lib.genAttrs apps (app: {
      source = config.lib.file.mkOutOfStoreSymlink "${cfg.root}/${dir}/${app}/config";
    });
in
{
  options.dotfiles = {
    root = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/nixos/modules/home-manager";
      description = "Absolute path of modules/home-manager in the repo checkout.";
    };
    shared = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Apps linked from shared/<app>/config.";
    };
    host = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Apps linked from hosts/<hostname>/<app>/config.";
    };
  };

  config.xdg.configFile = linkAll "shared" cfg.shared // linkAll "hosts/${hostname}" cfg.host;
}
