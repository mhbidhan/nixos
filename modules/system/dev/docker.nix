{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    docker-compose
    lazydocker
  ];

  virtualisation = {
    docker = {
      enable = true;
      enableOnBoot = false;
    };

    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = true;
      };
    };
  };
}
