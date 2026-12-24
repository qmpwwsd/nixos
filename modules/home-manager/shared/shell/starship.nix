{ lib, ... }:

let
  # Nerd Font icon from its code (JSON escape), followed by a space. Written as
  # codes because the characters themselves get lost in editors and copies.
  icon = code: builtins.fromJSON ''"${code} "'';
in
# Prompt for fish and zsh: Starship in Tokyo Night (same layout as the old
# oh-my-posh theme). Line 1: user@host, folder, git, languages; right side:
# command duration and time. Line 2: ▶, red after a failed command.
{
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false; # no blank line before each prompt
      format = lib.concatStrings [
        "[➜ ](blue)"
        "$username$hostname"
        "$directory"
        "$git_branch$git_state$git_status"
        "$nix_shell$direnv"
        "$nodejs$python$rust$golang$bun"
        "$fill"
        "$cmd_duration$time"
        "$line_break"
        "$character"
      ];

      palette = "tokyonight";
      palettes.tokyonight = {
        blue = "#7aa2f7";
        cyan = "#7dcfff";
        green = "#9ece6a";
        teal = "#73daca";
        magenta = "#bb9af7";
        red = "#f7768e";
        yellow = "#e0af68";
        muted = "#565f89";
        subtle = "#a9b1d6";
      };

      fill.symbol = " ";

      username = {
        show_always = true;
        format = "[$user]($style)";
        style_user = "yellow";
        style_root = "bold red";
      };
      hostname = {
        ssh_only = false;
        format = "[@$hostname ]($style)";
        style = "yellow";
      };
      directory = {
        format = "[$path]($style)[$read_only]($read_only_style) ";
        style = "bold magenta";
        read_only = " 󰌾";
        truncation_length = 3;
        truncation_symbol = "…/";
      };

      git_branch = {
        format = "[$symbol$branch]($style)";
        symbol = icon "\\uf418";
        style = "cyan";
      };
      git_state.style = "yellow";
      git_status = {
        format = "[( $all_status$ahead_behind)]($style) ";
        style = "red";
        ahead = "⇡$count";
        behind = "⇣$count";
        diverged = "⇕⇡$ahead_count⇣$behind_count";
        modified = "!$count";
        staged = "+$count";
        untracked = "?$count";
        deleted = "✘$count";
        stashed = "≡";
      };

      nix_shell = {
        format = "[$symbol$name]($style) ";
        symbol = icon "\\uf313";
        style = "blue";
      };
      direnv = {
        disabled = false;
        format = "[$loaded]($style) ";
        loaded_msg = "󱁿";
        unloaded_msg = "";
        style = "muted";
      };
      nodejs = {
        format = "[$symbol$version]($style) ";
        symbol = icon "\\ue718";
        style = "green";
      };
      python = {
        format = "[$symbol$version( \\($virtualenv\\))]($style) ";
        symbol = icon "\\ue235";
        style = "yellow";
      };
      rust = {
        format = "[$symbol$version]($style) ";
        symbol = icon "\\udb85\\ude17";
        style = "red";
      };
      golang = {
        format = "[$symbol$version]($style) ";
        symbol = icon "\\ue627";
        style = "cyan";
      };
      bun = {
        format = "[$symbol$version]($style) ";
        symbol = icon "\\ue76f";
        style = "subtle";
      };

      cmd_duration = {
        min_time = 2000;
        format = "[ $duration]($style) ";
        style = "yellow";
      };
      time = {
        disabled = false;
        format = "[$time]($style)";
        time_format = "%H:%M";
        style = "subtle";
      };
      character = {
        success_symbol = "[▶](green)";
        error_symbol = "[▶](red)";
        vimcmd_symbol = "[◀](teal)"; # vi normal mode (fish and zsh use vi keys)
      };
    };
  };
}
