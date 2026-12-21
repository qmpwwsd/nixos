{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    configType = "lua";

    # Hand-written Lua, loaded in name order from ~/.config/hypr/hyprland.lua.
    # Check changes with: Hyprland --verify-config -c ~/.config/hypr/hyprland.lua
    extraLuaFiles = {
      vars = {
        content = ./lua/vars.lua;
        autoLoad = false; # helper, required by the others
      };
      "10-monitors" = ./lua/10-monitors.lua;
      "20-env" = ./lua/20-env.lua;
      "30-look" = ./lua/30-look.lua;
      "40-input" = ./lua/40-input.lua;
      "50-binds" = ./lua/50-binds.lua;
      "60-rules" = ./lua/60-rules.lua;
      "70-autostart" = ./lua/70-autostart.lua;
    };
  };
}
