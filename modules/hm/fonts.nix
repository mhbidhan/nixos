{pkgs, ...}: {
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    jetbrains-mono
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = ["JetBrainsMono Nerd Font" "JetBrains Mono"];
      sansSerif = ["JetBrains Mono"];
      serif = ["JetBrains Mono"];
    };
  };
}
