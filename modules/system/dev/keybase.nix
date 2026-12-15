{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    keybase
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-curses;
  };

  services.keybase.enable = true;
  services.kbfs.enable = true;
}
