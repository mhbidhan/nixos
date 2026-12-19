{
  pkgs,
  lib,
  device,
  ...
}: let
  wallpaperDir = builtins.path {
    path = ../wallpapers;
    name = "wallpapers";
  };

  wallpaperFiles = builtins.sort (a: b: a < b) (
    builtins.attrNames (
      lib.filterAttrs
      (name: type:
        type
        == "regular"
        && builtins.match ".*\\.(png|jpg|jpeg|webp)$" name != null)
      (builtins.readDir ../wallpapers)
    )
  );

  wallpapers = map (f: "${wallpaperDir}/${f}") wallpaperFiles;

  # Default wallpaper (index 93 = "094. wallpapers.png" since 0-indexed)
  defaultWallpaper = builtins.elemAt wallpapers 0;

  wallpaperList = pkgs.writeText "wallpaper-list" (
    builtins.concatStringsSep "\n" wallpapers
  );

  # Script to sync SDDM wallpaper from user's saved index
  sddmWallpaperSync = pkgs.writeShellScriptBin "sddm-wallpaper-sync" ''
    SDDM_WALLPAPER="/var/lib/sddm/wallpaper"
    WALLPAPER_LIST="${wallpaperList}"
    DEFAULT_WALLPAPER="${defaultWallpaper}"

    mapfile -t WALLPAPERS < "$WALLPAPER_LIST"

    # Find user's state file (check common user homes)
    INDEX=""
    for user_home in /home/*; do
      STATE_FILE="$user_home/.cache/wallpaper-index"
      if [[ -f "$STATE_FILE" ]]; then
        INDEX=$(cat "$STATE_FILE")
        break
      fi
    done

    if [[ -n "$INDEX" && "$INDEX" =~ ^[0-9]+$ && "$INDEX" -lt ''${#WALLPAPERS[@]} ]]; then
      TARGET="''${WALLPAPERS[$INDEX]}"
    else
      TARGET="$DEFAULT_WALLPAPER"
    fi

    # Update symlink
    mkdir -p /var/lib/sddm
    ln -sf "$TARGET" "$SDDM_WALLPAPER"
  '';
in {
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
      sddmWallpaperSync
      (pkgs.catppuccin-sddm.override {
        flavor = "mocha";
        accent = "mauve";
        font = "JetBrains Mono";
        fontSize = "12";
        loginBackground = true;
        background = defaultWallpaper;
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

  # Initialize SDDM wallpaper symlink on boot
  systemd.services.sddm-wallpaper-init = {
    description = "Initialize SDDM wallpaper symlink";
    wantedBy = ["multi-user.target"];
    before = ["display-manager.service"];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${sddmWallpaperSync}/bin/sddm-wallpaper-sync";
      RemainAfterExit = true;
    };
  };

  # Allow users to update SDDM wallpaper without password
  security.sudo.extraRules = [
    {
      groups = ["users"];
      commands = [
        {
          command = "${sddmWallpaperSync}/bin/sddm-wallpaper-sync";
          options = ["NOPASSWD"];
        }
      ];
    }
  ];
}
