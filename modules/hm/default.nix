{...}: {
  imports = [
    ./dunst.nix
    ./fonts.nix
    ./git.nix
    ./hyprland
    ./hyprlock.nix
    ./hyprpaper.nix
    ./kitty.nix
    ./packages.nix
    ./rofi.nix
    ./shell.nix
    ./ssh.nix
    ./theme.nix
    ./tmux.nix
    ./waybar.nix
    ./wlogout.nix
    ./xdg.nix
  ];

  home = {
    username = "bidhan";
    homeDirectory = "/home/bidhan";
    stateVersion = "25.05";
  };
}
