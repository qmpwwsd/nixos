{
  pkgs,
  username,
  fullname,
  ...
}:

{
  users.users.${username} = {
    description = fullname;
    isNormalUser = true;
    home = "/home/${username}";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video" # webcam (/dev/video*) and backlight
    ];
  };
}
