{ pkgs, ... }:

{
  # direnv with nix-direnv (cached `use flake`), hooked into fish and zsh.
  # The interactive shell tools (fzf, zoxide, atuin, eza, ...) live in shared/shell.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  home.packages = with pkgs; [
    # Terminal and shell
    kitty # config linked from shared/kitty
    tmux # config linked from shared/tmux
    # bat: shared/shell/tools.nix (config linked from shared/bat)

    # Core CLI
    age # encryption
    sops # edit encrypted secrets (secrets/, .sops.yaml)
    dasel # data structure processor
    eget # GitHub release downloader
    gh
    glow # markdown preview
    gomi # safe rm
    hyperfine # benchmarking
    jless
    jq
    jql
    lychee # link checker
    restic # backups
    ripgrep
    rsync
    speedtest-cli
    sttr # text transforms
    tldr
    vhs # terminal recorder
    xh # HTTP client
    yq

    # Nix (nh already brings nix-output-monitor for builds)
    nvd # diff two generations: nvd diff /run/booted-system /run/current-system
    nix-tree # browse a closure's dependencies
    nix-diff # why two derivations differ
    nixfmt # formatter (also `nix fmt` in this repo)
    statix # lints
    deadnix # unused code
    nixd # language server, used by neovim

    # Disk and processes
    dust # du as a tree
    duf # df as a table
    procs # ps with search and tree
    lsof # open files and ports

    # Scripts and CI
    shellcheck
    shfmt
    just # task runner
    actionlint # GitHub Actions workflows
    difftastic # structural diffs (difft), also in lazygit

    # Containers and APIs
    dive # inspect image layers
    trivy # vulnerability scanner
    grpcurl

    # Archives
    ouch
    unar
    unzip

    # Monitoring
    bandwhich
    btop
    fastfetch
    iotop
    scc # code counter
    powertop # used by the rofi battery menu
    wiper # disk usage

    # Misc TUIs
    circumflex # Hacker News
    cmatrix
    ddgr # DuckDuckGo
    gtt # translator
    gum
    hledger
    pik # process killer
    puffin # hledger dashboard
    terminaltexteffects
    ticker
    typioca
    wiki-tui
  ];
}
