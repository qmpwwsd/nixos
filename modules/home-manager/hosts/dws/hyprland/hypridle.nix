let
  # Hyprland's config is Lua, so `hyprctl dispatch` takes a Lua expression.
  dpms = action: "hyprctl dispatch 'hl.dsp.dpms({ action = \"${action}\" })'";
in
{
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = dpms "on";
        ignore_dbus_inhibit = false;
      };

      # Ordered by timeout: lock -> screen off -> suspend
      listener = [
        {
          timeout = 1200;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 1260;
          on-timeout = dpms "off";
          on-resume = dpms "on";
        }
        {
          timeout = 1800;
          on-timeout = "systemctl suspend";
        }
      ];
    };
  };
}
