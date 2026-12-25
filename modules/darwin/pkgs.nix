{
  pkgs,
  ...
}:

# Command-line tools: the same set as packages/Brewfile.core in
# github.com/qmpwwsd/dotfiles. fish, zsh, git, Neovim (with its language
# servers), Yazi and mise come from modules/home-manager.
{
  programs.zsh.enable = true;
  programs.fish.enable = true; # allowed as a login shell: chsh -s /run/current-system/sw/bin/fish

  environment.systemPackages = with pkgs; [
    # Shell
    chezmoi
    gum
    just

    # Files
    dust
    duf
    glow
    gomi
    ouch
    _7zz
    tealdeer

    # Data
    csvlens
    gawk
    jless
    jq
    miller
    yq-go

    # Media
    exiftool
    ffmpeg
    imagemagick
    mediainfo
    poppler-utils
    resvg
    yt-dlp

    # Git
    act
    actionlint
    ast-grep
    difftastic
    gh
    gitleaks
    mergiraf
    serie
    worktrunk
    zizmor

    # System and logs
    btop
    fastfetch
    hyperfine
    lnav
    procs
    ripgrep
    snitch
    tailspin
    tmux
    wireshark-cli
    zellij # the default; tmux is for nika

    # Network
    circumflex
    cloudflared
    curl
    ddgr
    hurl
    k6
    oha
    openssh
    pop
    posting
    transmission_4
    wget
    xh

    # Containers and infrastructure
    dive
    hcloud
    kamal
    lazydocker
    pulumi-bin # with the language plugins
    sofka
    terraform
    trivy

    # Databases
    iredis
    libpq
    pgcli

    # Secrets
    age
    gnupg
    sops

    # Languages (Node, Go and pnpm come from mise)
    bacon
    bun
    pipx
    rustup
    uv
    xcodegen

    # Claude Code
    rtk

    # Other
    typioca
  ];
}
