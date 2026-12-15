{
  device,
  lib,
  ...
}: {
  wayland.windowManager.hyprland.settings.monitor =
    if device == "desktop"
    then [
      "DP-2,  1920x1080@60, 0x0,    1"
      "DP-1,  1920x1080@60, 0x1080, 1"
      "HDMI-A-1, 1920x1080@60, 1920x0, 1, transform, 1"
    ]
    else
      lib.mkDefault [
        ", preferred, auto, 1"
      ];
}
