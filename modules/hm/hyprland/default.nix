{
  pkgs,
  device,
  ...
}: {
  imports = [
    ./hypridle.nix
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
    configType = "lua";
    settings = {};

    extraConfig = let
      monitorConfig =
        if device == "desktop"
        then ''
          hl.monitor({ output = "DP-2", mode = "1920x1080@60", position = "0x0", scale = 1 })
          hl.monitor({ output = "DP-1", mode = "1920x1080@60", position = "0x1080", scale = 1 })
          hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "1920x0", scale = 1, transform = 1 })
        ''
        else ''
          hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.25 })
        '';
    in ''
      -- Monitors
      ${monitorConfig}

      -- Environment variables
      hl.env("NIXOS_OZONE_WL", "1")
      hl.env("MOZ_ENABLE_WAYLAND", "1")
      hl.env("QT_QPA_PLATFORM", "wayland")
      hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
      hl.env("GDK_BACKEND", "wayland,x11")
      hl.env("SDL_VIDEODRIVER", "wayland")
      hl.env("CLUTTER_BACKEND", "wayland")

      -- Autostart
      hl.exec_cmd("systemctl --user import-environment")
      hl.exec_cmd("systemctl --user start graphical-session.target")
      hl.exec_cmd("/run/current-system/sw/libexec/polkit-kde-authentication-agent-1")
      hl.exec_cmd("wallpaper-restore")
      hl.exec_cmd("blueman-applet")
      hl.exec_cmd("nm-applet --indicator")
      hl.exec_cmd("wl-paste --type text --watch cliphist store")
      hl.exec_cmd("wl-paste --type image --watch cliphist store")

      -- General config
      hl.config({
        general = {
          gaps_in = 5,
          gaps_out = 10,
          border_size = 2,
          layout = "dwindle",
          ["col.active_border"] = { colors = { "rgba(ca9ee6ff)", "rgba(f2d5cfff)" }, angle = 45 },
          ["col.inactive_border"] = { colors = { "rgba(b4befecc)", "rgba(6c7086cc)" }, angle = 45 },
        },
        decoration = {
          rounding = 10,
          blur = {
            enabled = true,
            size = 3,
            passes = 1,
          },
          shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
          },
        },
        dwindle = {
          preserve_split = true,
        },
        input = {
          kb_layout = "us",
          follow_mouse = 1,
          sensitivity = 0,
          touchpad = {
            natural_scroll = true,
          },
        },
        misc = {
          disable_hyprland_logo = true,
          force_default_wallpaper = 0,
        },
      })

      -- Animations
      hl.curve("easeOut", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
      hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "easeOut" })
      hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
      hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
      hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
      hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

      -- Window rules
      hl.window_rule({ match = { class = "org.kde.polkit-kde-authentication-agent-1" }, float = true })
      hl.window_rule({ match = { title = "Open File" }, float = true })
      hl.window_rule({ match = { title = "Save File" }, float = true })
      hl.window_rule({ match = { class = "steam_app_" }, immediate = true })
      hl.window_rule({ match = { title = "kitty-pip" }, float = true, pin = true })

      -- Layer rules
      hl.layer_rule({ match = { namespace = "waybar" }, blur = true })

      -- Keybinds
      local mainMod = "SUPER"

      -- Window management
      hl.bind(mainMod .. " + Q", hl.dsp.window.close())
      hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))
      hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
      hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
      hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("hyprlock"))

      -- Focus
      hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
      hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
      hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
      hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
      hl.bind("ALT + Tab", hl.dsp.window.cycle_next())

      -- Group navigation
      hl.bind(mainMod .. " + CTRL + J", hl.dsp.group.prev())
      hl.bind(mainMod .. " + CTRL + K", hl.dsp.group.next())

      -- Relative workspace
      hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "+1" }))
      hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "-1" }))
      hl.bind(mainMod .. " + CTRL + Down", hl.dsp.focus({ workspace = "empty" }))

      -- Special workspace (scratchpad)
      hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))
      hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special())

      -- Apps
      hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))
      hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("xdg-open https://"))

      -- Rofi
      hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill -x rofi || rofi -show drun"))
      hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("pkill -x rofi || rofi -show window"))

      -- Clipboard
      hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("pkill -x rofi || cliphist list | rofi -dmenu | cliphist decode | wl-copy"))

      -- Screenshots
      hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("grimblast copy area"))
      hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd("grimblast --freeze copy area"))
      hl.bind("Print", hl.dsp.exec_cmd("grimblast copy output"))
      hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -an"))

      -- Wallpaper
      hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("wallpaper-switch"))

      -- Audio
      hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
      hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))

      -- Media
      hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
      hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
      hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

      -- Workspaces 1-10
      for i = 1, 9 do
        hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
        hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
      end
      hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
      hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

      hl.bind(mainMod .. " + CTRL + ALT + Right", hl.dsp.window.move({ workspace = "+1" }))
      hl.bind(mainMod .. " + CTRL + ALT + Left", hl.dsp.window.move({ workspace = "-1" }))

      -- Repeating binds (held key)
      hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.resize({ x = 30, y = 0 }), { repeating = true })
      hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.resize({ x = -30, y = 0 }), { repeating = true })
      hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.resize({ x = 0, y = -30 }), { repeating = true })
      hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.resize({ x = 0, y = 30 }), { repeating = true })
      hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
      hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

      -- Mouse binds
      hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
      hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

      -- Brightness (lock-screen safe)
      hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 5%+"), { locked = true, repeating = true })
      hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"), { locked = true, repeating = true })

      -- Gestures (3-finger swipe to change workspace)
      hl.gesture({
        fingers = 3,
        direction = "horizontal",
        action = "workspace",
      })
    '';
  };
}
