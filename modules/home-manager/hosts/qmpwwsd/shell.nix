{ config, lib, ... }:

{
  home = {
    sessionPath = [
      "$HOME/.local/bin"
      "$HOME/.cargo/bin"
      "$HOME/.docker/bin"
    ];
    # The configuration by name: the Mac's own name can be anything
    shellAliases.rnix = lib.mkForce "sudo darwin-rebuild switch --flake ${config.home.homeDirectory}/nixos#qmpwwsd";
  };

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    fish.interactiveShellInit = lib.mkAfter ''
      wt config shell init fish | source # worktrunk
    '';

    zsh.initContent = lib.mkMerge [
      (lib.mkOrder 1600 ''
        # Claude Code runs its commands through zsh and copies its aliases, so
        # these keep their normal behaviour here. fish has them.
        unalias rm cp mv mkdir cat
      '')
      (lib.mkOrder 1600 ''
        zstyle ':fzf-tab:*' use-fzf-default-opts yes
        zstyle ':fzf-tab:*' switch-group '<' '>'
        [[ -n $TMUX ]] && zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
        eval "$(command wt config shell init zsh)" # worktrunk
      '')
    ];
  };
}
