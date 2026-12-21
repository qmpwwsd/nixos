{
  pkgs,
  username,
  fullname,
  ...
}:

let
  # Login shell. Both are installed and configured (shared/shell), so switching
  # the default is this one line; inside a terminal use `to-zsh` / `to-fish`.
  loginShell = pkgs.fish;
in
{
  # System side of both shells: /etc/shells entries, vendor completions
  programs = {
    fish.enable = true;
    zsh.enable = true;
  };

  users.users.${username} = {
    description = fullname;
    isNormalUser = true;
    home = "/home/${username}";
    shell = loginShell;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video" # webcam (/dev/video*) and backlight
    ];
  };
}
