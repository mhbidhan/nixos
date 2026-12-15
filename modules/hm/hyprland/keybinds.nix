{...}: {
  wayland.windowManager.hyprland.settings = {
    bind = [
      # ── Window management ──────────────────────────────────────────────
      "$mainMod, Q,          killactive"
      "$mainMod, W,          togglefloating"
      "$mainMod, G,          togglegroup"
      "$mainMod, F,          fullscreen"
      "$mainMod ALT, L,      exec, hyprlock"

      # ── Focus ──────────────────────────────────────────────────────────
      "$mainMod, H,          movefocus, l"
      "$mainMod, L,          movefocus, r"
      "$mainMod, K,          movefocus, u"
      "$mainMod, J,          movefocus, d"
      "ALT, Tab,             cyclenext"

      # ── Group navigation ───────────────────────────────────────────────
      "$mainMod CTRL, J,     changegroupactive, b"
      "$mainMod CTRL, K,     changegroupactive, f"

      # ── Relative workspace ─────────────────────────────────────────────
      "$mainMod CTRL, L,     workspace, r+1"
      "$mainMod CTRL, H,     workspace, r-1"
      "$mainMod CTRL, Down,  workspace, empty"

      # ── Special workspace (scratchpad) ─────────────────────────────────
      "$mainMod SHIFT, S,    movetoworkspace, special"
      "$mainMod, S,          togglespecialworkspace"

      # ── Apps ───────────────────────────────────────────────────────────
      "$mainMod, T,          exec, $TERMINAL"
      "$mainMod, B,          exec, $BROWSER"

      # ── Rofi ───────────────────────────────────────────────────────────
      "$mainMod, A,          exec, pkill -x rofi || rofi -show drun"
      "$mainMod, TAB,        exec, pkill -x rofi || rofi -show window"

      # ── Clipboard ──────────────────────────────────────────────────────
      "$mainMod, V,          exec, pkill -x rofi || cliphist list | rofi -dmenu | cliphist decode | wl-copy"

      # ── Screenshots ────────────────────────────────────────────────────
      "$mainMod, P,          exec, grimblast copy area"
      "$mainMod CTRL, P,     exec, grimblast --freeze copy area"
      ", Print,              exec, grimblast copy output"
      "$mainMod SHIFT, P,    exec, hyprpicker -an"

      # ── Audio ──────────────────────────────────────────────────────────
      ", XF86AudioMute,      exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ", XF86AudioMicMute,   exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"

      # ── Media ──────────────────────────────────────────────────────────
      ", XF86AudioPlay,      exec, playerctl play-pause"
      ", XF86AudioNext,      exec, playerctl next"
      ", XF86AudioPrev,      exec, playerctl previous"

      # ── Workspaces 1–10 ────────────────────────────────────────────────
      "$mainMod, 1,          workspace, 1"
      "$mainMod, 2,          workspace, 2"
      "$mainMod, 3,          workspace, 3"
      "$mainMod, 4,          workspace, 4"
      "$mainMod, 5,          workspace, 5"
      "$mainMod, 6,          workspace, 6"
      "$mainMod, 7,          workspace, 7"
      "$mainMod, 8,          workspace, 8"
      "$mainMod, 9,          workspace, 9"
      "$mainMod, 0,          workspace, 10"

      "$mainMod SHIFT, 1,    movetoworkspace, 1"
      "$mainMod SHIFT, 2,    movetoworkspace, 2"
      "$mainMod SHIFT, 3,    movetoworkspace, 3"
      "$mainMod SHIFT, 4,    movetoworkspace, 4"
      "$mainMod SHIFT, 5,    movetoworkspace, 5"
      "$mainMod SHIFT, 6,    movetoworkspace, 6"
      "$mainMod SHIFT, 7,    movetoworkspace, 7"
      "$mainMod SHIFT, 8,    movetoworkspace, 8"
      "$mainMod SHIFT, 9,    movetoworkspace, 9"
      "$mainMod SHIFT, 0,    movetoworkspace, 10"

      "$mainMod CTRL ALT, Right, movetoworkspace, r+1"
      "$mainMod CTRL ALT, Left,  movetoworkspace, r-1"
    ];

    # ── Repeating binds (held key) ─────────────────────────────────────
    binde = [
      "$mainMod SHIFT, Right,  resizeactive,  30 0"
      "$mainMod SHIFT, Left,   resizeactive, -30 0"
      "$mainMod SHIFT, Up,     resizeactive,  0 -30"
      "$mainMod SHIFT, Down,   resizeactive,  0 30"
      ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ", XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
    ];

    # ── Mouse binds ────────────────────────────────────────────────────
    bindm = [
      "$mainMod, mouse:272, movewindow"
      "$mainMod, mouse:273, resizewindow"
    ];

    # ── Brightness (lock-screen safe) ─────────────────────────────────
    bindel = [
      ", XF86MonBrightnessUp,   exec, brightnessctl s 5%+"
      ", XF86MonBrightnessDown, exec, brightnessctl s 5%-"
    ];
  };
}
