{...}: {
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "hyprlock";
        unlock_cmd = "pkill hyprlock";
        ignore_dbus_inhibit = false;
        ignore_systemd_inhibit = false;
      };

      listener = [
        {
          # Dim display after 60s
          timeout = 60;
          on-timeout = "brightnessctl -s && brightnessctl s 1%";
          on-resume = "brightnessctl -r";
        }
        {
          # Lock after 120s
          timeout = 120;
          on-timeout = "loginctl lock-session";
        }
        {
          # DPMS off after 300s
          timeout = 300;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "sleep 5 && hyprctl dispatch dpms on";
        }
        {
          # Suspend after 500s
          timeout = 500;
          on-timeout = "systemctl suspend";
        }
      ];
    };
  };
}
