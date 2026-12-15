{pkgs, ...}: let
  # Switch to a catppuccin-wallpapers path once the input is fetched, e.g.:
  # wallpaper = "${inputs.catppuccin-wallpapers}/landscapes/evening-sky.png";
  wallpaper = "${pkgs.nixos-artwork.wallpapers.catppuccin-mocha}/share/backgrounds/nixos/nix-wallpaper-catppuccin-mocha.png";
in {
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      preload = [wallpaper];
      wallpaper = [", ${wallpaper}"];
    };
  };
}
