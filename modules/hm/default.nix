{...}: {
  imports = [
    ./fonts.nix
    ./theme.nix
    ./shell.nix
    ./kitty.nix
    ./hyprland
    ./waybar.nix
    ./hyprlock.nix
    ./dunst.nix
  ];

  home = {
    username = "bidhan";
    homeDirectory = "/home/bidhan";
    stateVersion = "25.05";
  };
}
