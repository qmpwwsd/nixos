{ pkgs, ... }:

# Shell tools, configured once. Home Manager hooks each one into both fish and
# zsh (home.shell.enable*Integration defaults to true).
let
  # Directory -> tree, file -> syntax-highlighted head
  preview = "if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi";
  fdBase = "fd --hidden --strip-cwd-prefix --exclude .git";
in
{
  programs = {
    # Fuzzy finder: Ctrl+T files, Alt+C directories (Ctrl+R belongs to atuin)
    fzf = {
      enable = true;
      defaultCommand = fdBase;
      fileWidgetCommand = fdBase;
      fileWidgetOptions = [ "--preview '${preview}'" ];
      changeDirWidgetCommand = "${fdBase} --type=d";
      changeDirWidgetOptions = [ "--preview 'eza --tree --color=always {} | head -200'" ];
      historyWidget.command = ""; # atuin owns Ctrl+R
      defaultOptions = [
        "--highlight-line"
        "--info=inline-right"
        "--ansi"
        "--layout=reverse"
        "--border=none"
      ];
      # Tokyo Night
      colors = {
        "bg+" = "#283457";
        bg = "#16161e";
        border = "#27a1b9";
        fg = "#c0caf5";
        gutter = "#16161e";
        header = "#ff9e64";
        "hl+" = "#2ac3de";
        hl = "#2ac3de";
        info = "#545c7e";
        marker = "#ff007c";
        pointer = "#ff007c";
        prompt = "#2ac3de";
        query = "#c0caf5:regular";
        scrollbar = "#27a1b9";
        separator = "#ff9e64";
        spinner = "#ff007c";
      };
    };

    # Smarter cd: `z foo`, `zi` to pick interactively
    zoxide.enable = true;

    # Searchable, synced shell history on Ctrl+R and Up
    atuin.enable = true;

    # Prompt (Tokyo Night theme, shared by both shells)
    oh-my-posh = {
      enable = true;
      settings = builtins.fromTOML (builtins.readFile ./tokyonight.omp.toml);
    };

    # ls replacement; adds ls/ll/la/lt/lla aliases
    eza = {
      enable = true;
      icons = "always";
      git = true;
      extraOptions = [ "--group-directories-first" ];
    };

    # Interactive cheatsheets: Ctrl+G inserts a command
    navi.enable = true;

    # Fix the last command: `f`
    pay-respects.enable = true;

    # Keep the current shell inside `nix shell` / `nix develop`
    nix-your-shell.enable = true;
  };

  home.packages = with pkgs; [
    bat
    fd
  ];
}
