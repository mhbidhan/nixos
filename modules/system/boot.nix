{
  lib,
  device,
  ...
}: {
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    kernelParams = lib.optionals (device == "desktop") [
      "video=DP-1:1920x1080@60,0+0"
      "video=DP-2:1920x1080@60,0+1080"
      "video=HDMI-A-1:1920x1080@60,1920+0,reflect_x"
      "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
    ];
  };
}
