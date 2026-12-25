{
  description = "qmpwwsd NixOS flake";

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-unstable";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew = {
      url = "github:zhaofengli-wip/nix-homebrew";
    };
    homebrew-bundle = {
      url = "github:homebrew/homebrew-bundle";
      flake = false;
    };
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
    # Manages configs links things into your home directory
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Desktop shell (Quickshell), selectable per host: hosts/dws/desktop-shell.nix
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
      # Its own server no longer has it
      inputs.quickshell.url = "github:quickshell-mirror/quickshell";
    };
    # Encrypted secrets in the repo (secrets/, keys in .sops.yaml)
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      nix-homebrew,
      homebrew-bundle,
      homebrew-core,
      homebrew-cask,
      home-manager,
      ...
    }@inputs:
    let
      inherit (self) outputs;

      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      # Arguments every NixOS/darwin and home-manager module can take.
      mkSpecialArgs = host: { inherit inputs outputs; } // host;

      # home-manager as a system module: same nixpkgs, user packages in the
      # user profile, the user's config from modules/home-manager.
      homeManager = specialArgs: {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "hm-backup";
          extraSpecialArgs = specialArgs;
          users.${specialArgs.username} = import ./modules/home-manager;
        };
      };

      createNixOS =
        host:
        let
          specialArgs = mkSpecialArgs host;
        in
        nixpkgs.lib.nixosSystem {
          inherit (host) system;
          inherit specialArgs;
          modules = [
            ./modules/nixos
            ./hosts/${host.hostname}
            home-manager.nixosModules.home-manager
            (homeManager specialArgs)
          ];
        };

      createDarwin =
        host:
        let
          specialArgs = mkSpecialArgs host;
        in
        nix-darwin.lib.darwinSystem {
          inherit specialArgs;
          modules = (builtins.attrValues (import ./modules/darwin)) ++ [
            ./hosts/${host.hostname}
            home-manager.darwinModules.home-manager
            (homeManager specialArgs)
            nix-homebrew.darwinModules.nix-homebrew
            {
              nix-homebrew = {
                enable = true;
                user = host.username;
                enableRosetta = true;
                autoMigrate = true;
                mutableTaps = true; # nika and sqlmux come from other taps
                taps = {
                  "homebrew/homebrew-core" = homebrew-core;
                  "homebrew/homebrew-cask" = homebrew-cask;
                  "homebrew/homebrew-bundle" = homebrew-bundle;
                };
              };
            }
          ];
        };

      email = "dreamwinamounts.dev@gmail.com";
    in
    {
      # `nix fmt` formats the whole repo
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);

      # `nix flake check` (CI and the pre-commit hook run the same): formatting,
      # statix lints (statix.toml) and unused code (deadnix; unused module
      # arguments like `pkgs` are fine).
      checks = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          lint =
            pkgs.runCommand "lint"
              {
                nativeBuildInputs = with pkgs; [
                  nixfmt
                  statix
                  deadnix
                  findutils
                ];
              }
              ''
                cd ${self}
                find . -name '*.nix' -not -path './.direnv/*' -print0 | xargs -0 nixfmt --check
                statix check .
                deadnix --no-lambda-pattern-names --fail .
                touch $out
              '';
        }
      );

      nixosConfigurations.dws = createNixOS {
        system = "x86_64-linux";
        hostname = "dws";
        username = "gca";
        fullname = "qmpwwsd";
        inherit email;
      };

      darwinConfigurations.qmpwwsd = createDarwin {
        system = "aarch64-darwin";
        hostname = "qmpwwsd";
        username = "qmpwwsd";
        fullname = "qmpwwsd";
        inherit email;
      };
    };
}
