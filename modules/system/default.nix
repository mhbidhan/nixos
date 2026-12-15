{inputs, device, ...}: {
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./hardware.nix
    ./hyprland.nix
    ./sddm.nix
    ./network.nix
    ./locale.nix
    ./users.nix
    ./services.nix
    (import ./home-manager.nix {inherit inputs device;})
  ];
}
