{config, ...}: {
  hardware = {
    cpu.amd.updateMicrocode = true;

    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      powerManagement.finegrained = false;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      prime.offload.enable = false;
    };

    graphics.enable32Bit = true;
  };
}
