{pkgs, ...}: {
  imports = [
    ./hypridle.nix
    ./keybinds.nix
    ./monitors.nix
    ./rules.nix
  ];

  home.packages = with pkgs; [
    grimblast
    brightnessctl
    playerctl
    wl-clipboard
    hyprpicker
    rofi
    cliphist
    networkmanagerapplet
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";
    settings = {
      "$mainMod" = "SUPER";
      "$TERMINAL" = "kitty";
      "$BROWSER" = "firefox";

      exec-once = [
        "systemctl --user import-environment"
        "systemctl --user start graphical-session.target"
        "/run/current-system/sw/libexec/polkit-kde-authentication-agent-1"
        "hyprpaper"
        "waybar"
        "blueman-applet"
        "nm-applet --indicator"
        "wl-paste --type text --watch cliphist store"
        "wl-paste --type image --watch cliphist store"
      ];

      env = [
        "NIXOS_OZONE_WL,1"
        "MOZ_ENABLE_WAYLAND,1"
        "QT_QPA_PLATFORM,wayland"
        "QT_WAYLAND_DISABLE_WINDOWDECORATION,1"
        "GDK_BACKEND,wayland,x11"
        "SDL_VIDEODRIVER,wayland"
        "CLUTTER_BACKEND,wayland"
      ];

      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        layout = "dwindle";
        "col.active_border" = "rgba(89b4faee) rgba(cba6f7ee) 45deg";
        "col.inactive_border" = "rgba(313244aa)";
      };

      decoration = {
        rounding = 10;
        blur = {
          enabled = true;
          size = 3;
          passes = 1;
        };
        shadow = {
          enabled = true;
          range = 4;
          render_power = 3;
        };
      };

      animations = {
        enabled = true;
        bezier = "easeOut, 0.05, 0.9, 0.1, 1.05";
        animation = [
          "windows, 1, 7, easeOut"
          "windowsOut, 1, 7, default, popin 80%"
          "border, 1, 10, default"
          "fade, 1, 7, default"
          "workspaces, 1, 6, default"
        ];
      };

      dwindle = {
        preserve_split = true;
      };

      input = {
        kb_layout = "us";
        follow_mouse = 1;
        sensitivity = 0;
        touchpad.natural_scroll = false;
      };

      misc = {
        disable_hyprland_logo = true;
        force_default_wallpaper = 0;
      };
    };
  };
}
