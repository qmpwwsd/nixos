# Core NixOS modules, imported by every NixOS host.
# Optional profiles (e.g. ./desktop) are imported by the hosts that want them.
{
  imports = [
    ./locale.nix
    ./networking.nix
    ./nix.nix
    ./packages.nix
    ./ssh.nix
    ./users.nix
  ];
}
