{ pkgs, ... }:

{
  # direnv was installed but never hooked into zsh; this adds the hook and
  # nix-direnv (cached `use flake`). zoxide, atuin and fzf stay plain packages
  # because .zshrc already runs their init.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
  };

  home.packages = with pkgs; [
    # Terminal and shell
    kitty # config linked from shared/kitty
    tmux # config linked from shared/tmux
    bat # config linked from shared/bat
    oh-my-posh
    zsh-forgit
    atuin
    fzf
    zoxide

    # Core CLI
    age # encryption
    dasel # data structure processor
    eget # GitHub release downloader
    eza
    fd
    gh
    glow # markdown preview
    gomi # safe rm
    hyperfine # benchmarking
    jless
    jq
    jql
    lychee # link checker
    navi # cheatsheets
    pay-respects # command correction
    restic # backups
    ripgrep
    rsync
    speedtest-cli
    sttr # text transforms
    tldr
    vhs # terminal recorder
    xh # HTTP client
    yq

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
