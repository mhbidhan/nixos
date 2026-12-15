{inputs, device, ...}: {
  imports = [
    ./hardware-configuration.nix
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
