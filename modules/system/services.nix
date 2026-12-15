{
  pkgs,
  lib,
  device,
  ...
}: {
  systemd.services.fix-hibernate-wakeup = lib.mkIf (device == "desktop") {
    description = "Disable ACPI wake triggers except keyboard, mouse, and power button";
    after = ["multi-user.target"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "fix-hibernate-wakeup" ''
        ${pkgs.gawk}/bin/awk '/enabled/ && !/XHC0|XHC1|PWRB|PBTN/ {print $1}' /proc/acpi/wakeup \
          | while read -r device; do
              echo "Disabling $device..."
              echo "$device" > /proc/acpi/wakeup
            done
      '';
    };
  };
}
