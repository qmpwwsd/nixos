{ username, ... }:

{
  imports = [
    ./services
  ];

  nix = {
    settings = {
      experimental-features = "nix-command flakes";
    };
  };

  nixpkgs = {
    config = {
      # Allow to install unfree apps as like Obsidian
      allowUnfree = true;
    };
    hostPlatform = "aarch64-darwin";
  };

  # Touch ID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  # The user that owns per-user settings (dock, finder, homebrew)
  system.primaryUser = username;

  users.users.${username}.home = "/Users/${username}";
}
