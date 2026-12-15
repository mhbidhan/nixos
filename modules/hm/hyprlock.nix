{pkgs, ...}: {
  home.packages = [pkgs.hyprlock];

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        disable_loading_bar = true;
        hide_cursor = true;
        grace = 5;
      };

      background = [
        {
          monitor = "";
          path = "screenshot";
          blur_passes = 3;
          contrast = 0.87;
          brightness = 0.82;
          vibrancy = 0.17;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "250, 50";
          outline_thickness = 3;
          dots_size = 0.26;
          dots_spacing = 0.64;
          dots_center = true;
          outer_color = "rgb(313244)";
          inner_color = "rgb(1e1e2e)";
          font_color = "rgb(cdd6f4)";
          fade_on_empty = false;
          placeholder_text = ''<span foreground="##cdd6f4">Password...</span>'';
          rounding = 15;
          check_color = "rgb(a6e3a1)";
          fail_color = "rgb(f38ba8)";
          fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
          capslock_color = "rgb(f9e2af)";
          position = "0, -20";
          halign = "center";
          valign = "center";
        }
      ];

      label = [
        {
          monitor = "";
          text = ''cmd[update:1000] echo "<span>$(date +"%H:%M")</span>"'';
          color = "rgba(cdd6f4ff)";
          font_size = 64;
          font_family = "JetBrains Mono Bold";
          position = "0, 80";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = ''cmd[update:1000] echo "<span>$(date +"%A, %B %d")</span>"'';
          color = "rgba(a6adc8ff)";
          font_size = 20;
          font_family = "JetBrains Mono";
          position = "0, 0";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };
}
