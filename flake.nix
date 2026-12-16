{
  description = "NixOS configuration for nixos";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:nixos/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-flake.url = "github:mhbidhan/neovim-flake";

    catppuccin-wallpapers = {
      url = "github:zhichaoh/catppuccin-wallpapers";
      flake = false;
    };
  };

  outputs = {
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    mkSystem = device:
      nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {inherit inputs device;};
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
        ];
      };
  in {
    nixosConfigurations.desktop = mkSystem "desktop";
    nixosConfigurations.laptop = mkSystem "laptop";
    nixosConfigurations.default = mkSystem "desktop";
  };
}
