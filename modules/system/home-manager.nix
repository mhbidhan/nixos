{inputs, device}: {
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs device;};
    backupFileExtension = "backup";
    users.bidhan = import ../hm;
  };
}
