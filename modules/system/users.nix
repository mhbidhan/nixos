{pkgs, ...}: {
  programs.zsh.enable = true;

  users.users.bidhan = {
    isNormalUser = true;
    initialPassword = "password";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "docker"
      "libvirtd"
    ];
  };
}
