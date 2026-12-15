{...}: {
  programs.wlogout = {
    enable = true;

    layout = [
      {
        label = "lock";
        action = "hyprlock";
        text = "Lock";
        keybind = "l";
      }
      {
        label = "logout";
        action = "hyprctl dispatch exit";
        text = "Logout";
        keybind = "e";
      }
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "Suspend";
        keybind = "u";
      }
      {
        label = "hibernate";
        action = "systemctl hibernate";
        text = "Hibernate";
        keybind = "h";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "Reboot";
        keybind = "r";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "Shutdown";
        keybind = "s";
      }
    ];

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 14px;
        background-color: transparent;
      }

      window {
        background-color: rgba(30, 30, 46, 0.9);
      }

      button {
        color: #cdd6f4;
        background-color: #313244;
        border-radius: 12px;
        margin: 8px;
        border: 2px solid #45475a;
        transition: all 0.2s ease;
      }

      button:hover {
        background-color: #45475a;
        border-color: #89b4fa;
        color: #89b4fa;
      }

      #lock    { border-color: #89b4fa; }
      #logout  { border-color: #a6e3a1; }
      #suspend { border-color: #f9e2af; }
      #hibernate { border-color: #fab387; }
      #reboot  { border-color: #cba6f7; }
      #shutdown { border-color: #f38ba8; }
    '';
  };
}
