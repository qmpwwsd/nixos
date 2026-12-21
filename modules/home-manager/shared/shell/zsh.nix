{ lib, pkgs, ... }:

# zsh: kept alongside fish (`to-zsh`), fully declarative. Home Manager provides
# what antigen used to: completions, autosuggestions, syntax highlighting.
let
  plugin = name: src: file: { inherit name src file; };
in
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins"; # vi mode, as before

    shellAliases = import ./git-shortcuts.nix;

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreSpace = true; # a leading space keeps a command out of history
      ignoreAllDups = true;
      saveNoDups = true;
      findNoDups = true;
      expireDuplicatesFirst = true;
    };

    plugins = [
      # Tab completion menu through fzf, with previews
      (plugin "fzf-tab" "${pkgs.zsh-fzf-tab}/share/fzf-tab" "fzf-tab.plugin.zsh")
      # Interactive git: `ga`, `glo`, `gd` with fzf (forgit's own commands)
      (plugin "forgit" "${pkgs.zsh-forgit}/share/zsh/zsh-forgit" "forgit.plugin.zsh")
    ];

    completionInit = "autoload -Uz compinit && compinit -C";

    initContent = lib.mkMerge [
      (lib.mkOrder 1500 ''
        # fzf's hook (loaded after the plugins) takes Tab for its ** trigger;
        # give Tab back to fzf-tab
        bindkey -M viins '^I' fzf-tab-complete
      '')
      ''
        # Completion: case-insensitive, menu via fzf-tab with previews
        zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        zstyle ':completion:*' menu no
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --tree --color=always $realpath | head -200'
        zstyle ':fzf-tab:complete:(nvim|v|bat|cat):*' fzf-preview 'bat -n --color=always --line-range :200 $realpath'

        # Edit the command line in $EDITOR: Esc then v
        autoload -Uz edit-command-line && zle -N edit-command-line
        bindkey -M vicmd v edit-command-line
      ''
    ];
  };
}
