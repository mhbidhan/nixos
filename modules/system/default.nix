{inputs, device, lib, ...}: {
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./dev
    ./hardware.nix
    ./hyprland.nix
    ./locale.nix
    ./network.nix
    ./nix-ld.nix
    ./sddm.nix
    ./services.nix
    ./ssh.nix
    ./users.nix
    (import ./home-manager.nix {inherit inputs device;})
  ] ++ lib.optionals (device == "desktop") [
    ./gaming.nix
  ];
}
