_: {
  programs.kitty = {
    enable = true;
    themeFile = "tokyo_night_night";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 16;
    };
    settings = {
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      enable_audio_bell = false;
      window_padding_width = 25;
      cursor_trail = 1;
      confirm_os_window_close = 0;
      scrollback_lines = 10000;
    };
  };
}
