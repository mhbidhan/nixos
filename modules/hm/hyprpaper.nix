{
  inputs,
  pkgs,
  ...
}: let
  wallpaperDir = inputs.catppuccin-wallpapers;

  wallpapers = [
    # Landscapes
    "landscapes/evening-sky.png"
    "landscapes/forrest.png"
    "landscapes/yosemite.png"
    "landscapes/shaded_landscape.png"
    "landscapes/salty_mountains.png"
    "landscapes/Clearnight.jpg"
    "landscapes/Cloudsnight.jpg"
    "landscapes/tropic_island_evening.jpg"
    # Minimalistic
    "minimalistic/cats.png"
    "minimalistic/catppuccin_triangle.png"
    "minimalistic/dark-cat.png"
    "minimalistic/blue-cat.png"
    # Misc
    "misc/comfy-home.png"
    "misc/cat_pacman.png"
    "misc/lonely-fish.png"
    # OS
    "os/nix-black-4k.png"
    "os/arch-black-4k.png"
    # Waves
    "waves/cat-waves.png"
    # Dithered
    "dithered/lighthouse.png"
    # Mandelbrot
    "mandelbrot/mandelbrot_full_lavender.png"
  ];

  wallpaperList = pkgs.writeText "wallpaper-list" (
    builtins.concatStringsSep "\n" (map (w: "${wallpaperDir}/${w}") wallpapers)
  );

  initialWallpaper = "${wallpaperDir}/${builtins.head wallpapers}";

  wallpaperSwitcher = pkgs.writeShellScriptBin "wallpaper-switch" ''
    STATE_FILE="$HOME/.cache/wallpaper-index"
    WALLPAPER_LIST="${wallpaperList}"

    # Read wallpapers into array
    mapfile -t WALLPAPERS < "$WALLPAPER_LIST"
    TOTAL=''${#WALLPAPERS[@]}

    # Get current index
    if [[ -f "$STATE_FILE" ]]; then
      INDEX=$(cat "$STATE_FILE")
    else
      INDEX=0
    fi

    # Move to next wallpaper
    INDEX=$(( (INDEX + 1) % TOTAL ))
    echo "$INDEX" > "$STATE_FILE"

    NEW_WALLPAPER="''${WALLPAPERS[$INDEX]}"

    # Get current wallpaper to unload
    CURRENT=$(hyprctl hyprpaper listloaded | head -1)

    # Preload new wallpaper
    hyprctl hyprpaper preload "$NEW_WALLPAPER"

    # Set wallpaper on all monitors
    hyprctl hyprpaper wallpaper ",$NEW_WALLPAPER"

    # Unload old wallpaper to save memory
    if [[ -n "$CURRENT" && "$CURRENT" != "$NEW_WALLPAPER" ]]; then
      hyprctl hyprpaper unload "$CURRENT"
    fi

    # Send notification
    BASENAME=$(basename "$NEW_WALLPAPER")
    notify-send -t 2000 "Wallpaper" "$BASENAME"
  '';
in {
  home.packages = [wallpaperSwitcher];

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      preload = [initialWallpaper];
      wallpaper = [", ${initialWallpaper}"];
    };
  };
}
