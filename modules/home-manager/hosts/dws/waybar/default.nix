{ ... }:

{
  programs.waybar = {
    enable = true;
    style = ./style.css;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 34;
        margin-top = 5;
        margin-left = 5;
        margin-right = 5;
        margin-bottom = 0;
        spacing = 1;
        modules-left = [
          "battery"
          "hyprland/language"
          "hyprland/workspaces"
          "tray"
        ];
        modules-center = [ "hyprland/window" ];
        modules-right = [
          "group/music"
          "backlight"
          "cpu"
          "memory"
          "temperature"
          "network"
          "bluetooth"
          "idle_inhibitor"
          "clock"
          "custom/power"
        ];

        "hyprland/language" = {
          format = "{short}";
          on-click = "hyprctl switchxkblayout all next";
        };

        "bluetooth" = {
          format = "󰂯";
          format-off = "󰂲";
          format-connected = "󰂱 {num_connections}";
          tooltip-format-connected = "{device_enumerate}";
          on-click = "bash $HOME/.config/rofi/scripts/rofi-bluetooth";
          on-click-right = "blueman-manager";
        };

        "hyprland/workspaces" = {
          "on-click" = "activate";
          disable-scroll = true;
          show-special = true;
          special-visible-only = true;
          all-outputs = false;
          format = "{icon}";
          format-icons = {
            "1" = "";
            "2" = "󰈹";
            "3" = "";
            "4" = "";
            "5" = "";
            "6" = "";
            "7" = "";
            "8" = "";
            "9" = "";
            "magic" = "";
          };

          persistent-workspaces = {
            "*" = 9;
          };
        };


        "group/music" = {
          "orientation" = "horizontal";
          "modules" = [
            "wireplumber"
          ];
        };

        "hyprland/window" = {
          "format" = "{}";
          "separate-outputs" = true;
        };


        "tray" = {
          "icon-size" = 16;
          "spacing" = 5;
          "show-passive-items" = true;
        };

        "clock" = {
            "format" = " {:%H:%M}"; 
            "format-alt" = "{:%A, %B %d, %Y (%R)}"; 
            "tooltip-format" = "<tt><small>{calendar}</small></tt>"; 
            "calendar" = {
                        "mode"          = "year"; 
                        "mode-mon-col"  = 3;
                        "weeks-pos"     = "right"; 
                        "on-scroll"     = 1;
                        "format" = {
                                  "months" =     "<span color='#ffead3'><b>{}</b></span>"; 
                                  "days" =       "<span color='#ecc6d9'><b>{}</b></span>"; 
                                  "weeks" =      "<span color='#99ffdd'><b>W{}</b></span>"; 
                                  "weekdays" =   "<span color='#ffcc66'><b>{}</b></span>"; 
                                  "today" =      "<span color='#ff6699'><b><u>{}</u></b></span>";
                                  };
                        };
            "actions" =  {
                        "on-click-right" = "mode"; 
                        "on-scroll-up" = "shift_up"; 
                        "on-scroll-down" = "shift_down";
                        };
        };

        "temperature" = {
          # CPU (k10temp) by stable PCI path; hwmonN numbering changes between boots
          "hwmon-path-abs" = "/sys/devices/pci0000:00/0000:00:18.3/hwmon";
          "input-filename" = "temp1_input";
          "critical-threshold" = 80;
          "interval" = 2;
          "format" = " {temperatureC:>2}°C";
          "format-icons" = [
            ""
            ""
            ""
          ];
          "on-click" = "hyprctl dispatch 'hl.dsp.workspace.toggle_special(\"monitor\")'";
        };

        "cpu" = {
          "interval" = 2;
          "format" = " {usage:>2}%";
          "on-click" = "bash $HOME/.config/scripts/monitoring";
        };

        "memory" = {
          "interval" = 2;
          "format" = " {:>2}%";
          "on-click" = "bash $HOME/.config/scripts/monitoring";
        };


        "backlight" = {
          "format" = "{icon} {percent:>2}%";
          "on-scroll-up" = "brightnessctl s 5%+";
          "on-scroll-down" = "brightnessctl s 5%-";
          "format-icons" = [
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
            ""
          ];
        };

        "network" = {
          "interval" = 1;
          "format-wifi" = "  {bandwidthTotalBytes:>2}";
          "format-ethernet" = "{ipaddr}/{cidr} ";
          "tooltip-format-wifi" = " {ipaddr} ({signalStrength}%)";
          "tooltip-format" = "{ifname} via {gwaddr} ";
          "format-linked" = "{ifname} (No IP) ";
          "format-disconnected" = "󰀦 Disconnected";
          "format-alt" = "{ifname}: {ipaddr}/{cidr}";
          "on-click" = "bash $HOME/.config/rofi/scripts/rofi-wifi";
          "on-click-right" = "nm-connection-editor";
        };


        "wireplumber" = {
          "format" = "{icon} {volume:>3}%";
          "format-muted" = "󰖁 {volume:>3}%";
          "on-click" = "pavucontrol";
          "on-click-right" = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          "format-icons" = [
            ""
            ""
            ""
          ];
        };

        "idle_inhibitor" = {
          "format" = "{icon}";
          "format-icons" = {
            "activated" = "󰈈";
            "deactivated" = "󰈉";
          };
        };

        "custom/power" = {
          "format" = "{icon}";
          "format-icons" = " ";
          "exec-on-event" = "true";
          "on-click" = "bash $HOME/.config/rofi/scripts/rofi-power";
          "tooltip" = false;
        };







        "battery" = {
          "states" = {
            "warning" = 30;
            "critical" = 15;
          };
          "format" = "{icon} {capacity}%";
          "format-charging" = " {capacity}%";
          "format-plugged" = " {capacity}%";
          "format-alt" = "{icon} {time}";
          "format-icons" = [
            ""
            ""
            ""
            ""
            ""
          ];
          "on-click" = "bash $HOME/.config/rofi/scripts/rofi-battery";
        };

      };
    };
  };
}
