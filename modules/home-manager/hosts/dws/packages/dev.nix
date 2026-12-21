{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Toolchains (global baseline; prefer per-project devShells + direnv)
    asdf-vm
    cargo
    clang-tools
    gcc
    gnumake
    go
    lua
    nodejs
    pnpm


    # Git
    gama # GitHub Actions
    gitnr # .gitignore generator
    koji # commit helper
    lazygit
    meld
    semantic-release
    serie # commit graph

    # Containers and Kubernetes
    k9s
    kubectl-ktop
    lazydocker

    # Databases
    harlequin
    lazysql
    rainfrog
    redis # client tools; run the server as a service or in a devShell

    # HTTP, web and deploy
    heroku
    live-server
    npm-check-updates
    posting
    surge-cli

    # Misc
    csvlens
    grex # regex generator
    nap # snippets
    sshs # SSH host picker
    tailspin # log viewer
  ];
}
