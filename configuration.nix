{inputs, device, ...}: {
  imports = [
    (if device == "desktop" then ./hardware-configuration.nix else ./hardware-configuration-laptop.nix)
    ./modules/system
  ];

  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  system.stateVersion = "25.05";
}
