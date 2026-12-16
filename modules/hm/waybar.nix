{
  pkgs,
  lib,
  device,
  ...
}: {
  home.packages = with pkgs; [
    wlogout
    pavucontrol
  ];

  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = [
      {
        layer = "top";
        output = ["*"];
        height = 36;
        exclusive = true;
        passthrough = false;
        reload_style_on_change = true;

        "modules-left" = ["group/pill#left1" "group/pill#left2"];
        "modules-center" = ["group/pill#center"];
        "modules-right" = ["group/pill#right1" "group/pill#right2" "group/pill#right3"];

        "group/pill#left1" = {
          orientation = "inherit";
          modules = ["cpu" "memory"];
        };

        "group/pill#left2" = {
          orientation = "inherit";
          modules = ["idle_inhibitor" "clock"];
        };

        "group/pill#center" = {
          orientation = "inherit";
          modules = ["hyprland/workspaces" "hyprland/window"];
        };

        "group/pill#right1" = {
          orientation = "inherit";
          modules =
            lib.optionals (device == "laptop") ["backlight"]
            ++ ["bluetooth" "network" "pulseaudio" "pulseaudio#microphone"];
        };

        "group/pill#right2" = {
          orientation = "inherit";
          modules =
            ["privacy" "tray"]
            ++ lib.optionals (device == "laptop") ["battery"];
        };

        "group/pill#right3" = {
          orientation = "inherit";
          modules = ["custom/cliphist" "custom/power"];
        };

        # ── Module configs ───────────────────────────────────────────────

        cpu = {
          format = " {usage}%";
          tooltip = true;
          interval = 5;
        };

        memory = {
          format = " {}%";
          "tooltip-format" = "{used:0.1f}G / {total:0.1f}G";
          interval = 5;
        };

        "idle_inhibitor" = {
          format = "{icon}";
          "format-icons" = {
            activated = "󰒳";
            deactivated = "󰒲";
          };
        };

        clock = {
          format = " {:%H:%M}";
          "format-alt" = " {:%Y-%m-%d}";
          "tooltip-format" = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
        };

        "hyprland/workspaces" = {
          format = "{id}";
          "on-click" = "activate";
          "all-outputs" = true;
        };

        "hyprland/window" = {
          format = "{}";
          "max-length" = 50;
          "separate-outputs" = true;
        };

        backlight = {
          format = "{icon} {percent}%";
          "format-icons" = ["󰋙" "󰫃" "󰫄" "󰫅" "󰫆" "󰫇" "󰫈"];
        };

        network = {
          "format-wifi" = "󰤨 {signalStrength}%";
          "format-ethernet" = "󰈀";
          "format-disconnected" = "󰤭";
          "tooltip-format" = "{ifname}: {ipaddr}/{cidr}";
          "on-click" = "nm-connection-editor";
        };

        pulseaudio = {
          format = "{icon} {volume}%";
          "format-muted" = "󰸈";
          "format-icons".default = ["󰕿" "󰖀" "󰕾"];
          "on-click" = "pavucontrol";
          "scroll-step" = 5;
        };

        "pulseaudio#microphone" = {
          format = "{format_source}";
          "format-source" = " {volume}%";
          "format-source-muted" = "󰍭";
          "on-click" = "pavucontrol";
          "scroll-step" = 5;
        };

        battery = {
          format = "{icon} {capacity}%";
          "format-charging" = "󰂄 {capacity}%";
          "format-plugged" = "󰚥 {capacity}%";
          "format-icons" = ["󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
          states = {
            warning = 30;
            critical = 15;
          };
        };

        privacy = {
          "icon-spacing" = 4;
          "icon-size" = 18;
          "transition-duration" = 250;
          modules = [
            {
              type = "screenshare";
              tooltip = true;
              "tooltip-icon-size" = 24;
            }
            {
              type = "audio-in";
              tooltip = true;
              "tooltip-icon-size" = 24;
            }
          ];
        };

        bluetooth = {
          format = "󰂯";
          "format-disabled" = "󰂲";
          "format-connected" = "󰂱 {num_connections}";
          "on-click" = "blueman-manager";
          "tooltip-format" = "{controller_alias} {controller_address}";
          "tooltip-format-connected" = "{controller_alias}\n\n{device_enumerate}";
          "tooltip-format-enumerate-connected" = "{device_alias}  {device_address}";
        };

        tray = {
          spacing = 8;
        };

        "custom/cliphist" = {
          format = "󰅇";
          "on-click" = "pkill -x rofi || cliphist list | rofi -dmenu | cliphist decode | wl-copy";
          tooltip = false;
        };

        "custom/power" = {
          format = "⏻";
          "on-click" = "wlogout";
          tooltip = false;
        };
      }
    ];

    style = ''
      /* ── Catppuccin Mocha ───────────────────────────────────────────── */
      @define-color base     #1e1e2e;
      @define-color mantle   #181825;
      @define-color crust    #11111b;
      @define-color surface0 #313244;
      @define-color surface1 #45475a;
      @define-color text     #cdd6f4;
      @define-color subtext0 #a6adc8;
      @define-color blue     #89b4fa;
      @define-color lavender #b4befe;
      @define-color green    #a6e3a1;
      @define-color yellow   #f9e2af;
      @define-color peach    #fab387;
      @define-color red      #f38ba8;
      @define-color mauve    #cba6f7;
      @define-color teal     #94e2d5;

      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 12px;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background: transparent;
        color: @text;
      }

      /* ── Pill groups ────────────────────────────────────────────────── */
      #pill,
      #left1, #left2,
      #center,
      #right1, #right2, #right3 {
        background: @mantle;
        border-radius: 20px;
        margin: 4px 4px;
        padding: 0 4px;
        border: 1px solid @surface0;
      }

      .module {
        padding: 0 8px;
      }

      /* ── Workspaces ─────────────────────────────────────────────────── */
      #workspaces button {
        padding: 0 6px;
        color: @subtext0;
        border-radius: 20px;
        margin: 3px 2px;
        transition: all 0.3s ease;
      }

      #workspaces button.active {
        background: @blue;
        color: @base;
        padding: 0 12px;
      }

      #workspaces button:hover {
        background: @surface1;
        color: @text;
      }

      /* ── Module colors ──────────────────────────────────────────────── */
      #cpu              { color: @green;   }
      #memory           { color: @yellow;  }
      #clock            { color: @blue;    }
      #network          { color: @teal;    }
      #pulseaudio       { color: @lavender;}
      #pulseaudio.microphone { color: @mauve; }
      #backlight        { color: @yellow;  }
      #battery          { color: @green;   }
      #battery.charging { color: @teal;    }
      #battery.warning:not(.charging)  { color: @yellow; }
      #battery.critical:not(.charging) { color: @red;    }
      #idle-inhibitor.activated  { color: @peach;   }
      #bluetooth                 { color: @blue;    }
      #bluetooth.connected       { color: @teal;    }
      #bluetooth.disabled        { color: @surface1;}
      #custom-cliphist           { color: @lavender;}
      #custom-power              { color: @red;     }
      #tray > .passive           { -gtk-icon-effect: dim; }
    '';
  };
}
