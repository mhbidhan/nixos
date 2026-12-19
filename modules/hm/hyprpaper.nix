{
  pkgs,
  lib,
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

  initialWallpaper = builtins.head wallpapers;

  wallpaperList = pkgs.writeText "wallpaper-list" (
    builtins.concatStringsSep "\n" wallpapers
  );

  wallpaperRestore = pkgs.writeShellScriptBin "wallpaper-restore" ''
    STATE_FILE="$HOME/.cache/wallpaper-index"
    WALLPAPER_LIST="${wallpaperList}"

    mapfile -t WALLPAPERS < "$WALLPAPER_LIST"

    if [[ -f "$STATE_FILE" ]]; then
      INDEX=$(cat "$STATE_FILE")
    else
      INDEX=0
    fi

    WALLPAPER="''${WALLPAPERS[$INDEX]}"

    # Wait for hyprpaper to be ready
    sleep 1

    hyprctl hyprpaper preload "$WALLPAPER"
    hyprctl hyprpaper wallpaper ",$WALLPAPER"
  '';

  wallpaperSwitcher = pkgs.writeShellScriptBin "wallpaper-switch" ''
    STATE_FILE="$HOME/.cache/wallpaper-index"
    WALLPAPER_LIST="${wallpaperList}"

    mapfile -t WALLPAPERS < "$WALLPAPER_LIST"
    TOTAL=''${#WALLPAPERS[@]}

    if [[ -f "$STATE_FILE" ]]; then
      INDEX=$(cat "$STATE_FILE")
    else
      INDEX=0
    fi

    INDEX=$(( (INDEX + 1) % TOTAL ))
    echo "$INDEX" > "$STATE_FILE"

    NEW_WALLPAPER="''${WALLPAPERS[$INDEX]}"
    CURRENT=$(hyprctl hyprpaper listloaded | head -1)

    hyprctl hyprpaper preload "$NEW_WALLPAPER"
    hyprctl hyprpaper wallpaper ",$NEW_WALLPAPER"

    if [[ -n "$CURRENT" && "$CURRENT" != "$NEW_WALLPAPER" ]]; then
      hyprctl hyprpaper unload "$CURRENT"
    fi

    notify-send -t 2000 "Wallpaper" "$(basename "$NEW_WALLPAPER")"

    # Sync SDDM wallpaper
    sudo sddm-wallpaper-sync 2>/dev/null || true
  '';
in {
  home.packages = [wallpaperSwitcher wallpaperRestore];

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      preload = [initialWallpaper];
      wallpaper = [", ${initialWallpaper}"];
    };
  };
}
