{
  pkgs,
  lib,
  device,
  ...
}: {
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-mocha-mauve";
    package = pkgs.kdePackages.sddm;
    settings = lib.mkIf (device == "desktop") {
      Wayland.CompositorCommand = "${pkgs.weston}/bin/weston --shell=kiosk -c /etc/sddm-weston.ini";
    };
  };

  environment = {
    systemPackages = [
      (pkgs.catppuccin-sddm.override {
        flavor = "mocha";
        font = "JetBrains Mono";
        fontSize = "12";
        loginBackground = true;
        background = "${pkgs.nixos-artwork.wallpapers.catppuccin-mocha}/share/backgrounds/nixos/nix-wallpaper-catppuccin-mocha.png";
      })
    ];

    etc."sddm-weston.ini" = lib.mkIf (device == "desktop") {
      text = ''
        [output]
        name=DP-2
        mode=1920x1080@60
        position=0,0

        [output]
        name=DP-1
        mode=1920x1080@60
        position=0,1080

        [output]
        name=HDMI-A-1
        mode=1920x1080@60
        position=1920,0
        transform=90
      '';
    };
  };
}
