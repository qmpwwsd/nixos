{ lib, ... }:

# Top bar: floating "islands" in the Tokyo Night palette shared with rofi.
# Clicks open the matching rofi menu, right-click the full settings app,
# scroll adjusts values. Icon glyphs are Nerd Font (JetBrainsMono Nerd Font).
let
  rofi = name: "$HOME/.config/rofi/scripts/rofi-${name}";
  monitoring = "bash $HOME/.config/scripts/monitoring";
  p = import ../theme/tokyo-night.nix;
in
{
  programs.waybar = {
    enable = true; # started by desktop-shell.nix, not at login directly
    # Palette (@define-color) generated from theme/tokyo-night.nix, then the rules
    style = (import ../theme/formats.nix { inherit lib; }).css + builtins.readFile ./style.css;
    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 36;
      margin-top = 6;
      margin-left = 8;
      margin-right = 8;
      spacing = 6;

      modules-left = [
        "custom/launcher"
        "hyprland/workspaces"
        "hyprland/window"
      ];
      modules-center = [
        "clock"
        "custom/recording"
      ];
      modules-right = [
        "tray"
        "group/media"
        "group/connectivity"
        "group/system"
        "group/session"
      ];

      "group/media" = {
        orientation = "horizontal";
        modules = [
          "custom/playerctl"
          "wireplumber"
          "backlight"
        ];
      };
      "group/connectivity" = {
        orientation = "horizontal";
        modules = [
          "network"
          "bluetooth"
        ];
      };
      "group/system" = {
        orientation = "horizontal";
        modules = [
          "cpu"
          "memory"
          "temperature"
        ];
      };
      "group/session" = {
        orientation = "horizontal";
        modules = [
          "hyprland/language"
          "custom/notifications"
          "idle_inhibitor"
          "battery"
          "custom/power"
        ];
      };

      "custom/launcher" = {
        format = "";
        tooltip-format = "Apps  (Super+Space)\nRight-click: wallpaper";
        on-click = rofi "launcher";
        on-click-right = rofi "wallpaper";
      };

      "hyprland/workspaces" = {
        format = "{name}";
        on-click = "activate";
        on-scroll-up = "hyprctl dispatch 'hl.dsp.focus({ workspace = \"e-1\" })'";
        on-scroll-down = "hyprctl dispatch 'hl.dsp.focus({ workspace = \"e+1\" })'";
        show-special = true;
        special-visible-only = true;
        all-outputs = false;
      };

      "hyprland/window" = {
        format = "{title}";
        max-length = 48;
        icon = true;
        icon-size = 16;
        separate-outputs = true;
        rewrite = {
          "(.*) — Mozilla Firefox" = "$1";
          "(.*) - Google Chrome" = "$1";
        };
      };

      clock = {
        format = "󰅐  {:%H:%M}";
        format-alt = "󰸗  {:%A, %d %B}";
        tooltip-format = "<tt>{calendar}</tt>";
        calendar = {
          mode = "month";
          weeks-pos = "right";
          on-scroll = 1;
          format = {
            months = "<span color='${p.blue}'><b>{}</b></span>";
            days = "<span color='${p.text}'>{}</span>";
            weeks = "<span color='${p.muted}'>W{}</span>";
            weekdays = "<span color='${p.yellow}'><b>{}</b></span>";
            today = "<span color='${p.base}' background='${p.cyan}'><b>{}</b></span>";
          };
        };
        actions = {
          on-click-right = "mode";
          on-scroll-up = "shift_up";
          on-scroll-down = "shift_down";
        };
      };

      # Shown only while rofi-record is running; click stops it
      "custom/recording" = {
        exec = ''pgrep -x wf-recorder >/dev/null && echo '{"text":"󰑋  REC","class":"active","tooltip":"Recording — click or Super+R to stop"}' || echo '{}' '';
        return-type = "json";
        interval = 5;
        signal = 8;
        on-click = rofi "record";
      };

      tray = {
        icon-size = 16;
        spacing = 8;
      };

      "custom/playerctl" = {
        exec = ''playerctl -F metadata -f '{"text":"{{markup_escape(trunc(title,24))}}","tooltip":"{{markup_escape(artist)}} — {{markup_escape(title)}}","class":"{{lc(status)}}"}' 2>/dev/null'';
        return-type = "json";
        format = "󰎇  {}";
        max-length = 32;
        on-click = "playerctl play-pause";
        on-scroll-up = "playerctl next";
        on-scroll-down = "playerctl previous";
      };

      wireplumber = {
        format = "{icon}  {volume}%";
        format-muted = "󰖁  muted";
        format-icons = [
          "󰕿"
          "󰖀"
          "󰕾"
        ];
        max-volume = 100;
        scroll-step = 5;
        tooltip-format = "{node_name}\nClick: mixer · Right-click: mute";
        on-click = "pavucontrol";
        on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };

      backlight = {
        format = "{icon}  {percent}%";
        format-icons = [
          "󰃝"
          "󰃞"
          "󰃟"
          "󰃠"
        ];
        tooltip-format = "Brightness {percent}% · scroll to adjust";
        on-scroll-up = "brightnessctl s 5%+";
        on-scroll-down = "brightnessctl s 5%-";
      };

      network = {
        interval = 5;
        format-wifi = "{icon}  {essid}";
        format-ethernet = "󰈀  Wired";
        format-linked = "󰈀  No IP";
        format-disconnected = "󰖪  Offline";
        format-disabled = "󰖪  Off";
        format-icons = [
          "󰤟"
          "󰤢"
          "󰤥"
          "󰤨"
        ];
        max-length = 24;
        tooltip-format-wifi = "{essid} · {signalStrength}% · {frequency} GHz\n{ipaddr}/{cidr} via {gwaddr}\n󰁅 {bandwidthDownBytes}  󰁝 {bandwidthUpBytes}";
        tooltip-format-ethernet = "{ifname} · {ipaddr}/{cidr}\n󰁅 {bandwidthDownBytes}  󰁝 {bandwidthUpBytes}";
        tooltip-format-disconnected = "Click to connect";
        on-click = rofi "wifi";
        on-click-right = "nm-connection-editor";
      };

      bluetooth = {
        format = "󰂯";
        format-off = "󰂲";
        format-disabled = "󰂲";
        format-connected = "󰂱  {device_alias}";
        format-connected-battery = "󰂱  {device_alias} {device_battery_percentage}%";
        max-length = 20;
        tooltip-format = "Bluetooth {status} · {controller_alias}";
        tooltip-format-connected = "{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_alias}";
        tooltip-format-enumerate-connected-battery = "{device_alias} · {device_battery_percentage}%";
        on-click = rofi "bluetooth";
        on-click-right = "blueman-manager";
      };

      cpu = {
        interval = 3;
        format = "󰘚  {usage}%";
        states = {
          warning = 70;
          critical = 90;
        };
        on-click = monitoring;
      };

      memory = {
        interval = 5;
        format = "󰍛  {percentage}%";
        tooltip-format = "RAM {used:0.1f} / {total:0.1f} GiB\nSwap {swapUsed:0.1f} / {swapTotal:0.1f} GiB";
        states = {
          warning = 75;
          critical = 90;
        };
        on-click = monitoring;
      };

      temperature = {
        # CPU (k10temp) by stable PCI path; hwmonN numbering changes between boots
        hwmon-path-abs = "/sys/devices/pci0000:00/0000:00:18.3/hwmon";
        input-filename = "temp1_input";
        critical-threshold = 85;
        interval = 5;
        format = "󰔏  {temperatureC}°";
        tooltip-format = "CPU {temperatureC}°C";
        on-click = monitoring;
      };

      "hyprland/language" = {
        format = "󰥻  {short}";
        tooltip-format = "{long} · click to switch";
        on-click = "hyprctl switchxkblayout all next";
      };

      # Do-not-disturb (dunst): click toggles, right-click reopens the last notification
      "custom/notifications" = {
        exec = ''dunstctl is-paused | grep -q true && echo '{"text":"󰪑","class":"paused","tooltip":"Do not disturb · '"$(dunstctl count waiting)"' waiting"}' || echo '{"text":"󰂜","tooltip":"Notifications on · right-click: last one"}' '';
        return-type = "json";
        interval = 10;
        signal = 9;
        on-click = "dunstctl set-paused toggle; pkill -RTMIN+9 waybar";
        on-click-right = "dunstctl history-pop";
      };

      idle_inhibitor = {
        format = "{icon}";
        format-icons = {
          activated = "󰅶";
          deactivated = "󰛊";
        };
        tooltip-format-activated = "Staying awake (idle lock off)";
        tooltip-format-deactivated = "Idle lock on · click to stay awake";
      };

      battery = {
        interval = 30;
        states = {
          warning = 30;
          critical = 15;
        };
        format = "{icon}  {capacity}%";
        format-charging = "󰂄  {capacity}%";
        format-plugged = "󰚥  {capacity}%";
        format-full = "󰚥  Full";
        format-icons = [
          "󰁺"
          "󰁼"
          "󰁾"
          "󰂀"
          "󰁹"
        ];
        tooltip-format = "{timeTo} · {power:0.1f} W";
        on-click = rofi "battery";
      };

      "custom/power" = {
        format = "󰐥";
        tooltip-format = "Session  (Super+Esc)\nRight-click: lock";
        on-click = rofi "power";
        on-click-right = "loginctl lock-session";
      };
    };
  };
}
