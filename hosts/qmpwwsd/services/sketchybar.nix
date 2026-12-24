{
  pkgs,
  ...
}:

{
  services = {
    sketchybar = {
      enable = false; # not used at the moment
      package = pkgs.sketchybar;
      extraPackages = [ pkgs.jq ];
    };
  };
}
