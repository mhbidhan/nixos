{...}: {
  wayland.windowManager.hyprland.settings = {
    windowrulev2 = [
      # Float common dialogs
      "float, class:(org.kde.polkit-kde-authentication-agent-1)"
      "float, title:(Open File)"
      "float, title:(Save File)"

      # Fix XWayland games
      "immediate, class:(steam_app_)"

      # Kitty picture-in-picture
      "float, title:(kitty-pip)"
      "pin,   title:(kitty-pip)"
    ];

    layerrule = [
      "blur, waybar"
    ];
  };
}
