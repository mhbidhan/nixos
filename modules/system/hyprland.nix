{pkgs, ...}: {
  programs.hyprland.enable = true;

  environment.systemPackages = [
    pkgs.kdePackages.polkit-kde-agent-1
  ];
}
