{
  inputs,
  lib,
  device,
  ...
}: {
  imports =
    lib.optionals (device == "desktop") [
      inputs.nixos-hardware.nixosModules.common-cpu-amd
      inputs.nixos-hardware.nixosModules.common-gpu-nvidia
      ./hardware/desktop.nix
    ]
    ++ lib.optionals (device == "laptop") [
      inputs.nixos-hardware.nixosModules.common-cpu-intel
      inputs.nixos-hardware.nixosModules.common-pc-laptop
      inputs.nixos-hardware.nixosModules.common-pc-ssd
      ./hardware/laptop.nix
    ];

  hardware.graphics.enable = true;
}
