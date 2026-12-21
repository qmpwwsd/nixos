# User packages for dws, grouped by purpose.
# System-wide essentials live in modules/nixos/packages.nix.
{
  imports = [
    ./ai.nix
    ./apps.nix
    ./cli.nix
    ./dev.nix
    ./media.nix
    ./network.nix
  ];
}
