{...}: {
  services.dunst = {
    enable = true;
    settings = {
      global = {
        font = "JetBrains Mono 12";
        corner_radius = 12;
        frame_width = 2;
        gap_size = 8;
        offset = "10x10";
        origin = "top-right";
        width = 350;
        height = 150;
        padding = 12;
        horizontal_padding = 12;
        icon_size = 48;
        separator_color = "frame";
        sort = "yes";
        idle_threshold = 120;
        line_height = 0;
        markup = "full";
        format = "<b>%s</b>\n%b";
        alignment = "left";
        word_wrap = "yes";
        show_indicators = "yes";
        shrink = "no";
        transparency = 5;
      };

      urgency_low = {
        background = "#1e1e2e";
        foreground = "#a6e3a1";
        frame_color = "#a6e3a1";
        timeout = 4;
      };

      urgency_normal = {
        background = "#1e1e2e";
        foreground = "#cdd6f4";
        frame_color = "#89b4fa";
        timeout = 8;
      };

      urgency_critical = {
        background = "#1e1e2e";
        foreground = "#f38ba8";
        frame_color = "#f38ba8";
        timeout = 0;
      };
    };
  };
}
