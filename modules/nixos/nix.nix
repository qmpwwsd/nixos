{ inputs, username, ... }:

{
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      trusted-users = [
        "root"
        "@wheel"
      ];
      # Own Cachix cache (public): CI pushes builds cache.nixos.org lacks, like
      # the Caelestia shell (.github/workflows/check.yml, job "cache")
      extra-substituters = [ "https://qmpwwsd.cachix.org" ];
      extra-trusted-public-keys = [
        "qmpwwsd.cachix.org-1:LO/J8Rlctot/2mfq5UEgDVn1IRHCVeKMVWOjv4lJeOc="
      ];
    };

    # Pin <nixpkgs> and the `nixpkgs` flake registry entry to this flake's input
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  };

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 3"; # last 3 generations, whatever their age
    };
    flake = "/home/${username}/nixos";
  };
}
