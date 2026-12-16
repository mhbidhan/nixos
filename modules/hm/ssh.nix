{...}: {
  programs.ssh = {
    enable = true;
    settings."*" = {
      AddKeysToAgent = "yes";
      ControlMaster = "auto";
      ControlPath = "~/.ssh/sockets/%r@%h-%p";
      ControlPersist = "600";
      ServerAliveInterval = 60;
      ServerAliveCountMax = 3;
    };
  };
}
