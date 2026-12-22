{
  pkgs,
  username,
  vars,
  ...
}:

{
  imports = [
    ./jankyborders.nix
    ./sketchybar.nix
  ];
}
