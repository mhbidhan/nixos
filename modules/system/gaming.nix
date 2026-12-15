{pkgs, ...}: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
  };

  services.udev.packages = with pkgs; [
    game-devices-udev-rules
  ];

  boot.kernelModules = ["xpad"];

  hardware.graphics.extraPackages = with pkgs; [
    vulkan-loader
    vulkan-validation-layers
    vulkan-tools
  ];

  hardware.graphics.extraPackages32 = with pkgs.pkgsi686Linux; [
    vulkan-loader
  ];

  environment.systemPackages = with pkgs; [
    heroic-unwrapped
    protontricks
    vulkan-tools
  ];
}
